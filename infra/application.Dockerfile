FROM python:3.15.2-slim-bookworm@sha256:498829c717b1e59fc42f0e7865eafe4e04ca0f70a3769d4ae70ba218df54507c

ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1 PIP_DISABLE_PIP_VERSION_CHECK=1
WORKDIR /opt/workbench
COPY requirements.txt ./requirements.txt
RUN python -m pip install --no-cache-dir --require-hashes --only-binary=:all: -r requirements.txt
COPY wheels/ ./wheels/
RUN python -m pip install --no-cache-dir --no-deps wheels/*.whl \
    && rm -r wheels
COPY build-inputs.json ./build-inputs.json
USER 10001:10001
EXPOSE 8000
ENTRYPOINT ["python", "-m", "uvicorn", "lims_eln_implementation.workbench.runtime:create_configured_app", "--factory", "--host", "0.0.0.0", "--port", "8000", "--no-access-log"]
