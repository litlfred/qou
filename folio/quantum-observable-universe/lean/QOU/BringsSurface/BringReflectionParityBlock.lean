import QOU.BringsSurface.BringReflectionParity
import QOU.Core.BringMaassTypes

/-!
# Reflection parity of Bring's surface: the full symmetry group of the map, and the block

Owner ruling 2026-12-11 ("Formalise now"), block `prop:bring-reflection-parity`. The earlier
reference `hopf_trace_h1_reversing` is one line of the block. This module adds the statement the
block opens with, that the symmetry group of the Bring map is `S₅ × ⟨c⟩` of order `240`, and
collects the block as one theorem.

## The symmetry group of the map

Darts are `S₅`; the vertex rotation is `x ↦ x S` and the edge involution `x ↦ x A`. A map
automorphism is a dart permutation commuting with both; an orientation-reversing one sends
`x S ↦ f(x) S⁻¹` and keeps `x A ↦ f(x) A`.

* `commSubgroup`: the elements commuting past `f` form a subgroup; it contains `S` and `A`,
  which generate `S₅` (`closure_S_A`).
* `aut_eq_left_mul`: every automorphism is `x ↦ g x` with `g = f 1`.
* `antiAut_eq`: every orientation-reversing automorphism is `x ↦ g x T` with `g = f 1 · T`.
  The proof turns it into an automorphism by composing with the reflection `c : x ↦ x T`,
  using `T S T = S⁻¹` and `T A T = A`.
* `symmetry_group_card`: so there are exactly `120 + 120 = 240` symmetries, `S₅ × ⟨c⟩`, and `c`
  commutes with all of them.

That the isometry group of the hyperbolic surface `B` equals the symmetry group of its
`(2,4,5)` map (the triangle group is maximal) is cited [edge1978], as are the Hopf trace formula
and Hodge theory used for the reading of item 3.
-/

namespace QOU.Brings.ReflectionParityBlock

open Equiv QOU.BringRegularMap QOU.Brings.S5Char QOU.Brings.HarmonicTypes
  QOU.Brings.ReflectionParity

/-- An orientation-preserving automorphism of the Bring map. -/
def IsAut (f : Perm (Fin 5) → Perm (Fin 5)) : Prop :=
  ∀ x, f (x * S) = f x * S ∧ f (x * A) = f x * A

/-- An orientation-reversing automorphism of the Bring map. -/
def IsAntiAut (f : Perm (Fin 5) → Perm (Fin 5)) : Prop :=
  ∀ x, f (x * S) = f x * S⁻¹ ∧ f (x * A) = f x * A

/-- The elements `g` with `f (y g) = f y · g` for every dart `y` form a subgroup. -/
def commSubgroup (f : Perm (Fin 5) → Perm (Fin 5)) : Subgroup (Perm (Fin 5)) where
  carrier := {g | ∀ y, f (y * g) = f y * g}
  one_mem' := fun y => by simp
  mul_mem' := fun {g h} hg hh y => by
    show f (y * (g * h)) = f y * (g * h)
    rw [← mul_assoc, hh, hg, mul_assoc]
  inv_mem' := fun {g} hg y => by
    show f (y * g⁻¹) = f y * g⁻¹
    have := hg (y * g⁻¹)
    rw [inv_mul_cancel_right] at this
    rw [this, mul_inv_cancel_right]

/-- **Every automorphism of the map is a left multiplication.** The subgroup above contains the
generators `S` and `A`, so it is all of `S₅` (`closure_S_A`). -/
theorem aut_eq_left_mul {f : Perm (Fin 5) → Perm (Fin 5)} (hf : IsAut f) (x : Perm (Fin 5)) :
    f x = f 1 * x := by
  have hle : Subgroup.closure ({S, A} : Set (Perm (Fin 5))) ≤ commSubgroup f := by
    rw [Subgroup.closure_le]
    intro g hg
    rcases hg with rfl | rfl
    · exact fun y => (hf y).1
    · exact fun y => (hf y).2
  rw [closure_S_A] at hle
  have := hle (Subgroup.mem_top x) 1
  simpa using this

