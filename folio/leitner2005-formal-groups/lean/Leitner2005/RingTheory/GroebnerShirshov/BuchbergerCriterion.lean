import UGB.UnitalGroebner.NormalFormsRing
import UGB.UnitalGroebner.Errata
import Leitner2005.RingTheory.GroebnerShirshov.FieldNormalForms

set_option autoImplicit false

/-!
# Buchberger's Criterion and Leading-Monomial Gröbner–Shirshov Criterion Over a Commutative Ring

Ring-first formalisations of **Theorem 3.1.3** (`thm:buchberger-criterion`, Leitner–Pawloski 2004
§2 Theorem 8; bean `qou-2scr`) and **Proposition 3.1.6** (`prop:field-gs-criterion`, Li 2002 Ch. 2
§2.4 Prop. 4.2; bean `qou-abi9`) in the full generality of an arbitrary `k`-algebra `A` free as a
`k`-module on a well-ordered monomial basis `b : Module.Basis ι k A`:

1. **`HasZeroDivisionRemainder` & `buchberger_criterion_of_lt_compat` / `buchberger_criterion_unital`
   (`thm:buchberger-criterion`):**
   Over **any commutative ring `k`**, for any `k`-algebra `A` with monomial basis `b` and unital
   generating set `G ⊆ A` (`IsUnital b G`, Def. 5.2 / Thesis 3.1.1.8) under an admissible monomial
   ordering (`IsMonomialOrdering b`, Def. 3.4 / Thesis 3.1.1.4–3.1.1.5, with non-vanishing basis
   products `b u * b i * b v ≠ 0`, or directly under leading-term multiplication compatibility
   `LT(u · LT(g) · v) = LT(u · g · v)`), `G` is a Gröbner–Shirshov basis of `I = (G)` (`IsGroebnerBasis b G`,
   Def. 5.1 / Thesis 3.1.1.7) **if and only if** every constructible S-polynomial (`SPolyConstructible`,
   Def. 5.3 / Thesis 3.1.1.9) about pairs in `G` has zero remainder under the division algorithm
   (`HasZeroDivisionRemainder b G`).

2. **`isGroebnerBasis_of_LM_unital`, `isGroebnerBasis_iff_LM_divides_unital`, &
   `isGroebnerBasis_iff_LM_divides_field` (`prop:field-gs-criterion`):**
   Lifts Proposition 3.1.6 from fields to **any commutative ring `k`** for unital `G ⊆ I`, and
   proves the exact equivalence stated directly in terms of the generator leading monomials
   `LM(g)` (`(LM(g) | g ∈ G) = (LM(f) | f ∈ I)`), specialising immediately to fields whenever
   `0 ∉ G`.

-- Ref: [leitnerpawloski2004] F. Leitner, R. Pawloski, arXiv:math/0409565v2, §2, Thm. 8.
-- Ref: [li2002] H. Li, Noncommutative Gröbner bases and filtered-graded transfer, LNM 1795, §2.4, Prop. 4.2.
-- Ref: [leitner2005] F. C. Leitner, PhD thesis, U. Arizona 2005, Thm. 3.1.3, Prop. 3.1.6.
-/

namespace GroebnerShirshov

open UGB.UnitalGroebner.Defs

noncomputable section

/-- Zero remainder in the Leitner–Pawloski Theorem 1 division algorithm (`f = ∑ λₖ uₖ gₖ vₖ + r`
with normal-word remainder `r = 0` and `LM(uₖ gₖ vₖ) ≤ LM(f)` on every nonzero summand). -/
def HasZeroDivisionRemainder {k : Type*} [CommRing k] {A : Type*} [Ring A] [Algebra k A]
    {ι : Type*} [LinearOrder ι] (b : Module.Basis ι k A) (G : Set A) (f : A) : Prop :=
  ∃ (K : Finset (A × ι × ι)) (l : A × ι × ι → k),
    (∀ x ∈ K, x.1 ∈ G) ∧
    f = ∑ x ∈ K, l x • (b x.2.1 * x.1 * b x.2.2) ∧
    ∀ x ∈ K, b x.2.1 * x.1 * b x.2.2 ≠ 0 → LM b (b x.2.1 * x.1 * b x.2.2) ≤ LM b f

namespace Buchberger

open UGB.UnitalGroebner

section RingHelpers

set_option linter.unusedSectionVars false

variable {k : Type*} [CommRing k] {A : Type*} [Ring A] [Algebra k A]
  {ι : Type*} [LinearOrder ι] [WellFoundedLT ι] (b : Module.Basis ι k A)

lemma hasZeroDivisionRemainder_iff_mem_lowSpan (G : Set A) (f : A) :
    HasZeroDivisionRemainder b G f ↔ f ∈ NormalFormsRing.lowSpan b G (LM b f) := by
  constructor
  · rintro ⟨K, l, hK, rfl, hle⟩
    refine Submodule.sum_mem _ fun x hx => ?_
    by_cases h0 : b x.2.1 * x.1 * b x.2.2 = 0
    · rw [h0, smul_zero]; exact zero_mem _
    · refine Submodule.smul_mem _ (l x) (Submodule.subset_span ?_)
      exact ⟨x, ⟨hK x hx, fun hne => hle x hx hne⟩, rfl⟩
  · intro hf
    obtain ⟨l, hl, hsum⟩ := (Finsupp.mem_span_image_iff_linearCombination k).mp hf
    refine ⟨l.support, l, fun x hx => (hl hx).1, ?_, fun x hx => (hl hx).2⟩
    rw [← hsum, Finsupp.linearCombination_apply, Finsupp.sum]
    rfl

