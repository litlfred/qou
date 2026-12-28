import Mathlib.RingTheory.RootsOfUnity.Complex
import MathlibExt.CyclicGeomSum
import QOU.Transcendental.MathlibExt.CyclicPoch.BEq
import QOU.Transcendental.MathlibExt.CyclicPoch.ShiftNeOne

/-!
# `B` and the reflection `z ↦ -1 - z`

Archimedean step: T3 B_reflect
-/

set_option autoImplicit false

namespace QOU.MathlibExt.CyclicPoch

open Complex Finset ComplexConjugate

/-- `conj (B (conj z)) = B (-1 - z) - 2πi W/(1 - W)` with `W = e^{-2πiz}`, for `-1 < Re z < 0`. The last term is
`Σ_k ψ (-z - k)`, the logarithmic derivative of `∏_k (1 - q^{-z-k}) = 1 - W`. -/
theorem B_reflect {N : ℕ} (hN : N ≠ 0) {z : ℂ} (h1 : -1 < z.re) (h2 : z.re < 0) :
    conj (B N (conj z)) = B N (-1 - z) - 2 * Real.pi * I * cexp (-(2 * Real.pi * I * z)) / (1 - cexp (-(2 * Real.pi * I * z))) := by
  have hN' : (N : ℂ) ≠ 0 := Nat.cast_ne_zero.2 hN
  have h0 : z ≠ 0 := by rintro rfl; simp at h2
  have h0' : -1 - z ≠ 0 := fun h => by
    have : z = -1 := by linear_combination -h
    rw [this] at h1; simp at h1
  obtain ⟨c, hc⟩ : ∃ c : ℂ, c = 2 * Real.pi * I / N := ⟨_, rfl⟩
  have c2 : conj (2 : ℂ) = 2 := by rw [← ofReal_ofNat, conj_ofReal]
  have ec : conj c = -c := by simp [hc, c2, neg_div]
  have hcN : N * c = 2 * Real.pi * I := by rw [hc, mul_div_cancel₀ _ hN']
  let X : ℕ → ℂ := fun k => cexp (-(c * (z + (k + 1))))
  have hX1 : ∀ k < N, 1 - X k ≠ 0 := fun k hk h => by
    refine shift_ne_one hk h1 (by linarith) h0 ?_
    rw [← hc]
    have : X k = 1 := (sub_eq_zero.1 h).symm
    simp only [X, exp_neg, inv_eq_one] at this
    exact this
  -- the sum of `X/(1 - X)`
  have hp : IsPrimitiveRoot (cexp (-c)) N := by rw [exp_neg, hc]; exact (isPrimitiveRoot_exp N hN).inv
  obtain ⟨W, hWd⟩ : ∃ W : ℂ, W = cexp (-(2 * Real.pi * I * z)) := ⟨_, rfl⟩
  have hXp : ∀ k, X k = cexp (-(c * (z + 1))) * cexp (-c) ^ k := fun k => by
    change cexp (-(c * (z + (k + 1)))) = _
    rw [← exp_nat_mul (-c) k, ← exp_add (-(c * (z + 1))) (k * -c)]
    exact congrArg cexp (by ring)
  have hXN : ∀ k : ℕ, X k ^ N = W := fun k => by
    change cexp (-(c * (z + (k + 1)))) ^ N = W
    have e : (N : ℂ) * -(c * (z + (k + 1))) = -(2 * Real.pi * I * z) + ((-(k + 1 : ℤ) : ℤ) : ℂ) * (2 * Real.pi * I) := by
      push_cast; linear_combination -(z + k + 1) * hcN
    rw [← exp_nat_mul (-(c * (z + (k + 1)))) N, hWd]
    exact exp_eq_exp_iff_exists_int.2 ⟨_, e⟩
  have hW : 1 - W ≠ 0 := fun h => by
    have h5 := (sub_eq_zero.1 h).symm
    rw [hWd] at h5
    obtain ⟨n, hn⟩ := exp_eq_one_iff.1 h5
    have : z = ((-n : ℤ) : ℂ) := by
      push_cast; refine mul_left_cancel₀ two_pi_I_ne_zero ?_; linear_combination -hn
    rw [this, intCast_re] at h1 h2
    have h1 : -1 < -n := by exact_mod_cast h1
    have h2 : -n < 0 := by exact_mod_cast h2
    omega
  have hsum : ∑ k ∈ range N, X k / (1 - X k) = N * W / (1 - W) := by
    have t : ∀ k ∈ range N, X k / (1 - X k) = (∑ m ∈ range N, X k ^ (m + 1)) / (1 - W) := fun k hk => by
      rw [div_eq_div_iff (hX1 k (mem_range.1 hk)) hW, ← hXN k]
      have := mul_neg_geom_sum (X k) N
      simp only [pow_succ, ← sum_mul]
      linear_combination -X k * this
    rw [sum_congr rfl t, ← sum_div]
    congr 1
    have h7 := QOU.MathlibExt.cyclic_geom_sum hN hp.pow_eq_one
      (fun m h0 hm => fun a b h => mul_left_cancel₀ (sub_ne_zero.2 (hp.pow_ne_one_of_pos_of_lt h0.ne' hm).symm) h) (cexp (-(c * (z + 1))))
    simp only [← hXp] at h7
    rw [h7, ← hXN 0, hXp, pow_zero, mul_one]
  rw [B_eq hN (by simpa using h0), B_eq hN h0', ← hc, ← hWd, ← hcN, map_sum, ← sum_range_reflect (fun k : ℕ => _ * (-c * cexp (c * (-1 - z + _)) / _))]
  have hsum' : N * c * W / (1 - W) = ∑ k ∈ range N, c * (X k / (1 - X k)) := by rw [← mul_sum, hsum]; ring
  rw [hsum', ← sum_sub_distrib]
  refine sum_congr rfl fun k hk => ?_
  have hk := mem_range.1 hk
  have e : conj (cexp (c * (conj z + (k + 1)))) = X k := by
    rw [← exp_conj]; simp only [X]; congr 1; simp [ec]
  have ek : ((N - 1 - k : ℕ) : ℂ) = N - 1 - k := by rw [Nat.sub_sub, Nat.cast_sub (by omega)]; push_cast; ring
  have e2 : cexp (c * (-1 - z + ((N - 1 - k : ℕ) + 1))) = X k := by
    rw [ek, show c * (-1 - z + ((N : ℂ) - 1 - k + 1)) = -(c * (z + (k + 1))) + 2 * Real.pi * I by linear_combination hcN, exp_add,
      exp_two_pi_mul_I, mul_one]
  simp only [map_mul, map_div₀, map_sub, map_add, map_neg, map_one, map_natCast, conj_conj, e, ec, e2]
  rw [ek]
  have := hX1 k hk
  field_simp
  ring

end QOU.MathlibExt.CyclicPoch
