from typing import Optional
from pydantic import BaseModel, Field


class AtuacaoOut(BaseModel):
    ator: str
    personagem: Optional[str] = None


class FilmeResumoOut(BaseModel):
    titulo: str
    ano: int
    nota: float
    generos: list[str] = []


class FilmeDetalheOut(FilmeResumoOut):
    sinopse: Optional[str] = None
    diretores: list[str] = []
    elenco: list[AtuacaoOut] = []


class FilmeCreateIn(BaseModel):
    titulo: str = Field(..., min_length=1, examples=["Matrix"])
    ano: int = Field(..., ge=1888, le=2100, examples=[1999])
    nota: float = Field(..., ge=0.0, le=10.0, examples=[8.7])
    sinopse: str = Field(..., min_length=5)
    generos: list[str] = Field(..., min_length=1, examples=[["Ficção Científica", "Ação"]])
    diretor: Optional[str] = Field(default=None, examples=["Lana Wachowski"])


class RecomendacaoOut(BaseModel):
    titulo: str
    ano: int
    nota: float
    conexoes: list[str]
    pontuacao: int

class GeneroInfoOut(BaseModel):
    nome: str
    total_filmes: int