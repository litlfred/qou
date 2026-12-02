/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.CategoricalPolyJets
import Mathlib.RingTheory.DividedPowers.RatAlgebra
import Mathlib.RingTheory.PowerSeries.Derivative
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Bi-Graded Surreal Perturbation Jets `R[[ε]][[X]]` at `q = 1 + ε`, Rescaled Jackson `q`-Bessel, and Little `q`-Jacobi Eigenvalue Perturbations

This module (`0 sorry`, standard axioms only, zero `[Field]` / `field_simp` binders, zero analytic
or `QOU/Transcendental/` imports) formalizes the bi-graded perturbation algebra `R[[ε]][[X]]`
(`PowerSeries (PowerSeries R)`) governing `q = 1 + ε` expansions of `q`-hypergeometric / `q`-Bessel
and `O_q(SU(2))` little `q`-Jacobi structures across QOU:

1. **Part 1 — Bi-Graded Surreal Perturbation Ring `R[[ε]][[X]]` & Classical-Limit Transcendence Lift:**
   - Defines `evalEpsZero : PowerSeries (PowerSeries R) →+* PowerSeries R` (`F(ε, X) ↦ F(0, X)`),
     the `ε^m` surreal perturbation mode extractors `coeffEps m F : PowerSeries R`, their Cauchy
     product law `coeffEps_mul`, and mode extensionality `ext_coeffEps`.
   - Defines `IsPerturbativelyAlgebraicJet (F : PowerSeries (PowerSeries ℚ))` over
     `((ℚ[ε])[X])[Y]` and proves **for every non-zero polynomial relation**
     `not_isPerturbativelyAlgebraicJet_of_evalEpsZero_transcendental`: factoring out the maximal
     power of `ε` in the integral domain `PowerSeries (PowerSeries ℚ)` projects any non-zero
     perturbative algebraic relation onto a non-zero relation on `evalEpsZero F`.

2. **Part 2 — `q = 1 + ε` `q`-Factorial / `q`-Pochhammer Expansion & Rescaled Jackson `q`-Bessel Jet:**
   - Defines `qNumEps j = [j]_{1+ε}` and `qFactEps k = ∏_{j=1}^k [j]_{1+ε} ∈ ℤ[ε]`, proving:
     * `qPochhammer_one_add_eps_eq`: `∏_{j=1}^k ((1 + ε)^j - 1) = ε^k * aeval ε (qFactEps k)`;
     * `qFact_eps_zero_eq_factorial`: `(qFactEps k).coeff 0 = k!`;
     * `qFact_eps_one_coeff`: `4 * (qFactEps k).coeff 1 = k! * k * (k - 1)` (the exact `ε^1`
       triangular/harmonic Casimir shift!).
   - Constructs the unit `qFactJetUnit k : (PowerSeries ℚ)ˣ` in `ℚ[[ε]]`, the bi-graded `q`-exponential
     `qExpPerturbJet` (`¬ IsPerturbativelyAlgebraicJet qExpPerturbJet` proved unconditionally!),
     and the **rescaled Jackson `q`-Bessel perturbation jet** `qBesselPerturbJet ν ∈ ℚ[[ε]][[X]]`:
     * reduces at `ε = 0` (`evalEpsZero_qBesselPerturbJet`) to the classical Siegel `E`-jet
       `classicalBesselSiegelJet ν = ∑_{k ≥ 0} (-1)^k X^k / (k! (ν + k)!)` (proved non-Eisenstein
       for all `ν ∈ ℕ`, and lifting any `IsTranscendentalFormalJet (classicalBesselSiegelJet ν)`
       directly to `¬ IsPerturbativelyAlgebraicJet (qBesselPerturbJet ν)`);
     * has exact `ε^1` perturbation mode `coeffEps_one_qBesselPerturbJet` carrying the harmonic
       shift `-((-1)^k / (k! (ν + k)!)) * (k(k - 1) + (ν + k)(ν + k - 1)) / 4`.

3. **Part 3 — Little `q`-Jacobi Eigenvalue Perturbation `λ_n(1 + ε) = [n]_{(1+ε)⁻²} [n+1]_{(1+ε)²}`:**
   - Connects directly to `CompactQuantumMetrics.OqSU2LittleQJacobiBasis` (`lam n = [n]_{q⁻²}[n+1]_{q²}`)
     inside `PowerSeries ℚ` via the exact unit `oneAddEpsUnit` (`1 + ε`), proving unconditionally
     for **every** `n ∈ ℕ`:
     * `littleQJacobiLambda_eps_zero`: `coeff 0 (littleQJacobiLambdaJet n) = n * (n + 1)`
       (the classical `S^2` spherical Laplacian eigenvalue!);
     * `littleQJacobiLambda_eps_one`: `coeff 1 (littleQJacobiLambdaJet n) = n * (n + 1)`;
     * `littleQJacobiLambda_eps_two`: `6 * coeff 2 (littleQJacobiLambdaJet n) = n * (n + 1) * (2 * n^2 + 2 * n - 1)`.

-- Ref: [koelink-swarttouw-1994] Koelink & Swarttouw, J. Math. Anal. Appl. 186 (1994) 690-710
-- Ref: [askey1989qhermite] Askey, Continuous q-Hermite Polynomials, q-Series and Partitions (1989)
-- Ref: [nesterenko1996] Nesterenko, Sb. Math. 187 (1996) 1319-1348
-/

set_option autoImplicit false

namespace QOU.Core
namespace QBesselAndQJacobiPerturbationJets

open scoped BigOperators
open MathlibExt.CategoricalPolyJets

/-! ## Part 1: Bi-Graded Surreal Perturbation Ring `R[[ε]][[X]]` & Classical-Limit Lift -/

noncomputable section BiGradedPerturbationRing

/-- Classical-limit `ε = 0` specialization ring homomorphism `R[[ε]][[X]] →+* R[[X]]`
sending `F(ε, X) ↦ F(0, X)`. -/
def evalEpsZero {R : Type*} [CommRing R] :
    PowerSeries (PowerSeries R) →+* PowerSeries R :=
  PowerSeries.map PowerSeries.constantCoeff

@[simp] theorem coeff_evalEpsZero {R : Type*} [CommRing R]
    (F : PowerSeries (PowerSeries R)) (n : ℕ) :
    PowerSeries.coeff n (evalEpsZero F) = PowerSeries.coeff 0 (PowerSeries.coeff n F) := by
  rw [evalEpsZero, PowerSeries.coeff_map, PowerSeries.coeff_zero_eq_constantCoeff]

/-- Surreal perturbation mode extractor `coeffEps m : R[[ε]][[X]] →ₗ[R] R[[X]]` reading the
`[ε^m]` coefficient series of `F(ε, X)`. -/
def coeffEps {R : Type*} [CommRing R] (m : ℕ) :
    PowerSeries (PowerSeries R) →ₗ[R] PowerSeries R where
  toFun F := PowerSeries.mk fun n => PowerSeries.coeff m (PowerSeries.coeff n F)
  map_add' F G := by
    ext n
    simp [PowerSeries.coeff_mk]
  map_smul' c F := by
    ext n
    simp [PowerSeries.coeff_mk]

@[simp] theorem coeff_coeffEps {R : Type*} [CommRing R] (m : ℕ)
    (F : PowerSeries (PowerSeries R)) (n : ℕ) :
    PowerSeries.coeff n (coeffEps m F) = PowerSeries.coeff m (PowerSeries.coeff n F) := by
  change PowerSeries.coeff n
    (PowerSeries.mk fun k => PowerSeries.coeff m (PowerSeries.coeff k F)) = _
  exact PowerSeries.coeff_mk n _

theorem coeffEps_zero_eq_evalEpsZero {R : Type*} [CommRing R]
    (F : PowerSeries (PowerSeries R)) :
    coeffEps 0 F = evalEpsZero F := by
  ext n
  simp [coeff_coeffEps, coeff_evalEpsZero]

/-- Perturbative Cauchy product rule across `[ε^m]` modes. -/
theorem coeffEps_mul {R : Type*} [CommRing R] (m : ℕ)
    (F G : PowerSeries (PowerSeries R)) :
    coeffEps m (F * G) =
      ∑ p ∈ Finset.antidiagonal m, coeffEps p.1 F * coeffEps p.2 G := by
  ext n
  rw [coeff_coeffEps, PowerSeries.coeff_mul, map_sum, map_sum]
  simp only [PowerSeries.coeff_mul, coeff_coeffEps]
  exact Finset.sum_comm

