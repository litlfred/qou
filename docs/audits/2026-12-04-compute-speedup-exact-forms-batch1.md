# Compute speed-up with exact forms, batch 1 (2026-12-04)

Issue #11190. Thread "Speed up compute with exact formulas".

## Goal and rule

Make the computations that feed `ACCURACY.md` faster, and replace large sums and
numerical approximations with exact closed forms where one exists. No scored number
may change silently. The old code stays as a labelled reference.

## Profile (measured this session, 4-core container, mpmath 1.4.1)

Ranked by recorded `durationMs` over 3,150 committed witnesses, the slowest are
research probes (Hutchinson Gram trace 11,037 s, symbolic NF magic 3,926 s, k4 colour
tower 2,229 s). Of the producers that `scripts/generate-accuracy-scorecard.py` reads, two
were profiled with `cProfile`:

| producer | wall (old) | where the time goes |
|---|---:|---|
| `tetrahedral_3d_electrical_stokes_binding_table_probe.py` | 43 s | `eval_nuclide_3d` (3,971 calls, ~46 % of profiled time: one mpf multiply-add per simplex and per proton pair); `cholesky_trace_inv_mp` (12 calls, ~27 %); `precompute_complex_for_a` (~15 %) |
| `watson_cserti_fcc_greens_coulomb_probe.py` | 34 s | 76 × 152 Gauss–Legendre polar grid build (14 s), quadrature of 57 lattice sites (11 s), Thomson ground-state search (16 s) |

## Literature check (before any closed form)

