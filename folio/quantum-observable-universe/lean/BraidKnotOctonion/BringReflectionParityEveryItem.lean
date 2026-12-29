/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.BringReflectionCochains
import BraidKnotOctonion.BringHarmonicTypesEveryItem
import QOU.Transcendental.BringsSurface.SurfaceFunctionField.BringConjugation

set_option autoImplicit false

/-!
# Reflection parity of the harmonics of Bring's surface

`bring_reflection_parity_every_item` is the statement of the content block `prop:bring-reflection-parity` for every module `E` with a linear
action of `S₅ × {1, -1}` over a commutative ring `R` in which `30` is a unit. The harmonics of an eigenvalue of the Laplacian are one such
module.

`M_r^ε` is the module of equivariant maps `W_r^ε → E`. Here `W_r`, `r = 0, …, 6`, are `[5], [1⁵], [4,1], [2,1³], [3,2], [2²,1], [3,1²]`,
and the
element `(1, -1)` acts on `W_r^ε` by `1` for `ε = 0` and by `-1` for `ε = 1`.
-/

namespace QOU.BraidKnotOctonion.BringReflection

open Equiv Equiv.Perm MathlibExt MathlibExt.IntegralSplitting QOU.BringRegularMap
open QOU.BringsSurface.BringMapChain (σ α)
open QOU.BraidKnotOctonion.S5Splitting QOU.BraidKnotOctonion.BringHarmonicCochains QOU.BraidKnotOctonion.BringHarmonicTypes
open QOU.Brings.ReflectionParity (T T_inverts_S T_fixes_A T_involutive T_unique)
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected
open QOU.BringsSurface.ChevalleyWeilS5 QOU.Brings.S5CharacterDerivation

universe u v

variable {R : Type u} [CommRing R] {E : Type v} [AddCommGroup E] [Module R E] (ρ : Representation R (Perm (Fin 5) × ℤˣ) E)

/-- An element of a one-dimensional type is multiplied by the character. -/
theorem one_dim_action {r : Fin 7 × Fin 2} (hd : splitting.d r.1 = 1) {v : Fin (splitting.signed.d r) →
    E} (hv : v ∈ splitting.signed.Mult ρ r)
    (g : Perm (Fin 5) × ℤˣ) (i : Fin (splitting.signed.d r)) : ρ g (v i) = (splitting.signed.chi r g : R) • v i := by
  haveI : Subsingleton (Fin (splitting.signed.d r)) := by
    change Subsingleton (Fin (splitting.d r.1)); rw [hd]; infer_instance
  rw [hv g i, Fintype.sum_subsingleton _ i]
  congr 2
  exact (Fintype.sum_subsingleton (fun i => splitting.signed.c r g i i) i).symm

theorem chi_signed (r : Fin 7) (ε : Fin 2) (g : Perm (Fin 5)) (s : ℤˣ) :
    splitting.signed.chi (r, ε) (g, s) = par ε s * QOU.Brings.S5CharacterDerivation.dchi r g := by
  rw [signed_chi, chi_eq]

theorem mirror_table : ∀ m : Fin 3, ∀ p : Fin 2 × Fin 2,
    par p.2 (-1) * QOU.Brings.S5CharacterDerivation.dchi (Fin.castLE (by decide) p.1) ((![T, S * T, A * T] : Fin 3 → Perm (Fin 5)) m) =
      (![![![1, -1], ![-1, 1]], ![![1, -1], ![1, -1]], ![![1, -1], ![1, -1]]] : Fin 3 → Fin 2 → Fin 2 → ℤ) m p.1 p.2 := by
  decide +kernel

