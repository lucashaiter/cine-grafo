// ============================================================================
// 0. REGRAS DE UNICIDADE (CONSTRAINTS)
// ============================================================================
CREATE CONSTRAINT filme_titulo_unico IF NOT EXISTS
FOR (f:Filme) REQUIRE f.titulo IS UNIQUE;

CREATE CONSTRAINT pessoa_nome_unico IF NOT EXISTS
FOR (p:Pessoa) REQUIRE p.nome IS UNIQUE;

CREATE CONSTRAINT genero_nome_unico IF NOT EXISTS
FOR (g:Genero) REQUIRE g.nome IS UNIQUE;

// ============================================================================
// 1. NÓS DE GÊNERO (10)
// ============================================================================
MERGE (gFiccao:Genero {nome: "Ficção Científica"})
MERGE (gAcao:Genero {nome: "Ação"})
MERGE (gDrama:Genero {nome: "Drama"})
MERGE (gCrime:Genero {nome: "Crime"})
MERGE (gFaroeste:Genero {nome: "Faroeste"})
MERGE (gHistoria:Genero {nome: "História"})
MERGE (gAventura:Genero {nome: "Aventura"})
MERGE (gComedia:Genero {nome: "Comédia"})
MERGE (gFantasia:Genero {nome: "Fantasia"})
MERGE (gSuspense:Genero {nome: "Suspense"})

// ============================================================================
// 2. NÓS DE FILMES (12)
// ============================================================================
MERGE (fOrigem:Filme {titulo: "A Origem"})
SET fOrigem.ano = 2010,
    fOrigem.nota = 8.8,
    fOrigem.sinopse = "Um ladrão que rouba segredos corporativos através do uso da tecnologia de compartilhamento de sonhos recebe a tarefa inversa de plantar uma ideia."

MERGE (fInterestelar:Filme {titulo: "Interestelar"})
SET fInterestelar.ano = 2014,
    fInterestelar.nota = 8.7,
    fInterestelar.sinopse = "Uma equipe de exploradores viaja através de um buraco de minhoca no espaço na tentativa de garantir a sobrevivência da humanidade."

MERGE (fOppenheimer:Filme {titulo: "Oppenheimer"})
SET fOppenheimer.ano = 2023,
    fOppenheimer.nota = 8.3,
    fOppenheimer.sinopse = "A história do cientista americano J. Robert Oppenheimer e seu papel no desenvolvimento da bomba atômica."

MERGE (fDjango:Filme {titulo: "Django Livre"})
SET fDjango.ano = 2012,
    fDjango.nota = 8.5,
    fDjango.sinopse = "Com a ajuda de um caçador de recompensas alemão, um escravo liberto parte para resgatar sua esposa de um fazendeiro brutal."

MERGE (fPulp:Filme {titulo: "Pulp Fiction"})
SET fPulp.ano = 1994,
    fPulp.nota = 8.9,
    fPulp.sinopse = "As vidas de dois assassinos da máfia, um boxeador, um gângster e sua esposa se entrelaçam em quatro histórias de violência e redenção."

MERGE (fLobo:Filme {titulo: "O Lobo de Wall Street"})
SET fLobo.ano = 2013,
    fLobo.nota = 8.2,
    fLobo.sinopse = "Baseado na história real de Jordan Belfort, desde sua ascensão como corretor da bolsa até sua queda envolvendo crime e corrupção."

MERGE (fBatman:Filme {titulo: "Batman: O Cavaleiro das Trevas"})
SET fBatman.ano = 2008,
    fBatman.nota = 9.0,
    fBatman.sinopse = "Com a ajuda do tenente Jim Gordon e do promotor Harvey Dent, Batman enfrenta o caos provocado pelo criminoso conhecido como Coringa."

MERGE (fDuna:Filme {titulo: "Duna"})
SET fDuna.ano = 2021,
    fDuna.nota = 8.0,
    fDuna.sinopse = "O jovem Paul Atreides precisa viajar para o planeta mais perigoso do universo para garantir o futuro de sua família e de seu povo."

MERGE (fBarbie:Filme {titulo: "Barbie"})
SET fBarbie.ano = 2023,
    fBarbie.nota = 6.8,
    fBarbie.sinopse = "Depois de ser expulsa da Barbielândia por ser uma boneca de aparência menos do que perfeita, Barbie parte para o mundo humano."

MERGE (fHollywood:Filme {titulo: "Era Uma Vez em... Hollywood"})
SET fHollywood.ano = 2019,
    fHollywood.nota = 7.6,
    fHollywood.sinopse = "Um ator de televisão em decadência e seu dublê buscam encontrar seu espaço na indústria cinematográfica de Los Angeles em 1969."

