/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.RingTheory.Int.Basic
import MathlibExt.InvariantTraceFieldFiveTwo
import MathlibExt.FiveTwoCubicRational
import MathlibExt.SquarefreeDiscriminant

/-!
# The shape field is the invariant trace field, all items

`shape_field_is_invariant_trace_field` states every item of `prop:shape-field-is-invariant-trace-field`. The last two items name the
number fields. For a root `r` in `R` of an irreducible polynomial over `ℚ`, the smallest subring that contains `r` and the inverses
of its elements is the image of the number field (`range_lift_eq`).
-/

set_option autoImplicit false

open Polynomial NumberField OneLoopTorsion InvariantTraceField

namespace MathlibExt.InvariantTraceField

variable {R : Type*} [CommRing R]

/-- The image of `ℚ[X]/(p)` under `X ↦ r` is the smallest subring that contains `r` and is closed under inverses. -/
theorem range_lift_eq [Nontrivial R] [Algebra ℚ R] (p : ℚ[X]) [Fact (Irreducible p)] {r : R} (hr : p.eval₂ (algebraMap ℚ R) r = 0) :
    (AdjoinRoot.lift (algebraMap ℚ R) r hr).range = invClosure {r} := by
  have hF : InvClosed (invClosure {r}) := invClosed_invClosure _
  refine le_antisymm ?_ (invClosure_le ?_ ?_)
  · rintro _ ⟨x, rfl⟩
    have hq : ∀ c : ℚ, algebraMap ℚ R c ∈ invClosure {r} := fun c => by
      have hu : IsUnit ((c.den : R)) := by
        have := (IsUnit.mk0 (c.den : ℚ) (by exact_mod_cast c.den_nz)).map (algebraMap ℚ R)
        rwa [map_natCast] at this
      refine hF.mem_of_mul (natCast_mem (invClosure {r}) c.den) hu ?_
      have h : algebraMap ℚ R c * (c.den : R) = (c.num : R) := by
        rw [← map_natCast (algebraMap ℚ R), ← map_mul, Rat.mul_den_eq_num, map_intCast]
      rw [h]
      exact intCast_mem _ _
    induction x using AdjoinRoot.induction_on with
    | ih f =>
      rw [AdjoinRoot.lift_mk, eval₂_eq_sum_range]
      have hrr : r ∈ invClosure {r} := subset_invClosure _ (Set.mem_singleton r)
      exact Subring.sum_mem _ fun i _ => Subring.mul_mem _ (hq (f.coeff i)) (Subring.pow_mem _ hrr i)
  · rintro _ ⟨x, rfl⟩ hu
    have hx : x ≠ 0 := by
      rintro rfl
      rw [map_zero] at hu
      exact not_isUnit_zero hu
    refine ⟨x⁻¹, ?_⟩
    refine ((Ring.eq_mul_inverse_iff_mul_eq _ _ _ hu).2 ?_).trans (one_mul _)
    rw [← map_mul, inv_mul_cancel₀ hx, map_one]
  · intro x hx
    rw [Set.mem_singleton_iff.1 hx]
    exact ⟨AdjoinRoot.root p, AdjoinRoot.lift_root hr⟩

