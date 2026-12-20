# Results (2026-12-18): run once, after PREREGISTRATION.md (commit f418fd2e19)

Command (from `computations/`): `PYTHONPATH=../tools/qou-substrate/python:.:substrate python3 probes/octahedral_edge_label/edge_label_probe.py`. Witness `edge-label.witness.json`, q₀ proton pin, 60 dps.

| check | result |
|---|---|
| E1 P₀, P₁ idempotent and orthogonal; e² = [2]e | residuals ≤ 1.3e-60; bond channel weights ([2], 0) = (2.0109, 0) |
| E2 Z_oct, all edges j = 0 | 1 exactly |
| E3 Z_tet, all edges j = 0 | 1 exactly |
| E4 n_eff, all edges j = 1 | 2.2647 (reproduces #11853) |
| E5 octahedron with the bond on every edge, summed over channels | [2]^12 = 4371.97… exactly (relative difference 0) |

All five predictions held. Under the cup–cap ruling a bonded edge carries only j = 0, the Turaev–Viro
octahedron then equals its 12 bond amplitudes and nothing more, and the same holds for a bonded
tetrahedron. A Turaev–Viro cell energy (n_eff = 2.26 at j = 1) exists only in the channel the bond
projects out.
