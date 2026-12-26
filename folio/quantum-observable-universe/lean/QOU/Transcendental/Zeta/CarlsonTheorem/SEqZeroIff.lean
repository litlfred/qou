import QOU.Transcendental.Zeta.CarlsonTheorem.NormSGe

/-!
# `CarlsonTheorem`: zeros of `sin(π w)` are the integers

Split from `QOU.Transcendental.Zeta.CarlsonTheorem` so that each module carries one archimedean step
(issue #12834, bean `qou-tnz0`).

Archimedean step: T3 S_eq_zero_iff
-/

open Complex Filter Topology Set Asymptotics Bornology
namespace QOU.Transcendental.Zeta.CarlsonTheorem

theorem S_eq_zero_iff {w : ℂ} : sinPi w = 0 ↔ ∃ k : ℤ, w = k := by
  constructor
  · intro h
    obtain ⟨k, hk⟩ := Complex.sin_eq_zero_iff.1 h
    refine ⟨k, ?_⟩
    have hpi : (↑Real.pi : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
    apply mul_left_cancel₀ hpi
    rw [hk]; ring
  · rintro ⟨k, rfl⟩
    rw [sinPi, mul_comm]; exact Complex.sin_int_mul_pi k

end QOU.Transcendental.Zeta.CarlsonTheorem
