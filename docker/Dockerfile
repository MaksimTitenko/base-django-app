FROM python:3.13-slim
COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

ENV PYTHONDONTWRITEBYTECODE 1
ENV WORK_DIR "/opt/project"

WORKDIR ${WORK_DIR}

COPY requirements ./requirements

RUN uv pip sync requirements/requirements.txt --system

COPY docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh
COPY . ${WORK_DIR}
RUN chmod +x /usr/local/bin/docker-entrypoint.sh

ENTRYPOINT ["/usr/local/bin/docker-entrypoint.sh"]