MERGE (fAssassinos:Filme {titulo: "Assassinos da Lua das Flores"})
SET fAssassinos.ano = 2023,
    fAssassinos.nota = 7.6,
    fAssassinos.sinopse = "Membros da tribo indígena Osage são assassinados sob circunstâncias misteriosas na década de 1920, provocando uma grande investigação do FBI."

MERGE (fOito:Filme {titulo: "Os Oito Odiados"})
SET fOito.ano = 2015,
    fOito.nota = 7.8,
    fOito.sinopse = "Durante uma nevasca em Wyoming, oito desconhecidos buscam abrigo em uma cabana e descobrem conexões mortais entre si."

// ============================================================================
// 3. NÓS DE PESSOAS (18)
// ============================================================================
MERGE (pNolan:Pessoa {nome: "Christopher Nolan"}) SET pNolan.nascimento = 1970
MERGE (pTarantino:Pessoa {nome: "Quentin Tarantino"}) SET pTarantino.nascimento = 1963
MERGE (pScorsese:Pessoa {nome: "Martin Scorsese"}) SET pScorsese.nascimento = 1942
MERGE (pVilleneuve:Pessoa {nome: "Denis Villeneuve"}) SET pVilleneuve.nascimento = 1967
MERGE (pGreta:Pessoa {nome: "Greta Gerwig"}) SET pGreta.nascimento = 1983
MERGE (pDiCaprio:Pessoa {nome: "Leonardo DiCaprio"}) SET pDiCaprio.nascimento = 1974
MERGE (pCillian:Pessoa {nome: "Cillian Murphy"}) SET pCillian.nascimento = 1976
MERGE (pAnne:Pessoa {nome: "Anne Hathaway"}) SET pAnne.nascimento = 1982
MERGE (pMatthew:Pessoa {nome: "Matthew McConaughey"}) SET pMatthew.nascimento = 1969
MERGE (pMargot:Pessoa {nome: "Margot Robbie"}) SET pMargot.nascimento = 1990
MERGE (pSamuel:Pessoa {nome: "Samuel L. Jackson"}) SET pSamuel.nascimento = 1948
MERGE (pWaltz:Pessoa {nome: "Christoph Waltz"}) SET pWaltz.nascimento = 1956
MERGE (pBale:Pessoa {nome: "Christian Bale"}) SET pBale.nascimento = 1974
MERGE (pLedger:Pessoa {nome: "Heath Ledger"}) SET pLedger.nascimento = 1979
MERGE (pTimothee:Pessoa {nome: "Timothée Chalamet"}) SET pTimothee.nascimento = 1995
MERGE (pGosling:Pessoa {nome: "Ryan Gosling"}) SET pGosling.nascimento = 1980
MERGE (pBrad:Pessoa {nome: "Brad Pitt"}) SET pBrad.nascimento = 1963
MERGE (pDeNiro:Pessoa {nome: "Robert De Niro"}) SET pDeNiro.nascimento = 1943

// ============================================================================
// 4. RELACIONAMENTOS: FILMES -> GÊNEROS (:PERTENCE_A)
// ============================================================================
MERGE (fOrigem)-[:PERTENCE_A]->(gFiccao)
MERGE (fOrigem)-[:PERTENCE_A]->(gAcao)
MERGE (fInterestelar)-[:PERTENCE_A]->(gFiccao)
MERGE (fInterestelar)-[:PERTENCE_A]->(gDrama)
MERGE (fOppenheimer)-[:PERTENCE_A]->(gDrama)
MERGE (fOppenheimer)-[:PERTENCE_A]->(gHistoria)
MERGE (fDjango)-[:PERTENCE_A]->(gFaroeste)
MERGE (fDjango)-[:PERTENCE_A]->(gDrama)
MERGE (fPulp)-[:PERTENCE_A]->(gCrime)
MERGE (fPulp)-[:PERTENCE_A]->(gDrama)
MERGE (fLobo)-[:PERTENCE_A]->(gDrama)
MERGE (fLobo)-[:PERTENCE_A]->(gCrime)
MERGE (fBatman)-[:PERTENCE_A]->(gAcao)
MERGE (fBatman)-[:PERTENCE_A]->(gCrime)
MERGE (fBatman)-[:PERTENCE_A]->(gDrama)
MERGE (fDuna)-[:PERTENCE_A]->(gFiccao)
MERGE (fDuna)-[:PERTENCE_A]->(gAventura)
MERGE (fBarbie)-[:PERTENCE_A]->(gComedia)
MERGE (fBarbie)-[:PERTENCE_A]->(gFantasia)
MERGE (fHollywood)-[:PERTENCE_A]->(gComedia)
MERGE (fHollywood)-[:PERTENCE_A]->(gDrama)
MERGE (fAssassinos)-[:PERTENCE_A]->(gCrime)
MERGE (fAssassinos)-[:PERTENCE_A]->(gDrama)
MERGE (fAssassinos)-[:PERTENCE_A]->(gHistoria)
MERGE (fOito)-[:PERTENCE_A]->(gFaroeste)
MERGE (fOito)-[:PERTENCE_A]->(gCrime)
MERGE (fOito)-[:PERTENCE_A]->(gSuspense)

