import QOU.Transcendental.BraidKnotOctonion.LinkingInvariant.BaseConfNear
import QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal

/-!
# `LinkingInvariant`, step 3 of 18: `lkConeV_eventually_of`

Split from `QOU.Transcendental.BraidKnotOctonion.LinkingInvariant` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidKnotOctonion.LinkingInvariant`. Names and namespaces are unchanged.

Archimedean step: `lkConeV_eventually_of`
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL
open Finset Polygon Metric Set Filter Topology
local notation "E3" => Fin 3 → ℝ
variable (P Q : Polygon ℝ E3)

/-- The cone count is locally constant where all its terms read nonzero orientations. -/
lemma lkConeV_eventually_of {c : Idx P.n Q.n → E3}
    (hc : ∀ j i, ConeGen (c (some (.inr j))) (c (some (.inr (Q.next j)))) (c none)
      (c (some (.inl i))) (c (some (.inl (P.next i))))) :
    ∀ᶠ c' in 𝓝 c, lkConeV P Q c' = lkConeV P Q c := by
  have h : ∀ j i, ∀ᶠ c' in 𝓝 c,
      iota (c' (some (.inr j))) (c' (some (.inr (Q.next j)))) (c' none)
        (c' (some (.inl i))) (c' (some (.inl (P.next i)))) =
      iota (c (some (.inr j))) (c (some (.inr (Q.next j)))) (c none)
        (c (some (.inl i))) (c (some (.inl (P.next i)))) := by
    intro j i
    obtain ⟨h1, h2, h3, h4, h5⟩ := hc j i
    exact iota_eventually_eq_of_continuousAt (continuous_apply _).continuousAt
      (continuous_apply _).continuousAt (continuous_apply _).continuousAt
      (continuous_apply _).continuousAt (continuous_apply _).continuousAt h1 h2 h3 h4 h5
  filter_upwards [Filter.eventually_all.2 fun j => Filter.eventually_all.2 (h j)] with c' hc'
  rw [lkConeV_eq, lkConeV_eq]
  exact Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun i _ => hc' j i

end QOU.MathlibExt.PL
