import UGB.UnitalGroebner.NormalFormsRing

/-!
# Normal forms over a commutative ring (Proposition 3.1.5)

Let `k` be a commutative ring and `A` a `k`-algebra with a monomial basis `b : Basis ι k A`, `ι`
well ordered. For a submodule `I` of `A` let `O(I)` be the span of the basis elements that are the
leading monomial of no element of `I`.

* `disjoint_remainderModule`: `I ∩ O(I) = 0`, over every commutative ring.
* `isCompl_remainderModule_iff`: `A = I ⊕ O(I)` **if and only if** every leading monomial of `I`
  is the leading monomial of an element of `I` with leading coefficient `1` (`HasMonicLeads`).
* `quotientEquivRemainder_of_monic`: then `A / I ≅ O(I)`, a free module.
* `hasMonicLeads_of_isUnit`: the condition holds if every leading monomial of `I` is that of an
  element whose leading coefficient is a unit; in particular over a field
  (`hasMonicLeads_of_field`), which is Proposition 3.1.5 as printed.

The condition cannot be dropped: for `A = k` with basis `{1}`, `I = c k` satisfies it exactly when
`c = 0` or `c` is a unit (`hasMonicLeads_span_singleton_iff`), so it fails for `2ℤ ⊆ ℤ`.

-- Ref: [li2002] H. Li, Noncommutative Gröbner bases and filtered-graded transfer, LNM 1795,
-- 2.3 Thm. 3.1 (fields).
-- Ref: [leitner2005] F. C. Leitner, PhD thesis, U. Arizona 2005, Prop. 3.1.5.
-/

set_option autoImplicit false

namespace GroebnerShirshov.RingNormalForms

open UGB.UnitalGroebner.Defs UGB.UnitalGroebner.NormalFormsRing

noncomputable section

variable {k : Type*} [CommRing k] {A : Type*} [Ring A] [Algebra k A]
  {ι : Type*} [LinearOrder ι] (b : Module.Basis ι k A)

/-- Every leading monomial of `I` is the leading monomial of an element of `I` whose leading
coefficient is `1`. -/
def HasMonicLeads (I : Submodule k A) : Prop :=
  ∀ h ∈ I, ∀ i : ι, LM b h = i → ∃ m ∈ I, LM b m = i ∧ b.repr m i = 1

variable {b}

/-- It is enough that the leading coefficients are units. -/
theorem hasMonicLeads_of_isUnit {I : Submodule k A}
    (H : ∀ h ∈ I, ∀ i : ι, LM b h = i → ∃ m ∈ I, LM b m = i ∧ IsUnit (b.repr m i)) :
    HasMonicLeads b I := by
  intro h hh i hi
  obtain ⟨m, hm, hmi, μ, hμ⟩ := H h hh i hi
  refine ⟨((μ⁻¹ : kˣ) : k) • m, I.smul_mem _ hm, ?_, ?_⟩
  · have hs : (b.repr (((μ⁻¹ : kˣ) : k) • m)).support = (b.repr m).support := by
      ext j
      rw [Finsupp.mem_support_iff, Finsupp.mem_support_iff, map_smul, Finsupp.smul_apply,
        smul_eq_mul, Ne, Units.mul_right_eq_zero]
    simpa only [LM, hs] using hmi
  · rw [map_smul, Finsupp.smul_apply, smul_eq_mul, ← hμ, Units.inv_mul]

/-- Over a field the condition holds for every subspace. -/
theorem hasMonicLeads_of_field {F : Type*} [Field F] {A : Type*} [Ring A] [Algebra F A]
    {b : Module.Basis ι F A} (I : Submodule F A) : HasMonicLeads b I :=
  hasMonicLeads_of_isUnit fun h hh _ hi =>
    ⟨h, hh, hi, (Finsupp.mem_support_iff.mp (Finset.mem_of_max hi)).isUnit⟩

variable (b) [WellFoundedLT ι]

/-- `I ∩ O(I) = 0`, over every commutative ring. -/
theorem disjoint_remainderModule (I : Submodule k A) :
    Disjoint I (remainderModuleTilde b (I : Set A)) := by
  rw [Submodule.disjoint_def]
  intro x hxI hxO
  by_contra hx
  obtain ⟨i, hi⟩ := LM_coe_of_ne_zero b hx
  exact b.mem_span_image.mp hxO (mem_support_of_LM b hi) x hxI hi

