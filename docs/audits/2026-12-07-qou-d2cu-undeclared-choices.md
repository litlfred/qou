# Undeclared choices of the derivations: FCC placement, the Dirac lift, the shell spin-orbit coefficient, the strong cutoff (bean qou-d2cu, 2026-12-07)

Bean `qou-d2cu` (milestone `qou-nt00`). Read on `claude/n-table-next-2026-12-07` = main `779a1e3f18`.
Scope (a): no content block, producer or register row is changed. New files only.

## §2 preregistration (frozen before any Lean was written or run)

Written before the Lean for this audit existed and before anything was compiled or evaluated.
No measured value enters; the ⁵He comparison of the N43 probes is **not** re-run, and no shell
gap is computed.

**Hypothesis H2.** The Levi-Civita lift of `ι_ξ` to spinors *derives* the weight `w = ½` of
N43(a), where N43(a) is the weight in `C = −(q − 1)·w` (frozen in
`computations/probes/n43_half_derivation/PREREGISTRATION.md`: `w = ½` is the premise, `w = 1` the
corpus Dirac coefficient that production uses).

**Method (mathematical only).**
- M1 (Lean, any ring). With the Reeb lift taken as `m·L` for an orbital lift `L`, expand the
  kinetic-normalised square `q²(q⁻¹∇ + ℏ_q m L)²`. Record the coefficient of `{∇, L}`.
  `w(m)` is that coefficient divided by `q − 1`.
- M2. Insert the three lifts of the spinor audit §7: orbital `m = 1`, Levi-Civita `m = ½`
  (classical, `q = 1`), Kosmann `m = 0`; and the `q`-Levi-Civita value `m = 1/(1 + q²)` of
  PR #13051 §9 L2 (cited, not re-derived here).
- M3 (Lean). Exact difference `w(m) − ½` for the `q`-value; whether it vanishes for `q ≠ 1`.
- M4 (Lean). The bar-parity screen recorded in N43: a coupling derived from the twist must be
  bar-odd, `κ(q⁻¹) = −κ(q)`. Test `(q − 1)·m` for `m = ½` and `m = 1/(1 + q²)`.
- M5 (Lean). On an even spinor module, where the lift anticommutes with an odd `∇`, compute the
  operator that multiplies the coefficient.

**Pass / fail criterion, fixed now.**
- **PASS (Derived)** only if all hold: (i) M1 gives `w(m) = m` as a ring identity; (ii) at the
  operating `q` (not only at `q = 1`) the lift the corpus is committed to is Levi-Civita and has
  `m = ½` exactly, with no further choice; (iii) on the module where `l·s` acts, the operator
  multiplying the coefficient is non-zero.
- **PARTIAL (Reading)** if (i) holds and `m = ½` holds only at `q = 1`, or only after choosing the
  lift or a metric.
- **FAIL** if (i) fails.
- Selecting a lift by any agreement with a measured value is forbidden and would be called a fit.

*(End of the frozen preregistration. Everything below was written after the Lean compiled.)*

## Summary

| # | Choice | Verdict | Confidence | Register cost | Recommended option |
|---|---|---|---|---|---|
| 1 | Nucleons sit on the FCC lattice `D₃` | **Not derivable** from the axioms and the current choices. Given rank two (N46), `sl(V ⊗ V)` has the A₃ root lattice `≅ D₃` (proved), but "sites are roots" is an extra premise; densest packing does not single out FCC (Hales); nearest-neighbour and cell-local energies do not tell FCC from HCP in the bulk | high | +1 | **A**: new row N48 |
| 2 | Dirac lift of `ι_ξ` to spinors (`m = 1, ½, 0`) | **Same choice as N43(a)**: the N43 weight `w` *is* the lift multiplier `m` (Lean). Preregistered check H2: **PARTIAL (Reading)**. `m = ½` holds only at `q = 1`; the `q`-Levi-Civita value `1/(1 + q²)` is not `½` for `q ≠ ±1`; neither value is bar-odd; on an even spinor module the cross term is not an `l·s` operator | high (algebra), medium (reading of the cross term as `l·s`) | 0 (refines N43) | **A** with item 3: restate N43(a) as the lift multiplier |
| 3 | Production `C = −(q₀ − 1)` against N43's `(q₀ − 1)/2` | **Conflict inside N43.** Production is the orbital lift, `w = 1`; the N43(a) premise is `w = ½`. Same choice, two values. `w = 1` follows from the principal-bundle reading (PR #13051 §8) plus kinetic normalisation, N43(b) | high | 0 (refines N43); +1 if kept as a separate row | **A**: one N43(a) row stating that production uses `m = 1` |
| 4 | Strong second-neighbour cutoff | **Derived given cell locality** (Lean): Delaunay cells of `D₃` have squared diameter at most `4`, so second neighbours share a cell and third neighbours never do. Cell locality itself is a choice, and production uses contact locality (nearest neighbours only), which is also a choice | high (geometry); the choice remains | +1 (or 0 as part of N44) | **A**: register the locality rule, production's contact locality now; switching to cells is PR #13141's card |
| 5 | `m_π` as the only nuclear length | **Already on the register** as N47 (owner choice 2026-12-07; `NuclearLengthReduction.one_length_ruled`) | — | done | — |
| 6 | Rank two | **Already handled**: N46 (fibre growth) is the choice; rank two is derived from it (`prop:transcription-fibre-rank-two`) | — | done | — |

