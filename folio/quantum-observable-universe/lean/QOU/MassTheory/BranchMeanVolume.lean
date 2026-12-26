import QOU.MassTheory.BranchMeanAdditive
import QOU.Transcendental.MathlibExt.LinkVolume

/-!
# The mean volume over branches is linear in the numbers of protons and neutrons

Bean `qou-jsjv`. The nucleon blocks of the atom word contain averaged letters, so the word names a
family of braids, one for each choice of branch in each block and of a sign at each joining crossing.
For every choice the simplicial volume of the closure is the sum over the blocks
(`MathlibExt.LinkVolume.linkVol_join`), and the signs of the joining crossings do not matter. So the
mean over the branches is `Z v̄_p + N v̄_n`, and no additivity is assumed.

* `linkVol_atom`: the volume of one branch;
* `branch_mean_linkVol`: the sum over all branches, with `m` branches for each block.

No measured value enters.
-/

set_option autoImplicit false

namespace QOU.MassTheory.BranchMeanVolume

open MathlibExt.BraidBlocks MathlibExt.LinkVolume

variable {β : Type*} (p n : β → Block) {Z N : ℕ}

/-- **The simplicial volume of a branch is the sum over its blocks.** -/
theorem linkVol_atom (s : Fin Z ⊕ Fin N → Bool) (b : Fin Z ⊕ Fin N → β) :
    linkVol (atom p n s b)
      = ∑ i, linkVol (p (b (.inl i))) + ∑ i, linkVol (n (b (.inr i))) :=
  two_species linkVol_join.1 linkVol_join.2 p n s b

/-- **The branch mean of the volume is linear in `Z` and `N`.** The signs `s` of the joining
crossings may depend on the branch. -/
theorem branch_mean_linkVol [Fintype β] [DecidableEq β]
    (s : (Fin Z ⊕ Fin N → β) → Fin Z ⊕ Fin N → Bool) :
    Fintype.card β • ∑ b, linkVol (atom p n (s b) b)
      = Fintype.card β ^ (Z + N) • (Z • ∑ c, linkVol (p c) + N • ∑ c, linkVol (n c)) :=
  BranchMeanAdditive.branch_mean_two_species Z N (fun c => linkVol (p c)) (fun c => linkVol (n c))
    _ fun b => linkVol_atom p n (s b) b

end QOU.MassTheory.BranchMeanVolume
