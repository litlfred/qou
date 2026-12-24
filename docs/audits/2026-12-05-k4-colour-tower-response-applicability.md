# Does the response-matrix / Schur route speed up the K4 colour tower? (Option 3)

Scope-(a) negative: the Schur/response-matrix tools tried here do not apply to this probe as written. Not a structural exclusion.

## Evidence
- `computations/probes/k4_colour_tower_slots_k2/k4_colour_tower_slots_k2_probe.py` builds products of Hecke seminormal letter matrices per block and takes traces (`step_core_blocks`, boundary matrices U, Q). Searching the file for linear solves, inverses or determinants finds none (the only text hit for "solve" is `resolve()` in a path line). The cost is repeated matrix products and memory, not elimination.
- The blocks are Hecke-algebra representation matrices, not graph Laplacians; the Kron/Schur reduction, response matrix and bordered inverse (PRs 12006, 12016) have no linear system here to reduce.
- The streaming patch `/mnt/project-files/compute-speedup/k4-parallel-streaming.patch` (generator `iter_core_blocks`, one block alive at a time, process pool) is a memory/parallelism change. `git apply --check` against current main fails at hunk 1 (the file changed in f7a1a71c9), so it needs a rebase by its author before landing.

## What would change this
A Laplacian-type reformulation of the trace (e.g. a transfer-matrix chain over a graph) could use sequential Schur elimination (qou-mesh 4589277d8). None exists in this probe. Nothing speculative is wired in.
