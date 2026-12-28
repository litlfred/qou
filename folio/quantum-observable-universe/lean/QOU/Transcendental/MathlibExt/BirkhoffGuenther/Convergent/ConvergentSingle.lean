import QOU.Transcendental.MathlibExt.BirkhoffGuenther.Convergent.ConvergentAdd

/-!
# The scalar equation of the Birkhoff–Guenther reduction: `Convergent.single`

A step of `Convergent`.

Archimedean step: T2 Convergent.single
-/

set_option autoImplicit false

namespace MathlibExt.BirkhoffGuenther

open Filter Topology

variable {R E : Type*} [NormedCommRing R] [NormedAddCommGroup E] [Module R E] [IsBoundedSMul R E]

omit [Module R E] [IsBoundedSMul R E] in
theorem Convergent.single (m : ℤ) (e : E) : Convergent fun n => if n = m then e else 0 := by
  refine ⟨⟨m, fun n hn => if_neg hn.ne⟩, ‖e‖, 1, one_pos, fun n => ?_⟩
  simp only [one_zpow, mul_one]
  split_ifs
  exacts [le_rfl, by simp]

end MathlibExt.BirkhoffGuenther
