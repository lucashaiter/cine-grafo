from typing import Optional
from fastapi import Depends, FastAPI, HTTPException, Query, status
from fastapi.middleware.cors import CORSMiddleware
from neo4j import Session

from database import get_session
from schemas import (
    FilmeCreateIn,
    FilmeDetalheOut,
    FilmeResumoOut,
    RecomendacaoOut,
    GeneroInfoOut
)

app = FastAPI(
    title="Cine-Grafo API",
    description="API de catálogo e recomendação de filmes baseada em grafos (Neo4J)",
    version="1.0.0",
)

# Libera o acesso para o Front-end (Fase 3) conversar com a API sem bloqueio de navegador
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)


@app.get("/", tags=["Status"])
def health_check():
    return {"status": "online", "servico": "Cine-Grafo API"}


@app.get("/filmes", response_model=list[FilmeResumoOut], tags=["Filmes"])
def listar_filmes(
    genero: Optional[str] = Query(default=None, description="Filtrar por nome do gênero"),
    session: Session = Depends(get_session),
):
    query = """
    MATCH (f:Filme)
    OPTIONAL MATCH (f)-[:PERTENCE_A]->(g:Genero)
    WITH f, collect(DISTINCT g.nome) AS generos
    WHERE $genero IS NULL OR ANY(gen IN generos WHERE toLower(gen) = toLower($genero))
    RETURN f.titulo AS titulo,
           f.ano AS ano,
           f.nota AS nota,
           generos
    ORDER BY f.nota DESC, f.titulo ASC
    """
    resultados = session.run(query, genero=genero)
    return [record.data() for record in resultados]


@app.get("/filmes/{titulo}", response_model=FilmeDetalheOut, tags=["Filmes"])
def obter_detalhes_filme(titulo: str, session: Session = Depends(get_session)):
    query = """
    MATCH (f:Filme)
    WHERE toLower(f.titulo) = toLower($titulo)
    OPTIONAL MATCH (f)-[:PERTENCE_A]->(g:Genero)
    OPTIONAL MATCH (d:Pessoa)-[:DIRIGIU]->(f)
    OPTIONAL MATCH (a:Pessoa)-[r:ATUOU_EM]->(f)
    RETURN f.titulo AS titulo,
           f.ano AS ano,
           f.nota AS nota,
           f.sinopse AS sinopse,
           collect(DISTINCT g.nome) AS generos,
           collect(DISTINCT d.nome) AS diretores,
           collect(DISTINCT CASE WHEN a IS NOT NULL THEN {ator: a.nome, personagem: r.personagem} END) AS elenco
    """
    registro = session.run(query, titulo=titulo).single()

    if not registro:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail=f"Filme '{titulo}' não encontrado no catálogo.",
        )

    dados = registro.data()
    dados["elenco"] = [item for item in dados["elenco"] if item is not None]
    return dados


@app.get(
    "/filmes/{titulo}/recomendacoes",
    response_model=list[RecomendacaoOut],
    tags=["Recomendações"],
)
def recomendar_filmes(titulo: str, session: Session = Depends(get_session)):
    query = """
    MATCH (origem:Filme)
    WHERE toLower(origem.titulo) = toLower($titulo)
    MATCH (origem)-[r1:PERTENCE_A|DIRIGIU|ATUOU_EM]-(conexao)-[r2:PERTENCE_A|DIRIGIU|ATUOU_EM]-(recomendado:Filme)
    WHERE recomendado <> origem
    WITH recomendado,
         collect(DISTINCT coalesce(conexao.nome, "Conexão")) AS conexoes,
         count(DISTINCT conexao) AS pontuacao
    RETURN recomendado.titulo AS titulo,
           recomendado.ano AS ano,
           recomendado.nota AS nota,
           conexoes,
           pontuacao
    ORDER BY pontuacao DESC, recomendado.nota DESC
    LIMIT 5
    """
    resultados = list(session.run(query, titulo=titulo))

    if not resultados:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail=f"Nenhuma recomendação encontrada para '{titulo}'. Verifique se o título existe.",
        )

    return [record.data() for record in resultados]


@app.post(
    "/filmes",
    response_model=FilmeResumoOut,
    status_code=status.HTTP_201_CREATED,
    tags=["Filmes"],
)
def criar_filme(filme: FilmeCreateIn, session: Session = Depends(get_session)):
    query = """
    MERGE (f:Filme {titulo: $titulo})
    SET f.ano = $ano,
        f.nota = $nota,
        f.sinopse = $sinopse
    WITH f
    UNWIND $generos AS nome_genero
    MERGE (g:Genero {nome: nome_genero})
    MERGE (f)-[:PERTENCE_A]->(g)
    WITH DISTINCT f
    FOREACH (_ IN CASE WHEN $diretor IS NOT NULL AND trim($diretor) <> "" THEN [1] ELSE [] END |
        MERGE (d:Pessoa {nome: $diretor})
        MERGE (d)-[:DIRIGIU]->(f)
    )
    WITH DISTINCT f
    MATCH (f)-[:PERTENCE_A]->(g:Genero)
    RETURN f.titulo AS titulo,
           f.ano AS ano,
           f.nota AS nota,
           collect(DISTINCT g.nome) AS generos
    """
    registro = session.run(
        query,
        titulo=filme.titulo,
        ano=filme.ano,
        nota=filme.nota,
        sinopse=filme.sinopse,
        generos=filme.generos,
        diretor=filme.diretor,
    ).single()

    return registro.data()

@app.get("/generos", response_model=list[GeneroInfoOut], tags=["Gêneros"])
def listar_generos(session: Session = Depends(get_session)):
    query = """
        MATCH (g:Genero)
        OPTIONAL MATCH (f:Filme)-[:PERTENCE_A]->(g)
        RETURN g.nome AS nome, count(DISTINCT f) AS total_filmes
        ORDER BY total_filmes DESC, nome ASC
    """
    
    resultados = session.run(query)
    return [record.data() for record in resultados]