/-- Two bi-graded jets in `R[[ε]][[X]]` coincide iff all their `ε^m` perturbation modes agree. -/
theorem ext_coeffEps {R : Type*} [CommRing R]
    {F G : PowerSeries (PowerSeries R)}
    (h : ∀ m : ℕ, coeffEps m F = coeffEps m G) : F = G := by
  ext n m
  have hm := congr_arg (PowerSeries.coeff n) (h m)
  simpa [coeff_coeffEps] using hm

/-- Embedding `(ℚ[ε])[X] →+* (ℚ[[ε]])[[X]]` sending inner `ε ↦ ε` and outer `X ↦ X`. -/
def coePolyEpsX : Polynomial (Polynomial ℚ) →+* PowerSeries (PowerSeries ℚ) :=
  Polynomial.eval₂RingHom
    (PowerSeries.C.comp (Polynomial.coeToPowerSeries.ringHom (R := ℚ)))
    PowerSeries.X

/-- Trivariate evaluation `((ℚ[ε])[X])[Y] →+* (ℚ[[ε]])[[X]]` sending `(ε, X, Y) ↦ (ε, X, F)`. -/
def evalBiJet (F : PowerSeries (PowerSeries ℚ)) :
    Polynomial (Polynomial (Polynomial ℚ)) →+* PowerSeries (PowerSeries ℚ) :=
  Polynomial.eval₂RingHom coePolyEpsX F

/-- A bi-graded perturbation jet `F(ε, X) ∈ ℚ[[ε]][[X]]` is **perturbatively algebraic** if a
non-zero polynomial `Φ(ε, X, Y) ∈ ((ℚ[ε])[X])[Y]` vanishes at `Y = F(ε, X)`. -/
def IsPerturbativelyAlgebraicJet (F : PowerSeries (PowerSeries ℚ)) : Prop :=
  ∃ Φ : Polynomial (Polynomial (Polynomial ℚ)), Φ ≠ 0 ∧ evalBiJet F Φ = 0

/-- Setting `ε = 0` on coefficients `((ℚ[ε])[X])[Y] →+* (ℚ[X])[Y]`. -/
def specializePolyEpsZero :
    Polynomial (Polynomial (Polynomial ℚ)) →+* Polynomial (Polynomial ℚ) :=
  Polynomial.mapRingHom (Polynomial.mapRingHom (Polynomial.evalRingHom 0))

theorem evalEpsZero_coePolyEpsX (A : Polynomial (Polynomial ℚ)) :
    evalEpsZero (coePolyEpsX A) =
      (Polynomial.mapRingHom (Polynomial.evalRingHom 0) A : PowerSeries ℚ) := by
  induction A using Polynomial.induction_on' with
  | add P Q ihP ihQ =>
    simp [map_add, ihP, ihQ]
  | monomial n p =>
    have hp0 : PowerSeries.constantCoeff (p : PowerSeries ℚ) = p.eval 0 := by
      rw [← PowerSeries.coeff_zero_eq_constantCoeff, Polynomial.coeff_coe,
        Polynomial.coeff_zero_eq_eval_zero]
    simp only [coePolyEpsX, Polynomial.coe_eval₂RingHom, Polynomial.eval₂_monomial,
      RingHom.coe_comp, Function.comp_apply, Polynomial.coeToPowerSeries.ringHom_apply,
      map_mul, map_pow, evalEpsZero, PowerSeries.map_C, PowerSeries.map_X, hp0,
      Polynomial.coe_mapRingHom, Polynomial.map_monomial, Polynomial.coe_evalRingHom,
      Polynomial.coe_monomial]
    ext k
    simp [PowerSeries.coeff_C_mul, PowerSeries.coeff_X_pow, PowerSeries.coeff_monomial]

/-- Compatibility of `evalEpsZero` with `evalBiJet`:
`evalEpsZero (evalBiJet F Φ) = evalJet (evalEpsZero F) (specializePolyEpsZero Φ)`. -/
theorem evalEpsZero_evalBiJet (F : PowerSeries (PowerSeries ℚ))
    (Φ : Polynomial (Polynomial (Polynomial ℚ))) :
    evalEpsZero (evalBiJet F Φ) = evalJet (evalEpsZero F) (specializePolyEpsZero Φ) := by
  unfold evalBiJet evalJet specializePolyEpsZero
  rw [Polynomial.coe_eval₂RingHom, Polynomial.coe_eval₂RingHom, Polynomial.coe_mapRingHom,
    Polynomial.eval₂_map, Polynomial.hom_eval₂]
  refine Polynomial.eval₂_congr (RingHom.ext fun A => ?_) rfl rfl
  exact evalEpsZero_coePolyEpsX A

private def shiftDownPoly (p : Polynomial ℚ) : Polynomial ℚ :=
  ∑ k ∈ Finset.range p.natDegree, Polynomial.monomial k (p.coeff (k + 1))

private lemma coeff_shiftDownPoly (p : Polynomial ℚ) (k : ℕ) :
    (shiftDownPoly p).coeff k = p.coeff (k + 1) := by
  unfold shiftDownPoly
  rw [Polynomial.finset_sum_coeff]
  by_cases hk : k < p.natDegree
  · rw [Finset.sum_eq_single k]
    · simp
    · intro l _ hlk
      rw [Polynomial.coeff_monomial]
      exact if_neg hlk
    · intro habs
      exact False.elim (habs (Finset.mem_range.mpr hk))
  · have hgt : p.natDegree < k + 1 := by omega
    rw [Polynomial.coeff_eq_zero_of_natDegree_lt hgt]
    refine Finset.sum_eq_zero fun l hl => ?_
    have hlk : l ≠ k := by
      have hlt := Finset.mem_range.mp hl
      omega
    simp [Polynomial.coeff_monomial, hlk]

private lemma eq_X_mul_shiftDownPoly {p : Polynomial ℚ} (h0 : p.eval 0 = 0) :
    p = Polynomial.X * shiftDownPoly p := by
  ext n
  cases n with
  | zero =>
    rw [Polynomial.coeff_zero_eq_eval_zero, h0, Polynomial.coeff_X_mul_zero]
  | succ k =>
    rw [Polynomial.coeff_X_mul, coeff_shiftDownPoly]

