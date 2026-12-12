FROM node:26-trixie-slim

# Tools for Claude.
RUN apt-get update && apt-get install -y --no-install-recommends \
        git ripgrep jq curl ca-certificates less procps unzip python3 python3-venv \
    && rm -rf /var/lib/apt/lists/*

RUN npm install -g --allow-scripts=@anthropic-ai/claude-code @anthropic-ai/claude-code \
    && claude --version

USER node
WORKDIR /home/node
RUN mkdir .claude-tmp

ENV DISABLE_AUTOUPDATER=1 \
    CLAUDE_CONFIG_DIR=/home/node/.claude \
    CLAUDE_CODE_TMPDIR=/home/node/.claude-tmp

ENTRYPOINT ["claude"]
