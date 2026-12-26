import UGB.UnitalGroebner.Adic.NormalWords
import UGB.UnitalGroebner.BuchbergerConverse

/-!
# The `h`-adic Buchberger test (step 4)

Bean `qou-mcgr`. In the setting of `UGB.Adic.NormalWords`, step 3 needs `Â / Ī` to have no
`h`-torsion. This file gives a test on finitely many elements, the S-polynomials of `G`, that
decides it, in the spirit of Bergman's diamond lemma for completed rings (Hellström).

**S-polynomials reduce to zero `h`-adically** (`HAdicSPolysReduce`) means:

1. every product `wl u · g · wl v` whose reduction `b₀ u · π(g) · b₀ v` vanishes lies in `h Ī`;
2. for every pair of products `w = wl u · g · wl v`, `w' = wl u' · g' · wl v'` whose reductions
   have the same leading monomial `α`, there is `c ∈ R` matching the leading coefficients mod `h`
   and a combination `Σ m_z z` of products whose reductions lie strictly below `α`, with
   `w − c w' − Σ m_z z ∈ h Ī`.

So h-multiples count as lower terms, and the test reads: reduce `w − c w'` modulo `h` by the
division algorithm of `π(G)`; the remainder is `h t`; it passes when `t ∈ Ī`.

* `mem_smul_of_mem_idealSpan` (core): under the test, `idealSpan ∩ h Â ⊆ h Ī`.
* `noTorsion_of_hAdicSPolysReduce` (**step 4**): if `h` is a non-zero-divisor on `Â`, the test
  implies that `Â / Ī` has no `h`-torsion, so step 3 applies.
* `hAdicSPolysReduce_of_noTorsion` (**step 4, converse**): if `π(G)` is a unital Gröbner basis
  and `Â / Ī` has no `h`-torsion, the test holds.

-- Ref: [bergman1978] G. M. Bergman, The diamond lemma for ring theory, Adv. Math. 29 (1978).
-- Ref: [hellstrom2002] L. Hellström, The diamond lemma for power series algebras, thesis, 2002.
-/

namespace UGB.Adic

open UGB.UnitalGroebner.Defs UGB.UnitalGroebner.NormalFormsRing Finset Pointwise

set_option linter.unusedSectionVars false

open Classical

variable {R : Type*} [CommRing R] (h : R)
  {R₀ : Type*} [CommRing R₀] (ρ : R →+* R₀)
  {Â : Type*} [Ring Â] [Algebra R Â]
  {A₀ : Type*} [Ring A₀] [Algebra R₀ A₀]
  (π : Â →+* A₀)
  {ι : Type*} [LinearOrder ι] (b₀ : Module.Basis ι R₀ A₀) (wl : ι → Â)

/-- The product `wl u · g · wl v` indexed by `(g, u, v)`. -/
def sw (x : Â × ι × ι) : Â := wl x.2.1 * x.1 * wl x.2.2

/-- Its reduction `b₀ u · π(g) · b₀ v`. -/
noncomputable def s0 (x : Â × ι × ι) : A₀ := b₀ x.2.1 * π x.1 * b₀ x.2.2

/-- Indices `(g, u, v)` with `g ∈ G` whose reduction is zero or has leading monomial below `a`. -/
def lowSet (G : Set Â) (a : WithBot ι) : Set (Â × ι × ι) :=
  {x | x.1 ∈ G ∧ (s0 π b₀ x ≠ 0 → LM b₀ (s0 π b₀ x) < a)}

/-- The same, with `≤ a`. -/
def lowLeSet (G : Set Â) (a : WithBot ι) : Set (Â × ι × ι) :=
  {x | x.1 ∈ G ∧ (s0 π b₀ x ≠ 0 → LM b₀ (s0 π b₀ x) ≤ a)}

