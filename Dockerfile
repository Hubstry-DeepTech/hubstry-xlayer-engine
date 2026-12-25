# Imagens da Chainguard (organização hubstry.dev no cgr.dev). Baixar exige acesso à organização.
# A versão -dev tem pip e compilador e fica só na montagem; a imagem final não tem shell nem gerenciador de pacotes.
ARG PYTHON_IMAGE=cgr.dev/hubstry.dev/python:3.12

FROM ${PYTHON_IMAGE}-dev AS build
USER root
RUN python -m venv /venv
COPY requirements.txt ./
RUN /venv/bin/pip install --no-cache-dir -r requirements.txt

FROM ${PYTHON_IMAGE}
WORKDIR /app
COPY --from=build /venv /venv
COPY . .

# Roda sem root (usuário nonroot da imagem)
USER 65532

ENV PATH=/venv/bin:/usr/local/bin:/usr/bin:/bin \
    PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PORT=8080
EXPOSE 8080

ENTRYPOINT []
CMD ["python", "main.py"]
