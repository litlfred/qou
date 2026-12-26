import UGB.UnitalGroebner.NormalFormsRing
import Mathlib.Algebra.Module.BigOperators

/-!
# Theorem 8 (Buchberger), converse direction, over a commutative ring

Setting of §2 of Leitner–Pawloski (`UGB.UnitalGroebner.Defs`): `R` a commutative ring, `A` an
`R`-algebra free on a monomial basis `b : Basis ι R A` with a well-ordered index set, and a
unital set `𝒢` (Def. 5.2).

**What "the S-polynomials reduce to zero" means here.** For two nonzero products
`w = u · g · v` and `w' = u' · g' · v'` (`g, g' ∈ 𝒢`, `u, v, u', v' ∈ 𝓑`) with the same leading
monomial `α`, their S-polynomial is `S = w − λ' · w'` with `LC(w) = λ' · LC(w')`. It *reduces to
zero* when it has a standard representation: `S` is an `R`-combination of products `u'' · g'' · v''`
whose leading monomials are at most `LM(S)` (`S ∈ lowSpan 𝒢 (LM S)`). This is what a zero
remainder of the division algorithm gives.

* `buchberger_converse`: if every such S-polynomial reduces to zero, `𝒢` is a Gröbner basis
  (Def. 5.1).

The proof is the classical one. Take `h` in a span `lowSpan 𝒢 α`. If `LM(h) < α`, the terms of
leading monomial `α` cancel at `α`, so they are a combination of S-polynomials `w_x − λ_x w_{x₀}`,
each of which lies below `α`; hence `h` lies in a strictly lower span, and well-founded induction
on `α` ends at `LM(h)`.

**Relation to Defs. 3.6 and 5.3.** The source builds S-polynomials and its divisibility test from
`LT(u · LT(g) · v)`. That agrees with `LT(u · g · v)` when `u · LM(g) · v ≠ 0`, but not in general,
and with the printed definitions the equivalence fails: in `k[x,y]/(x²)` (deglex, `x > y`) the
unital set `{x + y}` satisfies the printed S-polynomial condition but `y² = (y − x)(x + y)` has no
standard representation, because `x · LT(x + y) = 0` while `x · (x + y) = xy`. This file uses
the products' own leading terms, which is the corrected form the paper states.

-- Ref: [leitnerpawloski2004] F. Leitner, R. Pawloski, arXiv:math/0409565v2, Defs. 5.1–5.3, Thm. 8.
-- Ref: [bergman1978] G. M. Bergman, The diamond lemma for ring theory, Adv. Math. 29 (1978).
-/

namespace UGB.UnitalGroebner.BuchbergerConverse

open UGB.UnitalGroebner.Defs UGB.UnitalGroebner.NormalFormsRing Finset

noncomputable section

set_option linter.unusedSectionVars false

open Classical

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
  {ι : Type*} [LinearOrder ι] [WellFoundedLT ι] (b : Module.Basis ι R A)

/-- The index set of `lowSpan 𝒢 a`. -/
def lowIdx (G : Set A) (a : WithBot ι) : Set (A × ι × ι) :=
  {x | x.1 ∈ G ∧ (sandwich b x ≠ 0 → LM b (sandwich b x) ≤ a)}

/-- The S-polynomials of `𝒢` reduce to zero (standard representations). -/
def SPolysReduce (G : Set A) : Prop :=
  ∀ x y : A × ι × ι, x.1 ∈ G → y.1 ∈ G → ∀ c : R,
    sandwich b x ≠ 0 → LM b (sandwich b x) = LM b (sandwich b y) →
    LC b (sandwich b x) = c * LC b (sandwich b y) →
    sandwich b x - c • sandwich b y ∈
      lowSpan b G (LM b (sandwich b x - c • sandwich b y))

theorem mem_lowSpan_iff (G : Set A) (a : WithBot ι) (h : A) :
    h ∈ lowSpan b G a ↔ ∃ l : (A × ι × ι) →₀ R, ↑l.support ⊆ lowIdx b G a ∧
      h = ∑ x ∈ l.support, l x • sandwich b x := by
  unfold lowSpan
  rw [Finsupp.mem_span_image_iff_linearCombination]
  constructor
  · rintro ⟨l, hl, rfl⟩
    exact ⟨l, hl, by rw [Finsupp.linearCombination_apply, Finsupp.sum]⟩
  · rintro ⟨l, hl, rfl⟩
    exact ⟨l, hl, by rw [Finsupp.linearCombination_apply, Finsupp.sum]⟩

