import QOU.Transcendental.QCalculus.ExtendedBloch.PiISq

/-!
# The Rogers dilogarithm on the cover of `ℂ ∖ {0,1}`, in logarithmic coordinates: `rog_of_notCut`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

/-- Away from `[1,∞)` any logarithm of `z` may be used. -/
theorem rog_of_notCut {z a b u : ℂ} (h : IsLift (z, a, b)) (hz : z ∈ notCut) (hu : exp u = z) :
    rog (z, a, b) = cls (cLiTwoExt z + (a * log (1 - z) + b * u + u * log (1 - z)) / 2
      - (Real.pi : ℂ) ^ 2 / 6) := by
  obtain ⟨h0, -, -, q, hq⟩ := h
  simp only at h0 hq
  obtain ⟨n, hn⟩ := exp_eq_exp_iff_exists_int.mp (hu.trans (exp_log h0).symm)
  unfold rog
  rw [if_pos hz]
  refine cls_eq (n * q) ?_
  simp only
  rw [hn, hq]
  push_cast
  linear_combination (-(n : ℂ) * q) * pi_I_sq

end ExtendedBloch
