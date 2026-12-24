import Leitner2005.RingTheory.GroebnerShirshov.BuchbergerCriterion

/-!
# The leading-monomial criterion without a hypothesis on products (Proposition 3.1.6)

Let `k` be a commutative ring and `A` a `k`-algebra with an admissible system `(b, <)`. Let `I` be
a two-sided ideal and `G ⊆ I` a unital subset. If the leading monomial of every nonzero `f ∈ I` is
divisible by the leading monomial of some `g ∈ G`, then `G` generates `I` and is a
Gröbner–Shirshov basis (`isGroebnerBasis_of_LM_divides`).

`GroebnerShirshov.isGroebnerBasis_iff_LM_divides_unital` has this under the extra hypothesis that no
product `b u * b i * b v` vanishes. That hypothesis serves the converse only. Here the products of
smaller monomials may vanish: `LM_mul_of_ne_zero` needs `b u * b i * b v ≠ 0` for the leading
monomial `i` alone.

-- Ref: [leitner2005] F. C. Leitner, PhD thesis, U. Arizona 2005, Prop. 3.1.6.
-/

set_option autoImplicit false

namespace GroebnerShirshov

open UGB.UnitalGroebner.Defs UGB.UnitalGroebner

variable {k : Type*} [CommRing k] {A : Type*} [Ring A] [Algebra k A]
  {ι : Type*} [LinearOrder ι] (b : Module.Basis ι k A)

/-- If the leading coefficient of `g` is a unit and `u · LM(g) · v ≠ 0`, then `u · g · v ≠ 0` and it
has the leading monomial of `u · LM(g) · v`. -/
theorem LM_mul_of_ne_zero (hord : IsMonomialOrdering b) {g : A} {i : ι} (hi : LM b g = i)
    (hu : IsUnit (b.repr g i)) (u v : ι) (hw : b u * b i * b v ≠ 0) :
    b u * g * b v ≠ 0 ∧ LM b (b u * g * b v) = LM b (b u * b i * b v) := by
  have : WellFoundedLT ι := ⟨hord.wf⟩
  have : Nontrivial k :=
    ⟨b.repr g i, 0, Finsupp.mem_support_iff.mp (NormalFormsRing.mem_support_of_LM b hi)⟩
  obtain ⟨μ, hμ⟩ := hu
  obtain ⟨m, hm⟩ := NormalFormsRing.LM_coe_of_ne_zero b hw
  -- the part of `g` below its leading term
  have hr : LM b (g - (μ : k) • b i) < i :=
    NormalFormsRing.LM_sub_lt b hi (NormalFormsRing.LM_basis b i) _ (by simp [hμ])
  have htail : LM b (b u * (g - (μ : k) • b i) * b v) < (m : WithBot ι) := by
    have hsum : b u * (g - (μ : k) • b i) * b v =
        ∑ j ∈ (b.repr (g - (μ : k) • b i)).support,
          b.repr (g - (μ : k) • b i) j • (b u * b j * b v) := by
      conv_lhs => rw [← b.linearCombination_repr (g - (μ : k) • b i),
        Finsupp.linearCombination_apply, Finsupp.sum, Finset.mul_sum, Finset.sum_mul]
      exact Finset.sum_congr rfl fun j _ => by rw [mul_smul_comm, smul_mul_assoc]
    rw [hsum]
    refine Buchberger.LM_sum_lt b _ _ fun j hj => ?_
    have hji : j < i := WithBot.coe_lt_coe.mp (lt_of_le_of_lt (Finset.le_max hj) hr)
    refine lt_of_le_of_lt (Finset.sup_mono (f := WithBot.some)
      (s₂ := (b.repr (b u * b j * b v)).support) ?_) ?_
    · intro l hl
      rw [Finsupp.mem_support_iff, map_smul, Finsupp.smul_apply, smul_eq_mul] at hl
      exact Finsupp.mem_support_iff.mpr (right_ne_zero_of_mul hl)
    · by_cases h0 : b u * b j * b v = 0
      · rw [h0, map_zero, Finsupp.support_zero, Finset.sup_empty]
        exact WithBot.bot_lt_coe m
      · exact hm ▸ hord.mono j i u v hji h0 hw
  have hhead : LM b ((μ : k) • (b u * b i * b v)) = (m : WithBot ι) := by
    rw [Buchberger.LM_smul_unit b μ, hm]
  have hsplit : b u * g * b v =
      (μ : k) • (b u * b i * b v) + b u * (g - (μ : k) • b i) * b v := by
    rw [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, add_sub_cancel]
  have hLM : LM b (b u * g * b v) = (m : WithBot ι) := by
    rw [hsplit]; exact (Buchberger.LM_add_of_LM_lt b hhead htail).1
  refine ⟨fun h0 => ?_, hLM.trans hm.symm⟩
  rw [(LM_eq_bot_iff b _).mpr h0] at hLM
  exact WithBot.bot_ne_coe hLM

