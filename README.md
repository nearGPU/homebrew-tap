# nearGPU Homebrew Tap

Official Apple Silicon macOS Homebrew tap for [nearGPU](https://github.com/nearGPU/neargpu) — scale-to-zero multi-provider GPU inference for open-weights models.

## Install

```bash
brew install neargpu/tap/neargpu
```

Installs prebuilt `arm64` binaries:

- `ngpu` — operator CLI (login, providers, models, deployments, keys, `node join`, `fleet`, `usage`)
- `neargpu-node-agent` — worker daemon and standby reverse-WebSocket Metal/gang runner
- `neargpu-gateway` — Rust scale-to-zero OpenAI (`/v1/chat/completions`) and Anthropic (`/v1/messages`) gateway

Workers use `llama-server` by default (`brew install llama.cpp`). See the [nearGPU documentation](https://github.com/nearGPU/neargpu#documentation) for local single-Mac, multi-Mac Thunderbolt `gang://`, and hybrid cloud GPU setups.
