import QOU.Transcendental.QCalculus.ExtendedBloch.EqOfClose

/-!
# Analytic continuation of the lifted five-term sum: `exp_two_defect`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

theorem exp_two_defect {W : Fin 5 → ℂ × ℂ × ℂ} (h : OverFT W) (j : Fin 5) :
    exp (2 * defect W j) = 1 := by
  obtain ⟨hl, x, y, hg, hW⟩ := h
  obtain ⟨hx, hx1, hy, hy1, hxy⟩ := hg.ne
  obtain ⟨c2, c3, c4⟩ := one_sub_five hg
  have hA : ∀ i, exp (2 * (W i).2.1) = five x y i ^ 2 := fun i => by rw [(hl i).exp_a, hW i]
  have hB : ∀ i, exp (2 * (W i).2.2) = ((1 - five x y i) ^ 2)⁻¹ := fun i => by
    rw [(hl i).exp_b, hW i]
  have f3 := five_three hg
  have a0 : five x y 0 = x := rfl
  have a1 : five x y 1 = y := rfl
  have a2 : five x y 2 = y / x := rfl
  have a4 : five x y 4 = (1 - x) / (1 - y) := rfl
  fin_cases j
  · change exp (2 * ((W 2).2.1 - ((W 1).2.1 - (W 0).2.1))) = 1
    simp only [mul_sub, exp_sub, hA, a0, a1, a2]
    field_simp
  · change exp (2 * ((W 3).2.1 - ((W 1).2.1 - (W 0).2.1 + (W 1).2.2 - (W 0).2.2))) = 1
    simp only [mul_sub, mul_add, exp_sub, exp_add, hA, hB, a0, a1, f3]
    field_simp
  · change exp (2 * ((W 3).2.2 - ((W 2).2.2 - (W 1).2.2))) = 1
    simp only [mul_sub, exp_sub, hB, a1, c2, c3]
    field_simp
  · change exp (2 * ((W 4).2.1 - ((W 1).2.2 - (W 0).2.2))) = 1
    simp only [mul_sub, exp_sub, hA, hB, a0, a1, a4]
    field_simp
  · change exp (2 * ((W 4).2.2 - ((W 2).2.2 - (W 1).2.2 - (W 0).2.1))) = 1
    simp only [mul_sub, exp_sub, hA, hB, a0, a1, c2, c4]
    field_simp

end ExtendedBloch
