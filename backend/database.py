import os
from dotenv import load_dotenv
from neo4j import GraphDatabase

# Carrega as variáveis do arquivo .env para o ambiente do Python
load_dotenv()

NEO4J_URI = os.getenv("NEO4J_URI")
NEO4J_USERNAME = os.getenv("NEO4J_USERNAME")
NEO4J_PASSWORD = os.getenv("NEO4J_PASSWORD")

if not all([NEO4J_URI, NEO4J_USERNAME, NEO4J_PASSWORD]):
    raise RuntimeError("Variáveis de ambiente do Neo4J não encontradas no arquivo .env")

# Cria o driver de conexão persistente com o Neo4J AuraDB
driver = GraphDatabase.driver(NEO4J_URI, auth=(NEO4J_USERNAME, NEO4J_PASSWORD))


def get_session():
    """Abre uma sessão do banco para a requisição e fecha automaticamente ao final."""
    with driver.session() as session:
        yield session


# Bloco executado apenas quando rodamos 'python database.py' direto no terminal
if __name__ == "__main__":
    driver.verify_connectivity()
    print("Conexão com o Neo4J AuraDB estabelecida com sucesso!")
    driver.close()