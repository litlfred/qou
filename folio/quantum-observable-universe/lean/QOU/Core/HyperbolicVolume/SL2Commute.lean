import QOU.Core.HyperbolicVolume.SL2
import Mathlib.Algebra.Ring.Commute
import Mathlib.Algebra.GroupWithZero.Basic

/-!
# Commuting elements of `SL₂`

Two elements of `SL₂(R)` commute exactly when the vectors `(a - d, b, c)` of their entries have zero `2 × 2` minors
(`mul_comm_iff`). So over a domain, commuting is transitive on the elements other than `±1`
(`mul_comm_of_mul_comm`). The trace is invariant under conjugation (`trE_conj`). The
conjugates of a translation are computed in `ent_conj_Tm`.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume

variable {R : Type*} [CommRing R]

/-- The trace. -/
def trE (g : Mat2 R) : R := e00 g + e11 g

theorem trE_conj (h g : SLtwo R) : trE (ent (h * g * h⁻¹)) = trE (ent g) := by
  simp only [trE, ent_mul, ent_inv, adj, e00_mul, e01_mul, e10_mul, e11_mul]
  linear_combination (e00 (ent g) + e11 (ent g)) * det_SL h

theorem mul_comm_iff (g h : SLtwo R) : g * h = h * g ↔
    e01 (ent g) * e10 (ent h) = e10 (ent g) * e01 (ent h) ∧
    (e00 (ent g) - e11 (ent g)) * e01 (ent h) = e01 (ent g) * (e00 (ent h) - e11 (ent h)) ∧
    (e00 (ent g) - e11 (ent g)) * e10 (ent h) = e10 (ent g) * (e00 (ent h) - e11 (ent h)) := by
  constructor
  · intro e
    have h0 := congrArg (fun x => e00 (ent x)) e
    have h1 := congrArg (fun x => e01 (ent x)) e
    have h2 := congrArg (fun x => e10 (ent x)) e
    simp only [ent_mul, e00_mul, e01_mul, e10_mul] at h0 h1 h2
    exact ⟨by linear_combination h0, by linear_combination h1, by linear_combination -h2⟩
  · rintro ⟨h0, h1, h2⟩
    refine SL_ext ?_ ?_ ?_ ?_ <;> simp only [ent_mul, e00_mul, e01_mul, e10_mul, e11_mul]
    · linear_combination h0
    · linear_combination h1
    · linear_combination -h2
    · linear_combination -h0

/-- **Commuting is transitive** on the elements of `SL₂` other than `±1`. -/
theorem mul_comm_of_mul_comm [IsDomain R] {g h k : SLtwo R} (h1 : g ≠ 1)
    (hn : ¬ (e00 (ent g) = -1 ∧ e01 (ent g) = 0 ∧ e10 (ent g) = 0 ∧ e11 (ent g) = -1))
    (hh : g * h = h * g) (hk : g * k = k * g) : h * k = k * h := by
  obtain ⟨a0, a1, a2⟩ := (mul_comm_iff g h).1 hh
  obtain ⟨b0, b1, b2⟩ := (mul_comm_iff g k).1 hk
  refine (mul_comm_iff h k).2 ?_
  by_cases hb : e01 (ent g) = 0
  · by_cases hc : e10 (ent g) = 0
    · have hd : e00 (ent g) - e11 (ent g) ≠ 0 := fun hd => by
        have hdet := det_SL g
        rw [hb, zero_mul, sub_zero, ← sub_eq_zero.1 hd] at hdet
        rcases mul_self_eq_one_iff.1 hdet with h | h
        · exact h1 (SL_ext h hb hc ((sub_eq_zero.1 hd).symm.trans h))
        · exact hn ⟨h, hb, hc, (sub_eq_zero.1 hd).symm.trans h⟩
      rw [hb, zero_mul] at a1 b1
      rw [hc, zero_mul] at a2 b2
      have x1 := (mul_eq_zero.1 a1).resolve_left hd
      have x2 := (mul_eq_zero.1 a2).resolve_left hd
      have y1 := (mul_eq_zero.1 b1).resolve_left hd
      have y2 := (mul_eq_zero.1 b2).resolve_left hd
      rw [x1, x2, y1, y2]; simp
    · refine ⟨mul_left_cancel₀ hc ?_, mul_left_cancel₀ hc ?_, mul_left_cancel₀ hc ?_⟩
      · linear_combination e10 (ent h) * b0 - e10 (ent k) * a0
      · linear_combination e01 (ent h) * b2 - e01 (ent k) * a2 +
          (e00 (ent g) - e11 (ent g)) * (mul_left_cancel₀ hc (by
            linear_combination e10 (ent h) * b0 - e10 (ent k) * a0) :
              e01 (ent h) * e10 (ent k) = e10 (ent h) * e01 (ent k)) * (-1)
      · linear_combination e10 (ent h) * b2 - e10 (ent k) * a2
  · refine ⟨mul_left_cancel₀ hb ?_, mul_left_cancel₀ hb ?_, mul_left_cancel₀ hb ?_⟩
    · linear_combination e01 (ent h) * b0 - e01 (ent k) * a0
    · linear_combination e01 (ent h) * b1 - e01 (ent k) * a1
    · linear_combination e10 (ent h) * b1 - e10 (ent k) * a1 +
        (e00 (ent g) - e11 (ent g)) * (mul_left_cancel₀ hb (by
          linear_combination e01 (ent h) * b0 - e01 (ent k) * a0) :
            e01 (ent h) * e10 (ent k) = e10 (ent h) * e01 (ent k))

/-- The conjugate of a translation. -/
theorem ent_conj_Tm (g : SLtwo R) (b : R) : ent (g * Tm b * g⁻¹) =
    ofE (1 - e00 (ent g) * e10 (ent g) * b) (e00 (ent g) ^ 2 * b) (-(e10 (ent g) ^ 2 * b))
      (1 + e00 (ent g) * e10 (ent g) * b) := by
  have h := det_SL g
  simp only [ent_mul, ent_inv, Tm, ent_mkSL, adj, ofE]
  ext <;> simp only [e00_mul, e01_mul, e10_mul, e11_mul]
  · linear_combination h
  · ring
  · ring
  · linear_combination h

end QOU.HyperbolicVolume
