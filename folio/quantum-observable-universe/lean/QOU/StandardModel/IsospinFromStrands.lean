import QOU.StandardModel.TermAddresses
import Mathlib.Tactic.LinearCombination

/-!
# How much of nuclear isospin comes from the three strands

The up and the down quark carry a flavour weight `f = ± 1/2`, and nuclear isospin treats them as the two
states of one doublet. The strands are `L` (hypercharge), `V` (weak) and `W` (colour).

* `flavour_weight`: the weight is fixed by the strands, within one generation. It is the electric charge less half the baryon
  number, and on the quark positions of the grid it is `± 1/2`, for both handednesses.
* `hom_zero_of_charge`: two bodies that meet the hypercharge strand by scalars whose difference is a unit
  have no nonzero morphism between them. The right-handed up and down quark are the example.
* `charge_kept_entries`: conservation of charge allows six entries for two nucleons, taken as labels.
* `bond_keeps_charge`, `raising_leaves_two`: the bond is among them, and the symmetry of the doublet cuts the
  six entries down to two numbers, a multiple of the identity and a multiple of the bond.
-/

set_option autoImplicit false

open Finset

namespace QOU.StandardModel.IsospinFromStrands

open QOU.StandardModel.StrandGrid

section Weight

/-- Six times the electric charge of a state: hypercharge plus weak isospin, with `t = 2 T₃`. -/
def charge6 (p : Position) (t : ℤ) : ℤ := y6 p + 3 * t

/-- Three times the baryon number: `1` for a quark position, `-1` for an antiquark position. -/
def baryon3 (p : Position) : ℤ := if p.1 = 1 then 1 else if p.1 = 2 then -1 else 0

/-- **The flavour weight comes from the strands.** For a state with colour, charge less half the baryon
number is `T₃` on the doublet, `-1/2` at `(2, 0)` and `1/2` at `(2, 2)`: the weights of the left-handed
quarks, of the conjugate of the right-handed up quark and of the conjugate of the right-handed down
quark. -/
theorem flavour_weight :
    (∀ t : ℤ, charge6 (1, 1) t - baryon3 (1, 1) = 3 * t) ∧
      charge6 (2, 0) 0 - baryon3 (2, 0) = -3 ∧ charge6 (2, 2) 0 - baryon3 (2, 2) = 3 := by
  refine ⟨fun t => ?_, by decide, by decide⟩
  have h : y6 (1, 1) = 1 := by decide
  have k : baryon3 (1, 1) = 1 := by decide
  rw [charge6, h, k]; ring

end Weight

section Doublet

open CategoryTheory MonoidalCategory MathlibExt.MugerCentre MathlibExt.ForceOfAStrand

universe v u w

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C] [Preadditive C]
  [MonoidalPreadditive C] {R : Type w} [CommRing R] [Linear R C] [MonoidalLinear R C]

