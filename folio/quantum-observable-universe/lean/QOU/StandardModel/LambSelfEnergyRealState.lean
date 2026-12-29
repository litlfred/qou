/-
  The self-energy term `(139/32 − 2 ln 2)π` of the Lamb shift at order `α(Zα)⁵`, read off real
  states, ring-first.

  Standard result (Karplus–Klein–Schwinger 1951, Baranger–Bethe–Feynman 1951; Eides–Grotch–Shelyuto
  2001 §3.2, eqs. (66)–(67); CODATA 2022 eq. (38), `A₅₀ = (139/32 − 2 ln 2)π`). In the skeleton of
  that calculation the term is the integral over the exchanged momentum `k` of the electron factor
  `L(k)` less its low-momentum part:

    `A₅₀/π = −(16/π²) ∫₀^∞ [L(k) − ((2/3) ln k² − 5/9)] / k² dk`   (units `m = 1`).

  The real-state route writes `L` as a dispersion integral in the virtuality `x = k²`,
  `L(x) = −∫₀^∞ g(t) / (t (t + x)) dt`, with one subtraction (the charge), where the weight `g` is
  the discontinuity across the cut: the on-shell electron + photon states for every `t > 0`, and the
  on-shell electron–positron pair states for `t ≥ 4`, each with its two-body phase space. Split
  `g = g_base + (g − g_base)` with `g_base(t) = (2/3) t/(1 + t)`; the base part gives
  `(2/3) ln k² − 5/9` exactly when the moment `−∫ (g − g_base)/t² dt` equals `−5/9`, and the rest
  gives `(π/2) K` with `K = ∫ (g − g_base) / t^{5/2} dt`, using `∫₀^∞ dk/(t + k²) = π/(2√t)` and
  `∫₀^∞ ln k² /(k² − 1) dk = π²/2`. Hence `A₅₀/π = −(16/π²)((π/2) K − π²/3)`.

  What is proved here, with no division and no analysis:

  * `skeleton_reduction`: from `p A = −16 I` (the skeleton), `3 I = 3 J − 2 Λ` (the split),
    `2 J = p K` and `2 Λ = p²` (the two elementary integrals), `3 p A = 16 p² − 24 p K`;
  * `selfEnergy_a50_of_moment`: under the class `RealStateCutMoment` (`768 K = p (95 + 192 l)`),
    `3 p (32 A − (139 − 64 l) p) = 0`; over a domain with `3 ≠ 0` and `p ≠ 0`,
    `32 A = (139 − 64 l) p` (`selfEnergy_a50_eq`), i.e. `A₅₀ = (139/32 − 2 ln 2)π` with `l = ln 2`;
  * `total_a50`: with the vacuum-polarisation term `48 V = 5 p` of `LambUehlingCusp`,
    `96 (A + V) = (427 − 192 l) p`, the textbook `(427/96 − 2 ln 2)π`;
  * `moment_of_a50`: the converse: the value of `A` forces the moment, so the class asserts no more
    than the term itself, given the reduction.

  * `literatureCutMoment_assembly`: the moment of the LITERATURE cut. Split at `t = 4`, the two
    pieces have finite parts `I₁ = 7π/24` and `I₂ = −43π/256 + (π/4) ln 2` (their `ln T`
    divergences cancel); then `768 (I₁ + I₂) = p (95 + 192 l)`. The two values are analysis,
    proved in prose (`prop:lamb-literature-cut-moment`,
    `docs/audits/2026-12-29-lamb-real-state-moment-exact.md`) and taken here as hypotheses, as the
    elementary integrals `2 J = p K`, `2 Λ = p²` are above;
  * `realStateCutMoment_of_identity`: the conjecture `RealStateCutIdentity` (the real-state cut
    equals the literature cut, read on the moment) plus that value give `RealStateCutMoment`.

  The conjecture is now `RealStateCutIdentity` (owner card 2026-12-29 18:56Z, "Restate (math PR)").
  `RealStateCutMoment` is no longer an independent hypothesis: it follows from the identity and the
  proved literature moment. The identity is supported numerically, not proved: the real-state cut
  matches the literature cut at 4814 points to `10⁻¹⁹ … 10⁻²⁸`
  (`computations/probes/lamb_selfenergy_a50_realstate/`, preregistered, 40 digits). Premises not
  derived here (named, not measured): on-shell intermediate states with their two-body phase space
  (R-a), the Cutkosky cut rule (R-b), analyticity of `L` in `x` off the cut with one subtraction
  (R-c), the skeleton integral of the literature (R-d), and the S-state reduction at `n = 2` (R-e).
  The owner ruling of 2026-12-26 ("Try the real estate route") admits the route; the 2026-11-16
  ruling against virtual photons is untouched, because nothing here uses an off-shell photon.

  Ring-first: any commutative ring; `π` is any element `p`, `ln 2` any element `l`.
-/
import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

namespace QOU.StandardModel.LambSelfEnergyRealState

variable {R : Type*} [CommRing R]

/-- **The real-state cut moment (conjecture).** `K = ∫₀^∞ (g − g_base)(t) / t^{5/2} dt`, built from
the on-shell electron + photon and electron–positron discontinuity `g`, satisfies
`768 K = p (95 + 192 l)`, i.e. `K = (π/8)(95/96 + 2 ln 2)`, with `p` standing for `π` and `l` for
`ln 2`. Since 2026-12-29 this is not an independent conjecture: it follows from
`RealStateCutIdentity` and the proved literature moment (`realStateCutMoment_of_identity`). -/
class RealStateCutMoment (p l K : R) : Prop where
  moment : 768 * K = p * (95 + 192 * l)

