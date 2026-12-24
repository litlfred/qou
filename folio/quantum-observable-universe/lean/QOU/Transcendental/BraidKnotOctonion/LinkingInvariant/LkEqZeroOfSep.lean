import QOU.Transcendental.BraidKnotOctonion.LinkingInvariant.LkEqLkCone
import QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal

/-!
# `LinkingInvariant`, step 5 of 18: `lk_eq_zero_of_sep`

Split from `QOU.Transcendental.BraidKnotOctonion.LinkingInvariant` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidKnotOctonion.LinkingInvariant`. Names and namespaces are unchanged.

Archimedean step: `lk_eq_zero_of_sep`
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL
open Finset Polygon Metric Set Filter Topology
local notation "E3" => Fin 3 → ℝ
variable (P Q : Polygon ℝ E3)

/-- **Separated polygons have linking number zero.** -/
theorem lk_eq_zero_of_sep (h : Disjoint P.carrier Q.carrier) (hP : ∀ i, P.v i 2 ≤ 0)
    (hQ : ∀ j, 1 ≤ Q.v j 2) : lk P Q = 0 := by
  obtain ⟨ε, hε, hs⟩ := lk_spec P Q h
  have hδ : 0 < min ε (1 / 2) := lt_min hε (by norm_num)
  set δ := min ε (1 / 2) with hδdef
  have hU : IsOpen {y : Idx P.n Q.n → E3 | Near P Q δ y ∧ dist (y none) 0 < δ} :=
    (isOpen_near P Q δ).inter
      (isOpen_lt ((continuous_apply _).dist continuous_const) continuous_const)
  have hX : baseConf P Q 0 ∈ {y : Idx P.n Q.n → E3 | Near P Q δ y ∧ dist (y none) 0 < δ} :=
    ⟨baseConf_near P Q 0 hδ, by simp [baseConf, hδ]⟩
  obtain ⟨t, ⟨nt, ot⟩, ht⟩ :=
    mem_closure_iff_nhds.1 (dense_generalPosition (baseConf P Q 0)) _ (hU.mem_nhds hX)
  have nε : Near P Q ε t :=
    ⟨fun i => (nt.1 i).trans_le (min_le_left _ _), fun j => (nt.2 j).trans_le (min_le_left _ _)⟩
  have coord : ∀ y z : E3, dist y z < δ → |y 2 - z 2| < 1 / 2 := fun y z hyz => by
    have h1 := dist_le_pi_dist y z 2
    rw [Real.dist_eq] at h1
    have : δ ≤ 1 / 2 := min_le_right _ _
    linarith
  have lin : IsLinearMap ℝ (fun w : E3 => w 2) := (LinearMap.proj (R := ℝ) (φ := fun _ : Fin 3 => ℝ) 2).isLinear
  have lo : ∀ y z : E3, dist y z < δ → z 2 ≤ 0 → y ∈ {w : E3 | w 2 < 1 / 2} := fun y z hyz hz => by
    have := coord y z hyz
    rw [abs_lt] at this
    show y 2 < 1 / 2
    linarith
  have hi : ∀ y z : E3, dist y z < δ → 1 ≤ z 2 → y ∈ {w : E3 | 1 / 2 < w 2} := fun y z hyz hz => by
    have := coord y z hyz
    rw [abs_lt] at this
    show 1 / 2 < y 2
    linarith
  rw [hs t ht nε, lkConeV_eq]
  refine Finset.sum_eq_zero fun j _ => Finset.sum_eq_zero fun i _ =>
    iota_eq_zero_of_disjoint (fun _ hx => hx.ne'.isUnit) ?_
  have hseg : segment ℝ (t (some (.inr j))) (t (some (.inr (Q.next j)))) ⊆ {w : E3 | 1 / 2 < w 2} :=
    (convex_halfSpace_gt lin _).segment_subset (hi _ _ (nt.2 j) (hQ j))
      (hi _ _ (nt.2 _) (hQ _))
  have hhull : convexHull ℝ {t none, t (some (.inl i)), t (some (.inl (P.next i)))} ⊆
      {w : E3 | w 2 < 1 / 2} :=
    convexHull_min (triple_sub (lo _ _ ot (by simp)) (lo _ _ (nt.1 i) (hP i))
      (lo _ _ (nt.1 _) (hP _))) (convex_halfSpace_lt lin _)
  refine Set.disjoint_left.2 fun w h1 h2 => ?_
  have a := hseg h1
  have b := hhull h2
  simp only [mem_setOf_eq] at a b
  linarith

end QOU.MathlibExt.PL
