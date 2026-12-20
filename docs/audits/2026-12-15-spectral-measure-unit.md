# The energy unit of the linear spectral measure (2026-12-15)

Target: the one open datum of `conj:linear-spectral-measure` (class `LinearSpectralMeasure`,
`QOU/Nuclear/ProductionBindingHypotheses.lean`). The conjecture puts the pair weight at
`m_e·q·ℳ₁(q⁻¹)·b₁`. Under the corpus Dirac operator `𝒟 = q⁻¹X + ħ_q Y` the argument `q⁻¹` is
derived, and with unit `I₀² = m_e·c` the class holds iff `c(q − 1) = q³`, i.e. `I₀² = m_e q²/ħ_q =
q⁴E₀` (`linearSpectralMeasure_dirac_unit_iff`, 2026-12-07). Owner ruling 2026-12-07 08:00Z: *"Record
the no-go, keep the row"*, next step "look for a corpus source of the unit I₀²". This audit is that
search. Preregistration (written before the probe and the Lean):
`computations/probes/spectral_unit_i0/PREREGISTRATION.md`. No measured value enters any test or
argument; `q₀` is not used.

## Verdict: restate (not derived, not refuted)

No corpus unit and no product of two corpus scalars equals `q²/ħ_q`. What the required unit *is*
can be said exactly: it is the normalisation that gives the Dirac word `X²Y` (spectral mode `k = 2`,
Hilbert degree 1 of `𝒪(SL₂)`, the generator level) weight `m_e`. The conjecture's prefactor is
equivalent to that premise, and the corpus does not state it. Normalising the first activated mode
instead (the corpus's own activated weights `x^{k−1}`) refutes the class for every `q > 1`.

## Literature

* Chamseddine–Connes, Commun. Math. Phys. 186 (1997) 731; Connes–Marcolli (2008) ch. 1 §11: the
  spectral action `Tr f(D/Λ)` takes its energy scale `Λ` and moments `f₀, f₂, f₄` as inputs; the
  spectrum's shape does not fix them.
* Gilkey (1995); Vassilevich, Phys. Rep. 388 (2003) 279: heat-kernel coefficients of `D²` scale
  homogeneously under `D ↦ λD`; a Dirac operator carries no intrinsic energy unit.
* Stanley, *Combinatorics and Commutative Algebra*, ch. I: the Hilbert series
  `(1 + x)/(1 − x)³ = Σ (n+1)² xⁿ` of the quadric cone is normalised at degree 0.

The literature predicts what was found: the overall scale of a spectral sum is a normalisation
choice (which mode, or which total, carries the unit), not a spectral invariant.

## Results

| Test | Result | Where |
|---|---|---|
| U1 corpus units | **None works.** `c(q − 1) = q³` fails identically for `m_e`, `E₀`, tower `E₀`, U-1 `m_e/f`, canonical U-1, covariant n–p unit, `E_osc = m_e c_q²`, `m_e c_q² ħ_q`, `m_e/τ_e` | `unit_probe.py`, `results.txt`; Lean for `m_e`, `E₀`, U-1 already in `dirac_law_fails_for_corpus_units` |
| U2 two-factor products | **0 hits** among products of two of `{1, q, q⁻¹, ħ_q, 1/ħ_q, c_q², t_P², G_q, [2], f, u, τ_e, 1/(1−ħ²)}` | probe |
| U3 mode normalisation | **Proved.** `c(q − 1) = q³ ↔ c·w₂ = 1`, `w_k = ħ_q q⁻ᵏ`; the production measure `q·ℳ₁` is the Dirac sum normalised at mode 2, the plain `ℳ₁` at mode 1. If `c·w_j = 1` the class holds iff `j = 2` | `SpectralMeasureUnit.lean` |
| U4 resolvent prefactor | **Reduced, not fixed.** With the Dirac weights on the bridge ladder the activated sum is `(Δ²Γ₀⁻¹)·ħρ·S₂(ρ, N)`, so the pair weight carries only the scalar `I₀²Δ²/Γ₀`. With `I₀² = m_e` the class holds iff `Δ²(q − 1) = q³Γ₀`; at pole offset `Γ₀ = ħ_q` iff `Δ² = q²`. No corpus result fixes `Δ` or `Γ₀` | `dirac_activated_resolvent`, `linearSpectralMeasure_dirac_ladder_iff`, `linearSpectralMeasure_dirac_ladder_hbar_iff` (`LinearSpectralMeasureReduction.lean`) |
| U5 backup-unit form | **Proved.** With `E₀·q(q − 1) = m_e` (no division), the class under the Dirac law holds iff `I₀² = q⁴E₀` | `linearSpectralMeasure_dirac_iff_q4E0` |

Closed forms of `(q²/ħ_q)/c` for the three nearest units (probe, exact): `E₀` gives `q⁴`; U-1 gives
`q⁵(q+1)/(q⁴+1)`; the covariant n–p unit gives `(q+1)(2q−1)/(q(q²+1))`. All three tend to 1 at
`q → 1`, as does every unit with a simple pole of residue 1 at `q = 1`; none is 1 for `q > 1`. The
classical-limit agreement is therefore not evidence for any of them.

Lean (`folio/quantum-observable-universe/lean/QOU/Nuclear/SpectralMeasureUnit.lean`; `lean`-direct
exit 0, no `sorry`, axioms `propext`, `Classical.choice`, `Quot.sound` at most):

* `unit_iff_mode_two`: `q·ρ = 1 → (c(q − 1) = q³ ↔ c·w₂(ρ) = 1)`
* `linearSpectralMeasure_iff_mode_two`: class under the Dirac law `↔ c·w₂(q⁻¹) = 1`
* `linearSpectralMeasure_mode_normalised_iff`: `c·w_j = 1 → (class ↔ j = 2)`
* `not_linearSpectralMeasure_of_mode_one`, `pairWeight_of_mode_one`: mode-1 normalisation gives
  `m_e·ℳ₁(q⁻¹)·b₁` and refutes the class for every `q > 1`
* `dirac_eq_mode_one`, `dirac_eq_mode_two_production`, `diracModeWeight_eq_mode_one_mul`

## One premise, three faces

U3, U4 and U5 are one equation, `I₀²·(Δ²/Γ₀)·w₂ = m_e` with `w₂ = ħ_q q⁻²`: put `Δ²/Γ₀ = 1` and it
is the mode-2 normalisation; put `I₀² = m_e` and it is the ladder condition; write `m_e` through
`E₀` and it is `I₀² = q⁴E₀`. A derivation of any one face settles the conjecture.

**A reading of mode 2, not adopted.** `ℳ₁(x) = Σ (n+1)² xⁿ` is the Hilbert series of `𝒪(SL₂)`,
whose degree-`n` piece is `End(V(n))` (Peter–Weyl), of dimension `(n+1)²`. Mode `k` is degree
`n = k − 1`, so mode 2 is `End(V(1))`, the block of the fundamental representation. The premise
then reads "the fundamental block carries `m_e`". That is a reading of the premise, not a
derivation of it: nothing in the corpus says which block of the Peter–Weyl decomposition carries
the electron unit.

## The Laplacian grading (owner follow-up, preregistered)

Preregistration: `computations/probes/spectral_unit_i0/PREREGISTRATION-laplacian-level.md`,
committed before the Lean. In `𝒟 = q⁻¹N + ħ_q P` the Reeb term `P` is the A-block of the odd
Dirac square, the Laplacian (`prop:categorical-dirac-operator-exists`, item 4), and one
horizontal `𝒟²` step is two `N` steps. Outcome, as predicted:

| Claim | Result | Lean (`SpectralMeasureUnit.lean`) |
|---|---|---|
| L1 level `j` = word `X^{2j}Y`, weight `ħ_q(q⁻²)ʲ`; level 1 = mode 2 | **Proved** | `laplacianLevelWeight_eq`, `laplacianLevelWeight_one` |
| L2 normalising level `j` gives the class iff `j = 1` | **Proved** | `linearSpectralMeasure_laplacian_level_iff` |
| L3 normalising level 1 of the Laplacian's own law `(1 − q⁻²)(q⁻²)ʲ` | **Refutes** the class for every `q > 1`: that law is the Dirac law summed over the mode pair `{2j, 2j+1}`, so it puts `m_e` on `{X²Y, X³Y}`, not on `X²Y` | `not_linearSpectralMeasure_of_laplacian_own_level_one`, `laplacianOwnWeight_eq_pair` |

So in the braided monoidal picture the premise reads "the first Laplacian level carries `m_e`,
observed with the first-order weight `ħ_q`". The Laplacian grading picks the level; it does not
pick the observation weight, and its own second-order weight gives the wrong value. Not derived:
why the mass unit sits at the first Laplacian level (`def:mass-identity` reads mass through
`∫_A`, not through `D²`).

## What is not derived

* Which spectral mode carries `m_e`. The class is exactly "the generator mode `X²Y` does".
  The electron's open word `σ₀σ₁σ₀` has length 3, as does `X²Y`; that is a coincidence of lengths
  with no map between the two, recorded so that it is not adopted silently.
* The prefactor `q` itself. The scale-bridge block's evidence string reports `q₀ℳ₁(q₀⁻¹)` beside
  a measured deuteron ratio (0.78 %). That comparison is not used here, but it means the choice
  `q·ℳ₁` over `ℳ₁` (mode 2 over mode 1) has no derivation behind it in the corpus and should not
  be defended by its miss.
* `Δ` and `Γ₀` in the activated resolvent (reduced to one equation by U4, not fixed).

## Proposed restatements (one line each)

* **R1 (recommended): unit named.** "The pair weight is `I₀²·ħ_q q⁻¹ℳ₁(q⁻¹)·b₁` (Dirac
  observation law), and the production value is `I₀² = m_e/w₂ = m_e q²/ħ_q`: the generator mode
  `X²Y` carries `m_e`." Proved then: the argument, the closed form `m_e(1+q)b₁/ħ_q³` under the
  premise, and the equivalence class ⟺ mode-2 normalisation. Open: the mode-2 premise alone. No
  number moves.
* **R2: mode-1 normalisation.** "The pair weight is `m_e·ℳ₁(q⁻¹)·b₁`" (first activated mode
  carries `m_e`, matching the corpus's own activated weights `x^{k−1}`). Proved then: everything
  except the mode-1 premise, which is no better derived than mode 2. Every production binding
  moves by `1/q`; this is a content and number change.

Recommendation R1. It replaces the opaque factor `q²/ħ_q` by one named premise and moves nothing.
The owner chose "record the no-go, keep the row" over "restate with the unit named" on
2026-12-07; the new fact for that question is U3 (the unit is a mode normalisation, not a free
factor), so R1 is offered again rather than applied. Not wired; no row changes.

## Files

* `computations/probes/spectral_unit_i0/PREREGISTRATION.md`, `unit_probe.py`, `results.txt`
* `folio/quantum-observable-universe/lean/QOU/Nuclear/SpectralMeasureUnit.lean`
* `folio/quantum-observable-universe/lean/QOU/Nuclear/LinearSpectralMeasureReduction.lean`, section `PairCurrentUnit` (U4, U5; `lean`-direct exit 0, axioms `propext`, `Classical.choice`, `Quot.sound`)
