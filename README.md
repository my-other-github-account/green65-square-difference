# Green65.green_65

Complete Lean proof tree adapted from OpenAI's SquareDifference in [openai/math](https://github.com/openai/math/tree/3344da59991ed94f9ba711217b29c1d760badfa6/lean), under Apache-2.0. Adaptation includes a pinned-Mathlib port, contraposition and constant absorption, common statistic, and explicit implication interfaces sized for the registry. Not a new proof of the original mathematics.

Four reductions each use their own H1/H2. Follow the right branch until its final two terminal proofs; each left branch is proved directly. All five leaves and four implications have individual kernel receipts. This repository does not attest to production registration or credit.

Replay in a clean disposable Linux environment with git, Python 3, elan and cached pinned Mathlib. Start from this checkout; set `OMA_FC` to an absolute disposable formal-conjectures checkout at `9097e2f90e66d2f6244209cb1c07f7120d17ec53`, with its pinned dependencies and cache installed. Run `bash replay.sh` (do not use a shared writable FC tree). The included receipts were produced with 6 GiB, no swap and two CPUs each.
