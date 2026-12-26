import MathlibExt.CategoricalPolyJets
import QOU.Core.QBesselAndQJacobiPerturbationJets

/-!
# Backing: differential-decimation categories and `q = 1 + ε` perturbation jets

Bundles the three parts of `thm:categorical-polyjets-and-q-perturbations` from the
proofs in `MathlibExt.CategoricalPolyJets` and `QOU.Core.QBesselAndQJacobiPerturbationJets`,
and adds the remainder-transfer step over an arbitrary ordered commutative ring (so the
exact value may be a real number, not only a rational).

-- Ref: [leitner2026] quantum-observable-universe/mass-archimedean-realisation/categorical-polyjets-and-q-perturbations.md
-/

namespace QOU.MassTheory.Backing.CategoricalPolyjetsAndQPerturbations

open MathlibExt.CategoricalPolyJets QOU.Core.QBesselAndQJacobiPerturbationJets CategoryTheory

/-- Remainder transfer (part 2, last sentence) over any ordered commutative ring `K`
(e.g. `ℝ`): if `S · L_approx` is a nonzero integer, `|L_exact - L_approx| ≤ ε_tot` and
`S · ε_tot < 1` with `S > 0`, then `L_exact ≠ 0`. -/
theorem remainder_transfer {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (S Lapprox Lexact eps : K) (hS : 0 < S) (n : ℤ) (hn : n ≠ 0)
    (hclear : S * Lapprox = (n : K)) (herr : |Lexact - Lapprox| ≤ eps)
    (hsmall : S * eps < 1) : Lexact ≠ 0 := by
  intro h0
  rw [h0, zero_sub, abs_neg] at herr
  have h1 : (1 : K) ≤ |(n : K)| := by
    rw [← Int.cast_abs]; exact_mod_cast Int.one_le_abs hn
  have h2 : |(n : K)| = S * |Lapprox| := by
    rw [← hclear, abs_mul, abs_of_pos hS]
  have h3 : S * |Lapprox| ≤ S * eps := mul_le_mul_of_nonneg_left herr hS.le
  linarith

/-- The `ε¹` mode of the `q`-Bessel jet with its factorial denominators cleared
(divided-power form, no factorial inverted): `4 · k! (ν+k)! · [X^k] 𝒥_ν^{(1)} =
-(-1)^k (k(k-1) + (ν+k)(ν+k-1))`. -/
theorem coeffEps_one_qBesselPerturbJet_cleared (ν k : ℕ) :
    4 * (((k.factorial : ℚ) * ((ν + k).factorial : ℚ)) *
        PowerSeries.coeff k (coeffEps 1 (qBesselPerturbJet ν))) =
      -((-1 : ℚ) ^ k *
        ((k : ℚ) * ((k : ℚ) - 1) + ((ν + k : ℕ) : ℚ) * (((ν + k : ℕ) : ℚ) - 1))) := by
  rw [coeffEps_one_qBesselPerturbJet]
  generalize hF : ((k.factorial : ℚ) * ((ν + k).factorial : ℚ)) = F
  have hF0 : F ≠ 0 := by rw [← hF]; positivity
  generalize ((k : ℚ) * ((k : ℚ) - 1) + ((ν + k : ℕ) : ℚ) * (((ν + k : ℕ) : ℚ) - 1)) = B
  calc 4 * (F * (-((-1 : ℚ) ^ k / F) * B / 4)) = -((-1 : ℚ) ^ k * B) * (F * F⁻¹) := by ring
    _ = -((-1 : ℚ) ^ k * B) := by rw [mul_inv_cancel₀ hF0, mul_one]

/-- **`thm:categorical-polyjets-and-q-perturbations`**, all three parts.

Part 1: decimation/Euler intertwining `Δ_N (P(ϑ) f) = P(Nϑ) (Δ_N f)` over any `CommRing R`
(the case `P = θ` is `Δ_N ϑ = N ϑ Δ_N`), the category structure on `PolyJetCat R` with
composite `(N,P) ≫ (M,Q) = (NM, Q(θ) P(Mθ))`, the iterated eigenvalue
`Δ₂^[r] Li_w = 2^{-rw} Li_w`, linear independence of `{Li_w}`, and `Δ₂ arctan = 0`.

Part 2: `(1-X)^{-1}` (as `geomSeries`) and `B(X)` are Eisenstein with `(1-4X)B² = 1`;
`exp`, `-ln(1-X)`, `arctan`, `Li_w` (`w ≥ 1`) and every Bessel–Siegel series `J_ν^S` are
non-Eisenstein; `-ln(1-X)` and `exp` are transcendental; and the remainder transfer.

Part 3: transcendence lifts through `ε = 0`; the `q`-Pochhammer factorisation at
`q = 1 + ε`; `[k]!_{1+ε}` has constant term `k!` and `ε`-coefficient `k!·k(k-1)/4`;
`𝒥_ν(0, X) = J_ν^S`; its `ε¹` mode; and the little `q`-Jacobi coefficients
`n(n+1)`, `n(n+1)`, `n(n+1)(2n²+2n-1)/6`. Factorial denominators are stated cleared
(divided-power form). -/
theorem categorical_polyjets_and_q_perturbations :
    -- Part 1
    (∀ {R : Type*} [CommRing R] (N : ℕ) (P : Polynomial R) (f : PowerSeries R),
      kummerDecimateR N (evalEulerPoly P f) =
        evalEulerPoly (P.comp (Polynomial.C (N : R) * Polynomial.X)) (kummerDecimateR N f)) ∧
    (∀ {R : Type*} [CommRing R] {f g h : PolyJetCat R} (φ : f ⟶ g) (ψ : g ⟶ h),
      (φ ≫ ψ).scale = φ.scale * ψ.scale ∧
      (φ ≫ ψ).diffPoly =
        ψ.diffPoly * φ.diffPoly.comp (Polynomial.C (ψ.scale : R) * Polynomial.X)) ∧
    (∀ w r : ℕ, (quadDecimate^[r]) (polylogSeries w) = ((2 : ℚ) ^ (r * w))⁻¹ • polylogSeries w) ∧
    LinearIndependent ℚ polylogSeries ∧
    quadDecimate arctanSeries = 0 ∧
    -- Part 2
    IsEisensteinJet geomSeries ∧ IsEisensteinJet centralBinomSeries ∧
    (1 - 4 * PowerSeries.X : PowerSeries ℚ) * centralBinomSeries ^ 2 = 1 ∧
    ¬ IsEisensteinJet expSeries ∧ ¬ IsEisensteinJet logSeries ∧
    ¬ IsEisensteinJet arctanSeries ∧
    (∀ w : ℕ, 1 ≤ w → ¬ IsEisensteinJet (polylogSeries w)) ∧
    (∀ ν : ℕ, ¬ IsEisensteinJet (classicalBesselSiegelJet ν)) ∧
    IsTranscendentalFormalJet logSeries ∧ IsTranscendentalFormalJet expSeries ∧
    (∀ {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
        (S Lapprox Lexact eps : K), 0 < S → ∀ n : ℤ, n ≠ 0 → S * Lapprox = (n : K) →
          |Lexact - Lapprox| ≤ eps → S * eps < 1 → Lexact ≠ 0) ∧
    -- Part 3
    (∀ F : PowerSeries (PowerSeries ℚ),
      IsTranscendentalFormalJet (evalEpsZero F) → ¬ IsPerturbativelyAlgebraicJet F) ∧
    ¬ IsPerturbativelyAlgebraicJet qExpPerturbJet ∧
    (∀ {R : Type*} [CommRing R] (k : ℕ) (ε : R),
      (∏ j ∈ Finset.Icc 1 k, ((1 + ε) ^ j - 1)) = ε ^ k * Polynomial.aeval ε (qFactEps k)) ∧
    (∀ k : ℕ, (qFactEps k).coeff 0 = (k.factorial : ℤ) ∧
      4 * (qFactEps k).coeff 1 = (k.factorial : ℤ) * (k : ℤ) * ((k : ℤ) - 1)) ∧
    (∀ ν : ℕ, evalEpsZero (qBesselPerturbJet ν) = classicalBesselSiegelJet ν) ∧
    (∀ ν : ℕ, IsTranscendentalFormalJet (classicalBesselSiegelJet ν) →
      ¬ IsPerturbativelyAlgebraicJet (qBesselPerturbJet ν)) ∧
    (∀ ν k : ℕ, 4 * (((k.factorial : ℚ) * ((ν + k).factorial : ℚ)) *
        PowerSeries.coeff k (coeffEps 1 (qBesselPerturbJet ν))) =
      -((-1 : ℚ) ^ k *
        ((k : ℚ) * ((k : ℚ) - 1) + ((ν + k : ℕ) : ℚ) * (((ν + k : ℕ) : ℚ) - 1)))) ∧
    (∀ n : ℕ,
      PowerSeries.coeff 0 (littleQJacobiLambdaJet n) = (n : ℚ) * ((n : ℚ) + 1) ∧
      PowerSeries.coeff 1 (littleQJacobiLambdaJet n) = (n : ℚ) * ((n : ℚ) + 1) ∧
      6 * PowerSeries.coeff 2 (littleQJacobiLambdaJet n) =
        (n : ℚ) * ((n : ℚ) + 1) * (2 * (n : ℚ) ^ 2 + 2 * (n : ℚ) - 1)) := by
  refine ⟨fun N P f => kummerDecimateR_evalEulerPoly N P f, fun φ ψ => ⟨rfl, rfl⟩,
    quadDecimate_iter_polylogSeries, polylogSeries_linearIndependent, quadDecimate_arctanSeries,
    geomSeries_isEisensteinJet, centralBinomSeries_isEisensteinJet, centralBinomSeries_sq_eq,
    not_isEisensteinJet.1, not_isEisensteinJet.2.1, not_isEisensteinJet.2.2.1,
    not_isEisensteinJet.2.2.2, classicalBesselSiegelJet_not_isEisensteinJet,
    logSeries_transcendental, expSeries_transcendental,
    fun S La Le e hS n hn hc he hs => remainder_transfer S La Le e hS n hn hc he hs,
    fun F hF => not_isPerturbativelyAlgebraicJet_of_evalEpsZero_transcendental hF,
    qExpPerturbJet_not_isPerturbativelyAlgebraic, qPochhammer_one_add_eps_eq,
    fun k => ⟨qFact_eps_zero_eq_factorial k, qFact_eps_one_coeff k⟩,
    evalEpsZero_qBesselPerturbJet,
    fun ν hν => qBesselPerturbJet_not_algebraic_of_classical_transcendental hν,
    coeffEps_one_qBesselPerturbJet_cleared,
    fun n => ⟨littleQJacobiLambda_eps_zero n, littleQJacobiLambda_eps_one n,
      littleQJacobiLambda_eps_two n⟩⟩

end QOU.MassTheory.Backing.CategoricalPolyjetsAndQPerturbations
