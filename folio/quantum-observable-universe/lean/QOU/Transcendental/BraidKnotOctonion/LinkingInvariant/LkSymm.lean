import QOU.Transcendental.BraidKnotOctonion.LinkingInvariant.LkEqZeroOfSep
import QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal

/-!
# `LinkingInvariant`, step 6 of 18: `lk_symm`

Split from `QOU.Transcendental.BraidKnotOctonion.LinkingInvariant` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidKnotOctonion.LinkingInvariant`. Names and namespaces are unchanged.

Archimedean step: `lk_symm`
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL
open Finset Polygon Metric Set Filter Topology
local notation "E3" => Fin 3 → ℝ
variable (P Q : Polygon ℝ E3)

/-- **The linking number is symmetric.** -/
theorem lk_symm : lk Q P = lk P Q := by
  by_cases h : Disjoint P.carrier Q.carrier
  swap
  · rw [lk, lk, dif_neg h, dif_neg (fun h' => h h'.symm)]
  obtain ⟨ε1, hε1, s1⟩ := lk_spec P Q h
  obtain ⟨ε2, hε2, s2⟩ := lk_spec Q P h.symm
  let Y : Option (Idx P.n Q.n) → E3 := fun a => match a with
    | some a => baseConf P Q 0 a
    | none => 0
  obtain ⟨y, hy, hd⟩ := exists_generalPosition_near Y (lt_min hε1 hε2)
  have hdist : ∀ a, dist (y a) (Y a) < min ε1 ε2 := fun a =>
    (dist_le_pi_dist y Y a).trans_lt (by rwa [dist_comm])
  let f : Idx Q.n P.n → Option (Idx P.n Q.n) := fun a => match a with
    | none => none
    | some (.inl j) => some (some (.inr j))
    | some (.inr i) => some (some (.inl i))
  have hf : Function.Injective f := by
    rintro (_ | a | a) (_ | b | b) hab <;> simp_all [f]
  have n1 : Near P Q ε1 (y ∘ some) :=
    ⟨fun i => (hdist (some (some (.inl i)))).trans_le (min_le_left _ _),
      fun j => (hdist (some (some (.inr j)))).trans_le (min_le_left _ _)⟩
  have n2 : Near Q P ε2 (y ∘ f) :=
    ⟨fun j => (hdist (some (some (.inr j)))).trans_le (min_le_right _ _),
      fun i => (hdist (some (some (.inl i)))).trans_le (min_le_right _ _)⟩
  rw [s1 _ (hy.comp (Option.some_injective _)) n1, s2 _ (hy.comp hf) n2]
  have hg : ∀ i j, GenPos6 (y none) (y (some (some (.inr j)))) (y (some (some (.inr (Q.next j)))))
      (y (some none)) (y (some (some (.inl i)))) (y (some (some (.inl (P.next i))))) :=
    fun i j => genPos6_of_generalPosition hy (i0 := none) (i1 := some (some (.inr j)))
      (i2 := some (some (.inr (Q.next j)))) (i3 := some none) (i4 := some (some (.inl i)))
      (i5 := some (some (.inl (P.next i))))
      (by simp [List.nodup_cons, P.next_ne, (P.next_ne _).symm, Q.next_ne, (Q.next_ne _).symm])
  exact (lkCone_symm (y (some none)) (y none) (P.withV fun i => y (some (some (.inl i))))
    (Q.withV fun j => y (some (some (.inr j)))) hg).symm

end QOU.MathlibExt.PL
