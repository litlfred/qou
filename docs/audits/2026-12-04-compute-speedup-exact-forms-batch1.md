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

### 4. Watson FCC: exact table derived; switching the probe moves a scored row (owner decision)

**Literature.** Asad (arXiv:1210.4725, eq. 11–12) gives the axis `G(2n,0,0)` exactly. Joyce and
Delves (J. Stat. Phys. 145, 2011) give a five-term recurrence in `n` for general `w` (abstract only,
paywalled). Inoue (J. Math. Phys. 15, 1974) and Morita (J. Phys. A 8, 1975) are cited for
"`G000`, `G200`, `G220` determine all sites", but no readable page states the general recurrence.
Zhugayevych (J. Phys. A 58, 2025, eq. 27–28) gives the generic extra identity: integration by parts
in the Fourier variable. He calls its use on face-centred lattices "unclear".

**Derivation.** With `H(r) = (1/π³)∫cos…/(3−λ)²` (fixed up to an additive constant, gauge
`H(0)=0`), integrating `∂_{k_i}` over the torus gives `4 r_i G(r) + Σ_e e_i H(r+e) = 0`, and `H`
obeys `12H − ΣH = 4G`. Together with the Poisson equation, these fix every site strictly inside the
box `max|r_i| ≤ L` from `G(0)` and `G(2,0,0)` alone. This was measured by modular rank at
`L = 6, 10, 14`: the undetermined values all lie on the outer face. So `G(2,2,0)` is not needed as a
seed. Code: `computations/fcc_lattice_green_exact.py`, an exact sparse elimination over ℚ, which
takes 0.3 s for the 489 sites with `max|r_i| ≤ 16`.

**Checks (preregistered as item 2):**
- Poisson holds exactly over ℚ at every interior site.
- The axis values equal Asad's recurrence exactly for `n ≤ 8`.
- All ten triples previously identified by PSLQ are reproduced. They are now derived.
- Against the probe's 76 × 152 quadrature, the worst difference is `5.8e-70`, at (16,16,0).
  Against a 110 × 220 quadrature, it is under `1.7e-110` at every site. So the 76 × 152 grid is
  the inexact side, and the 80-digit agreement in the preregistration holds against the finer grid.

**Finding: the Thomson minimiser picks ground states by rounding noise.** For more than 16 sites
the probe uses a single greedy start plus single swaps. The greedy key compared raw potentials,
with no tolerance, so sites tied by symmetry were separated by noise. Measured on 39K/39Ca:
- The exact table alone flips the Watson state for Z = 20.
- A tolerance-aware tie-break alone flips the continuum state.
- In both cases the single start stops in a higher local minimum than the lowest one found from
  all 39 seeds.

A multi-start version (every site as a seed up to 64 sites, keeping the lowest energy, ties broken
lexicographically) gives:

| row | committed | multi-start + exact table |
|---|---:|---:|
| Watson mirror median error | 6.07 % | 5.69 % |
| Watson mirror mean error | 7.58 % | 7.38 % |
| 39K/39Ca Watson split | 7.835 MeV | 7.719 MeV (lower-energy state) |
| continuum mirror rows | unchanged | unchanged |
| probe wall time | 34 s | 6 s |

The Watson rows are scored in `ACCURACY.md`, so the switch was put to the owner, who chose
option A, "Switch, multi-start search" (2026-12-04, recorded in
`docs/coordination/owner-rulings.md`). The probe now uses the exact table and the multi-start
search; the 76 × 152 quadrature is kept as a reference behind `--reference-quadrature`
(110 × 220 grid), and `ACCURACY.md` carries the new Watson row.

## Process change

`skills/local/compute-author.md` §5.0: never a bare `json.dump` in a script that imports
mpmath; write through `qou_substrate.witness.atomic_write_json`. The
`mpf_json_encoder_audit.py` ratchet only allows its baseline to shrink.

### 5. The Thomson minima are proved global, not just found

**Literature.** Minimising a sum of positive pair weights over Z-subsets is a quadratic 0-1
problem. The standard exact method is branch and bound with the Gilmore (1962) / Lawler (1963)
bound. No corpus script solved this placement exactly: `computations/universal-ilp.py` is an
H₃ operator enumeration, not a site placement.

**Certificate.** `computations/audits/thomson_minimum_bnb_certificate.py` runs the probe,
records every placement with more than 16 sites (16 and fewer are already enumerated in full),
and runs branch and bound in integer arithmetic. Each pair energy is bracketed by
`floor`/`ceil` of `w·10^14` from the probe's own mpf values, so a pruned node is pruned by an
exact inequality. It proves every Z-subset has energy at least `E* − 2P·10^-14` MeV
(below `4e-12` MeV here).

| case | result |
|---|---|
| all 16 placements with 23, 27, 39, 40 sites (mirror pairs 23Mg/23Na, 27Si/27Al, 39Ca/39K, both pair energies; 40Ca both shells) | proved global minimum, 4,665 to 772,691 nodes, 39 s total |
| sanity check: a deliberately bad placement | counterexample found, as required |
| 208Pb (208 sites, Z = 82) | not attempted; unscored heavy benchmark |

So every scored Watson and continuum mirror row now rests on a proved minimum. The probe itself
is unchanged.