// ============================================================================
// 5. RELACIONAMENTOS: DIREÇÃO (:DIRIGIU)
// ============================================================================
MERGE (pNolan)-[:DIRIGIU]->(fOrigem)
MERGE (pNolan)-[:DIRIGIU]->(fInterestelar)
MERGE (pNolan)-[:DIRIGIU]->(fOppenheimer)
MERGE (pNolan)-[:DIRIGIU]->(fBatman)
MERGE (pTarantino)-[:DIRIGIU]->(fDjango)
MERGE (pTarantino)-[:DIRIGIU]->(fPulp)
MERGE (pTarantino)-[:DIRIGIU]->(fHollywood)
MERGE (pTarantino)-[:DIRIGIU]->(fOito)
MERGE (pScorsese)-[:DIRIGIU]->(fLobo)
MERGE (pScorsese)-[:DIRIGIU]->(fAssassinos)
MERGE (pVilleneuve)-[:DIRIGIU]->(fDuna)
MERGE (pGreta)-[:DIRIGIU]->(fBarbie)

// ============================================================================
// 6. RELACIONAMENTOS: ATUAÇÃO (:ATUOU_EM)
// ============================================================================
MERGE (pDiCaprio)-[:ATUOU_EM {personagem: "Dom Cobb"}]->(fOrigem)
MERGE (pCillian)-[:ATUOU_EM {personagem: "Robert Fischer"}]->(fOrigem)
MERGE (pMatthew)-[:ATUOU_EM {personagem: "Cooper"}]->(fInterestelar)
MERGE (pAnne)-[:ATUOU_EM {personagem: "Amelia Brand"}]->(fInterestelar)
MERGE (pTimothee)-[:ATUOU_EM {personagem: "Tom (jovem)"}]->(fInterestelar)
MERGE (pCillian)-[:ATUOU_EM {personagem: "J. Robert Oppenheimer"}]->(fOppenheimer)
MERGE (pDiCaprio)-[:ATUOU_EM {personagem: "Calvin Candie"}]->(fDjango)
MERGE (pWaltz)-[:ATUOU_EM {personagem: "Dr. King Schultz"}]->(fDjango)
MERGE (pSamuel)-[:ATUOU_EM {personagem: "Jules Winnfield"}]->(fPulp)
MERGE (pTarantino)-[:ATUOU_EM {personagem: "Jimmie Dimmick"}]->(fPulp)
MERGE (pDiCaprio)-[:ATUOU_EM {personagem: "Jordan Belfort"}]->(fLobo)
MERGE (pMargot)-[:ATUOU_EM {personagem: "Naomi Lapaglia"}]->(fLobo)
MERGE (pBale)-[:ATUOU_EM {personagem: "Bruce Wayne / Batman"}]->(fBatman)
MERGE (pLedger)-[:ATUOU_EM {personagem: "Coringa"}]->(fBatman)
MERGE (pCillian)-[:ATUOU_EM {personagem: "Dr. Jonathan Crane / Espantalho"}]->(fBatman)
MERGE (pTimothee)-[:ATUOU_EM {personagem: "Paul Atreides"}]->(fDuna)
MERGE (pMargot)-[:ATUOU_EM {personagem: "Barbie"}]->(fBarbie)
MERGE (pGosling)-[:ATUOU_EM {personagem: "Ken"}]->(fBarbie)
MERGE (pDiCaprio)-[:ATUOU_EM {personagem: "Rick Dalton"}]->(fHollywood)
MERGE (pBrad)-[:ATUOU_EM {personagem: "Cliff Booth"}]->(fHollywood)
MERGE (pMargot)-[:ATUOU_EM {personagem: "Sharon Tate"}]->(fHollywood)
MERGE (pDiCaprio)-[:ATUOU_EM {personagem: "Ernest Burkhart"}]->(fAssassinos)
MERGE (pDeNiro)-[:ATUOU_EM {personagem: "William Hale"}]->(fAssassinos)
MERGE (pSamuel)-[:ATUOU_EM {personagem: "Major Marquis Warren"}]->(fOito);