/-- The rank of the invariants of `H × 1` and of `H × {1, -1}`. -/
theorem fixed_prod_equiv (h30 : IsUnit (30 : R)) (i : Fin 19) :
    Nonempty (fixed ρ ((SubgroupsS5.rep i).prod ⊥) ≃ₗ[R] ∀ r : Fin 7 × Fin 2, Fin (fixRank i r.1) → splitting.signed.Mult ρ r) ∧
    Nonempty (fixed ρ ((SubgroupsS5.rep i).prod ⊤) ≃ₗ[R] ∀ r : Fin 7 × Fin 2, Fin (if r.2 = 0 then fixRank i r.1 else 0) →
        splitting.signed.Mult ρ r) := by
  obtain ⟨-, u, hu⟩ := exists_inv_card₂ h30
  have key : ∀ (H : Subgroup (Perm (Fin 5) × ℤˣ)) (n : Fin 7 × Fin 2 → ℕ),
      (fun r => Module.finrank ℤ (splitting.signed.fixedInt H r)) = n →
      Nonempty (fixed ρ H ≃ₗ[R] ∀ r, Fin (n r) → splitting.signed.Mult ρ r) := by
    rintro H _ rfl; exact splitting.signed.fixed_equiv ρ H u hu
  constructor
  · exact key _ _ (funext fun ⟨r, ε⟩ => by rw [splitting.rank_prod_bot, rank_rep])
  · exact key _ _ (funext fun ⟨r, ε⟩ => by rw [splitting.rank_prod_top, rank_rep])

theorem fixed_prod_rank (h30 : IsUnit (30 : R)) [Nontrivial R] [∀ r, Module.Free R (splitting.signed.Mult ρ r)]
    [∀ r, Module.Finite R (splitting.signed.Mult ρ r)] (i : Fin 19) :
    Module.finrank R (fixed ρ ((SubgroupsS5.rep i).prod ⊥)) = ∑ r, fixRank i r *
      (Module.finrank R (splitting.signed.Mult ρ (r, 0)) + Module.finrank R (splitting.signed.Mult ρ (r, 1))) ∧
    Module.finrank R (fixed ρ ((SubgroupsS5.rep i).prod ⊤)) = ∑ r, fixRank i r * Module.finrank R (splitting.signed.Mult ρ (r, 0)) := by
  obtain ⟨⟨e⟩, ⟨e'⟩⟩ := fixed_prod_equiv ρ h30 i
  rw [e.finrank_eq, e'.finrank_eq, Module.finrank_pi_fintype, Module.finrank_pi_fintype, Fintype.sum_prod_type, Fintype.sum_prod_type]
  constructor
  · refine Finset.sum_congr rfl fun r _ => ?_
    rw [Fin.sum_univ_two, Module.finrank_pi_fintype, Module.finrank_pi_fintype]
    simp [mul_add]
  · refine Finset.sum_congr rfl fun r _ => ?_
    rw [Fin.sum_univ_two, Module.finrank_pi_fintype, Module.finrank_pi_fintype]
    simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, smul_eq_mul]
    simp

/-- **`prop:bring-reflection-parity`, every item**, for a module `E` with a linear action of `S₅ × {1, -1}` over a commutative ring `R` in
which `30` is a unit.
0. `T = (2 4)` is the only element with `T S T⁻¹ = S⁻¹`, `T A T⁻¹ = A` and `T² = 1`. The automorphisms of the Bring map, with those that
   reverse the orientation, are the group `S₅ × {1, -1}` of order `240`: `(g, 1)` is `x ↦ g x` and `(g, -1)` is `x ↦ g x T`. The conformal
   and anticonformal maps of a Riemann surface of Bring's curve to itself are the group `S₅ × ⟨c⟩` of order `240`, where `S₅` permutes the
   coordinates `F` of the curve and `c` conjugates them.
1. `c` fixes no vertex, edge or face of the map. The quotient has `15` vertices, `30` edges and `12` faces, so `χ = -3`; it is connected and
   not orientable. The conjugation of the curve has no fixed point.
2. The products of the reflections in two sides of the triangle are `S⁻¹`, `A` and `S A`. The types of rank one are `[5]^±` and `[1⁵]^±`,
and the
   table gives the sign of each reflection on them.
