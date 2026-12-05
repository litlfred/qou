import QOU.Nuclear.AlphaQuartetPauliWignerSaturation

/-!
# Route 1 (quartet junction): no single-strand bond is left for it under `T3`

Owner card 2026-12-05 option A; beans `qou-h1e0`, `qou-brng`. Scope: **negative, scope (b)**,
the invariant being the ruled `T3` colour-valence cap
(`QOU.MassTheory.NucleusBondValence.card_le_of_proper_colouring`).

In a system of `4m` nucleons tiled by `m` disjoint alpha quartets, the quartets already carry
`6m` bonds, and a proper 3-coloured bond graph has at most `6m`. So a bond set that contains
all the intra-quartet bonds has **no** inter-quartet bond. Hence a junction weight cannot come
from a single-strand bond; it would have to come from a channel that is not a `T3` bond.
This says nothing against such a channel (a colour-singlet exchange across two strands); the
corpus has no object for it.
-/

namespace QOU.Nuclear.JunctionBondsVanishUnderT3

open QOU.Nuclear

/-- If a proper 3-coloured bond set `E` on `4m` vertices is the disjoint union of `6m`
intra-quartet bonds `I` and inter-quartet bonds `X`, then `X` is empty. -/
theorem inter_quartet_bonds_empty {ι V : Type*} [DecidableEq ι] [DecidableEq V] [Fintype V]
    (m : ℕ) (hcard : Fintype.card V = 4 * m) (I X : Finset ι) (hdisj : Disjoint I X)
    (ends : ι → Finset V) (htwo : ∀ e ∈ I ∪ X, (ends e).card = 2) (col : ι → Fin 3)
    (hproper : ∀ e ∈ I ∪ X, ∀ e' ∈ I ∪ X, e ≠ e' → col e = col e' → Disjoint (ends e) (ends e'))
    (hI : I.card = 6 * m) : X = ∅ := by
  have h := card_le_six_mul_of_t3_proper_colouring m hcard (I ∪ X) ends htwo col hproper
  rw [Finset.card_union_of_disjoint hdisj, hI] at h
  exact Finset.card_eq_zero.mp (by omega)

end QOU.Nuclear.JunctionBondsVanishUnderT3
