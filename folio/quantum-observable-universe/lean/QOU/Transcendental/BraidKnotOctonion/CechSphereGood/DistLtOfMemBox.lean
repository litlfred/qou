import QOU.Transcendental.BraidKnotOctonion.CechSphereGood.TfunLeThree
import QOU.Transcendental.BraidKnotOctonion.CechSphereFine
import QOU.Transcendental.BraidKnotOctonion.CechSphereFine.ExistsFine
import QOU.Transcendental.BraidKnotOctonion.CechSphereComparison

/-!
# `CechSphereGood`, step 7 of 8: `dist_lt_of_mem_box`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSphereGood` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 dist_lt_of_mem_box
-/

open CategoryTheory TopologicalSpace
namespace CentralExtension.Cech
local notation "E3" => EuclideanSpace ℝ (Fin 3)
open CechGerbe

/-- **Diameter bound.** Two points of a box whose sides are below `η` are less
than `24 η` apart. -/
theorem dist_lt_of_mem_box {i : Fin 4} {a b c d η : ℝ} (hab : a < b) (hL : b - a ≤ η)
    (hM : d - c ≤ η) {p p' : S2} (hp : p ∈ box i a b c d) (hp' : p' ∈ box i a b c d) :
    dist p p' < 24 * η := by
  have ht := tfun_pos_of_mem_box hab hp
  have ht' := tfun_pos_of_mem_box hab hp'
  set s := tfun i p.1
  set s' := tfun i p'.1
  obtain ⟨h1, h2, h3, h4⟩ := mem_box.1 hp
  obtain ⟨h1', h2', h3', h4'⟩ := mem_box.1 hp'
  set A : E3 := s⁻¹ • p.1
  set B : E3 := s'⁻¹ • p'.1
  have hA : p.1 = s • A := by simp [A, smul_smul, mul_inv_cancel₀ ht.ne']
  have hB : p'.1 = s' • B := by simp [B, smul_smul, mul_inv_cancel₀ ht'.ne']
  have hx : ‖p.1‖ = 1 := mem_sphere_zero_iff_norm.1 p.2
  have hy : ‖p'.1‖ = 1 := mem_sphere_zero_iff_norm.1 p'.2
  -- coordinates of `A` and `B`
  have cA : ∀ k, A k = p.1 k / s := fun k => by simp [A, div_eq_inv_mul]
  have cB : ∀ k, B k = p'.1 k / s' := fun k => by simp [B, div_eq_inv_mul]
  have d0 : |A 0 - B 0| < η := by
    rw [cA, cB, abs_lt]
    have u1 : a < p.1 0 / s := by rw [lt_div_iff₀ ht]; linarith
    have u2 : p.1 0 / s < b := by rw [div_lt_iff₀ ht]; linarith
    have v1 : a < p'.1 0 / s' := by rw [lt_div_iff₀ ht']; linarith
    have v2 : p'.1 0 / s' < b := by rw [div_lt_iff₀ ht']; linarith
    constructor <;> linarith
  have d1 : |A 1 - B 1| < η := by
    rw [cA, cB, abs_lt]
    have u1 : c < p.1 1 / s := by rw [lt_div_iff₀ ht]; linarith
    have u2 : p.1 1 / s < d := by rw [div_lt_iff₀ ht]; linarith
    have v1 : c < p'.1 1 / s' := by rw [lt_div_iff₀ ht']; linarith
    have v2 : p'.1 1 / s' < d := by rw [div_lt_iff₀ ht']; linarith
    constructor <;> linarith
  -- `tfun i A = 1 = tfun i B` pins the third coordinate
  have tA : tfun i A = 1 := by
    simp only [A, map_smul, smul_eq_mul]; exact inv_mul_cancel₀ ht.ne'
  have tB : tfun i B = 1 := by
    simp only [B, map_smul, smul_eq_mul]; exact inv_mul_cancel₀ ht'.ne'
  rw [tfun_apply] at tA tB
  have d2 : |A 2 - B 2| < 2 * η := by
    have e : tsgn i 2 * (A 2 - B 2) = -(tsgn i 0 * (A 0 - B 0) + tsgn i 1 * (A 1 - B 1)) := by
      linarith
    have habs : ∀ k, |tsgn i k| = 1 := abs_tsgn i
    have := congrArg abs e
    rw [abs_mul, habs, one_mul, abs_neg] at this
    rw [this]
    calc |tsgn i 0 * (A 0 - B 0) + tsgn i 1 * (A 1 - B 1)|
        ≤ |tsgn i 0 * (A 0 - B 0)| + |tsgn i 1 * (A 1 - B 1)| := abs_add_le _ _
      _ = |A 0 - B 0| + |A 1 - B 1| := by rw [abs_mul, abs_mul, habs, habs, one_mul, one_mul]
      _ < 2 * η := by linarith
  have hAB : ‖A - B‖ < 4 * η := by
    have := norm_le_sum_abs (A - B)
    simp only [PiLp.sub_apply] at this
    linarith
  have hbound := norm_sub_le_of_rescale ht ht' hx hy hA hB
  have hs3 : s ≤ 3 := tfun_le_three i p
  rw [Subtype.dist_eq, dist_eq_norm]
  calc ‖p.1 - p'.1‖ ≤ 2 * s * ‖A - B‖ := hbound
    _ ≤ 2 * 3 * ‖A - B‖ := by gcongr
    _ < 2 * 3 * (4 * η) := by linarith [norm_nonneg (A - B)]
    _ = 24 * η := by ring
end CentralExtension.Cech
