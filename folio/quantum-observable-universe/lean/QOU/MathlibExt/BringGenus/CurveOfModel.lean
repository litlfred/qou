import QOU.MathlibExt.BringGenus.Model

/-!
# The Kummer model is Bring's curve

`IsBring.exists_model` finds `x, t` with `t⁵ x² (x - 1) = -(x + 1)` in the function field of Bring's
curve. Here is the converse: if `F = k(x, t)` with this relation and `x` transcendental, the five
elements `bringLin s x t i` satisfy Bring's equations, and their ratios generate `F`
(`IsBringModel.isBring`).

## Why

The coordinates are the inverse Fourier transform of `(x t³, x t², -t, 1)`. The power sums of degree
1 and 2 vanish identically, and the power sum of degree 3 is `15 t²` times the relation. The Fourier
transform gives back `x` and `t` from the ratios of the coordinates.

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, §2.
-/

set_option autoImplicit false

namespace RiemannRoch

variable {F : Type*} [Field F] {s x t : F} (hs : 1 + s + s ^ 2 + s ^ 3 + s ^ 4 = 0)
include hs

/-- The coordinates with the powers of `s` reduced. -/
theorem bringLin_reduced : bringLin s x t = ![x * t ^ 3 + x * t ^ 2 - t + 1,
    s ^ 4 * (x * t ^ 3) + s ^ 3 * (x * t ^ 2) - s ^ 2 * t + s,
    s ^ 3 * (x * t ^ 3) + s * (x * t ^ 2) - s ^ 4 * t + s ^ 2,
    s ^ 2 * (x * t ^ 3) + s ^ 4 * (x * t ^ 2) - s * t + s ^ 3,
    s * (x * t ^ 3) + s ^ 2 * (x * t ^ 2) - s ^ 3 * t + s ^ 4] := by
  have h5 := root_pow_five hs
  funext i
  fin_cases i
  · change s ^ (4 * 0) * _ + s ^ (3 * 0) * _ - s ^ (2 * 0) * _ + s ^ 0 = _
    simp; ring
  · change s ^ (4 * 1) * _ + s ^ (3 * 1) * _ - s ^ (2 * 1) * _ + s ^ 1 =
      s ^ 4 * (x * t ^ 3) + s ^ 3 * (x * t ^ 2) - s ^ 2 * t + s
    ring
  · change s ^ (4 * 2) * _ + s ^ (3 * 2) * _ - s ^ (2 * 2) * _ + s ^ 2 =
      s ^ 3 * (x * t ^ 3) + s * (x * t ^ 2) - s ^ 4 * t + s ^ 2
    linear_combination (s ^ 3 * (x * t ^ 3) + s * (x * t ^ 2)) * h5
  · change s ^ (4 * 3) * _ + s ^ (3 * 3) * _ - s ^ (2 * 3) * _ + s ^ 3 =
      s ^ 2 * (x * t ^ 3) + s ^ 4 * (x * t ^ 2) - s * t + s ^ 3
    linear_combination ((s ^ 7 + s ^ 2) * (x * t ^ 3) + s ^ 4 * (x * t ^ 2) - s * t) * h5
  · change s ^ (4 * 4) * _ + s ^ (3 * 4) * _ - s ^ (2 * 4) * _ + s ^ 4 =
      s * (x * t ^ 3) + s ^ 2 * (x * t ^ 2) - s ^ 3 * t + s ^ 4
    linear_combination ((s ^ 11 + s ^ 6 + s) * (x * t ^ 3) + (s ^ 7 + s ^ 2) * (x * t ^ 2) -
      s ^ 3 * t) * h5

