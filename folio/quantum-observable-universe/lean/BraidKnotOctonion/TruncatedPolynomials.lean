import Mathlib.RingTheory.AdjoinRoot
import Mathlib.RingTheory.Nilpotent.Basic

/-!
# Truncated polynomials `ℚ[h] / (h^m)`

The universal commutative `ℚ`-algebra with an element `h` such that `h^m = 0` (`Trunc.lift`). An
element that `h^j` kills is a multiple of `h^{m−j}` (`Trunc.dvd_of_pow_mul`), and an element with zero
constant term is a multiple of `h` (`Trunc.dvd_of_res`).
-/

namespace QOU.KohnoBCD

open Polynomial

/-- `ℚ[h] / (h^m)`. -/
abbrev Trunc (m : ℕ) : Type := AdjoinRoot (X ^ m : ℚ[X])

namespace Trunc

variable {m : ℕ}

/-- The variable. -/
noncomputable def h (m : ℕ) : Trunc m := AdjoinRoot.root _

lemma mk_X : AdjoinRoot.mk (X ^ m : ℚ[X]) X = h m := AdjoinRoot.mk_X

lemma h_pow (m : ℕ) : h m ^ m = 0 := by
  rw [← mk_X, ← map_pow]; exact AdjoinRoot.mk_self

/-- The homomorphism `h ↦ c`, for `c^m = 0`. -/
noncomputable def lift {L : Type*} [CommRing L] [Algebra ℚ L] {c : L} (hc : c ^ m = 0) :
    Trunc m →ₐ[ℚ] L :=
  AdjoinRoot.liftAlgHom _ (Algebra.ofId ℚ L) c (by simp [hc])

@[simp] lemma lift_h {L : Type*} [CommRing L] [Algebra ℚ L] {c : L} (hc : c ^ m = 0) :
    lift hc (h m) = c := AdjoinRoot.liftAlgHom_root _ _ _ _

/-- An element that `h^j` kills is a multiple of `h^{m−j}`. -/
theorem dvd_of_pow_mul {j : ℕ} (hj : j ≤ m) {x : Trunc m} (hx : h m ^ j * x = 0) :
    ∃ y, x = h m ^ (m - j) * y := by
  obtain ⟨p, rfl⟩ := AdjoinRoot.mk_surjective x
  rw [← mk_X, ← map_pow, ← map_mul, AdjoinRoot.mk_eq_zero] at hx
  obtain ⟨g, hg⟩ := hx
  refine ⟨AdjoinRoot.mk _ g, ?_⟩
  rw [← mk_X, ← map_pow, ← map_mul]
  congr 1
  refine mul_left_cancel₀ (pow_ne_zero j (X_ne_zero (R := ℚ))) ?_
  rw [hg, ← mul_assoc, ← pow_add, Nat.add_sub_cancel' hj]

/-- The constant term, for `m ≠ 0`. -/
noncomputable def res (hm : m ≠ 0) : Trunc m →ₐ[ℚ] ℚ := lift (c := (0 : ℚ)) (zero_pow hm)

lemma res_mk (hm : m ≠ 0) (p : ℚ[X]) : res hm (AdjoinRoot.mk _ p) = p.coeff 0 := by
  simp [res, lift, coeff_zero_eq_eval_zero, Polynomial.eval₂_at_zero]

/-- An element with zero constant term is a multiple of `h`. -/
theorem dvd_of_res (hm : m ≠ 0) {x : Trunc m} (hx : res hm x = 0) : ∃ y, x = h m * y := by
  obtain ⟨p, rfl⟩ := AdjoinRoot.mk_surjective x
  rw [res_mk] at hx
  obtain ⟨g, rfl⟩ := X_dvd_iff.mpr hx
  exact ⟨AdjoinRoot.mk _ g, by rw [map_mul, mk_X]⟩

/-- An element with nonzero constant term is a unit. -/
theorem isUnit_of_res (hm : m ≠ 0) {x : Trunc m} (hx : res hm x ≠ 0) : IsUnit x := by
  obtain ⟨y, hy⟩ := dvd_of_res hm (x := x - algebraMap ℚ _ (res hm x))
    (by rw [map_sub, AlgHom.commutes]; exact sub_self _)
  have hn : IsNilpotent (h m * y) := ⟨m, by rw [mul_pow, h_pow, zero_mul]⟩
  rw [eq_add_of_sub_eq' hy]
  exact hn.isUnit_add_left_of_commute ((IsUnit.mk0 _ hx).map (algebraMap ℚ (Trunc m)))
    (Commute.all _ _)

end Trunc

end QOU.KohnoBCD