/-- The division: if `I` has monic leading elements then `A = I + O(I)`. -/
theorem codisjoint_remainderModule {I : Submodule k A} (H : HasMonicLeads b I) :
    Codisjoint I (remainderModuleTilde b (I : Set A)) := by
  rw [codisjoint_iff, eq_top_iff]
  intro f _
  suffices key : ∀ a : WithBot ι, ∀ f : A, LM b f = a →
      f ∈ I ⊔ remainderModuleTilde b (I : Set A) from key _ f rfl
  intro a
  induction a using WellFoundedLT.induction with
  | _ a ih =>
    intro f hfa
    by_cases hf : f = 0
    · rw [hf]; exact zero_mem _
    obtain ⟨i, hi⟩ := LM_coe_of_ne_zero b hf
    subst hfa
    -- an element `m` of `I + O(I)` with leading monomial `i` and leading coefficient `1`
    obtain ⟨m, hm, hmi, hm1⟩ : ∃ m ∈ I ⊔ remainderModuleTilde b (I : Set A),
        LM b m = i ∧ b.repr m i = 1 := by
      by_cases hT : i ∈ tildeIndex b (I : Set A)
      · have : Nontrivial k := by
          refine ⟨b.repr f i, 0, Finsupp.mem_support_iff.mp (mem_support_of_LM b hi)⟩
        exact ⟨b i, Submodule.mem_sup_right (Submodule.subset_span ⟨i, hT, rfl⟩), LM_basis b i,
          by simp⟩
      · simp only [tildeIndex, Set.mem_setOf_eq, not_forall, not_not] at hT
        obtain ⟨h, hhI, hhi⟩ := hT
        obtain ⟨m, hm, hmi, hm1⟩ := H h hhI i hhi
        exact ⟨m, Submodule.mem_sup_left hm, hmi, hm1⟩
    have hlt := LM_sub_lt b hi hmi (b.repr f i) (by rw [hm1, mul_one])
    have h1 := ih _ (hi ▸ hlt) _ rfl
    rw [← sub_add_cancel f (b.repr f i • m)]
    exact add_mem h1 (Submodule.smul_mem _ _ hm)

/-- **Proposition 3.1.5 over a commutative ring.** `A = I ⊕ O(I)` if and only if every leading
monomial of `I` is the leading monomial of an element of `I` with leading coefficient `1`. -/
theorem isCompl_remainderModule_iff (I : Submodule k A) :
    IsCompl I (remainderModuleTilde b (I : Set A)) ↔ HasMonicLeads b I := by
  refine ⟨fun hC h hh i hi => ?_, fun H =>
    ⟨disjoint_remainderModule b I, codisjoint_remainderModule b H⟩⟩
  have hbi : b i ∈ I ⊔ remainderModuleTilde b (I : Set A) := by
    rw [hC.sup_eq_top]; exact Submodule.mem_top
  obtain ⟨m, hm, y, hy, hmy⟩ := Submodule.mem_sup.mp hbi
  -- `y` has no coefficient at `i`, because `i` is a leading monomial of `I`
  have hys := b.mem_span_image.mp hy
  have hyi : b.repr y i = 0 := by
    by_contra h0
    exact hys (Finsupp.mem_support_iff.mpr h0) h hh hi
  have hmc : ∀ j, b.repr m j = (Finsupp.single i (1 : k)) j - b.repr y j := by
    intro j
    rw [← b.repr_self, ← hmy, map_add, Finsupp.add_apply, add_sub_cancel_right]
  have hm1 : b.repr m i = 1 := by rw [hmc, hyi, sub_zero, Finsupp.single_eq_same]
  have h10 : (1 : k) ≠ 0 := fun h10 => Finsupp.mem_support_iff.mp (mem_support_of_LM b hi)
    (by rw [← mul_one (b.repr h i), h10, mul_zero])
  have hm0 : m ≠ 0 := by
    rintro rfl
    exact h10 (by rw [← hm1, map_zero, Finsupp.zero_apply])
  -- the leading monomial of `m` is `i`: any other one lies in the support of `y`
  obtain ⟨j, hj⟩ := LM_coe_of_ne_zero b hm0
  have hji : j = i := by
    by_contra hne
    have hj0 := Finsupp.mem_support_iff.mp (mem_support_of_LM b hj)
    rw [hmc, Finsupp.single_eq_of_ne hne, zero_sub, neg_ne_zero] at hj0
    exact hys (Finsupp.mem_support_iff.mpr hj0) m hm hj
  exact ⟨m, hm, hji ▸ hj, hm1⟩

