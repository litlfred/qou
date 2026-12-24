import QOU.Transcendental.QCalculus.ExtendedBloch.AltRogersOfMem

/-!
# The extended pre-Bloch group and Neumann's Proposition 2.5: `rogers_transfer`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

/-! ### The extended pre-Bloch group -/

/-- The relators of the lifted five-term relation. -/
def fiveTermRelators : Set (FreeAbelianGroup Cover) :=
  {g | ∃ X ∈ FThat, g = ∑ i : Fin 5, (-1 : ℤ) ^ (i : ℕ) • FreeAbelianGroup.of (X i)}

/-- The relators of the transfer relation
`(x; p, q) + (x; p', q') = (x; p, q') + (x; p', q)`. -/
def transferRelators : Set (FreeAbelianGroup Cover) :=
  {g | ∃ (w : SplitPlane) (p q p' q' : ℤ), g =
    FreeAbelianGroup.of (Cover.mk w p q) + FreeAbelianGroup.of (Cover.mk w p' q')
      - (FreeAbelianGroup.of (Cover.mk w p q') + FreeAbelianGroup.of (Cover.mk w p' q))}

/-- The extended pre-Bloch group `P̂(ℂ)`. -/
abbrev PreBloch : Type :=
  FreeAbelianGroup Cover ⧸ AddSubgroup.closure (fiveTermRelators ∪ transferRelators)

/-- The class `[z; p, q]`. -/
def PreBloch.of (c : Cover) : PreBloch := QuotientAddGroup.mk (FreeAbelianGroup.of c)

theorem rogers_transfer (w : SplitPlane) (p q p' q' : ℤ) :
    (Cover.mk w p q).rogers + (Cover.mk w p' q').rogers
      = (Cover.mk w p q').rogers + (Cover.mk w p' q).rogers := by
  simp only [Cover.rogers_mk, rogersPQ, ← map_add]
  congr 1
  ring

end ExtendedBloch
