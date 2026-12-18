import Mathlib.Algebra.Group.Hom.Defs
import Mathlib.Algebra.Group.Basic
import Mathlib.Tactic.Group

/-!
# Čech defect of local lifts along a central extension

The algebra behind `prop:quantum-characteristic-classes-exists` and
`prop:quantum-characteristic-classes-unique`. Along a surjection `π : G' → G`
with central kernel `𝓑`, local lifts `ξ_{ab}` of a cocycle `g_{ab}` have
defect `c_{abc} = ξ_{ab} ξ_{bc} ξ_{ac}⁻¹`, which lies in `𝓑`, is a 2-cocycle,
and changes by a coboundary when the lifts change. Groups only; no topology.
-/

namespace QOU

namespace QuantumCharClasses

variable {I G' G : Type*} [Group G'] [Group G] (π : G' →* G)

/-- The Čech defect `c_{abc} = ξ_{ab} ξ_{bc} ξ_{ac}⁻¹` of local lifts. -/
-- Ref: [leitner2026] lifting-and-descent/quantum-characteristic-classes-exists-proof.md
def defect (ξ : I → I → G') (a b c : I) : G' := ξ a b * ξ b c * (ξ a c)⁻¹

/-- The defect lies over `1`, i.e. in the band `𝓑 = ker π`. -/
-- Ref: [leitner2026] lifting-and-descent/quantum-characteristic-classes-exists-proof.md
theorem defect_mem_ker {g : I → I → G} (hg : ∀ a b c, g a b * g b c = g a c)
    (ξ : I → I → G') (hξ : ∀ a b, π (ξ a b) = g a b) (a b c : I) :
    π (defect ξ a b c) = 1 := by
  simp [defect, map_mul, map_inv, hξ, hg]

/-- With central band, the defect is a Čech 2-cocycle: `c_{abc} c_{acd} = c_{bcd} c_{abd}`. -/
-- Ref: [leitner2026] lifting-and-descent/quantum-characteristic-classes-exists-proof.md
theorem defect_cocycle {g : I → I → G} (hg : ∀ a b c, g a b * g b c = g a c)
    (hcent : ∀ x : G', π x = 1 → ∀ y : G', x * y = y * x)
    (ξ : I → I → G') (hξ : ∀ a b, π (ξ a b) = g a b) (a b c d : I) :
    defect ξ a b c * defect ξ a c d = defect ξ b c d * defect ξ a b d := by
  have e : ∀ x y z, ξ x y * ξ y z = defect ξ x y z * ξ x z := by
    intro x y z; simp [defect]
  have hc : ∀ x y z w, defect ξ x y z * w = w * defect ξ x y z := fun x y z w =>
    hcent _ (defect_mem_ker π hg ξ hξ x y z) w
  have h1 : ξ a b * ξ b c * ξ c d = defect ξ a b c * defect ξ a c d * ξ a d := by
    rw [e a b c, mul_assoc, e a c d, mul_assoc]
  have h2 : ξ a b * (ξ b c * ξ c d) = defect ξ b c d * defect ξ a b d * ξ a d := by
    rw [e b c d, ← mul_assoc, ← hc b c d (ξ a b), mul_assoc, e a b d, mul_assoc]
  have := h1.symm.trans ((mul_assoc _ _ _).trans h2)
  exact mul_right_cancel this

/-- Changing the lifts by a band-valued cochain `β` changes the defect by the
    coboundary `β_{ab} β_{bc} β_{ac}⁻¹`. -/
-- Ref: [leitner2026] lifting-and-descent/quantum-characteristic-classes-exists-proof.md
theorem defect_change_of_lift (hcent : ∀ x : G', π x = 1 → ∀ y : G', x * y = y * x)
    (ξ β : I → I → G') (hβ : ∀ a b, π (β a b) = 1) (a b c : I) :
    defect (fun x y => β x y * ξ x y) a b c
      = β a b * β b c * (β a c)⁻¹ * defect ξ a b c := by
  have hc : ∀ x y w, β x y * w = w * β x y := fun x y w => hcent _ (hβ x y) w
  have hci : ∀ x y w, (β x y)⁻¹ * w = w * (β x y)⁻¹ := fun x y w =>
    hcent _ (by rw [map_inv, hβ, inv_one]) w
  simp only [defect, mul_inv_rev]
  calc β a b * ξ a b * (β b c * ξ b c) * ((ξ a c)⁻¹ * (β a c)⁻¹)
      = β a b * (β b c * (ξ a b * ξ b c * (ξ a c)⁻¹)) * (β a c)⁻¹ := by
        rw [mul_assoc (β a b) (ξ a b), ← mul_assoc (ξ a b), ← hc b c (ξ a b)]
        simp only [mul_assoc]
    _ = β a b * β b c * (β a c)⁻¹ * (ξ a b * ξ b c * (ξ a c)⁻¹) := by
        rw [mul_assoc (β a b * β b c), hci a c]
        simp only [mul_assoc]

/-- **The defect class obstructs the lift.** For lifts `ξ` of `g`, the defect is the
    coboundary of a band-valued cochain exactly when some other lifts `ξ'` of `g` have
    trivial defect, i.e. glue to a cocycle upstairs. So the class of the defect in
    `H²` vanishes if and only if `g` lifts. -/
-- Ref: [leitner2026] lifting-and-descent/quantum-characteristic-classes-exists-proof.md
theorem defect_coboundary_iff_lift (hcent : ∀ x : G', π x = 1 → ∀ y : G', x * y = y * x)
    {g : I → I → G} (ξ : I → I → G') (hξ : ∀ a b, π (ξ a b) = g a b) :
    (∃ β : I → I → G', (∀ a b, π (β a b) = 1) ∧
        ∀ a b c, defect ξ a b c = β a b * β b c * (β a c)⁻¹) ↔
      ∃ ξ' : I → I → G', (∀ a b, π (ξ' a b) = g a b) ∧ ∀ a b c, defect ξ' a b c = 1 := by
  constructor
  · rintro ⟨β, hβ, hd⟩
    refine ⟨fun x y => (β x y)⁻¹ * ξ x y, fun a b => by simp [map_mul, map_inv, hβ, hξ],
      fun a b c => ?_⟩
    have hsplit : ξ = fun x y => β x y * ((β x y)⁻¹ * ξ x y) := by
      funext x y; group
    have h := defect_change_of_lift π hcent (fun x y => (β x y)⁻¹ * ξ x y) β hβ a b c
    rw [← hsplit, hd a b c] at h
    exact (mul_eq_left.mp h.symm)
  · rintro ⟨ξ', hξ', hd'⟩
    refine ⟨fun x y => ξ x y * (ξ' x y)⁻¹, fun a b => by simp [map_mul, map_inv, hξ, hξ'],
      fun a b c => ?_⟩
    have hsplit : ξ = fun x y => ξ x y * (ξ' x y)⁻¹ * ξ' x y := by
      funext x y; group
    have h := defect_change_of_lift π hcent ξ' (fun x y => ξ x y * (ξ' x y)⁻¹)
      (fun a b => by simp [map_mul, map_inv, hξ, hξ']) a b c
    rw [← hsplit, hd' a b c, mul_one] at h
    exact h

end QuantumCharClasses

end QOU