theorem left_mul_isAut (g : Perm (Fin 5)) : IsAut (g * ·) :=
  fun x => ⟨(mul_assoc g x S).symm, (mul_assoc g x A).symm⟩

theorem S_inv_T : S⁻¹ * T = T * S := by decide
theorem A_T : A * T = T * A := by decide
theorem T_T : T * T = 1 := by decide

/-- **Every orientation-reversing automorphism is `x ↦ g x T`.** -/
theorem antiAut_eq {f : Perm (Fin 5) → Perm (Fin 5)} (hf : IsAntiAut f) (x : Perm (Fin 5)) :
    f x = (f 1 * T) * x * T := by
  have hψ : IsAut (fun y => f y * T) := fun y => by
    refine ⟨?_, ?_⟩
    · show f (y * S) * T = f y * T * S
      rw [(hf y).1, mul_assoc, S_inv_T, ← mul_assoc]
    · show f (y * A) * T = f y * T * A
      rw [(hf y).2, mul_assoc, A_T, ← mul_assoc]
  have h := aut_eq_left_mul hψ x
  calc f x = f x * T * T := by rw [mul_assoc, T_T, mul_one]
    _ = (f 1 * T) * x * T := by rw [h]

theorem reflect_isAntiAut (g : Perm (Fin 5)) : IsAntiAut (fun x => g * x * T) := fun x => by
  refine ⟨?_, ?_⟩
  · show g * (x * S) * T = g * x * T * S⁻¹
    have : S * T = T * S⁻¹ := by decide
    rw [mul_assoc, mul_assoc, this, ← mul_assoc, ← mul_assoc]
  · show g * (x * A) * T = g * x * T * A
    rw [mul_assoc, mul_assoc, A_T, ← mul_assoc, ← mul_assoc]

/-- No map symmetry is both orientation-preserving and orientation-reversing. -/
theorem aut_antiAut_disjoint (g h : Perm (Fin 5)) : (fun x => g * x) ≠ fun x => h * x * T := by
  intro e
  have e1 := congrFun e 1
  have eS := congrFun e S
  simp only [mul_one] at e1 eS
  rw [e1] at eS
  have : S * T = T * S := mul_left_cancel (a := h) (by simp only [mul_assoc] at eS ⊢; exact eS.symm)
  exact absurd this (by decide)

/-- **The symmetry group of the Bring map has order `240`.** The automorphisms are the `120`
maps `x ↦ g x` and the reversing ones the `120` maps `x ↦ g x T`; both families are faithfully
indexed by `g`, and they are disjoint. -/
theorem symmetry_group_card :
    (∀ f, IsAut f ↔ ∃ g, f = (g * ·)) ∧ (∀ f, IsAntiAut f ↔ ∃ g, f = fun x => g * x * T) ∧
      Function.Injective (fun g : Perm (Fin 5) => ((g * ·) : Perm (Fin 5) → Perm (Fin 5))) ∧
      Function.Injective (fun g : Perm (Fin 5) => fun x : Perm (Fin 5) => g * x * T) ∧
      (∀ g h : Perm (Fin 5), (fun x => g * x) ≠ fun x => h * x * T) ∧
      Fintype.card (Perm (Fin 5)) + Fintype.card (Perm (Fin 5)) = 240 := by
  refine ⟨fun f => ⟨fun hf => ⟨f 1, funext (aut_eq_left_mul hf)⟩, ?_⟩,
    fun f => ⟨fun hf => ⟨f 1 * T, funext (antiAut_eq hf)⟩, ?_⟩, ?_, ?_, aut_antiAut_disjoint, ?_⟩
  · rintro ⟨g, rfl⟩; exact left_mul_isAut g
  · rintro ⟨g, rfl⟩; exact reflect_isAntiAut g
  · intro g h e; simpa using congrFun e 1
  · intro g h e
    have := congrFun e 1
    simpa using this
  · rw [Fintype.card_perm, Fintype.card_fin]; rfl

