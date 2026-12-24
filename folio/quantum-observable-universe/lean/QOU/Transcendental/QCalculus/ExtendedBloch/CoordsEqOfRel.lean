import QOU.Transcendental.QCalculus.ExtendedBloch.DiffOfIm

/-!
# The extended pre-Bloch group and Neumann's Proposition 2.5: `coords_eq_of_rel`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

theorem coords_eq_of_rel {t t' : SplitPlane × ℤ × ℤ} (h : CutRel t t') :
    coords t = coords t' := by
  cases h with
  | left w w' p q hz hre him up down =>
    have h1 : w.z ∈ notCut := Or.inr (by linarith)
    have h2 := diff_of_im (w.exp_logz.trans (hz.trans w'.exp_logz.symm)) up down
    refine Prod.ext hz (Prod.ext ?_ ?_)
    · simp only [coords, h2]; push_cast; ring
    · simp only [coords, w.log1z_eq h1, w'.log1z_eq (hz ▸ h1), hz]
  | right w w' p q hz hre him up down =>
    have h1 : w.z ∈ slitPlane := Or.inl (by linarith)
    have h2 := diff_of_im (w'.exp_log1z.trans
      ((congrArg (fun z => 1 - z) hz.symm).trans w.exp_log1z.symm)) down up
    refine Prod.ext hz (Prod.ext ?_ ?_)
    · simp only [coords, w.logz_eq h1, w'.logz_eq (hz ▸ h1), hz]
    · simp only [coords, h2]; push_cast; ring

end ExtendedBloch
