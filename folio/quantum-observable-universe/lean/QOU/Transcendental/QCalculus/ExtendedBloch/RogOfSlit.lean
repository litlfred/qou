import QOU.Transcendental.QCalculus.ExtendedBloch.RogOfNotCut

/-!
# The Rogers dilogarithm on the cover of `ℂ ∖ {0,1}`, in logarithmic coordinates: `rog_of_slit`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

/-- Away from `(−∞,0]` any logarithm of `1−z` may be used. -/
theorem rog_of_slit {z a b v : ℂ} (h : IsLift (z, a, b)) (hz : z ∈ slitPlane)
    (hv : exp v = 1 - z) :
    rog (z, a, b) = cls (-cLiTwoExt (1 - z) + (a * v + b * log z - log z * v) / 2) := by
  obtain ⟨-, h1, ⟨p, hp⟩, -⟩ := h
  simp only at h1 hp
  have h1' : 1 - z ≠ 0 := sub_ne_zero.mpr (Ne.symm h1)
  obtain ⟨n, hn⟩ := exp_eq_exp_iff_exists_int.mp (hv.trans (exp_log h1').symm)
  unfold rog
  by_cases hc : z ∈ notCut
  · rw [if_pos hc]
    refine cls_eq (n * p) ?_
    have hr := dilog_reflect ⟨hz, hc⟩
    simp only
    rw [hn, hp]
    push_cast
    linear_combination hr - ((n : ℂ) * p) * pi_I_sq
  · rw [if_neg hc]
    refine cls_eq (n * p) ?_
    simp only
    rw [hn, hp]
    push_cast
    linear_combination (-(n : ℂ) * p) * pi_I_sq

end ExtendedBloch
