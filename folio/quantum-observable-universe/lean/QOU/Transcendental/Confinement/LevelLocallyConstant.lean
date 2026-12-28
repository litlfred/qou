import Mathlib.Topology.Algebra.Order.Group
import Mathlib.Topology.Order.OrderClosed
import Mathlib.Topology.Algebra.Ring.Basic
import HeckeTemperleyLieb.BlockEnergyLevel

/-!
# The confinement level is locally constant off the phase boundaries

The blocks form a finite type `Λ`. The shadow prices `y λ` and the characters `c λ` of a fixed
element are continuous functions of a parameter `q` in a topological space `Q`, with values in a
linearly ordered commutative ring with its order topology. The energy of a block is `|y λ q|`, and
its index is the number of distinct nonzero energies up to its own.

Archimedean step: T3 `level_locally_constant`.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Confinement.LevelLocallyConstant

open Finset QOU.HeckeTL.BlockEnergyLevel

variable {Q Λ R : Type*} [TopologicalSpace Q] [Fintype Λ] [DecidableEq Λ] [CommRing R]
  [LinearOrder R] [IsStrictOrderedRing R] [TopologicalSpace R] [OrderTopology R]
  [IsTopologicalRing R]

/-- The index of the energy of the block `l`: the number of distinct nonzero energies that are at
most `|y l q|`. -/
def energyIndex (y : Λ → Q → R) (q : Q) (l : Λ) : ℕ :=
  ((univ.filter fun m => 0 < |y m q| ∧ |y m q| ≤ |y l q|).image fun m => |y m q|).card

/-- The phase boundaries: two energies that are not equal everywhere are equal at `q`, or a shadow
price that is not zero everywhere is zero at `q`. -/
def boundary (y : Λ → Q → R) : Set Q :=
  {q | (∃ l m, (¬ ∀ x, y l x ^ 2 = y m x ^ 2) ∧ |y l q| = |y m q|) ∨
    ∃ l, (¬ ∀ x, y l x = 0) ∧ y l q = 0}

/-- The parameters at which a term of the trace that is not zero everywhere is zero. -/
def termZeros (y c : Λ → Q → R) : Set Q :=
  {q | ∃ l, (¬ ∀ x, y l x * c l x = 0) ∧ y l q * c l q = 0}

/-- **The confinement level is locally constant off the phase boundaries and the zeros of the
terms.** Let the shadow prices `y l` and the characters `c l` be continuous. At a point `q` outside
`boundary y ∪ termZeros y c` there is an open set around `q` on which the order of the energies,
the energy index of every block and the set of blocks with a nonzero term are those at `q`; so the
level, the highest index of a block with a nonzero term, is constant on it. -/
theorem level_locally_constant (y c : Λ → Q → R) (hy : ∀ l, Continuous (y l))
    (hc : ∀ l, Continuous (c l)) (q : Q) (hq : q ∉ boundary y ∪ termZeros y c) :
    ∃ U : Set Q, IsOpen U ∧ q ∈ U ∧ ∀ x ∈ U,
      (∀ l m, |y l x| ≤ |y m x| ↔ |y l q| ≤ |y m q|) ∧
      (∀ l, energyIndex y x l = energyIndex y q l) ∧
      (∀ l, y l x * c l x ≠ 0 ↔ y l q * c l q ≠ 0) ∧
      levelOf (energyIndex y x) (fun l => y l x * c l x) =
        levelOf (energyIndex y q) (fun l => y l q * c l q) := by
  rw [Set.mem_union, not_or] at hq
  obtain ⟨hB, hZ⟩ := hq
  have hlt : ∀ l m, |y l q| < |y m q| → ∀ᶠ x in nhds q, |y l x| < |y m x| := fun l m h =>
    (hy l).abs.continuousAt.eventually_lt (hy m).abs.continuousAt h
  have h1 : ∀ l m, ∀ᶠ x in nhds q, (|y l x| ≤ |y m x| ↔ |y l q| ≤ |y m q|) := by
    intro l m
    by_cases he : ∀ x, y l x ^ 2 = y m x ^ 2
    · exact Filter.Eventually.of_forall fun x =>
        iff_of_true (sq_eq_sq_iff_abs_eq_abs _ _ |>.1 (he x)).le
          (sq_eq_sq_iff_abs_eq_abs _ _ |>.1 (he q)).le
    · rcases lt_trichotomy |y l q| |y m q| with h | h | h
      · filter_upwards [hlt l m h] with x hx
        exact iff_of_true hx.le h.le
      · exact absurd (Or.inl ⟨l, m, he, h⟩) hB
      · filter_upwards [hlt m l h] with x hx
        exact iff_of_false (not_le.2 hx) (not_le.2 h)
  have h2 : ∀ l, ∀ᶠ x in nhds q, (0 < |y l x| ↔ 0 < |y l q|) := by
    intro l
    by_cases he : ∀ x, y l x = 0
    · exact Filter.Eventually.of_forall fun x => by rw [he x, he q]
    · have h : y l q ≠ 0 := fun h => hB (Or.inr ⟨l, he, h⟩)
      filter_upwards [(hy l).continuousAt.eventually_ne h] with x hx
      exact iff_of_true (abs_pos.2 hx) (abs_pos.2 h)
  have h3 : ∀ l, ∀ᶠ x in nhds q, (y l x * c l x ≠ 0 ↔ y l q * c l q ≠ 0) := by
    intro l
    by_cases he : ∀ x, y l x * c l x = 0
    · exact Filter.Eventually.of_forall fun x => by rw [he x, he q]
    · have h : y l q * c l q ≠ 0 := fun h => hZ ⟨l, he, h⟩
      filter_upwards [((hy l).mul (hc l)).continuousAt.eventually_ne h] with x hx
      exact iff_of_true hx h
  have card : ∀ (S : Finset Λ) (f g : Λ → R), (∀ l m, f l = f m ↔ g l = g m) →
      (S.image f).card = (S.image g).card := by
    intro S f g h
    induction S using Finset.induction_on with
    | empty => rw [image_empty, image_empty]
    | insert a S ha ih =>
      have hm : f a ∈ S.image f ↔ g a ∈ S.image g := by
        simp only [mem_image, h]
      rw [image_insert, image_insert]
      by_cases hf : f a ∈ S.image f
      · rw [insert_eq_of_mem hf, insert_eq_of_mem (hm.1 hf), ih]
      · rw [card_insert_of_notMem hf, card_insert_of_notMem (mt hm.2 hf), ih]
  obtain ⟨U, hU, hUo, hqU⟩ := eventually_nhds_iff.1
    (((Filter.eventually_all.2 fun l => Filter.eventually_all.2 (h1 l)).and
      (Filter.eventually_all.2 h2)).and (Filter.eventually_all.2 h3))
  refine ⟨U, hUo, hqU, fun x hx => ?_⟩
  obtain ⟨⟨k1, k2⟩, k3⟩ := hU x hx
  have k4 : ∀ l, energyIndex y x l = energyIndex y q l := by
    intro l
    unfold energyIndex
    rw [filter_congr fun m _ => and_congr (k2 m) (k1 m l)]
    refine card _ _ _ fun a b => ?_
    rw [le_antisymm_iff, le_antisymm_iff, k1, k1]
  refine ⟨k1, k4, k3, ?_⟩
  unfold levelOf
  rw [filter_congr fun l _ => k3 l]
  exact Finset.sup_congr rfl fun l _ => k4 l

end QOU.Transcendental.Confinement.LevelLocallyConstant