/-- **All-Degree Classical-Limit Algebraicity Descent (`isAlgebraicFormalJet_evalEpsZero`):**
If `F(ε, X) ∈ ℚ[[ε]][[X]]` satisfies **any** non-zero polynomial equation over `ℚ[ε, X]`, then
its classical limit `F(0, X) = evalEpsZero F` is algebraic over `ℚ[X]`! -/
theorem isAlgebraicFormalJet_evalEpsZero {F : PowerSeries (PowerSeries ℚ)}
    (hF : IsPerturbativelyAlgebraicJet F) :
    IsAlgebraicFormalJet (evalEpsZero F) := by
  let maxEpsDeg : Polynomial (Polynomial (Polynomial ℚ)) → ℕ := fun Φ =>
    Φ.support.sup fun i => (Φ.coeff i).support.sup fun j => ((Φ.coeff i).coeff j).natDegree
  suffices ∀ (D : ℕ) (Φ : Polynomial (Polynomial (Polynomial ℚ))),
      maxEpsDeg Φ ≤ D → Φ ≠ 0 → evalBiJet F Φ = 0 →
        IsAlgebraicFormalJet (evalEpsZero F) by
    rcases hF with ⟨Φ, hΦ_ne, hΦ0⟩
    exact this (maxEpsDeg Φ) Φ le_rfl hΦ_ne hΦ0
  intro D
  induction D using Nat.strong_induction_on with
  | h D ih =>
    intro Φ hD hΦ_ne hΦ0
    by_cases hspec : specializePolyEpsZero Φ ≠ 0
    · refine ⟨specializePolyEpsZero Φ, hspec, ?_⟩
      rw [← evalEpsZero_evalBiJet, hΦ0, map_zero]
    · push_neg at hspec
      have hp_eval0 : ∀ i j : ℕ, ((Φ.coeff i).coeff j).eval 0 = 0 := fun i j => by
        have hij := congr_arg (fun T => (T.coeff i).coeff j) hspec
        simpa [specializePolyEpsZero] using hij
      have hp_fac : ∀ i j : ℕ,
          (Φ.coeff i).coeff j = Polynomial.X * shiftDownPoly ((Φ.coeff i).coeff j) :=
        fun i j => eq_X_mul_shiftDownPoly (hp_eval0 i j)
      let divEpsX : Polynomial (Polynomial ℚ) → Polynomial (Polynomial ℚ) := fun A =>
        ∑ j ∈ A.support, Polynomial.monomial j (shiftDownPoly (A.coeff j))
      have hcoeff_divEpsX : ∀ (A : Polynomial (Polynomial ℚ)) (j : ℕ),
          (divEpsX A).coeff j = shiftDownPoly (A.coeff j) := fun A j => by
        dsimp [divEpsX]
        rw [Polynomial.finset_sum_coeff]
        by_cases hj : j ∈ A.support
        · rw [Finset.sum_eq_single j]
          · simp
          · intro l _ hlj
            rw [Polynomial.coeff_monomial]
            exact if_neg hlj
          · intro habs
            exact False.elim (habs hj)
        · have hAj0 : A.coeff j = 0 := Polynomial.notMem_support_iff.mp hj
          have hdiv0 : shiftDownPoly 0 = 0 := by simp [shiftDownPoly]
          rw [hAj0, hdiv0]
          refine Finset.sum_eq_zero fun l hl => ?_
          have hlj : l ≠ j := fun heq => hj (heq ▸ hl)
          simp [Polynomial.coeff_monomial, hlj]
      let Ψ : Polynomial (Polynomial (Polynomial ℚ)) :=
        ∑ i ∈ Φ.support, Polynomial.monomial i (divEpsX (Φ.coeff i))
      have hcoeff_Ψ : ∀ i j : ℕ,
          (Ψ.coeff i).coeff j = shiftDownPoly ((Φ.coeff i).coeff j) := fun i j => by
        have hΨi : Ψ.coeff i = divEpsX (Φ.coeff i) := by
          dsimp [Ψ]
          rw [Polynomial.finset_sum_coeff]
          by_cases hi : i ∈ Φ.support
          · rw [Finset.sum_eq_single i]
            · simp
            · intro l _ hli
              rw [Polynomial.coeff_monomial]
              exact if_neg hli
            · intro habs
              exact False.elim (habs hi)
          · have hΦi0 : Φ.coeff i = 0 := Polynomial.notMem_support_iff.mp hi
            have hd0 : divEpsX 0 = 0 := by simp [divEpsX]
            rw [hΦi0, hd0]
            refine Finset.sum_eq_zero fun l hl => ?_
            have hli : l ≠ i := fun heq => hi (heq ▸ hl)
            simp [Polynomial.coeff_monomial, hli]
        rw [hΨi, hcoeff_divEpsX]
      have hΦ_eq_eps_Ψ :
          Φ = Polynomial.C (Polynomial.C Polynomial.X) * Ψ := by
        ext i j k
        rw [Polynomial.coeff_C_mul, Polynomial.coeff_C_mul, hcoeff_Ψ i j, ← hp_fac i j]
      have hΨ_ne : Ψ ≠ 0 := fun h0 => hΦ_ne (by simp [hΦ_eq_eps_Ψ, h0])
      have hD_pos : 1 ≤ D := by
        have hi_ne : Φ.coeff Φ.natDegree ≠ 0 := by
          rw [← Polynomial.leadingCoeff]
          exact Polynomial.leadingCoeff_ne_zero.mpr hΦ_ne
        set i := Φ.natDegree
        have hij_ne : (Φ.coeff i).coeff (Φ.coeff i).natDegree ≠ 0 := by
          rw [← Polynomial.leadingCoeff]
          exact Polynomial.leadingCoeff_ne_zero.mpr hi_ne
        set j := (Φ.coeff i).natDegree
        have hi_mem : i ∈ Φ.support := Polynomial.mem_support_iff.mpr hi_ne
        have hj_mem : j ∈ (Φ.coeff i).support := Polynomial.mem_support_iff.mpr hij_ne
        have hdeg_pos : 1 ≤ ((Φ.coeff i).coeff j).natDegree := by
          have hfac := hp_fac i j
          have hq_ne : shiftDownPoly ((Φ.coeff i).coeff j) ≠ 0 := by
            intro h0
            rw [h0, mul_zero] at hfac
            exact hij_ne hfac
          conv_rhs => rw [hfac]
          rw [Polynomial.natDegree_mul Polynomial.X_ne_zero hq_ne, Polynomial.natDegree_X]
          omega
        have hle1 : ((Φ.coeff i).coeff j).natDegree ≤
            (Φ.coeff i).support.sup fun l => ((Φ.coeff i).coeff l).natDegree :=
          Finset.le_sup (f := fun l => ((Φ.coeff i).coeff l).natDegree) hj_mem
        have hle2 : ((Φ.coeff i).support.sup fun l => ((Φ.coeff i).coeff l).natDegree) ≤
            maxEpsDeg Φ :=
          Finset.le_sup
            (f := fun r => (Φ.coeff r).support.sup fun l => ((Φ.coeff r).coeff l).natDegree)
            hi_mem
        exact le_trans hdeg_pos (le_trans hle1 (le_trans hle2 hD))
      have hΨ_deg : maxEpsDeg Ψ ≤ D - 1 := by
        refine Finset.sup_le fun i hi => Finset.sup_le fun j hj => ?_
        have hΨij_ne : (Ψ.coeff i).coeff j ≠ 0 := Polynomial.mem_support_iff.mp hj
        rw [hcoeff_Ψ i j] at hΨij_ne ⊢
        have hΦij_ne : (Φ.coeff i).coeff j ≠ 0 := by
          intro h0
          apply hΨij_ne
          simp [shiftDownPoly, h0]
        have hΦi_ne : Φ.coeff i ≠ 0 := fun h0 => hΦij_ne (by simp [h0])
        have hi_Φ : i ∈ Φ.support := Polynomial.mem_support_iff.mpr hΦi_ne
        have hj_Φ : j ∈ (Φ.coeff i).support := Polynomial.mem_support_iff.mpr hΦij_ne
        have hΦij_le_D : ((Φ.coeff i).coeff j).natDegree ≤ D := by
          have h1 := Finset.le_sup (f := fun l => ((Φ.coeff i).coeff l).natDegree) hj_Φ
          have h2 := Finset.le_sup
            (f := fun r => (Φ.coeff r).support.sup fun l => ((Φ.coeff r).coeff l).natDegree) hi_Φ
          exact le_trans h1 (le_trans h2 hD)
        have hfac := hp_fac i j
        have hdeg_add : ((Φ.coeff i).coeff j).natDegree =
            1 + (shiftDownPoly ((Φ.coeff i).coeff j)).natDegree := by
          conv_lhs => rw [hfac]
          rw [Polynomial.natDegree_mul Polynomial.X_ne_zero hΨij_ne, Polynomial.natDegree_X]
        omega
      have heps_ne : evalBiJet F (Polynomial.C (Polynomial.C Polynomial.X)) ≠ 0 := by
        have hev_eps : evalBiJet F (Polynomial.C (Polynomial.C Polynomial.X)) =
            PowerSeries.C (PowerSeries.X : PowerSeries ℚ) := by
          simp [evalBiJet, coePolyEpsX, Polynomial.coe_X]
        rw [hev_eps]
        intro h0
        have hc0 := congr_arg (PowerSeries.coeff 0) h0
        simp only [PowerSeries.coeff_zero_C, map_zero] at hc0
        have hc1 := congr_arg (PowerSeries.coeff 1) hc0
        simp [PowerSeries.coeff_X] at hc1
      have hΨ_eval0 : evalBiJet F Ψ = 0 := by
        rw [hΦ_eq_eps_Ψ, map_mul] at hΦ0
        exact (mul_eq_zero.mp hΦ0).resolve_left heps_ne
      exact ih (D - 1) (by omega) Ψ hΨ_deg hΨ_ne hΨ_eval0

/-- **Contrapositive Perturbative Transcendence Lift
(`not_isPerturbativelyAlgebraicJet_of_evalEpsZero_transcendental`):**
Whenever the classical limit `F(0, X)` is a transcendental formal jet over `ℚ[X]`, the bi-graded
perturbation jet `F(ε, X) ∈ ℚ[[ε]][[X]]` is perturbatively transcendental over `ℚ[ε, X]`. -/
theorem not_isPerturbativelyAlgebraicJet_of_evalEpsZero_transcendental
    {F : PowerSeries (PowerSeries ℚ)}
    (htrans : IsTranscendentalFormalJet (evalEpsZero F)) :
    ¬ IsPerturbativelyAlgebraicJet F :=
  fun halg => htrans (isAlgebraicFormalJet_evalEpsZero halg)

end BiGradedPerturbationRing

/-! ## Part 2: `q = 1 + ε` `q`-Factorial Perturbation & Rescaled Jackson `q`-Bessel Jet -/