lemma exists_lowSpan_of_mem_idealOf (G : Set A) {h : A} (hh : h ∈ idealOf b G) :
    ∃ a : WithBot ι, h ∈ NormalFormsRing.lowSpan b G a := by
  refine Submodule.span_induction
    (p := fun x _ => ∃ a : WithBot ι, x ∈ NormalFormsRing.lowSpan b G a)
    (fun x hx => ?_) ⟨⊥, zero_mem _⟩
    (fun x y _ _ ⟨a₁, hx⟩ ⟨a₂, hy⟩ => ?_)
    (fun r x _ ⟨a, hx⟩ => ⟨a, Submodule.smul_mem _ r hx⟩) hh
  · rcases hx with ⟨g, hg, u, v, rfl⟩
    refine ⟨LM b (b u * g * b v), Submodule.subset_span ?_⟩
    exact ⟨(g, u, v), ⟨hg, fun _ => le_rfl⟩, rfl⟩
  · refine ⟨max a₁ a₂, add_mem
      (NormalFormsRing.lowSpan_mono b G (le_max_left a₁ a₂) hx)
      (NormalFormsRing.lowSpan_mono b G (le_max_right a₁ a₂) hy)⟩

lemma support_smul_unit {w : A} (u : kˣ) :
    (b.repr ((u : k) • w)).support = (b.repr w).support := by
  ext m
  simp only [Finsupp.mem_support_iff, map_smul, Finsupp.smul_apply, smul_eq_mul, Ne]
  exact ⟨fun h hm => h (by rw [hm, mul_zero]),
    fun h hm => h ((Units.mul_right_eq_zero u).mp hm)⟩

lemma LM_smul_unit {w : A} (u : kˣ) :
    LM b ((u : k) • w) = LM b w := by
  simp only [LM, support_smul_unit b u]

lemma LT_smul_unit {w : A} (u : kˣ) :
    Defs.LT b ((u : k) • w) = (u : k) • Defs.LT b w := by
  unfold Defs.LT
  rw [LM_smul_unit b u]
  cases LM b w using WithBot.recBotCoe with
  | bot => simp
  | coe m => simp [map_smul, mul_smul]

lemma LM_add_of_LM_lt {x y : A} {m : ι} (hx : LM b x = (m : WithBot ι))
    (hy : LM b y < (m : WithBot ι)) :
    LM b (x + y) = (m : WithBot ι) ∧ b.repr (x + y) m = b.repr x m := by
  have hym0 : b.repr y m = 0 := NormalFormsRing.repr_eq_zero_of_LM_lt b hy
  have hxm0 : b.repr x m ≠ 0 :=
    Finsupp.mem_support_iff.mp (NormalFormsRing.mem_support_of_LM b hx)
  have hrep : b.repr (x + y) m = b.repr x m := by
    rw [map_add, Finsupp.add_apply, hym0, add_zero]
  have hmem : m ∈ (b.repr (x + y)).support :=
    Finsupp.mem_support_iff.mpr (hrep ▸ hxm0)
  have hle : ∀ j ∈ (b.repr (x + y)).support, j ≤ m := by
    intro j hj
    rw [Finsupp.mem_support_iff, map_add, Finsupp.add_apply] at hj
    by_cases hxj : b.repr x j = 0
    · have hyj : b.repr y j ≠ 0 := fun h0 => hj (by rw [hxj, h0, add_zero])
      have h1 : (j : WithBot ι) ≤ LM b y := Finset.le_max (Finsupp.mem_support_iff.mpr hyj)
      exact le_of_lt (WithBot.coe_lt_coe.mp (lt_of_le_of_lt h1 hy))
    · exact NormalFormsRing.le_of_mem_support b hx (Finsupp.mem_support_iff.mpr hxj)
  refine ⟨le_antisymm ?_ (Finset.le_max hmem), hrep⟩
  change (b.repr (x + y)).support.max ≤ (m : WithBot ι)
  exact Finset.sup_le fun j hj => WithBot.coe_le_coe.mpr (hle j hj)

lemma LM_sum_lt {ιS : Type*} (s : Finset ιS) (f : ιS → A) {m : ι}
    (h : ∀ x ∈ s, LM b (f x) < (m : WithBot ι)) :
    LM b (∑ x ∈ s, f x) < (m : WithBot ι) := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    rw [Finset.sum_empty, (LM_eq_bot_iff b 0).mpr rfl]
    exact WithBot.bot_lt_coe m
  | @insert a s ha ih =>
    rw [Finset.sum_insert ha]
    have ha_lt : LM b (f a) < (m : WithBot ι) := h a (Finset.mem_insert_self a s)
    have hs_lt : LM b (∑ x ∈ s, f x) < (m : WithBot ι) :=
      ih fun x hx => h x (Finset.mem_insert_of_mem hx)
    change (b.repr (f a + ∑ x ∈ s, f x)).support.max < (m : WithBot ι)
    rcases (b.repr (f a + ∑ x ∈ s, f x)).support.eq_empty_or_nonempty with he | hne
    · rw [he, Finset.max_empty]; exact WithBot.bot_lt_coe m
    · obtain ⟨j, hj⟩ := Finset.max_of_nonempty hne
      rw [hj]
      have hj_mem : j ∈ (b.repr (f a + ∑ x ∈ s, f x)).support := Finset.mem_of_max hj
      rw [Finsupp.mem_support_iff, map_add, Finsupp.add_apply] at hj_mem
      by_cases h1 : b.repr (f a) j = 0
      · have h2 : b.repr (∑ x ∈ s, f x) j ≠ 0 := fun h0 => hj_mem (by rw [h1, h0, add_zero])
        exact lt_of_le_of_lt (Finset.le_max (Finsupp.mem_support_iff.mpr h2)) hs_lt
      · exact lt_of_le_of_lt (Finset.le_max (Finsupp.mem_support_iff.mpr h1)) ha_lt