/-- The `h`-adic Buchberger test: S-polynomials of `G` reduce to zero `h`-adically. -/
def HAdicSPolysReduce (G : Set Â) : Prop :=
  (∀ x : Â × ι × ι, x.1 ∈ G → s0 π b₀ x = 0 → sw wl x ∈ h • closedIdeal h wl G) ∧
  (∀ x y : Â × ι × ι, x.1 ∈ G → y.1 ∈ G → s0 π b₀ x ≠ 0 →
    LM b₀ (s0 π b₀ x) = LM b₀ (s0 π b₀ y) →
    ∃ c : R, LC b₀ (s0 π b₀ x) = ρ c * LC b₀ (s0 π b₀ y) ∧
      ∃ m ∈ Finsupp.supported R R (lowSet π b₀ G (LM b₀ (s0 π b₀ x))),
        sw wl x - c • sw wl y - Finsupp.linearCombination R (sw wl) m ∈
          h • closedIdeal h wl G)

variable {h ρ π b₀ wl}

theorem HAdicData.π_sw (D : HAdicData h ρ π b₀ wl) (x : Â × ι × ι) :
    π (sw wl x) = s0 π b₀ x := D.π_gens _ _ _

theorem HAdicData.π_h_smul (D : HAdicData h ρ π b₀ wl) (a : Â) : π (h • a) = 0 := by
  rw [D.π_smul, (D.ker_ρ h).mpr ⟨1, mul_one h⟩, zero_smul]

theorem HAdicData.π_linearCombination (D : HAdicData h ρ π b₀ wl) (l : (Â × ι × ι) →₀ R) :
    π (Finsupp.linearCombination R (sw wl) l) = ∑ x ∈ l.support, ρ (l x) • s0 π b₀ x := by
  rw [Finsupp.linearCombination_apply, Finsupp.sum, map_sum]
  exact Finset.sum_congr rfl fun x _ => by rw [D.π_smul, D.π_sw]

theorem HAdicData.π_mem_smul (D : HAdicData h ρ π b₀ wl) {G : Set Â} {a : Â}
    (ha : a ∈ h • closedIdeal h wl G) : π a = 0 := by
  obtain ⟨t, -, rfl⟩ := (Submodule.mem_smul_pointwise_iff_exists _ _ _).mp ha
  exact D.π_h_smul t

theorem sw_mem_idealSpan {G : Set Â} {x : Â × ι × ι} (hx : x.1 ∈ G) :
    sw wl x ∈ idealSpan (R := R) wl G :=
  Submodule.subset_span ⟨x.1, hx, x.2.1, x.2.2, rfl⟩

theorem smul_mem_of_mem_idealSpan' {G : Set Â} {a : Â} (ha : a ∈ idealSpan (R := R) wl G)
    (r : R) : (h * r) • a ∈ h • closedIdeal h wl G := by
  rw [mul_smul]
  exact Submodule.smul_mem_pointwise_smul _ _ _
    (Submodule.smul_mem _ r (le_adicClosure _ _ ha))

/-- A multiple of `h` times a combination of products lies in `h Ī`. -/
theorem hmul_linearCombination_mem {G : Set Â} (l : (Â × ι × ι) →₀ R)
    (hl : ∀ x ∈ l.support, x.1 ∈ G) (s : R) :
    (h * s) • Finsupp.linearCombination R (sw wl) l ∈ h • closedIdeal h wl G := by
  refine smul_mem_of_mem_idealSpan' ?_ s
  rw [Finsupp.linearCombination_apply, Finsupp.sum]
  exact Submodule.sum_mem _ fun x hx => Submodule.smul_mem _ _ (sw_mem_idealSpan (hl x hx))

