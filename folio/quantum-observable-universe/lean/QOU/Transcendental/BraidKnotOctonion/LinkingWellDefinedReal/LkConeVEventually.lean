import QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal.IsOpenNear

/-!
# `LinkingWellDefinedReal`, step 6 of 20: `lkConeV_eventually`

Split from `QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal`. Names and namespaces are unchanged.

Archimedean step: `lkConeV_eventually`
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL
open Finset Polygon Metric Set Filter Topology
local notation "E3" => Fin 3 → ℝ
variable (P Q : Polygon ℝ E3)

lemma lkConeV_eventually {c : Idx P.n Q.n → E3} (hc : GeneralPosition c) :
    ∀ᶠ c' in 𝓝 c, lkConeV P Q c' = lkConeV P Q c := by
  have hP : ∀ i, P.next i ≠ i := P.next_ne
  have hP' : ∀ i, i ≠ P.next i := fun i => (P.next_ne i).symm
  have hQ : ∀ j, Q.next j ≠ j := Q.next_ne
  have hQ' : ∀ j, j ≠ Q.next j := fun j => (Q.next_ne j).symm
  have h : ∀ j i, ∀ᶠ c' in 𝓝 c,
      iota (c' (some (.inr j))) (c' (some (.inr (Q.next j)))) (c' none)
        (c' (some (.inl i))) (c' (some (.inl (P.next i)))) =
      iota (c (some (.inr j))) (c (some (.inr (Q.next j)))) (c none)
        (c (some (.inl i))) (c (some (.inl (P.next i)))) := by
    intro j i
    exact iota_eventually_eq_of_continuousAt (continuous_apply _).continuousAt
      (continuous_apply _).continuousAt (continuous_apply _).continuousAt
      (continuous_apply _).continuousAt (continuous_apply _).continuousAt
      (hc _ _ _ _ (by refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [hP, hP', hQ, hQ']))
      (hc _ _ _ _ (by refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [hP, hP', hQ, hQ']))
      (hc _ _ _ _ (by refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [hP, hP', hQ, hQ']))
      (hc _ _ _ _ (by refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [hP, hP', hQ, hQ']))
      (hc _ _ _ _ (by refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [hP, hP', hQ, hQ']))
  filter_upwards [Filter.eventually_all.2 fun j => Filter.eventually_all.2 (h j)] with c' hc'
  rw [lkConeV_eq, lkConeV_eq]
  exact Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun i _ => hc' j i

end QOU.MathlibExt.PL