**Honest count.** The register now states **19** counted choices (23 active IDs; N37 and N45 are
conventions; N1/N2 and N12/N15 count once): `scripts/named-choices-ratchet.py` prints
`19 counted, 23 active IDs (baseline 23)`. Items 5 and 6 are already in it, so the bean's "about 26"
(computed before N46 and N47 were added) is now:

| Way of adding items 1–4 | Counted | Active IDs |
|---|---|---|
| Each as its own row | **23** | 27 |
| Recommended: 2 and 3 as one refinement of N43; 1 and 4 as new rows | **21** | 25 |
| Fewest rows: 2 and 3 into N43, 4 into N44, 1 as a new row | **20** | 24 |

Any growth needs the owner's card and `--admit` on the ratchet (`scripts/named-choices-baseline.json`
drains only). Folding item 1 into N47's wording would keep the ID count at 19 while adding a choice;
that hides growth and is not recommended.

## Sibling work checked first (not duplicated)

- PR #13051 (open): the `q`-Reeb lift `Γ_q = diag(1, −q²)` and the `q`-Levi-Civita factor
  `m = 1/(1 + q²)` (Beggs–Majid). Cited here as input to M2–M4; not re-derived.
- PR #13141 (open): scores the cell-pair second neighbours (median 0.90 %, flagged there as a lead
  named after the numbers). This audit adds only the geometry that is independent of any score.
- `2026-12-07-strong-second-neighbour.md`: found that the cutoff decides the result (P4 failed)
  and named the Delaunay reading after the numbers.
- `2026-12-07-spinor-module-categorical-dirac.md` §7 (the three lifts) and
  `2026-12-06-spin-orbit-surface-d-and-convention.md` (C is the `l·s` coefficient, `κ_Nilsson = C/2`).
- `QOU/Nuclear/ReebTensorSpinOrbitReading.lean` (merged): the single-frequency tensor reading gives
  `C = −2(q − 1)`, doubling the production value.
- `2026-12-07-nuclear-length-from-q0.md` and `2026-12-07-rank-two-gap-growth-route.md` for items 5–6.

## Lean

