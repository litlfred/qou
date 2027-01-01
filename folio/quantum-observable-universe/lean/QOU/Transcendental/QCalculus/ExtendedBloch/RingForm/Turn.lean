import QOU.Transcendental.QCalculus.ExtendedBloch.RingForm.RingRogers
import QOU.Transcendental.QCalculus.ExtendedBloch.Coherent.RogInv
import QOU.Transcendental.QCalculus.ExtendedBloch.Coherent.RogReflect
import QOU.Core.ExtendedBlochTurn

/-!
# The Rogers dilogarithm and the turn of a tetrahedron

A turn of a flattened tetrahedron keeps the extended Dehn invariant (`dehn_turn`). It changes the Rogers
dilogarithm by the constant `π²/6`, modulo `π²`, when `f` is a logarithm of `1 − z` without a sign. So the
value of a class in `ℂ/π²ℤ` depends on the labels of the tetrahedra by multiples of `π²/6`.

Archimedean step: T3 flatRogers_turn

-- Ref: [neumann2004] Neumann, Extended Bloch group and the Cheeger-Chern-Simons class, Geom. Topol. 8 (2004) 413-474, §2.
-/

set_option autoImplicit false

namespace ExtendedBloch

open Complex QOU.Core.ExtendedBlochRing

/-- `−1` is a unit that the complex logarithms do not see. -/
theorem neg_one_mem_sgn : (-1 : ℂˣ) ∈ complexLog.sgn := by
  refine MonoidHom.mem_ker.2 ?_
  change (-1 : ℂˣ) ^ 2 = 1
  exact neg_one_sq

/-- The point of Neumann's cover of a flattening. -/
theorem isLift_flat (t : Flat complexLog) : IsLift (t.z, t.e, -t.f) :=
  isLift_of_exp (isLog_complexLog_iff.1 t.he).1 (isLog_complexLog_iff.1 t.hf).1
    (isLog_complexLog_iff.1 t.he).2 (by rw [neg_neg]; exact (isLog_complexLog_iff.1 t.hf).2)

/-- **A turn adds `π²/6`.** -/
theorem flatRogers_turn {t : Flat complexLog} (hz : t.z.im ≠ 0) (hf : exp t.f = 1 - t.z) :
    flatRogers (t.turn neg_one_mem_sgn) = flatRogers t + cls ((Real.pi : ℂ) ^ 2 / 6) := by
  have h1 := rog_reflect hz (isLift_flat t)
  have hi : (1 - t.z).im ≠ 0 := by simpa using hz
  have hL : IsLift (1 - t.z, t.f, -t.e) := by
    refine isLift_of_exp (isLog_complexLog_iff.1 t.hf).1 ?_ (isLog_complexLog_iff.1 t.hf).2 ?_
    · rw [sub_sub_cancel]; exact (isLog_complexLog_iff.1 t.he).1
    · rw [sub_sub_cancel, neg_neg]; exact (isLog_complexLog_iff.1 t.he).2
  have h2 := rog_inv (p := 0) hi hL (by simpa using hf)
  rw [neg_neg] at h1
  rw [h1] at h2
  change rog (Ring.inverse (1 - t.z), -t.f, -(t.e - t.f)) = rog (t.z, t.e, -t.f) + _
  rw [Ring.inverse_eq_inv', show -(t.e - t.f) = -t.e + t.f by ring, h2]
  simp only [Int.cast_zero, zero_mul, zero_div, map_zero, map_neg, neg_add_rev, neg_neg, add_zero]
  abel

end ExtendedBloch
