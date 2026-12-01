# Coffee Anytime: one image, built in three stages. Every base image is pinned by digest;
# the tag above each FROM says which version the digest is. Dependabot keeps them current.

# Stage 1, only to copy the uv binary from. Same uv version as in ci and on the laptop.
# ghcr.io/astral-sh/uv:0.12.4
FROM ghcr.io/astral-sh/uv:0.13.10@sha256:a3ea1357342c1a4bf9a0c53a3deb1b55379aefa037338d8113d5771efa01774f AS uv

# Stage 2: install the dependencies from the lockfile, and nothing else.
# python:3.14.7-slim-trixie
FROM python:3.15.1-slim-trixie@sha256:533b0b2f9b5d46fd097091cf826f27902f1d6c3bca714b6dc74551356aa97a51 AS build
COPY --from=uv /uv /usr/local/bin/uv
# Compile .pyc files now, copy files instead of linking, use the image's Python (never
# download one), and put the virtual environment at /app/.venv.
ENV UV_COMPILE_BYTECODE=1 \
    UV_LINK_MODE=copy \
    UV_PYTHON_DOWNLOADS=never \
    UV_PROJECT_ENVIRONMENT=/app/.venv
WORKDIR /app
COPY pyproject.toml uv.lock .python-version ./
# --locked: fail if uv.lock does not match pyproject.toml. --no-dev: no pytest, no httpx.
RUN uv sync --locked --no-dev

# Stage 3: what runs on Render. The same Python image, without uv and without build tools.
# python:3.14.7-slim-trixie
FROM python:3.15.1-slim-trixie@sha256:533b0b2f9b5d46fd097091cf826f27902f1d6c3bca714b6dc74551356aa97a51 AS runtime
# A user with no password, no home and no shell. The app's files stay owned by root, so the
# running app cannot change its own code.
RUN useradd --system --uid 10001 --no-create-home --shell /usr/sbin/nologin app
WORKDIR /app
COPY --from=build /app/.venv /app/.venv
COPY shop ./shop
ENV PATH="/app/.venv/bin:$PATH" \
    PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1
USER 10001
EXPOSE 8000
# Render sets PORT. 8000 is only the fallback for a local `docker run` without -e PORT.
# `exec` makes uvicorn process 1, so it receives Render's stop signal directly.
CMD ["sh", "-c", "exec uvicorn shop.main:app --host 0.0.0.0 --port \"${PORT:-8000}\""]
