import QOU.Transcendental.WeilRH.PowerSumsRe
import QOU.MathlibExt.CurveRH.Statement

/-!
# The Riemann hypothesis and the field of constants

* `curveRH_of_lower_bound`: if `N_{2 m r} ≥ e q ^ (2 m r) - C q ^ (m r)` for one `m > 0`, one
  constant `C` and all large `r`, then `CurveRH k F`. With
  `N_{2 m r} = [e ∣ 2 m r] e (1 + q ^ (2 m r)) - ∑ α_i ^ (2 m r)` the hypothesis bounds the real
  parts of the power sums of `α_i ^ (2 m)` by `ρ ^ r q ^ (m r)` for every `ρ > 1`, Bernoulli's
  inequality `τ ^ r ≥ 1 + r (τ - 1)` absorbing `C`. The archimedean step
  `norm_le_of_powerSum_re_le` then gives `|α_i|² ≤ q`, and the pairing `α_i α_{σ i} = q` forces
  equality (`normSq_eq_of_pairing`).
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

/-- **A lower bound on the point counts gives the Riemann hypothesis.** -/
theorem curveRH_of_lower_bound {m : ℕ} (hm : m ≠ 0) (C : ℝ) (r₀ : ℕ)
    (h : ∀ r, r₀ ≤ r → (constDeg k F : ℝ) * (Nat.card k : ℝ) ^ (2 * m * r) -
      C * (Nat.card k : ℝ) ^ (m * r) ≤ placeCount k F (2 * m * r)) : CurveRH k F := by
  obtain ⟨α, hα, hN, σ, hσ⟩ := exists_recipRoots k F ℂ (card_ne_zero_complex k)
    (IsAlgClosed.splits _)
  have hq : (0 : ℝ) < Nat.card k := by exact_mod_cast Nat.card_pos
  have hs1 : (1 : ℝ) ≤ Nat.card k := by exact_mod_cast Nat.card_pos (α := k)
  rw [curveRH_iff_normSq (ne_zero_of_pairing hσ) hα]
  refine normSq_eq_of_pairing hq α σ (by simpa using hσ) fun i => ?_
  rw [Complex.normSq_eq_norm_sq, ← norm_pow]
  refine norm_le_of_powerSum_re_le hq (fun i => α i ^ 2) hm (fun ρ hρ => ?_) i
  simp only [← pow_mul]
  obtain ⟨τ, hτ1, hτ⟩ : ∃ τ : ℝ, 1 < τ ∧ τ * τ ≤ ρ := by
    set t := (ρ - 1) / (ρ + 2)
    have hd : 0 < ρ + 2 := by linarith
    have ht0 : 0 < t := div_pos (by linarith) hd
    have ht1 : t < 1 := (div_lt_one hd).2 (by linarith)
    have ht3 : 3 * t ≤ ρ - 1 := by
      rw [mul_div_assoc', div_le_iff₀ hd]; nlinarith
    exact ⟨1 + t, by linarith, by nlinarith⟩
  set M : ℝ := |C| + 2 + constDeg k F
  obtain ⟨N, hNM⟩ := exists_nat_ge (M / (τ - 1))
  refine ⟨max N (max r₀ 1), fun r hr => ?_⟩
  have hrN : N ≤ r := le_trans (le_max_left _ _) hr
  have hr₀ : r₀ ≤ r := le_trans (le_trans (le_max_left _ _) (le_max_right _ _)) hr
  have hr : 0 < r := le_trans (le_trans (le_max_right _ _) (le_max_right _ _)) hr
  have hτM : M ≤ τ ^ r := by
    have hb := one_add_mul_le_pow (a := τ - 1) (by linarith) r
    rw [add_sub_cancel] at hb
    have h1 : M / (τ - 1) ≤ r := hNM.trans (by exact_mod_cast hrN)
    have h2 : M ≤ r * (τ - 1) := (div_le_iff₀ (by linarith)).1 h1
    linarith
  have hC : C ≤ τ ^ r := by linarith [le_abs_self C, Nat.cast_nonneg (α := ℝ) (constDeg k F)]
  have h2 : (2 : ℝ) ≤ τ ^ r := by linarith [abs_nonneg C, Nat.cast_nonneg (α := ℝ) (constDeg k F)]
  have h3 : (constDeg k F : ℝ) ≤ τ ^ r := by linarith [abs_nonneg C]
  rw [show 2 * (m * r) = 2 * m * r by ring]
  have hB0 : (0 : ℝ) ≤ (Nat.card k : ℝ) ^ (m * r) := by positivity
  have hτ0 : (0 : ℝ) ≤ τ ^ r := by positivity
  have h1 : (constDeg k F : ℝ) * (Nat.card k : ℝ) ^ (2 * m * r) -
      τ ^ r * (Nat.card k : ℝ) ^ (m * r) ≤ placeCount k F (2 * m * r) := by
    have := h r hr₀
    have := mul_le_mul_of_nonneg_right hC hB0
    linarith
  have hpow : (1 : ℝ) ≤ (Nat.card k : ℝ) ^ (m * r) := one_le_pow₀ hs1
  have hρr : τ ^ r * τ ^ r ≤ ρ ^ r := by
    rw [← mul_pow]; exact pow_le_pow_left₀ (by positivity) hτ r
  have hsplit : (Nat.card k : ℝ) ^ (2 * m * r) =
      (Nat.card k : ℝ) ^ (m * r) * (Nat.card k : ℝ) ^ (m * r) := by
    rw [← pow_add]; ring_nf
  have hre : (∑ i, α i ^ (2 * m * r)).re =
      (if constDeg k F ∣ 2 * m * r then
        (constDeg k F : ℝ) * (1 + (Nat.card k : ℝ) ^ (2 * m * r)) else 0)
        - placeCount k F (2 * m * r) := by
    have := congrArg Complex.re (hN (2 * m * r) (by positivity))
    have e : ((if constDeg k F ∣ 2 * m * r then
        (constDeg k F : ℂ) * (1 + (Nat.card k : ℂ) ^ (2 * m * r)) else 0)).re =
        if constDeg k F ∣ 2 * m * r then
          (constDeg k F : ℝ) * (1 + (Nat.card k : ℝ) ^ (2 * m * r)) else 0 := by
      split_ifs
      · rw [show (constDeg k F : ℂ) * (1 + (Nat.card k : ℂ) ^ (2 * m * r)) =
          (((constDeg k F : ℝ) * (1 + (Nat.card k : ℝ) ^ (2 * m * r)) : ℝ) : ℂ) by
            push_cast; rfl, Complex.ofReal_re]
      · rfl
    rw [Complex.sub_re, e, Complex.natCast_re] at this
    linarith
  rw [hre]
  have hN0 : (0 : ℝ) ≤ placeCount k F (2 * m * r) := Nat.cast_nonneg _
  set A := τ ^ r
  set B := (Nat.card k : ℝ) ^ (m * r)
  have hAB : 0 ≤ A * B := by positivity
  have hρB : A * A * B ≤ ρ ^ r * B := mul_le_mul_of_nonneg_right hρr hB0
  split_ifs
  · have h4 : (constDeg k F : ℝ) ≤ A * B := h3.trans (le_mul_of_one_le_right (by linarith) hpow)
    have h5 : 2 * (A * B) ≤ A * A * B := by nlinarith
    rw [hsplit] at h1 ⊢
    nlinarith
  · nlinarith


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
  · (try dsimp only); rw [hcard, mul_assoc]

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
