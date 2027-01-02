import QOU.Transcendental.SolovayKitaev.TwoEigenvalues.NormCommutatorSubOneLe

/-!
# commutator not commute

If `y` is at distance below one from a scalar and does not commute with `u`, then neither does the
commutator of `y` and `u`.

One step of `TwoEigenvalues.lean`.

Archimedean step: T3 `commutator_not_commute`
-/

namespace QOU.InformationTheory

open Filter Topology
open scoped commutatorElement

variable {𝓡 : Type*} [CStarAlgebra 𝓡] [Nontrivial 𝓡]

section Pair

variable {P : 𝓡} (hP : P * P = P) (hs : star P = P) {c d : ℂ} (hcd : c ≠ d) {u : unitary 𝓡}
  (hu : (u : 𝓡) = c • 1 + (d - c) • P)

include hP hs hcd hu in
/-- If `y` is at distance below one from a scalar and does not commute with `u`, then neither does
the commutator of `y` and `u`. -/
theorem commutator_not_commute {y : unitary 𝓡} {μ : ℂ} (hy : ‖(y : 𝓡) - μ • 1‖ < 1)
    (h : (y : 𝓡) * u ≠ u * y) :
    ((⁅y, u⁆ : unitary 𝓡) : 𝓡) * u ≠ u * ((⁅y, u⁆ : unitary 𝓡) : 𝓡) := by
  intro hc
  apply h
  rw [PathTower.commute_two_eigenvalues (sub_ne_zero.2 (Ne.symm hcd)).isUnit hu]
  set y' : 𝓡 := ((y⁻¹ : unitary 𝓡) : 𝓡) with hy'
  have h1 : y' * y = 1 := Unitary.star_mul_self_of_mem y.2
  have h2 : (y : 𝓡) * y' = 1 := Unitary.mul_star_self_of_mem y.2
  have hZ : (y * u * y⁻¹ : unitary 𝓡) * u = u * (y * u * y⁻¹ : unitary 𝓡) := by
    have h3 : (⁅y, u⁆ : unitary 𝓡) * u = u * ⁅y, u⁆ := Subtype.ext hc
    have h4 : (y * u * y⁻¹ : unitary 𝓡) = ⁅y, u⁆ * u := by simp [commutatorElement_def]
    rw [h4, h3, mul_assoc, h3, ← h3]
  have hZ' : ((y : 𝓡) * u * y') * u = u * ((y : 𝓡) * u * y') :=
    congrArg (fun z : unitary 𝓡 => (z : 𝓡)) hZ
  rw [PathTower.commute_two_eigenvalues (sub_ne_zero.2 (Ne.symm hcd)).isUnit hu] at hZ'
  have e : (y : 𝓡) * u * y' = c • 1 + (d - c) • ((y : 𝓡) * P * y') := by
    rw [hu]; simp only [mul_add, add_mul, smul_mul_assoc, mul_smul_comm, mul_one, h2]
  have hR : ((y : 𝓡) * P * y') * ((y : 𝓡) * P * y') = (y : 𝓡) * P * y' := by
    calc _ = (y : 𝓡) * P * (y' * y) * P * y' := by simp only [mul_assoc]
      _ = _ := by rw [h1, mul_one, mul_assoc (y : 𝓡), hP]
  have hcomm : ((y : 𝓡) * P * y') * P = P * ((y : 𝓡) * P * y') := by
    have e3 : ∀ z : 𝓡, (c • 1 + (d - c) • z) * P - P * (c • 1 + (d - c) • z) =
        (d - c) • (z * P - P * z) := fun z => by
      simp only [mul_add, add_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one]; module
    rw [e, ← sub_eq_zero, e3, smul_eq_zero, or_iff_right (sub_ne_zero.2 (Ne.symm hcd)),
      sub_eq_zero] at hZ'
    exact hZ'
  have hdist : ‖(y : 𝓡) * P * y' - P‖ < 1 := by
    have e4 : (y : 𝓡) * P * y' - P = ((y : 𝓡) * P - P * y) * y' := by
      rw [sub_mul, mul_assoc P, h2, mul_one]
    rw [e4]
    calc _ ≤ ‖(y : 𝓡) * P - P * y‖ * 1 :=
          (norm_mul_le _ _).trans_eq (by rw [hy', CStarRing.norm_coe_unitary])
      _ < 1 := by rw [mul_one]; exact (norm_commutator_projection_le hP hs _ μ).trans_lt hy
  have hfin := eq_of_commute_of_norm_lt hR hP hcomm hdist
  calc (y : 𝓡) * P = (y : 𝓡) * P * (y' * y) := by rw [h1, mul_one]
    _ = ((y : 𝓡) * P * y') * y := by simp only [mul_assoc]
    _ = P * y := by rw [hfin]

end Pair

end QOU.InformationTheory
