# Electroweak gaps: the by-hand steps in Lean, and three premises decided

Date: 2027-01-02. Branch `claude/ew-gaps-formalize-2027-01-02`. Research and Lean only: no content
block, ACCURACY row or KG node is changed. One Lean file is new, and `QOU.lean` gets one import.

- New Lean: `folio/quantum-observable-universe/lean/QOU/StandardModel/EWChoicesOverSMModel.lean`
- Import added: `folio/quantum-observable-universe/lean/QOU.lean` (after `EWBringDifferentialsExact`)

## 1. Build status under Lean v4.35.0

Toolchain: Lean 4.35.0 (commit `eb6cafb7`), from the GitHub release zip. Mathlib oleans: the
`cat/folio-assistant-sci/lake-cache/mathlib-v4-35-0` cache (2026-12-31). MathlibContrib: the pinned
fork revision `b6cc0016e103` (`litlfred/mathlib4`, subdirectory `MathlibContrib`), compiled from
source. The paper modules were compiled with `lean`-direct (`lean -DautoImplicit=false -s 65536`)
in dependency order: 189 modules, including the whole import closure of `StandardModelOfDatum`.

| Module | v4.35 result |
|---|---|
| `QOU/StandardModel/SelectedKHAndHiggsMidpointIndependence` | builds; no errors, no warnings |
| `QOU/StandardModel/GaugeEmbeddingVsSAxioms` | builds; no errors, no warnings |
| `QOU/StandardModel/WZFibreSurfaceChoiceIndependence` | builds; no errors, no warnings |
| `QOU/StandardModel/StandardModelOfDatum` (and its 185-module closure) | builds; no errors |
| `QOU/Electromagnetism/GenusFourKnotsEMCoupling` (branch `claude/genus-four-knots-choice-2027-01-02`, `a4ca85f5c6`) | builds; one warning: `push_neg` is deprecated in this Mathlib (line 100; use `push Not`). Not an error. |
| `QOU/StandardModel/EWChoicesOverSMModel` (new) | builds; no errors, no warnings |

Nothing on main is broken under v4.35, so no fix commit was needed.

**CI.** The last 10 runs on `main` (`gh api repos/litlfred/qou/actions/runs?branch=main&per_page=10`)
contain no Lean run: they are Publish health, Preview index, Site publish, Notation index sync,
Accuracy scorecard sync (failed, run 53227813447, unrelated to Lean), README sync and Paper PDF.
There is no `lean_ci` workflow in `.github/workflows/`. The newest Lean workflow runs on main are
`lean-axiom-guard` (failed 2026-12-31 on `3e204429f3`, `8238b4b1a4`, `9bbca4d972`) and
`lake-cache-refresh` (failed 2026-12-31). So the v4.35 compile above is the only check of these
modules.

## 2. The by-hand steps, now in Lean

The three files proved independence from a proposition `P`, and said in prose that `P` is S0–S2.
`EWChoicesOverSMModel` makes that step. `SMModel s k` says that a datum, two strands, a charge and
three generations satisfy `Axioms` with charges `(-2k, 3k)` and that the degree-two (weak) strand
has `q = s⁶`. `sm_model` proves it from the hypotheses of `axioms_hold` (a principal ideal domain,
`s^m - 1` a unit for all `m > 0`, the strand algebras flat), through `axioms_of_datum` at
`oneQDatum s`. Keeping the weak `q` in `SMModel` ties the `q` of every readout to the `q` of a
strand of the model.

| Step | Theorem | Statement |
|---|---|---|
| (a) | `higgs_objects_over_model` | the same model of S0–S2 holds together with the tensor object (`XHIsTensor`, gauge embedding fails) and with the restriction of scalars (`XHIsRestriction`, gauge embedding holds), over the model's ring `K` with `2 ≠ 0` |
| (b) | `wz_choice_over_model` | `wz_choice_independent` with `P := SMModel s k`, at `q = s⁶`; `[2]_q` a unit is proved (`qplus_isUnit`), not assumed |
| (c) | `kH_over_model` | the two `k_H` instances, each with the model. `kH_independent` has no `P`-parameter; it is paired here |
| (c′) | `higgs_reading_over_model` | the two readings of the Plancherel premise, each with the model |

What this does and does not show. The pairing is a conjunction: it proves that S0–S2 have a model
and that, with the same model, each alternative holds. This is the right form of independence
because the signature of `Axioms` has no Higgs object, mass, trace factor or weight. It does not
construct the Higgs strand action on `ℍ[K]` out of the strands of the model; that action is still
the classical shadow described in `GaugeEmbeddingVsSAxioms`.

## 3. The three remaining premises

Grep first: `docs/audits/2027-01-01-wz-fibre-surface-choice.md` §3 says rule 3 "is equally outside
the axioms ... It is not re-proved here", and says nothing formal on rule 1.
`docs/audits/2026-12-30-ftable-f1-f2-f4-fixedpoint-seesaw-plancherel.md` (row F4) kept the
normalization of the Plancherel premise open. None was settled on main.

Each verdict is by models, never by closeness to data. In each case the two readouts share the
model, `q`, and every other rule, and their outputs differ; a helper lemma
`plancherelTwoP_ne_zero` (at `q` not a root of unity, `2P_n(q - q⁻¹) ≠ 0` for all `n`, from the
Laurent identity `[2]_q · 2P_n = q^{2n+1} + q^{-(2n+1)}`) makes the differences nonzero.

