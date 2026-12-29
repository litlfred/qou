import QOU.Confinement.AtomicityFromSelfDuality
import QOU.Confinement.AtomicityRankOneToSingleObject

/-!
# Atomicity T2 wire-in: self-duality skeleton ⟹ the jet tower is a chain

Bean `qou-atsd-t2`.  The reduction skeleton
`QOU.Atomicity.atomicity_subsingleton_of_self_dual` gives `Subsingleton (Fin rank G)` from
three inputs: the self-duality embedding `rank G ≤ rank Sp(V)`, the classical
`rank Sp(2m) = m` (residual **T3**, an explicit hypothesis, never an instance) and
`dim V = 2` (T0, proved from `Λ²V ≅ 𝟙`).  The order side,
`RankOneToSingleObject.singleGenerator_forces_genTotal`, turns a single generator into a
total tensor-generation order.  This file composes the two, so the skeleton reaches the
jet-tower chain with no further gap: the only open inputs are the named hypotheses
`hEmbed` (Tannakian `G ↪ Sp(V)`, T6 irreducible premise) and `hRankSp` (T3).

Tier: conditional-proved.  Nothing here supplies `hEmbed` or `hRankSp`.
-/

namespace QOU.Atomicity

open QOU.Atomicity.RankOneToSingleObject

/-- **Self-duality skeleton ⟹ jet-tower chain.**  Under the self-duality embedding, the
classical rank of the symplectic group and `dim V = 2`, the free tensor-generation order on
the fundamental weight monoid `Fin (rank G) → ℕ` is total. -/
theorem self_dual_gives_jetTowerChain {dimV rankG : ℕ} {rankSp : ℕ → ℕ}
    (hEmbed : rankG ≤ rankSp dimV) (hRankSp : ∀ m, rankSp (2 * m) = m)
    (hDim : dimV = 2) : Std.Total (α := Fin rankG → ℕ) genLe :=
  singleGenerator_forces_genTotal (atomicity_subsingleton_of_self_dual hEmbed hRankSp hDim)

/-- The same chain from the volume-form arithmetic directly: `C(dim V, 2) = 1` replaces
`dim V = 2` (T0 + T2 together). -/
theorem volume_form_gives_jetTowerChain {dimV rankG : ℕ} {rankSp : ℕ → ℕ}
    (hEmbed : rankG ≤ rankSp dimV) (hRankSp : ∀ m, rankSp (2 * m) = m)
    (hVol : dimV.choose 2 = 1) : Std.Total (α := Fin rankG → ℕ) genLe :=
  self_dual_gives_jetTowerChain hEmbed hRankSp (dim_two_of_choose_two_eq_one hVol)

end QOU.Atomicity
