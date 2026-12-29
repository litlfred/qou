# The quantum pressure between linked components at each Wick step

2026-12-28. Owner (litlfred), 03:55Z: *"also need to update q-ILP so that during each wick step of reeb circuit, quantum
pressure between linked components knots may needs to be recalculated"*, and 03:56Z: *"(recursive step/rule for working on
the filtration, going both up or down confinement levels / q^k powers)"*. The subdivision and simultaneous-fold drawing in
the same message belong to the simulator thread, not here.

Lean: [`QOU/FluidDynamics/WickStepPressure.lean`](../../folio/quantum-observable-universe/lean/QOU/FluidDynamics/WickStepPressure.lean),
sorry-free, lean-direct exit 0 with `-DautoImplicit=false`, `#print axioms` gives only `propext`, `Classical.choice`,
`Quot.sound`. No measured value is used. No paper block changes.

Status words: **Lean** = proved there; **chosen** = put in; **measured** = counted in the tree on 2026-12-28.

## 1. Literature

- Bohm's quantum potential depends on the current density, so time-dependent Bohmian dynamics recomputes it at every
  time step: the quantum trajectory method, Lopreore and Wyatt, PRL 82 (1999) 5190; Wyatt, *Quantum Dynamics with
  Trajectories* (Springer 2005), ch. 4. The pressure is a functional of the state, not a fixed potential.
