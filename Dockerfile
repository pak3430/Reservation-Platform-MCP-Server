# FastMCP Remote MCP Server Dockerfile
FROM python:3.12-slim

# 작업 디렉토리 설정
WORKDIR /app

# 시스템 패키지 업데이트
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# 의존성 파일 복사
COPY requirements.txt pyproject.toml ./

# Python 의존성 설치
RUN pip install --no-cache-dir -r requirements.txt

# 소스 코드 복사
COPY src/ ./src/
COPY data/ ./data/

# 포트 노출
EXPOSE 8000

# 환경 변수 설정
ENV TRANSPORT=http
ENV PORT=8000
ENV PYTHONUNBUFFERED=1

# 헬스 체크 (선택사항)
HEALTHCHECK --interval=30s --timeout=10s --start-period=5s --retries=3 \
  CMD python3 -c "import requests; requests.get('http://localhost:8000/', timeout=5)"

# 서버 실행
CMD ["python3", "-m", "src.server"]
