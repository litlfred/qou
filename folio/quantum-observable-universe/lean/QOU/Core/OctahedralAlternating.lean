import QOU.Core.OctahedralCollapse
import Mathlib.GroupTheory.Perm.Cycle.Factors
import Mathlib.Tactic.FinCases

/-!
# QOU.Core.OctahedralAlternating — arcs and regions of an alternating diagram, decidably

In an alternating diagram every segment passes over at one end and under at the other, so every
over-arc passes over exactly one crossing and every under-arc passes under exactly one. Hence
two half-edges are on the same over-arc exactly when these crossings agree
(`sameOver_iff`, `sameUnder_iff`). Two corners are in the same region exactly when the region
walk leads from one to the other (`sameRegion_iff`), in at most `4 N + 1` steps.

So the crushed edges can be read off from labels of the regions (`crushedEdge_iff`), and the
standard diagram of the figure-eight knot can be collapsed at every segment (`figureEight_collapsible`).
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

namespace Diagram

variable {N : ℕ} (D : Diagram N)

/-- **Alternating**: every segment is over at one end and under at the other. -/
def Alternating : Prop := ∀ d, (D.opp d).2.val % 2 ≠ d.2.val % 2

instance : Decidable D.Alternating := by unfold Alternating; infer_instance

/-- The crossing that the over-arc of `d` passes over. -/
def overAt (d : Fin N × Fin 4) : Fin N := if d.2.val % 2 = 1 then d.1 else (D.opp d).1

/-- The crossing that the under-arc of `d` passes under. -/
def underAt (d : Fin N × Fin 4) : Fin N := if d.2.val % 2 = 0 then d.1 else (D.opp d).1

variable {D}

