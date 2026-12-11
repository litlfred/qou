# Results — batched Geck–Pfeiffer characters (beans qou-mtx9, qou-za3q)

Preregistration: [`PREREGISTRATION.md`](PREREGISTRATION.md). 4-core cloud box, 2026-12-07.

## P1 — kernel equality: PASS

`batched_vs_per_shape_probe.py` → `batched_vs_per_shape.json`. The batched
output equals the per-shape output as Python objects on every case.

| word | n | letters | shapes | per-shape | batched | speedup |
|---|---:|---:|---:|---:|---:|---:|
| deuteron | 6 | 23 | 11 | 0.012 s | 0.003 s | 3.8× |
| triton | 9 | 35 | 30 | 0.74 s | 0.071 s | 10× |
| ³He | 9 | 35 | 30 | 0.89 s | 0.050 s | 18× |
| ⁴He | 12 | 47 | 77 | 466 s | 6.6 s | **71×** |
| n ≤ 6 test words | 3–6 | 3–4 | 3–11 | < 1 ms | < 1 ms | — |

Against the 4-thread per-shape sweep (`derived_chi_catalogue_parallel`), same
dict exactly: triton 0.24 s → 0.06 s, ⁴He 115.9 s → 6.6 s.

## P2 — producer output: PASS

Each producer run on `main` (worktree) and on this branch, same container;
`witness_diff_timing_stripped.py` drops wall-clock and provenance fields only
(`*_sec(s)`, `*seconds`, `speedup*`, `commitSha`, `scriptHash`, `cache_path`,
`engineVersion`, `environment`). Every value field is identical:

| producer | witnesses compared | result |
|---|---|---|
| `chi_via_rust_lossless.py D T 3He --fresh --backend gp` | 3 caches + general | identical |
| `chi_at_q0_via_matrix_m_mpfr.py D T 3He --fresh` | 3 caches + 3 summaries | identical (30/30 cross-check match) |
| `derived_chi_catalogue_consumer_q0.py` | 1 | identical |
| `derived_chi_catalogue_sweep.py --max-A 3` | 1 | identical |
| `chi_4he_via_rust_lossless.py` | 2 | identical, and identical to the committed witness; 448 s → 8 s wall |

Pre-existing, unchanged by this PR: `derived_chi_catalogue_consumer_q0.py`
fails its own assertion `consumer_q0_wire_in_agrees_with_rust` on `main` and
on the branch alike.

## P3 — no regression: PASS for every converted producer

Not converted, because the gain is nil or the per-shape call is the thing
measured: the n ≤ 6 bridge-factor harness (sub-millisecond either way),
the matrix-M benchmark harnesses that time Rust per shape
(`derived_chi_catalogue_matrix_m{,_numerical,_mpfr}` main,
`..._multi_a_benchmark`, `..._rust_gp_crosscheck`, `..._production_wire_demo`,
`probes/chi_q_via_gp_cost_explodes_with_n_not_dim_probe`), and
`block_swap_binding` (moved to the seminormal engine under qou-mtx9).

## The other two levers

- **Row cap.** Already applied where exact (`chi_via_rust_lossless`, Wenzl
  level 2). The ⁴He cache must list all 77 partitions, so it is not capped.
- **`support_split.factored_trace`.** Not applicable: every converted producer
  emits per-λ characters, and a character does not factor over a support gap
  (it restricts by Littlewood–Richardson); the factorisation is for the Markov
  trace. The atomic words also use every generator.