noncomputable section QBesselPerturbation

private lemma ps_coeff_zero_mul (f g : PowerSeries ℚ) :
    PowerSeries.coeff 0 (f * g) = PowerSeries.coeff 0 f * PowerSeries.coeff 0 g := by
  rw [PowerSeries.coeff_mul, Finset.Nat.antidiagonal_zero]
  simp

private lemma ps_coeff_one_mul (f g : PowerSeries ℚ) :
    PowerSeries.coeff 1 (f * g) =
      PowerSeries.coeff 0 f * PowerSeries.coeff 1 g +
        PowerSeries.coeff 1 f * PowerSeries.coeff 0 g := by
  have ha1 : Finset.antidiagonal 1 = ({(0, 1), (1, 0)} : Finset (ℕ × ℕ)) := by decide
  rw [PowerSeries.coeff_mul, ha1]
  simp

private lemma ps_coeff_two_mul (f g : PowerSeries ℚ) :
    PowerSeries.coeff 2 (f * g) =
      PowerSeries.coeff 0 f * PowerSeries.coeff 2 g +
        PowerSeries.coeff 1 f * PowerSeries.coeff 1 g +
        PowerSeries.coeff 2 f * PowerSeries.coeff 0 g := by
  have ha2 : Finset.antidiagonal 2 = ({(0, 2), (1, 1), (2, 0)} : Finset (ℕ × ℕ)) := by decide
  rw [PowerSeries.coeff_mul, ha2]
  simp [add_assoc]

/-- Polynomial `q`-number `[j]_{1+ε} = ∑_{m=0}^{j-1} (1 + X)^m ∈ ℤ[ε]`. -/
def qNumEps (j : ℕ) : Polynomial ℤ :=
  ∑ m ∈ Finset.range j, (1 + Polynomial.X) ^ m

/-- Polynomial `q`-factorial `[k]_{1+ε}! = ∏_{j=1}^k [j]_{1+ε} ∈ ℤ[ε]`. -/
def qFactEps (k : ℕ) : Polynomial ℤ :=
  ∏ j ∈ Finset.Icc 1 k, qNumEps j

/-- Exact `q = 1 + ε` `q`-Pochhammer factorization over any `[CommRing R]`:
`∏_{j=1}^k ((1 + ε)^j - 1) = ε^k * aeval ε (qFactEps k)`. -/
theorem qPochhammer_one_add_eps_eq {R : Type*} [CommRing R] (k : ℕ) (ε : R) :
    (∏ j ∈ Finset.Icc 1 k, ((1 + ε) ^ j - 1)) =
      ε ^ k * Polynomial.aeval ε (qFactEps k) := by
  have hgeom : ∀ j : ℕ, (1 + ε) ^ j - 1 = ε * Polynomial.aeval ε (qNumEps j) := by
    intro j
    induction j with
    | zero =>
      simp [qNumEps]
    | succ m ih =>
      unfold qNumEps at ih ⊢
      rw [Finset.sum_range_succ, map_add, map_pow, map_add, map_one, Polynomial.aeval_X,
        mul_add, ← ih, pow_succ]
      ring
  unfold qFactEps
  rw [map_prod]
  have hcard : (Finset.Icc 1 k).card = k := by
    rw [Nat.card_Icc]
    omega
  calc (∏ j ∈ Finset.Icc 1 k, ((1 + ε) ^ j - 1))
      = ∏ j ∈ Finset.Icc 1 k, (ε * Polynomial.aeval ε (qNumEps j)) :=
          Finset.prod_congr rfl fun j _ => hgeom j
    _ = (∏ _j ∈ Finset.Icc 1 k, ε) * ∏ j ∈ Finset.Icc 1 k, Polynomial.aeval ε (qNumEps j) :=
          Finset.prod_mul_distrib
    _ = ε ^ k * ∏ j ∈ Finset.Icc 1 k, Polynomial.aeval ε (qNumEps j) := by
          rw [Finset.prod_const, hcard]

theorem qNumEps_coeff_zero (j : ℕ) : (qNumEps j).coeff 0 = (j : ℤ) := by
  induction j with
  | zero =>
    simp [qNumEps]
  | succ m ih =>
    unfold qNumEps at ih ⊢
    rw [Finset.sum_range_succ, Polynomial.coeff_add, ih]
    have hc0 : ((1 + Polynomial.X : Polynomial ℤ) ^ m).coeff 0 = 1 := by
      rw [Polynomial.coeff_zero_eq_eval_zero, Polynomial.eval_pow, Polynomial.eval_add,
        Polynomial.eval_one, Polynomial.eval_X, add_zero, one_pow]
    rw [hc0]
    push_cast
    ring

theorem two_mul_qNumEps_coeff_one (j : ℕ) :
    2 * (qNumEps j).coeff 1 = (j : ℤ) * ((j : ℤ) - 1) := by
  have hpow_c1 : ∀ m : ℕ, ((1 + Polynomial.X : Polynomial ℤ) ^ m).coeff 1 = (m : ℤ) := by
    intro m
    induction m with
    | zero => simp [Polynomial.coeff_one]
    | succ r ihr =>
      have hmul : (1 + Polynomial.X : Polynomial ℤ) ^ (r + 1) =
          (1 + Polynomial.X) ^ r + Polynomial.X * (1 + Polynomial.X) ^ r := by
        rw [pow_succ]
        ring
      have hc0 : ((1 + Polynomial.X : Polynomial ℤ) ^ r).coeff 0 = 1 := by
        rw [Polynomial.coeff_zero_eq_eval_zero, Polynomial.eval_pow, Polynomial.eval_add,
          Polynomial.eval_one, Polynomial.eval_X, add_zero, one_pow]
      rw [hmul, Polynomial.coeff_add, Polynomial.coeff_X_mul, ihr, hc0]
      push_cast
      ring
  induction j with
  | zero =>
    simp [qNumEps]
  | succ m ih =>
    unfold qNumEps at ih ⊢
    rw [Finset.sum_range_succ, Polynomial.coeff_add, hpow_c1 m]
    push_cast
    linarith

/-- **`ε = 0` Classical Limit of `[k]_{1+ε}!` (`qFact_eps_zero_eq_factorial`):**
`(qFactEps k).coeff 0 = k!`. -/
theorem qFact_eps_zero_eq_factorial (k : ℕ) :
    (qFactEps k).coeff 0 = (k.factorial : ℤ) := by
  induction k with
  | zero =>
    simp [qFactEps]
  | succ m ih =>
    unfold qFactEps at ih ⊢
    rw [Finset.prod_Icc_succ_top (by omega), Polynomial.coeff_zero_eq_eval_zero,
      Polynomial.eval_mul, ← Polynomial.coeff_zero_eq_eval_zero,
      ← Polynomial.coeff_zero_eq_eval_zero, ih, qNumEps_coeff_zero, Nat.factorial_succ]
    push_cast
    ring

/-- **`ε^1` Perturbation Coefficient of `[k]_{1+ε}!` (`qFact_eps_one_coeff`):**
`4 * (qFactEps k).coeff 1 = k! * k * (k - 1)`. -/
theorem qFact_eps_one_coeff (k : ℕ) :
    4 * (qFactEps k).coeff 1 = (k.factorial : ℤ) * (k : ℤ) * ((k : ℤ) - 1) := by
  induction k with
  | zero =>
    simp [qFactEps, Polynomial.coeff_one]
  | succ m ih =>
    have hprod : qFactEps (m + 1) = qFactEps m * qNumEps (m + 1) := by
      unfold qFactEps
      exact Finset.prod_Icc_succ_top (by omega) _
    have ha1 : Finset.antidiagonal 1 = ({(0, 1), (1, 0)} : Finset (ℕ × ℕ)) := by decide
    have hc1 : (qFactEps (m + 1)).coeff 1 =
        (qFactEps m).coeff 0 * (qNumEps (m + 1)).coeff 1 +
          (qFactEps m).coeff 1 * (qNumEps (m + 1)).coeff 0 := by
      rw [hprod, Polynomial.coeff_mul, ha1]
      simp
    have hqn1 := two_mul_qNumEps_coeff_one (m + 1)
    rw [hc1, qFact_eps_zero_eq_factorial m, qNumEps_coeff_zero (m + 1), Nat.factorial_succ]
    push_cast at hqn1 ih ⊢
    linear_combination (m + 1 : ℤ) * ih + 2 * (m.factorial : ℤ) * hqn1

