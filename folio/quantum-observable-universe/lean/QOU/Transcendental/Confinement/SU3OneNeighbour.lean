import MathlibExt.UnitarySumNorm
import QOU.Transcendental.Confinement.ExponentialTilt
import QOU.Transcendental.Confinement.SU3TraceMoments

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# How much one neighbour moves the mean over an `SU(3)` link

The Wilson weight of one link `g` is `exp ((β / 3) Re tr (g B))`, where `B` is a sum of elements of
`SU(3)`, one for each plaquette through the link. Suppose that there are at most six, and that one of
them changes from `a` to `b`. Then for `0 ≤ β ≤ 1/5` the mean of a function of `g` that varies by at
most `D` moves by at most `(5 β / 18) D` (`su3_one_neighbour`).

This is `ExponentialTilt.tilt_mean_le` along the segment from `a` to `b`. By `trace_moments` the mean
square of `Re tr (g B)` is `‖B‖² / 6`. For the exponent `‖B‖² ≤ 6 · 18`, so its mean square is at most
`2 β² ≤ 2/25`. For the change `‖b - a‖² = 6 - 2 Re tr (a* b) ≤ 9`, so `σ = β / √6`. The exponent lies
between `-3 β` and `6 β`, because `-3/2 ≤ Re tr ≤ 3` on `SU(3)`.

The largest variation of the weight alone would give the factor `3 β / 4`.

Archimedean step: T3 `su3_one_neighbour`
-/

namespace QOU.Transcendental.Confinement.SU3WilsonAreaLaw

open Finset UnitaryDesign ExponentialTilt

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [CompleteSpace V]
  [FiniteDimensional ℂ V]

