import QOU.Transcendental.QCalculus.ExtendedBloch.ClsEq

/-!
# The Rogers dilogarithm on the cover of `ℂ ∖ {0,1}`, in logarithmic coordinates: `cls_eq_zero`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

theorem cls_eq_zero {w : ℂ} (h : cls w = 0) : ∃ n : ℤ, w = n * (Real.pi : ℂ) ^ 2 := by
  obtain ⟨n, hn⟩ := AddSubgroup.mem_zmultiples_iff.mp ((QuotientAddGroup.eq_zero_iff w).mp h)
  exact ⟨n, by rw [← hn, zsmul_eq_mul]⟩

end ExtendedBloch