/-- `[k]_{1+ε}!` coerced into `PowerSeries ℚ`. -/
def qFactSeries (k : ℕ) : PowerSeries ℚ :=
  ((qFactEps k).map (Int.castRingHom ℚ) : PowerSeries ℚ)

theorem constantCoeff_qFactSeries (k : ℕ) :
    PowerSeries.constantCoeff (qFactSeries k) = (k.factorial : ℚ) := by
  unfold qFactSeries
  rw [← PowerSeries.coeff_zero_eq_constantCoeff, Polynomial.coeff_coe, Polynomial.coeff_map,
    qFact_eps_zero_eq_factorial]
  simp

theorem coeff_one_qFactSeries (k : ℕ) :
    PowerSeries.coeff 1 (qFactSeries k) =
      (k.factorial : ℚ) * (k : ℚ) * ((k : ℚ) - 1) / 4 := by
  unfold qFactSeries
  rw [Polynomial.coeff_coe, Polynomial.coeff_map]
  have h4 : 4 * (((qFactEps k).coeff 1 : ℤ) : ℚ) =
      (k.factorial : ℚ) * (k : ℚ) * ((k : ℚ) - 1) := by
    exact_mod_cast qFact_eps_one_coeff k
  simp only [eq_intCast]
  linarith

theorem isUnit_qFactSeries (k : ℕ) : IsUnit (qFactSeries k) := by
  rw [PowerSeries.isUnit_iff_constantCoeff, constantCoeff_qFactSeries]
  exact IsUnit.mk0 (k.factorial : ℚ) (Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero k))

/-- Because `constantCoeff (qFactSeries k) = k! ≠ 0` in `ℚ`, `qFactSeries k` is an exact unit
in `PowerSeries ℚ`. -/
def qFactJetUnit (k : ℕ) : (PowerSeries ℚ)ˣ :=
  (isUnit_qFactSeries k).unit

@[simp] theorem val_qFactJetUnit (k : ℕ) :
    ((qFactJetUnit k : (PowerSeries ℚ)ˣ) : PowerSeries ℚ) = qFactSeries k :=
  (isUnit_qFactSeries k).unit_spec

theorem coeff_zero_inv_qFactJetUnit (k : ℕ) :
    PowerSeries.coeff 0 (((qFactJetUnit k)⁻¹ : (PowerSeries ℚ)ˣ) : PowerSeries ℚ) =
      1 / (k.factorial : ℚ) := by
  have hmul : qFactSeries k * (((qFactJetUnit k)⁻¹ : (PowerSeries ℚ)ˣ) : PowerSeries ℚ) = 1 := by
    rw [← val_qFactJetUnit k]
    exact Units.mul_inv (qFactJetUnit k)
  have hc0 := congr_arg PowerSeries.constantCoeff hmul
  rw [map_mul, map_one, constantCoeff_qFactSeries,
    ← PowerSeries.coeff_zero_eq_constantCoeff] at hc0
  have hkf : (k.factorial : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero k)
  rw [eq_div_iff hkf, mul_comm]
  exact hc0

theorem coeff_one_inv_qFactJetUnit (k : ℕ) :
    PowerSeries.coeff 1 (((qFactJetUnit k)⁻¹ : (PowerSeries ℚ)ˣ) : PowerSeries ℚ) =
      -((k : ℚ) * ((k : ℚ) - 1)) / (4 * (k.factorial : ℚ)) := by
  have hmul : qFactSeries k * (((qFactJetUnit k)⁻¹ : (PowerSeries ℚ)ˣ) : PowerSeries ℚ) = 1 := by
    rw [← val_qFactJetUnit k]
    exact Units.mul_inv (qFactJetUnit k)
  have hc1 := congr_arg (PowerSeries.coeff 1) hmul
  rw [ps_coeff_one_mul, PowerSeries.coeff_one, if_neg one_ne_zero] at hc1
  have h0_f : PowerSeries.coeff 0 (qFactSeries k) = (k.factorial : ℚ) := by
    rw [PowerSeries.coeff_zero_eq_constantCoeff, constantCoeff_qFactSeries]
  rw [h0_f, coeff_one_qFactSeries, coeff_zero_inv_qFactJetUnit] at hc1
  have hkf : (k.factorial : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero k)
  have h4kf : (4 : ℚ) * (k.factorial : ℚ) ≠ 0 := mul_ne_zero (by norm_num) hkf
  rw [eq_div_iff h4kf]
  have hcancel : (k.factorial : ℚ) * (k : ℚ) * ((k : ℚ) - 1) / 4 * (1 / (k.factorial : ℚ)) =
      (k : ℚ) * ((k : ℚ) - 1) / 4 := by
    calc (k.factorial : ℚ) * (k : ℚ) * ((k : ℚ) - 1) / 4 * (1 / (k.factorial : ℚ))
        = ((k.factorial : ℚ) * (1 / (k.factorial : ℚ))) * ((k : ℚ) * ((k : ℚ) - 1) / 4) := by ring
      _ = (k : ℚ) * ((k : ℚ) - 1) / 4 := by rw [mul_one_div_cancel hkf, one_mul]
  rw [hcancel] at hc1
  linarith

/-- **Bi-Graded `q = 1 + ε` Exponential Perturbation Jet (`qExpPerturbJet`):**
`∑_{k ≥ 0} X^k / [k]_{1+ε}! ∈ ℚ[[ε]][[X]]`. -/
def qExpPerturbJet : PowerSeries (PowerSeries ℚ) :=
  PowerSeries.mk fun k => (((qFactJetUnit k)⁻¹ : (PowerSeries ℚ)ˣ) : PowerSeries ℚ)

theorem evalEpsZero_qExpPerturbJet : evalEpsZero qExpPerturbJet = expSeries := by
  ext k
  rw [coeff_evalEpsZero]
  simp [qExpPerturbJet, PowerSeries.coeff_mk, coeff_zero_inv_qFactJetUnit, expSeries]

/-- **Unconditional Perturbative Transcendence of `qExpPerturbJet`:**
Immediate corollary of `evalEpsZero_qExpPerturbJet`, `expSeries_transcendental`, and
`not_isPerturbativelyAlgebraicJet_of_evalEpsZero_transcendental`. -/
theorem qExpPerturbJet_not_isPerturbativelyAlgebraic :
    ¬ IsPerturbativelyAlgebraicJet qExpPerturbJet := by
  refine not_isPerturbativelyAlgebraicJet_of_evalEpsZero_transcendental ?_
  rw [evalEpsZero_qExpPerturbJet]
  exact expSeries_transcendental

/-- Classical rescaled Bessel Siegel `E`-jet `∑_{k ≥ 0} (-1)^k X^k / (k! (ν + k)!) ∈ ℚ[[X]]`. -/
def classicalBesselSiegelJet (ν : ℕ) : PowerSeries ℚ :=
  PowerSeries.mk fun k =>
    (-1 : ℚ) ^ k / ((k.factorial : ℚ) * ((ν + k).factorial : ℚ))

/-- For every order `ν ∈ ℕ`, `classicalBesselSiegelJet ν` fails `IsEisensteinJet`. -/
theorem classicalBesselSiegelJet_not_isEisensteinJet (ν : ℕ) :
    ¬ IsEisensteinJet (classicalBesselSiegelJet ν) := by
  refine not_isEisensteinJet_of_prime_unit_div (ν + 3) fun p hp _ => ?_
  have hd_ne : p.factorial * (ν + p).factorial ≠ 0 :=
    mul_ne_zero (Nat.factorial_ne_zero p) (Nat.factorial_ne_zero (ν + p))
  have hp_dvd : p ∣ p.factorial * (ν + p).factorial :=
    dvd_mul_of_dvd_left (hp.dvd_factorial.mpr le_rfl) _
  refine ⟨(-1 : ℤ) ^ p, p.factorial * (ν + p).factorial, ?_, hd_ne, hp_dvd, ?_⟩
  · rw [← mul_pow]
    norm_num
  · simp [classicalBesselSiegelJet, PowerSeries.coeff_mk, Nat.cast_mul]

/-- **Bi-Graded Rescaled Jackson `q`-Bessel Perturbation Jet (`qBesselPerturbJet ν`):**
`∑_{k ≥ 0} (-1)^k X^k / ([k]_{1+ε}! * [ν + k]_{1+ε}!) ∈ ℚ[[ε]][[X]]`. -/
def qBesselPerturbJet (ν : ℕ) : PowerSeries (PowerSeries ℚ) :=
  PowerSeries.mk fun k =>
    ((-1 : ℚ) ^ k) •
      ((((qFactJetUnit k * qFactJetUnit (ν + k))⁻¹ : (PowerSeries ℚ)ˣ) : PowerSeries ℚ))

