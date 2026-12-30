/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.BringHarmonicCochains
import MathlibExt.IntegralSplittingSimple
import QOU.Transcendental.BringsSurface.BringForms.QuotientGenus

set_option autoImplicit false

/-!
# Harmonics on Bring's surface by the representations of `S₅`

`bring_harmonic_types_every_item` is the statement of the content block `prop:bring-harmonic-types` for every module `E` with a linear
action of `S₅` over a commutative ring `R` in which `30` is a unit. The harmonics of an eigenvalue of the Laplacian are one such module.

`M_r` is the module of equivariant maps `W_r → E`, where `W_0, …, W_6` are `[5], [1⁵], [4,1], [2,1³], [3,2], [2²,1], [3,1²]`. If `R` is a
field, its dimension is the multiplicity `m_r`.
-/

namespace QOU.BraidKnotOctonion.BringHarmonicTypes

open Equiv Equiv.Perm MathlibExt MathlibExt.IntegralSplitting QOU.BringsSurface.BringH1Standard QOU.BraidKnotOctonion.S5Splitting
open QOU.BraidKnotOctonion.BringHarmonicCochains QOU.Brings.S5CharacterDerivation
open QOU.BringsSurface.ChevalleyWeilS5 QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected
open scoped Manifold ContDiff

universe u v

variable {R : Type u} [CommRing R] {E : Type v} [AddCommGroup E] [Module R E] (ρ : Representation R (Perm (Fin 5)) E)

theorem d_pos (r : Fin 7) : 0 < splitting.d r := by
  change 0 < rk (typ r)
  revert r; decide