/-- **The real-state cut identity (conjecture).** The cut `g` built from on-shell electron + photon
and electron–positron states equals the cut `g_lit(t) = −Im R(−t + i0)/π` of the literature electron
factor for every `t > 0`. Ring-first, the class records the consequence used downstream: the two
moments agree, `K = K_lit`. Supported numerically (4814 points, `10⁻¹⁹ … 10⁻²⁸`); not proved. -/
class RealStateCutIdentity (K Klit : R) : Prop where
  moment_eq : K = Klit

/-- **The moment of the literature cut** (`prop:lamb-literature-cut-moment`). With the finite parts
`24 I₁ = 7 p` (the `t = u²` piece) and `256 I₂ = 64 p l − 43 p` (the `t = 4 sec²θ` piece),
`768 (I₁ + I₂) = p (95 + 192 l)`. -/
theorem literatureCutMoment_assembly (p l I₁ I₂ : R) (h₁ : 24 * I₁ = 7 * p)
    (h₂ : 256 * I₂ = 64 * p * l - 43 * p) :
    768 * (I₁ + I₂) = p * (95 + 192 * l) := by
  linear_combination 32 * h₁ + 3 * h₂

/-- **The old class follows from the identity.** Given `RealStateCutIdentity K K_lit` and the proved
value `768 K_lit = p (95 + 192 l)`, the moment class `RealStateCutMoment p l K` holds. -/
theorem realStateCutMoment_of_identity (p l K Klit : R) [h : RealStateCutIdentity K Klit]
    (hlit : 768 * Klit = p * (95 + 192 * l)) : RealStateCutMoment p l K :=
  ⟨by rw [h.moment_eq]; exact hlit⟩

/-- **The skeleton reduction.** `p A = −16 I`, `3 I = 3 J − 2 Λ`, `2 J = p K`, `2 Λ = p²` give
`3 p A = 16 p² − 24 p K`, i.e. `A/π = 16/3 − 8 K/π`. -/
theorem skeleton_reduction (p A I J Λ K : R) (hA : p * A = -16 * I)
    (hI : 3 * I = 3 * J - 2 * Λ) (hJ : 2 * J = p * K) (hΛ : 2 * Λ = p ^ 2) :
    3 * p * A = 16 * p ^ 2 - 24 * p * K := by
  linear_combination 3 * hA - 16 * hI - 24 * hJ + 16 * hΛ

/-- **The self-energy term from the cut moment.** Under `RealStateCutMoment`, the reduction gives
`3 p (32 A − (139 − 64 l) p) = 0`. -/
theorem selfEnergy_a50_of_moment (p l A I J Λ K : R) [h : RealStateCutMoment p l K]
    (hA : p * A = -16 * I) (hI : 3 * I = 3 * J - 2 * Λ) (hJ : 2 * J = p * K)
    (hΛ : 2 * Λ = p ^ 2) :
    3 * p * (32 * A - (139 - 64 * l) * p) = 0 := by
  have hred := skeleton_reduction p A I J Λ K hA hI hJ hΛ
  linear_combination 32 * hred - p * h.moment

/-- **`A₅₀ = (139/32 − 2 ln 2)π`.** Over a domain with `3 ≠ 0` and `p ≠ 0`,
`32 A = (139 − 64 l) p`. -/
theorem selfEnergy_a50_eq [IsDomain R] (p l A I J Λ K : R) [RealStateCutMoment p l K]
    (h3 : (3 : R) ≠ 0) (hp : p ≠ 0)
    (hA : p * A = -16 * I) (hI : 3 * I = 3 * J - 2 * Λ) (hJ : 2 * J = p * K)
    (hΛ : 2 * Λ = p ^ 2) :
    32 * A = (139 - 64 * l) * p := by
  have h := selfEnergy_a50_of_moment p l A I J Λ K hA hI hJ hΛ
  have h3p : (3 : R) * p ≠ 0 := mul_ne_zero h3 hp
  have := (mul_eq_zero.mp h).resolve_left h3p
  exact sub_eq_zero.mp this

/-- **The whole `α(Zα)⁵` coefficient.** With the vacuum-polarisation term `48 V = 5 p`
(`LambUehlingCusp.cusp_chain`), `32 A = (139 − 64 l) p` gives `96 (A + V) = (427 − 192 l) p`. -/
theorem total_a50 (p l A V : R) (hSE : 32 * A = (139 - 64 * l) * p) (hVP : 48 * V = 5 * p) :
    96 * (A + V) = (427 - 192 * l) * p := by
  linear_combination 3 * hSE + 2 * hVP

/-- **The class says no more than the term.** Given the reduction, the value
`32 A = (139 − 64 l) p` forces `p (768 K − p (95 + 192 l)) = 0`. -/
theorem moment_of_a50 (p l A I J Λ K : R) (hA : p * A = -16 * I)
    (hI : 3 * I = 3 * J - 2 * Λ) (hJ : 2 * J = p * K) (hΛ : 2 * Λ = p ^ 2)
    (hSE : 32 * A = (139 - 64 * l) * p) :
    p * (768 * K - p * (95 + 192 * l)) = 0 := by
  have hred := skeleton_reduction p A I J Λ K hA hI hJ hΛ
  linear_combination 32 * hred - 3 * p * hSE

end QOU.StandardModel.LambSelfEnergyRealState