theorem sameOver_iff (hD : D.Alternating) (d d' : Fin N × Fin 4) :
    D.SameOver d d' ↔ D.overAt d = D.overAt d' := by
  have hrep : ∀ d, D.SameOver d (D.overAt d, 1) := fun d => by
    by_cases h : d.2.val % 2 = 1
    · rw [overAt, if_pos h]
      exact Relation.EqvGen.rel _ _ (Or.inr ⟨rfl, h, rfl⟩)
    · rw [overAt, if_neg h]
      have h1 : D.SameOver d (D.opp d) := Relation.EqvGen.rel _ _ (Or.inl rfl)
      refine h1.trans _ _ _ (Relation.EqvGen.rel _ _ (Or.inr ⟨rfl, ?_, rfl⟩))
      have := hD d; omega
  constructor
  · intro h
    induction h with
    | rel x y h =>
      rcases h with rfl | ⟨h1, h2, h3⟩
      · have := hD x
        by_cases h : x.2.val % 2 = 1
        · rw [overAt, if_pos h, overAt, if_neg (by omega), D.opp_opp]
        · rw [overAt, if_neg h, overAt, if_pos (by omega)]
      · rw [overAt, if_pos h2, overAt, if_pos h3, h1]
    | refl => rfl
    | symm _ _ _ ih => exact ih.symm
    | trans _ _ _ _ _ ih1 ih2 => exact ih1.trans ih2
  · intro h
    have h1 := hrep d
    rw [h] at h1
    exact h1.trans _ _ _ ((hrep d').symm _ _)

theorem sameUnder_iff (hD : D.Alternating) (d d' : Fin N × Fin 4) :
    D.SameUnder d d' ↔ D.underAt d = D.underAt d' := by
  have hrep : ∀ d, D.SameUnder d (D.underAt d, 0) := fun d => by
    by_cases h : d.2.val % 2 = 0
    · rw [underAt, if_pos h]
      exact Relation.EqvGen.rel _ _ (Or.inr ⟨rfl, h, rfl⟩)
    · rw [underAt, if_neg h]
      have h1 : D.SameUnder d (D.opp d) := Relation.EqvGen.rel _ _ (Or.inl rfl)
      refine h1.trans _ _ _ (Relation.EqvGen.rel _ _ (Or.inr ⟨rfl, ?_, rfl⟩))
      have := hD d; omega
  constructor
  · intro h
    induction h with
    | rel x y h =>
      rcases h with rfl | ⟨h1, h2, h3⟩
      · have := hD x
        by_cases h : x.2.val % 2 = 0
        · rw [underAt, if_pos h, underAt, if_neg (by omega), D.opp_opp]
        · rw [underAt, if_neg h, underAt, if_pos (by omega)]
      · rw [underAt, if_pos h2, underAt, if_pos h3, h1]
    | refl => rfl
    | symm _ _ _ ih => exact ih.symm
    | trans _ _ _ _ _ ih1 ih2 => exact ih1.trans ih2
  · intro h
    have h1 := hrep d
    rw [h] at h1
    exact h1.trans _ _ _ ((hrep d').symm _ _)

variable (D) in
/-- The region walk, as a permutation of the corners. -/
noncomputable def regionPerm : Equiv.Perm (Fin N × Fin 4) :=
  Equiv.ofBijective D.regionNext (Finite.injective_iff_bijective.1 D.regionNext_injective)

variable (D) in
/-- **Two corners are in the same region exactly when the region walk joins them.** -/
theorem sameRegion_iff (x y : Fin N × Fin 4) :
    D.SameRegion x y ↔ ∃ n ∈ Finset.range (N * 4 + 2), D.regionNext^[n] x = y := by
  have hit : ∀ n x, D.regionNext^[n] x = (D.regionPerm ^ n) x := fun n x =>
    congrFun (Equiv.Perm.iterate_eq_pow D.regionPerm n) x
  constructor
  · intro h
    have hc : D.regionPerm.SameCycle x y := by
      induction h with
      | rel x y h => subst h; exact ⟨1, by rw [zpow_one]; rfl⟩
      | refl x => exact Equiv.Perm.SameCycle.refl _ x
      | symm _ _ _ ih => exact ih.symm
      | trans _ _ _ _ _ ih1 ih2 => exact ih1.trans ih2
    obtain ⟨n, -, hn, hy⟩ := hc.exists_pow_eq
    refine ⟨n, Finset.mem_range.2 ?_, by rw [hit, hy]⟩
    have h1 : (D.regionPerm.cycleOf x).support.card ≤ N * 4 := by
      simpa using Finset.card_le_univ (D.regionPerm.cycleOf x).support
    omega
  · rintro ⟨n, -, rfl⟩
    induction n with
    | zero => exact Relation.EqvGen.refl _
    | succ n ih =>
      rw [Function.iterate_succ_apply']
      exact ih.trans _ _ _ (Relation.EqvGen.rel _ _ rfl)

variable (D) in
/-- Labels constant along the region walk, each region having one label, decide the regions. -/
theorem sameRegion_iff_label {L : Type*} (lab : Fin N × Fin 4 → L)
    (h1 : ∀ x, lab (D.regionNext x) = lab x)
    (h2 : ∀ x y, lab x = lab y → ∃ n < N * 4, D.regionNext^[n] x = y) (x y : Fin N × Fin 4) :
    D.SameRegion x y ↔ lab x = lab y := by
  constructor
  · intro h
    induction h with
    | rel x y h => subst h; exact (h1 x).symm
    | refl => rfl
    | symm _ _ _ ih => exact ih.symm
    | trans _ _ _ _ _ ih1 ih2 => exact ih1.trans ih2
  · intro h
    obtain ⟨n, hn, hy⟩ := h2 x y h
    exact (D.sameRegion_iff x y).2 ⟨n, Finset.mem_range.2 (by omega), hy⟩

variable (D) in
/-- The crushed edges of an alternating diagram, read off from region labels. -/
def crushedBool (lab : Fin N × Fin 4 → ℕ) (s x : Fin N × Fin 4) (a b : Fin 4) : Bool :=
  let arc := fun a v : Fin 4 => if (equator x.2 v).val % 2 = 0
    then decide (D.overAt (arcEnd x a v) = D.overAt s)
    else decide (D.underAt (arcEnd x a v) = D.underAt s)
  if a.val < 2 then (if b.val < 2 then false else arc a b)
  else if b.val < 2 then arc b a
  else a != b && (lab x == lab s || lab x == lab (D.opp s))

theorem crushedEdge_iff (hD : D.Alternating) (lab : Fin N × Fin 4 → ℕ)
    (hlab : ∀ x y, D.SameRegion x y ↔ lab x = lab y) (s x : Fin N × Fin 4) (a b : Fin 4) :
    D.CrushedEdge s x a b ↔ D.crushedBool lab s x a b = true := by
  have harc : ∀ a v, D.CrushedArc s x a v ↔ (if (equator x.2 v).val % 2 = 0
      then decide (D.overAt (arcEnd x a v) = D.overAt s)
      else decide (D.underAt (arcEnd x a v) = D.underAt s)) = true := by
    intro a v
    rw [CrushedArc, sameOver_iff hD, sameUnder_iff hD]
    by_cases h : (equator x.2 v).val % 2 = 0
    · simp [h]
    · have h' : (equator x.2 v).val % 2 = 1 := by omega
      simp [h']
  rw [CrushedEdge, harc, harc, CrushedRegion, hlab, hlab, crushedBool]
  fin_cases a <;> fin_cases b <;> simp

end Diagram

theorem figureEight_alternating : figureEight.Alternating := by decide

/-- The six regions of the figure-eight diagram, by their corners. -/
def figureEightRegion (x : Fin 4 × Fin 4) : ℕ :=
  (![![0, 1, 2, 3], ![4, 3, 2, 1], ![4, 5, 0, 3], ![0, 5, 4, 1]] : Fin 4 → Fin 4 → ℕ) x.1 x.2

theorem figureEight_sameRegion (x y : Fin 4 × Fin 4) :
    figureEight.SameRegion x y ↔ figureEightRegion x = figureEightRegion y :=
  figureEight.sameRegion_iff_label _ (by decide) (by decide +kernel) x y

/-- **The figure-eight diagram can be collapsed at every segment.** -/
theorem figureEight_collapsible (s : Fin 4 × Fin 4) : figureEight.Collapsible s := by
  have key : ∀ s x k, (∀ a b, figureEight.crushedBool figureEightRegion s x a b = true →
      a = k ∨ b = k) → ∀ a b, figureEight.crushedBool figureEightRegion s x a b = true →
      ∀ a' b', figureEight.crushedBool figureEightRegion s x a' b' = true →
      a = a' ∧ b = b' ∨ a = b' ∧ b = a' := by decide +kernel
  intro x k h a b a' b' h1 h2
  have hi := Diagram.crushedEdge_iff figureEight_alternating _ figureEight_sameRegion s x
  exact key s x k (fun a b hab => h a b ((hi a b).2 hab)) a b ((hi a b).1 h1) a' b'
    ((hi a' b').1 h2)

end QOU.Core.OctahedralGluing
