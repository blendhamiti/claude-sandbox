FROM node:26-trixie-slim

# Tools that Claude has access to.
RUN apt-get update && apt-get install -y --no-install-recommends \
        git ripgrep jq curl ca-certificates less procps unzip python3 python3-venv \
        build-essential cmake ninja-build pkg-config ccache patch \
        bison flex unzip zip \
        openjdk-21-jdk-headless maven \
        clang-format-18 \
    && rm -rf /var/lib/apt/lists/*

ENV PATH=$PATH:/home/node/.claude/tools/bin \
    CCACHE_DIR=/home/node/.claude/ccache \
    MAVEN_ARGS=-Dmaven.repo.local=/home/node/.claude/m2

RUN npm install -g --allow-scripts=@anthropic-ai/claude-code @anthropic-ai/claude-code \
    && claude --version

USER node
WORKDIR /home/node
RUN mkdir .claude-tmp

ENV DISABLE_AUTOUPDATER=1 \
    CLAUDE_CONFIG_DIR=/home/node/.claude \
    CLAUDE_CODE_TMPDIR=/home/node/.claude-tmp

ENTRYPOINT ["claude"]