/-- `c : x ↦ x T` commutes with every orientation-preserving symmetry. -/
theorem c_central (g x : Perm (Fin 5)) : g * (x * T) = (g * x) * T := (mul_assoc g x T).symm

/-! ## The block -/

/-- **`prop:bring-reflection-parity`.** `T` is the unique element with `TST = S⁻¹`, `TAT = A`,
`T² = 1`; the symmetry group is `S₅ × ⟨c⟩` of order `240`; (1) `c` fixes no vertex, edge or face
and `B/c` has `χ = −3`, and the curve has no real point; (2) the three side reflections, their
products `S⁻¹, A, SA`, their parities, and the boundary conditions of the four one-dimensional
types; (3) `tr (g, c) | H¹ = 0` for every class, so `H¹ = [2,1³]⁺ ⊕ [2,1³]⁻`, the parity of the
vertex functions, and the fourteen-type expansion; (4) the fourteen multiplicities are integer
combinations of the fourteen quotient multiplicities. -/
theorem reflection_parity_block :
    (∀ t : Perm (Fin 5), t * S * t⁻¹ = S⁻¹ → t * A * t⁻¹ = A → t * t = 1 → t = T) ∧
    ((∀ f, IsAut f ↔ ∃ g, f = (g * ·)) ∧ (∀ f, IsAntiAut f ↔ ∃ g, f = fun x => g * x * T) ∧
      Fintype.card (Perm (Fin 5)) + Fintype.card (Perm (Fin 5)) = 240) ∧
    (T ∉ vStab ∧ (T ≠ 1 ∧ T ≠ A) ∧ T * A ∉ fStab ∧ ((30 / 2 : ℤ) - 60 / 2 + 24 / 2 = -3)) ∧
    (∀ x : Fin 5 → ℚ, x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2 + x 3 ^ 2 + x 4 ^ 2 = 0 → ∀ i, x i = 0) ∧
    (T * T = 1 ∧ (S * T) * (S * T) = 1 ∧ (A * T) * (A * T) = 1 ∧
      T * (S * T) = S⁻¹ ∧ T * (A * T) = A ∧ (S * T) * (A * T) = S * A) ∧
    (Perm.sign T = -1 ∧ Perm.sign (S * T) = 1 ∧ Perm.sign (A * T) = 1) ∧
    ((fun i => (1 : ℤ) + (-1) - (revC0 i - revC1 i + revC2 i)) = fun _ => 0) ∧
    ((List.finRange 7).map (fun r => inner revC0 (irr r)) = [120, 0, 120, -120, 120, 0, -120]) ∧
    (∀ (Λ : Type) (D : QOU.Transcendental.Brings.MaassTypes.ParitySpectrum Λ) (l : Λ),
      QOU.Brings.HarmonicTypes.recoveryMatrix.mulVec (D.nonorientableMult l) = D.plus l ∧
        QOU.Brings.HarmonicTypes.recoveryMatrix.mulVec
          (D.orientableMult l - D.nonorientableMult l) = D.minus l) :=
  ⟨T_unique, ⟨symmetry_group_card.1, symmetry_group_card.2.1, symmetry_group_card.2.2.2.2.2⟩,
    ⟨c_fixes_no_vertex, c_fixes_no_edge, c_fixes_no_face, quotient_by_c_euler⟩, no_real_points,
    triangle_reflections, triangle_parities, hopf_trace_h1_reversing, vertex_parity,
    fun _ D l => QOU.Transcendental.Brings.MaassTypes.parity_types_from_quotient_spectra D l⟩

end QOU.Brings.ReflectionParityBlock