/-- The Fourier transform of the coordinates. -/
theorem bringLin_fourier : bringU1 s (bringLin s x t) = 5 * (x * t ^ 3) ∧
    bringU2 s (bringLin s x t) = 5 * (x * t ^ 2) ∧ bringU3 s (bringLin s x t) = -5 * t ∧
      bringU4 s (bringLin s x t) = 5 := by
  rw [bringLin_reduced hs]
  simp only [bringU1, bringU2, bringU3, bringU4, Matrix.cons_val]
  refine ⟨?_, ?_, ?_, ?_⟩
  · linear_combination (
    -4*(x * t ^ 3) + (x * t ^ 2) + s^4 + s^3*((x * t ^ 2) - t - 1) + s^2 + s*(4*(x * t ^ 3) -
      (x * t ^ 2) + t - 1) - t + 1) * hs
  · linear_combination (
    (x * t ^ 3) - 4*(x * t ^ 2) - s^4*t + s^3*((x * t ^ 3) + t + 1) - s^2*t + s*(-(x * t ^ 3) +
      4*(x * t ^ 2) + t - 1) - t + 1) * hs
  · linear_combination (
    (x * t ^ 3) + (x * t ^ 2)*s^4 + (x * t ^ 2)*s^2 + (x * t ^ 2) + s^3*((x * t ^ 3) - (x * t ^
      2) + 1) + s*(-(x * t ^ 3) - (x * t ^ 2) - 4*t - 1) + 4*t + 1) * hs
  · linear_combination (
    (x * t ^ 3)*s^4 + (x * t ^ 3)*s^2 + (x * t ^ 3) + (x * t ^ 2) + s^3*(-(x * t ^ 3) + (x * t
      ^ 2) - t) + s*(-(x * t ^ 3) - (x * t ^ 2) + t + 4) - t - 4) * hs

/-- Bring's equations are the relation of the Kummer model. -/
theorem bringEq_bringLin (h2 : (2 : F) ≠ 0) (h3 : (3 : F) ≠ 0)
    (h : t ^ 5 * (x ^ 2 * (x - 1)) = -(x + 1)) : BringEq (bringLin s x t) := by
  rw [bringEq_iff_powerSum h2 h3, bringLin_reduced hs]
  simp only [Fin.sum_univ_five, Matrix.cons_val]
  refine ⟨?_, ?_, ?_⟩
  · linear_combination (
    (x * t ^ 3) + (x * t ^ 2) - t + 1) * hs
  · linear_combination (
    (x * t ^ 3)^2 + 2*(x * t ^ 3)*(x * t ^ 2) - 2*(x * t ^ 3)*t - 8*(x * t ^ 3) + (x * t ^ 2)^2
      + 8*(x * t ^ 2)*t + 2*(x * t ^ 2) + s^4*((x * t ^ 3)^2 + (x * t ^ 2)^2 + t^2 + 1) +
      s^3*(-(x * t ^ 3)^2 + 2*(x * t ^ 3)*(x * t ^ 2) - 2*(x * t ^ 3)*t - (x * t ^ 2)^2 + 2*(x
      * t ^ 2) - t^2 - 2*t - 1) + s^2*((x * t ^ 3)^2 + (x * t ^ 2)^2 + t^2 + 1) + s*(-(x * t ^
      3)^2 - 2*(x * t ^ 3)*(x * t ^ 2) + 2*(x * t ^ 3)*t + 8*(x * t ^ 3) - (x * t ^ 2)^2 - 8*(x
      * t ^ 2)*t - 2*(x * t ^ 2) - t^2 + 2*t - 1) + t^2 - 2*t + 1) * hs
  · linear_combination (
    (x * t ^ 3)^3 + 3*(x * t ^ 3)^2*(x * t ^ 2) + 12*(x * t ^ 3)^2*t + 3*(x * t ^ 3)^2 - 12*(x
      * t ^ 3)*(x * t ^ 2)^2 - 6*(x * t ^ 3)*(x * t ^ 2)*t + 6*(x * t ^ 3)*(x * t ^ 2) + 3*(x *
      t ^ 3)*t^2 - 6*(x * t ^ 3)*t + 3*(x * t ^ 3) + (x * t ^ 2)^3 - 3*(x * t ^ 2)^2*t + 3*(x *
      t ^ 2)^2 + 3*(x * t ^ 2)*t^2 - 6*(x * t ^ 2)*t - 12*(x * t ^ 2) + s^8*((x * t ^ 3)^3 + (x
      * t ^ 2)^3 - t^3 + 1) + s^7*(-(x * t ^ 3)^3 + 3*(x * t ^ 3)^2*(x * t ^ 2) + 3*(x * t ^
      3)*t^2 - (x * t ^ 2)^3 + 3*(x * t ^ 2)^2 + t^3 - 3*t - 1) + s^6*(-3*(x * t ^ 3)^2*(x * t
      ^ 2) - 6*(x * t ^ 3)^2*t + 6*(x * t ^ 3)*(x * t ^ 2)^2 - 3*(x * t ^ 3)*t^2 - 3*(x * t ^
      2)^2 + 6*(x * t ^ 2) + 6*t^2 + 3*t) + s^5*((x * t ^ 3)^3 + 6*(x * t ^ 3)^2*t + 3*(x * t ^
      3)^2 - 6*(x * t ^ 3)*(x * t ^ 2)^2 - 6*(x * t ^ 3)*(x * t ^ 2)*t + 6*(x * t ^ 3)*(x * t ^
      2) - 6*(x * t ^ 3)*t + 3*(x * t ^ 3) + (x * t ^ 2)^3 - 3*(x * t ^ 2)^2*t + 3*(x * t ^
      2)*t^2 - 6*(x * t ^ 2)*t - 6*(x * t ^ 2) - t^3 - 6*t^2 + 1) + s^4*(-(x * t ^ 3)^3 + 3*(x
      * t ^ 3)^2*(x * t ^ 2) + 3*(x * t ^ 3)*t^2 - (x * t ^ 2)^3 + 3*(x * t ^ 2)^2 + t^3 - 3*t
      - 1) + s^3*((x * t ^ 3)^3 + (x * t ^ 2)^3 - t^3 + 1) + s*(-(x * t ^ 3)^3 - 3*(x * t ^
      3)^2*(x * t ^ 2) - 12*(x * t ^ 3)^2*t - 3*(x * t ^ 3)^2 + 12*(x * t ^ 3)*(x * t ^ 2)^2 +
      6*(x * t ^ 3)*(x * t ^ 2)*t - 6*(x * t ^ 3)*(x * t ^ 2) - 3*(x * t ^ 3)*t^2 + 6*(x * t ^
      3)*t - 3*(x * t ^ 3) - (x * t ^ 2)^3 + 3*(x * t ^ 2)^2*t - 3*(x * t ^ 2)^2 - 3*(x * t ^
      2)*t^2 + 6*(x * t ^ 2)*t + 12*(x * t ^ 2) + t^3 + 12*t^2 + 3*t - 1) - t^3 - 12*t^2 - 3*t
      + 1) * hs + 15 * t ^ 2 * h