theorem character_unique [CharZero R] (m m' : Fin 7 → ℕ)
    (h : ∀ g, ∑ r, (m r : R) * (dchi r g : R) = ∑ r, (m' r : R) * (dchi r g : R)) : m = m' := by
  have h1 : ∀ g, ∑ r, ((m r : ℤ) - m' r) * dchi r g = 0 := fun g => by
    apply Int.cast_injective (α := R)
    push_cast
    simp only [sub_mul, Finset.sum_sub_distrib]
    rw [h g, sub_self]
  funext s
  have h2 : ∑ g : Perm (Fin 5), dchi s g * ∑ r, ((m r : ℤ) - m' r) * dchi r g = 0 := by simp [h1]
  have h3 : ∑ g : Perm (Fin 5), dchi s g * ∑ r, ((m r : ℤ) - m' r) * dchi r g = ∑ r, ((m r : ℤ) - m' r) * gram s r := by
    simp only [Finset.mul_sum, gram]
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by ring
  rw [h3] at h2
  simp only [derived_orthonormal, mul_ite, mul_zero, Finset.sum_ite_eq, Finset.mem_univ, if_true] at h2
  omega

theorem conj_of_count {H K : Subgroup (Perm (Fin 5))} (h : ∀ r, SubgroupsS5.count H r = SubgroupsS5.count K r) :
    ∃ x : Perm (Fin 5), ∀ σ, σ ∈ H ↔ x * σ * x⁻¹ ∈ K := by
  obtain ⟨i, ⟨x, hx⟩, -⟩ := SubgroupsS5.existsUnique_conj_rep H
  obtain ⟨j, ⟨y, hy⟩, -⟩ := SubgroupsS5.existsUnique_conj_rep K
  have hij : i = j := SubgroupsS5.table_injective <| funext fun k => by
    rw [← SubgroupsS5.count_rep_types, ← SubgroupsS5.count_rep_types, SubgroupsS5.count_eq_of_conj hx, SubgroupsS5.count_eq_of_conj hy, h]
  subst hij
  refine ⟨y * x⁻¹, fun σ => ?_⟩
  have h1 := hx (x⁻¹ * σ * x)
  rw [show x * (x⁻¹ * σ * x) * x⁻¹ = σ by group] at h1
  rw [← h1, hy]
  rw [show y * (x⁻¹ * σ * x) * y⁻¹ = y * x⁻¹ * σ * (y * x⁻¹)⁻¹ by group]

theorem fixed_rank_eq (h30 : IsUnit (30 : R)) [Nontrivial R] [∀ r, Module.Free R (splitting.Mult ρ r)]
    [∀ r, Module.Finite R (splitting.Mult ρ r)] (i : Fin 19) :
    Module.finrank R (fixed ρ (SubgroupsS5.rep i)) = ∑ r, fixRank i r * Module.finrank R (splitting.Mult ρ r) := by
  obtain ⟨u, hu⟩ := exists_inv_card h30
  obtain ⟨e⟩ := splitting.fixed_equiv ρ (SubgroupsS5.rep i) u hu
  rw [e.finrank_eq, Module.finrank_pi_fintype]
  exact Finset.sum_congr rfl fun r _ => by rw [Module.finrank_pi_fintype, rank_rep]; simp

theorem std_fixed_eq_bot (h30 : IsUnit (30 : R)) {H : Subgroup (Perm (Fin 5))} {r : Fin 7}
    (h : Module.finrank ℤ (splitting.fixedInt H r) = 0) : fixed (splitting.std R r) H = ⊥ := by
  haveI := Fintype.ofFinite H
  obtain ⟨u, hu⟩ := exists_inv_card h30
  obtain ⟨m, hm⟩ : Fintype.card H ∣ Fintype.card (Perm (Fin 5)) := by
    rw [← Nat.card_eq_fintype_card, ← Nat.card_eq_fintype_card]; exact H.card_subgroup_dvd_card
  have hw : (u * m) * Fintype.card H = 1 := by rw [← hu, hm]; push_cast; ring
  obtain ⟨e⟩ := splitting.fixedTuple_equiv H (u * m) hw r R
  rw [h] at e
  rw [Submodule.eq_bot_iff]
  intro v hv
  have h1 : v ∈ splitting.fixedTuple R H r R := fun g hg k => congrFun (hv g hg) k
  have h2 : (⟨v, h1⟩ : splitting.fixedTuple R H r R) = 0 := e.injective (Subsingleton.elim _ _)
  exact congrArg Subtype.val h2

/-- **`prop:bring-harmonic-types`, every item**, for a module `E` with a linear action of `S₅` over a commutative ring `R` in which `30` is
a unit.
1. `E` is the direct sum of the modules `W_r ⊗ M_r`, and the `M_r` are unique. If `E` is finite, so are they. If they are free, the
   character of `E` is `∑ m_r χ_r`; in characteristic `0` the numbers `m_r` are determined by the character. Over a field each `W_r` is
   irreducible, and every irreducible representation is isomorphic to exactly one `W_r`.
2. For a subgroup `H` of class `i` the invariants `E^H` are the sum of the modules `M_r ^ fixRank i r`, and
   `|H| ∑ dim W_r · fixRank i r = 120`. The number `fixRank i 3` for `[2,1³]` is the genus of the quotient of Bring's curve by `H`.
3. The `m_r` are integer combinations of the ranks of the invariants of seven subgroups. The quotient by one of the seven has genus `1`, the
   others have genus `0`. Two subgroups with the same number of elements of each cycle type are conjugate.
4. The translates of `E^H` span `E` for `H = ⟨(0 1)(2 3)⟩` and for `H = C₃`, where the genus is `2`. For each class with a quotient of genus
   `0` or `1` there is a `W_r` without invariants.
5. The harmonic `1`-cochains of the Bring map are `2 [2,1³]`, and the functions on its vertices are
   `[5] + [4,1] + [2,1³] + [3,2] + 2 [2²,1] + [3,1²]`. -/
theorem bring_harmonic_types_every_item (h30 : IsUnit (30 : R)) :
    ((∃ Φ : (∀ r, Fin (splitting.d r) → splitting.Mult ρ r) ≃ₗ[R] E,
        ∀ g x, Φ (fun r k => ∑ i, (splitting.c r g k i : R) • x r i) = ρ g (Φ x)) ∧
      (∀ (N : Fin 7 → Type v) [∀ r, AddCommGroup (N r)] [∀ r, Module R (N r)] (Ψ : (∀ r, Fin (splitting.d r) → N r) ≃ₗ[R] E),
        (∀ g x, Ψ (fun r k => ∑ i, (splitting.c r g k i : R) • x r i) = ρ g (Ψ x)) → ∀ r, Nonempty (N r ≃ₗ[R] splitting.Mult ρ r)) ∧
      (Module.Finite R E → ∀ r, Module.Finite R (splitting.Mult ρ r)) ∧
      ((∀ r, Module.Free R (splitting.Mult ρ r)) → (∀ r, Module.Finite R (splitting.Mult ρ r)) →
        (∀ g, LinearMap.trace R E (ρ g) = ∑ r, (Module.finrank R (splitting.Mult ρ r) : R) * (dchi r g : R)) ∧
        (CharZero R → ∀ m : Fin 7 → ℕ, (∀ g, LinearMap.trace R E (ρ g) = ∑ r, (m r : R) * (dchi r g : R)) →
          ∀ r, m r = Module.finrank R (splitting.Mult ρ r))) ∧
      (IsField R → (∀ r, Module.Free R (splitting.Mult ρ r)) ∧
        (∀ r, ∀ p : Submodule R (Fin (splitting.d r) → R), (∀ g, ∀ v ∈ p, splitting.std R r g v ∈ p) → p = ⊥ ∨ p = ⊤) ∧
        ((∃ a : E, a ≠ 0) → (∀ p : Submodule R E, (∀ g, ∀ v ∈ p, ρ g v ∈ p) → p = ⊥ ∨ p = ⊤) →
          ∃! r, ∃ e : (Fin (splitting.d r) → R) ≃ₗ[R] E, ∀ g v, e (splitting.std R r g v) = ρ g (e v)))) ∧
    ((∀ (H : Subgroup (Perm (Fin 5))) (i : Fin 19) (x : Perm (Fin 5)), (∀ σ, σ ∈ SubgroupsS5.rep i ↔ x * σ * x⁻¹ ∈ H) →
        Nonempty (fixed ρ H ≃ₗ[R] ∀ r, Fin (fixRank i r) → splitting.Mult ρ r) ∧
        Nat.card H * ∑ r, splitting.d r * fixRank i r = 120) ∧
      (∀ H : Subgroup (Perm (Fin 5)), ∃! i : Fin 19, ∃ x : Perm (Fin 5), ∀ σ, σ ∈ SubgroupsS5.rep i ↔ x * σ * x⁻¹ ∈ H) ∧
      ∀ X : CompactRiemannSurface, IsCurve X bringEqs → ∃ Φ : Perm (Fin 5) ≃* RiemannSurfaceField.biholo X.X,
        ∀ (H : Subgroup (Perm (Fin 5))) (i : Fin 19) (x : Perm (Fin 5)), (∀ σ, σ ∈ SubgroupsS5.rep i ↔ x * σ * x⁻¹ ∈ H) →
          ∃ (Y : CompactRiemannSurface) (q : X.X → Y.X), MDifferentiable 𝓘(ℂ) 𝓘(ℂ) q ∧ Function.Surjective q ∧
            (∀ p p', q p = q p' ↔ ∃ π ∈ H, Φ π • p' = p) ∧ genus Y = fixRank i 3) ∧
    ((Nontrivial R → (∀ r, Module.Free R (splitting.Mult ρ r)) → (∀ r, Module.Finite R (splitting.Mult ρ r)) →
        ∀ d : Fin 19 → ℤ, (∀ i, d i = Module.finrank R (fixed ρ (SubgroupsS5.rep i))) →
          (Module.finrank R (splitting.Mult ρ 0) : ℤ) = d 18 ∧ (Module.finrank R (splitting.Mult ρ 1) : ℤ) = d 17 - d 18 ∧
          (Module.finrank R (splitting.Mult ρ 2) : ℤ) = d 16 - d 18 ∧ (Module.finrank R (splitting.Mult ρ 4) : ℤ) = d 13 - d 16 ∧
          (Module.finrank R (splitting.Mult ρ 5) : ℤ) = d 15 - d 18 ∧
          (Module.finrank R (splitting.Mult ρ 3) : ℤ) = d 14 - d 16 - d 17 + d 18 ∧
          (Module.finrank R (splitting.Mult ρ 6) : ℤ) = d 9 - d 13 - d 16 + d 18) ∧
      ([9, 13, 14, 15, 16, 17, 18].map fun i : Fin 19 => fixRank i 3) = [0, 0, 1, 0, 0, 0, 0] ∧ Function.Injective fixRank ∧
      ∀ H K : Subgroup (Perm (Fin 5)), (∀ r, SubgroupsS5.count H r = SubgroupsS5.count K r) →
        ∃ x : Perm (Fin 5), ∀ σ, σ ∈ H ↔ x * σ * x⁻¹ ∈ K) ∧
    ((∀ i : Fin 19, i = 1 ∨ i = 3 → fixRank i 3 = 2 ∧
        Submodule.span R {a : E | ∃ g, ∃ b ∈ fixed ρ (SubgroupsS5.rep i), ρ g b = a} = ⊤) ∧
      ∀ i : Fin 19, fixRank i 3 ≤ 1 → ∃ r, fixed (splitting.std R r) (SubgroupsS5.rep i) = ⊥) ∧
    (IsUnit (210 : R) → ∀ r, Nonempty (splitting.Mult (harmRep (R := R)) r ≃ₗ[R] (Fin ((![0, 0, 0, 2, 0, 0, 0] : Fin 7 → ℕ) r) → R))) ∧
    ∀ r, Nonempty (splitting.Mult (vertexRep (R := R)) r ≃ₗ[R] (Fin ((![1, 0, 1, 1, 1, 2, 1] : Fin 7 → ℕ) r) → R)) := by
  obtain ⟨u, hu⟩ := exists_inv_card h30
  have hc : ∀ r g, (splitting.chi r g : R) = (dchi r g : R) := fun r g => by rw [chi_eq]
  refine ⟨⟨⟨splitting.decomposition ρ u hu, splitting.decomposition_equivariant ρ u hu⟩, fun N _ _ Ψ hΨ r =>
      splitting.mult_model ρ u hu Ψ hΨ r (d_pos r), fun _ r => splitting.mult_finite ρ u hu (d_pos r), fun _ _ => ?_, fun hK => ⟨?_,
          splitting.std_simple hK u hu,
      splitting.exists_std hK u hu d_pos ρ⟩⟩, ⟨fun H i x hx => ⟨?_, ?_⟩, SubgroupsS5.existsUnique_conj_rep, fun X hX => ?_⟩,
    ⟨fun _ _ _ d hd => ?_, by decide, fixRank_injective, fun H K => conj_of_count⟩, ⟨fun i hi => ⟨?_, ?_⟩, fun i hi => ?_⟩,
    harmonic_types, vertex_types h30⟩
  · have h1 : ∀ g, LinearMap.trace R E (ρ g) = ∑ r, (Module.finrank R (splitting.Mult ρ r) : R) * (dchi r g : R) := fun g => by
      rw [splitting.trace_eq ρ u hu g]; simp only [hc]
    exact ⟨h1, fun _ m hm r => congrFun (character_unique m _ fun g => (hm g).symm.trans (h1 g)) r⟩
  · letI := hK.toField
    exact fun r => Module.Free.of_divisionRing R _
  · have key : ∀ n : Fin 7 → ℕ, (fun r => Module.finrank ℤ (splitting.fixedInt H r)) = n →
        Nonempty (fixed ρ H ≃ₗ[R] ∀ r, Fin (n r) → splitting.Mult ρ r) := by
      rintro _ rfl; exact splitting.fixed_equiv ρ H u hu
    exact key _ (funext (rank_table hx))
  · rw [← SubgroupsS5.card_eq_of_conj hx, SubgroupsS5.card_rep]
    exact fixRank_index i
  · obtain ⟨-, Φ, -, -, h1⟩ := RiemannSurfaceField.bring_quotient_genus X hX
    refine ⟨Φ, fun H i x hx => ?_⟩
    haveI := Fintype.ofFinite H
    obtain ⟨Y, q, a1, a2, a3, -, a4⟩ := h1 H
    exact ⟨Y, q, a1, a2, a3, by rw [a4 i x hx, fixRank_genus]⟩
  · simp only [fixed_rank_eq ρ h30] at hd
    have h9 := hd 9; have h13 := hd 13; have h14 := hd 14; have h15 := hd 15; have h16 := hd 16; have h17 := hd 17; have h18 := hd 18
    simp [fixRank, Fin.sum_univ_seven] at h9 h13 h14 h15 h16 h17 h18
    omega
  · rcases hi with rfl | rfl <;> decide
  · refine splitting.span_translates ρ (SubgroupsS5.rep i) u hu fun r _ h => ?_
    have h1 := rank_rep i r
    rw [h, finrank_bot] at h1
    rcases hi with rfl | rfl
    · exact fixRank_zero.2.1 r h1.symm
    · exact fixRank_zero.2.2.1 r h1.symm
  · rw [fixRank_genus] at hi
    obtain ⟨r, hr⟩ := fixRank_zero.1 i hi
    exact ⟨r, std_fixed_eq_bot h30 (by rw [rank_rep, hr])⟩

end QOU.BraidKnotOctonion.BringHarmonicTypes
