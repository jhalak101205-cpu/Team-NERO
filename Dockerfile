FROM python:3.11-slim

# Set up working directory and writable cache directories for Hugging Face Spaces (non-root user 1000)
WORKDIR /app
ENV HF_HOME=/app/.cache/huggingface
ENV SENTENCE_TRANSFORMERS_HOME=/app/.cache/sentence_transformers
ENV PYTHONUNBUFFERED=1

# Install Python dependencies (use CPU-only torch first to keep image fast and lightweight)
COPY requirements.txt .
RUN pip install --no-cache-dir torch --index-url https://download.pytorch.org/whl/cpu && \
    pip install --no-cache-dir -r requirements.txt

# Copy backend and RAG application code
COPY rag_app ./rag_app
COPY backend ./backend

# Pre-download embedding model and index PDFs into ChromaDB during build
RUN python rag_app/ingest.py && \
    chmod -R 777 /app

# Hugging Face Spaces default port
EXPOSE 7860

WORKDIR /app/backend
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "7860"]