/-- **Classical `ε = 0` Reduction of Jackson `q`-Bessel (`evalEpsZero_qBesselPerturbJet`):**
`evalEpsZero (qBesselPerturbJet ν) = classicalBesselSiegelJet ν`. -/
theorem evalEpsZero_qBesselPerturbJet (ν : ℕ) :
    evalEpsZero (qBesselPerturbJet ν) = classicalBesselSiegelJet ν := by
  ext k
  rw [coeff_evalEpsZero]
  have hinv_mul : (((qFactJetUnit k * qFactJetUnit (ν + k))⁻¹ : (PowerSeries ℚ)ˣ) : PowerSeries ℚ) =
      (((qFactJetUnit k)⁻¹ : (PowerSeries ℚ)ˣ) : PowerSeries ℚ) *
        (((qFactJetUnit (ν + k))⁻¹ : (PowerSeries ℚ)ˣ) : PowerSeries ℚ) := by
    rw [mul_inv_rev, Units.val_mul, mul_comm]
  simp only [qBesselPerturbJet, PowerSeries.coeff_mk, hinv_mul, map_smul, smul_eq_mul,
    ps_coeff_zero_mul, coeff_zero_inv_qFactJetUnit, classicalBesselSiegelJet]
  ring

/-- **Perturbative Transcendence Lift for Jackson `q`-Bessel:**
Classical formal transcendence of `classicalBesselSiegelJet ν` lifts immediately to
`¬ IsPerturbativelyAlgebraicJet (qBesselPerturbJet ν)`. -/
theorem qBesselPerturbJet_not_algebraic_of_classical_transcendental {ν : ℕ}
    (hν : IsTranscendentalFormalJet (classicalBesselSiegelJet ν)) :
    ¬ IsPerturbativelyAlgebraicJet (qBesselPerturbJet ν) := by
  refine not_isPerturbativelyAlgebraicJet_of_evalEpsZero_transcendental ?_
  rwa [evalEpsZero_qBesselPerturbJet]

/-- **Exact `ε^1` Perturbation Mode of Rescaled Jackson `q`-Bessel (`coeffEps_one_qBesselPerturbJet`):**
Carries the exact quadratic/harmonic Casimir shift
`-((-1)^k / (k! (ν + k)!)) * (k(k - 1) + (ν + k)(ν + k - 1)) / 4`. -/
theorem coeffEps_one_qBesselPerturbJet (ν k : ℕ) :
    PowerSeries.coeff k (coeffEps 1 (qBesselPerturbJet ν)) =
      -((-1 : ℚ) ^ k / ((k.factorial : ℚ) * ((ν + k).factorial : ℚ))) *
        ((k : ℚ) * ((k : ℚ) - 1) + ((ν + k : ℕ) : ℚ) * (((ν + k : ℕ) : ℚ) - 1)) / 4 := by
  rw [coeff_coeffEps]
  have hinv_mul : (((qFactJetUnit k * qFactJetUnit (ν + k))⁻¹ : (PowerSeries ℚ)ˣ) : PowerSeries ℚ) =
      (((qFactJetUnit k)⁻¹ : (PowerSeries ℚ)ˣ) : PowerSeries ℚ) *
        (((qFactJetUnit (ν + k))⁻¹ : (PowerSeries ℚ)ˣ) : PowerSeries ℚ) := by
    rw [mul_inv_rev, Units.val_mul, mul_comm]
  simp only [qBesselPerturbJet, PowerSeries.coeff_mk, hinv_mul, map_smul, smul_eq_mul,
    ps_coeff_one_mul, coeff_zero_inv_qFactJetUnit, coeff_one_inv_qFactJetUnit]
  ring

end QBesselPerturbation

/-! ## Part 3: Little `q`-Jacobi Eigenvalue Perturbation `λ_n(1 + ε) = [n]_{(1+ε)⁻²} [n+1]_{(1+ε)²}` -/

noncomputable section LittleQJacobiEigenvaluePerturbation

/-- Alternating geometric inverse `(1 + ε)⁻¹ = ∑_{k ≥ 0} (-1)^k ε^k` in `PowerSeries ℚ`. -/
def invOneAddEps : PowerSeries ℚ :=
  PowerSeries.mk fun k => (-1 : ℚ) ^ k

theorem one_add_X_mul_invOneAddEps :
    (1 + PowerSeries.X : PowerSeries ℚ) * invOneAddEps = 1 := by
  ext n
  rw [add_mul, one_mul, map_add]
  cases n with
  | zero =>
    rw [PowerSeries.coeff_zero_X_mul]
    simp [invOneAddEps, PowerSeries.coeff_mk]
  | succ m =>
    rw [PowerSeries.coeff_succ_X_mul]
    simp only [invOneAddEps, PowerSeries.coeff_mk, PowerSeries.coeff_one, Nat.succ_ne_zero,
      ↓reduceIte, pow_succ]
    ring

/-- The unit `1 + ε` in `(PowerSeries ℚ)ˣ` with explicit inverse `invOneAddEps`. -/
def oneAddEpsUnit : (PowerSeries ℚ)ˣ where
  val := 1 + PowerSeries.X
  inv := invOneAddEps
  val_inv := one_add_X_mul_invOneAddEps
  inv_val := by rw [mul_comm]; exact one_add_X_mul_invOneAddEps

/-- `q`-number `[m]_p = ∑_{j=0}^{m-1} p^j` matching `jk` in `OqSU2LittleQJacobiBasis.lean`. -/
def qBracket (p : PowerSeries ℚ) (m : ℕ) : PowerSeries ℚ :=
  ∑ j ∈ Finset.range m, p ^ j

/-- **Little `q`-Jacobi Eigenvalue Perturbation Jet (`littleQJacobiLambdaJet n`):**
`λ_n(1 + ε) = [n]_{(1+ε)⁻²} [n+1]_{(1+ε)²} ∈ PowerSeries ℚ`, matching `lam n` of
`CompactQuantumMetrics.OqSU2LittleQJacobiBasis` at `q = 1 + ε`. -/
def littleQJacobiLambdaJet (n : ℕ) : PowerSeries ℚ :=
  qBracket (((oneAddEpsUnit⁻¹ : (PowerSeries ℚ)ˣ) : PowerSeries ℚ) ^ 2) n *
    qBracket (((oneAddEpsUnit : (PowerSeries ℚ)ˣ) : PowerSeries ℚ) ^ 2) (n + 1)

private lemma coeff_posSq_pow (j : ℕ) :
    PowerSeries.coeff 0 (((1 + PowerSeries.X : PowerSeries ℚ) ^ 2) ^ j) = 1 ∧
      PowerSeries.coeff 1 (((1 + PowerSeries.X : PowerSeries ℚ) ^ 2) ^ j) = 2 * (j : ℚ) ∧
      PowerSeries.coeff 2 (((1 + PowerSeries.X : PowerSeries ℚ) ^ 2) ^ j) =
        (j : ℚ) * (2 * (j : ℚ) - 1) := by
  have hbase_0 : PowerSeries.coeff 0 ((1 + PowerSeries.X : PowerSeries ℚ) ^ 2) = 1 := by
    rw [sq, ps_coeff_zero_mul]
    simp
  have hbase_1 : PowerSeries.coeff 1 ((1 + PowerSeries.X : PowerSeries ℚ) ^ 2) = 2 := by
    rw [sq, ps_coeff_one_mul]
    simp [PowerSeries.coeff_one, PowerSeries.coeff_X]
    norm_num
  have hbase_2 : PowerSeries.coeff 2 ((1 + PowerSeries.X : PowerSeries ℚ) ^ 2) = 1 := by
    rw [sq, ps_coeff_two_mul]
    simp [PowerSeries.coeff_one, PowerSeries.coeff_X]
  induction j with
  | zero =>
    simp [PowerSeries.coeff_one]
  | succ m ih =>
    rcases ih with ⟨ih0, ih1, ih2⟩
    refine ⟨?_, ?_, ?_⟩
    · rw [pow_succ, ps_coeff_zero_mul, ih0, hbase_0, mul_one]
    · rw [pow_succ, ps_coeff_one_mul, ih0, ih1, hbase_0, hbase_1]
      push_cast
      ring
    · rw [pow_succ, ps_coeff_two_mul, ih0, ih1, ih2, hbase_0, hbase_1, hbase_2]
      push_cast
      ring

