# Reduced mass as a Kron reduction (series conductance)

## Literature first
- Landau–Lifshitz, *Mechanics* §13: classical reduction of the two-body problem to a
  one-body problem of mass μ = m₁m₂/(m₁+m₂) (added as `landau1976mechanics`; §13 "Reduced mass" recalled from memory, not re-checked).
- Force–current / mobility analogy (Firestone 1933, J. Acoust. Soc. Am. 4, 249–267; citation checked against Wikipedia's *Mobility analogy*, not the paper): a mass is a grounded capacitance. This is a different identification from the one here (masses as edge weights between non-ground nodes), so it is context, not support.
- No quantum-group / Hecke relative-coordinate reduction was searched for beyond the corpus.

## Result (Lean, `QOU/Observations/ReducedMassFromNetwork.lean`, lean-direct exit 0, no sorry)
- `series_conductance`: eliminating the middle node of the path network `A–M–B` with edge
  weights m₁, m₂ (repo's `elim_star_center`, i.e. Kron/star–mesh) gives conductance m₁m₂/(m₁+m₂).
- `dirichlet_split`: m₁a²+m₂b² = μ(a+b)² + (m₁+m₂)(…)², the centre-of-mass/relative split.
- `inv_mu`: 1/μ = 1/m₁ + 1/m₂.
- `parallel_sum`: the series law holds in any division ring, so it needs no commutativity.
  Consequence at q ≠ 1: if the weights are q-dependent (even non-commuting), the law is
  unchanged; q changes only what m₁, m₂ are, not how they combine.
- `InertiaIsEdgeWeight` (Conditional class, no instance): the premise that a strand-pair's
  kinetic form is the Dirichlet energy with inertias as edge weights.

## What is still not derived
- That inertia IS an edge weight (the class above), and the values m_e, m_p, m_d.
- Nothing here derives the hydrogen kinetic form from a braid; it moves the premise from
  "two-body quadratic form" to "inertia is a conductance of the strand network".
- Negative / not done: no q-deformed (non-series) correction was found; not searched
  beyond the division-ring argument.

Classical-formula remark owed (owner rule 2026-12-03): reduced mass recovered as series
conductance should be highlighted in the relevant chapter intro; not yet added.

## Does the corpus already identify mass with a conductance? (justifying `InertiaIsEdgeWeight`)
Searched `folio/quantum-observable-universe/**/*.md` for mass/inertia near conductance/edge weight.
- `braids-and-knots/colour-ladder-massive-kenyon-chain.md` items 5-6: the ladder mass m² = 2t² is the
  conductance from the middle row to the grounded rows, and "the mass is always supplied by the ground".
  So the corpus does identify a (mass-gap) mass with a conductance, but to ground, for the colour ladder,
  not the inertia of a strand pair. Same pattern, different quantity: scope-(a) support at most.
- `fluid-dynamics/aether-shunt-forced.md` repeats that identification and says it fixes no spatial network.
- Not found: any block tying E0, dispersion per braid operation or HookSumElasticity to inertia as an edge
  weight (path 1-3 grep only; the KG corpus_search tool and beans were not searched). So the premise remains unjustified.

## QA run
- lean-direct exit 0 on the new Lean file; KG JSON-LD check PASS (1 new node committed).
- `run-validate` could not complete: `folio/schema/references.ts` fails to parse on main itself (5 reference
  files not listed in ORDER: biedenharn1953, born1978, difrancesco-golinelli-guitter1997, elliott1953,
  kauffman-lins1994). Not caused by this PR; not fixed here. Render-QA and qa-sweep were not run.

## Where inertia comes from: effective mass on the strand chain (owner question 2026-12-12)
Classical origins: Newton's second law as definition; Mach's relational inertia; the Lagrangian kinetic term;
effective mass as inverse band curvature, 1/m* = d²E/dp²; inductance as inertia (LC analogue); field origin
(electromagnetic self-energy, Higgs). QOU counterpart tested here: band curvature on the strand chain.

Result (`QOU/Observations/EffectiveMassFromChain.lean`, lean-direct exit 0, no sorry; probe in `probes/reduced_mass/`):
- chain ω² = g + (2 − 2cosθ) with g = [2]_q − 2 = (q^½ − q^−½)² the conductance to ground;
  m* = (ω'')⁻¹ = ω₀ = √g, so inertia is a property of the chain: the square root of its ground conductance.
- Conditional input: the small-angle step s = 2 − 2cosθ ≈ θ² is not formalised in Lean.
- Negative for the earlier premise: this makes the mass √g, NOT an edge weight. The series law proved earlier then
  applies to the masses (1/μ = 1/ω₁ + 1/ω₂, `reduced_of_chain`), not to the ground conductances
  (`mu_sq_ne_series_g`). So `InertiaIsEdgeWeight` is not derived: the dispersion route replaces it by
  "mass = √(ground conductance)" and the reduced-mass law then needs the masses as edge weights between the
  two strands, which nothing here supplies.
- The gap g equals the magnon gap W = (q−1)²/q of the electron-mass-origin note (same expression); that note already
  records that inertial mass has no independent definition (bean qou-2k68) and that L·W = 1/(2q²) is a requirement, not a derivation.
- Probe: preregistered threshold 1e-40 relative was missed by finite-difference error (see PREREGISTRATION.md Outcome); exact result is the Lean one.
