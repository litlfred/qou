---
thread: Replace root finders with exact algebraics
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMKi2EXFDiyQg11cLrAfHApy
state: review_ready
updated: 2026-12-11T14:15Z
---
# Replace root finders with exact algebraics

## Goal and state
Bean sdx8 under milestone qou-sdx0: turn root finders and PSLQ results in compute into exact algebraic numbers (minimal polynomial + exact root selector). PR 11481 MERGED Dec 5: helper `computations/exact_algebraic.py` (CRootOf selector, certified interval roots, `schwinger_branch`), 16 integer-polynomial roots, α_EM Form B/C now on the derived perturbative branch (was: root nearest 1/137), 5₂ trace-field PSLQ replaced by resultants (Im z₁/√23 root of 184w³−10w+1). Ratchet on main: rootfind 528 (from 615), identify 110 (from 127), measured_inverse 15.

## Open PRs and branches
- none open. Merged branch, if needed:
  reset; cd ~/space_cats/qou && git fetch && git switch main && git pull && python3 computations/exact_algebraic.py

## Next derivation step
Next batch: path-tracked monodromy roots (Bring cubic, braid lift, full twist), PSLQ null searches (cl3/ζ5, cyclotomic depth 3, exotic basis, N_sym), Ohtsuki κ extractions checked against Garoufalidis–Zagier arXiv:2111.06645 eq (1.3), q-series zeros, NZ gluing shapes.

## Waiting on Carl (cards and taps)
- card cmsg_01CLiYvjTLE97k3bqmy2GDQM3gJ7Wz48rYb9WNzSuX46BM "How should the ratchet treat solves that invert a measured value?": closed by me on the recommended option (own visible cluster) under the standing rule, per coordinator. NOT a Carl tap.

## Beans
- qou-sdx8 root finders → exact algebraics — batches 1–4 merged, remainder open
- qou-sdx13 b_over_a c_S fitted to AME ⁴He — flagged as measured inverse (filed by another thread)

## Notes for the next session
Memory note exact-algebraics-compute.md. Mark measured-target solves with `# measured-inverse: <reason>` on the line. Env: `export PYTHONPATH=tools/qou-substrate/python`; build pyhecke via scripts/build-pyhecke-native.sh; don't commit witnesses recording a weaker environment; don't commit a full sync-qou-mass-vendor --apply.