/-- **The core of step 4.** Under the `h`-adic Buchberger test, a combination of products
`Σ l_x · wl u · g · wl v` whose reduction mod `h` vanishes lies in `h Ī`. Induction on the
largest leading monomial `α` of the reductions; at `α` the top terms cancel mod `h`, and each is
replaced, by the test, with lower terms plus an element of `h Ī`. -/
theorem linearCombination_mem_smul [WellFoundedLT ι] (D : HAdicData h ρ π b₀ wl) {G : Set Â}
    (hU : IsUnital b₀ (π '' G)) (hS : HAdicSPolysReduce h ρ π b₀ wl G) :
    ∀ α : WithBot ι, ∀ l ∈ Finsupp.supported R R (lowLeSet π b₀ G α),
      π (Finsupp.linearCombination R (sw wl) l) = 0 →
      Finsupp.linearCombination R (sw wl) l ∈ h • closedIdeal h wl G := by
  intro α
  induction α using WellFoundedLT.induction with
  | _ α ih =>
  intro l hl hπ
  rw [Finsupp.mem_supported] at hl
  -- Terms strictly below `α`: the induction hypothesis, or the first half of the test.
  have hlower : ∀ l' ∈ Finsupp.supported R R (lowSet π b₀ G α),
      π (Finsupp.linearCombination R (sw wl) l') = 0 →
      Finsupp.linearCombination R (sw wl) l' ∈ h • closedIdeal h wl G := by
    intro l' hl' hπ'
    rw [Finsupp.mem_supported] at hl'
    by_cases hall : ∀ x ∈ l'.support, s0 π b₀ x = 0
    · rw [Finsupp.linearCombination_apply, Finsupp.sum]
      exact Submodule.sum_mem _ fun x hx =>
        Submodule.smul_mem _ _ (hS.1 x (hl' hx).1 (hall x hx))
    push_neg at hall
    obtain ⟨x₁, hx₁, hx₁0⟩ := hall
    have hαbot : (⊥ : WithBot ι) < α :=
      lt_of_le_of_lt bot_le ((hl' hx₁).2 hx₁0)
    set a' := l'.support.sup fun x => if s0 π b₀ x = 0 then ⊥ else LM b₀ (s0 π b₀ x)
    have ha' : a' < α := by
      rw [Finset.sup_lt_iff hαbot]
      intro x hx
      split_ifs with h0
      · exact hαbot
      · exact (hl' hx).2 h0
    refine ih a' ha' l' ?_ hπ'
    rw [Finsupp.mem_supported]
    intro x hx
    refine ⟨(hl' hx).1, fun h0 => ?_⟩
    have := Finset.le_sup (f := fun x => if s0 π b₀ x = 0 then ⊥ else LM b₀ (s0 π b₀ x)) hx
    simpa [h0] using this
  -- The top terms.
  set T := l.support.filter fun x => s0 π b₀ x ≠ 0 ∧ LM b₀ (s0 π b₀ x) = α with hTdef
  have hTsub : T ⊆ l.support := Finset.filter_subset _ _
  have hnotT : ∀ x ∈ l.support, x ∉ T → x ∈ lowSet π b₀ G α := by
    intro x hx hxT
    refine ⟨(hl hx).1, fun h0 => lt_of_le_of_ne ((hl hx).2 h0) fun heq => hxT ?_⟩
    exact Finset.mem_filter.mpr ⟨hx, h0, heq⟩
  by_cases hTe : T = ∅
  · refine hlower l ?_ hπ
    rw [Finsupp.mem_supported]
    intro x hx
    exact hnotT x hx (by rw [hTe]; exact Finset.notMem_empty x)
  obtain ⟨x₀, hx₀⟩ := Finset.nonempty_iff_ne_empty.mpr hTe
  obtain ⟨hx₀l, hx₀0, hx₀α⟩ := Finset.mem_filter.mp hx₀
  obtain ⟨a, rfl⟩ : ∃ a : ι, α = a := by
    obtain ⟨i, hi⟩ := LM_coe_of_ne_zero b₀ hx₀0
    exact ⟨i, hx₀α.symm.trans hi⟩
  -- The test, for each top term against `x₀`.
  have hpair : ∀ x ∈ T, ∃ c : R, LC b₀ (s0 π b₀ x) = ρ c * LC b₀ (s0 π b₀ x₀) ∧
      ∃ m ∈ Finsupp.supported R R (lowSet π b₀ G a),
        sw wl x - c • sw wl x₀ - Finsupp.linearCombination R (sw wl) m ∈
          h • closedIdeal h wl G := by
    intro x hx
    obtain ⟨hxl, hx0, hxα⟩ := Finset.mem_filter.mp hx
    have := hS.2 x x₀ (hl hxl).1 (hl hx₀l).1 hx0 (hxα.trans hx₀α.symm)
    rwa [hxα] at this
  choose! c hc m hm hq using hpair
  -- Cancellation at `a`, modulo `h`.
  have hLC : ∀ x ∈ T, LC b₀ (s0 π b₀ x) = b₀.repr (s0 π b₀ x) a := by
    intro x hx
    obtain ⟨_, _, hxα⟩ := Finset.mem_filter.mp hx
    simp [LC, hxα]
  have hrepr0 : ∀ x ∈ l.support, x ∉ T → b₀.repr (s0 π b₀ x) a = 0 := by
    intro x hx hxT
    by_cases h0 : s0 π b₀ x = 0
    · rw [h0]; simp
    · exact repr_eq_zero_of_LM_lt b₀ ((hnotT x hx hxT).2 h0)
  have hcancel : ρ (∑ x ∈ T, l x * c x) = 0 := by
    have h0 := congrArg (fun f => b₀.repr f a) hπ
    simp only [D.π_linearCombination, map_sum, map_smul, Finsupp.finset_sum_apply,
      Finsupp.smul_apply, smul_eq_mul, map_zero, Finsupp.zero_apply] at h0
    rw [← Finset.sum_subset hTsub (fun x hx hxT => by rw [hrepr0 x hx hxT, mul_zero])] at h0
    have hunit : IsUnit (LC b₀ (s0 π b₀ x₀)) :=
      (hU (π x₀.1) ⟨x₀.1, (hl hx₀l).1, rfl⟩).2 x₀.2.1 x₀.2.2 hx₀0
    apply hunit.mul_left_eq_zero.mp
    rw [map_sum, Finset.sum_mul, ← h0]
    refine Finset.sum_congr rfl fun x hx => ?_
    rw [← hLC x hx, hc x hx, map_mul, mul_assoc]
  obtain ⟨s, hs⟩ := (D.ker_ρ _).mp hcancel
  -- The rewritten combination, strictly below `a`.
  set l' : (Â × ι × ι) →₀ R :=
    (∑ x ∈ l.support \ T, l x • Finsupp.single x 1) + ∑ x ∈ T, l x • m x with hl'
  have hl'mem : l' ∈ Finsupp.supported R R (lowSet π b₀ G a) := by
    refine Submodule.add_mem _ (Submodule.sum_mem _ fun x hx => ?_)
      (Submodule.sum_mem _ fun x hx => Submodule.smul_mem _ _ (hm x hx))
    obtain ⟨hxl, hxT⟩ := Finset.mem_sdiff.mp hx
    exact Submodule.smul_mem _ _ (Finsupp.single_mem_supported R 1 (hnotT x hxl hxT))
  have hsplit : Finsupp.linearCombination R (sw wl) l =
      Finsupp.linearCombination R (sw wl) l' +
        ((h * s) • sw wl x₀ +
          ∑ x ∈ T, l x • (sw wl x - c x • sw wl x₀ -
            Finsupp.linearCombination R (sw wl) (m x))) := by
    rw [hs, Finset.sum_smul, hl', map_add, map_sum, map_sum]
    simp only [map_smul, Finsupp.linearCombination_single, one_smul]
    rw [Finsupp.linearCombination_apply, Finsupp.sum, ← Finset.sum_sdiff hTsub, add_assoc,
      ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
    congr 1
    refine Finset.sum_congr rfl fun x _ => ?_
    rw [smul_sub, smul_sub, smul_smul]
    abel
  have hrest : (h * s) • sw wl x₀ +
      ∑ x ∈ T, l x • (sw wl x - c x • sw wl x₀ -
        Finsupp.linearCombination R (sw wl) (m x)) ∈ h • closedIdeal h wl G := by
    refine Submodule.add_mem _ (smul_mem_of_mem_idealSpan' (sw_mem_idealSpan (hl hx₀l).1) s)
      (Submodule.sum_mem _ fun x hx => Submodule.smul_mem _ _ (hq x hx))
  rw [hsplit]
  refine Submodule.add_mem _ (hlower l' hl'mem ?_) hrest
  have := congrArg π hsplit
  rw [hπ, map_add, D.π_mem_smul hrest, add_zero] at this
  exact this.symm

/-- `idealSpan` is the range of the combinations of products indexed by `G`. -/
theorem mem_idealSpan_iff {G : Set Â} {a : Â} :
    a ∈ idealSpan (R := R) wl G ↔
      ∃ l ∈ Finsupp.supported R R {x : Â × ι × ι | x.1 ∈ G},
        Finsupp.linearCombination R (sw wl) l = a := by
  have : gens wl G = sw wl '' {x : Â × ι × ι | x.1 ∈ G} := by
    ext y
    constructor
    · rintro ⟨g, hg, u, v, rfl⟩; exact ⟨(g, u, v), hg, rfl⟩
    · rintro ⟨x, hx, rfl⟩; exact ⟨x.1, hx, x.2.1, x.2.2, rfl⟩
  rw [idealSpan, this, Finsupp.mem_span_image_iff_linearCombination]

/-- **Step 4, finite sums.** Under the test, an element of `idealSpan` that vanishes mod `h`
lies in `h Ī`. -/
theorem mem_smul_of_mem_idealSpan [WellFoundedLT ι] (D : HAdicData h ρ π b₀ wl) {G : Set Â}
    (hU : IsUnital b₀ (π '' G)) (hS : HAdicSPolysReduce h ρ π b₀ wl G) {a : Â}
    (ha : a ∈ idealSpan (R := R) wl G) (hπ : π a = 0) : a ∈ h • closedIdeal h wl G := by
  obtain ⟨l, hl, rfl⟩ := mem_idealSpan_iff.mp ha
  rw [Finsupp.mem_supported] at hl
  refine linearCombination_mem_smul D hU hS
    (l.support.sup fun x => if s0 π b₀ x = 0 then ⊥ else LM b₀ (s0 π b₀ x)) l ?_ hπ
  rw [Finsupp.mem_supported]
  intro x hx
  refine ⟨hl hx, fun h0 => ?_⟩
  have := Finset.le_sup (f := fun x => if s0 π b₀ x = 0 then ⊥ else LM b₀ (s0 π b₀ x)) hx
  simpa [h0] using this

theorem HAdicData.π_pow_smul (D : HAdicData h ρ π b₀ wl) (n : ℕ) (a : Â) :
    π (h ^ (n + 1) • a) = 0 := by
  rw [pow_succ', mul_smul]; exact D.π_h_smul _

/-- **Step 4, closure.** If `h` is a non-zero-divisor on `Â`, then under the test every element
of `Ī` that vanishes mod `h` lies in `h Ī`: `Ī ∩ h Â = h Ī`. -/
theorem mem_smul_of_mem_closedIdeal [WellFoundedLT ι] (D : HAdicData h ρ π b₀ wl)
    {G : Set Â} (hreg : ∀ a : Â, h • a = 0 → a = 0)
    (hU : IsUnital b₀ (π '' G)) (hS : HAdicSPolysReduce h ρ π b₀ wl G) {a : Â}
    (ha : a ∈ closedIdeal h wl G) (hπ : π a = 0) : a ∈ h • closedIdeal h wl G := by
  obtain ⟨t, rfl⟩ := (D.ker_π a).mp hπ
  refine Submodule.smul_mem_pointwise_smul _ _ _ ?_
  rw [closedIdeal, mem_adicClosure_iff]
  intro n
  have han := (mem_adicClosure_iff _ _ _).mp ha (n + 1)
  obtain ⟨i, hi, z, hz, hiz⟩ := Submodule.mem_sup.mp han
  obtain ⟨z', rfl⟩ := (mem_span_singleton_pow_smul_top h (n + 1) z).mp hz
  have hπi : π i = 0 := by
    have := congrArg π hiz
    rw [map_add, D.π_pow_smul, add_zero, D.π_h_smul] at this
    exact this
  obtain ⟨c, hc, hci⟩ := (Submodule.mem_smul_pointwise_iff_exists _ _ _).mp
    (mem_smul_of_mem_idealSpan D hU hS hi hπi)
  have ht : t = c + h ^ n • z' := by
    rw [← sub_eq_zero]
    apply hreg
    rw [smul_sub, smul_add, hci, ← mul_smul, ← pow_succ', ← hiz, sub_self]
  rw [ht]
  refine Submodule.add_mem _ ?_ (Submodule.mem_sup_right ?_)
  · exact adicClosure_le_sup _ _ n hc
  · exact (mem_span_singleton_pow_smul_top h n _).mpr ⟨z', rfl⟩

/-- **Step 4.** If `h` is a non-zero-divisor on `Â`, `π(G)` is unital, and the S-polynomials of
`G` reduce to zero `h`-adically, then `Â / Ī` has no `h`-torsion. -/
theorem noTorsion_of_hAdicSPolysReduce [WellFoundedLT ι] (D : HAdicData h ρ π b₀ wl)
    {G : Set Â} (hreg : ∀ a : Â, h • a = 0 → a = 0)
    (hU : IsUnital b₀ (π '' G)) (hS : HAdicSPolysReduce h ρ π b₀ wl G)
    (y : Â ⧸ closedIdeal h wl G) (hy : h • y = 0) : y = 0 := by
  obtain ⟨t, rfl⟩ := Submodule.Quotient.mk_surjective _ y
  rw [← Submodule.Quotient.mk_smul, Submodule.Quotient.mk_eq_zero] at hy
  obtain ⟨c, hc, hct⟩ := (Submodule.mem_smul_pointwise_iff_exists _ _ _).mp
    (mem_smul_of_mem_closedIdeal D hreg hU hS hy (D.π_h_smul t))
  have : t = c := by
    rw [← sub_eq_zero]; apply hreg; rw [smul_sub, hct, sub_self]
  rw [Submodule.Quotient.mk_eq_zero, this]
  exact hc

/-- **The `h`-adic unital Gröbner basis theorem.** Let `R` be a commutative ring, `h ∈ R`, and
`Â` an `R`-algebra that is `h`-adically complete and separated, with `h` a non-zero-divisor on
`Â`, lifting a monomial algebra `A₀` over `R / h` (`HAdicData`). Let `G ⊆ Â` reduce to a unital
Gröbner basis of `A₀`, and let its S-polynomials reduce to zero `h`-adically. Then `Â / Ī` is the
`h`-adic completion of the free `R`-module on the normal words, via their lifts. -/
noncomputable def hAdicNormalEquiv [WellFoundedLT ι]
    [IsAdicComplete (Ideal.span {h}) Â] (D : HAdicData h ρ π b₀ wl) (G : Set Â)
    (hreg : ∀ a : Â, h • a = 0 → a = 0)
    (hU : IsUnital b₀ (π '' G)) (hG : IsGroebnerBasis b₀ (π '' G))
    (hS : HAdicSPolysReduce h ρ π b₀ wl G) :
    AdicCompletion (Ideal.span {h}) (normalIdx b₀ (π '' G) →₀ R) ≃ₗ[R]
      Â ⧸ closedIdeal h wl G :=
  normalEquiv D G hU hG (noTorsion_of_hAdicSPolysReduce D hreg hU hS)

/-- **The `h`-adic unital Gröbner basis theorem, as a statement.** Under the hypotheses of
`hAdicNormalEquiv`, there is an `R`-linear isomorphism from the `h`-adic completion of the free
`R`-module on the normal words onto `Â / Ī` that sends each finite combination of normal words to
its lift. -/
theorem hAdic_groebner_basis_theorem [WellFoundedLT ι]
    [IsAdicComplete (Ideal.span {h}) Â] (D : HAdicData h ρ π b₀ wl) (G : Set Â)
    (hreg : ∀ a : Â, h • a = 0 → a = 0)
    (hU : IsUnital b₀ (π '' G)) (hG : IsGroebnerBasis b₀ (π '' G))
    (hS : HAdicSPolysReduce h ρ π b₀ wl G) :
    ∃ e : AdicCompletion (Ideal.span {h}) (normalIdx b₀ (π '' G) →₀ R) ≃ₗ[R]
        Â ⧸ closedIdeal h wl G,
      ∀ x, e (AdicCompletion.of _ _ x) = normalMap h π b₀ wl G x :=
  ⟨hAdicNormalEquiv D G hreg hU hG hS, fun x => normalEquiv_of D G hU hG _ x⟩

/-- Every element of the low span of `π(G)` lifts to a combination of products in `lowLeSet`. -/
theorem HAdicData.exists_lift_lowSpan (D : HAdicData h ρ π b₀ wl) (G : Set Â)
    (a : WithBot ι) {s₀ : A₀} (hs : s₀ ∈ lowSpan b₀ (π '' G) a) :
    ∃ m ∈ Finsupp.supported R R (lowLeSet π b₀ G a),
      π (Finsupp.linearCombination R (sw wl) m) = s₀ := by
  induction hs using Submodule.span_induction with
  | mem y hy =>
    obtain ⟨⟨g₀, u, v⟩, ⟨⟨g, hg, rfl⟩, hle⟩, rfl⟩ := hy
    refine ⟨Finsupp.single (g, u, v) 1, Finsupp.single_mem_supported R 1 ⟨hg, hle⟩, ?_⟩
    rw [Finsupp.linearCombination_single, one_smul, D.π_sw]
    rfl
  | zero => exact ⟨0, Submodule.zero_mem _, by rw [map_zero, map_zero]⟩
  | add x y _ _ hx hy =>
    obtain ⟨m, hm, rfl⟩ := hx
    obtain ⟨m', hm', rfl⟩ := hy
    exact ⟨m + m', Submodule.add_mem _ hm hm', by rw [map_add, map_add]⟩
  | smul r x _ hx =>
    obtain ⟨m, hm, rfl⟩ := hx
    obtain ⟨r', rfl⟩ := D.ρ_surj r
    exact ⟨r' • m, Submodule.smul_mem _ _ hm, by rw [map_smul, D.π_smul]⟩

/-- With no `h`-torsion in `Â / Ī`, an element of `Ī` that vanishes mod `h` lies in `h Ī`. -/
theorem mem_smul_of_noTorsion (D : HAdicData h ρ π b₀ wl) {G : Set Â}
    (hT : ∀ y : Â ⧸ closedIdeal h wl G, h • y = 0 → y = 0) {a : Â}
    (ha : a ∈ closedIdeal h wl G) (hπ : π a = 0) : a ∈ h • closedIdeal h wl G := by
  obtain ⟨t, rfl⟩ := (D.ker_π a).mp hπ
  refine Submodule.smul_mem_pointwise_smul _ _ _ ?_
  have := hT (Submodule.Quotient.mk t) (by
    rw [← Submodule.Quotient.mk_smul, Submodule.Quotient.mk_eq_zero]; exact ha)
  rwa [Submodule.Quotient.mk_eq_zero] at this

theorem linearCombination_mem_idealSpan {G : Set Â} {m : (Â × ι × ι) →₀ R}
    (hm : ∀ x ∈ m.support, x.1 ∈ G) :
    Finsupp.linearCombination R (sw wl) m ∈ idealSpan (R := R) wl G :=
  mem_idealSpan_iff.mpr ⟨m, (Finsupp.mem_supported _ _).mpr fun _ hx => hm _ hx, rfl⟩

/-- In the degenerate case `R₀ = 0`, `h` is a unit, `Ī = Â` and `h • Ī = Â`. -/
theorem mem_smul_closedIdeal_of_subsingleton [Subsingleton R₀] (D : HAdicData h ρ π b₀ wl)
    (G : Set Â) (a : Â) : a ∈ h • closedIdeal h wl G := by
  obtain ⟨s, hs⟩ := (D.ker_ρ 1).mp (Subsingleton.elim _ _)
  have hJ := span_eq_top_of_subsingleton D
  have htop : closedIdeal h wl G = ⊤ := by
    refine eq_top_iff.mpr fun x _ => (mem_adicClosure_iff _ _ x).mpr fun n => ?_
    rw [hJ, Ideal.top_pow, Submodule.top_smul]
    exact Submodule.mem_sup_right Submodule.mem_top
  rw [htop, show a = h • (s • a) by rw [smul_smul, hs, one_smul]]
  exact Submodule.smul_mem_pointwise_smul _ _ _ Submodule.mem_top

/-- In the degenerate case `R₀ = 0` the `h`-adic Buchberger test holds for every `G`. -/
theorem hAdicSPolysReduce_of_subsingleton [Subsingleton R₀] (D : HAdicData h ρ π b₀ wl)
    (G : Set Â) : HAdicSPolysReduce h ρ π b₀ wl G :=
  ⟨fun _ _ _ => mem_smul_closedIdeal_of_subsingleton D G _, fun _ _ _ _ _ _ =>
    ⟨0, Subsingleton.elim _ _, 0, Submodule.zero_mem _,
      mem_smul_closedIdeal_of_subsingleton D G _⟩⟩

/-- **Step 4, converse.** If `π(G)` is a unital Gröbner basis of `A₀` and `Â / Ī` has no
`h`-torsion, then the S-polynomials of `G` reduce to zero `h`-adically. With step 4 and step 3:
for `h` a non-zero-divisor on `Â`, the test holds exactly when `Â / Ī` has no `h`-torsion. -/
theorem hAdicSPolysReduce_of_noTorsion [WellFoundedLT ι]
    (D : HAdicData h ρ π b₀ wl) {G : Set Â}
    (hU : IsUnital b₀ (π '' G)) (hG : IsGroebnerBasis b₀ (π '' G))
    (hT : ∀ y : Â ⧸ closedIdeal h wl G, h • y = 0 → y = 0) :
    HAdicSPolysReduce h ρ π b₀ wl G := by
  rcases subsingleton_or_nontrivial R₀ with _ | _
  · exact hAdicSPolysReduce_of_subsingleton D G
  have hI : ∀ {a : Â}, a ∈ idealSpan (R := R) wl G → a ∈ closedIdeal h wl G :=
    fun ha => le_adicClosure _ _ ha
  refine ⟨fun x hx h0 => mem_smul_of_noTorsion D hT (hI (sw_mem_idealSpan hx))
    (by rw [D.π_sw]; exact h0), ?_⟩
  intro x y hx hy hx0 hLM
  obtain ⟨i, hi⟩ := LM_coe_of_ne_zero b₀ hx0
  have hy0 : s0 π b₀ y ≠ 0 := by
    intro h0
    rw [h0, (LM_eq_bot_iff b₀ 0).mpr rfl, hi] at hLM
    exact WithBot.coe_ne_bot hLM
  obtain ⟨μ, hμ⟩ := (hU (π y.1) ⟨y.1, hy, rfl⟩).2 y.2.1 y.2.2 hy0
  obtain ⟨c, hc⟩ := D.ρ_surj (LC b₀ (s0 π b₀ x) * ↑μ⁻¹)
  have hcLC : LC b₀ (s0 π b₀ x) = ρ c * LC b₀ (s0 π b₀ y) := by
    rw [hc, show LC b₀ (s0 π b₀ y) = ↑μ from hμ.symm, mul_assoc, Units.inv_mul, mul_one]
  refine ⟨c, hcLC, ?_⟩
  have hiy : LM b₀ (s0 π b₀ y) = i := hLM ▸ hi
  have hrepr : ∀ z, LM b₀ (s0 π b₀ z) = i → LC b₀ (s0 π b₀ z) = b₀.repr (s0 π b₀ z) i := by
    intro z hz; simp [LC, hz]
  have hlt : LM b₀ (s0 π b₀ x - ρ c • s0 π b₀ y) < i := by
    refine LM_sub_lt b₀ hi hiy (ρ c) ?_
    rw [← hrepr x hi, ← hrepr y hiy]; exact hcLC
  have hS0 := UGB.UnitalGroebner.BuchbergerConverse.sPolysReduce_of_isGroebnerBasis b₀ hG
    (π x.1, x.2.1, x.2.2) (π y.1, y.2.1, y.2.2) ⟨x.1, hx, rfl⟩ ⟨y.1, hy, rfl⟩ (ρ c) hx0
    hLM hcLC
  obtain ⟨m, hm, hmπ⟩ := D.exists_lift_lowSpan G _ hS0
  refine ⟨m, ?_, ?_⟩
  · rw [Finsupp.mem_supported] at hm ⊢
    intro z hz
    exact ⟨(hm hz).1, fun h0 => ((hm hz).2 h0).trans_lt (hi ▸ hlt)⟩
  · refine mem_smul_of_noTorsion D hT (hI ?_) ?_
    · refine sub_mem (sub_mem (sw_mem_idealSpan hx)
        (Submodule.smul_mem _ _ (sw_mem_idealSpan hy))) (linearCombination_mem_idealSpan ?_)
      intro z hz
      exact ((Finsupp.mem_supported _ _).mp hm hz).1
    · rw [map_sub, map_sub, hmπ, D.π_smul, D.π_sw, D.π_sw]
      exact sub_self _

end UGB.Adic