private lemma coeff_negSq_pow (j : ℕ) :
    PowerSeries.coeff 0 ((invOneAddEps ^ 2) ^ j) = 1 ∧
      PowerSeries.coeff 1 ((invOneAddEps ^ 2) ^ j) = -2 * (j : ℚ) ∧
      PowerSeries.coeff 2 ((invOneAddEps ^ 2) ^ j) =
        (j : ℚ) * (2 * (j : ℚ) + 1) := by
  have hbase_0 : PowerSeries.coeff 0 (invOneAddEps ^ 2) = 1 := by
    rw [sq, ps_coeff_zero_mul]
    simp [invOneAddEps, PowerSeries.coeff_mk]
  have hbase_1 : PowerSeries.coeff 1 (invOneAddEps ^ 2) = -2 := by
    rw [sq, ps_coeff_one_mul]
    simp [invOneAddEps, PowerSeries.coeff_mk]
    norm_num
  have hbase_2 : PowerSeries.coeff 2 (invOneAddEps ^ 2) = 3 := by
    rw [sq, ps_coeff_two_mul]
    simp [invOneAddEps, PowerSeries.coeff_mk]
    norm_num
  induction j with
  | zero =>
    simp [PowerSeries.coeff_one]
  | succ m ih =>
    rcases ih with ⟨ih0, ih1, ih2⟩
    refine ⟨?_, ?_, ?_⟩
    · rw [pow_succ, ps_coeff_zero_mul, ih0, hbase_0, mul_one]
    · rw [pow_succ, ps_coeff_one_mul, ih0, ih1, hbase_0, hbase_1]
      push_cast
      ring
    · rw [pow_succ, ps_coeff_two_mul, ih0, ih1, ih2, hbase_0, hbase_1, hbase_2]
      push_cast
      ring

private lemma coeff_qBracket_posSq (m : ℕ) :
    PowerSeries.coeff 0 (qBracket ((1 + PowerSeries.X : PowerSeries ℚ) ^ 2) m) = (m : ℚ) ∧
      PowerSeries.coeff 1 (qBracket ((1 + PowerSeries.X : PowerSeries ℚ) ^ 2) m) =
        (m : ℚ) * ((m : ℚ) - 1) ∧
      6 * PowerSeries.coeff 2 (qBracket ((1 + PowerSeries.X : PowerSeries ℚ) ^ 2) m) =
        (m : ℚ) * ((m : ℚ) - 1) * (4 * (m : ℚ) - 5) := by
  induction m with
  | zero =>
    simp [qBracket]
  | succ k ih =>
    rcases ih with ⟨ih0, ih1, ih2⟩
    rcases coeff_posSq_pow k with ⟨hk0, hk1, hk2⟩
    unfold qBracket at ih0 ih1 ih2 ⊢
    rw [Finset.sum_range_succ, map_add, map_add, map_add, ih0, ih1, hk0, hk1, hk2]
    refine ⟨by push_cast; ring, by push_cast; ring, ?_⟩
    push_cast
    linarith

private lemma coeff_qBracket_negSq (n : ℕ) :
    PowerSeries.coeff 0 (qBracket (invOneAddEps ^ 2) n) = (n : ℚ) ∧
      PowerSeries.coeff 1 (qBracket (invOneAddEps ^ 2) n) =
        -(n : ℚ) * ((n : ℚ) - 1) ∧
      6 * PowerSeries.coeff 2 (qBracket (invOneAddEps ^ 2) n) =
        (n : ℚ) * ((n : ℚ) - 1) * (4 * (n : ℚ) + 1) := by
  induction n with
  | zero =>
    simp [qBracket]
  | succ k ih =>
    rcases ih with ⟨ih0, ih1, ih2⟩
    rcases coeff_negSq_pow k with ⟨hk0, hk1, hk2⟩
    unfold qBracket at ih0 ih1 ih2 ⊢
    rw [Finset.sum_range_succ, map_add, map_add, map_add, ih0, ih1, hk0, hk1, hk2]
    refine ⟨by push_cast; ring, by push_cast; ring, ?_⟩
    push_cast
    linarith

/-- **`ε^0` Classical `S^2` Laplacian Limit (`littleQJacobiLambda_eps_zero`):**
`coeff 0 (littleQJacobiLambdaJet n) = n * (n + 1)`. -/
theorem littleQJacobiLambda_eps_zero (n : ℕ) :
    PowerSeries.coeff 0 (littleQJacobiLambdaJet n) = (n : ℚ) * ((n : ℚ) + 1) := by
  unfold littleQJacobiLambdaJet
  have hu : ((oneAddEpsUnit : (PowerSeries ℚ)ˣ) : PowerSeries ℚ) = 1 + PowerSeries.X := rfl
  have hui : ((oneAddEpsUnit⁻¹ : (PowerSeries ℚ)ˣ) : PowerSeries ℚ) = invOneAddEps := rfl
  rw [hu, hui, ps_coeff_zero_mul, (coeff_qBracket_negSq n).1, (coeff_qBracket_posSq (n + 1)).1]
  push_cast
  ring

/-- **`ε^1` Linear Perturbation Mode (`littleQJacobiLambda_eps_one`):**
`coeff 1 (littleQJacobiLambdaJet n) = n * (n + 1)`. -/
theorem littleQJacobiLambda_eps_one (n : ℕ) :
    PowerSeries.coeff 1 (littleQJacobiLambdaJet n) = (n : ℚ) * ((n : ℚ) + 1) := by
  unfold littleQJacobiLambdaJet
  have hu : ((oneAddEpsUnit : (PowerSeries ℚ)ˣ) : PowerSeries ℚ) = 1 + PowerSeries.X := rfl
  have hui : ((oneAddEpsUnit⁻¹ : (PowerSeries ℚ)ˣ) : PowerSeries ℚ) = invOneAddEps := rfl
  rw [hu, hui, ps_coeff_one_mul, (coeff_qBracket_negSq n).1, (coeff_qBracket_negSq n).2.1,
    (coeff_qBracket_posSq (n + 1)).1, (coeff_qBracket_posSq (n + 1)).2.1]
  push_cast
  ring

/-- **`ε^2` Quadratic Perturbation Mode (`littleQJacobiLambda_eps_two`):**
`6 * coeff 2 (littleQJacobiLambdaJet n) = n * (n + 1) * (2 * n^2 + 2 * n - 1)`. -/
theorem littleQJacobiLambda_eps_two (n : ℕ) :
    6 * PowerSeries.coeff 2 (littleQJacobiLambdaJet n) =
      (n : ℚ) * ((n : ℚ) + 1) * (2 * (n : ℚ) ^ 2 + 2 * (n : ℚ) - 1) := by
  unfold littleQJacobiLambdaJet
  have hu : ((oneAddEpsUnit : (PowerSeries ℚ)ˣ) : PowerSeries ℚ) = 1 + PowerSeries.X := rfl
  have hui : ((oneAddEpsUnit⁻¹ : (PowerSeries ℚ)ˣ) : PowerSeries ℚ) = invOneAddEps := rfl
  rw [hu, hui, ps_coeff_two_mul]
  rcases coeff_qBracket_negSq n with ⟨hn0, hn1, hn2⟩
  rcases coeff_qBracket_posSq (n + 1) with ⟨hp0, hp1, hp2⟩
  rw [hn0, hn1, hp0, hp1]
  push_cast at hp2 ⊢
  linear_combination (n : ℚ) * hp2 + ((n : ℚ) + 1) * hn2

end LittleQJacobiEigenvaluePerturbation

/-! ## Part 4: Double Divided-Power Bessel–Siegel Series & Cleared Casimir Shift over `[CommRing A]` (`DP-8`, `qou-5h99`) -/

noncomputable section DividedPowerBesselJets

/-- **Double Divided-Power Bessel–Siegel Series (`dpBesselJet`):**
over **any** `[CommRing A]` with divided-power ideal `(I, hI)` and `a, b ∈ I`, defines
`∑_{k ≥ 0} (-1)^k γ_k(a) γ_{ν + k}(b) X^k ∈ A[[X]]` with **zero factorial division**. -/
def dpBesselJet {A : Type*} [CommRing A] {I : Ideal A} (hI : DividedPowers I)
    (ν : ℕ) (a b : A) : PowerSeries A :=
  PowerSeries.mk fun k => (-1 : A) ^ k * hI.dpow k a * hI.dpow (ν + k) b

@[simp]
theorem coeff_dpBesselJet {A : Type*} [CommRing A] {I : Ideal A} (hI : DividedPowers I)
    (ν : ℕ) (a b : A) (k : ℕ) :
    PowerSeries.coeff k (dpBesselJet hI ν a b) =
      (-1 : A) ^ k * hI.dpow k a * hI.dpow (ν + k) b :=
  PowerSeries.coeff_mk k _