omit [MonoidalLinear R C] in
/-- **Different charges, no morphism.** Let `L` be invertible, and let `X` and `Y` meet `L` by the scalars
`a` and `b`. If `a - b` is a unit, every morphism from `X` to `Y` is zero. -/
theorem hom_zero_of_charge {L L' X Y : C} (i : L' ⊗ L ≅ 𝟙_ C) {a b : R}
    (hX : doubleBraiding L X = a • 𝟙 _) (hY : doubleBraiding L Y = b • 𝟙 _) (hu : IsUnit (a - b))
    (f : X ⟶ Y) : f = 0 := by
  have n : doubleBraiding L X ≫ L ◁ f = L ◁ f ≫ doubleBraiding L Y := by
    unfold doubleBraiding
    simp
  rw [hX, hY, Linear.smul_comp, Linear.comp_smul, Category.id_comp, Category.comp_id] at n
  have z : L ◁ f = 0 := by
    have : (a - b) • (L ◁ f) = 0 := by rw [sub_smul, n, sub_self]
    exact (hu.smul_eq_zero).1 this
  have w : 𝟙_ C ◁ f = 0 := by
    have e : (L' ⊗ L) ◁ f = 0 := by rw [tensor_whiskerLeft, z]; simp
    have : 𝟙_ C ◁ f = i.inv ▷ X ≫ (L' ⊗ L) ◁ f ≫ i.hom ▷ Y := by
      rw [whisker_exchange, ← Category.assoc, ← comp_whiskerRight, i.inv_hom_id]; simp
    rw [this, e]; simp
  have := id_whiskerLeft f
  rw [w] at this
  have h : f = (λ_ X).inv ≫ ((λ_ X).hom ≫ f ≫ (λ_ Y).inv) ≫ (λ_ Y).hom := by simp
  rw [h, ← this]; simp

end Doublet

section Bond

variable {R : Type*} [CommRing R]

/-- A state of two nucleons: `true` is a proton, `false` a neutron. -/
abbrev Two := Bool × Bool

/-- The number of protons. -/
def protons (s : Two) : ℕ := s.1.toNat + s.2.toNat

/-- The operator keeps the charge: it joins only states with the same number of protons. -/
def KeepsCharge (k : Two → Two → R) : Prop := ∀ s t, protons s ≠ protons t → k s t = 0

/-- **Six entries.** Of the sixteen entries of an operator on two nucleons, charge allows six. -/
theorem charge_kept_entries : #(univ.filter fun p : Two × Two => protons p.1 = protons p.2) = 6 := by
  decide

/-- The bond, cup after cap: it is `q` on `pn`, `q⁻¹` on `np`, and exchanges the two with `-1`. -/
def bond (q q' : R) : Two → Two → R
  | (true, false), (true, false) => q
  | (false, true), (false, true) => q'
  | (true, false), (false, true) => -1
  | (false, true), (true, false) => -1
  | _, _ => 0

/-- **The bond is allowed**: it keeps the charge. -/
theorem bond_keeps_charge (q q' : R) : KeepsCharge (bond q q') := by
  rintro ⟨_ | _, _ | _⟩ ⟨_ | _, _ | _⟩ h <;> first | rfl | exact absurd rfl h

/-- The raising operator on two copies of the doublet, `E ⊗ K + 1 ⊗ E`. Row `s`, column `t`. -/
def raise (q q' : R) : Two → Two → R
  | (true, true), (true, false) => 1
  | (true, true), (false, true) => q
  | (true, false), (false, false) => q'
  | (false, true), (false, false) => 1
  | _, _ => 0

/-- Composition of operators given by their entries. -/
def comp (k l : Two → Two → R) (s t : Two) : R := ∑ r, k s r * l r t

/-- **The doublet symmetry leaves two numbers.** Let `q` be a unit with inverse `q'`, and let
`q + q'` be cancellable. An operator that keeps the charge commutes with the raising operator exactly when
it is a multiple of the identity plus a multiple of the bond. -/
theorem raising_leaves_two {q q' : R} (hq : q * q' = 1) (h2 : IsLeftRegular (q + q'))
    {k : Two → Two → R} (hk : KeepsCharge k) :
    comp k (raise q q') = comp (raise q q') k ↔
      ∃ a b : R, ∀ s t, k s t = (if s = t then a else 0) + b * bond q q' s t := by
  constructor
  · intro h
    have e1 := congrFun (congrFun h (true, true)) (true, false)
    have e2 := congrFun (congrFun h (true, true)) (false, true)
    have e3 := congrFun (congrFun h (true, false)) (false, false)
    have e4 := congrFun (congrFun h (false, true)) (false, false)
    have z1 : k (true, true) (true, false) = 0 := hk _ _ (by decide)
    have z2 : k (true, true) (false, true) = 0 := hk _ _ (by decide)
    have z3 : k (true, true) (false, false) = 0 := hk _ _ (by decide)
    have z4 : k (true, false) (true, true) = 0 := hk _ _ (by decide)
    have z5 : k (true, false) (false, false) = 0 := hk _ _ (by decide)
    have z6 : k (false, true) (true, true) = 0 := hk _ _ (by decide)
    have z7 : k (false, true) (false, false) = 0 := hk _ _ (by decide)
    have z8 : k (false, false) (true, true) = 0 := hk _ _ (by decide)
    have z9 : k (false, false) (true, false) = 0 := hk _ _ (by decide)
    have z10 : k (false, false) (false, true) = 0 := hk _ _ (by decide)
    simp [comp, raise, Fintype.sum_prod_type] at e1 e2 e3 e4
    have d : k (true, true) (true, true) = k (false, false) (false, false) := by
      apply h2
      show (q + q') * _ = (q + q') * _
      linear_combination e2 + q' * e1 + e3 + q * e4
    refine ⟨k (true, true) (true, true), -k (false, true) (true, false), ?_⟩
    rintro ⟨_ | _, _ | _⟩ ⟨_ | _, _ | _⟩ <;> simp [bond, *]
    all_goals first
      | ring1
      | linear_combination e1 - d
      | linear_combination e4 + e1 - d
      | linear_combination -e2 - q * e4 + q * d + k (false, true) (true, false) * hq
  · rintro ⟨a, b, h⟩
    funext s t
    rcases s with ⟨_ | _, _ | _⟩ <;> rcases t with ⟨_ | _, _ | _⟩ <;>
      simp [comp, raise, h, bond, Fintype.sum_prod_type]
    all_goals first
      | ring1
      | linear_combination b * hq
      | linear_combination -b * hq

end Bond

section Statement

open CategoryTheory MonoidalCategory MathlibExt.MugerCentre MathlibExt.ForceOfAStrand

universe v u w

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C] [Preadditive C]
  [MonoidalPreadditive C] {R : Type w} [CommRing R] [Linear R C] [MonoidalLinear R C]

omit [MonoidalLinear R C] in
/-- **What the strands give of nuclear isospin.** The weight: yes. The step from one state to the other:
no, when the two meet the hypercharge strand by
scalars whose difference is a unit. The bond between two nucleons: it is allowed by charge, and
the symmetry of the doublet, if it is granted, leaves two numbers out of six. -/
theorem isospin_from_strands {L L' : C} (i : L' ⊗ L ≅ 𝟙_ C) {q q' : R} (hq : q * q' = 1) (h2 : IsLeftRegular (q + q')) :
    ((∀ t : ℤ, charge6 (1, 1) t - baryon3 (1, 1) = 3 * t) ∧
      charge6 (2, 0) 0 - baryon3 (2, 0) = -3 ∧ charge6 (2, 2) 0 - baryon3 (2, 2) = 3) ∧
    (∀ {X Y : C} {a b : R}, doubleBraiding L X = a • 𝟙 _ → doubleBraiding L Y = b • 𝟙 _ →
      IsUnit (a - b) → ∀ f : X ⟶ Y, f = 0) ∧
    #(univ.filter fun p : Two × Two => protons p.1 = protons p.2) = 6 ∧
    KeepsCharge (bond q q') ∧
    ∀ k : Two → Two → R, KeepsCharge k → (comp k (raise q q') = comp (raise q q') k ↔
      ∃ a b : R, ∀ s t, k s t = (if s = t then a else 0) + b * bond q q' s t) :=
  ⟨flavour_weight, fun hX hY hu f => hom_zero_of_charge i hX hY hu f, charge_kept_entries,
    bond_keeps_charge q q', fun _ hk => raising_leaves_two hq h2 hk⟩

end Statement

end QOU.StandardModel.IsospinFromStrands
