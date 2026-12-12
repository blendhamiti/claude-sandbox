# claude-sandbox

Run Claude Code in a docker container so that it can only access files in the folder where it's started.

See `claude-sandbox --help`.

## Install

Build the docker image:

```bash
docker build --pull --no-cache -t claude-sandbox .
```

Put the script on your path:

```bash
mkdir -p ~/.local/bin
cp claude-sandbox ~/.local/bin/
chmod +x ~/.local/bin/claude-sandbox
```

Set up Claude credentials:
```bash
claude-sandbox setup-token
security add-generic-password -a "$USER" -s claude-sandbox -w
```

## Update

```bash
docker build --pull --no-cache -t claude-sandbox .
docker image prune -f
cp claude-sandbox ~/.local/bin/
```
