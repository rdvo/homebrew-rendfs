# RendFS for Homebrew

Install [RendFS](https://github.com/rdvo/rendfs) and FFmpeg on Apple Silicon macOS or Ubuntu 24.04 (ARM64 / x86-64):

```sh
brew install rdvo/rendfs/rendfs
rendfs doctor
```

For speech, meaning and picture search, install the optional tools and local models:

```sh
brew install whisper-cpp llama.cpp
rendfs setup --pictures
rendfs index ./Footage
rendfs search "a herd of bison" --sheet matches.jpg
```

The formula uses versioned release builds and pinned SHA-256 checksums. See [installation notes](https://github.com/rdvo/rendfs/blob/main/docs/INSTALL.md) for platform support and [the main repository](https://github.com/rdvo/rendfs) for source, the demo and the agent skill.
