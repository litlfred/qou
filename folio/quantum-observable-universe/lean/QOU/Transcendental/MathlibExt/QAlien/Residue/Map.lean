import QOU.Transcendental.MathlibExt.QAlien.Residue.EventuallyCircleIntegrable

/-!
# Residues of meromorphic functions: `map`

A step of `Residue`.

Archimedean step: T1 map
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Filter Topology Metric Set

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup F]
  [NormedSpace ℂ F]

namespace HasResidue

variable {f g : ℂ → E} {c : ℂ} {R R' : E}

/-- A linear map may be applied under the residue. -/
theorem map [CompleteSpace E] [CompleteSpace F] (L : E →L[ℂ] F) (hf : MeromorphicAt f c)
    (h : HasResidue f c R) :
    HasResidue (fun z => L (f z)) c (L R) := by
  filter_upwards [h, eventually_circleIntegrable hf] with r hr hi
  rw [← hr, map_smul]
  congr 1
  have h1 := L.intervalIntegral_comp_comm hi.out
  simp only [map_smul] at h1
  exact h1

end HasResidue

end MathlibExt.QAlien