/-- Under an admissible monomial ordering (`IsMonomialOrdering b`) with non-vanishing basis
products, multiplying a generator `g` whose leading coefficient is a unit by basis elements `b u`
and `b v` preserves leading monomials and leading terms:
`LT(b u * LT(g) * b v) = LT(b u * g * b v)` and `LM(b u * b i * b v) = LM(b u * g * b v)`. -/
lemma LT_mul_eq_of_isMonomialOrdering [Nontrivial k] (hord : IsMonomialOrdering b)
    (hnoz : ∀ u i v : ι, b u * b i * b v ≠ 0)
    {g : A} (hg0 : g ≠ 0) (hu_lc : IsUnit (LC b g)) (u v : ι) :
    b u * g * b v ≠ 0 ∧
      Defs.LT b (b u * Defs.LT b g * b v) = Defs.LT b (b u * g * b v) ∧
      ∀ i : ι, LM b g = (i : WithBot ι) → LM b (b u * b i * b v) = LM b (b u * g * b v) := by
  classical
  obtain ⟨i, hi⟩ := NormalFormsRing.LM_coe_of_ne_zero b hg0
  have hLC : LC b g = b.repr g i := by simp [LC, hi]
  obtain ⟨μ, hμ⟩ := hu_lc
  have hμ_eq : (μ : k) = b.repr g i := hμ.trans hLC
  have hLTg : Defs.LT b g = (μ : k) • b i := by simp [Defs.LT, hi, hμ_eq]
  have hw0_ne : b u * b i * b v ≠ 0 := hnoz u i v
  obtain ⟨m₀, hm₀⟩ := NormalFormsRing.LM_coe_of_ne_zero b hw0_ne
  have hhead_eq : b u * Defs.LT b g * b v = (μ : k) • (b u * b i * b v) := by
    rw [hLTg, Algebra.mul_smul_comm, Algebra.smul_mul_assoc]
  have hhead_LM : LM b ((μ : k) • (b u * b i * b v)) = (m₀ : WithBot ι) := by
    rw [LM_smul_unit b μ, hm₀]
  have hg_decomp : g = (μ : k) • b i + ∑ j ∈ (b.repr g).support.erase i, (b.repr g j) • b j := by
    apply b.repr.injective
    ext m
    simp only [map_add, map_sum, map_smul, Module.Basis.repr_self, Finsupp.add_apply,
      Finsupp.finset_sum_apply, Finsupp.smul_apply, Finsupp.single_apply, smul_eq_mul, mul_boole]
    by_cases hmi : m = i
    · subst hmi
      rw [if_pos rfl, hμ_eq,
        Finset.sum_eq_zero (fun j hj => if_neg (Finset.mem_erase.mp hj).1), add_zero]
    · rw [if_neg (Ne.symm hmi), zero_add]
      by_cases hms : m ∈ (b.repr g).support
      · rw [Finset.sum_eq_single m (fun j _ hjm => if_neg hjm)
          (fun hnot => absurd (Finset.mem_erase.mpr ⟨hmi, hms⟩) hnot), if_pos rfl]
      · rw [Finsupp.notMem_support_iff.mp hms,
          Finset.sum_eq_zero (fun j hj =>
            if_neg (fun (hjm : j = m) => hms (hjm ▸ (Finset.mem_erase.mp hj).2)))]
  have hprod_decomp :
      b u * g * b v = (μ : k) • (b u * b i * b v) +
        ∑ j ∈ (b.repr g).support.erase i, (b.repr g j) • (b u * b j * b v) := by
    conv_lhs => rw [hg_decomp]
    rw [mul_add, add_mul, Finset.mul_sum, Finset.sum_mul]
    congr 1
    · rw [Algebra.mul_smul_comm, Algebra.smul_mul_assoc]
    · refine Finset.sum_congr rfl fun j _ => ?_
      rw [Algebra.mul_smul_comm, Algebra.smul_mul_assoc]
  have htail_lt :
      LM b (∑ j ∈ (b.repr g).support.erase i, (b.repr g j) • (b u * b j * b v)) <
        (m₀ : WithBot ι) := by
    refine LM_sum_lt b _ _ fun j hj => ?_
    have hji_ne : j ≠ i := (Finset.mem_erase.mp hj).1
    have hji_le : j ≤ i := NormalFormsRing.le_of_mem_support b hi (Finset.mem_erase.mp hj).2
    have hji_lt : j < i := lt_of_le_of_ne hji_le hji_ne
    have hmono := hord.mono j i u v hji_lt (hnoz u j v) hw0_ne
    rw [hm₀] at hmono
    change (b.repr ((b.repr g j) • (b u * b j * b v))).support.max < (m₀ : WithBot ι)
    refine lt_of_le_of_lt (Finset.sup_mono ?_) hmono
    intro m hm
    rw [Finsupp.mem_support_iff, map_smul, Finsupp.smul_apply, smul_eq_mul] at hm
    exact Finsupp.mem_support_iff.mpr (right_ne_zero_of_mul hm)
  obtain ⟨hLM_sum, hrep_sum⟩ := LM_add_of_LM_lt b hhead_LM htail_lt
  rw [← hprod_decomp] at hLM_sum hrep_sum
  have hne_prod : b u * g * b v ≠ 0 := by
    intro h0
    rw [(LM_eq_bot_iff b _).mpr h0] at hLM_sum
    exact WithBot.bot_ne_coe hLM_sum
  have hLT_eq : Defs.LT b (b u * Defs.LT b g * b v) = Defs.LT b (b u * g * b v) := by
    rw [hhead_eq]
    unfold Defs.LT
    rw [hhead_LM, hLM_sum]
    simp only [WithBot.recBotCoe_coe, hrep_sum]
  refine ⟨hne_prod, hLT_eq, fun i' hi' => ?_⟩
  have hii' : i = i' := WithBot.coe_inj.mp (hi.symm.trans hi')
  rw [← hii', hm₀, hLM_sum]

end RingHelpers

section MainInduction

variable {k : Type*} [CommRing k] {A : Type*} [Ring A] [Algebra k A]
  {ι : Type*} [LinearOrder ι] [WellFoundedLT ι] (b : Module.Basis ι k A)

/-- Key S-polynomial peak-lowering induction over `[CommRing k]` (`leitnerpawloski2004` Thm. 8):
if `G` is unital, `LT(u · LT(g) · v) = LT(u · g · v)` on nonzero sandwiches, and every
constructible S-polynomial of `G` has zero division remainder, then every `h ∈ lowSpan b G a`
belongs to `lowSpan b G (LM b h)`. -/
lemma mem_lowSpan_LM_of_mem_lowSpan [Nontrivial k] (G : Set A)
    (hU : IsUnital b G)
    (hlt : ∀ g ∈ G, ∀ u v : ι, b u * g * b v ≠ 0 →
      Defs.LT b (b u * Defs.LT b g * b v) = Defs.LT b (b u * g * b v))
    (hSP : ∀ g ∈ G, ∀ g' ∈ G, ∀ (u u' v v' : ι) (l l' : k),
      SPolyConstructible b g g' u u' v v' l l' →
        HasZeroDivisionRemainder b G (sPoly b g g' u u' v v' l l')) :
    ∀ a : WithBot ι, ∀ h : A,
      h ∈ NormalFormsRing.lowSpan b G a → h ∈ NormalFormsRing.lowSpan b G (LM b h) := by
  classical
  intro a
  induction a using WellFoundedLT.induction with
  | _ a ih =>
    intro h hha
    by_cases hle : a ≤ LM b h
    · exact NormalFormsRing.lowSpan_mono b G hle hha
    have hlt_a : LM b h < a := not_le.mp hle
    rcases a with _ | δ
    · exact absurd hlt_a not_lt_bot
    obtain ⟨c, hc, hsum⟩ := (Finsupp.mem_span_image_iff_linearCombination k).mp hha
    set K : Finset (A × ι × ι) :=
      c.support.filter (fun x => NormalFormsRing.sandwich b x ≠ 0)
    have h_eq_K : h = ∑ x ∈ K, c x • NormalFormsRing.sandwich b x := by
      rw [← hsum, Finsupp.linearCombination_apply, Finsupp.sum]
      symm
      refine Finset.sum_subset (Finset.filter_subset _ _) fun x hx hnot => ?_
      simp only [K, Finset.mem_filter, hx, true_and, not_not] at hnot
      rw [hnot, smul_zero]
    have hK_G : ∀ x ∈ K, x.1 ∈ G := fun x hx => (hc (Finset.mem_filter.mp hx).1).1
    have hK_ne : ∀ x ∈ K, NormalFormsRing.sandwich b x ≠ 0 :=
      fun x hx => (Finset.mem_filter.mp hx).2
    have hK_le : ∀ x ∈ K, LM b (NormalFormsRing.sandwich b x) ≤ (δ : WithBot ι) :=
      fun x hx => (hc (Finset.mem_filter.mp hx).1).2 (hK_ne x hx)
    set K_top := K.filter (fun x => LM b (NormalFormsRing.sandwich b x) = (δ : WithBot ι))
    set K_low := K.filter (fun x => LM b (NormalFormsRing.sandwich b x) ≠ (δ : WithBot ι))
    have hsplit :
        h = (∑ x ∈ K_top, c x • NormalFormsRing.sandwich b x) +
          (∑ x ∈ K_low, c x • NormalFormsRing.sandwich b x) := by
      rw [h_eq_K, ← Finset.sum_filter_add_sum_filter_not K
        (fun x => LM b (NormalFormsRing.sandwich b x) = (δ : WithBot ι))]
    have hlow_lt : ∀ x ∈ K_low, LM b (NormalFormsRing.sandwich b x) < (δ : WithBot ι) :=
      fun x hx => lt_of_le_of_ne (hK_le x (Finset.mem_filter.mp hx).1) (Finset.mem_filter.mp hx).2
    have hlow_mem :
        ∃ β_low : WithBot ι, β_low < (δ : WithBot ι) ∧
          (∑ x ∈ K_low, c x • NormalFormsRing.sandwich b x) ∈ NormalFormsRing.lowSpan b G β_low := by
      refine ⟨K_low.sup (fun x => LM b (NormalFormsRing.sandwich b x)),
        (Finset.sup_lt_iff (WithBot.bot_lt_coe δ)).mpr hlow_lt, ?_⟩
      refine Submodule.sum_mem _ fun x hx => ?_
      refine NormalFormsRing.lowSpan_mono b G
        (Finset.le_sup (f := fun y => LM b (NormalFormsRing.sandwich b y)) hx) ?_
      exact Submodule.smul_mem _ (c x) (Submodule.subset_span
        ⟨x, ⟨hK_G x (Finset.mem_filter.mp hx).1, fun _ => le_rfl⟩, rfl⟩)
    have htop_mem :
        ∃ β_top : WithBot ι, β_top < (δ : WithBot ι) ∧
          (∑ x ∈ K_top, c x • NormalFormsRing.sandwich b x) ∈ NormalFormsRing.lowSpan b G β_top := by
      rcases K_top.eq_empty_or_nonempty with hempty | hne_top
      · rw [hempty, Finset.sum_empty]
        exact ⟨⊥, WithBot.bot_lt_coe δ, zero_mem _⟩
      ·-- Cancel δ-coefficients across K_top via Abel summation into constructible S-polynomials
        have hcancel_top : b.repr (∑ x ∈ K_top, c x • NormalFormsRing.sandwich b x) δ = 0 := by
          have hh_δ : b.repr h δ = 0 := NormalFormsRing.repr_eq_zero_of_LM_lt b hlt_a
          have hlow_δ : b.repr (∑ x ∈ K_low, c x • NormalFormsRing.sandwich b x) δ = 0 := by
            rw [map_sum, Finsupp.finset_sum_apply]
            refine Finset.sum_eq_zero fun x hx => ?_
            rw [map_smul, Finsupp.smul_apply, smul_eq_mul,
              NormalFormsRing.repr_eq_zero_of_LM_lt b (hlow_lt x hx), mul_zero]
          have hsum_δ : b.repr h δ =
              b.repr (∑ x ∈ K_top, c x • NormalFormsRing.sandwich b x) δ +
                b.repr (∑ x ∈ K_low, c x • NormalFormsRing.sandwich b x) δ := by
            conv_lhs => rw [hsplit]
            rw [map_add, Finsupp.add_apply]
          rw [hh_δ, hlow_δ, add_zero] at hsum_δ
          exact hsum_δ.symm
        have hex_enum :
            ∃ (n : ℕ) (xAt : ℕ → A × ι × ι),
              (∀ r < n + 1, xAt r ∈ K_top) ∧
              ∑ x ∈ K_top, c x • NormalFormsRing.sandwich b x =
                ∑ r ∈ Finset.range (n + 1), c (xAt r) • NormalFormsRing.sandwich b (xAt r) := by
          revert hne_top
          refine Finset.induction_on K_top (fun h => absurd rfl h.ne_empty) ?_
          intro a s ha ih _
          rcases s.eq_empty_or_nonempty with rfl | hs_ne
          · refine ⟨0, fun _ => a, fun _ _ => Finset.mem_singleton_self a, ?_⟩
            simp
          · obtain ⟨n, xAt', hmem', hsum'⟩ := ih hs_ne
            refine ⟨n + 1, fun r => if r < n + 1 then xAt' r else a, ?_, ?_⟩
            · intro r hr
              by_cases hr' : r < n + 1
              · simp only [hr', ↓reduceIte]
                exact Finset.mem_insert_of_mem (hmem' r hr')
              · simp only [hr', ↓reduceIte]
                exact Finset.mem_insert_self a s
            · rw [Finset.sum_insert ha, hsum', Finset.sum_range_succ _ (n + 1), add_comm]
              congr 1
              · refine Finset.sum_congr rfl fun r hr => ?_
                have hr' : r < n + 1 := Finset.mem_range.mp hr
                simp [hr']
              · simp
        obtain ⟨n, xAt, hxAt_mem, hsum_L⟩ := hex_enum
        let unitAt : ℕ → kˣ := fun r =>
          if hr : r < n + 1 then
            ((hU (xAt r).1 (hK_G (xAt r) (Finset.mem_filter.mp (hxAt_mem r hr)).1)).2
              (xAt r).2.1 (xAt r).2.2
              (hK_ne (xAt r) (Finset.mem_filter.mp (hxAt_mem r hr)).1)).unit
          else 1
        have hunitAt_val : ∀ r < n + 1,
            (unitAt r : k) = b.repr (NormalFormsRing.sandwich b (xAt r)) δ := by
          intro r hr
          have hmem_top := hxAt_mem r hr
          have hLM_r : LM b (b (xAt r).2.1 * (xAt r).1 * b (xAt r).2.2) = (δ : WithBot ι) :=
            (Finset.mem_filter.mp hmem_top).2
          simp only [unitAt, hr, ↓reduceDIte, IsUnit.unit_spec, LC, hLM_r,
            WithBot.recBotCoe_coe, NormalFormsRing.sandwich]
        have hcancel_range : ∑ r ∈ Finset.range (n + 1), c (xAt r) * (unitAt r : k) = 0 := by
          rw [hsum_L, map_sum, Finsupp.finset_sum_apply] at hcancel_top
          rw [← hcancel_top]
          refine Finset.sum_congr rfl fun r hr => ?_
          rw [map_smul, Finsupp.smul_apply, smul_eq_mul,
            hunitAt_val r (Finset.mem_range.mp hr)]
        have htele := Errata.sum_eq_sPoly_combination unitAt (fun r => c (xAt r))
          (fun r => NormalFormsRing.sandwich b (xAt r)) n hcancel_range
        rw [← hsum_L] at htele
        have hsPoly_step : ∀ r ∈ Finset.range n,
            LM b (Errata.sPoly unitAt (fun j => NormalFormsRing.sandwich b (xAt j)) r) <
              (δ : WithBot ι) ∧
            Errata.sPoly unitAt (fun j => NormalFormsRing.sandwich b (xAt j)) r ∈
              NormalFormsRing.lowSpan b G
                (LM b (Errata.sPoly unitAt (fun j => NormalFormsRing.sandwich b (xAt j)) r)) := by
          intro r hr_mem
          have hr : r < n := Finset.mem_range.mp hr_mem
          have hr0 : r < n + 1 := by omega
          have hr1 : r + 1 < n + 1 := by omega
          set x0 := xAt r
          set x1 := xAt (r + 1)
          have hx0_top := hxAt_mem r hr0
          have hx1_top := hxAt_mem (r + 1) hr1
          have hx0_K := (Finset.mem_filter.mp hx0_top).1
          have hx1_K := (Finset.mem_filter.mp hx1_top).1
          have hLM0 : LM b (NormalFormsRing.sandwich b x0) = (δ : WithBot ι) :=
            (Finset.mem_filter.mp hx0_top).2
          have hLM1 : LM b (NormalFormsRing.sandwich b x1) = (δ : WithBot ι) :=
            (Finset.mem_filter.mp hx1_top).2
          set S_r := Errata.sPoly unitAt (fun j => NormalFormsRing.sandwich b (xAt j)) r
          have hS_eq : S_r = sPoly b x0.1 x1.1 x0.2.1 x1.2.1 x0.2.2 x1.2.2
              (↑(unitAt r)⁻¹) (↑(unitAt (r + 1))⁻¹) := rfl
          have hLT0 : Defs.LT b (NormalFormsRing.sandwich b x0) = (unitAt r : k) • b δ := by
            unfold Defs.LT
            rw [hLM0, WithBot.recBotCoe_coe, ← hunitAt_val r hr0]
          have hLT1 : Defs.LT b (NormalFormsRing.sandwich b x1) = (unitAt (r + 1) : k) • b δ := by
            unfold Defs.LT
            rw [hLM1, WithBot.recBotCoe_coe, ← hunitAt_val (r + 1) hr1]
          have hconstr : SPolyConstructible b x0.1 x1.1 x0.2.1 x1.2.1 x0.2.2 x1.2.2
              (↑(unitAt r)⁻¹) (↑(unitAt (r + 1))⁻¹) := by
            refine ⟨Units.ne_zero _, Units.ne_zero _, ?_⟩
            rw [hlt x0.1 (hK_G x0 hx0_K) x0.2.1 x0.2.2 (hK_ne x0 hx0_K),
              hlt x1.1 (hK_G x1 hx1_K) x1.2.1 x1.2.2 (hK_ne x1 hx1_K)]
            change (↑(unitAt r)⁻¹ : k) • Defs.LT b (NormalFormsRing.sandwich b x0) =
              (↑(unitAt (r + 1))⁻¹ : k) • Defs.LT b (NormalFormsRing.sandwich b x1)
            rw [hLT0, hLT1, smul_smul, smul_smul, Units.inv_mul, Units.inv_mul]
          have hrem := (hasZeroDivisionRemainder_iff_mem_lowSpan b G _).mp
            (hSP x0.1 (hK_G x0 hx0_K) x1.1 (hK_G x1 hx1_K)
              x0.2.1 x1.2.1 x0.2.2 x1.2.2 _ _ hconstr)
          rw [← hS_eq] at hrem
          have hLM_Sr_lt : LM b S_r < (δ : WithBot ι) := by
            change (b.repr S_r).support.max < (δ : WithBot ι)
            rcases (b.repr S_r).support.eq_empty_or_nonempty with he_sr | hne_sr
            · rw [he_sr, Finset.max_empty]; exact WithBot.bot_lt_coe δ
            · obtain ⟨m, hm_max⟩ := Finset.max_of_nonempty hne_sr
              rw [hm_max]
              have hm : b.repr S_r m ≠ 0 := Finsupp.mem_support_iff.mp (Finset.mem_of_max hm_max)
              have hm_le : m ≤ δ := by
                have hsub_rep : b.repr S_r m =
                    (↑(unitAt r)⁻¹ : k) * b.repr (NormalFormsRing.sandwich b x0) m -
                      (↑(unitAt (r + 1))⁻¹ : k) * b.repr (NormalFormsRing.sandwich b x1) m := by
                  change b.repr ((↑(unitAt r)⁻¹ : k) • NormalFormsRing.sandwich b x0 -
                    (↑(unitAt (r + 1))⁻¹ : k) • NormalFormsRing.sandwich b x1) m = _
                  simp [map_sub, map_smul, smul_eq_mul]
                by_cases hm0 : b.repr (NormalFormsRing.sandwich b x0) m = 0
                · have hm1 : b.repr (NormalFormsRing.sandwich b x1) m ≠ 0 := by
                    intro h0; apply hm; rw [hsub_rep, hm0, h0, mul_zero, mul_zero, sub_self]
                  exact NormalFormsRing.le_of_mem_support b hLM1 (Finsupp.mem_support_iff.mpr hm1)
                · exact NormalFormsRing.le_of_mem_support b hLM0 (Finsupp.mem_support_iff.mpr hm0)
              have hm_ne : m ≠ δ := by
                intro hmd
                apply hm
                rw [hmd]
                change b.repr ((↑(unitAt r)⁻¹ : k) • NormalFormsRing.sandwich b (xAt r) -
                  (↑(unitAt (r + 1))⁻¹ : k) • NormalFormsRing.sandwich b (xAt (r + 1))) δ = 0
                simp only [map_sub, map_smul, Finsupp.sub_apply, Finsupp.smul_apply, smul_eq_mul]
                rw [← hunitAt_val r hr0, ← hunitAt_val (r + 1) hr1,
                  Units.inv_mul, Units.inv_mul, sub_self]
              exact WithBot.coe_lt_coe.mpr (lt_of_le_of_ne hm_le hm_ne)
          exact ⟨hLM_Sr_lt, hrem⟩
        refine ⟨(Finset.range n).sup
            (fun r => LM b (Errata.sPoly unitAt (fun j => NormalFormsRing.sandwich b (xAt j)) r)),
          (Finset.sup_lt_iff (WithBot.bot_lt_coe δ)).mpr (fun r hr => (hsPoly_step r hr).1), ?_⟩
        rw [htele]
        refine Submodule.sum_mem _ fun r hr => ?_
        refine Submodule.smul_mem _ _ ?_
        exact NormalFormsRing.lowSpan_mono b G
          (Finset.le_sup (f := fun i =>
            LM b (Errata.sPoly unitAt (fun j => NormalFormsRing.sandwich b (xAt j)) i)) hr)
          (hsPoly_step r hr).2
    obtain ⟨β_low, hβ_low_lt, hlow_in⟩ := hlow_mem
    obtain ⟨β_top, hβ_top_lt, htop_in⟩ := htop_mem
    set β := max β_top β_low
    have hβ_lt : β < (δ : WithBot ι) := max_lt hβ_top_lt hβ_low_lt
    have hh_in : h ∈ NormalFormsRing.lowSpan b G β := by
      rw [hsplit]
      exact add_mem (NormalFormsRing.lowSpan_mono b G (le_max_left _ _) htop_in)
        (NormalFormsRing.lowSpan_mono b G (le_max_right _ _) hlow_in)
    exact ih β hβ_lt h hh_in

end MainInduction

end Buchberger

/-- **Theorem 3.1.3 (Buchberger's Criterion, leading-term compatible form, any `[CommRing k]`).**
For any `k`-algebra `A` free on a well-ordered monomial basis `b : Module.Basis ι k A` and any
unital set `G ⊆ A` (`IsUnital b G`) satisfying `LT(u · LT(g) · v) = LT(u · g · v)` on nonzero
sandwiches, `G` is a Gröbner–Shirshov basis of `(G)` (`IsGroebnerBasis b G`) **if and only if**
every constructible S-polynomial of `G` has zero remainder under the division algorithm
(`HasZeroDivisionRemainder b G`). -/
theorem buchberger_criterion_of_lt_compat
    {k : Type*} [CommRing k] {A : Type*} [Ring A] [Algebra k A]
    {ι : Type*} [LinearOrder ι] [WellFoundedLT ι] (b : Module.Basis ι k A)
    (G : Set A) (hU : IsUnital b G)
    (hlt : ∀ g ∈ G, ∀ u v : ι, b u * g * b v ≠ 0 →
      UGB.UnitalGroebner.Defs.LT b (b u * UGB.UnitalGroebner.Defs.LT b g * b v) =
        UGB.UnitalGroebner.Defs.LT b (b u * g * b v)) :
    IsGroebnerBasis b G ↔
      ∀ g ∈ G, ∀ g' ∈ G, ∀ (u u' v v' : ι) (l l' : k),
        SPolyConstructible b g g' u u' v v' l l' →
          HasZeroDivisionRemainder b G (sPoly b g g' u u' v v' l l') := by
  constructor
  · intro hG g hg g' hg' u u' v v' l l' _
    refine hG _ ?_
    unfold sPoly
    exact sub_mem
      (Submodule.smul_mem _ l (Submodule.subset_span ⟨g, hg, u, v, rfl⟩))
      (Submodule.smul_mem _ l' (Submodule.subset_span ⟨g', hg', u', v', rfl⟩))
  · intro hSP
    by_cases hnt : Nontrivial k
    · intro h hh
      obtain ⟨a, ha⟩ := Buchberger.exists_lowSpan_of_mem_idealOf b G hh
      exact (Buchberger.hasZeroDivisionRemainder_iff_mem_lowSpan b G h).mpr
        (@Buchberger.mem_lowSpan_LM_of_mem_lowSpan k _ A _ _ ι _ _ b hnt G hU hlt hSP a h ha)
    · haveI : Subsingleton k := not_nontrivial_iff_subsingleton.mp hnt
      intro h _
      have hh0 : h = 0 := by
        calc h = (1 : k) • h := (one_smul k h).symm
          _ = (0 : k) • h := by rw [Subsingleton.elim (1 : k) 0]
          _ = 0 := zero_smul k h
      exact ⟨∅, fun _ => 0, fun _ hx => False.elim (Finset.notMem_empty _ hx),
        by simp [hh0], fun _ hx => False.elim (Finset.notMem_empty _ hx)⟩

/-- **Theorem 3.1.3 (Buchberger's Criterion for Admissible Systems, `thm:buchberger-criterion`).**
Assume `A` is free as a `k`-module over any commutative ring `k` with an admissible system
`(b, <)` (`IsMonomialOrdering b` with non-vanishing basis products `b u * b i * b v ≠ 0`), and
let `I = idealOf b G` be generated by a unital set `G` (`IsUnital b G`). Then `G` is a
Gröbner–Shirshov basis for `I` (`IsGroebnerBasis b G`) **if and only if** all constructible
S-polynomials for `G` have zero remainder under the division algorithm
(`HasZeroDivisionRemainder b G`). -/
theorem buchberger_criterion_unital
    {k : Type*} [CommRing k] {A : Type*} [Ring A] [Algebra k A]
    {ι : Type*} [LinearOrder ι] (b : Module.Basis ι k A)
    (hord : IsMonomialOrdering b)
    (hnoz : ∀ u i v : ι, b u * b i * b v ≠ 0)
    (G : Set A) (hU : IsUnital b G) :
    IsGroebnerBasis b G ↔
      ∀ g ∈ G, ∀ g' ∈ G, ∀ (u u' v v' : ι) (l l' : k),
        SPolyConstructible b g g' u u' v v' l l' →
          HasZeroDivisionRemainder b G (sPoly b g g' u u' v v' l l') := by
  haveI : WellFoundedLT ι := ⟨hord.wf.apply⟩
  refine buchberger_criterion_of_lt_compat b G hU fun g hg u v hne => ?_
  by_cases hnt : Nontrivial k
  · have hg0 : g ≠ 0 := fun h0 => hne (by rw [h0, mul_zero, zero_mul])
    exact (@Buchberger.LT_mul_eq_of_isMonomialOrdering k _ A _ _ ι _ _ b hnt
      hord hnoz g hg0 (hU g hg).1 u v).2.1
  · haveI : Subsingleton k := not_nontrivial_iff_subsingleton.mp hnt
    have hzero : ∀ x : A, x = 0 := fun x => by
      calc x = (1 : k) • x := (one_smul k x).symm
        _ = (0 : k) • x := by rw [Subsingleton.elim (1 : k) 0]
        _ = 0 := zero_smul k x
    rw [hzero (UGB.UnitalGroebner.Defs.LT b (b u * UGB.UnitalGroebner.Defs.LT b g * b v)),
      hzero (UGB.UnitalGroebner.Defs.LT b (b u * g * b v))]

/-- **Ring-First Leading-Monomial Gröbner–Shirshov Criterion (`prop:field-gs-criterion`, unital
`[CommRing k]` generalisation).** Over any commutative ring `k`, let `I` be a two-sided ideal of
`A` and `G ⊆ I` a unital subset (`IsUnital b G`). Then `G` generates `I` and is a Gröbner–Shirshov
basis (`idealOf b G = I ∧ IsGroebnerBasis b G`) **if and only if** every nonzero `f ∈ I` has the
same leading monomial as some nonzero `b u * g * b v` (`g ∈ G`). -/
theorem isGroebnerBasis_iff_LM_of_unital
    {k : Type*} [CommRing k] {A : Type*} [Ring A] [Algebra k A]
    {ι : Type*} [LinearOrder ι] [WellFoundedLT ι] (b : Module.Basis ι k A)
    (I : Submodule k A) (hI : ∀ x ∈ I, ∀ u v : ι, b u * x * b v ∈ I)
    (G : Set A) (hGI : G ⊆ I) (hU : IsUnital b G) :
    (idealOf b G = I ∧ IsGroebnerBasis b G) ↔
      ∀ f ∈ I, f ≠ 0 → ∃ g ∈ G, ∃ u v : ι, b u * g * b v ≠ 0 ∧
        LM b (b u * g * b v) = LM b f := by
  constructor
  · rintro ⟨rfl, hG⟩
    exact UGB.UnitalGroebner.NormalFormsRing.LM_of_isGroebnerBasis b hG
  · intro hLM
    have hsand : ∀ g ∈ G, ∀ u v : ι, b u * g * b v ∈ I :=
      fun g hg u v => hI g (hGI hg) u v
    have key : ∀ a : WithBot ι, ∀ f ∈ I, LM b f = a →
        f ∈ UGB.UnitalGroebner.NormalFormsRing.lowSpan b G a := by
      intro a
      induction a using WellFoundedLT.induction with
      | _ a ih =>
        intro f hfI hfa
        by_cases hf : f = 0
        · rw [hf]; exact zero_mem _
        obtain ⟨g, hg, u, v, hw0, hw⟩ := hLM f hfI hf
        obtain ⟨i, hi⟩ := UGB.UnitalGroebner.NormalFormsRing.LM_coe_of_ne_zero b hf
        subst hfa
        set w := b u * g * b v
        have hwi : LM b w = (i : WithBot ι) := hw.trans hi
        have hLC : LC b w = b.repr w i := by simp [LC, hwi]
        obtain ⟨μ, hμ⟩ := (hU g hg).2 u v hw0
        set c : k := b.repr f i * ↑μ⁻¹
        have hc : b.repr f i = c * b.repr w i := by
          rw [← hLC, ← hμ]; simp [c, mul_assoc]
        have hlt := UGB.UnitalGroebner.NormalFormsRing.LM_sub_lt b hi hwi c hc
        have hwI : w ∈ I := hsand g hg u v
        have h1 := UGB.UnitalGroebner.NormalFormsRing.lowSpan_mono b G (le_of_lt (hi ▸ hlt))
          (ih _ (hi ▸ hlt) _ (sub_mem hfI (I.smul_mem c hwI)) rfl)
        have hwl : w ∈ UGB.UnitalGroebner.NormalFormsRing.lowSpan b G (LM b f) :=
          Submodule.subset_span ⟨(g, u, v), ⟨hg, fun _ => hw.le⟩, rfl⟩
        have hsum := add_mem h1 (Submodule.smul_mem _ c hwl)
        rwa [sub_add_cancel] at hsum
    have hideal : idealOf b G ≤ I := by
      refine Submodule.span_le.mpr ?_
      rintro _ ⟨g, hg, u, v, rfl⟩
      exact hsand g hg u v
    refine ⟨le_antisymm hideal fun f hf =>
      UGB.UnitalGroebner.NormalFormsRing.lowSpan_le_idealOf b G _ (key _ f hf rfl),
      fun h hh => (Buchberger.hasZeroDivisionRemainder_iff_mem_lowSpan b G h).mpr
        (key _ h (hideal hh) rfl)⟩

/-- **Proposition 3.1.6 (`prop:field-gs-criterion`, `LM(g)`-Generated Form Over Any `[CommRing k]`).**
Under an admissible monomial ordering (`IsMonomialOrdering b` with non-vanishing basis products)
and unital `G ⊆ I` (which over a field holds automatically whenever `0 ∉ G`), `(LM(g) | g ∈ G) =
(LM(f) | f ∈ I)` — every nonzero `f ∈ I` has `LM(f) = LM(b u * b (LM g) * b v)` for some `g ∈ G` —
**if and only if** `G` generates `I` and is a Gröbner–Shirshov basis for `I`. -/
theorem isGroebnerBasis_iff_LM_divides_unital
    {k : Type*} [CommRing k] [Nontrivial k] {A : Type*} [Ring A] [Algebra k A]
    {ι : Type*} [LinearOrder ι] (b : Module.Basis ι k A)
    (hord : IsMonomialOrdering b)
    (hnoz : ∀ u i v : ι, b u * b i * b v ≠ 0)
    (I : Submodule k A) (hI : ∀ x ∈ I, ∀ u v : ι, b u * x * b v ∈ I)
    (G : Set A) (hGI : G ⊆ I) (hU : IsUnital b G) :
    (idealOf b G = I ∧ IsGroebnerBasis b G) ↔
      ∀ f ∈ I, f ≠ 0 → ∃ g ∈ G, ∃ ig : ι,
        LM b g = (ig : WithBot ι) ∧ ∃ u v : ι, LM b (b u * b ig * b v) = LM b f := by
  haveI : WellFoundedLT ι := ⟨hord.wf.apply⟩
  rw [isGroebnerBasis_iff_LM_of_unital b I hI G hGI hU]
  constructor
  · intro hLM f hfI hf0
    obtain ⟨g, hg, u, v, hw0, hw⟩ := hLM f hfI hf0
    have hg0 : g ≠ 0 := fun h0 => hw0 (by rw [h0, mul_zero, zero_mul])
    obtain ⟨ig, hig⟩ := UGB.UnitalGroebner.NormalFormsRing.LM_coe_of_ne_zero b hg0
    have hcompat := (Buchberger.LT_mul_eq_of_isMonomialOrdering b hord hnoz hg0 (hU g hg).1 u v).2.2 ig hig
    exact ⟨g, hg, ig, hig, u, v, hcompat.trans hw⟩
  · intro hdiv f hfI hf0
    obtain ⟨g, hg, ig, hig, u, v, hLM_eq⟩ := hdiv f hfI hf0
    have hg0 : g ≠ 0 := by
      intro h0
      rw [(LM_eq_bot_iff b g).mpr h0] at hig
      exact WithBot.bot_ne_coe hig
    obtain ⟨hw0, _, hcompat⟩ :=
      Buchberger.LT_mul_eq_of_isMonomialOrdering b hord hnoz hg0 (hU g hg).1 u v
    exact ⟨g, hg, u, v, hw0, (hcompat ig hig).symm.trans hLM_eq⟩

/-- **Proposition 3.1.6 (`prop:field-gs-criterion`, Field Specialisation of `isGroebnerBasis_iff_LM_divides_unital`).**
Over a field `k`, `IsUnital b G` holds automatically for every `G` with `0 ∉ G`, yielding
Proposition 3.1.6 directly in terms of `(LM(g) | g ∈ G) = (LM(f) | f ∈ I)`. -/
theorem isGroebnerBasis_of_LM_generated_field
    {k : Type*} [Field k] {A : Type*} [Ring A] [Algebra k A]
    {ι : Type*} [LinearOrder ι] (b : Module.Basis ι k A)
    (hord : IsMonomialOrdering b)
    (hnoz : ∀ u i v : ι, b u * b i * b v ≠ 0)
    (I : Submodule k A) (hI : ∀ x ∈ I, ∀ u v : ι, b u * x * b v ∈ I)
    (G : Set A) (hGI : G ⊆ I) (hG0 : ∀ g ∈ G, g ≠ 0)
    (hLM : ∀ f ∈ I, f ≠ 0 → ∃ g ∈ G, ∃ ig : ι,
      LM b g = (ig : WithBot ι) ∧ ∃ u v : ι, LM b (b u * b ig * b v) = LM b f) :
    idealOf b G = I ∧ IsGroebnerBasis b G := by
  have hU : IsUnital b G := fun g hg =>
    ⟨(LC_ne_zero b (hG0 g hg)).isUnit, fun u v hw0 => (LC_ne_zero b hw0).isUnit⟩
  exact (isGroebnerBasis_iff_LM_divides_unital b hord hnoz I hI G hGI hU).mpr hLM

end

end GroebnerShirshov
