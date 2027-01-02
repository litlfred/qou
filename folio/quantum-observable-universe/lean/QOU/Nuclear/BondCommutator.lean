import MathlibExt.CategoricalTime
import Mathlib.Algebra.Group.Commutator
import Mathlib.Tactic.Group
import Mathlib.Tactic.NoncommRing
import MathlibExt.GridNonabelianStokes
import QOU.StandardModel.TransferMatrixLie

set_option autoImplicit false
open scoped commutatorElement

/-!
# The bond is a commutator of two meetings

* `bond_between`: if `a b a = b a b`, the word `(a b⁻¹)³` is `⁅a², b²⁆` (`vertex_cube_eq_commutatorElement`), and it is also the commutator of the meeting of strands `1, 2` with the inverse meeting of strands
  `1, 3`, so when strand `1` belongs to one particle and strands `2, 3` to the other, both meetings are between the two.
* `bond_eq_cell`, `commutator_eq_surface`: that commutator is the holonomy round one cell of a grid, and the lattice
  non-abelian Stokes theorem gives the commutator of `m` meetings with `n` meetings as a product over `m n` cells.
* `commutator_sub_one`: it differs from the identity in second order only.
* `blind_left`, `blind_reading`: a particle whose process passes through the unit object is not seen by any
  number of meetings, whatever the other particle is.
-/

namespace QOU.BondCommutator

section Braid
variable {G : Type*} [Group G]

/-- The meeting of strands `1` and `3`, carried behind strand `2`. -/
def across (a b : G) : G := b * a ^ 2 * b⁻¹

/-- The full twist of three strands commutes with both crossings. -/
theorem full_twist_comm {a b : G} (h : a * b * a = b * a * b) :
    a ^ 2 * (across a b * b ^ 2) * a = a * (a ^ 2 * (across a b * b ^ 2)) := by
  have e : a ^ 2 * (across a b * b ^ 2) = (a * b * a) * (a * b * a) := by
    calc a ^ 2 * (across a b * b ^ 2) = a * (a * b * a) * a * b := by
          simp only [across, pow_two, mul_assoc, inv_mul_cancel_left]
      _ = a * (b * a * b) * a * b := by rw [h]
      _ = (a * b * a) * (b * a * b) := by simp only [mul_assoc]
      _ = _ := by rw [← h]
  have h1 : (a * b * a) * a = b * (a * b * a) := by
    calc (a * b * a) * a = (b * a * b) * a := by rw [h]
      _ = _ := by simp only [mul_assoc]
  have h2 : (a * b * a) * b = a * (a * b * a) := by
    calc (a * b * a) * b = a * (b * a * b) := by simp only [mul_assoc]
      _ = _ := by rw [h]
  rw [e, mul_assoc, h1, ← mul_assoc, h2, mul_assoc]

/-- **Both meetings are between the particles.** Strand `1` belongs to one particle, strands `2` and `3` to the other. -/
theorem bond_between {a b : G} (h : a * b * a = b * a * b) : (a * b⁻¹) ^ 3 = ⁅a ^ 2, (across a b)⁻¹⁆ := by
  have c := full_twist_comm h
  rw [QOU.TransferMatrixLie.vertex_cube_eq_commutatorElement h, commutatorElement_def, commutatorElement_def]
  set t := across a b
  have c2 : a ^ 2 * (t * b ^ 2) * a ^ 2 = a ^ 2 * (a ^ 2 * (t * b ^ 2)) := by
    rw [pow_two, ← mul_assoc _ a a, ← pow_two, c, mul_assoc a, c]; group
  have c3 : t * b ^ 2 * a ^ 2 = a ^ 2 * (t * b ^ 2) := by
    have := congrArg (fun x => (a ^ 2)⁻¹ * x) c2; simpa [mul_assoc] using this
  have c4 : b ^ 2 * (a ^ 2)⁻¹ * (b ^ 2)⁻¹ = t⁻¹ * (a ^ 2)⁻¹ * t := by
    have := congrArg (fun x => t⁻¹ * (a ^ 2)⁻¹ * x * (a ^ 2)⁻¹ * (b ^ 2)⁻¹) c3
    simp only [mul_assoc, inv_mul_cancel_left, mul_inv_cancel, mul_one] at this
    simpa [mul_assoc] using this.symm
  rw [inv_inv]
  calc a ^ 2 * b ^ 2 * (a ^ 2)⁻¹ * (b ^ 2)⁻¹ = a ^ 2 * (b ^ 2 * (a ^ 2)⁻¹ * (b ^ 2)⁻¹) := by group
    _ = _ := by rw [c4]; group

/-- **Two carried meetings.** The bond is one meeting followed by the inverse of the same meeting, carried by the other. -/
theorem bond_two_meetings {a b : G} (h : a * b * a = b * a * b) :
    (a * b⁻¹) ^ 3 = ⁅a ^ 2, (across a b)⁻¹⁆ ∧
      (a * b⁻¹) ^ 3 = a ^ 2 * ((across a b)⁻¹ * (a ^ 2)⁻¹ * across a b) := by
  refine ⟨bond_between h, ?_⟩
  rw [bond_between h, commutatorElement_def, inv_inv]; simp only [mul_assoc]

/-- **The bond is the holonomy round one cell**, with one meeting along the bottom and the other up the side. -/
theorem bond_eq_cell {a b : G} (h : a * b * a = b * a * b) (i j : ℕ) :
    (a * b⁻¹) ^ 3 = GridStokes.cell (fun _ _ => a ^ 2) (fun _ _ => (across a b)⁻¹) i j := by
  rw [bond_between h, commutatorElement_def]; rfl

