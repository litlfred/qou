import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Normed.Group.InfiniteSum

/-!
# The tail of a jump that is a convergent series

One step of the chain in `SeveralSaddles.lean`.

Archimedean step: T3 series_tail
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory Set Filter Topology

/-- **The tail of a convergent series in `e^{−ω/t}` times a function of at most power growth** is
`O(e^{(ε − ωN)/t})`. -/
theorem series_tail {p : ℕ → ℂ} {ρ ω r C : ℝ} {K : ℕ} (hp : Summable fun n => ‖p n‖ * ρ ^ n) {v Y : ℝ → ℂ}
    (hρ : ∀ t ∈ Ioc 0 r, Real.exp (-(ω / t)) ≤ ρ)
    (hv : ∀ t ∈ Ioc 0 r, HasSum (fun n => p n * (Real.exp (-(ω / t)) : ℂ) ^ n) (v t))
    (hY : ∀ t ∈ Ioc 0 r, ‖(t : ℂ) ^ K * Y t‖ ≤ C) (N : ℕ) {ε : ℝ} (hε : 0 < ε) :
    ∃ C' : ℝ, ∀ t ∈ Ioc 0 r, ‖v t * Y t - ∑ n ∈ Finset.range N, p n * (Real.exp (-(ω / t)) : ℂ) ^ n * Y t‖ ≤
      C' * Real.exp ((ε - ω * N) / t) := by
  refine ⟨(∑' n, ‖p (n + N)‖ * ρ ^ n) * (C * (K.factorial / ε ^ K)), fun t ht => ?_⟩
  have t0 := ht.1
  obtain ⟨x, hx⟩ : ∃ x, x = Real.exp (-(ω / t)) := ⟨_, rfl⟩
  have x0 : 0 < x := hx ▸ Real.exp_pos _
  have xρ : x ≤ ρ := hx ▸ hρ t ht
  have ρ0 : 0 < ρ := x0.trans_le xρ
  have hs : Summable fun n => ‖p (n + N)‖ * ρ ^ n := by
    refine (((summable_nat_add_iff N).2 hp).mul_right (ρ ^ N)⁻¹).congr fun n => ?_
    rw [pow_add]; field_simp
  have h := (hasSum_nat_add_iff' N).2 (hv t ht)
  rw [← hx] at h
  have b1 : ‖v t - ∑ n ∈ Finset.range N, p n * (x : ℂ) ^ n‖ ≤ (∑' n, ‖p (n + N)‖ * ρ ^ n) * x ^ N := by
    refine (h.norm_le_of_bounded (hs.hasSum.mul_right (x ^ N)) fun n => ?_)
    rw [norm_mul, norm_pow, norm_real, Real.norm_of_nonneg x0.le, pow_add, ← mul_assoc]
    gcongr
  have T : 0 < t ^ K := pow_pos t0 K
  have b2 : ‖Y t‖ ≤ C * (K.factorial / ε ^ K) * Real.exp (ε / t) := by
    have e1 := Real.pow_div_factorial_le_exp (ε / t) (by positivity) K
    have e2 := hY t ht
    have C0 : 0 ≤ C := (norm_nonneg _).trans e2
    rw [norm_mul, norm_pow, norm_real, Real.norm_of_nonneg t0.le] at e2
    have e3 : 1 ≤ K.factorial / ε ^ K * Real.exp (ε / t) * t ^ K := by
      have : K.factorial / ε ^ K * ((ε / t) ^ K / K.factorial) * t ^ K = 1 := by
        rw [div_pow]; field_simp
      rw [← this]; gcongr
    refine le_of_mul_le_mul_left (e2.trans ?_) T
    calc C = C * 1 := (mul_one _).symm
      _ ≤ C * (K.factorial / ε ^ K * Real.exp (ε / t) * t ^ K) := by gcongr
      _ = _ := by ring
  have e : x ^ N * Real.exp (ε / t) = Real.exp ((ε - ω * N) / t) := by
    rw [hx, ← Real.exp_nat_mul, ← Real.exp_add]; congr 1; ring
  rw [← hx, ← Finset.sum_mul, ← sub_mul, norm_mul]
  calc _ ≤ ((∑' n, ‖p (n + N)‖ * ρ ^ n) * x ^ N) * (C * (K.factorial / ε ^ K) * Real.exp (ε / t)) := by gcongr
    _ = _ := by rw [← e]; ring

end Complex.CauchyHeine