/-- An element of a span all of whose products lie strictly below `α` lies in some `lowSpan a'`
with `a' < α`. -/
theorem exists_lt_of_sum {G : Set A} {α : ι} (l : (A × ι × ι) →₀ R)
    (hl : ∀ x ∈ l.support, x.1 ∈ G ∧ (sandwich b x ≠ 0 → LM b (sandwich b x) < α)) :
    ∃ a' < (α : WithBot ι), ∑ x ∈ l.support, l x • sandwich b x ∈ lowSpan b G a' := by
  refine ⟨l.support.sup fun x => if sandwich b x = 0 then ⊥ else LM b (sandwich b x), ?_, ?_⟩
  · rw [Finset.sup_lt_iff (WithBot.bot_lt_coe α)]
    intro x hx
    split_ifs with h0
    · exact WithBot.bot_lt_coe α
    · exact (hl x hx).2 h0
  · refine Submodule.sum_mem _ fun x hx => Submodule.smul_mem _ _ (Submodule.subset_span ?_)
    refine ⟨x, ⟨(hl x hx).1, fun h0 => ?_⟩, rfl⟩
    have := Finset.le_sup (f := fun x => if sandwich b x = 0 then ⊥ else LM b (sandwich b x)) hx
    simpa [h0] using this

/-- The coefficient at `α` of an element of `lowSpan 𝒢 α` comes from its products of leading
monomial exactly `α`. -/
theorem repr_sum_eq {α : ι} (l : (A × ι × ι) →₀ R) (s : Finset (A × ι × ι))
    (hs : s ⊆ l.support)
    (hT : ∀ x ∈ l.support, x ∉ s → b.repr (sandwich b x) α = 0) :
    b.repr (∑ x ∈ l.support, l x • sandwich b x) α =
      ∑ x ∈ s, l x * b.repr (sandwich b x) α := by
  rw [map_sum, Finsupp.finset_sum_apply]
  simp only [map_smul, Finsupp.smul_apply, smul_eq_mul]
  rw [← Finset.sum_subset hs]
  intro x hx hxs
  rw [hT x hx hxs, mul_zero]

