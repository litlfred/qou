import QOU.Transcendental.MathlibExt.MultipleZetaReal.MzvNil
import QOU.Transcendental.MathlibExt.MultipleZetaReal

/-!
# `MultipleZetaReal`, step 5 of 11: `mzv_mul`

Split from `QOU.Transcendental.MathlibExt.MultipleZetaReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 mzv_mul
-/

namespace MZV

open Finset Filter Topology Real

/-- **The stuffle (harmonic product) relation.** For admissible words `u, v`,
`ζ(u) ζ(v) = ∑_{w ∈ u ∗ v} ζ(w)`. -/
theorem mzv_mul {u v : List ℕ} (hu : Admissible u) (hv : Admissible v) :
    mzv u * mzv v = ((stuffle u v).map mzv).sum := by
  have h1 := (tendsto_zetaTrunc hu).mul (tendsto_zetaTrunc hv)
  have h2 : Tendsto (fun N => ((stuffle u v).map fun w => zetaTrunc w N).sum) atTop
      (𝓝 ((stuffle u v).map mzv).sum) :=
    tendsto_list_sum _ fun w hw => tendsto_zetaTrunc (admissible_of_mem_stuffle hu hv w hw)
  have h3 : (fun N => zetaTrunc u N * zetaTrunc v N) =
      fun N => ((stuffle u v).map fun w => zetaTrunc w N).sum :=
    funext fun N => zetaTrunc_mul N u v
  rw [h3] at h1
  exact tendsto_nhds_unique h1 h2

end MZV
