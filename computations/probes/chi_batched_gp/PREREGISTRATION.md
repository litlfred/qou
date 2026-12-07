# Preregistration — batched Geck–Pfeiffer characters (beans qou-mtx9, qou-za3q)

Written 2026-12-07, before any producer is changed. Thread "Batch the chi
computations"; owner card "Do all of these" on the bean scan.

## Change under test

Producers that loop over shapes calling `pyhecke_native.chi_q_via_gp(λ, n, w)`
once per shape are moved to one `pyhecke_native.chi_lambdas_via_gp(shapes, n, w)`
call per `(n, w)`. Both run the same Rust code path
(`crates/hecke-engine/src/geck_pfeiffer.rs`: `braid_to_hecke` →
`reduce_basis_to_minimal_length_complete` → trivial-rep guard → q-MN per shape);
the batched one does the reduction once instead of once per shape.

## Pass criteria (all exact; no tolerance anywhere)

- **P1 (kernel equality).** On every `(n, w, shapes)` the converted producers
  use (deuteron n = 6, triton/³He n = 9, ⁴He n = 12 atomic words, plus the
  small test words of the bridge-factor and catalogue harnesses), the batched
  output equals the per-shape output as Python objects: the same list of
  `(half_exp, coeff_str)` pairs in the same order, for every shape. One
  mismatch fails the change for that producer.
- **P2 (producer output).** Each converted producer, re-run before and after,
  writes the same witness / output bytes once wall-clock fields
  (`*_sec`, `*_secs`, `*_s`, `elapsed*`, `computedAt`, `timestamp`,
  `speedup*`) are removed. Values are compared as strings, never as floats.
- **P3 (no regression).** A producer is converted only if the batched path is
  not slower than its current path on this 4-core box (median of 3). PR #1952
  measured batched slower than threaded per-shape for ⁵Li (11.1 s vs 49.7 s),
  so the threaded catalogue sweep is measured, not assumed.

The speedup (bean estimate 12–77×) is **reported, not a pass criterion.**

## Levers named in the brief, and where they are exact

- **Row cap (qou-za3q / qou-e9le).** Exact only where the weight is the Wenzl
  level-2 y_λ (zero on > 2-row shapes, `TwoRowCapDerived`). It is applied only
  where the producer already skips those shapes; a producer whose witness lists
  every partition (e.g. the 77-partition ⁴He cache) keeps every partition,
  because dropping rows would change its output and fail P2. Plancherel-weighted
  producers (qou-za3q) have no vanishing weights and are not capped.
- **`pyhecke.support_split.factored_trace`.** Multiplicativity holds for the
  Markov trace, not for a single character χ^λ (a character of a parabolic
  product restricts by Littlewood–Richardson, not by product). It is used only
  where a producer's output is a Markov trace of a word with a support gap.
  Producers that emit per-λ characters are not changed by it.

## Left alone (the per-shape call is what they measure)

`derived_chi_catalogue_matrix_m_multi_a_benchmark`,
`derived_chi_catalogue_rust_gp_crosscheck`,
`derived_chi_catalogue_production_wire_demo`,
`probes/chi_q_via_gp_cost_explodes_with_n_not_dim_probe` and files that only
mention `chi_q_via_gp` in prose or audits.