/-- `X² + 3` is irreducible over `ℚ`. -/
theorem irreducible_sq_add_three : Irreducible (X ^ 2 + 3 : ℚ[X]) := by
  have hd : (X ^ 2 + 3 : ℚ[X]).natDegree = 2 := by compute_degree!
  rw [Polynomial.irreducible_iff_roots_eq_zero_of_degree_le_three (by rw [hd]) (by rw [hd]; norm_num)]
  refine Multiset.eq_zero_of_forall_notMem fun r hr => ?_
  rw [mem_roots', IsRoot.def] at hr
  have h : r ^ 2 + 3 = 0 := by simpa using hr.2
  nlinarith [sq_nonneg r]

/-- `X³ - 2X² + 3X - 1`, with the root `1 - u`. -/
noncomputable def cubic : ℤ[X] := X ^ 3 + C (-2) * X ^ 2 + C 3 * X + C (-1)

theorem map_cubic : cubic.map (Int.castRingHom ℚ) = FiveTwoCubicRational.fiveTwoCubic := by
  simp [cubic, FiveTwoCubicRational.fiveTwoCubic]; ring

instance : Fact (Irreducible (cubic.map (Int.castRingHom ℚ))) :=
  ⟨by rw [map_cubic]; exact FiveTwoCubicRational.irreducible_fiveTwoCubic⟩

/-- The field `ℚ[X]/(X³ - 2X² + 3X - 1)` has degree `3` and discriminant `-23`. -/
theorem cubic_field : Module.finrank ℚ (MathlibExt.SquarefreeDiscriminant.Fld cubic) = 3 ∧
    discr (MathlibExt.SquarefreeDiscriminant.Fld cubic) = -23 := by
  constructor
  · rw [(MathlibExt.SquarefreeDiscriminant.pb cubic).finrank, AdjoinRoot.powerBasis_dim, map_cubic,
      FiveTwoCubicRational.natDegree_fiveTwoCubic]
  · refine MathlibExt.SquarefreeDiscriminant.discr_eq_of_squarefree cubic (by unfold cubic; monicity!) ?_ ?_
    · rw [MathlibExt.SquarefreeDiscriminant.discr_cubic cubic (-2) 3 (-1) rfl]; norm_num
    · exact (Int.prime_iff_natAbs_prime.mpr (by decide : Nat.Prime 23) : Prime (-23 : ℤ)).squarefree

/-- If `2` is a unit, `w` and `2w - 1` generate the same subring closed under inverses. -/
theorem invClosure_two_mul_sub_one (h2 : IsUnit (2 : R)) (w : R) : invClosure {w} = invClosure {2 * w - 1} := by
  have two : ∀ F : Subring R, (2 : R) ∈ F := fun F => by simp
  refine le_antisymm (invClosure_le (invClosed_invClosure _) ?_) (invClosure_le (invClosed_invClosure _) ?_)
  · intro x hx
    rw [Set.mem_singleton_iff.1 hx]
    refine (invClosed_invClosure _).mem_of_mul (two _) h2 ?_
    rw [mul_comm w 2]
    have h := Subring.add_mem _ (subset_invClosure {2 * w - 1} (Set.mem_singleton _)) (Subring.one_mem _)
    rwa [sub_add_cancel] at h
  · intro x hx
    rw [Set.mem_singleton_iff.1 hx]
    exact Subring.sub_mem _ (Subring.mul_mem _ (two _) (subset_invClosure _ (Set.mem_singleton _))) (Subring.one_mem _)

/-- `u` and `1 - u` generate the same subring closed under inverses. -/
theorem invClosure_one_sub (u : R) : invClosure {u} = invClosure {1 - u} := by
  refine le_antisymm (invClosure_le (invClosed_invClosure _) ?_) (invClosure_le (invClosed_invClosure _) ?_)
  · intro x hx
    rw [Set.mem_singleton_iff.1 hx]
    have h := Subring.sub_mem _ (Subring.one_mem _) (subset_invClosure {1 - u} (Set.mem_singleton _))
    rwa [sub_sub_cancel] at h
  · intro x hx
    rw [Set.mem_singleton_iff.1 hx]
    exact Subring.sub_mem _ (Subring.one_mem _) (subset_invClosure _ (Set.mem_singleton _))

/-- **The shape field is the invariant trace field**, every item of `prop:shape-field-is-invariant-trace-field`, over a commutative
ring `R`. `invClosure s` is the smallest subring that contains `s` and the inverses of its elements that are units of `R`; over a
field it is the subfield generated by `s`. (1) Traces of `Γ⁽²⁾` lie in the field of the shapes if `Γ` keeps the set of vertices.
(2) Shapes lie in the trace field if the vertices are cusps. (3) So both fields agree, and two such triangulations have the same
shape field. (4) A triangulation from finitely or infinitely many tetrahedra and a set `S` of face pairings. (5) For the figure-eight
knot the field is generated by `w`, also by `2w - 1`, whose square is `-3`; if `R` contains `ℚ`, it is the image of `ℚ[X]/(X² + 3)`.
(6) For `5₂` it is generated by `u`; if `R` contains `ℚ`, it is the image of `ℚ[X]/(X³ - 2X² + 3X - 1)`, a cubic field of
discriminant `-23`. A ring homomorphism from a field to a nonzero ring is injective, so both images are copies of the field. -/
theorem shape_field_is_invariant_trace_field :
    (∀ {ι : Type*} [Nonempty ι] (T : Triangulation R ι) (Γ : Subgroup (SL2 R)),
      (T.Invariant Γ → ∀ g ∈ squares Γ, tr g ∈ invClosure (Set.range T.shape)) ∧
      ((∀ i m, IsCusp Γ (T.vert i m)) → ∀ i, T.shape i ∈ invClosure (tr '' (squares Γ : Set (SL2 R)))) ∧
      (T.Invariant Γ → (∀ i m, IsCusp Γ (T.vert i m)) →
        invClosure (Set.range T.shape) = invClosure (tr '' (squares Γ : Set (SL2 R))) ∧
        ∀ {κ : Type*} [Nonempty κ] (T' : Triangulation R κ), T'.Invariant Γ → (∀ i m, IsCusp Γ (T'.vert i m)) →
          invClosure (Set.range T.shape) = invClosure (Set.range T'.shape))) ∧
    (∀ {κ : Type*} [Nonempty κ] (B : κ → Fin 4 → R × R) (S : Set (SL2 R)), (∀ k i j, i ≠ j → IsUnit (area (B k i) (B k j))) →
      (∀ k k', Relation.ReflTransGen (fun k k' => Adjacent (B k) (B k')) k k') →
      (∀ s ∈ S, ∃ k k', Adjacent (B k) fun m => act s (B k' m)) →
      (∃ T : Triangulation R (Subgroup.closure S × κ), (∀ i m, T.vert i m = act i.1 (B i.2 m)) ∧ T.Invariant (Subgroup.closure S)) ∧
      ((∀ k m, IsCusp (Subgroup.closure S) (B k m)) → invClosure (Set.range fun k => crossRatio (B k 0) (B k 1) (B k 2) (B k 3)) =
        invClosure (tr '' (squares (Subgroup.closure S) : Set (SL2 R))))) ∧
    (IsUnit (2 : R) → ∀ w : R, w ^ 2 = w - 1 →
      invClosure (tr '' (squares (FigureEight.group w) : Set (SL2 R))) = invClosure {w} ∧
      (2 * w - 1) ^ 2 = -3 ∧ invClosure {w} = invClosure {2 * w - 1} ∧
      ∀ [Nontrivial R] [Algebra ℚ R], ∃ φ : AdjoinRoot (X ^ 2 + 3 : ℚ[X]) →+* R, φ (AdjoinRoot.root _) = 2 * w - 1 ∧
        Function.Injective φ ∧ φ.range = invClosure (tr '' (squares (FigureEight.group w) : Set (SL2 R)))) ∧
    (Irreducible (X ^ 2 + 3 : ℚ[X]) ∧ Module.finrank ℚ (MathlibExt.SquarefreeDiscriminant.Fld cubic) = 3 ∧
      discr (MathlibExt.SquarefreeDiscriminant.Fld cubic) = -23) ∧
    (IsUnit (2 : R) → ∀ u : R, u ^ 3 = u ^ 2 - 2 * u + 1 →
      invClosure (tr '' (squares (FigureEight.group (-u)) : Set (SL2 R))) = invClosure {u} ∧
      ∀ [Nontrivial R] [Algebra ℚ R], ∃ φ : MathlibExt.SquarefreeDiscriminant.Fld cubic →+* R, φ (AdjoinRoot.root _) = 1 - u ∧
        Function.Injective φ ∧ φ.range = invClosure (tr '' (squares (FigureEight.group (-u)) : Set (SL2 R)))) := by
  refine ⟨fun T Γ => ⟨fun h g hg => T.tr_mem_of_shapes h (invClosed_invClosure _)
      (fun i => subset_invClosure (Set.range T.shape) (Set.mem_range_self i)) g hg,
    fun h i => T.shape_mem_of_traces h (invClosed_invClosure _) 
      (fun _ hg => subset_invClosure (tr '' (squares Γ : Set (SL2 R))) (Set.mem_image_of_mem _ hg)) i,
    fun h1 h2 => ⟨T.shapeField_eq_traceField h1 h2, fun T' h1' h2' => T.shapeField_eq T' h1 h2 h1' h2'⟩⟩,
    fun B S hB hc hS => ⟨⟨Triangulation.ofPairings B S hB hc hS, fun _ _ => rfl, Triangulation.invariant_ofPairings⟩,
      shapeField_of_pairings B S hB hc hS⟩,
    fun h2 w hw => ⟨FigureEight.traceField_eq h2 hw, by linear_combination 4 * hw, invClosure_two_mul_sub_one h2 w, ?_⟩,
    ⟨irreducible_sq_add_three, cubic_field⟩, fun h2 u hu => ⟨FiveTwo.traceField_eq h2 hu, ?_⟩⟩
  · intro _ _
    haveI : Fact (Irreducible (X ^ 2 + 3 : ℚ[X])) := ⟨irreducible_sq_add_three⟩
    have hr : (X ^ 2 + 3 : ℚ[X]).eval₂ (algebraMap ℚ R) (2 * w - 1) = 0 := by
      simp only [eval₂_add, eval₂_pow, eval₂_X, eval₂_ofNat]
      linear_combination 4 * hw
    refine ⟨AdjoinRoot.lift (algebraMap ℚ R) _ hr, AdjoinRoot.lift_root hr, RingHom.injective _, ?_⟩
    rw [range_lift_eq _ hr, FigureEight.traceField_eq h2 hw]
    exact (invClosure_two_mul_sub_one h2 w).symm
  · intro _ _
    have hr : (cubic.map (Int.castRingHom ℚ)).eval₂ (algebraMap ℚ R) (1 - u) = 0 := by
      rw [map_cubic, FiveTwoCubicRational.fiveTwoCubic]
      simp only [eval₂_sub, eval₂_add, eval₂_mul, eval₂_pow, eval₂_X, eval₂_ofNat, eval₂_one]
      linear_combination (-1 : R) * hu
    refine ⟨AdjoinRoot.lift (algebraMap ℚ R) _ hr, AdjoinRoot.lift_root hr, RingHom.injective _, ?_⟩
    rw [range_lift_eq _ hr, FiveTwo.traceField_eq h2 hu]
    exact (invClosure_one_sub u).symm

end MathlibExt.InvariantTraceField
