import Mathlib.GroupTheory.FreeAbelianGroup
import Mathlib.GroupTheory.QuotientGroup.Basic
import Mathlib.Tactic.Abel

/-!
# The alternating square of an abelian group

`AltSq E` is the abelian group on symbols `a ∧ b` for `a, b ∈ E`, with the relations that `∧` is additive
in each place and `a ∧ a = 0`. It is given by generators and relations of abelian groups, and it has the
universal property: each biadditive pairing `β` with `β a a = 0` factors through `∧` in one way
(`lift`, `lift_wedge`, `hom_ext`). It is the second exterior power of `E` over the integers.
-/

set_option autoImplicit false

namespace QOU.Core.AlternatingSquare

variable {E A : Type*} [AddCommGroup E] [AddCommGroup A]

/-- An alternating pairing is antisymmetric. -/
theorem antisymm_of_alternating {β : E →+ E →+ A} (hβ : ∀ a, β a a = 0) (a b : E) :
    β b a = -β a b := by
  have h := hβ (a + b)
  simp only [map_add, AddMonoidHom.add_apply, hβ, zero_add, add_zero] at h
  exact eq_neg_of_add_eq_zero_left h

variable (E) in
/-- The relations: additive in each place, and zero on the diagonal. -/
def relators : Set (FreeAbelianGroup (E × E)) :=
  {r | ∃ a b c : E, r = FreeAbelianGroup.of (a + b, c) -
      (FreeAbelianGroup.of (a, c) + FreeAbelianGroup.of (b, c))} ∪
    {r | ∃ a b c : E, r = FreeAbelianGroup.of (a, b + c) -
      (FreeAbelianGroup.of (a, b) + FreeAbelianGroup.of (a, c))} ∪
    {r | ∃ a : E, r = FreeAbelianGroup.of (a, a)}

variable (E) in
/-- **The alternating square** `Λ²E`. -/
abbrev AltSq : Type _ := FreeAbelianGroup (E × E) ⧸ AddSubgroup.closure (relators E)

/-- The symbol `a ∧ b`. -/
def sym (a b : E) : AltSq E := QuotientAddGroup.mk (FreeAbelianGroup.of (a, b))

theorem sym_add_left (a b c : E) : sym (a + b) c = sym a c + sym b c := by
  have h : (QuotientAddGroup.mk (FreeAbelianGroup.of (a + b, c) -
      (FreeAbelianGroup.of (a, c) + FreeAbelianGroup.of (b, c))) : AltSq E) = 0 :=
    (QuotientAddGroup.eq_zero_iff _).2 (AddSubgroup.subset_closure (Or.inl (Or.inl ⟨a, b, c, rfl⟩)))
  exact sub_eq_zero.1 h

theorem sym_add_right (a b c : E) : sym a (b + c) = sym a b + sym a c := by
  have h : (QuotientAddGroup.mk (FreeAbelianGroup.of (a, b + c) -
      (FreeAbelianGroup.of (a, b) + FreeAbelianGroup.of (a, c))) : AltSq E) = 0 :=
    (QuotientAddGroup.eq_zero_iff _).2 (AddSubgroup.subset_closure (Or.inl (Or.inr ⟨a, b, c, rfl⟩)))
  exact sub_eq_zero.1 h

/-- **The universal alternating pairing** `(a, b) ↦ a ∧ b`. -/
def wedge : E →+ E →+ AltSq E :=
  AddMonoidHom.mk' (fun a => AddMonoidHom.mk' (sym a) (sym_add_right a)) fun a b => by
    ext c
    exact sym_add_left a b c

theorem wedge_self (a : E) : wedge a a = 0 :=
  (QuotientAddGroup.eq_zero_iff _).2 (AddSubgroup.subset_closure (Or.inr ⟨a, rfl⟩))

/-- **The universal property**: an alternating pairing factors through `∧`. -/
def lift (β : E →+ E →+ A) (hβ : ∀ a, β a a = 0) : AltSq E →+ A :=
  QuotientAddGroup.lift _ (FreeAbelianGroup.lift fun p => β p.1 p.2) <| by
    refine (AddSubgroup.closure_le _).2 ?_
    rintro _ ((⟨a, b, c, rfl⟩ | ⟨a, b, c, rfl⟩) | ⟨a, rfl⟩) <;>
      simp [AddMonoidHom.mem_ker, FreeAbelianGroup.lift_apply_of, hβ]

@[simp] theorem lift_wedge (β : E →+ E →+ A) (hβ : ∀ a, β a a = 0) (a b : E) :
    lift β hβ (wedge a b) = β a b :=
  FreeAbelianGroup.lift_apply_of _ _

/-- A homomorphism from `Λ²E` is determined by its values on `a ∧ b`. -/
theorem hom_ext {φ ψ : AltSq E →+ A} (h : ∀ a b, φ (wedge a b) = ψ (wedge a b)) : φ = ψ := by
  ext p
  exact h p.1 p.2

/-- The homomorphism `a ∧ b ↦ φ a ∧ φ b`. -/
def map (φ : E →+ A) : AltSq E →+ AltSq A :=
  lift ((wedge.comp φ).compl₂ φ) fun a => wedge_self (φ a)

@[simp] theorem map_wedge (φ : E →+ A) (a b : E) : map φ (wedge a b) = wedge (φ a) (φ b) :=
  lift_wedge _ _ a b

end QOU.Core.AlternatingSquare