/-- **Proposition 3.1.6, over any commutative ring and with no hypothesis on products.** If `G` is
unital, lies in the two-sided ideal `I`, and the leading monomial of every nonzero `f ∈ I` is
`LM(u · LM(g) · v)` for some `g ∈ G`, then `G` generates `I` and is a Gröbner–Shirshov basis. -/
theorem isGroebnerBasis_of_LM_divides (hord : IsMonomialOrdering b)
    (I : Submodule k A) (hI : ∀ x ∈ I, ∀ u v : ι, b u * x * b v ∈ I)
    (G : Set A) (hGI : G ⊆ I) (hU : IsUnital b G)
    (hLM : ∀ f ∈ I, f ≠ 0 → ∃ g ∈ G, ∃ i : ι,
      LM b g = (i : WithBot ι) ∧ ∃ u v : ι, LM b (b u * b i * b v) = LM b f) :
    idealOf b G = I ∧ IsGroebnerBasis b G := by
  have : WellFoundedLT ι := ⟨hord.wf⟩
  refine (isGroebnerBasis_iff_LM_of_unital b I hI G hGI hU).mpr fun f hf hf0 => ?_
  obtain ⟨g, hg, i, hi, u, v, huv⟩ := hLM f hf hf0
  have hw : b u * b i * b v ≠ 0 := by
    intro h0
    rw [(LM_eq_bot_iff b _).mpr h0] at huv
    exact hf0 ((LM_eq_bot_iff b f).mp huv.symm)
  have hLC : LC b g = b.repr g i := by simp [LC, hi]
  obtain ⟨h1, h2⟩ := LM_mul_of_ne_zero b hord hi (hLC ▸ (hU g hg).1) u v hw
  exact ⟨g, hg, u, v, h1, h2.trans huv⟩

/-- **Proposition 3.1.6 as printed**, over a field: a set `G ⊆ I` without `0` is unital. -/
theorem proposition_3_1_6 {F : Type*} [Field F] {A : Type*} [Ring A] [Algebra F A]
    (b : Module.Basis ι F A) (hord : IsMonomialOrdering b)
    (I : Submodule F A) (hI : ∀ x ∈ I, ∀ u v : ι, b u * x * b v ∈ I)
    (G : Set A) (hGI : G ⊆ I) (hG0 : ∀ g ∈ G, g ≠ 0)
    (hLM : ∀ f ∈ I, f ≠ 0 → ∃ g ∈ G, ∃ i : ι,
      LM b g = (i : WithBot ι) ∧ ∃ u v : ι, LM b (b u * b i * b v) = LM b f) :
    idealOf b G = I ∧ IsGroebnerBasis b G :=
  isGroebnerBasis_of_LM_divides b hord I hI G hGI
    (fun g hg => ⟨(LC_ne_zero b (hG0 g hg)).isUnit, fun _ _ h => (LC_ne_zero b h).isUnit⟩) hLM

end GroebnerShirshov
