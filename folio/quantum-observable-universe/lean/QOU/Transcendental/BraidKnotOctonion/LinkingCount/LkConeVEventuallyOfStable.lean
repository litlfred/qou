import QOU.Transcendental.BraidKnotOctonion.LinkingCount.IotaEventuallyZeroOfDisjoint
import QOU.Transcendental.BraidKnotOctonion.LinkingCount
import QOU.Transcendental.BraidKnotOctonion.LinkingInvariant

/-!
# `LinkingCount`, step 3 of 6: `lkConeV_eventually_of_stable`

Split from `QOU.Transcendental.BraidKnotOctonion.LinkingCount` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 lkConeV_eventually_of_stable
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

local notation "E3" => Fin 3 → ℝ

open Finset Polygon Metric Set Filter Topology


variable (P Q : Polygon ℝ E3)

/-- The cone count is locally constant where every term is stable. -/
lemma lkConeV_eventually_of_stable {c : Idx P.n Q.n → E3}
    (hc : ∀ j i, ConeStable (c (some (.inr j))) (c (some (.inr (Q.next j)))) (c none)
      (c (some (.inl i))) (c (some (.inl (P.next i))))) :
    ∀ᶠ c' in 𝓝 c, lkConeV P Q c' = lkConeV P Q c := by
  have h : ∀ j i, ∀ᶠ c' in 𝓝 c,
      iota (c' (some (.inr j))) (c' (some (.inr (Q.next j)))) (c' none)
        (c' (some (.inl i))) (c' (some (.inl (P.next i)))) =
      iota (c (some (.inr j))) (c (some (.inr (Q.next j)))) (c none)
        (c (some (.inl i))) (c (some (.inl (P.next i)))) := by
    intro j i
    rcases hc j i with ⟨h1, h2, h3, h4, h5⟩ | hd
    · exact iota_eventually_eq_of_continuousAt (continuous_apply _).continuousAt
        (continuous_apply _).continuousAt (continuous_apply _).continuousAt
        (continuous_apply _).continuousAt (continuous_apply _).continuousAt h1 h2 h3 h4 h5
    · rw [iota_eq_zero_of_disjoint (fun _ hx => hx.ne'.isUnit) hd]
      exact iota_eventually_zero_of_disjoint (continuous_apply _).continuousAt
        (continuous_apply _).continuousAt (continuous_apply _).continuousAt
        (continuous_apply _).continuousAt (continuous_apply _).continuousAt hd
  filter_upwards [Filter.eventually_all.2 fun j => Filter.eventually_all.2 (h j)] with c' hc'
  rw [lkConeV_eq, lkConeV_eq]
  exact Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun i _ => hc' j i


end QOU.MathlibExt.PL