omit hs in
/-- **The Kummer model is Bring's curve.** -/
theorem IsBringModel.isBring {k : Type*} [Field k] [Algebra k F] (h : IsBringModel k x t) {ζ : k}
    (hζ : IsPrimitiveRoot ζ 5) (h2 : (2 : k) ≠ 0) (h3 : (3 : k) ≠ 0) (h5 : (5 : k) ≠ 0) :
    IsBring k (bringLin (algebraMap k F ζ) x t) := by
  have hF : ∀ n : ℕ, [n.AtLeastTwo] → (OfNat.ofNat n : k) ≠ 0 → (OfNat.ofNat n : F) ≠ 0 :=
    fun n _ hn => by
      have := (_root_.map_ne_zero (algebraMap k F)).2 hn
      rwa [map_ofNat] at this
  set s := algebraMap k F ζ with hsdef
  have hs : 1 + s + s ^ 2 + s ^ 3 + s ^ 4 = 0 := by
    have := congrArg (algebraMap k F) (cyclo_five hζ)
    simpa only [map_add, map_pow, map_one, map_zero] using this
  have h5F := hF 5 h5
  have hx : x ≠ 0 := fun h0 => h.trans (h0 ▸ isAlgebraic_zero)
  have ht : t ≠ 0 := fun h0 => h.trans (by
    have h1 := h.rel
    rw [h0] at h1
    have h1' : x = algebraMap k F (-1) := by rw [map_neg, map_one]; linear_combination h1
    rw [h1']; exact isAlgebraic_algebraMap _)
  obtain ⟨u1, u2, u3, u4⟩ := bringLin_fourier (x := x) (t := t) hs
  have heq := bringEq_bringLin hs (hF 2 h2) (hF 3 h3) h.rel
  generalize hz : bringLin s x t = z at *
  obtain ⟨j, hj⟩ : ∃ j, z j ≠ 0 := by
    by_contra hn
    push_neg at hn
    simp only [bringU4, hn] at u4
    exact h5F (by linear_combination -u4)
  have hgen : IntermediateField.adjoin k (Set.range fun p : Fin 5 × Fin 5 => z p.1 / z p.2) = ⊤ := by
    set S := IntermediateField.adjoin k (Set.range fun p : Fin 5 × Fin 5 => z p.1 / z p.2) with hS
    have hm : ∀ i, z i / z j ∈ S := fun i => IntermediateField.subset_adjoin k _ ⟨(i, j), rfl⟩
    have hsn : ∀ n, s ^ n ∈ S := fun n => pow_mem (S.algebraMap_mem ζ) n
    have hs1 : s ∈ S := S.algebraMap_mem ζ
    have m2 : bringU2 s z / z j ∈ S := by
      have : bringU2 s z / z j = z 0 / z j + s ^ 2 * (z 1 / z j) + s ^ 4 * (z 2 / z j) +
          s * (z 3 / z j) + s ^ 3 * (z 4 / z j) := by rw [bringU2]; ring
      rw [this]
      exact add_mem (add_mem (add_mem (add_mem (hm 0) (mul_mem (hsn 2) (hm 1)))
        (mul_mem (hsn 4) (hm 2))) (mul_mem hs1 (hm 3))) (mul_mem (hsn 3) (hm 4))
    have m3 : bringU3 s z / z j ∈ S := by
      have : bringU3 s z / z j = z 0 / z j + s ^ 3 * (z 1 / z j) + s * (z 2 / z j) +
          s ^ 4 * (z 3 / z j) + s ^ 2 * (z 4 / z j) := by rw [bringU3]; ring
      rw [this]
      exact add_mem (add_mem (add_mem (add_mem (hm 0) (mul_mem (hsn 3) (hm 1)))
        (mul_mem hs1 (hm 2))) (mul_mem (hsn 4) (hm 3))) (mul_mem (hsn 2) (hm 4))
    have m4 : bringU4 s z / z j ∈ S := by
      have : bringU4 s z / z j = z 0 / z j + s ^ 4 * (z 1 / z j) + s ^ 3 * (z 2 / z j) +
          s ^ 2 * (z 3 / z j) + s * (z 4 / z j) := by rw [bringU4]; ring
      rw [this]
      exact add_mem (add_mem (add_mem (add_mem (hm 0) (mul_mem (hsn 4) (hm 1)))
        (mul_mem (hsn 3) (hm 2))) (mul_mem (hsn 2) (hm 3))) (mul_mem hs1 (hm 4))
    rw [u2] at m2; rw [u3] at m3; rw [u4] at m4
    have htS : t ∈ S := by
      have : t = -((-5 * t / z j) / (5 / z j)) := by
        simp only [div_eq_mul_inv, mul_inv, inv_inv]
        linear_combination (-t * (z j * (z j)⁻¹)) * mul_inv_cancel₀ h5F - t * mul_inv_cancel₀ hj
      rw [this]; exact neg_mem (div_mem m3 m4)
    have hxS : x ∈ S := by
      have : x = (5 * (x * t ^ 2) / z j) / (5 / z j) / t ^ 2 := by
        simp only [div_eq_mul_inv, mul_inv, inv_inv]
        linear_combination (-x * (z j * (z j)⁻¹) * (t ^ 2 * (t ^ 2)⁻¹)) * mul_inv_cancel₀ h5F
          - x * (t ^ 2 * (t ^ 2)⁻¹) * mul_inv_cancel₀ hj - x * mul_inv_cancel₀ (pow_ne_zero 2 ht)
      rw [this]; exact div_mem (div_mem m2 m4) (pow_mem htS 2)
    rw [eq_top_iff, ← h.gen, IntermediateField.adjoin_le_iff]
    rintro y (rfl | rfl)
    · exact hxS
    · exact htS
  refine ⟨heq, hgen, ?_⟩
  by_contra hn
  push_neg at hn
  refine h.trans (isAlgebraic_of_adjoin hgen ?_ x)
  rintro _ ⟨⟨i, j⟩, rfl⟩
  exact not_not.1 (hn i j)

end RiemannRoch