/-- **The descent step.** If the S-polynomials reduce to zero and `h ∈ lowSpan 𝒢 α` has
`LM(h) < α`, then `h` lies in `lowSpan 𝒢 a'` for some `a' < α`. -/
theorem descent {G : Set A} (hU : IsUnital b G) (hS : SPolysReduce b G) {α : ι} {h : A}
    (hh : h ∈ lowSpan b G α) (hlt : LM b h < α) :
    ∃ a' < (α : WithBot ι), h ∈ lowSpan b G a' := by
  obtain ⟨l, hl, rfl⟩ := (mem_lowSpan_iff b G _ _).mp hh
  classical
  -- The top products: nonzero, leading monomial `α`.
  set T := l.support.filter fun x => sandwich b x ≠ 0 ∧ LM b (sandwich b x) = α with hTdef
  have hTsub : T ⊆ l.support := Finset.filter_subset _ _
  have hlow : ∀ x ∈ l.support, x ∉ T → sandwich b x ≠ 0 → LM b (sandwich b x) < α := by
    intro x hx hxT h0
    have hle := (hl hx).2 h0
    refine lt_of_le_of_ne hle fun heq => hxT ?_
    exact Finset.mem_filter.mpr ⟨hx, h0, heq⟩
  have hrepr0 : ∀ x ∈ l.support, x ∉ T → b.repr (sandwich b x) α = 0 := by
    intro x hx hxT
    by_cases h0 : sandwich b x = 0
    · rw [h0]; simp
    · exact repr_eq_zero_of_LM_lt b (hlow x hx hxT h0)
  by_cases hTe : T = ∅
  · -- No top products: everything is already strictly below `α`.
    refine exists_lt_of_sum b l fun x hx => ⟨(hl hx).1, fun h0 => hlow x hx ?_ h0⟩
    rw [hTe]; exact Finset.notMem_empty x
  obtain ⟨x₀, hx₀⟩ := Finset.nonempty_iff_ne_empty.mpr hTe
  obtain ⟨hx₀l, hx₀0, hx₀α⟩ := Finset.mem_filter.mp hx₀
  obtain ⟨μ, hμ⟩ := (hU x₀.1 (hl hx₀l).1).2 x₀.2.1 x₀.2.2 hx₀0
  have hLC : ∀ x ∈ T, LC b (sandwich b x) = b.repr (sandwich b x) α := by
    intro x hx
    obtain ⟨_, _, hxα⟩ := Finset.mem_filter.mp hx
    simp [LC, hxα]
  -- The scalar of each S-polynomial.
  set c : A × ι × ι → R := fun x => LC b (sandwich b x) * ↑μ⁻¹ with hc
  have hcμ : ∀ x, LC b (sandwich b x) = c x * LC b (sandwich b x₀) := by
    intro x
    change _ = _ * _ * _
    rw [show LC b (sandwich b x₀) = ↑μ from hμ.symm, mul_assoc, Units.inv_mul, mul_one]
  -- Each S-polynomial lies strictly below `α`.
  have hSlt : ∀ x ∈ T, ∃ a' < (α : WithBot ι),
      sandwich b x - c x • sandwich b x₀ ∈ lowSpan b G a' := by
    intro x hx
    obtain ⟨hxl, hx0, hxα⟩ := Finset.mem_filter.mp hx
    have hmem := hS x x₀ (hl hxl).1 (hl hx₀l).1 (c x) hx0
      (hxα.trans hx₀α.symm) (hcμ x)
    have hLMlt : LM b (sandwich b x - c x • sandwich b x₀) < α := by
      refine LM_sub_lt b hxα hx₀α (c x) ?_
      rw [← hLC x hx, ← hLC x₀ hx₀]
      exact hcμ x
    exact ⟨_, hLMlt, hmem⟩
  -- The cancellation at `α`.
  have hcancel : ∑ x ∈ T, l x * c x = 0 := by
    have h0 : b.repr (∑ x ∈ l.support, l x • sandwich b x) α = 0 :=
      repr_eq_zero_of_LM_lt b hlt
    rw [repr_sum_eq b l T hTsub hrepr0] at h0
    have : ∑ x ∈ T, l x * c x = (∑ x ∈ T, l x * b.repr (sandwich b x) α) * ↑μ⁻¹ := by
      rw [Finset.sum_mul]
      refine Finset.sum_congr rfl fun x hx => ?_
      change _ * (_ * _) = _
      rw [hLC x hx, mul_assoc]
    rw [this, h0, zero_mul]
  -- Rewrite the sum.
  have hsplit : ∑ x ∈ l.support, l x • sandwich b x =
      ∑ x ∈ (l.support \ T), l x • sandwich b x +
      ∑ x ∈ T, l x • (sandwich b x - c x • sandwich b x₀) +
      (∑ x ∈ T, l x * c x) • sandwich b x₀ := by
    rw [Finset.sum_smul]
    have hT' : ∑ x ∈ T, l x • (sandwich b x - c x • sandwich b x₀) +
        ∑ x ∈ T, (l x * c x) • sandwich b x₀ = ∑ x ∈ T, l x • sandwich b x := by
      rw [← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl fun x _ => ?_
      rw [smul_sub, smul_smul, sub_add_cancel]
    rw [add_assoc, hT', Finset.sum_sdiff hTsub]
  rw [hsplit, hcancel, zero_smul, add_zero]
  -- Both parts lie strictly below `α`; take the larger bound.
  obtain ⟨a₁, ha₁, h₁⟩ : ∃ a' < (α : WithBot ι),
      ∑ x ∈ (l.support \ T), l x • sandwich b x ∈ lowSpan b G a' := by
    refine ⟨((l.support \ T)).sup fun x =>
      if sandwich b x = 0 then ⊥ else LM b (sandwich b x), ?_, ?_⟩
    · rw [Finset.sup_lt_iff (WithBot.bot_lt_coe α)]
      intro x hx
      obtain ⟨hxl, hxT⟩ := Finset.mem_sdiff.mp hx
      split_ifs with h0
      · exact WithBot.bot_lt_coe α
      · exact hlow x hxl hxT h0
    · refine Submodule.sum_mem _ fun x hx => Submodule.smul_mem _ _ (Submodule.subset_span ?_)
      refine ⟨x, ⟨(hl (Finset.mem_sdiff.mp hx).1).1, fun h0 => ?_⟩, rfl⟩
      have := Finset.le_sup (f := fun x => if sandwich b x = 0 then ⊥ else LM b (sandwich b x)) hx
      simpa [h0] using this
  choose! a hal hmemS using hSlt
  set a₂ := T.sup a
  have ha₂ : a₂ < α := (Finset.sup_lt_iff (WithBot.bot_lt_coe α)).mpr hal
  refine ⟨max a₁ a₂, max_lt ha₁ ha₂, Submodule.add_mem _ ?_ ?_⟩
  · exact lowSpan_mono b G (le_max_left _ _) h₁
  · refine Submodule.sum_mem _ fun x hx => Submodule.smul_mem _ _ ?_
    exact lowSpan_mono b G ((Finset.le_sup hx).trans (le_max_right _ _)) (hmemS x hx)

/-- Every element of `lowSpan 𝒢 a` lies in `lowSpan 𝒢 (LM h)`. -/
theorem mem_lowSpan_LM {G : Set A} (hU : IsUnital b G) (hS : SPolysReduce b G) :
    ∀ a : WithBot ι, ∀ h ∈ lowSpan b G a, h ∈ lowSpan b G (LM b h) := by
  intro a
  induction a using WellFoundedLT.induction with
  | _ a ih =>
    intro h hh
    -- `LM h ≤ a`.
    have hle : LM b h ≤ a := by
      obtain ⟨l, hl, rfl⟩ := (mem_lowSpan_iff b G _ _).mp hh
      by_contra hcon
      push_neg at hcon
      have hne : (∑ x ∈ l.support, l x • sandwich b x) ≠ 0 := by
        intro h0
        rw [h0, (LM_eq_bot_iff b 0).mpr rfl] at hcon
        exact absurd hcon (not_lt_bot)
      obtain ⟨i, hi⟩ := LM_coe_of_ne_zero b hne
      rw [hi] at hcon
      have hz : b.repr (∑ x ∈ l.support, l x • sandwich b x) i = 0 := by
        rw [map_sum, Finsupp.finset_sum_apply]
        refine Finset.sum_eq_zero fun x hx => ?_
        rw [map_smul, Finsupp.smul_apply, smul_eq_mul]
        by_cases h0 : sandwich b x = 0
        · rw [h0]; simp
        · rw [repr_eq_zero_of_LM_lt b (lt_of_le_of_lt ((hl hx).2 h0) hcon), mul_zero]
      exact Finsupp.mem_support_iff.mp (mem_support_of_LM b hi) hz
    rcases eq_or_lt_of_le hle with heq | hlt
    · rwa [heq]
    · cases a with
      | bot => exact absurd hlt (not_lt_bot)
      | coe α =>
        obtain ⟨a', ha', hmem⟩ := descent b hU hS hh hlt
        exact ih a' ha' h hmem

/-- **Theorem 8, converse direction.** For a unital `𝒢` whose S-polynomials reduce to zero,
`𝒢` is a Gröbner basis (Def. 5.1). -/
theorem buchberger_converse {G : Set A} (hU : IsUnital b G) (hS : SPolysReduce b G) :
    IsGroebnerBasis b G := by
  intro h hh
  -- `h` lies in some `lowSpan 𝒢 a`.
  have hex : ∃ a, h ∈ lowSpan b G a := by
    induction hh using Submodule.span_induction with
    | mem y hy =>
      obtain ⟨g, hg, u, v, rfl⟩ := hy
      exact ⟨LM b (b u * g * b v), Submodule.subset_span ⟨(g, u, v), ⟨hg, fun _ => le_rfl⟩, rfl⟩⟩
    | zero => exact ⟨⊥, zero_mem _⟩
    | add y z _ _ hy hz =>
      obtain ⟨a, ha⟩ := hy
      obtain ⟨a', ha'⟩ := hz
      exact ⟨max a a', add_mem (lowSpan_mono b G (le_max_left _ _) ha)
        (lowSpan_mono b G (le_max_right _ _) ha')⟩
    | smul r y _ hy =>
      obtain ⟨a, ha⟩ := hy
      exact ⟨a, Submodule.smul_mem _ r ha⟩
  obtain ⟨a, ha⟩ := hex
  have hy := mem_lowSpan_LM b hU hS a h ha
  obtain ⟨l, hl, hsum⟩ := (Finsupp.mem_span_image_iff_linearCombination R).mp hy
  refine ⟨l.support, l, fun x hx => (hl hx).1, ?_, fun x hx => (hl hx).2⟩
  rw [← hsum, Finsupp.linearCombination_apply, Finsupp.sum]
  rfl

/-- **Theorem 8, forward direction in this form.** For a Gröbner basis every S-polynomial has a
standard representation. -/
theorem sPolysReduce_of_isGroebnerBasis {G : Set A} (hG : IsGroebnerBasis b G) :
    SPolysReduce b G := by
  intro x y hx hy c _ _ _
  set S := sandwich b x - c • sandwich b y
  have hSI : S ∈ idealOf b G :=
    sub_mem (Submodule.subset_span ⟨x.1, hx, x.2.1, x.2.2, rfl⟩)
      (Submodule.smul_mem _ _ (Submodule.subset_span ⟨y.1, hy, y.2.1, y.2.2, rfl⟩))
  obtain ⟨K, l, hK, hsum, hle⟩ := hG S hSI
  rw [hsum]
  refine Submodule.sum_mem _ fun k hk => Submodule.smul_mem _ _ (Submodule.subset_span ?_)
  refine ⟨k, ⟨hK k hk, fun h0 => ?_⟩, rfl⟩
  have := hle k hk h0
  rw [← hsum]
  exact this

/-- **Theorem 8 (Buchberger), both directions.** A unital `𝒢` is a Gröbner basis (Def. 5.1)
exactly when its S-polynomials reduce to zero.

Cited result: arxiv-math-0409565v2#theorem:8 (corrected: S-polynomials use the leading terms of the products u·g·v; the printed form fails, see the module doc) -/
theorem isGroebnerBasis_iff_sPolysReduce {G : Set A} (hU : IsUnital b G) :
    IsGroebnerBasis b G ↔ SPolysReduce b G :=
  ⟨sPolysReduce_of_isGroebnerBasis b, buchberger_converse b hU⟩

/-! ### The hypotheses are satisfiable

Over `A = ℤ` with the one-element basis `{1}` and `𝒢 = {1}`, every S-polynomial is `0`. -/

/-- The one-element basis of `ℤ` over itself. -/
def basisZ : Module.Basis Unit ℤ ℤ := Module.Basis.singleton Unit ℤ

theorem basisZ_apply (i : Unit) : basisZ i = 1 := by simp [basisZ]

theorem LC_basisZ_one : LC basisZ (1 : ℤ) = 1 := by
  have h : LM basisZ (1 : ℤ) = ((() : Unit) : WithBot Unit) := by
    have hne : LM basisZ (1 : ℤ) ≠ ⊥ := fun h => one_ne_zero ((LM_eq_bot_iff basisZ 1).mp h)
    cases h : LM basisZ (1 : ℤ) with
    | bot => exact absurd h hne
    | coe i => rfl
  unfold LC
  rw [h]
  simp [basisZ]

example : SPolysReduce basisZ ({1} : Set ℤ) ∧ IsUnital basisZ ({1} : Set ℤ) := by
  have hw : ∀ x : ℤ × Unit × Unit, x.1 ∈ ({1} : Set ℤ) → sandwich basisZ x = 1 := by
    rintro ⟨g, u, v⟩ hg
    rw [Set.mem_singleton_iff] at hg
    simp only at hg
    simp [sandwich, hg, basisZ_apply]
  refine ⟨?_, ?_⟩
  · intro x y hx hy c _ _ hc
    rw [hw x hx, hw y hy, LC_basisZ_one, mul_one] at hc
    rw [hw x hx, hw y hy, ← hc, one_smul, sub_self]
    exact zero_mem _
  · intro g hg
    rw [Set.mem_singleton_iff] at hg
    subst hg
    refine ⟨by rw [LC_basisZ_one]; exact isUnit_one, fun i j _ => ?_⟩
    simp only [basisZ_apply, mul_one]
    rw [LC_basisZ_one]
    exact isUnit_one

end

end UGB.UnitalGroebner.BuchbergerConverse
