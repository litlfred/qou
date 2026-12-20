import QOU.Transcendental.BraidKnotOctonion.LinkingInvariant.LkConeRotate
import QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal

/-!
# `LinkingInvariant`, step 9 of 18: `lk_rotate`

Split from `QOU.Transcendental.BraidKnotOctonion.LinkingInvariant` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidKnotOctonion.LinkingInvariant`. Names and namespaces are unchanged.

Archimedean step: `lk_rotate`
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL
open Finset Polygon Metric Set Filter Topology
local notation "E3" => Fin 3 → ℝ
variable (P Q : Polygon ℝ E3)

/-- **The starting vertex of `P` does not matter.** -/
theorem lk_rotate : lk P.rotate Q = lk P Q := by
  by_cases h : Disjoint P.carrier Q.carrier
  swap
  · rw [lk, lk, dif_neg h, dif_neg (by rwa [carrier_rotate])]
  obtain ⟨ε1, hε1, s1⟩ := lk_spec P Q h
  obtain ⟨ε2, hε2, s2⟩ := lk_spec P.rotate Q (by rwa [carrier_rotate])
  obtain ⟨c, hc, nc⟩ := exists_generic_near P Q (lt_min hε1 hε2)
  let g : Idx P.n Q.n → Idx P.n Q.n := fun a => match a with
    | none => none
    | some (.inl i) => some (.inl (P.next i))
    | some (.inr j) => some (.inr j)
  have hg : Function.Injective g := by
    rintro (_ | a | a) (_ | b | b) hab <;> simp_all [g, P.next_injective.eq_iff]
  have n1 : Near P Q ε1 c :=
    ⟨fun i => (nc.1 i).trans_le (min_le_left _ _), fun j => (nc.2 j).trans_le (min_le_left _ _)⟩
  have n2 : Near P.rotate Q ε2 (c ∘ g) :=
    ⟨fun i => (nc.1 (P.next i)).trans_le (min_le_right _ _),
      fun j => (nc.2 j).trans_le (min_le_right _ _)⟩
  rw [s1 c hc n1, s2 (c ∘ g) (hc.comp hg) n2]
  exact lkCone_rotate (P.withV fun i => c (some (.inl i))) (Q.withV fun j => c (some (.inr j)))
    (c none)

end QOU.MathlibExt.PL