/-- **Stokes for `m` and `n` meetings.** The commutator of `m` meetings with `n` inverse meetings is the ordered product of
`m n` bonds, each carried to the corner. -/
theorem commutator_eq_surface (a b : G) (m n : ℕ) :
    ⁅a ^ m, b ^ n⁆ = GridStokes.surface (fun _ _ => a) (fun _ _ => b) m n := by
  have hr : ∀ j m, GridStokes.row (fun _ _ => a) j m = a ^ m := fun j m => by
    induction m with
    | zero => exact (pow_zero a).symm
    | succ m ih => rw [GridStokes.row, ih, pow_succ]
  have hc : ∀ i n, GridStokes.col (fun _ _ => b) i n = b ^ n := fun i n => by
    induction n with
    | zero => exact (pow_zero b).symm
    | succ n ih => rw [GridStokes.col, ih, pow_succ]
  rw [← GridStokes.boundary_eq_surface, GridStokes.boundary, hr, hr, hc, hc, commutatorElement_def]

/-- **Stokes for the bond**, both statements together: one cell, and the grid of `m` by `n` cells. -/
theorem bond_stokes {a b : G} (h : a * b * a = b * a * b) :
    (∀ i j : ℕ, (a * b⁻¹) ^ 3 = GridStokes.cell (fun _ _ => a ^ 2) (fun _ _ => (across a b)⁻¹) i j) ∧
      ∀ m n : ℕ, ⁅(a ^ 2) ^ m, (across a b)⁻¹ ^ n⁆ =
        GridStokes.surface (fun _ _ => a ^ 2) (fun _ _ => (across a b)⁻¹) m n :=
  ⟨bond_eq_cell h, commutator_eq_surface _ _⟩
end Braid

/-- **A commutator of two meetings is of second order.** If `s` and `t` are the meetings, the difference from no
interaction is the commutator of `s - 1` and `t - 1`, up to units. -/
theorem commutator_sub_one {A : Type*} [Ring A] (s t : Aˣ) :
    ((⁅s, t⁆ : Aˣ) : A) - 1 =
      ((s - 1 : A) * (t - 1) - (t - 1) * (s - 1)) * ((s⁻¹ * t⁻¹ : Aˣ) : A) := by
  have h : ((s - 1 : A) * (t - 1) - (t - 1) * (s - 1)) = s * t - t * s := by noncomm_ring
  have h1 : (t * s : A) * ((s⁻¹ * t⁻¹ : Aˣ) : A) = 1 := by
    rw [← Units.val_mul, ← Units.val_mul, ← mul_inv_rev, mul_inv_cancel, Units.val_one]
  rw [h, sub_mul, h1, commutatorElement_def]; push_cast; simp [mul_assoc]

section Blind
open CategoryTheory MonoidalCategory BraidedCategory _root_.MathlibExt _root_.MathlibExt.CategoricalTime
  _root_.MathlibExt.RibbonTrace
universe v u
variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]

/-- **A colourless particle feels no whole meeting.** `P` passes through the unit object. -/
theorem blind_left (n : ℤ) {X Y : C} (p : X ⟶ 𝟙_ C) (i : 𝟙_ C ⟶ X) (Q : Y ⟶ Y) :
    (meetingAut X Y ^ n).asIso.hom ≫ ((p ≫ i) ⊗ₘ Q) = (p ≫ i) ⊗ₘ Q := by
  have h1 : meetingAut (𝟙_ C) Y = 1 := by
    apply Aut.ext; apply Iso.ext; show meeting (𝟙_ C) Y = 𝟙 _
    simp [meeting, braiding_tensorUnit_right, braiding_tensorUnit_left]
  have e : (p ≫ i) ⊗ₘ Q = (p ⊗ₘ Q) ≫ (i ⊗ₘ 𝟙 Y) := by
    rw [tensorHom_comp_tensorHom, Category.comp_id]
  rw [e, ← Category.assoc, meetings_naturality, h1, one_zpow]
  exact congrArg (· ≫ _) (Category.comp_id _)

/-- **The pairing with a colourless particle is the product.** `⟨P | Q⟩` reads `tr Q · tr P`, for any number of meetings. -/
theorem blind_reading [RightRigidCategory C] [RibbonCategory C] (n : ℤ) {X Y : C} (p : X ⟶ 𝟙_ C) (i : 𝟙_ C ⟶ X)
    (Q : Y ⟶ Y) : trR (interaction n (p ≫ i) Q) = trR Q ≫ trR (p ≫ i) := by
  rw [reading_eq, blind_left, trR_tensor]

/-- **A colourless particle is blind to whole meetings**: the flow and its reading. -/
theorem colourless_blind [RightRigidCategory C] [RibbonCategory C] (n : ℤ) {X Y : C} (p : X ⟶ 𝟙_ C) (i : 𝟙_ C ⟶ X)
    (Q : Y ⟶ Y) : (meetingAut X Y ^ n).asIso.hom ≫ ((p ≫ i) ⊗ₘ Q) = (p ≫ i) ⊗ₘ Q ∧
      trR (interaction n (p ≫ i) Q) = trR Q ≫ trR (p ≫ i) :=
  ⟨blind_left n p i Q, blind_reading n p i Q⟩
end Blind

end QOU.BondCommutator
