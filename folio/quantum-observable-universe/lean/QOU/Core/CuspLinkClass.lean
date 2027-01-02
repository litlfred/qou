import QOU.Core.AngledGluingSpan
import QOU.Core.CuspLinkLabel

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The class of a walk around a cusp in the homology of the links

`sideClass G d` is the class of the side `d` modulo `boundaries G`. It has opposite values on the two copies of a side
(`sideClass_cross`) and sum zero around a vertex (`sum_sideClass_turn`). For a walk through tiles its label is the class of the
sides through which the walk leaves (`labelReach_tiles`).

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic
--   structures, Definition 2.4.
-/

set_option autoImplicit false

namespace QOU.Core.CuspLinkLabel

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.CuspWalk QOU.Core.QuaternionPoincare
open QOU.Core.CuspLinkTiles

variable {n : ℕ} {G : Gluing n}

variable (G) in
/-- The class of a side in the homology of the links. -/
def sideClass (d : Side n) : (Side n → ℤ) ⧸ boundaries G := QuotientAddGroup.mk (Pi.single d 1)

theorem sum_sideClass (s : ℕ → Seg n) (N : ℕ) :
    ∑ i ∈ Finset.range N, sideClass G (s i).out = QuotientAddGroup.mk (crossings s N) :=
  (map_sum (QuotientAddGroup.mk' (boundaries G)) _ _).symm

theorem sideClass_cross {d : Side n} (hd : d.2.1 ≠ d.2.2) :
    sideClass G (AngledGluing.cross G d) = -sideClass G d := by
  rw [eq_neg_iff_add_eq_zero, add_comm]
  exact (QuotientAddGroup.eq_zero_iff _).2 (AddSubgroup.subset_closure (.inl ⟨d, hd, rfl⟩))

/-- The sides around a vertex have sum zero. -/
theorem sum_sideClass_turn (h : G.WellFormed) (d : Side n) (p : ℕ) (hd : d.2.1 ≠ d.2.2) (hp : (step G true)^[p] d = d) :
    ∑ i ∈ Finset.range p, sideClass G (exitSide true ((step G true)^[i] d)) = 0 := by
  have h4 := sum_sideClass (G := G) (loop h true hd) p
  rw [(QuotientAddGroup.eq_zero_iff _).2 (AddSubgroup.subset_closure
    (.inr ⟨_, p, loop_isClosedCurve h true hd hp, fun j => by rw [loop, loop, segOf_turn, segOf_turn], rfl⟩))] at h4
  rw [← h4]
  exact Finset.sum_congr rfl fun i _ => by rw [loop, segOf_out]

/-- **The label of a walk through tiles.** -/
theorem labelReach_tiles {pair : Fin n → Fin 4 → SL2C} {c₀ : Fin n × Fin 4} {A : Type*} [AddCommGroup A] {a : Side n → A}
    {s : ℕ → Seg n} {J : ℕ → LinkIdx G pair c₀} (hc : ∀ i, (J i).1.1 = ((s i).tet, (s i).v))
    (hJ : ∀ i, J (i + 1) = linkCross (J i) (s i).exit (by rw [hc]; exact (s i).exit_ne)) {b : A}
    (h0 : LabelReach G pair a c₀ (J 0).1.1 (J 0).1.2 b) (i : ℕ) :
    LabelReach G pair a c₀ (J i).1.1 (J i).1.2 (b + ∑ t ∈ Finset.range i, a (s t).out) := by
  induction i with
  | zero => rwa [Finset.sum_range_zero, add_zero]
  | succ i ih =>
    have hx : (s i).exit ≠ (J i).1.1.2 := by rw [hc]; exact (s i).exit_ne
    have h1 := LabelReach.step (s i).exit hx ih
    have h2 : ((J i).1.1.1, (J i).1.1.2, (s i).exit) = (s i).out := by rw [hc]; rfl
    rw [h2] at h1
    rw [hJ, Finset.sum_range_succ, ← add_assoc]
    exact h1

end QOU.Core.CuspLinkLabel
