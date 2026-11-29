import os
import sys
import uvicorn

# Ensure project root and backend/ are on sys.path
ROOT_DIR = os.path.dirname(os.path.abspath(__file__))
BACKEND_DIR = os.path.join(ROOT_DIR, "backend")
for p in [ROOT_DIR, BACKEND_DIR]:
    if p not in sys.path:
        sys.path.insert(0, p)

# Run ChromaDB PDF ingestion if vector store isn't indexed yet
try:
    from rag_app.ingest import run_ingestion, CHROMA_DB_DIR
    if not os.path.exists(CHROMA_DB_DIR) or not os.listdir(CHROMA_DB_DIR):
        print("🔄 Running initial ChromaDB document ingestion...")
        run_ingestion()
except Exception as e:
    print(f"⚠️ Note during initial ingestion check: {e}")

from backend.main import app

if __name__ == "__main__":
    port = int(os.environ.get("PORT", 7860))
    uvicorn.run(app, host="0.0.0.0", port=port)
