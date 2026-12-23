import QOU.Transcendental.WeilRH.CurveRH
import QOU.MathlibExt.CurveRH.Statement

/-!
# The Riemann hypothesis and the field of constants

* `curveRH_of_constExt`: if `K / k` is finite and `F' = K ⊗ F`, with `k` algebraically closed in
  `F`, the Riemann hypothesis for `F' / K` gives the one for `F / k`.
* `placeCount_mul_finrank`: if `K` is a finite extension of `k` inside `F`, then
  `N_{c s}(F / k) = c N_s(F / K)`, `c = [K : k]`.
* `curveRH_of_subconstants`: the Riemann hypothesis for `F` over its field of constants gives the
  one over `k`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain Polynomial

namespace RiemannRoch

variable {k : Type*} [Field k] [Finite k] {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

section constExt

variable {K : Type*} [Field K] [Finite K] [Algebra k K] [FiniteDimensional k K]
variable {F' : Type*} [Field F'] [Algebra k F'] [Algebra F F'] [Algebra K F']
  [IsScalarTower k F F'] [IsScalarTower k K F'] [Algebra.IsPushout k K F F']
  [Algebra K[X] F'] [Algebra (RatFunc K) F'] [IsScalarTower K[X] (RatFunc K) F']
  [IsScalarTower K K[X] F'] [IsScalarTower K (RatFunc K) F']
  [FiniteDimensional (RatFunc K) F'] [Algebra.IsSeparable (RatFunc K) F']

/-- `N_s(K ⊗ F) = N_{[K : k] s}(F)`. -/
theorem placeCount_constExt (hX : algebraMap K[X] F' X = algebraMap F F' (algebraMap k[X] F X))
    (s : ℕ) : placeCount K F' s = placeCount k F (Module.finrank k K * s) :=
  pointCount_constExt hX s

/-- **Descent of the Riemann hypothesis** along a constant field extension. -/
theorem curveRH_of_constExt (hX : algebraMap K[X] F' X = algebraMap F F' (algebraMap k[X] F X))
    (hk : ∀ f : F, IsAlgebraic k f → f ∈ Set.range (algebraMap k F)) (h : CurveRH K F') :
    CurveRH k F := by
  haveI : Algebra.IsSeparable k K := inferInstance
  have hK := ConstExt.constants_closed (k := k) (F := F) K F' hk
  refine curveRH_of_lower_bound (m := Module.finrank k K) Module.finrank_pos.ne'
    (2 * genus K F') 1 fun r hr => ?_
  have h1 := sq_placeCount_sub_le hK h (r := 2 * r) (by omega)
  have hqK : (Nat.card K : ℝ) = (Nat.card k : ℝ) ^ Module.finrank k K := by
    rw [Module.natCard_eq_pow_finrank (K := k) (V := K), Nat.cast_pow]
  rw [placeCount_constExt hX, hqK] at h1
  have h1' : ((placeCount k F (2 * Module.finrank k K * r) : ℝ) -
      (Nat.card k : ℝ) ^ (2 * Module.finrank k K * r) - 1) ^ 2 ≤
      ((2 * genus K F' : ℝ) * (Nat.card k : ℝ) ^ (Module.finrank k K * r)) ^ 2 :=
    calc _ = ((placeCount k F (Module.finrank k K * (2 * r)) : ℝ) -
          ((Nat.card k : ℝ) ^ Module.finrank k K) ^ (2 * r) - 1) ^ 2 := by
            rw [show 2 * Module.finrank k K * r = Module.finrank k K * (2 * r) by ring]; ring
      _ ≤ _ := h1
      _ = _ := by ring
  have h2 := le_of_sq_sub_le
    (x := (placeCount k F (2 * Module.finrank k K * r) : ℝ))
    (c := (Nat.card k : ℝ) ^ (2 * Module.finrank k K * r) + 1)
    (B := (2 * genus K F' : ℝ) * (Nat.card k : ℝ) ^ (Module.finrank k K * r)) (by positivity)
    (by convert h1' using 2; ring)
  rw [constDeg_eq_one k F hk, Nat.cast_one, one_mul]
  nlinarith [h2]

end constExt

section subconstants

variable {K : Type*} [Field K] [Finite K] [Algebra k K] [FiniteDimensional k K]
  [Algebra K F] [IsScalarTower k K F]
  [Algebra K[X] F] [Algebra (RatFunc K) F] [IsScalarTower K[X] (RatFunc K) F]
  [IsScalarTower K K[X] F] [IsScalarTower K (RatFunc K) F]
  [FiniteDimensional (RatFunc K) F] [Algebra.IsSeparable (RatFunc K) F]

/-- Counting the same places with degrees over `k` and over `K`. -/
theorem pointCount_scale {P P' : Type*} {deg : P → ℕ} {deg' : P' → ℕ} (e : P' ≃ P) {c : ℕ}
    (hc : 0 < c) (h : ∀ p, deg (e p) = c * deg' p) (s : ℕ) :
    pointCount deg (c * s) = c * pointCount deg' s := by
  have hcard : ∀ d, Nat.card {p // deg p = c * d} = Nat.card {p // deg' p = d} := fun d =>
    (Nat.card_congr (e.subtypeEquiv fun p => by
      rw [h, Nat.mul_right_inj hc.ne'])).symm
  have hzero : ∀ d, ¬ c ∣ d → Nat.card {p // deg p = d} = 0 := fun d hd => by
    haveI : IsEmpty {p // deg p = d} := ⟨fun ⟨p, hp⟩ => hd (by
      obtain ⟨p, rfl⟩ := e.surjective p
      exact ⟨_, by rw [← hp, h]⟩)⟩
    exact Nat.card_of_isEmpty
  rcases Nat.eq_zero_or_pos s with rfl | hs
  · simp [pointCount]
  rw [pointCount, pointCount, Finset.mul_sum]
  symm
  refine Finset.sum_of_injOn (fun d => c * d) (fun a _ b _ hab => Nat.eq_of_mul_eq_mul_left hc hab)
    (fun d hd => ?_) (fun d hd hnd => ?_) fun d _ => ?_
  · rw [Finset.mem_coe, Nat.mem_divisors] at hd ⊢
    exact ⟨Nat.mul_dvd_mul_left c hd.1, (Nat.mul_pos hc hs).ne'⟩
  · rw [hzero d, mul_zero]
    rintro ⟨a, rfl⟩
    refine hnd ⟨a, ?_, rfl⟩
    rw [Nat.mem_divisors] at hd
    rw [Finset.mem_coe, Nat.mem_divisors]
    exact ⟨Nat.dvd_of_mul_dvd_mul_left hc hd.1, hs.ne'⟩
  · dsimp only; rw [hcard, mul_assoc]

/-- `N_{c s}(F / k) = c N_s(F / K)`, `c = [K : k]`. -/
theorem placeCount_mul_finrank (hX : algebraMap K[X] F X = algebraMap k[X] F X) (s : ℕ) :
    placeCount k F (Module.finrank k K * s) = Module.finrank k K * placeCount K F s := by
  refine pointCount_scale ((placeCongr (chartCongr₁ hX)).sumCongr (placeCongr (chartCongr₂ hX)))
    Module.finrank_pos ?_ s
  rintro (v | v)
  · exact primeDeg_placeCongr _ (fun c => Subtype.ext (IsScalarTower.algebraMap_apply k K F c)) v
  · exact primeDeg_placeCongr _ (fun c => Subtype.ext (IsScalarTower.algebraMap_apply k K F c)) v

/-- **From the field of constants down to `k`.** -/
theorem curveRH_of_subconstants (hX : algebraMap K[X] F X = algebraMap k[X] F X)
    (hK : ∀ f : F, IsAlgebraic K f → f ∈ Set.range (algebraMap K F)) (h : CurveRH K F) :
    CurveRH k F := by
  have he : constDeg k F = Module.finrank k K := by
    rw [← period_eq_constDeg, period_eq_finrank k F K hK]
  refine curveRH_of_lower_bound (m := Module.finrank k K) Module.finrank_pos.ne'
    (Module.finrank k K * (2 * genus K F)) 1 fun r hr => ?_
  have h1 := sq_placeCount_sub_le hK h (r := 2 * r) (by omega)
  have hqK : (Nat.card K : ℝ) = (Nat.card k : ℝ) ^ Module.finrank k K := by
    rw [Module.natCard_eq_pow_finrank (K := k) (V := K), Nat.cast_pow]
  rw [hqK] at h1
  have h1' : ((placeCount K F (2 * r) : ℝ) -
      (Nat.card k : ℝ) ^ (2 * Module.finrank k K * r) - 1) ^ 2 ≤
      ((2 * genus K F : ℝ) * (Nat.card k : ℝ) ^ (Module.finrank k K * r)) ^ 2 :=
    calc _ = ((placeCount K F (2 * r) : ℝ) -
          ((Nat.card k : ℝ) ^ Module.finrank k K) ^ (2 * r) - 1) ^ 2 := by ring
      _ ≤ _ := h1
      _ = _ := by ring
  have h2 := le_of_sq_sub_le
    (x := (placeCount K F (2 * r) : ℝ))
    (c := (Nat.card k : ℝ) ^ (2 * Module.finrank k K * r) + 1)
    (B := (2 * genus K F : ℝ) * (Nat.card k : ℝ) ^ (Module.finrank k K * r)) (by positivity)
    (by convert h1' using 2; ring)
  rw [show 2 * Module.finrank k K * r = Module.finrank k K * (2 * r) by ring,
    placeCount_mul_finrank hX, he]
  push_cast
  have hc : (0 : ℝ) ≤ Module.finrank k K := Nat.cast_nonneg _
  rw [show Module.finrank k K * (2 * r) = 2 * Module.finrank k K * r by ring]
  nlinarith [mul_le_mul_of_nonneg_left h2 hc]

end subconstants

end RiemannRoch