- In imaginary (Wick) time the same object is Nelson's osmotic term (Nelson, Phys. Rev. 150 (1966) 1079), and the
  imaginary-time step is the modular (KMS) flow (Takesaki, *Tomita's theory of modular Hilbert algebras*, LNM 128, 1970).
  In the corpus that step is `def:reeb-thermal-circle`, `σ_q = φ_{q⁻²}` (`QOU.Core.ReebStepReadings.thermalStep`).
- `q^k + q^{−k}` obeys the Chebyshev three-term recurrence (Mason and Handscomb, *Chebyshev Polynomials*, CRC 2003, §1.2).

## 2. How pressure enters the q-ILP today (measured)

- `def:fixed-strand-q-ilp` (`FixedStrandQILP.cost`) orders states by crossings, then active pairs, then the action `S`.
  No pressure term appears in it.
- `ConfinementILPPartition.partitionFn` weights states by `q^{−cost}` with an integer cost. No pressure term.
- No production producer has a quantum-pressure term (stability audit, PR 11303).

So the pressure does not enter once or per step: it does not enter. The change below is the first place it could.

## 3. What is proved

| Statement | Status |
|---|---|
| A Wick step multiplies the edge ratio `a_B/a_A` by `u^{n_B−n_A}` (`u = q⁻²`, `n` the Reeb weight) | Lean, `ratio_step` |
| The edge term `κ(r−1)` of the discrete pressure obeys `e_{k+1} = v e_k + κ(v−1)`, `v = u^d`, and runs back down with `v⁻¹` | Lean, `edge_succ`, `edge_pred` |
| One step changes the edge by `(v−1) κ r_k` | Lean, `edge_succ_sub` |
| Components of equal Reeb weight: the edge never changes, no recomputation | Lean, `edge_const_of_equal_weight` |
| A nonzero edge is unchanged by a step exactly when `v = 1` | Lean, `edge_step_eq_iff` |
| Thermal step, `1 < q`, weight difference `d ≠ 0`: `v ≠ 1`, so the edge changes at every step | Lean, `thermal_factor_ne_one` |
| Level pressure `P_k = q^k + q^{−k} − 2`: `(P_{k+2}+2) = (P_1+2)(P_{k+1}+2) − (P_k+2)`, solvable up or down | Lean, `levelP_succ_succ`, `levelP_pred` |
| `P_{2k} = P_k(P_k+4)` (the `k = 1` case is `ReebPressureIterated.pressure_sq`); `q^k P_k = (q^k−1)²` | Lean, `levelP_double`, `levelP_mul_pow` |
| Recomputing the action at each step never reorders states that differ in crossings or in active pairs | Lean, `cost_lt_of_crossings_lt`, `cost_lt_of_active_lt` |
| If two steps order `s`, `t` differently, then `s` and `t` tie on crossings and active pairs | Lean, `tie_of_order_change` |
| The pressure enters the q-ILP through the action `S` | chosen |
| Which Reeb weight a linked component carries; `κ` supported on linked pairs | chosen (theorems hold for any) |

## 4. Answer

1. **"May need to be recalculated" has an exact form.** Between two linked components the pressure must be recomputed at
   a Wick step exactly when their Reeb weights differ. Equal weights (for example two charge-neutral components under the
   thermal grading) keep the same pressure for the whole circuit. This is derived, not chosen.
2. **The recompute is one multiplication per edge**, `e ↦ v e + κ(v−1)`, and it runs backwards with `v⁻¹`. The level
   pressures on the `q`-power filtration obey a three-term rule that steps one level up or down, and a doubling rule that
   jumps from level `k` to `2k`. This is the recursive rule asked for at 03:56Z.
3. **Effect on the q-ILP is limited to ties.** Because the pressure sits in the third cost component, recomputing it per
   step can only reorder states that already tie on crossings and active pairs. The ground-state crossing number and
   active-pair number are the same at every step.

## 5. What changes numerically

Nothing scored moves. No producer carries a pressure term, and the q-ILP has no solver that evaluates `S` yet (the Lean
q-ILP only counts). So no probe was run and none was preregistered. A probe becomes meaningful once a solver enumerates
the tie classes of a scored process: then it should count, per Wick step, how many tie classes change their pick.

## 6. Open

- Which grading gives a linked component its Reeb weight (half the torus-weight sum, per `def:reeb-thermal-circle`) and
  whether the components of a nucleon differ in it. If they do not, the per-step recomputation is empty for the nucleon.
- Putting the pressure into the first cost component instead would change ground states; that is a different choice,
  for the owner.

## 7. The inward "lightning" walk as a q-ILP solver (owner, 04:19Z)

Owner: *"model it like lightning = reeb circuit ... moving both up and down ... two divisions / two wick steps ...
recursive rule moving always towards center trying to get the Pentagon midpoint on the kth step ... each step is like
doing a correction to get to minimized action = qilps solution = tetrahedral folding. two braid words sets the gradient
conditions of the qILP. does that work?"*

Literature. Lightning as harmonic-potential growth is the dielectric breakdown model (Niemeyer, Pietronero, Wiesmann,
PRL 52 (1984) 1033). It is stochastic and grows fractal branches, so it does not minimise anything; its deterministic
limit is greedy steepest descent. Ring-by-ring elimination toward the centre and back is nested dissection / Kron
reduction (George, SIAM J. Numer. Anal. 10 (1973) 345; Dörfler and Bullo, IEEE TCAS-I 60 (2013) 150), and the down-up
pass is a multigrid V-cycle (Briggs, Henson, McCormick, *A Multigrid Tutorial*, SIAM 2000). For integer problems, local
steepest descent reaches the global optimum exactly when the cost is discrete-convex (L♮-convex; Murota, *Discrete
Convex Analysis*, SIAM 2003, ch. 7 and 10).

| Part of the proposal | Verdict |
|---|---|
| Down k steps to the midpoint, then up k steps, for the quadratic action with the two words as boundary data | **works, exact** (probe `wick_ring_relaxation`, R1), if each down step is a Kron elimination, not a local average |
| Each local step lowers the action | **works**, monotone, but local averaging reaches the minimum only in the limit (R2, R3) |
| The walk's end point is the q-ILP solution | **not shown**. The q-ILP is integer and lexicographic (crossings first). Its feasible set is not convex in the power: `V^{3m}` is confined for `m ≤ 20` at `q₀`, then not, then again with period `4L` (`BaryonPressureLadder`, audit 2026-12-15 §3). A local descent can stop at a non-optimal integer point. |
| q-ILP solution = tetrahedral folding | **not shown**; open in issue #20592 ("least action in a stated class") |
| Two braid words as "gradient conditions" | **a choice**: values on the boundary (Dirichlet) give a unique answer; gradients (Neumann) give one only up to a constant and need the two words' fluxes to balance |

What would make it work for the integer problem: prove the q-ILP cost is L♮-convex in the move variables of the walk
(then the walk is exact), or use the walk only as the relaxation that orders the search, with the integer pick made by
the q-ILP rule as now.

## 8. The two gaps, worked (2026-12-28, later)

### 8.1 Gap 1: does the walk end at the q-ILP answer?

**As local descent: no.** Probe `computations/probes/qilp_lnat_convexity/` (preregistered).
The reading-3 cost fails discrete midpoint convexity (Murota 2003, Thm 7.7) on 716 of 780
feasible pairs, and 14 of 16 local minima are not global. The feasible strand values sit on
the lattice 3ℤ, so every unit step out of a feasible state is infeasible. Scope (a): this
construction, read as a local walk, does not reach the optimum on this set.

**As elimination: yes, proved.** In `QOU/FluidDynamics/WickStepPressure.lean`:

| theorem | statement |
|---|---|
| `partitionFn_sigma` | Z of a two-level state space = Σ over outer states of X^{c₁}·(inner Z) |
| `min_sigma` | min over two levels of c₁ + c₂ = min over outer of (c₁ + min over inner of c₂) (Bellman, in `WithTop ℕ`) |
| `min_product` | on a product feasible set, the optimum is the sum of the factor optima |

`min_sigma` is the crystal limit (trailing degree) of `partitionFn_sigma`. Neither uses
convexity. Iterating either one level at a time is the recursive rule across confinement
levels: the order of elimination does not change the answer (Haynsworth quotient formula
for Schur complements; associativity of composition below). Cost: the walk is exact, but each
step carries the whole table of interface states, not one point. The reading-3 set is a
product, so its interface is trivial and the walk gives 30 at once.

Axioms of the three theorems: `propext`, `Classical.choice`, `Quot.sound`; no `sorry`.

### 8.2 Boundary: values or gradients

Probe addendum A (`wick_ring_relaxation/RESULTS_boundary.md`). Elimination is exact for both.
They give the same interior only when the currents are the Dirichlet-to-Neumann image of the
values; uniform currents ±1/5 give a different interior. The Dirichlet solution's own
boundary currents are 877, 404, 142, 404, 877 / 615 on arc A. Which boundary the two braid
words set is a choice.

### 8.3 Gap 2: is the walk's end point a tetrahedral folding?

Literature (not held in `library/`; cited, not ingested):
- Kashaev, Korepanov, Sergeev, *Functional tetrahedron equation*, solv-int/9801015, and
  Korepanov–Sergeev–Kashaev solv-int/9512005: the star–triangle (Y–Δ) move of an electrical
  network is a local Yang–Baxter relation, and its consistency is the tetrahedron equation.
- Lam, Pylyavskyy, *Electrical networks and Lie theory*, arXiv:1103.3475: Y–Δ moves generate an
  "electrical" Lie group, with a braid-like relation.
- Kenyon, Pemantle, *Double-dimers, the Ising model and the hexahedron recurrence*,
  arXiv:1308.2998; Lam, *Electroid varieties*, arXiv:1402.6261.

Corpus: Kennelly star–mesh (`FacetStellarCotan`), q-tetrahedron fold chain (`QTetFoldRibbon`).
Neither states that the least-cost state of the q-ILP is a folded state. The literature gives
"Y–Δ moves = 2–3 Pachner moves on the dual tetrahedra, consistent by the tetrahedron
equation", which is a statement about moves, not about which state minimises the cost.

Lean: `class WalkFoldingAgreement S c folded` (a state is a minimiser iff it is folded), no
instance. Status: open conjecture. What would settle it: a definition of `folded` in terms of
the fold chain, and a proof (or a counterexample on the 40-state set).

### 8.4 Categorical draft (no paper change)

1. **Networks compose.** Open networks with boundary form a category (Baez–Fong, *A
   compositional framework for passive linear networks*, 2018): objects are boundary sets,
   morphisms are networks glued along boundaries; Kron reduction is the black-box functor.
2. **Z is a functor.** Send a level to its set of interface states and a ring to the matrix
   Z[a,b] = Σ over interior states of X^{cost}, entries in ℕ[X]. Gluing rings is matrix
   product; `partitionFn_sigma` is this for one level. Associativity is the recursion: eliminate
   ring by ring or all at once, same Z.
3. **The Wick step is a grading automorphism.** It multiplies weight n by u^n
   (`thermalStep`); it acts on every hom-set and commutes with composition, so it can be applied
   per step without changing the composite's structure, only its weights.
4. **The q-ILP is the transcription.** The crystal limit, trailing degree ℕ[X] → (ℕ ∪ {∞}, min, +),
   is a semiring map on polynomials with nonnegative coefficients (no cancellation). Applied to
   Z it gives the min-plus matrices; `min_sigma` says the map respects composition. So the fixed
   q-ILP is the image of the composite under this map, and a solver is the walk in the target.
5. **What is not yet categorical:** feasibility (the character sign test at q₀) is a predicate
   on states, not a morphism; and the folding reading of the end point (gap 2).

## 9. The ribbon walk, non-abelian Stokes, and why the neighbour walk failed

Owner, 2026-12-28: "you walk the edges of the lightning not as edges but as a ribbon twist
meeting at the center"; "flipping each time, .. gets to non-abelian stokes"; "explore avenues
for failure: constraints, braid words, scales".

**Non-abelian Stokes.** Discrete version: Arefeva (1980), Bralić (1980), lattice gauge
plaquette ordering; Yekutieli, *Nonabelian Multiplicative Integration on Surfaces* (2015). The
corpus already proves it on Bring's surface (`bring_yekutieli_nonabelian_stokes`) and the
telescoping lemma (`NonabelianStokesTrace.gaugeHol_closed`). New in
`QOU/FluidDynamics/RibbonFlipStokes.lean` (no `sorry`):

| theorem | content |
|---|---|
| `fan_stokes` | cells of a closed fan, each spoke used once in each orientation: ordered product = conjugate of the boundary holonomy |
| `noflip_fails` | without the flip (spoke used twice the same way) Stokes fails; S₃ example |
| `ruleQ_writhe_even` | an even fold chain has writhe 0 |
| `ruleQ_pure_iff` | (σ₀σ₁⁻¹)^m is a pure braid iff 3 ∣ m |

So the orientation flip at each fold (`QTetFoldRibbon.fold_orientation`) is exactly the
condition that makes the interior spokes cancel. What survives is a conjugacy class of the
boundary holonomy, so only class functions (traces) of the two boundary braid words are walk
invariants. This supports "the two words set the problem" at the level of traces.

**Does it close `WalkFoldingAgreement`?** No. Stokes says the cell product depends only on the
boundary, for any interior. It does not say which interior state has the least cost. It does
suggest a definition: folded = hinge orientations alternate. With that definition the claim
"minimiser ⇔ folded" is still open.

**Avenues of the neighbour-walk failure** (probe `qilp_lnat_convexity/RESULTS_avenues.md`,
preregistered): the cause is scale. The Chebyshev rows admit only pure strand blocks (k ∈ 3ℤ).
Unit steps always leave the feasible set; pure-braid steps V^{±3} give 0 false local minima
(against 14). Braid-word changes were not tested.

**Does the flip make the central leftover trivial?** (question from a parallel discussion.) Not by
itself. For a flipped fan the leftover (cell product)·(boundary)⁻¹ is h₀ B h₀⁻¹ B⁻¹, the
commutator of the basepoint spoke with the boundary holonomy (`fan_leftover`). It is trivial
exactly when they commute (`fan_leftover_eq_one_iff`), for instance when the basepoint spoke is
gauged to 1, and an S₃ example shows it need not be (`fan_leftover_ne_one`). Every trace is
blind to it. This is the 2-dimensional (surface) statement; Yekutieli's 3-dimensional version
with a crossed module was not formalised here.

## 10. Yekutieli's 3-dimensional Stokes theorem on one tetrahedron (discrete)

Owner, 2026-12-28: "do Yekutieli". Source held: `library/arxiv-1007.1250v4`, Thm 0.6.1 (full form
Thm 8.6.6). Lean: `QOU/LiftingDescent/YekutieliTetrahedronStokes.lean`, on the corpus crossed
module of `CrossedModuleSurfaceHolonomy.lean`. No `sorry`.

| theorem | content |
|---|---|
| `balloon_inert` | for a fake-flat lattice 2-connection on a tetrahedron, the ordered product of the four outward faces (based at 0, face 123 whiskered by Ψ(g₀₁)) has feedback 1: discrete generalized Bianchi identity, Thm 0.6.1(1) |
| `balloon_central` | that product is central in H |
| `shared_face_cancels` | two balloons glued along a face: the face cancels, up to the Peiffer twist by its boundary (3D form of the ribbon flip) |
| `balloon_ne_one_example` | the balloon value need not be 1 |

So the flip in 3D cancels shared faces but does not make the 3-curvature vanish; γ = 0 is a
condition on the 2-connection. Not formalised: the smooth integral, the subdivision limit, and
additivity of the balloon value under subdividing a tetrahedron (Yekutieli §8), which is what
gives part (2) content beyond one cell. That additivity is also the natural place for the 2–3
Pachner move of §8.3.

### 10.1 Additivity under splitting an edge, and the photon as the loop

`balloon_split` (Lean, no `sorry`): split edge 23 of a tetrahedron at a new vertex. The balloon value
of the whole (outer faces 023 and 123 taken as products of the halves) equals the product of the
two pieces' values. The internal face cancels because each value is central. `split_face_flat`: the
composite outer face is fake-flat. Iterating gives additivity over any subdivision built from edge
splits (k levels of triangles). Not covered: the 2–3 and 1–4 Pachner moves.

Owner, 2026-12-28: level 0 is a pentagon with 5×4 facets; the centre 5 facets carry the initial data
φ₀, φ₁ of the photon; φ₀₁ sits on the tetrahedron and drives the 3D iteration through Yekutieli; the
photon is the boundary loop whose holonomy is the observed mass (other observables use their own
sector loops).

Derived (exact, `computations/probes/photon_flip_leftover/check.py`, 2-dim irrep of H₃(q)): the
photon γ = 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹ commutes with σ₀ iff φ₁ = φ₀₁ = 0, and with σ₁ iff
φ₀ = φ₀₁ = 0. So with γ as the loop B and a spoke generator as h₀, the flipped-fan leftover
[h₀, B] (`fan_leftover_eq_one_iff`) vanishes only when φ₀₁ = 0: the φ₀₁ term is always a source of
leftover, whichever spoke is used. Not yet in Lean.

Choices, not derived: that the 20 level-0 facets are read as the photon's initial data with the
centre 5 for φ₀, φ₁; that φ₀₁ is the face datum h of the tetrahedron; that the photon is the loop B
for mass. The Lean results hold for any crossed module and any face data, so they do not select
these readings.

## 11. Twisted Dirac operator per sector on Bring's surface

Owner chose candidate 3 (card, 2026-12-28 06:03Z). Natural twists: the 256 spin structures
(theta characteristics θ, K^{1/2} twists). Corpus: `prop:bring-theta-characteristic-orbits` gives the
S₅ orbits: odd 20, 20, 20, 60; even 1, 5, 5, 5, 10, 10, 10, 30, 30, 30.

Literature (not held in library/): Hitchin, *Harmonic spinors* (1974): on a Riemann surface,
dim ker D_θ = 2·h⁰(θ). Atiyah, *Riemann surfaces and spin structures* (1971): h⁰(θ) mod 2 is the Arf
invariant. Hartshorne IV Ex. 5.2 / ACGH: a canonical genus-4 curve lies on a unique quadric, and has a
vanishing even theta-null iff that quadric is a cone.

Derived:
- Bring's quadric Σx² = 0 on Σx = 0 has rank 4 (det 5), so it is smooth
  (`computations/probes/bring_twisted_dirac/quadric_rank.py`, exact). So h⁰(θ) = 0 for all 136
  even θ: **no even spin structure on Bring has harmonic spinors**.
- For odd θ, h⁰(θ) is odd and at most 2 (Clifford, degree 3), so h⁰(θ) = 1: **every odd spin
  structure has exactly a 2-dimensional kernel**, one spinor of each chirality, cut out by its
  tritangent plane.
- So the twists with zero modes are exactly the four odd S₅ orbits (20, 20, 20, 60). The one
  S₅-invariant spin structure is even and has none.

Choices, not derived: which orbit goes with which sector. The three orbits of equal size 20
(stabiliser order 6) against one of size 60 (stabiliser order 2) is suggestive of a three-fold
structure, but nothing here assigns it to colour or to generations.

Not done: the character of each stabiliser on its 1-dimensional H⁰(θ). That needs a lift of the
stabiliser to θ and the explicit tritangent planes (Edge 1978); it would say whether a sector's
zero mode is charged under its stabiliser. Not in Lean: the rank check is trivial; the theta-null
criterion and Hitchin's formula are cited, not formalised.

### 11.1 How each stabiliser acts on its zero mode (2026-12-29, "keep going, try derive")

Preregistered: `computations/probes/bring_twisted_dirac/PREREGISTRATION.md`; results `RESULTS.md`.
Exact throughout.

Derived:
- Stabilisers: each 20-orbit has S3 on three points; the 60-orbit has one transposition.
- The 20-orbit tritangent planes are x4 + t·x5 = 0 with 16s³ − 24s² − 13s − 2 = 0, s = t + 1/t. The
  cubic is irreducible with Galois group S3 (discriminant −80000), so the three 20-orbits are Galois
  conjugate; complex conjugation fixes one and swaps two.
- H⁰(K) = linear forms ⊗ sign (Poincaré residue), so the stabiliser acts on the plane's differential
  by χ = sign·λ, and on the zero mode by ψ with ψ² = χ⁻¹. Here λ = 1 in all four orbits, so every
  transposition acts on the zero mode with order 4 (±i, spinorial) and every 3-cycle trivially.

Reading: the charge is the same in every orbit and is forced by the geometry (a rotation by π on a
spinor). It does not separate sectors. The only separating datum found is arithmetic, the Galois
triple with its 1 + 2 real split. Assigning sectors to it is a choice.