- FCC lattice Green function at the singular point. Watson (1939):
  `G(0,0,0) = (√3/π²) K(k)²`, `k = sin(π/12)`. Joyce (1998, and Joyce, Delves, Zucker 2003)
  and Asad, [arXiv:1210.4725](https://arxiv.org/pdf/1210.4725): every lattice value has the
  form `r₁ G(0) + r₂ /(π² G(0)) + r₃` with rational `r_i`. Asad eq. (11)–(12) gives the axis
  `G(2n,0,0)` exactly by the three-term recurrence
  `(2n+1) U(n+1) − 12n U(n) − 3(2n−1) U(n−1) = 0`, and cites Inoue and Morita for the fact
  that `G(0,0,0)`, `G(2,0,0)`, `G(2,2,0)` determine all sites. Mamedov,
  [arXiv:1205.1359](https://arxiv.org/pdf/1205.1359), gives a series, not a recurrence.
  Library holds Guttmann, *Lattice Green functions in all dimensions* (`library/arxiv-1004.1435v1`),
  which treats the FCC at `z = 1` but not the general-site recurrence.
- Integer grouping of the tetrahedral sums is not a new identity: each simplex weight is a
  function of its vertices' degrees only, so the sum regroups exactly by degree tuple. No
  literature is needed beyond the code's own definition.

## Preregistration (written before the new code ran)

1. Tetrahedral table. The grouped evaluator `eval_nuclide_3d` must agree with the old
   per-simplex loop, now `eval_nuclide_3d_reference`, to relative `1e-75` on every mpf field,
   on all `A ≤ 12` nuclides and every 25th heavier one (`--reference-all` checks every
   nuclide). Every serialized number in the witness must be byte-identical to a run of the
   old code in the same container. Pass/fail is that diff.
2. Watson FCC. A closed-form site table replaces the quadrature only if, for every site the
   probe uses, the exact triple `(r₁, r₂, r₃)` satisfies the 12-neighbour Poisson equation
   `12 G(r) − Σ G(r+e) = 4 δ_{r,0}` exactly over ℚ, and agrees with the quadrature to 80 digits.

## Results

### 1. Tetrahedral table: done, all numbers byte-identical

- Old code 43 s, new code 29 s (same container, same mpmath).
- New assertion `grouped_evaluator_matches_per_simplex_reference`: max relative deviation
  `6.8e-85` over 214 nuclides (tolerance `1e-75`).
- Witness diff old run vs new run, all volatile keys excluded: zero changed values. The only
  difference is the added assertion. No `ACCURACY.md` row moves.
- What remains slow: `cholesky_trace_inv_mp` (`Tr((I + β L)^{-1})` for a general graph has no
  closed form; a faster exact route would be ball arithmetic, batch 2).

### 2. Watson FCC: closed form not shipped, finding recorded

- PSLQ against `{G(0), 1/(π² G(0)), 1}` on the 110-dps quadrature (error ~`1e-89`) returned
  a triple for all 489 sites with `l ≤ 16`. Checked exactly over ℚ against the Poisson
  equation, the triples are consistent on 86 sites and inconsistent on 322 (81 sit on the
  table boundary). The failures start at `l = 7`: the true rationals there outgrow what
  89 digits can identify. So PSLQ at the probe's precision is not a source of exact values
  past `l ≈ 6`.
- Small sites that pass both checks (exact, and match Asad's axis recurrence where they
  overlap), as `(r₁, r₂, r₃)`:
  `(1,1,0)`: `(1, 0, −1/3)`; `(2,0,0)`: `(−1/3, 1, 0)`; `(2,1,1)`: `(−1/3, −2, 2/3)`;
  `(2,2,0)`: `(9, 6, −16/3)`; `(2,2,2)`: `(−3, 15, −2)`; `(3,1,0)`: `(−5/3, 5, −1/3)`;
  `(3,2,1)`: `(−25/3, −29, 31/3)`; `(3,3,0)`: `(145, 186, −107)`; `(4,0,0)`: `(25/9, −16/3, 0)`;
  `(4,2,0)`: `(13/9, 275/3, −64/3)`. These are identified and verified, not derived.
- The Poisson equation plus the exact axis values do not determine the interior sites:
  measured by elimination mod `10⁹+7` at `L = 8, 10, 12`, the null space reaches sites as
  small as `(2,2,2)`. A further recurrence (the Inoue–Morita relations, from the derivative
  in `w`) is needed. Since the probe needs sites up to `l = 16` for the mirror-nucleus Coulomb
  sums, a partial table would not remove the quadrature grid, so nothing was changed.
- Next step, if wanted: implement the Inoue–Morita recurrence over ℚ (seeds `G(0)`, `G(2,0,0)`,
  `G(2,2,0)`), check it against the 86 consistent sites, then replace the grid. That would take
  this probe from 34 s to about 17 s (the Thomson search remains).

### 3. Batch 2: caching inside the shared simplicial module, all numbers byte-identical

Two changes in `computations/tetrahedral_3d_simplicial_binding.py`, the second also in
`computations/probes/coulomb_shape_factor_qbessel_probe.py`:

- The cap roots in `precompute_complex_for_a` are memoised by the ordered tuple of effective
  vertex degrees, keeping the operand order, so every root is the same mpf as before.
- The Hahn–Exton prefactor `(Q^{ν+1};Q)_∞ / (Q;Q)_∞` does not depend on the lattice point, so
  it is computed once per `(ν, step)` and reused (`_qp_ratio`, recomputed if the working
  precision rises). The series part is unchanged.

Preregistered check: same as item 1, a witness diff against the old code in the same container,
volatile keys excluded. Measured:

| producer | old | new | witness diff |
|---|---:|---:|---|
| `tetrahedral_3d_electrical_stokes_binding_table_probe.py` | 29 s | 25 s | 0 values changed |
| `mass_table_comprehensive.py` | 41 s | 26 s | 0 values changed |
| `coulomb_shape_factor_qbessel_probe.py` | 38 s | 4 s | 0 values changed |

The committed Coulomb witness differs from both runs in number formatting only (`0.5` against
`0.500…0`, one trailing zero), so that witness is left as committed. No `ACCURACY.md` row moves.

## Process change

`skills/local/compute-author.md` §5.0: never a bare `json.dump` in a script that imports
mpmath; write through `qou_substrate.witness.atomic_write_json`. The
`mpf_json_encoder_audit.py` ratchet only allows its baseline to shrink.
