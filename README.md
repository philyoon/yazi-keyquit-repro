# key-quit: one plugin's cancel skips the others

Two plugins subscribe to `key-quit`:

- `locker` needs async cleanup before Yazi exits. It cancels the quit (returns nil), does
  the work in a plugin job, then sends `quit` itself.
- `saver` saves state in its `key-quit` handler.

Preflight stops at the first handler that returns nil, and the order of handlers is not
defined. When `locker` runs first, `saver` never runs. The quit `locker` sends afterwards
comes from a plugin, not a key, so no hook fires for it.

## Run

Needs tmux. Uses only `cfg/` (`YAZI_CONFIG_HOME`), nothing from your own config.

```sh
./run.sh /path/to/yazi 5
```

Each run prints `quit=yes saver=ran` or `quit=yes saver=skipped`.

## Results

| Yazi | saver skipped |
|---|---|
| nightly a7293f9 (2026-11-29) | 2 of 3 runs |
| 26.9.1 | 2 of 6 runs |
