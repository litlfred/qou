import QOU.MathlibExt.WeilLowerBound.ChartTower

/-!
# The rational places of the projective line

Over a finite field `k` with `q` elements, the maximal ideals of `k[x]` with residue field `k`
are the `q` ideals `(x - c)`, and the ring of functions regular at `∞` has exactly one maximal
ideal, with residue field `k`. Together: `q + 1` rational places.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial

namespace RiemannRoch

variable (k : Type*) [Field k] [Fintype k]

attribute [local instance] Ideal.Quotient.field

/-- A maximal ideal has `q` residues exactly when its residue field is `k`. -/
theorem card_quot_eq_iff {A : Type*} [CommRing A] [Algebra k A] (P : Ideal A) [P.IsMaximal] :
    Nat.card (A ⧸ P) = Fintype.card k ↔ Function.Surjective (algebraMap k (A ⧸ P)) := by
  constructor
  · intro h
    haveI : Finite (A ⧸ P) := Nat.finite_of_card_ne_zero (by rw [h]; exact Fintype.card_ne_zero)
    letI := Fintype.ofFinite (A ⧸ P)
    refine GaloisCount.algebraMap_surjective_of_pow k fun x => ?_
    rw [← h, Nat.card_eq_fintype_card]
    exact FiniteField.pow_card x
  · intro h
    rw [← Nat.card_eq_fintype_card]
    exact (Nat.card_eq_of_bijective _ ⟨(algebraMap k (A ⧸ P)).injective, h⟩).symm

theorem isMaximal_span_X_sub_C (c : k) : (Ideal.span {X - C c} : Ideal k[X]).IsMaximal := by
  rw [← ker_evalRingHom]
  exact RingHom.ker_isMaximal_of_surjective _ fun a => ⟨C a, eval_C⟩

theorem span_X_sub_C_injective : Function.Injective fun c : k => (Ideal.span {X - C c} : Ideal k[X]) := by
  intro a b h
  have hb : X - C b ∈ RingHom.ker (evalRingHom a) := by
    rw [ker_evalRingHom]; rw [show Ideal.span {X - C a} = Ideal.span {X - C b} from h]
    exact Ideal.subset_span rfl
  rw [RingHom.mem_ker, coe_evalRingHom, eval_sub, eval_X, eval_C, sub_eq_zero] at hb
  exact hb

/-- The rational places of `k[x]`. -/
theorem isMaximal_card_iff (P : Ideal k[X]) :
    P.IsMaximal ∧ Nat.card (k[X] ⧸ P) = Fintype.card k ↔ ∃ c : k, Ideal.span {X - C c} = P := by
  constructor
  · rintro ⟨hP, hcard⟩
    obtain ⟨c, hc⟩ := (card_quot_eq_iff k P).1 hcard (Ideal.Quotient.mk P X)
    refine ⟨c, ((isMaximal_span_X_sub_C k c).eq_of_le hP.ne_top ?_)⟩
    rw [Ideal.span_le, Set.singleton_subset_iff, SetLike.mem_coe, ← Ideal.Quotient.eq_zero_iff_mem,
      map_sub, ← hc]
    change Ideal.Quotient.mk P (algebraMap k k[X] c) - _ = 0
    rw [Polynomial.algebraMap_apply, Algebra.algebraMap_self, RingHom.id_apply, sub_self]
  · rintro ⟨c, rfl⟩
    haveI := isMaximal_span_X_sub_C k c
    refine ⟨inferInstance, (card_quot_eq_iff k _).2 fun x => ?_⟩
    obtain ⟨p, rfl⟩ := Ideal.Quotient.mk_surjective x
    refine ⟨p.eval c, ?_⟩
    change Ideal.Quotient.mk _ (algebraMap k k[X] _) = _
    rw [Polynomial.algebraMap_apply, Ideal.Quotient.eq,
      ← ker_evalRingHom, RingHom.mem_ker, coe_evalRingHom, eval_sub, eval_C,
      Algebra.algebraMap_self, RingHom.id_apply, sub_self]

/-- The `q` rational places of `k[x]`, as a finset. -/
noncomputable def ratPlaces₁ : Finset (Ideal k[X]) :=
  Finset.univ.map ⟨fun c : k => Ideal.span {X - C c}, span_X_sub_C_injective k⟩

theorem mem_ratPlaces₁ (P : Ideal k[X]) :
    P ∈ ratPlaces₁ k ↔ P.IsMaximal ∧ Nat.card (k[X] ⧸ P) = Fintype.card k := by
  rw [isMaximal_card_iff, ratPlaces₁, Finset.mem_map]
  simp

theorem card_ratPlaces₁ : (ratPlaces₁ k).card = Fintype.card k := by
  rw [ratPlaces₁, Finset.card_map, Finset.card_univ]

/-- The one rational place at `∞`. -/
theorem mem_ratPlaces₂ (P : Ideal (RatFunc.inftyRing k)) :
    P ∈ ({IsLocalRing.maximalIdeal (RatFunc.inftyRing k)} : Finset _) ↔
      P.IsMaximal ∧ Nat.card (RatFunc.inftyRing k ⧸ P) = Fintype.card k := by
  rw [Finset.mem_singleton]
  constructor
  · rintro rfl
    refine ⟨inferInstance, (card_quot_eq_iff k _).2 fun x => ?_⟩
    obtain ⟨f, rfl⟩ := Ideal.Quotient.mk_surjective x
    have hne : IsLocalRing.maximalIdeal (RatFunc.inftyRing k) ≠ ⊥ :=
      IsDiscreteValuationRing.not_a_field _
    obtain ⟨c, hc⟩ := RatFunc.sub_algebraMap_mem _ hne f
    refine ⟨c, ?_⟩
    change Ideal.Quotient.mk _ (algebraMap k _ c) = _
    rw [Ideal.Quotient.eq]
    simpa using (IsLocalRing.maximalIdeal (RatFunc.inftyRing k)).neg_mem hc
  · rintro ⟨hP, -⟩
    exact IsLocalRing.eq_maximalIdeal hP

end RiemannRoch