/-- Constant term `[X^0] (dpBesselJet hI ν a b) = γ_ν(b)` over `[CommRing A]`. -/
theorem coeff_zero_dpBesselJet {A : Type*} [CommRing A] {I : Ideal A} (hI : DividedPowers I)
    (ν : ℕ) {a : A} (ha : a ∈ I) (b : A) :
    PowerSeries.coeff 0 (dpBesselJet hI ν a b) = hI.dpow ν b := by
  simp [coeff_dpBesselJet, hI.dpow_zero ha]

private lemma succ_mul_dpow_eq {A : Type*} [CommRing A] {I : Ideal A} (hI : DividedPowers I)
    {c : A} (hc : c ∈ I) (m : ℕ) :
    ((m + 1 : ℕ) : A) * hI.dpow (m + 1) c = c * hI.dpow m c := by
  have h := hI.mul_dpow (m := m) (n := 1) hc
  rw [hI.dpow_one hc, Nat.choose_succ_self_right] at h
  push_cast at h ⊢
  linear_combination -h

/-- **Contiguous Bessel Shift-Derivative Identity over `[CommRing A]` (`derivative_dpBesselJet`):**
`d/dX (dpBesselJet hI ν a b) = -a · dpBesselJet hI (ν + 1) a b` with **zero division**. -/
theorem derivative_dpBesselJet {A : Type*} [CommRing A] {I : Ideal A} (hI : DividedPowers I)
    (ν : ℕ) {a : A} (ha : a ∈ I) (b : A) :
    PowerSeries.derivative A (dpBesselJet hI ν a b) =
      -PowerSeries.C a * dpBesselJet hI (ν + 1) a b := by
  ext k
  rw [PowerSeries.coeff_derivative, neg_mul, map_neg, PowerSeries.coeff_C_mul,
    coeff_dpBesselJet, coeff_dpBesselJet]
  have ha_step := succ_mul_dpow_eq hI ha k
  have hidx : ν + (k + 1) = ν + 1 + k := by omega
  rw [hidx, pow_succ (-1 : A) k]
  push_cast at ha_step ⊢
  linear_combination ((-1 : A) ^ k * (-1 : A) * hI.dpow (ν + 1 + k) b) * ha_step

/-- **Second-Order Bessel–Siegel Differential Equation over `[CommRing A]` (`bessel_siegel_dp_ode`):**
`X · E_ν'' + (ν + 1) · E_ν' + (a b) · E_ν = 0` holds in `A[[X]]` over **every commutative ring `A`**
(including characteristic `p > 0`), with no factorial inverted. -/
theorem bessel_siegel_dp_ode {A : Type*} [CommRing A] {I : Ideal A} (hI : DividedPowers I)
    (ν : ℕ) {a b : A} (ha : a ∈ I) (hb : b ∈ I) :
    PowerSeries.X * PowerSeries.derivative A (PowerSeries.derivative A (dpBesselJet hI ν a b)) +
      PowerSeries.C ((ν + 1 : ℕ) : A) * PowerSeries.derivative A (dpBesselJet hI ν a b) +
      PowerSeries.C (a * b) * dpBesselJet hI ν a b = 0 := by
  rw [derivative_dpBesselJet hI ν ha b]
  have hd2 : PowerSeries.derivative A (-PowerSeries.C a * dpBesselJet hI (ν + 1) a b) =
      -PowerSeries.C a * PowerSeries.derivative A (dpBesselJet hI (ν + 1) a b) := by
    ext k
    simp [PowerSeries.coeff_derivative, PowerSeries.coeff_C_mul]
  rw [hd2, derivative_dpBesselJet hI (ν + 1) ha b]
  ext k
  simp only [map_add, map_zero]
  cases k with
  | zero =>
    rw [PowerSeries.coeff_zero_X_mul, zero_add, neg_mul, map_neg, PowerSeries.coeff_C_mul,
      PowerSeries.coeff_C_mul, PowerSeries.coeff_C_mul, coeff_dpBesselJet, coeff_dpBesselJet]
    have hb_step := succ_mul_dpow_eq hI hb ν
    simp only [Nat.add_zero]
    rw [hI.dpow_zero ha]
    push_cast at hb_step ⊢
    linear_combination -a * hb_step
  | succ m =>
    rw [PowerSeries.coeff_succ_X_mul]
    simp only [neg_mul, mul_neg, neg_neg, map_neg, PowerSeries.coeff_C_mul, coeff_dpBesselJet]
    have hb_step := succ_mul_dpow_eq hI hb (ν + 1 + m)
    have ha_step := succ_mul_dpow_eq hI ha m
    have hidx1 : ν + 1 + 1 + m = (ν + 1 + m) + 1 := by omega
    have hidx2 : ν + (m + 1) = ν + 1 + m := by omega
    rw [hidx1, hidx2, pow_succ (-1 : A) m]
    push_cast at ha_step hb_step ⊢
    linear_combination
      -(a * (-1 : A) ^ m * (-1 : A) * hI.dpow m a) * hb_step -
        (a * b * (-1 : A) ^ m * (-1 : A) * hI.dpow (ν + 1 + m) b) * ha_step

/-- **Denominator-Cleared `q = 1 + ε` Double `q`-Factorial Casimir Shift over `ℤ` (`qFactEps_mul_cleared_zero_one`):**
`[k]_{1+ε}! · [ν + k]_{1+ε}! ∈ ℤ[ε]` has constant term `k! (ν + k)!` and `4`-cleared linear term
`k! (ν + k)! · (k(k - 1) + (ν + k)(ν + k - 1))` with **zero `ℚ` division**. -/
theorem qFactEps_mul_cleared_zero_one (ν k : ℕ) :
    (qFactEps k * qFactEps (ν + k)).coeff 0 =
        (k.factorial : ℤ) * ((ν + k).factorial : ℤ) ∧
      4 * (qFactEps k * qFactEps (ν + k)).coeff 1 =
        (k.factorial : ℤ) * ((ν + k).factorial : ℤ) *
          ((k : ℤ) * ((k : ℤ) - 1) + ((ν + k : ℕ) : ℤ) * (((ν + k : ℕ) : ℤ) - 1)) := by
  refine ⟨?_, ?_⟩
  · rw [Polynomial.coeff_zero_eq_eval_zero, Polynomial.eval_mul,
      ← Polynomial.coeff_zero_eq_eval_zero, ← Polynomial.coeff_zero_eq_eval_zero,
      qFact_eps_zero_eq_factorial, qFact_eps_zero_eq_factorial]
  · have ha1 : Finset.antidiagonal 1 = ({(0, 1), (1, 0)} : Finset (ℕ × ℕ)) := by decide
    have hc1 : (qFactEps k * qFactEps (ν + k)).coeff 1 =
        (qFactEps k).coeff 0 * (qFactEps (ν + k)).coeff 1 +
          (qFactEps k).coeff 1 * (qFactEps (ν + k)).coeff 0 := by
      rw [Polynomial.coeff_mul, ha1]
      simp
    rw [hc1, qFact_eps_zero_eq_factorial k, qFact_eps_zero_eq_factorial (ν + k)]
    have hk1 := qFact_eps_one_coeff k
    have hnk1 := qFact_eps_one_coeff (ν + k)
    linear_combination (k.factorial : ℤ) * hnk1 + ((ν + k).factorial : ℤ) * hk1

/-- **`ℚ`-Specialization Bridge (`dpBesselJet_rat_one_eq_classicalBesselSiegelJet`):**
evaluating `dpBesselJet` on `DividedPowers.RatAlgebra.dividedPowers (⊤ : Ideal ℚ)` at `a = 1, b = 1`
recovers `classicalBesselSiegelJet ν`. -/
theorem dpBesselJet_rat_one_eq_classicalBesselSiegelJet (ν : ℕ) :
    (by
      classical
      exact dpBesselJet (DividedPowers.RatAlgebra.dividedPowers (⊤ : Ideal ℚ)) ν 1 1) =
      classicalBesselSiegelJet ν := by
  classical
  ext k
  rw [coeff_dpBesselJet, classicalBesselSiegelJet, PowerSeries.coeff_mk]
  simp only [DividedPowers.RatAlgebra.dpow_apply, Submodule.mem_top, ↓reduceIte, one_pow, mul_one,
    Ring.inverse_eq_inv']
  ring

end DividedPowerBesselJets

end QBesselAndQJacobiPerturbationJets
end QOU.Core