3. `E` is the direct sum of the modules `W_r^ε ⊗ M_r^ε`, and `M_r` for `S₅` is `M_r⁺ ⊕ M_r⁻`. Over a field the fourteen `W_r^ε` are
irreducible
   and every irreducible representation is isomorphic to exactly one of them. The harmonic `1`-cochains are `[2,1³]⁺ + [2,1³]⁻`, and the
   functions on the vertices are `[5]⁺ + [4,1]⁺ + [2,1³]⁻ + [3,2]⁺ + [2²,1]⁺ + [2²,1]⁻ + [3,1²]⁻`.
4. The numbers `m_r^±` are integer combinations of the ranks of the invariants of seven subgroups `H × 1` and of the seven subgroups
   `H × {1, -1}`. -/
theorem bring_reflection_parity_every_item (h30 : IsUnit (30 : R)) :
    ((T * S * T⁻¹ = S⁻¹ ∧ T * A * T⁻¹ = A ∧ T * T = 1 ∧ ∀ t : Perm (Fin 5), t * S * t⁻¹ = S⁻¹ → t * A * t⁻¹ = A → t * t = 1 → t = T) ∧
      (∀ f, f ∈ mapAut ↔ (f * σ = σ * f ∨ f * σ = σ⁻¹ * f) ∧ f * α = α * f) ∧
      (∃ Φ : Perm (Fin 5) × ℤˣ ≃* mapAut, ∀ g x, (Φ (g, 1)).1 x = g * x ∧ (Φ (g, -1)).1 x = g * x * T) ∧ Nat.card mapAut = 240 ∧
      ∀ X : CompactRiemannSurface, IsCurve X bringEqs →
        ∃ (F : X.X → X.X → Fin 5 → ℂ) (Φ : Perm (Fin 5) ≃* RiemannSurfaceField.biholo X.X) (c : Perm X.X),
          RiemannSurfaceField.IsEmbedding F ∧
          (∀ v : Fin 5 → ℂ, v ≠ 0 → ((∀ P ∈ bringEqs, MvPolynomial.eval v P = 0) ↔ ∃ x, ∃ a : ℂ, a ≠ 0 ∧ v = a • F x x)) ∧
          (∀ π p, ∃ a : ℂ, a ≠ 0 ∧ ∀ i, F (Φ π • p) (Φ π • p) (π i) = a * F p p i) ∧
          (∀ p, ∃ a : ℂ, a ≠ 0 ∧ ∀ i, F (c p) (c p) i = a * (starRingEnd ℂ) (F p p i)) ∧ RiemannSurfaceField.Antiholo c ∧ c * c = 1 ∧ (∀ p, c p ≠ p) ∧
          (∃ Ψ : Perm (Fin 5) × Subgroup.zpowers c ≃* RiemannSurfaceField.conformalGroup X.X, ∀ π γ p, (Ψ (π, γ)).1 p = Φ π • γ.1 p) ∧
          Nat.card (RiemannSurfaceField.conformalGroup X.X) = 240) ∧
    ((∀ x : Perm (Fin 5), (QuotientGroup.mk (x * T) : Perm (Fin 5) ⧸ Subgroup.zpowers S) ≠ QuotientGroup.mk x ∧
        (QuotientGroup.mk (x * T) : Perm (Fin 5) ⧸ Subgroup.zpowers A) ≠ QuotientGroup.mk x ∧
        (QuotientGroup.mk (x * T * A) : Perm (Fin 5) ⧸ Subgroup.zpowers QOU.BringsSurface.BringH1Standard.F) ≠ QuotientGroup.mk x) ∧
      (Nat.card (Perm (Fin 5) ⧸ Subgroup.closure {T, S * T}) = 15 ∧ Nat.card (Perm (Fin 5) ⧸ Subgroup.closure {T, A * T}) = 30 ∧
        Nat.card (Perm (Fin 5) ⧸ Subgroup.closure {S * T, A * T}) = 12 ∧ (15 : ℤ) - 30 + 12 = -3) ∧
      Subgroup.closure {T, S * T, A * T} = ⊤ ∧
      ¬ ∃ h : Perm (Fin 5) → ℤˣ, ∀ x, h (x * T) = -h x ∧ h (x * (S * T)) = -h x ∧ h (x * (A * T)) = -h x) ∧
    ((((T, -1) * (S * T, -1) : Perm (Fin 5) × ℤˣ) = (S⁻¹, 1) ∧ ((T, -1) * (A * T, -1) : Perm (Fin 5) × ℤˣ) = (A, 1) ∧
        ((S * T, -1) * (A * T, -1) : Perm (Fin 5) × ℤˣ) = (S * A, 1)) ∧
      (Perm.sign T = -1 ∧ Perm.sign (S * T) = 1 ∧ Perm.sign (A * T) = 1) ∧
      (∀ r : Fin 7, splitting.d r = 1 ↔ r = 0 ∨ r = 1) ∧
      (∀ r : Fin 7 × Fin 2, splitting.d r.1 = 1 → ∀ v ∈ splitting.signed.Mult ρ r, ∀ g i, ρ g (v i) =
          (splitting.signed.chi r g : R) • v i) ∧
      ∀ m : Fin 3, ∀ a ε : Fin 2, splitting.signed.chi (Fin.castLE (by decide) a, ε) ((![T, S * T, A * T] : Fin 3 → Perm (Fin 5)) m, -1) =
        (![![![1, -1], ![-1, 1]], ![![1, -1], ![1, -1]], ![![1, -1], ![1, -1]]] : Fin 3 → Fin 2 → Fin 2 → ℤ) m a ε) ∧
    ((∃ Φ : (∀ r, Fin (splitting.signed.d r) → splitting.signed.Mult ρ r) ≃ₗ[R] E,
        ∀ g x, Φ (fun r k => ∑ i, (splitting.signed.c r g k i : R) • x r i) = ρ g (Φ x)) ∧
      (∀ r, Nonempty ((splitting.signed.Mult ρ (r, 0) × splitting.signed.Mult ρ (r, 1)) ≃ₗ[R] splitting.Mult (res ρ) r)) ∧
      (IsField R → (∀ r, ∀ p : Submodule R (Fin (splitting.signed.d r) → R), (∀ g, ∀ v ∈ p, splitting.signed.std R r g v ∈ p) → p =
          ⊥ ∨ p = ⊤) ∧
        ((∃ a : E, a ≠ 0) → (∀ p : Submodule R E, (∀ g, ∀ v ∈ p, ρ g v ∈ p) → p = ⊥ ∨ p = ⊤) →
          ∃! r, ∃ e : (Fin (splitting.signed.d r) → R) ≃ₗ[R] E, ∀ g v, e (splitting.signed.std R r g v) = ρ g (e v))) ∧
      (IsUnit (210 : R) → ∀ r : Fin 7 × Fin 2, Nonempty (splitting.signed.Mult (harmRep₂ R) r ≃ₗ[R] (Fin (if r.1 = 3 then 1 else 0) → R))) ∧
      ∀ r : Fin 7 × Fin 2, Nonempty (splitting.signed.Mult (vertexRep₂ R) r ≃ₗ[R]
        (Fin ((![![1, 0], ![0, 0], ![1, 0], ![0, 1], ![1, 0], ![1, 1], ![0, 1]] : Fin 7 → Fin 2 → ℕ) r.1 r.2) → R))) ∧
    (Nontrivial R → (∀ r, Module.Free R (splitting.signed.Mult ρ r)) → (∀ r, Module.Finite R (splitting.signed.Mult ρ r)) →
      ∀ d d' : Fin 19 → ℤ, (∀ i, d i = Module.finrank R (fixed ρ ((SubgroupsS5.rep i).prod ⊥))) →
        (∀ i, d' i = Module.finrank R (fixed ρ ((SubgroupsS5.rep i).prod ⊤))) →
        ∀ ε : Fin 2, ∀ D : Fin 19 → ℤ, (∀ i, D i = if ε = 0 then d' i else d i - d' i) →
          (Module.finrank R (splitting.signed.Mult ρ (0, ε)) : ℤ) = D 18 ∧
          (Module.finrank R (splitting.signed.Mult ρ (1, ε)) : ℤ) = D 17 - D 18 ∧
          (Module.finrank R (splitting.signed.Mult ρ (2, ε)) : ℤ) = D 16 - D 18 ∧
          (Module.finrank R (splitting.signed.Mult ρ (4, ε)) : ℤ) = D 13 - D 16 ∧
          (Module.finrank R (splitting.signed.Mult ρ (5, ε)) : ℤ) = D 15 - D 18 ∧
          (Module.finrank R (splitting.signed.Mult ρ (3, ε)) : ℤ) = D 14 - D 16 - D 17 + D 18 ∧
          (Module.finrank R (splitting.signed.Mult ρ (6, ε)) : ℤ) = D 9 - D 13 - D 16 + D 18) := by
  obtain ⟨⟨w, hw⟩, u, hu⟩ := exists_inv_card₂ h30
  obtain ⟨⟨Φ, hΦ⟩, hcard⟩ := mapAut_equiv
  obtain ⟨q1, -, q2, q3, q4⟩ := quotient_by_c
  refine ⟨⟨⟨T_inverts_S, T_fixes_A, T_involutive, T_unique⟩, fun f => Iff.rfl, ⟨Φ, fun g x => ⟨hΦ g 1 x, hΦ g (-1) x⟩⟩, hcard, fun X hX =>
      ?_⟩,
    ⟨q1, q2, q3, q4⟩, ⟨⟨by decide +kernel, by decide +kernel, by decide +kernel⟩, by decide +kernel, ?_,
      fun r hr v hv g i => one_dim_action ρ hr hv g i, fun m a ε => (chi_signed _ _ _ _).trans (mirror_table m (a, ε))⟩,
    ⟨⟨splitting.signed.decomposition ρ u hu, splitting.signed.decomposition_equivariant ρ u hu⟩, fun r => ⟨splitting.multRes ρ w hw r⟩,
      fun hK => ⟨splitting.signed.std_simple hK u hu, splitting.signed.exists_std hK u hu (fun r => d_pos r.1) ρ⟩, harmonic_parity,
      vertex_parity h30⟩, fun _ _ _ d d' hd hd' ε D hD => ?_⟩
  · obtain ⟨F, Φ, c, f1, f2, f3, f4, h1, h2, h3, -, -, h4, -, h5⟩ := RiemannSurfaceField.bring_conjugation X hX
    exact ⟨F, Φ, c, f1, f2, f3, f4, h1, h2, h3, h4, h5⟩
  · intro r
    change rk (typ r) = 1 ↔ _
    revert r; decide
  · have hr := fun i => fixed_prod_rank ρ h30 i
    have k : ∀ i, D i = ∑ r, (fixRank i r : ℤ) * Module.finrank R (splitting.signed.Mult ρ (r, ε)) := fun i => by
      rw [hD, hd, hd', (hr i).1, (hr i).2]
      push_cast
      fin_cases ε
      · rfl
      · simp only [mul_add, Finset.sum_add_distrib]
        exact add_sub_cancel_left _ _
    have h9 := k 9; have h13 := k 13; have h14 := k 14; have h15 := k 15; have h16 := k 16; have h17 := k 17; have h18 := k 18
    simp [fixRank, Fin.sum_univ_seven] at h9 h13 h14 h15 h16 h17 h18
    omega

end QOU.BraidKnotOctonion.BringReflection
