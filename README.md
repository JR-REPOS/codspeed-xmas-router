# CodSpeed xMas — TanStack Router entry (private)

Candidate patch for the CodSpeed xMas Performance Challenge, Router project
(frozen at `0040662`), prepared in Muse's VM where the CLI submit route is
blocked. This repo exists only to run the submit from a private Codespace.

## Run it

1. Open this repo in a Codespace (Code → Codespaces → Create codespace).
2. In the terminal: `bash setup.sh`
3. Open the CodSpeed login link it prints and sign in.
4. Review the diff it shows, then answer `y` to submit.

The patch touches only allowed paths (`packages/router-core/src/**`):
search-param parsing, path helpers, param decoding, and small utils —
all semantics-preserving, tests passing locally.