set_option maxHeartbeats 800000 in
/-- **The influence of one neighbour on the mean over one link.** -/
theorem su3_one_neighbour (h3 : Module.finrank ℂ V = 3) {m : C(SU V, ℝ) →+ ℝ} (hm : GroupMean m)
    {β : ℝ} (hβ : 0 ≤ β) (hβ' : β ≤ 1 / 5) {ι : Type*} {K : Finset ι} (hK : K.card ≤ 5)
    (v : ι → SU V) (a b : SU V) {u : C(SU V, ℝ)} {D : ℝ} (hu : ∀ x y, u x - u y ≤ D) :
    |m (expC ((β / 3) • reTrMul V (∑ i ∈ K, op (v i) + op b)) * u) /
          m (expC ((β / 3) • reTrMul V (∑ i ∈ K, op (v i) + op b))) -
        m (expC ((β / 3) • reTrMul V (∑ i ∈ K, op (v i) + op a)) * u) /
          m (expC ((β / 3) • reTrMul V (∑ i ∈ K, op (v i) + op a)))| ≤ 5 * β / 18 * D := by
  have arith : ∀ x y z n k : ℝ, (-(3 / 2) ≤ x ∧ x ≤ 3) → (-(3 / 2) ≤ y ∧ y ≤ 3) → n ≤ 5 →
      z ≤ n * 3 → n * -(3 / 2) ≤ z → k ∈ Set.Icc (0 : ℝ) 1 →
        -9 ≤ z + ((1 - k) * x + k * y) ∧ z + ((1 - k) * x + k * y) ≤ 18 := by
    intro x y z n k hx hy hn h1 h2 hk
    have p1 := mul_le_mul_of_nonneg_left hx.1 (sub_nonneg.2 hk.2)
    have p2 := mul_le_mul_of_nonneg_left hx.2 (sub_nonneg.2 hk.2)
    have p3 := mul_le_mul_of_nonneg_left hy.1 hk.1
    have p4 := mul_le_mul_of_nonneg_left hy.2 hk.1
    constructor <;> linarith
  have hD : 0 ≤ D := by have := hu 1 1; rwa [sub_self] at this
  let t := opTrace (V := V) h3
  have uni : ∀ g : SU V, star (op g) * op g = 1 := fun g => (unitary.mem_iff.1 g.1.2).1
  have smul : ∀ (k : ℝ) (B : V →L[ℂ] V), reTrMul V ((k : ℂ) • B) = k • reTrMul V B := fun k B => by
    ext g
    change (LinearMap.trace ℂ V ((op g * ((k : ℂ) • B) : V →L[ℂ] V) : V →ₗ[ℂ] V)).re =
      k * (LinearMap.trace ℂ V ((op g * B : V →L[ℂ] V) : V →ₗ[ℂ] V)).re
    rw [mul_smul_comm, ContinuousLinearMap.coe_smul, map_smul, smul_eq_mul, Complex.re_ofReal_mul]
  have bd : ∀ g a : SU V, -(3 / 2) ≤ reTrMul V (op a) g ∧ reTrMul V (op a) g ≤ 3 := fun g a => by
    have := SU3TraceBound.re_trace_bounds h3 (op (g * a)) (g * a).1.2 (g * a).2
    exact ⟨this.1, (abs_le.1 this.2).2⟩
  -- the trace against a group element is a value of `reTrMul`
  have val : ∀ (x : SU V) (B : V →L[ℂ] V), (t.τ (star (op x) * B)).re = reTrMul V B x⁻¹ :=
    fun x B => rfl
  set R := ∑ i ∈ K, op (v i) with hR
  let B : ℝ → V →L[ℂ] V := fun k => R + (((1 - k : ℝ) : ℂ) • op a + (k : ℂ) • op b)
  have seg : ∀ k : ℝ, (β / 3) • reTrMul V (R + op a) + k • (β / 3) • reTrMul V (op b - op a) =
      (β / 3) • reTrMul V (B k) := fun k => by
    rw [smul_comm k, ← smul_add, ← smul, ← map_add]
    congr 2
    simp only [B]
    push_cast
    module
  have pt : ∀ k ∈ Set.Icc (0 : ℝ) 1, ∀ g, -9 ≤ reTrMul V (B k) g ∧ reTrMul V (B k) g ≤ 18 := by
    intro k hk g
    have e : reTrMul V (B k) g = ∑ i ∈ K, reTrMul V (op (v i)) g +
        ((1 - k) * reTrMul V (op a) g + k * reTrMul V (op b) g) := by
      simp only [B]
      rw [map_add, map_add, smul, smul, hR, map_sum]
      change (∑ i ∈ K, reTrMul V (op (v i))) g + _ = _
      rw [ContinuousMap.coe_sum, Finset.sum_apply]; rfl
    have q1 := sum_le_card_nsmul K (fun i => reTrMul V (op (v i)) g) 3 fun i _ => (bd g _).2
    have q2 := card_nsmul_le_sum K (fun i => reTrMul V (op (v i)) g) (-(3 / 2)) fun i _ => (bd g _).1
    rw [nsmul_eq_mul] at q1 q2
    have hc : (K.card : ℝ) ≤ 5 := by exact_mod_cast hK
    rw [e]
    exact arith _ _ _ _ k (bd g a) (bd g b) hc q1 q2 hk
  have norm : ∀ k ∈ Set.Icc (0 : ℝ) 1, t.hs (B k) ≤ 108 := by
    intro k hk
    have le : ∀ x : SU V, (t.τ (star (op x) * B k)).re ≤ 18 := fun x => by
      rw [val]; exact (pt k hk _).2
    have := t.hs_segment_le (v := fun i => op (v i)) hk.1 hk.2 rfl (fun i _ => le (v i)) (le a) (le b)
    have hc : (K.card : ℝ) ≤ 5 := by exact_mod_cast hK
    linarith
  have change9 : t.hs (op b - op a) ≤ 9 := by
    rw [t.hs_sub (uni b) (uni a), val]
    linarith [(bd a⁻¹ b).1]
  have sq0 : ∀ (c : ℝ) (B : V →L[ℂ] V), m ((c • reTrMul V B) * (c • reTrMul V B)) =
      c ^ 2 * (t.hs B / 6) := fun c B => by
    rw [smul_mul_smul_comm, hm.smul, (trace_moments h3 hm B).2, sq]
  have h6 : Real.sqrt 6 ^ 2 = 6 := Real.sq_sqrt (by norm_num)
  have h6' : 0 < Real.sqrt 6 := Real.sqrt_pos.2 (by norm_num)
  have main := tilt_mean_le m hm.nonneg hm.smul hm.one (S := (β / 3) • reTrMul V (R + op a))
    (h := (β / 3) • reTrMul V (op b - op a)) (u := u) (σ := β / Real.sqrt 6) (D := D)
    (by positivity) (by rw [hm.smul, (trace_moments h3 hm _).1, mul_zero])
    (by rw [hm.smul, (trace_moments h3 hm _).1, mul_zero])
    (fun k hk x => by
      have e := congrArg (fun f : C(SU V, ℝ) => f x) (seg k)
      change ((β / 3) • reTrMul V (R + op a)) x + k * ((β / 3) • reTrMul V (op b - op a)) x =
        β / 3 * reTrMul V (B k) x at e
      rw [e]
      have p := pt k hk x
      have p1 := mul_le_mul_of_nonneg_left p.1 hβ
      have p2 := mul_le_mul_of_nonneg_left p.2 hβ
      constructor <;> linarith)
    (fun k hk => by
      rw [seg, sq0]
      have := norm k hk
      have hb : β ^ 2 ≤ (1 / 5) ^ 2 := pow_le_pow_left₀ hβ hβ' 2
      have p := mul_le_mul_of_nonneg_left this (sq_nonneg β)
      linarith)
    (by
      rw [sq0, div_pow β (Real.sqrt 6) 2, h6]
      have p := mul_le_mul_of_nonneg_left change9 (sq_nonneg β)
      linarith) hu
  have e1 : (β / 3) • reTrMul V (R + op a) + (β / 3) • reTrMul V (op b - op a) =
      (β / 3) • reTrMul V (R + op b) := by
    rw [← smul_add, ← map_add]; congr 2; abel
  rw [e1] at main
  refine main.trans (mul_le_mul_of_nonneg_right ?_ hD)
  -- `(17 / 25) / √6 ≤ 5 / 18`
  have h7 : 306 / 125 ≤ Real.sqrt 6 := Real.le_sqrt_of_sq_le (by norm_num)
  rw [← mul_div_assoc, div_le_iff₀ h6']
  have p := mul_le_mul_of_nonneg_left h7 hβ
  linarith

end QOU.Transcendental.Confinement.SU3WilsonAreaLaw
