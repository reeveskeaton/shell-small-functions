# shell-small-functions

Small bash functions for everyday directory work: make a path and enter it, move up several levels, and check whether a file is larger than a limit. The entry point is a `.bashrc` snippet, and a small TOML file holds the default size warning.

## Quick start

Clone the repository and source the entry file:

```sh
git clone https://github.com/reeveskeaton/shell-small-functions.git
cd shell-small-functions
source .bashrc
```

The `.bashrc` file finds its own directory, loads the functions, and reads `config.toml`. It is safe to source more than once.

## Try the functions

```sh
mkcd /tmp/demo/project
pwd
```

Output:

```
/tmp/demo/project
```

Move back up two levels:

```sh
cdup 2
pwd
```

Output:

```
/tmp
```

Check a file size:

```sh
printf 'hello' > /tmp/note.txt
file_size_bytes /tmp/note.txt
```

Output:

```
5
```

## What is included

- `mkcd <dir>` creates the full path and changes into it.
- `cdup [levels]` moves up one or more parent directories.
- `file_size_bytes <file>` prints the byte count.
- `is_large_file <file> [bytes]` returns success when the file is over the limit.
- `list_large_files [dir] [bytes]` lists files over the limit in one directory.

The default limit comes from `SIZE_WARN_MB`. If the variable is unset, the functions use 10 MB.

## Configuration

`config.toml` is flat key/value data:

```toml
size_warn_mb = 10
prompt_gap = 2
```

`lib/config_loader.sh` reads those keys and exports them. It handles simple values only; nested TOML tables are not part of this project.

## Tests

Run the shell test script:

```sh
bash tests/run_tests.sh
```

It uses temporary directories and checks the helpers, the size boundary, and the config defaults.

## Notes

The functions use Bash features such as `[[ ]]` and `BASH_SOURCE`. Keep the repository somewhere stable and source `.bashrc` from your normal profile. No network access or package install is required.

## License

MIT. See `LICENSE`.