| Premise | Verdict | Lean | The two readouts |
|---|---|---|---|
| Rule 1, `CarrierMassOnFibreSurface` (weight `D^{2k-2}`) | **free** | `rule1_free`, `rule1_free_over_model` | Euler weight `D^{-χ(F_k)} = D^{2g}` against the genus weight `D^g = (λ)^{-χ}` with `λ² = D`, `g = k - 1`. Same trace factor `2P_k`, same scale. The genus reading fails rule 1 because `D ∉ {0, 1}` (`dressing_ne`). Cross difference of the masses: `c² · 2P₂ · 2P₃ · D⁴ · (D - 1) ≠ 0` (`rule1_cross`). |
| Rule 3, `MassLinear` (one scale) | **free** | `rule3_free`, `rule3_free_over_model` | one scale `c` against a second scale `c' ≠ c` on the `Z` carrier. Same weight and trace factor. The second fails rule 3 (`twoScale_not_linear`). Cross difference `c (c - c') · 2P₂w₂ · 2P₃w₃ ≠ 0` (`rule3_cross`). |
| Plancherel premise `6 m_H = [3]_q v` (`HiggsPlancherelAndCriticalityClass`) | **free** | `plancherel_free`, `plancherel_free_over_model` | at the same `q` and `v = 6u`: the premise (`m = [3]_q u`) against its undeformed value `2m' = v` (the premise at `q = 1`, `λ = 1/8`). The second fails the premise when `6 ≠ 0`; `m - m' = (q - q⁻¹)² u ≠ 0`. |

What would derive each (none of it is in the axioms):

- Rule 1 is the choice of the Euler parameter. For the fibre surface of `T(2,2k)` (two boundary
  circles) `-χ = 2g`, so the genus weight `D^g` is itself a raw Euler weight `λ^{-χ}` with `λ² = D`.
  Both readouts satisfy the sewing axioms of a rank-one TQFT (PR #15477 forces some `λ^{-χ}`, not the
  value of `λ`). What rule 1 adds is `λ = D = [2]_q/2` per unit of `-χ`. A rule fixing the value of
  the TQFT on one elementary surface (for example the pair of pants, `-χ = 1`, weighted by `D`) would
  decide it; no such rule is in S0–S2.
- Rule 3 would follow from "the mass is one linear functional of the weighted trace". That is a
  restatement of rule 3; no reduction to a smaller statement was found. The squared alternative
  (`M² ∝ t·w`) was not used: its difference from rule 3 is a polynomial condition in `q` that
  "not a root of unity" does not settle.
- The Plancherel premise says that `m_H / v` is the quantum dimension of the adjoint divided by
  twice its classical dimension. With the Higgs-object clause of N12 (owner card, "Add a clause to
  N12") the object is fixed, but nothing fixes that its mass is its quantum dimension rather than
  its classical one.

Strength of these results. All three proofs are short, because `Axioms` carries no mass: any rule
about masses is independent of it. What the Lean adds is that each alternative is a natural
neighbour of the premise (another Euler parameter, another scale, the `q = 1` value), meets every
other rule, and changes the output at every `q` of the model.

## 4. Lean discipline

Ring-first: every identity is over `[CommRing R]`, inequalities over `[IsDomain R]`, and models
over a principal ideal domain, as in `axioms_hold`. `scripts/base-ring-audit.py --check` reports no
entry for the new file. No `sorry`, no new axiom, no `Matrix`, no `LinearMap`, no division or
fraction, no `classical`, no measured value. `#print axioms` for every theorem above:
`propext, Classical.choice, Quot.sound` (from Mathlib); `plancherelTwoP_ne_zero` uses only
`propext, Quot.sound`.

Non-vacuity of the model's hypotheses: over `ℚ` with `s = 2`, `2^m - 1 ≠ 0` for `m > 0`, the strand
algebras are flat (`UniverseDatum.flat_of_isField`), and `2 ≠ 0`, `6 ≠ 0`, with `D` given by
`2D = 2⁶ + 2⁻⁶`. This instance is not written in Lean, because it would bring `ℚ` into a
ring-first file.

## 5. Page changes: card options (recommended first)

1. **Cite the new Lean, no number changes (recommended).** In the notes of
   `def:wz-carrier-fibre-surface-mass` (`folio/meqou-annexes/appendix-standard-model/wz-carrier-fibre-surface-mass.*`),
   say that rules 1 and 3 are proved free over a model of S0–S2 (`rule1_free_over_model`,
   `rule3_free_over_model`) and that the framing shift is free over the same model
   (`wz_choice_over_model`). In the Higgs row's footnote, cite `plancherel_free_over_model`. Values
   and labels stay (Selected). One small math PR.
2. **Lean only.** Merge the Lean file and this audit; no page text changes.
3. **Show the families on the rows.** Show the genus-weight (`λ² = D`) and two-scale members next to the W/Z
   row, and the undeformed `m = v/2` next to the Higgs row, as the `k_H` row shows both members.
   This changes displayed values and must not be chosen or refused by distance to data.

## Literature checked

- Atiyah, *Topological quantum field theories*, Publ. Math. IHÉS 68 (1988): a rank-one 2D TQFT
  assigns `D^{-χ}` to a surface; the basis of rule 1's TQFT reading.
- Turaev, *Quantum invariants of knots and 3-manifolds* (1994), ch. I: balancing and framing.
- Witten, *Quantum field theory and the Jones polynomial*, CMP 121 (1989): framing must be chosen.
- Kassel, *Quantum groups*, GTM 155 (1995), ch. VI: the quantum dimension `[3]_q` of the spin-1
  module, which the Plancherel premise uses.
- Kassel–Turaev, *Braid groups*, GTM 247 (2008), ch. 4: Seifert surfaces of closed braids,
  `χ = s - c`, genus `g = k - 1` for `T(2,2k)`.
None of these fixes a mass readout; they give the objects, not the rule that reads a mass from them.