[`QOU/Nuclear/UndeclaredChoicesD2cu.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/UndeclaredChoicesD2cu.lean),
lean-direct (`LEAN_NUM_THREADS=1 nice -n 19`, `/tmp/apcp_scripts/build.sh`), exit 0, no warnings,
no `sorry`, no new axiom; `#print axioms` gives at most `propext`, `Classical.choice`, `Quot.sound`.
Base rings: `CommRing` + `Algebra` (§1), ordered `CommRing` with a floor (§2, no `Field`), `ℕ` (§3).
Ratchets on the working tree: base-ring, transcendental boundary, local-classical, divided-power and
MathlibExt-namespace report nothing new for this file.

| Theorem | Statement |
|---|---|
| `kinetic_sq_lift` | `q²(q⁻¹∇ + ℏ_q m L)² = ∇² + (q − 1)m{∇, L} + (q − 1)²m² L²` in any `R`-algebra |
| `soCoeff_orbital`, `soCoeff_kosmann`, `twice_soCoeff_levi_civita` | `C(1) = −(q − 1)`, `C(0) = 0`, `2C(½) = C(1)` |
| `twice_w_qLC_sub`, `qLC_ne_half` | with `m(1 + q²) = 1`: `2(q − 1)m − (q − 1) = −(q − 1)²(q + 1)m`; over a domain `≠ 0` unless `q = ±1` |
| `bar_sum_half`, `bar_qLC` | `2q(κ(q) + κ(q⁻¹)) = (q − 1)²` for `κ = (q − 1)/2`; `κ(q⁻¹) = −qκ(q)` for `κ = (q − 1)/(1 + q²)` |
| `cross_vanishes_of_anticomm`, `cross_of_qchirality` | the cross term is `0` if the lift anticommutes with `∇`, and `(q − 1)mc·∇` if `{∇, L} = c∇` |
| `exists_near_int`, `fcc_covering` | every point is within squared distance `1` of `D₃` |
| `empty_sphere_pair_le_four`, `third_neighbours_share_no_cell` | two sites on an empty sphere are at squared distance `≤ 4`; squared distance `6` is impossible |
| `deep_hole_empty`, `second_neighbours_on_empty_sphere` | `0` and `(2,0,0)` lie on the empty unit sphere about `(1,0,0)` |
| `sl_tensor_rank_three_iff`, `sl_tensor_roots_twelve_iff` | `n² − 1 = 3 ↔ n = 2`; `n²(n² − 1) = 12 ↔ n = 2` |

---

## Item 1: the 3D FCC placement of nucleons

### Literature
- Gauss (1831), review of Seeber: the face-centred cubic lattice is the densest *lattice* packing of
  equal spheres in three dimensions, uniquely. Classical; not re-read here.
- Hales, *A proof of the Kepler conjecture* (Annals 2005) and the formal proof (`hales2017` in
  `references.bib`): density `π/√18` is optimal among *all* packings, and it is attained by FCC, HCP
  and every Barlow stacking. So densest packing does not select FCC.
- Conway and Sloane, *Sphere Packings, Lattices and Groups*, ch. 4 and 21: `A₃ ≅ D₃`; the covering
  radius of `D₃` and its deep and shallow holes; Delaunay cells are regular tetrahedra and
  octahedra. Classical; the parts used are re-proved in Lean.
- Wigner (1937, `wigner1937`): the spin–isospin `SU(4)` supermultiplets. Cook and Dallacasa
  (1987, `cook-dallacasa1987`) and Cook (`cook2013-quantum-nucleodynamics`, `cook2021`): the FCC
  nuclear model, whose lattice reproduces the shell quantum numbers. Neither derives the lattice;
  Cook–Dallacasa postulate it.
- Lähde and Meißner, *Nuclear Lattice Effective Field Theory* (2019): the lattice there is a
  regulator (simple cubic), with the continuum limit taken. No physical lattice is claimed.
- Classical crystallography (Barlow 1883; Conway–Sloane ch. 6): FCC and ideal HCP have the same
  first two neighbour shells (12 at `a`, 6 at `√2 a`) and the same numbers of tetrahedra and
  octahedra per site. They differ only from the third shell on (FCC 24 at `√3 a`; HCP 2 at
  `√(8/3) a`, then 18 at `√3 a`). Classical fact, not Lean-checked here.

### Where the choice is made
- Producer: [`computations/tetrahedral_3d_simplicial_binding.py`](../../computations/tetrahedral_3d_simplicial_binding.py)
  `build_fcc_shell_ordering` (even-sum lattice, radial order about the hole `(½,½,½)`) and
  `precompute_complex_for_a` (edges at squared distance 2); consumed by
  [`computations/mass_table_comprehensive.py`](../../computations/mass_table_comprehensive.py)
  (docstring line 29, `TetrahedralSimplicialEvaluator` near line 690). The site-sum Coulomb and the
  one-density rows use the same sites.
- Blocks: [`tetrahedral-simplicial-nuclear-binding`](../../folio/quantum-observable-universe/appendix-mass-binding-algorithms/tetrahedral-simplicial-nuclear-binding.md)
  ("Order the even-sum lattice Λ_FCC …"),
  [`kashiwara-crystal-a3-d3-and-watson-fcc-coulomb`](../../folio/quantum-observable-universe/nuclear-interactions/kashiwara-crystal-a3-d3-and-watson-fcc-coulomb.md),
  [`fcc-discrete-poisson-coulomb`](../../folio/quantum-observable-universe/observations/fcc-discrete-poisson-coulomb.md),
  [`one-nuclear-density`](../../folio/quantum-observable-universe/observations/one-nuclear-density.md),
  and the register row N47 itself, which says "the FCC spacing is `d = (3/2)λ̄_π`": it presupposes FCC.
- Lean: `QOU/Nuclear/KashiwaraCrystalAndA3D3RootLattice.lean` (`a3ToD3LinearEquiv`,
  `a3Roots_image_eq_fccNearestNeighbors`), `FccOctahedralCavities.lean`,
  `FccUpTetrahedraCounting.lean`, `FccDiscretePoissonCoulomb.lean`,
  `ThreeDimTetrahedralVsOneDimChainSaturation.lean`. Each takes the lattice as given.
- Sub-choice (1b): the radial fill order. It is owner-ruled (card 2026-12-04 19:34Z, "Switch, as a
  Conditional row"), but it is not the strong ground state, which the 2026-12-04 ruling names as the
  selected configuration (see `2026-12-07-strong-ground-state-placement.md`). Not counted separately
  below: it goes with N48 if N48 is adopted.

### Derivation attempt and obstruction
Three routes, each tried:
1. **Root lattice of the internal symmetry.** Given N46, `rank V = 2`, so the spin ⊗ isospin space
   `V ⊗ V` has rank 4. The root lattice of `sl(V ⊗ V)` is `A₃ ≅ D₃` (already proved), of rank
   `n² − 1 = 3` with `n²(n² − 1) = 12` roots, which happen to be the dimension of space and the FCC
   coordination number, exactly when `n = 2` (`sl_tensor_rank_three_iff`,
   `sl_tensor_roots_twelve_iff`). **Obstruction:** nothing in the axioms puts nucleon *positions*
   in the root lattice of an *internal* symmetry. It also needs the full `sl₄`, not
   `sl₂ ⊕ sl₂` (root lattice of rank 2), and the 2026-11-28 conjecture audit found
   `conj:wigner-su4-from-spin-isospin` false as stated (`SU(2) × SU(2) ≠ SU(4)`). This is a count,
   not a derivation.
2. **Densest packing.** It needs nucleons to be equal hard spheres (no axiom), and the optimum is
   not unique (Hales): FCC wins only among lattices (Gauss), and "lattice" is a further premise.
3. **Energy selection.** Production energies are nearest-neighbour local (contacts, triangles,
   tetrahedra). Even with item 4's cell locality, they reach only the first two shells. FCC and HCP
   agree there in the bulk (classical, above), so a local strong energy cannot select FCC over HCP.
   Only surface and finite-size terms, or a third-shell interaction, could. That is a computation
   on clusters, not a structural argument.

**Verdict:** not derivable. **Confidence:** high.

### What the named choice would state
> **N48 (nuclear geometry).** Nucleon sites are points of the FCC lattice
> `D₃ = {x ∈ ℤ³ : x₁ + x₂ + x₃ even} ≅ Q(A₃)`, filled radially about a tetrahedral hole. N47 sets
> its spacing. Given N46, `D₃` is the root lattice of `sl(V ⊗ V)`; reading sites as roots is not
> derived. Rests on: N46, N47.

It is new, not a refinement: N47 fixes a length and presupposes the lattice; nothing on the register
fixes the lattice.

### Owner card (item 1)
- **Decides:** whether the FCC lattice goes on the register as a named choice.
- **Context:** every A ≥ 2 binding row places nucleons on FCC; no axiom or row says why. Blast
  radius: the five blocks and five Lean files above, and the production mass table. No number moves.
- **If unanswered:** nothing changes; the register keeps understating its choices by one.
- **Recommendation (judgement): A.**
- **A. Add N48 as above.** Means: one new row, the ratchet admits N48 (19 → 20 counted). Gains: the
  register is honest; N47's "FCC spacing" then has an antecedent. Costs: the count rises by one.
  Risks: none to numbers. Commits to: FCC as the stated geometry until an HCP or cluster comparison
  says otherwise.
- **B. Reword N47 to "nuclear geometry: FCC with spacing (3/2)λ̄_π".** Means: no new ID. Gains: the
  ratchet count stays at 19. Costs: one row holds two independent choices, and the stated count
  understates by one. Risks: a later reviewer finds the hidden choice. Commits to: the same as A.
- **C. Try to derive it first** (preregistered FCC-vs-HCP cluster comparison on the strong part with
  surface terms, mathematical only). Means: no register change now. Gains: might show that FCC is
  the finite-cluster optimum. Costs: one probe. Risks: likely degenerate or HCP-favoured in the bulk
  (route 3). Commits to: nothing yet.

---

## Item 2: the Dirac lift of `ι_ξ` to spinors

### Literature
- Kosmann (1972), *Dérivées de Lie des spineurs*; Bourguignon and Gauduchon (1992), *Spineurs,
  opérateurs de Dirac et variations de métriques*: the Kosmann lift is the spinorial Lie
  derivative along a Killing field. Cited from the spinor audit; not re-read.
- Cartan and Schouten (1926), the `(−)`, `(0)` and `(+)` connections on a Lie group: the
  Levi-Civita `(0)`-connection is the average of the other two. This is the classical fact behind
  §7 of the spinor audit.
- Ammann and Bär, [math/9812116](https://arxiv.org/abs/math/9812116): on fibre-constant spinors the
  total Dirac operator is the base operator plus a zero-order curvature term (spinor audit).
- Majid, [math/0307351](https://arxiv.org/abs/math/0307351); Beggs and Majid,
  [0904.0539](https://arxiv.org/abs/0904.0539) §6: the `q`-monopole spin connection and the
  `q`-Levi-Civita connection on `C_q[SU₂]` (read in PR #13051, cited here).
- Dąbrowski, Landi, Sitarz, van Suijlekom and Várilly (`dabrowski-landi-sitarz-vansuijlekom-varilly2005`).
- Nilsson (1955, `nilsson1955`); Bohr–Mottelson vol. 1: `κ_Nilsson` in the `−2κħω l·s` convention.

### Where the choice is made
- Lean: `QOU/QuantumGroup/PodlesSpinorDirac.lean` (`corpus_sq_midpoint`, the `m = ½` case),
  `PodlesSpinorModule.lean` (`corpus_sq`, general `m`), PR #13051 `PodlesSpinorQReeb.lean`;
  `QOU/MassTheory/FramingSpinOrbitDiracScale.lean` (`kinetic_normalized_dirac_sq_expansion`, the
  `m = 1` case on scalars).
- Block: `def:categorical-dirac-operator` is still undecided, by design. The spinor audit's
  next-step 4 says not to change it until the lift is chosen.
- No producer reads `m` directly. It enters production only through item 3's `C`.

### Preregistered check H2: outcome against the frozen criterion
| Step | Result | Lean |
|---|---|---|
| M1 | **Holds.** The cross coefficient is `(q − 1)·m` in any `R`-algebra, so `w = m`: the N43(a) weight is the lift multiplier | `kinetic_sq_lift` |
| M2 | orbital `w = 1` (production), Levi-Civita `w = ½` (N43 premise), Kosmann `w = 0` (no spin-orbit) | `soCoeff_orbital`, `twice_soCoeff_levi_civita`, `soCoeff_kosmann` |
| M3 | `q`-Levi-Civita `m = 1/(1 + q²)` gives `2(q − 1)m − (q − 1) = −(q − 1)²(q + 1)m`, i.e. `2m − 1 = (1 − q²)m`, non-zero over a domain for `q ≠ ±1`. It agrees with `½` to first order in `q − 1`, like the tanh reading of N43 | `twice_w_qLC_sub`, `qLC_ne_half` |
| M4 | Neither `κ = (q − 1)/2` nor `κ = (q − 1)/(1 + q²)` is bar-odd: `2q(κ(q) + κ(q⁻¹)) = (q − 1)²` and `κ(q⁻¹) = −qκ(q)`. By N43's own screen, neither comes from the twist | `bar_sum_half`, `bar_qLC` |
| M5 | On the even Podleś spinor module the classical chirality anticommutes with `D`, so the cross term is **zero** for every `m` (the lift enters only as the mass `(ℏm)²`). With the `q`-chirality the cross term is `(q − 1)m(1 − q²)·D`, a first-order term. Neither is an `l·s` operator | `cross_vanishes_of_anticomm`, `cross_of_qchirality` |

**Criterion:** (i) holds; (ii) fails, because `m = ½` holds only at `q = 1`, the lift is not fixed
(spinor audit §7 item 3; the principal-bundle reading of PR #13051 §8 forces `m = 1` instead), and
the `q`-value depends on a metric that is not yet known to be bi-invariant (PR #13051 §9 open 2);
(iii) fails on the module where the lift is computed. **Outcome: PARTIAL, a Reading.** The
Levi-Civita lift explains *where* a `½` can come from: it is the average of the orbital and Kosmann
lifts, the geometric form of candidate W1 (average of weights 1 and 0) of the N43 half-derivation
preregistration. It does not derive it. No measured value was used; the ⁵He and shell-gap
comparisons were not run.

**Verdict:** not a new choice. The lift multiplier is the same parameter as N43(a)'s weight.
**Confidence:** high for the identity `w = m`; medium for treating the scalar cross term `{∇, ι_ξ∇}`
as the `l·s` operator (that identification is `RadialSpinOrbitReductionHypothesis.h_so_dirac`, a
reading, and M5 shows it is not what the spinor module gives).

### What the named choice would state
A refinement of N43(a), not a new row:
> (a) **The lift of `ι_ξ` to spinors**, with multiplier `m`, sets the weight `w = m` in
> `C = −(q − 1)w` (`kinetic_sq_lift`). Orbital `m = 1` (production, the principal-bundle lift);
> Levi-Civita `m = ½` at `q = 1` (the light-end premise), `m = 1/(1 + q²)` for the `q`-Levi-Civita
> connection of PR #13051 (a Reading); Kosmann `m = 0`. Neither non-zero value is bar-odd.

The owner card is shared with item 3, below.

---

## Item 3: production `C = −(q₀ − 1)` against N43's `(q₀ − 1)/2`

### Literature
Mayer (1949), Haxel–Jensen–Suess (1949), Nilsson (1955): the `l·s` strength and the Nilsson window
`κ ≈ 0.05–0.08` in the `−2κħω l·s` convention. Bohr–Mottelson vol. 1 ch. 2. Pieper–Wiringa (cited
in the N43 half-derivation preregistration): no universal factor `½` across many-body states.

### Where the choice is made
- Producer: [`computations/nuclear_shell_term.py`](../../computations/nuclear_shell_term.py)
  `ShellTerm.__init__`: `self.c_ls = float(-(mp.mpf(q0) - 1))`, energy `C·ħω·⟨l·s⟩` with
  `⟨l·s⟩ = l/2, −(l+1)/2`, for `A ≥ 16`; called from `mass_table_comprehensive.py` (near line 695).
- Block: [`folded-yukawa-shell-term`](../../folio/quantum-observable-universe/observations/folded-yukawa-shell-term.md)
  calls `C = −(q − 1)` an "owner-ruled premise" (owner card 2026-12-04 19:34Z, which lists "corpus
  spin–orbit `C = −(q₀ − 1)`").
- Lean: `QOU/MassTheory/FramingSpinOrbitDiracScale.lean`
  `RadialSpinOrbitReductionHypothesis.h_so_dirac : spinOrbitCoupling = −(q − 1)` with
  `h_woods_saxon_ratio : D = −(q − 1)/4` (that is N43(d), and it is stated on the `w = 1` basis);
  `QOU/Nuclear/FoldedYukawaShellTerm.lean` `spinOrbit_eq`.
- Register: N43(a) "the orientation weight … is `½` rather than `1` (the premise needs `½`)".

### Derivation or obstruction
By the convention audit of 2026-12-06, `C` is the `l·s` coefficient and `κ_Nilsson = C/2`. So
production has `|C| = q₀ − 1` (`w = 1`), and the N43 premise is `|C| = (q₀ − 1)/2` (`w = ½`): a
real factor of 2, not a change of units. By item 2, this is one parameter, the lift multiplier,
with two values in the corpus. The values on record for `|C|/(q − 1)` are: 2 (tensor reading,
`ReebTensorSpinOrbitReading.ls_relation`); 1 (production; orbital lift); `1/(1 + q²)`
(`q`-Levi-Civita); `½` (premise; Levi-Civita at `q = 1`); 0 (Kosmann).

`w = 1` *is* derived given two readings: the principal-bundle reading of `ι_ξ`, in which every
principal connection gives `m = 1` (PR #13051 §8 item 1), and the kinetic normalisation N43(b). So
production's value is not a further free choice beyond N43(b) and that reading. The conflict is
that the register's N43(a) sentence names `½` as the premise, while production and N43(d) use `1`.
N43 also already records that the `N = 50, 82` gaps need the full `q₀ − 1` and the light ⁵He
splitting favours the half (an earlier comparison, not re-run here). So the register and
production disagree on what N43(a) says production does.

**Verdict:** a reading of N43, in conflict with its stated premise. **Confidence:** high.

### Owner card (items 2 and 3 together)
- **Decides:** what N43(a) states, given that the N43 weight is the lift multiplier and that
  production uses `w = 1`.
- **Context:** production's shell term (A ≥ 16) uses `C = −(q₀ − 1)`; the register says the premise
  is half that. Blast radius:
  [`intro-named-choices.md`](../../folio/quantum-observable-universe/introduction/intro-named-choices.md) (N43 row),
  [`folded-yukawa-shell-term.md`](../../folio/quantum-observable-universe/observations/folded-yukawa-shell-term.md),
  [`FramingSpinOrbitDiracScale.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/FramingSpinOrbitDiracScale.lean),
  [`nuclear_shell_term.py`](../../computations/nuclear_shell_term.py),
  and `def:categorical-dirac-operator` (whose lift is still open). No production number moves
  under A or B.
- **If unanswered:** the register and production keep disagreeing; the spinor audit's
  "choose the lift" stays open.
- **Recommendation (judgement): A.**
- **A. Restate N43(a) as the lift multiplier** (text in item 2), saying that production uses
  `m = 1`, the principal-bundle lift, and that `½` is the light-end alternative (Levi-Civita at
  `q = 1`). Counted: +0 (19). Gains: one parameter, one row, register agrees with production.
  Costs: the sentence "the premise needs `½`" goes, moved to fsh-guts by the usual route. Risks:
  the light-end rows that compared with `½` become comparisons of an alternative, which they already
  were. Commits to: `m = 1` in the definition of the categorical Dirac operator, the principal-bundle
  reading.
- **B. Keep N43(a) as is and add a separate row for the production `C = −(q₀ − 1)`.** Counted: +1
  (20). Gains: nothing in N43 is reworded. Costs: two rows set one parameter to two values, an open
  inconsistency on the register. Risks: a reader takes both as premises of one result. Commits to:
  resolving the conflict later.
- **C. Switch production to `w = ½`** (Levi-Civita). Means: a production change to the shell term.
  Gains: production matches the stated premise. Costs: needs its own card and a preregistered
  comparison; N43 already records that the heavy gaps then fall short. Risks: heavy shell rows get
  worse. Commits to: the Riemannian reading, whose `q`-version is open (PR #13051 §9).

---

## Item 4: the strong second-neighbour cutoff

### Literature
- Yukawa (1935): the one-pion-exchange tail. Lähde and Meißner (2019): in lattice EFT one-pion
  exchange is summed over all separations, with the short range in contact terms. No cell-local
  cutoff.
- Conway and Sloane ch. 2 and 4; Delaunay (1934): Delaunay cells are the convex hulls of lattice
  points on empty spheres; the covering radius bounds their circumradius. For `D₃` the cells are the
  tetrahedra (shallow holes, `R² = 3/4`) and octahedra (deep holes, `R² = 1`), in units with
  nearest-neighbour `d² = 2`.
- Turaev and Viro (1992): the state sum is local to simplices of a *triangulation*, so it would
  split each octahedron by one of its three diagonals.

### Where the choice is made
- Producer: `precompute_complex_for_a` in
  [`tetrahedral_3d_simplicial_binding.py`](../../computations/tetrahedral_3d_simplicial_binding.py)
  keeps only pairs at squared distance 2 (contacts). **Production's cutoff is at first neighbours**,
  which is itself the choice "contact locality". The octahedral-cell term sits in a Conditional row
  (owner card 2026-12-07, strong extensive term on both Coulomb bases). Second neighbours are scored
  only in probes: `computations/probes/strong_second_neighbour/` and PR #13141.
- Blocks: [`tetrahedral-simplicial-nuclear-binding`](../../folio/quantum-observable-universe/appendix-mass-binding-algorithms/tetrahedral-simplicial-nuclear-binding.md)
  (NN complex); `FccOctahedralCavities.lean` (the clique complex leaves an octahedral cavity per
  site, so it is not a triangulation).
- Register: N44 (bond edge-share rule) fixes the share of an edge, not which pairs are edges.
  Note: N44 says "nothing is wired", but production's caveat reads "bond share 1/2 at every contact";
  that discrepancy is outside this bean.

### Derivation
Given **cell locality** (strong pairs act only between nucleons that share a Delaunay cell), the
cutoff is forced:
- the covering radius squared of `D₃` is at most 1 (`fcc_covering`), so any two sites on an empty
  sphere are at squared distance at most 4 (`empty_sphere_pair_le_four`);
- third neighbours (squared distance 6) never share a cell (`third_neighbours_share_no_cell`);
- second neighbours always do: they are opposite vertices of the octahedron about a deep hole
  (`second_neighbours_on_empty_sphere`; see also `FccOctahedralCavities.octVerts_adj_or_opp`).

So "stop at second neighbours" is not a separate choice: it is cell locality. **What remains a
choice is the locality rule itself**, with three candidates: contact locality (production; NN only),
simplex locality (a triangulation: NN plus one of the three diagonals of each octahedron, `⅓` each
under the cubic average), and cell locality (NN plus all three diagonals). The 2026-12-07 probe
found that the result depends on where the sum stops, and the cell reading was named after the
numbers, so adopting cell locality *because* it scores well would be selection. The geometry above
does not use any score.

**Verdict:** the cutoff is derived given cell locality; the locality is an undeclared choice in
production (contact locality). **Confidence:** high.

### What the named choice would state
> **N49 (strong locality).** The strong part acts only between nucleons that share a cell of the
> lattice's Delaunay complex. Production uses contacts (the tetrahedral clique complex); the cell
> reading adds the octahedron diagonals, and on `D₃` stops exactly at second neighbours
> (`third_neighbours_share_no_cell`). Rests on: N48, N47 (for the Yukawa ratio `a/d = ⅓`).

It could instead be added to N44 as its first clause ("which pairs bond, then what share").

### Owner card (item 4)
- **Decides:** how the strong locality rule is recorded, and which one production states.
- **Context:** production sums the strong part over contacts only; the second-neighbour probe and
  PR #13141 show that adding cell pairs changes the heavy band by several points. Blast radius:
  [`tetrahedral_3d_simplicial_binding.py`](../../computations/tetrahedral_3d_simplicial_binding.py),
  [`tetrahedral-simplicial-nuclear-binding.md`](../../folio/quantum-observable-universe/appendix-mass-binding-algorithms/tetrahedral-simplicial-nuclear-binding.md),
  [`intro-named-choices.md`](../../folio/quantum-observable-universe/introduction/intro-named-choices.md),
  [`2026-12-07-strong-second-neighbour.md`](2026-12-07-strong-second-neighbour.md), PR #13141.
  No number moves under A or B.
- **If unanswered:** production keeps contact locality, unregistered.
- **Recommendation (judgement): A.**
- **A. Add N49 stating contact locality for production, with cell locality as the recorded
  alternative.** Counted +1. Gains: the register names the rule production uses; switching to cells
  later is a change of a named choice, decided on PR #13141's own preregistered test. Costs: +1.
  Risks: none to numbers. Commits to: contact locality until that card.
- **B. Fold the locality into N44.** Counted +0. Gains: one bond rule. Costs: N44 then fixes two
  things (which pairs, what share), and its "nothing is wired" sentence must be fixed. Risks: the
  count understates by one. Commits to: the same as A.
- **C. Adopt cell locality now as N49 and wire second neighbours.** Counted +1, with a production
  change. Gains: the heavy shortfall closes in the probe. Costs: the reading was named after the
  numbers; adopting it now is selection unless PR #13141's test passes first. Risks: third-shell
  and surface terms not yet understood. Commits to: the cell complex as the strong domain.

---

## Items 5 and 6 (confirmed handled)
- **5, `m_π` as the only nuclear length:** N47 (owner choice 2026-12-07) states it, with
  `NuclearLengthReduction.one_length_ruled`, `strong_ratio_scale_free` and
  `tower_compton_lower_bound`; audit `2026-12-07-nuclear-length-from-q0.md`. Nothing to add.
- **6, rank two:** N46 (polynomial fibre growth) is the stated hypothesis. The derived table lists
  rank two "given N46" (`prop:transcription-fibre-rank-two`); audit
  `2026-12-07-rank-two-gap-growth-route.md`. Nothing to add.

## Not done
- No register row, block, producer or ratchet baseline is changed. Each needs the owner's card above.
- The FCC-vs-HCP finite-cluster comparison (item 1, option C) is not run.
- The `q`-Levi-Civita spin lift on `SU_q(2)` belongs to PR #13051 and is not attempted here.