/-- **Proposition 3.1.5 over a commutative ring**, second part: `A / I ≅ O(I)`. -/
def quotientEquivRemainder_of_monic {I : Submodule k A} (H : HasMonicLeads b I) :
    (A ⧸ I) ≃ₗ[k] remainderModuleTilde b (I : Set A) :=
  Submodule.quotientEquivOfIsCompl _ _ ((isCompl_remainderModule_iff b I).mpr H)

/-- Hence `A / I` is free. -/
theorem free_quotient_of_monic {I : Submodule k A} (H : HasMonicLeads b I) :
    Module.Free k (A ⧸ I) :=
  have := remainderModuleTilde_free b (I : Set A)
  Module.Free.of_equiv (quotientEquivRemainder_of_monic b H).symm

/-- **Proposition 3.1.5.** Over a field, `A = I ⊕ O(I)` and `A / I ≅ O(I)` for every subspace. -/
theorem proposition_3_1_5 {F : Type*} [Field F] {A : Type*} [Ring A] [Algebra F A]
    (b : Module.Basis ι F A) (I : Submodule F A) :
    IsCompl I (remainderModuleTilde b (I : Set A)) ∧
      Nonempty ((A ⧸ I) ≃ₗ[F] remainderModuleTilde b (I : Set A)) :=
  ⟨(isCompl_remainderModule_iff b I).mpr (hasMonicLeads_of_field I),
    ⟨quotientEquivRemainder_of_monic b (hasMonicLeads_of_field I)⟩⟩

/-- **The condition is needed.** In `A = k` with basis `{1}`, the ideal `c k` has monic leading
elements exactly when `c = 0` or `c` is a unit. -/
theorem hasMonicLeads_span_singleton_iff (c : k) :
    HasMonicLeads (Module.Basis.singleton Unit k) (Submodule.span k {c}) ↔ c = 0 ∨ IsUnit c := by
  constructor
  · intro H
    by_cases hc : c = 0
    · exact Or.inl hc
    have hLM : LM (Module.Basis.singleton Unit k) c = ((() : Unit) : WithBot Unit) := by
      obtain ⟨i, hi⟩ := LM_coe_of_ne_zero (Module.Basis.singleton Unit k) hc
      exact hi
    obtain ⟨m, hm, -, h1⟩ := H c (Submodule.mem_span_singleton_self c) () hLM
    obtain ⟨a, rfl⟩ := Submodule.mem_span_singleton.mp hm
    rw [Module.Basis.singleton_repr, smul_eq_mul] at h1
    exact Or.inr (isUnit_iff_exists_inv.mpr ⟨a, by rw [mul_comm, h1]⟩)
  · rintro (rfl | hc)
    · intro h hh i hi
      rw [Submodule.span_zero_singleton, Submodule.mem_bot] at hh
      rw [(LM_eq_bot_iff _ _).mpr hh] at hi
      exact absurd hi WithBot.bot_ne_coe
    · refine hasMonicLeads_of_isUnit fun h hh i hi =>
        ⟨c, Submodule.mem_span_singleton_self c, ?_, ?_⟩
      · have h0 : c ≠ 0 := by
          rintro rfl
          rw [Submodule.span_zero_singleton, Submodule.mem_bot] at hh
          rw [(LM_eq_bot_iff _ _).mpr hh] at hi
          exact WithBot.bot_ne_coe hi
        obtain ⟨j, hj⟩ := LM_coe_of_ne_zero (Module.Basis.singleton Unit k) h0
        exact hj
      · rw [Module.Basis.singleton_repr]; exact hc

end

end GroebnerShirshov.RingNormalForms
