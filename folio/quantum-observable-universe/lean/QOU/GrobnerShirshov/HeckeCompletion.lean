import QOU.GrobnerShirshov.HeckeGS

/-!
# The Bokut–Shiao completion, and the fact that the counterexample *is* the missing rule

`HeckeGS.lean` §4e refutes `hecke_is_gs_basis`: at `n = 4` the overlap of the
Yang–Baxter rule for `(σ₂, σ₃)` with the far-commutation rule for `(σ₃, σ₁)`,
over the ambient word `σ₃σ₂σ₃σ₁`, has S-polynomial

  `σ₂σ₃σ₂σ₁ − σ₃σ₂σ₁σ₃`

and both words are irreducible for `heckeRewritingSystem`. That module also says
what is missing — Bokut & Shiao complete the presentation with the family

  `σᵢ σᵢ₋₁ ⋯ σⱼ σᵢ → σᵢ₋₁ σᵢ σᵢ₋₁ ⋯ σⱼ`   (`j ≤ i − 1`)

This file makes that family a definition and checks the claim that connects the
two: **the refuting S-polynomial is, up to sign, exactly the missing rule at
`(i, j) = (3, 1)`.** `bsWord₁ 3 1 = σ₃σ₂σ₁σ₃` and `bsWord₂ 2 3 1 = σ₂σ₃σ₂σ₁` are
precisely `NotAGSBasis.w₂` and `NotAGSBasis.w₁`. So for the completed system the
S-polynomial is no longer a normal form (`spoly_not_isNormalForm_completed`), and
the specific obstruction §4e exhibits is gone.

## The family carries no `q`

Unlike the quadratic relation, the Bokut–Shiao words need no deformation: the
identity is a *braid-group* identity, provable from the braid and
far-commutation relations alone, with the quadratic relation never used. Two
lines, in the algebra:

  `σᵢ σᵢ₋₁ ⋯ σⱼ σᵢ = σᵢ σᵢ₋₁ σᵢ σᵢ₋₂ ⋯ σⱼ`   (σᵢ commutes past σᵢ₋₂ … σⱼ)
  `                = σᵢ₋₁ σᵢ σᵢ₋₁ σᵢ₋₂ ⋯ σⱼ`   (braid)

so the rule is the same two-term shape as `yangBaxterRelation`, which it
subsumes at `j = i − 1`.

## Attribution

Bokut & Shiao [bokut2001] give this family for the Coxeter group (`q = 1`).
For the Iwahori–Hecke algebra itself, the completed system — quadratic rule,
far commutation, and `T_{i+1,j} T_{i+1} − T_i T_{i+1,j}` (`i ≥ j`) — is proved
to be a Gröbner–Shirshov basis by Kang, Lee, Lee & Oh [kangleeleeoh2002],
Prop. 4.3 (pp. 275–276), in the convention `T² = (q − 1)T + q`, which matches
`σ² = (Q − Q⁻¹)σ + 1` under `q = Q²`, `T = Qσ`.
-- Ref: [kangleeleeoh2002] https://doi.org/10.1016/S0021-8693(02)00071-6

## Indices

`bokutShiaoRelation` takes `i'`, `i`, `j` with `i'` standing for `i − 1`,
related by the side condition `i'.val + 1 = i.val` carried on the enumeration
rather than by `Fin` arithmetic. That keeps every word here free of subtraction
and every membership proof in the same `flatMap`/`filterMap` shape the existing
system uses.

## What is established here

Both of the harder statements this section once listed as open are now proved.
**Read this list, not a memory of it** — the heading said "what is *not*
established" long after the second item had landed 18,663 lines below, with the
first already marked DONE, and a reader who stopped here concluded the opposite
of what the file proves (bean `qou-nk5h`).

* **The general leading monomial (§4h).**
  `bokutShiaoRelation_lm : lm (bokutShiaoRelation i' i j) = bsWord₁ i j`, via
  `descWord_cons : descWord i j = ⟨i⟩ :: descWord i' j`. As predicted, no length
  computation was needed: the cons lemma gives both words a visible common tail
  (`σᵢ :: (w ++ [σᵢ])` against `σᵢ₋₁ :: σᵢ :: w`, same `w`), so the lengths agree
  by `simp` and the comparison is one `List.Lex.rel` on the first letter.
  `descWord_cons` reduces to a statement about `List.finRange n` being
  `Pairwise (· < ·)`: once the head is `i` every later index exceeds it and both
  filters annihilate the tail, and before the head is reached the two predicates
  agree because `a < i = i' + 1` forces `a ≤ i'`.
* **The completed system IS a Gröbner–Shirshov basis (§4bw).**
  `heckeCompleted_isGrobnerShirshovBasis`, **unconditional**, for every `n` and
  every `HeckeParams`. This was the harder half — it needed the overlap analysis
  re-run against the completed rule set, a strictly larger set of compositions
  since the new family overlaps itself, and resolving the §4e overlap alone was
  necessary but not sufficient. The remaining `hdeep` obligation of
  `heckeCompleted_isGrobnerShirshovBasis_of_deep` (§4bn) is discharged by
  `deep_selfOverlap_resolves` (§4bw).

## What is still assumed

One thing, and it is **not** the criterion above:

* **Nothing, since 2026-11-20.** `heckeCompleted_normalForm_unique` and
  `heckeCompleted_threading_cost_unique` (§4bx) route through
  `normal_form_unique`, which used to ride on the axiom `local_confluence`.
  That axiom was false as stated (structural common reduct); it is now a
  theorem up to `CoeffEq`, from the Diamond Lemma proved in `DiamondLemma.lean`
  (bean qou-lc7q), and the two results are restated up to `CoeffEq`.

Beans qou-auq3, qou-nk5h.
-/

namespace QOU.GrobnerShirshov.Hecke
open UGB.GrobnerShirshov

/-! ## §4f  The completion family -/

/-- The descending word `σᵢ σᵢ₋₁ ⋯ σⱼ`, built by filtering `List.finRange n`
so that no index arithmetic is needed. Empty when `i < j`. -/
def descWord {n : ℕ} (i j : Fin n) : Monomial (HeckeGen n) :=
  ((List.finRange n).filter
      (fun k => decide (j.val ≤ k.val ∧ k.val ≤ i.val))).reverse.map
    (fun k => (⟨k⟩ : HeckeGen n))

/-- `σᵢ σᵢ₋₁ ⋯ σⱼ σᵢ` — the left-hand side of the Bokut–Shiao rule, and (for
`j < i`) its leading monomial. -/
def bsWord₁ {n : ℕ} (i j : Fin n) : Monomial (HeckeGen n) :=
  descWord i j ++ [⟨i⟩]

/-- `σᵢ₋₁ σᵢ σᵢ₋₁ ⋯ σⱼ` — the right-hand side. `i'` stands for `i − 1`. -/
def bsWord₂ {n : ℕ} (i' i j : Fin n) : Monomial (HeckeGen n) :=
  ⟨i'⟩ :: ⟨i⟩ :: descWord i' j

/-- **The Bokut–Shiao rule** `σᵢσᵢ₋₁⋯σⱼσᵢ − σᵢ₋₁σᵢσᵢ₋₁⋯σⱼ`, with `i'` standing
for `i − 1`. Undeformed: see the module docstring. -/
noncomputable def bokutShiaoRelation {n : ℕ} (i' i j : Fin n) :
    ReductionRule (HeckeGen n) ℝ where
  relation := AlgElement.ofTerms [
    (bsWord₁ i j, 1),
    (bsWord₂ i' i j, -1)
  ]
  nonzero := AlgElement.ofTerms_support_nonempty (by simp)

/-- The Hecke rewriting system **completed** with the Bokut–Shiao family.
Every rule of `heckeRewritingSystem` is kept, so every membership and
leading-monomial fact proved there still applies verbatim; the new block adds
`bokutShiaoRelation i' i j` for each `i' + 1 = i` and `j ≤ i'`. -/
noncomputable def heckeCompletedRules (n : ℕ) (hp : HeckeParams) :
    List (ReductionRule (HeckeGen n) ℝ) :=
    heckeRules n hp ++
    ((List.finRange n).flatMap (fun i =>
      (List.finRange n).flatMap (fun i' =>
        (List.finRange n).filterMap (fun j =>
          if i'.val + 1 = i.val ∧ j.val ≤ i'.val then
            some (bokutShiaoRelation i' i j) else none))))

/-- The completed Hecke rewriting system: `heckeCompletedRules` as a
`RewritingSystem`. -/
noncomputable def heckeCompletedRewritingSystem
    (n : ℕ) (hn : 0 < n) (hp : HeckeParams) : RewritingSystem (HeckeGen n) ℝ :=
  .ofList (heckeCompletedRules n hp) fun h =>
    heckeRules_ne_nil n hn hp (List.append_eq_nil_iff.mp h).1

/-! ## §4g  The refuting overlap, against the completed system

Everything below is about the very composition `NotAGSBasis.oc` that refutes the
uncompleted system, so the two sections are directly comparable. -/

namespace Completion

open NotAGSBasis

/-- The Bokut–Shiao rule at `(i, j) = (3, 1)`: `σ₃σ₂σ₁σ₃ → σ₂σ₃σ₂σ₁`. -/
noncomputable def bs31 : ReductionRule (HeckeGen 4) ℝ :=
  bokutShiaoRelation 2 3 1

/-- Its left-hand word is `w₂`, one of the two words §4e shows irreducible. -/
theorem bsWord₁_31 : bsWord₁ (3 : Fin 4) (1 : Fin 4) = w₂ := by decide

/-- Its right-hand word is `w₁`, the other one. -/
theorem bsWord₂_231 : bsWord₂ (2 : Fin 4) (3 : Fin 4) (1 : Fin 4) = w₁ := by decide

theorem bs31_relation :
    bs31.relation = AlgElement.ofTerms [(w₂, (1 : ℝ)), (w₁, -1)] := by
  show AlgElement.ofTerms
      [(bsWord₁ (3 : Fin 4) (1 : Fin 4), (1 : ℝ)),
       (bsWord₂ (2 : Fin 4) (3 : Fin 4) (1 : Fin 4), -1)] = _
  rw [bsWord₁_31, bsWord₂_231]

/-- `lm(bs31) = σ₃σ₂σ₁σ₃`. Both words have length 4, and deg-lex ranks `σ₃`
above `σ₂`, so the word starting with `σ₃` is the larger. -/
theorem bs31_lm : bs31.lm (heckeOrder 4) = w₂ := by
  apply leadingMonomial_eq_of_max
  · simp [bs31, bokutShiaoRelation, bsWord₁_31, bsWord₂_231, w₁, w₂,
      AlgElement.ofTerms]
  · intro m hm hne
    simp [bs31, bokutShiaoRelation, bsWord₁_31, bsWord₂_231, AlgElement.ofTerms] at hm
    rcases hm with rfl | rfl
    · exact absurd rfl hne
    · exact heckeOrder_lt_of_lex (by simp [w₁, w₂])
        (List.Lex.rel (by simp [HeckeGen.rank]))

theorem bs31_mem (hp : HeckeParams) :
    bs31 ∈ (heckeCompletedRewritingSystem 4 hn4 hp).rules := by
  refine List.mem_append_right _ ?_
  refine List.mem_flatMap.mpr ⟨3, List.mem_finRange 3, ?_⟩
  refine List.mem_flatMap.mpr ⟨2, List.mem_finRange 2, ?_⟩
  exact List.mem_filterMap.mpr ⟨1, List.mem_finRange 1, rfl⟩

/-! ### The S-polynomial's coefficient at `w₂`

§4e proves `spoly.coeff w₁ = 1`. The other word carries `−1`, by the mirror
argument: the Yang–Baxter half of the S-polynomial has shape `_ ++ [σ₁]` and
`w₂` ends in `σ₃`, so that half contributes nothing; the far-commutation half
has shape `[σ₃, σ₂] ++ _` and contributes `σ₁σ₃`'s coefficient, which is `−1`. -/

theorem spoly_coeff_w₂ : oc.spoly.coeff w₂ = -1 := by
  have h1 : w₂ = [⟨3⟩, ⟨2⟩] ++ [⟨1⟩, ⟨3⟩] ++ ([] : Monomial (HeckeGen 4)) := by
    simp [w₂]
  have h2 : (AlgElement.contextMul [] yb.relation [⟨1⟩]).coeff w₂ = 0 := by
    refine AlgElement.contextMul_coeff_of_not_shape _ (fun w => fun hc => ?_)
    -- `w₂` ends in `σ₃`, every word of this shape ends in `σ₁`.
    have hrev := congrArg List.reverse hc
    simp [w₂] at hrev
  simp only [OverlapComposition.spoly, AlgElement.sub_coeff, AlgElement.smul_coeff]
  show fc.lc (heckeOrder 4) * (AlgElement.contextMul [] yb.relation [⟨1⟩]).coeff w₂
      - yb.lc (heckeOrder 4)
        * (AlgElement.contextMul [⟨3⟩, ⟨2⟩] fc.relation []).coeff w₂ = -1
  rw [h2, fc_lc, yb_lc, h1, AlgElement.contextMul_coeff_middle]
  simp [fc, farCommRelation, AlgElement.ofTerms_coeff]

/-- **The completed system reduces the S-polynomial that refutes the
uncompleted one.** `w₂` carries a non-zero coefficient and is the leading
monomial of `bs31`, hence an infix of itself — so the S-polynomial is not a
normal form, and the obstruction of §4e is gone.

Contrast `NotAGSBasis.spoly_isNormalForm`, which is the same S-polynomial
against `heckeRewritingSystem`. -/
theorem spoly_not_isNormalForm_completed (hp : HeckeParams) :
    ¬ isNormalForm (heckeOrder 4) (heckeCompletedRewritingSystem 4 hn4 hp)
        oc.spoly := by
  intro hnf
  refine hnf bs31 (bs31_mem hp) w₂ (by rw [spoly_coeff_w₂]; norm_num) ?_
  rw [bs31_lm]

/-! ### The refuting overlap **resolves** in the completed system

`spoly_not_isNormalForm_completed` says only that the S-polynomial is no longer
irreducible. The Gröbner–Shirshov condition asks for more — that it *reduces to
zero* — and here it does, in a single step, for a reason worth seeing:

    oc.spoly       =  w₁ − w₂        (§4e: coeff w₁ = 1, coeff w₂ = −1)
    bs31.relation  =  w₂ − w₁        (bsWord₁ 3 1 = w₂, bsWord₂ 2 3 1 = w₁)

They are negatives of each other. So one application of `bs31` in empty context
with coefficient `−1` annihilates it exactly. The obstruction and its repair are
the same two words with opposite signs. -/

theorem bs31_lc : bs31.lc (heckeOrder 4) = 1 := by
  show bs31.relation.coeff (bs31.lm (heckeOrder 4)) = 1
  rw [bs31_lm, bs31_relation]
  simp [AlgElement.ofTerms_coeff, w₁, w₂]

/-- `w₁`, `w₂` and the ambient word `σ₃σ₂σ₃σ₁` are three distinct words. -/
theorem three_words_distinct :
    w₁ ≠ w₂ ∧ oc.word ≠ w₁ ∧ oc.word ≠ w₂ := by
  refine ⟨by decide, ?_, ?_⟩
  · show ([⟨3⟩, ⟨2⟩, ⟨3⟩, ⟨1⟩] : Monomial (HeckeGen 4)) ≠ w₁
    decide
  · show ([⟨3⟩, ⟨2⟩, ⟨3⟩, ⟨1⟩] : Monomial (HeckeGen 4)) ≠ w₂
    decide

/-- The S-polynomial and the Bokut–Shiao relation cancel coefficient by
coefficient. -/
theorem spoly_add_relation_eq_zero (m : Monomial (HeckeGen 4)) :
    oc.spoly.coeff m + bs31.relation.coeff m = 0 := by
  obtain ⟨h12, hw1, hw2⟩ := three_words_distinct
  by_cases h : oc.spoly.coeff m = 0
  · rw [h, zero_add, bs31_relation]
    have hm1 : m ≠ w₁ := by rintro rfl; rw [spoly_coeff_w₁] at h; exact one_ne_zero h
    have hm2 : m ≠ w₂ := by
      rintro rfl; rw [spoly_coeff_w₂] at h; exact absurd h (by norm_num)
    simp [AlgElement.ofTerms_coeff, Ne.symm hm1, Ne.symm hm2]
  · rcases spoly_support m (by exact h) with rfl | rfl | rfl
    · rw [spoly_coeff_w₁, bs31_relation]
      simp [AlgElement.ofTerms_coeff, Ne.symm h12]
    · rw [spoly_coeff_w₂, bs31_relation]
      simp [AlgElement.ofTerms_coeff, h12]
    · exact absurd (OverlapComposition.spoly_coeff_word_eq_zero oc) h

/-- **The overlap that refutes the uncompleted system resolves in the completed
one** — one step, to zero.

This is the Gröbner–Shirshov condition for this composition, and it is strictly
stronger than `spoly_not_isNormalForm_completed`: not merely "reducible" but
"reduces to zero". Contrast `NotAGSBasis.spoly_isNormalForm`, which is the same
S-polynomial against `heckeRewritingSystem` and cannot be reduced at all. -/
theorem refuting_overlap_resolves (hp : HeckeParams) :
    SingleStepReduction (heckeOrder 4) (heckeCompletedRewritingSystem 4 hn4 hp)
      oc.spoly AlgElement.zero := by
  refine ⟨bs31, bs31_mem hp, [], [], -1, ?_, ?_, ?_⟩
  · rw [bs31_lm]
    show oc.spoly.coeff w₂ ≠ 0
    rw [spoly_coeff_w₂]; norm_num
  · rw [bs31_lm, bs31_lc]
    show (-1 : ℝ) * 1 = oc.spoly.coeff w₂
    rw [spoly_coeff_w₂]; norm_num
  · intro m
    show (0 : ℝ) = oc.spoly.coeff m - (-1) * (AlgElement.contextMul [] bs31.relation []).coeff m
    have hctx : (AlgElement.contextMul [] bs31.relation []).coeff m
        = bs31.relation.coeff m := by
      have : m = [] ++ m ++ ([] : Monomial (HeckeGen 4)) := by simp
      rw [this, AlgElement.contextMul_coeff_middle]
      simp
    rw [hctx]
    have := spoly_add_relation_eq_zero m
    linarith

end Completion

/-! ## §4h  The general leading monomial

The cons lemma the module docstring names as the one thing missing. With it,
`bokutShiaoRelation_lm` needs no length computation: both words acquire a visible
common tail and the deg-lex comparison is one `List.Lex.rel` on the first letter. -/

/-- `List.finRange n` is `Pairwise (· < ·)`, so once the head is `i` every later
index exceeds it and both filters annihilate the tail; before the head is reached
the two predicates agree, because `a < i = i' + 1` forces `a ≤ i'`. -/
theorem filter_desc_cons {n : ℕ} {i' i j : Fin n}
    (hi : i'.val + 1 = i.val) (hj : j.val ≤ i'.val) :
    ∀ l : List (Fin n), l.Pairwise (fun a b => a.val < b.val) → i ∈ l →
      l.filter (fun k => decide (j.val ≤ k.val ∧ k.val ≤ i.val))
        = l.filter (fun k => decide (j.val ≤ k.val ∧ k.val ≤ i'.val)) ++ [i] := by
  intro l
  induction l with
  | nil => intro _ hm; simp at hm
  | cons a t ih =>
    intro hp hm
    rw [List.pairwise_cons] at hp
    obtain ⟨halt, hpt⟩ := hp
    rcases List.mem_cons.mp hm with hai | hmt
    · -- the head is `i`; every later index is strictly larger, so both tails die
      subst hai
      have h1 : t.filter (fun k => decide (j.val ≤ k.val ∧ k.val ≤ i.val)) = [] := by
        refine List.filter_eq_nil_iff.mpr (fun b hb hd => ?_)
        have := halt b hb
        have hd' := of_decide_eq_true hd
        omega
      have h2 : t.filter (fun k => decide (j.val ≤ k.val ∧ k.val ≤ i'.val)) = [] := by
        refine List.filter_eq_nil_iff.mpr (fun b hb hd => ?_)
        have := halt b hb
        have hd' := of_decide_eq_true hd
        omega
      simp only [List.filter_cons, h1, h2, decide_eq_true_eq]
      rw [if_pos (by omega : j.val ≤ i.val ∧ i.val ≤ i.val),
        if_neg (by omega : ¬ (j.val ≤ i.val ∧ i.val ≤ i'.val))]
      rfl
    · -- the head is below `i`, so the two predicates agree on it
      have hlt : a.val < i.val := halt i hmt
      simp only [List.filter_cons, decide_eq_true_eq]
      by_cases hpos : j.val ≤ a.val ∧ a.val ≤ i.val
      · rw [if_pos hpos, if_pos (by omega : j.val ≤ a.val ∧ a.val ≤ i'.val)]
        simp only [List.cons_append]
        exact congrArg (a :: ·) (ih hpt hmt)
      · rw [if_neg hpos, if_neg (by omega : ¬ (j.val ≤ a.val ∧ a.val ≤ i'.val))]
        exact ih hpt hmt

/-- **The cons lemma**: dropping the top index drops the first letter. -/
theorem descWord_cons {n : ℕ} {i' i j : Fin n}
    (hi : i'.val + 1 = i.val) (hj : j.val ≤ i'.val) :
    descWord i j = (⟨i⟩ : HeckeGen n) :: descWord i' j := by
  simp only [descWord, filter_desc_cons hi hj (List.finRange n)
    (List.pairwise_lt_finRange n) (List.mem_finRange i),
    List.reverse_append, List.reverse_cons, List.reverse_nil, List.nil_append,
    List.singleton_append, List.map_cons]

/-- Both Bokut–Shiao words in cons form, sharing a visible tail. This is what
makes the leading-monomial comparison a one-letter lex step with no length
arithmetic: `σᵢ :: (w ++ [σᵢ])` against `σᵢ₋₁ :: σᵢ :: w`, same `w`. -/
theorem bsWord₁_cons {n : ℕ} {i' i j : Fin n}
    (hi : i'.val + 1 = i.val) (hj : j.val ≤ i'.val) :
    bsWord₁ i j = (⟨i⟩ : HeckeGen n) :: (descWord i' j ++ [⟨i⟩]) := by
  simp [bsWord₁, descWord_cons hi hj]

/-- **The general leading monomial** `lm(bokutShiaoRelation i' i j) = bsWord₁ i j`.

Both words have length `|descWord i' j| + 2` — visible from `bsWord₁_cons`, with
no length computation — and deg-lex ranks `σᵢ` above `σᵢ₋₁`, so the word starting
with `σᵢ` is the larger. Compare `Completion.bs31_lm`, which is this at
`(i', i, j) = (2, 3, 1)` and was proved by `fin_cases` before this existed. -/
theorem bokutShiaoRelation_lm {n : ℕ} {i' i j : Fin n}
    (hi : i'.val + 1 = i.val) (hj : j.val ≤ i'.val) :
    (bokutShiaoRelation i' i j).lm (heckeOrder n) = bsWord₁ i j := by
  apply leadingMonomial_eq_of_max
  · simp [bokutShiaoRelation, AlgElement.ofTerms]
  · intro m hm hne
    simp [bokutShiaoRelation, AlgElement.ofTerms] at hm
    rcases hm with rfl | rfl
    · exact absurd rfl hne
    · refine heckeOrder_lt_of_lex ?_ ?_
      · simp [bsWord₁_cons hi hj, bsWord₂]
      · rw [bsWord₁_cons hi hj]
        exact List.Lex.rel (by simp only [HeckeGen.rank]; omega)

/-! ## §4j  The family subsumes Yang–Baxter

At `j = i − 1` the Bokut–Shiao words are the braid words. So the completed
system's Yang–Baxter rules are not new information relative to the family — which
matters for the overlap analysis ahead, since it means YB × BS overlaps are a
special case of BS × BS rather than a separate family to enumerate. -/

/-- The filter that defines `descWord i i` keeps exactly the one index `i`:
everything after `i` in a `Pairwise (· < ·)` list exceeds it, and everything
before it is below. Same shape as `filter_desc_cons`. -/
theorem filter_desc_self {n : ℕ} (i : Fin n) :
    ∀ l : List (Fin n), l.Pairwise (fun a b => a.val < b.val) → i ∈ l →
      l.filter (fun k => decide (i.val ≤ k.val ∧ k.val ≤ i.val)) = [i] := by
  intro l
  induction l with
  | nil => intro _ hm; simp at hm
  | cons a t ih =>
    intro hp hm
    rw [List.pairwise_cons] at hp
    obtain ⟨halt, hpt⟩ := hp
    rcases List.mem_cons.mp hm with hai | hmt
    · subst hai
      have h1 : t.filter (fun k => decide (i.val ≤ k.val ∧ k.val ≤ i.val)) = [] := by
        refine List.filter_eq_nil_iff.mpr (fun b hb hd => ?_)
        have := halt b hb
        have hd' := of_decide_eq_true hd
        omega
      simp only [List.filter_cons, h1, decide_eq_true_eq]
      rw [if_pos (by omega : i.val ≤ i.val ∧ i.val ≤ i.val)]
    · have hlt : a.val < i.val := halt i hmt
      simp only [List.filter_cons, decide_eq_true_eq]
      rw [if_neg (by omega : ¬ (i.val ≤ a.val ∧ a.val ≤ i.val))]
      exact ih hpt hmt

/-- The descending word from `i` down to `i` is the single letter `σᵢ`. -/
theorem descWord_self {n : ℕ} (i : Fin n) : descWord i i = [(⟨i⟩ : HeckeGen n)] := by
  simp only [descWord, filter_desc_self i (List.finRange n)
    (List.pairwise_lt_finRange n) (List.mem_finRange i),
    List.reverse_cons, List.reverse_nil, List.nil_append, List.map_cons, List.map_nil]

/-- At `j = i − 1` the left Bokut–Shiao word is the braid word `σᵢσᵢ₋₁σᵢ`. -/
theorem bsWord₁_at_pred {n : ℕ} {i' i : Fin n} (hi : i'.val + 1 = i.val) :
    bsWord₁ i i' = [(⟨i⟩ : HeckeGen n), ⟨i'⟩, ⟨i⟩] := by
  rw [bsWord₁, descWord_cons hi (le_refl _), descWord_self]
  rfl

/-- …and the right one is `σᵢ₋₁σᵢσᵢ₋₁`.

Note this needs **no** relation between `i'` and `i`: `bsWord₂ i' i j` is
`σᵢ₋₁ σᵢ` followed by `descWord i' j`, so at `j = i'` the tail collapses by
`descWord_self` whatever `i` is. It is the *left* word that needs `i' + 1 = i`,
because that is where `descWord_cons` is used. -/
theorem bsWord₂_at_pred {n : ℕ} (i' i : Fin n) :
    bsWord₂ i' i i' = [(⟨i'⟩ : HeckeGen n), ⟨i⟩, ⟨i'⟩] := by
  rw [bsWord₂, descWord_self]

/-- **The Bokut–Shiao rule at `j = i − 1` is the Yang–Baxter rule**, up to the
sign convention: its relation is `σᵢσᵢ₋₁σᵢ − σᵢ₋₁σᵢσᵢ₋₁`, and
`yangBaxterRelation i' i` is the negative of that.

So the family really does extend the presentation rather than sit beside it, and
the two rules share a leading monomial (`bokutShiao_lm_eq_yangBaxter_lm`). -/
theorem bokutShiaoRelation_at_pred {n : ℕ} {i' i : Fin n} (hi : i'.val + 1 = i.val) :
    (bokutShiaoRelation i' i i').relation
      = AlgElement.ofTerms [([⟨i⟩, ⟨i'⟩, ⟨i⟩], (1 : ℝ)), ([⟨i'⟩, ⟨i⟩, ⟨i'⟩], -1)] := by
  show AlgElement.ofTerms [(bsWord₁ i i', (1 : ℝ)), (bsWord₂ i' i i', -1)] = _
  rw [bsWord₁_at_pred hi, bsWord₂_at_pred i' i]

/-- Both rules lead on `σᵢσᵢ₋₁σᵢ` — deg-lex ranks `σᵢ` above `σᵢ₋₁`, so the word
starting with the larger generator wins, exactly as in `yangBaxterRelation_lm`. -/
theorem bokutShiao_lm_eq_yangBaxter_lm {n : ℕ} {i' i : Fin n} (hi : i'.val + 1 = i.val) :
    (bokutShiaoRelation i' i i').lm (heckeOrder n)
      = (yangBaxterRelation i' i).lm (heckeOrder n) := by
  rw [bokutShiaoRelation_lm hi (le_refl _), bsWord₁_at_pred hi,
    yangBaxterRelation_lm i' i (by omega)]

/-! ## §4i  Every rule of the completed system, classified

The analogue of `heckeRewritingSystem_lm_cases` for the completed system. That
classification is what §4e's irreducibility machinery runs on — `no_rule_infix_w₁`
and friends dispatch on it — so the completed system needs its own before any of
that can be redone against it.

Two levels, and the difference between them is load-bearing here in a way it is
not for the uncompleted system. `mem_heckeCompletedRewritingSystem_rules` inverts
membership to the **rule**; `heckeCompletedRewritingSystem_lm_cases` inverts it
only as far as the rule's **leading monomial**, and is now a corollary of the
first. §4j is exactly the reason the weaker one cannot stand in for the stronger:
`bokutShiao_lm_eq_yangBaxter_lm` puts `bokutShiaoRelation i' i i'` and
`yangBaxterRelation i' i` on one leading monomial, so in this system the lm does
not determine the rule. Anything phrased through `OverlapComposition.spoly` —
which is computed from `rule.relation` and `rule.lc` — therefore needs the
rule-level inversion; the criterion's `overlap_resolves` is such a statement. -/

/-- **Every rule of `heckeCompletedRewritingSystem` is one of four relations**,
with its indices and its side condition. The inversion of `heckeRelation_mem` and
its three siblings, and the rule-level strengthening of
`heckeCompletedRewritingSystem_lm_cases` below. -/
theorem mem_heckeCompletedRewritingSystem_rules {n : ℕ} (hn : 0 < n) (hp : HeckeParams)
    {r : ReductionRule (HeckeGen n) ℝ}
    (hr : r ∈ (heckeCompletedRewritingSystem n hn hp).rules) :
    (∃ i : Fin n, r = heckeRelation i hp)
    ∨ (∃ i j : Fin n, j.val = i.val + 1 ∧ r = yangBaxterRelation i j)
    ∨ (∃ i j : Fin n, j.val + 1 < i.val ∧ r = farCommRelation i j)
    ∨ (∃ i' i j : Fin n, i'.val + 1 = i.val ∧ j.val ≤ i'.val
        ∧ r = bokutShiaoRelation i' i j) := by
  simp only [heckeCompletedRewritingSystem, RewritingSystem.mem_ofList_rules, heckeCompletedRules, List.mem_append] at hr
  rcases hr with hbase | hbs
  · rcases mem_heckeRewritingSystem_rules hn hp hbase with h | h | h
    · exact Or.inl h
    · exact Or.inr (Or.inl h)
    · exact Or.inr (Or.inr (Or.inl h))
  · simp only [List.mem_flatMap, List.mem_filterMap, List.mem_finRange,
      true_and] at hbs
    obtain ⟨i, i', j, hj⟩ := hbs
    by_cases hc : i'.val + 1 = i.val ∧ j.val ≤ i'.val
    · simp only [if_pos hc] at hj
      exact Or.inr (Or.inr (Or.inr ⟨i', i, j, hc.1, hc.2,
        (Option.some.injEq _ _ ▸ hj).symm⟩))
    · simp only [if_neg hc] at hj
      cases hj

/-- **Every rule of `heckeCompletedRewritingSystem` is one of four families**, and
its leading monomial is the explicit word listed here. The first three cases are
`heckeRewritingSystem_lm_cases` verbatim, since the completed system keeps every
original rule; the fourth is the Bokut–Shiao family, via the general
`bokutShiaoRelation_lm`. -/
theorem heckeCompletedRewritingSystem_lm_cases {n : ℕ} (hn : 0 < n) (hp : HeckeParams)
    (r : ReductionRule (HeckeGen n) ℝ)
    (hr : r ∈ (heckeCompletedRewritingSystem n hn hp).rules) :
    (∃ i : Fin n, r.lm (heckeOrder n) = [⟨i⟩, ⟨i⟩]) ∨
    (∃ i j : Fin n, j.val = i.val + 1 ∧ r.lm (heckeOrder n) = [⟨j⟩, ⟨i⟩, ⟨j⟩]) ∨
    (∃ i j : Fin n, j.val + 1 < i.val ∧ r.lm (heckeOrder n) = [⟨i⟩, ⟨j⟩]) ∨
    (∃ i' i j : Fin n, i'.val + 1 = i.val ∧ j.val ≤ i'.val ∧
        r.lm (heckeOrder n) = bsWord₁ i j) := by
  rcases mem_heckeCompletedRewritingSystem_rules hn hp hr with
    ⟨i, rfl⟩ | ⟨i, j, hj, rfl⟩ | ⟨i, j, hj, rfl⟩ | ⟨i', i, j, h₁, h₂, rfl⟩
  · exact Or.inl ⟨i, heckeRelation_lm i hp⟩
  · exact Or.inr (Or.inl ⟨i, j, hj, yangBaxterRelation_lm i j (by omega)⟩)
  · exact Or.inr (Or.inr (Or.inl ⟨i, j, hj, farCommRelation_lm i j (by omega)⟩))
  · exact Or.inr (Or.inr (Or.inr ⟨i', i, j, h₁, h₂, bokutShiaoRelation_lm h₁ h₂⟩))

/-- No rule of the completed system has an empty leading monomial — the
non-degeneracy `gs_basis_of_empty_lm` shows is essential, re-established for the
larger rule set. The Bokut–Shiao words are never empty: `bsWord₁ i j` ends in
`σᵢ`. -/
theorem heckeCompletedRewritingSystem_lm_ne_nil {n : ℕ} (hn : 0 < n) (hp : HeckeParams)
    (r : ReductionRule (HeckeGen n) ℝ)
    (hr : r ∈ (heckeCompletedRewritingSystem n hn hp).rules) :
    r.lm (heckeOrder n) ≠ [] := by
  rcases heckeCompletedRewritingSystem_lm_cases hn hp r hr with
    ⟨i, h⟩ | ⟨i, j, -, h⟩ | ⟨i, j, -, h⟩ | ⟨i', i, j, -, -, h⟩ <;> rw [h] <;>
    simp [bsWord₁]

/-! ## §4k  The overlap set of the completed system, enumerated

§4g resolves **one** overlap. Completeness needs every one of them, and until now
"how many are there" was prose: four families, and the new family overlaps
itself — a shape, not a number. This section produces the number.

An `OverlapComposition` is pinned by three words: `lm₁ = left ++ overlap`,
`lm₂ = overlap ++ right`, `overlap ≠ []`. The *rules* never enter, only their
leading monomials — so once those are a list, the overlap shapes are a
computation, and `mem_overlapTriples` is the bridge carrying any composition of
the completed system into that list.

Two rules with the same leading monomial give the same shape, and §4j says that
is not hypothetical: at `j = i − 1` the Bokut–Shiao and Yang–Baxter rules lead on
the same word. `completedLMSet` deduplicates, so `overlapTriples` counts
*shapes*; the rule-level multiplicity at those three words is a separate
question.

At `n = 4` the numbers are **16 rules, 13 distinct leading monomials, 58 overlap
shapes** — of which 13 are the degenerate `lm₁ = lm₂` self-pairings with both
contexts empty and 45 have both contexts non-empty. `NotAGSBasis.oc` is one of
the 45. -/

/-- Leading monomials of the quadratic family, `σᵢσᵢ`. -/
def quadLMs (n : ℕ) : List (Monomial (HeckeGen n)) :=
  (List.finRange n).map (fun i => [(⟨i⟩ : HeckeGen n), ⟨i⟩])

/-- Leading monomials of the Yang–Baxter family, `σⱼσᵢσⱼ` with `j = i + 1`
(`yangBaxterRelation_lm`: deg-lex puts the larger generator first). -/
def yangBaxterLMs (n : ℕ) : List (Monomial (HeckeGen n)) :=
  (List.finRange n).flatMap (fun i =>
    (List.finRange n).filterMap (fun j =>
      if j.val = i.val + 1 then some [(⟨j⟩ : HeckeGen n), ⟨i⟩, ⟨j⟩] else none))

/-- Leading monomials of the far-commutation family, `σᵢσⱼ` with `j + 1 < i`. -/
def farCommLMs (n : ℕ) : List (Monomial (HeckeGen n)) :=
  (List.finRange n).flatMap (fun i =>
    (List.finRange n).filterMap (fun j =>
      if j.val + 1 < i.val then some [(⟨i⟩ : HeckeGen n), ⟨j⟩] else none))

/-- Leading monomials of the Bokut–Shiao family, `bsWord₁ i j`.

The rule is indexed by `(i', i, j)` with `i' + 1 = i` and `j ≤ i'`, but its
leading monomial depends only on `(i, j)` and the two side conditions collapse to
`j < i` — so this list has exactly one entry per rule. -/
def bokutShiaoLMs (n : ℕ) : List (Monomial (HeckeGen n)) :=
  (List.finRange n).flatMap (fun i =>
    (List.finRange n).filterMap (fun j =>
      if j.val < i.val then some (bsWord₁ i j) else none))

/-- Every leading monomial of the completed system, as an explicit list, with the
duplicates the four families produce between them still present. -/
def completedLMWords (n : ℕ) : List (Monomial (HeckeGen n)) :=
  quadLMs n ++ yangBaxterLMs n ++ farCommLMs n ++ bokutShiaoLMs n

/-- The *distinct* leading monomials. §4j is why this is shorter than
`completedLMWords`. -/
def completedLMSet (n : ℕ) : List (Monomial (HeckeGen n)) :=
  (completedLMWords n).dedup

/-- **Soundness of the enumeration**: every rule of the completed system leads on
a word in the list. This is `heckeCompletedRewritingSystem_lm_cases` with the
existentials discharged into list membership, which is what makes the overlap
count downstream a statement about the actual rule set. -/
theorem heckeCompletedRewritingSystem_lm_mem {n : ℕ} (hn : 0 < n) (hp : HeckeParams)
    (r : ReductionRule (HeckeGen n) ℝ)
    (hr : r ∈ (heckeCompletedRewritingSystem n hn hp).rules) :
    r.lm (heckeOrder n) ∈ completedLMSet n := by
  refine List.mem_dedup.mpr ?_
  rcases heckeCompletedRewritingSystem_lm_cases hn hp r hr with
    ⟨i, h⟩ | ⟨i, j, hji, h⟩ | ⟨i, j, hji, h⟩ | ⟨i', i, j, hi, hj, h⟩
  · exact List.mem_append_left _ (List.mem_append_left _ (List.mem_append_left _
      (List.mem_map.mpr ⟨i, List.mem_finRange i, h.symm⟩)))
  · refine List.mem_append_left _ (List.mem_append_left _ (List.mem_append_right _
      (List.mem_flatMap.mpr ⟨i, List.mem_finRange i,
        List.mem_filterMap.mpr ⟨j, List.mem_finRange j, ?_⟩⟩)))
    rw [if_pos hji, h]
  · refine List.mem_append_left _ (List.mem_append_right _
      (List.mem_flatMap.mpr ⟨i, List.mem_finRange i,
        List.mem_filterMap.mpr ⟨j, List.mem_finRange j, ?_⟩⟩))
    rw [if_pos hji, h]
  · refine List.mem_append_right _
      (List.mem_flatMap.mpr ⟨i, List.mem_finRange i,
        List.mem_filterMap.mpr ⟨j, List.mem_finRange j, ?_⟩⟩)
    rw [if_pos (show j.val < i.val by omega), h]

/-- **The overlap shapes** of the completed system at rank `n`: every triple
`(left, overlap, right)` whose `left ++ overlap` and `overlap ++ right` are both
leading monomials and whose `overlap` is non-empty.

The degenerate shapes are deliberately kept. `OverlapComposition` places no
condition on `left` or `right`, so `left = right = []` (the two rules lead on the
*same* word) is a legal composition, and at the three words of §4j it is an
inhabited one. -/
def overlapTriples (n : ℕ) :
    List (Monomial (HeckeGen n) × Monomial (HeckeGen n) × Monomial (HeckeGen n)) :=
  (completedLMSet n).flatMap (fun a =>
    (completedLMSet n).flatMap (fun b =>
      (a.tails.filter (fun o => !o.isEmpty && o.isPrefixOf b)).map (fun o =>
        (a.take (a.length - o.length), o, b.drop o.length))))

/-- **The bridge.** Any splitting of two leading monomials that meets the
`OverlapComposition` conditions is in the enumerated list. Stated on words rather
than on compositions so that it applies to a composition of *any* two rules with
those leading monomials — including two distinct rules leading on the same
word. -/
theorem mem_overlapTriples {n : ℕ} {a b left o right : Monomial (HeckeGen n)}
    (ha : a ∈ completedLMSet n) (hb : b ∈ completedLMSet n)
    (hne : o ≠ []) (hA : a = left ++ o) (hB : b = o ++ right) :
    (left, o, right) ∈ overlapTriples n := by
  have hlen : a.length - o.length = left.length := by
    rw [hA, List.length_append]; omega
  refine List.mem_flatMap.mpr ⟨a, ha, List.mem_flatMap.mpr ⟨b, hb, ?_⟩⟩
  refine List.mem_map.mpr ⟨o, List.mem_filter.mpr ⟨(List.mem_tails o a).mpr ⟨left, hA.symm⟩, ?_⟩, ?_⟩
  · simp only [Bool.and_eq_true, Bool.not_eq_eq_eq_not, Bool.not_true,
      List.isEmpty_eq_false_iff, List.isPrefixOf_iff_prefix]
    exact ⟨hne, ⟨right, hB.symm⟩⟩
  · rw [hlen, hA, hB, List.take_left', List.drop_left'] <;> rfl

/-! ### The count at `n = 4`

Kernel-checked, no `native_decide`. -/

/-- Sixteen rules — 4 quadratic, 3 Yang–Baxter, 3 far-commutation, 6
Bokut–Shiao. -/
theorem completedLMWords_four_length : (completedLMWords 4).length = 16 := by decide

/-- …but only thirteen distinct leading monomials. The three lost are exactly the
Yang–Baxter words, which §4j identifies with the Bokut–Shiao rules at
`j = i − 1`. -/
theorem completedLMSet_four_length : (completedLMSet 4).length = 13 := by decide

/-- **Fifty-eight overlap shapes at `n = 4`.** The number the completeness proof
has to work through, in place of an estimate. -/
theorem overlapTriples_four_length : (overlapTriples 4).length = 58 := by decide

/-- Thirteen of the fifty-eight are the degenerate self-pairings, one per
leading monomial: `left = right = []`, `overlap = lm₁ = lm₂`. -/
theorem overlapTriples_four_degenerate_count :
    ((overlapTriples 4).filter (fun t => t.1.isEmpty && t.2.2.isEmpty)).length = 13 := by
  decide

/-- The other forty-five have both contexts non-empty. `NotAGSBasis.oc` — the
composition that refutes the uncompleted system — is one of them. -/
theorem overlapTriples_four_proper_count :
    ((overlapTriples 4).filter (fun t => !t.1.isEmpty && !t.2.2.isEmpty)).length = 45 := by
  decide

/-! ## §4l  The degenerate shapes resolve

Thirteen of the fifty-eight shapes are degenerate: both contexts empty, the two
rules leading on the same word. They are still proof obligations —
`OverlapComposition` admits them — and they split in two.

*When the two rules coincide* the S-polynomial is the difference of an element
with itself: `OverlapComposition.spoly_isZero_of_self`, proved in the framework
because nothing about it is Hecke-specific.

*When they do not*, something has to be checked, and at `n = 4` the case is
inhabited: §4j puts the Yang–Baxter rule and the Bokut–Shiao rule at `j = i − 1`
on the same leading monomial `σᵢσᵢ₋₁σᵢ`. It resolves for a sharper reason than
the first case — the two rules are **exact negatives**, and the leading
coefficients are `−1` and `+1`, so the S-polynomial

    lc₂ • YB − lc₁ • BS  =  1 • YB − (−1) • BS  =  YB + BS

vanishes identically. Both orderings of the pair, since the sign flips with them.

Together these cover every degenerate shape at `n = 4`: ten of the thirteen words
carry a single rule, and at the other three the only pair of distinct rules is
the Yang–Baxter/Bokut–Shiao one. That last sentence is a fact about the rule
list, not something proved here — the rule-level converse of
`heckeCompletedRewritingSystem_lm_cases` — so what is machine-checked is the two
mechanisms, not the covering claim. -/

namespace DegenerateYbBs

variable {n : ℕ} {i' i : Fin n}

theorem ne_of_succ (hi : i'.val + 1 = i.val) : i' ≠ i := by
  intro h; subst h; omega

/-- The Yang–Baxter rule leads with coefficient `−1`: deg-lex picks the word
starting with the larger generator, which is the *subtracted* term. -/
theorem yangBaxter_lc (hi : i'.val + 1 = i.val) :
    (yangBaxterRelation i' i).lc (heckeOrder n) = -1 := by
  show (yangBaxterRelation i' i).relation.coeff
    ((yangBaxterRelation i' i).lm (heckeOrder n)) = -1
  rw [yangBaxterRelation_lm i' i (by omega)]
  simp [yangBaxterRelation, AlgElement.ofTerms_coeff, ne_of_succ hi]

/-- The Bokut–Shiao rule at `j = i − 1` leads with coefficient `+1` on the same
word — it is oriented the other way round. -/
theorem bokutShiao_lc (hi : i'.val + 1 = i.val) :
    (bokutShiaoRelation i' i i').lc (heckeOrder n) = 1 := by
  show (bokutShiaoRelation i' i i').relation.coeff
    ((bokutShiaoRelation i' i i').lm (heckeOrder n)) = 1
  rw [bokutShiaoRelation_lm hi (le_refl _), bsWord₁_at_pred hi,
    bokutShiaoRelation_at_pred hi]
  simp [AlgElement.ofTerms_coeff, (ne_of_succ hi).symm]

/-- The two relations sum to zero, coefficient by coefficient. -/
theorem relations_add_eq_zero (hi : i'.val + 1 = i.val) (m : Monomial (HeckeGen n)) :
    (yangBaxterRelation i' i).relation.coeff m
      + (bokutShiaoRelation i' i i').relation.coeff m = 0 := by
  rw [bokutShiaoRelation_at_pred hi]
  show (AlgElement.ofTerms [([(⟨i'⟩ : HeckeGen n), ⟨i⟩, ⟨i'⟩], (1 : ℝ)),
        ([(⟨i⟩ : HeckeGen n), ⟨i'⟩, ⟨i⟩], -1)]).coeff m + _ = 0
  rw [AlgElement.ofTerms_coeff, AlgElement.ofTerms_coeff]
  have hne := ne_of_succ hi
  by_cases h₁ : ([(⟨i'⟩ : HeckeGen n), ⟨i⟩, ⟨i'⟩] : Monomial (HeckeGen n)) = m
  · subst h₁; simp [hne]
  · by_cases h₂ : ([(⟨i⟩ : HeckeGen n), ⟨i'⟩, ⟨i⟩] : Monomial (HeckeGen n)) = m
    · subst h₂; simp [hne, hne.symm]
    · simp [h₁, h₂]

/-- The degenerate composition of the two rules that share a leading monomial,
Yang–Baxter first. -/
noncomputable def ybBsOverlap (hi : i'.val + 1 = i.val) :
    OverlapComposition (HeckeGen n) ℝ (heckeOrder n) where
  rule₁ := yangBaxterRelation i' i
  rule₂ := bokutShiaoRelation i' i i'
  left := []
  overlap := [⟨i⟩, ⟨i'⟩, ⟨i⟩]
  right := []
  lm₁_decomp := by rw [yangBaxterRelation_lm i' i (by omega)]; simp
  lm₂_decomp := by rw [bokutShiaoRelation_lm hi (le_refl _), bsWord₁_at_pred hi]; simp
  overlap_nonempty := by simp

/-- …and the same pair the other way round. -/
noncomputable def bsYbOverlap (hi : i'.val + 1 = i.val) :
    OverlapComposition (HeckeGen n) ℝ (heckeOrder n) where
  rule₁ := bokutShiaoRelation i' i i'
  rule₂ := yangBaxterRelation i' i
  left := []
  overlap := [⟨i⟩, ⟨i'⟩, ⟨i⟩]
  right := []
  lm₁_decomp := by rw [bokutShiaoRelation_lm hi (le_refl _), bsWord₁_at_pred hi]; simp
  lm₂_decomp := by rw [yangBaxterRelation_lm i' i (by omega)]; simp
  overlap_nonempty := by simp

/-- **The Yang–Baxter/Bokut–Shiao S-polynomial is zero.** Not "reduces to zero" —
zero. -/
theorem ybBsOverlap_spoly_isZero (hi : i'.val + 1 = i.val) :
    (ybBsOverlap hi).spoly.isZero := by
  intro m
  show (bokutShiaoRelation i' i i').lc (heckeOrder n)
      * (AlgElement.contextMul [] (yangBaxterRelation i' i).relation []).coeff m
    - (yangBaxterRelation i' i).lc (heckeOrder n)
      * (AlgElement.contextMul [] (bokutShiaoRelation i' i i').relation []).coeff m = 0
  rw [AlgElement.contextMul_nil_nil_coeff, AlgElement.contextMul_nil_nil_coeff,
    bokutShiao_lc hi, yangBaxter_lc hi]
  have := relations_add_eq_zero hi m
  linarith

/-- The other ordering, for the same reason with the signs exchanged. -/
theorem bsYbOverlap_spoly_isZero (hi : i'.val + 1 = i.val) :
    (bsYbOverlap hi).spoly.isZero := by
  intro m
  show (yangBaxterRelation i' i).lc (heckeOrder n)
      * (AlgElement.contextMul [] (bokutShiaoRelation i' i i').relation []).coeff m
    - (bokutShiaoRelation i' i i').lc (heckeOrder n)
      * (AlgElement.contextMul [] (yangBaxterRelation i' i).relation []).coeff m = 0
  rw [AlgElement.contextMul_nil_nil_coeff, AlgElement.contextMul_nil_nil_coeff,
    bokutShiao_lc hi, yangBaxter_lc hi]
  have := relations_add_eq_zero hi m
  linarith

/-- **The Gröbner–Shirshov obligation for these compositions, discharged.** -/
theorem ybBsOverlap_resolves (hn : 0 < n) (hp : HeckeParams) (hi : i'.val + 1 = i.val) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (ybBsOverlap hi).spoly nf ∧ nf.isZero :=
  reducesToNF_self_of_isZero (ybBsOverlap_spoly_isZero hi)

theorem bsYbOverlap_resolves (hn : 0 < n) (hp : HeckeParams) (hi : i'.val + 1 = i.val) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (bsYbOverlap hi).spoly nf ∧ nf.isZero :=
  reducesToNF_self_of_isZero (bsYbOverlap_spoly_isZero hi)

/-! ### The same two rules, as an *inclusion* composition

`IsGrobnerShirshovBasis` has two halves. The inclusion half asks about a rule
whose leading monomial is a factor of another's — and a shared leading monomial
is the degenerate instance of that, with both contexts empty. So the Yang–Baxter
/ Bokut–Shiao pair appears there too, and resolves for the same reason. -/

/-- The inclusion composition of the two rules that share a leading monomial. -/
noncomputable def ybBsInclusion (hi : i'.val + 1 = i.val) :
    InclusionComposition (HeckeGen n) ℝ (heckeOrder n) where
  inner := yangBaxterRelation i' i
  outer := bokutShiaoRelation i' i i'
  left := []
  right := []
  decomposition := by
    rw [bokutShiaoRelation_lm hi (le_refl _), bsWord₁_at_pred hi,
      yangBaxterRelation_lm i' i (by omega)]
    simp

/-- …and the other way round. -/
noncomputable def bsYbInclusion (hi : i'.val + 1 = i.val) :
    InclusionComposition (HeckeGen n) ℝ (heckeOrder n) where
  inner := bokutShiaoRelation i' i i'
  outer := yangBaxterRelation i' i
  left := []
  right := []
  decomposition := by
    rw [bokutShiaoRelation_lm hi (le_refl _), bsWord₁_at_pred hi,
      yangBaxterRelation_lm i' i (by omega)]
    simp

theorem ybBsInclusion_spoly_isZero (hi : i'.val + 1 = i.val) :
    (ybBsInclusion hi).spoly.isZero := by
  refine (ybBsInclusion hi).spoly_isZero_of_scaled rfl rfl ?_
  intro m
  show (yangBaxterRelation i' i).lc (heckeOrder n)
      * (bokutShiaoRelation i' i i').relation.coeff m
    = (bokutShiaoRelation i' i i').lc (heckeOrder n)
      * (yangBaxterRelation i' i).relation.coeff m
  rw [yangBaxter_lc hi, bokutShiao_lc hi]
  have := relations_add_eq_zero hi m
  linarith

theorem bsYbInclusion_spoly_isZero (hi : i'.val + 1 = i.val) :
    (bsYbInclusion hi).spoly.isZero := by
  refine (bsYbInclusion hi).spoly_isZero_of_scaled rfl rfl ?_
  intro m
  show (bokutShiaoRelation i' i i').lc (heckeOrder n)
      * (yangBaxterRelation i' i).relation.coeff m
    = (yangBaxterRelation i' i).lc (heckeOrder n)
      * (bokutShiaoRelation i' i i').relation.coeff m
  rw [yangBaxter_lc hi, bokutShiao_lc hi]
  have := relations_add_eq_zero hi m
  linarith

theorem ybBsInclusion_resolves (hn : 0 < n) (hp : HeckeParams) (hi : i'.val + 1 = i.val) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (ybBsInclusion hi).spoly nf ∧ nf.isZero :=
  reducesToNF_self_of_isZero (ybBsInclusion_spoly_isZero hi)

theorem bsYbInclusion_resolves (hn : 0 < n) (hp : HeckeParams) (hi : i'.val + 1 = i.val) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (bsYbInclusion hi).spoly nf ∧ nf.isZero :=
  reducesToNF_self_of_isZero (bsYbInclusion_spoly_isZero hi)

end DegenerateYbBs

/-! ## §4m  Two structural facts, and what they leave

Both decided by the kernel at `n = 4`. Together they say the remaining work has a
much narrower shape than the enumeration alone suggests.

**Every proper overlap is a single letter.** Not one of the forty-five
non-degenerate shapes overlaps in two or more generators. The reason is visible
in the four families: every leading monomial is *descending after its first
letter* (`σᵢσᵢ`, `σⱼσᵢσⱼ` with `j = i+1`, `σᵢσⱼ` with `j < i`, and `bsWord₁`),
so a suffix of length ≥ 2 ends low-then-high while every prefix of length ≥ 2
starts high-then-low. Only a single letter can be both. Every composition is
therefore "`lm₁` ends with `x`, `lm₂` begins with `x`" — one shared generator.

**The leading monomials form an infix antichain**: none is a proper factor of
another. This is the stronger statement, and it settles the *inclusion* half of
`IsGrobnerShirshovBasis` structurally — `inclusion_contexts_empty` below shows
every inclusion composition of the completed system has both contexts empty,
with no hypothesis about which rules are involved. The inclusion half is then
exactly the shared-leading-monomial case, which `DegenerateYbBs` and
`InclusionComposition.spoly_isZero_of_self` between them handle.

What is left after this section is the forty-five proper overlap shapes, minus
the one #4879 resolved. -/

/-- **Every proper overlap is a single letter.** -/
theorem overlapTriples_four_proper_overlap_length_one :
    ((overlapTriples 4).filter (fun t => !t.1.isEmpty && !t.2.2.isEmpty)).all
      (fun t => t.2.1.length == 1) = true := by decide

/-- **No leading monomial of the completed system is a proper factor of
another.** -/
theorem completedLMSet_four_infix_antichain :
    ∀ a ∈ completedLMSet 4, ∀ b ∈ completedLMSet 4, a <:+: b → a = b := by decide

/-- **Every inclusion composition of the completed system has empty contexts.**

No hypothesis about *which* rules: `decomposition` exhibits `inner.lm` as an
infix of `outer.lm`, the antichain forces them equal, and lengths do the rest.
So the inclusion half of the Gröbner–Shirshov condition at `n = 4` is entirely
the shared-leading-monomial case — `InclusionComposition.spoly_isZero_of_self`
when the two rules coincide, `DegenerateYbBs.ybBsInclusion_spoly_isZero` when
they are the Yang–Baxter/Bokut–Shiao pair. -/
theorem inclusion_contexts_empty (hn : 0 < 4) (hp : HeckeParams)
    (ic : InclusionComposition (HeckeGen 4) ℝ (heckeOrder 4))
    (hin : ic.inner ∈ (heckeCompletedRewritingSystem 4 hn hp).rules)
    (hout : ic.outer ∈ (heckeCompletedRewritingSystem 4 hn hp).rules) :
    ic.left = [] ∧ ic.right = [] ∧
      ic.inner.lm (heckeOrder 4) = ic.outer.lm (heckeOrder 4) := by
  have heq : ic.inner.lm (heckeOrder 4) = ic.outer.lm (heckeOrder 4) :=
    completedLMSet_four_infix_antichain _ (heckeCompletedRewritingSystem_lm_mem hn hp _ hin)
      _ (heckeCompletedRewritingSystem_lm_mem hn hp _ hout)
      ⟨ic.left, ic.right, ic.decomposition.symm⟩
  have hlen := congrArg List.length ic.decomposition
  rw [heq] at hlen
  simp only [List.length_append] at hlen
  exact ⟨List.eq_nil_of_length_eq_zero (by omega),
    List.eq_nil_of_length_eq_zero (by omega), heq⟩

/-! ## §4n  The quadratic self-overlap, for every `n`

`σᵢσᵢ` overlaps `σᵢσᵢ` in the single letter `σᵢ`, over the ambient word `σᵢσᵢσᵢ`.
By §4m that is the *only* way the quadratic family meets itself, and there is one
such composition per generator — four of the forty-five proper shapes at `n = 4`.

They resolve for the strongest available reason: the S-polynomial is identically
zero. `heckeRelation i` is a polynomial in the single generator `σᵢ`, so every
monomial of its relation commutes with `σᵢ` as a word, and the two halves of the
S-polynomial are that relation slid past the same letter
(`AlgElement.contextMul_gen_comm`). Nothing here is specific to `n = 4`. -/

/-- Every monomial of the quadratic relation commutes with `σᵢ`: they are `σᵢσᵢ`,
`σᵢ` and the empty word, all powers of the one generator. -/
theorem heckeRelation_coeff_comm {n : ℕ} (i : Fin n) (hp : HeckeParams)
    (w : Monomial (HeckeGen n)) (hw : (heckeRelation i hp).relation.coeff w ≠ 0) :
    w ++ [(⟨i⟩ : HeckeGen n)] = [(⟨i⟩ : HeckeGen n)] ++ w := by
  by_cases h1 : w = [(⟨i⟩ : HeckeGen n), ⟨i⟩]
  · rw [h1]; rfl
  · by_cases h2 : w = [(⟨i⟩ : HeckeGen n)]
    · rw [h2]
    · by_cases h3 : w = ([] : Monomial (HeckeGen n))
      · rw [h3]; rfl
      · exact absurd (by
          simp [heckeRelation, AlgElement.ofTerms_coeff, Ne.symm h1, Ne.symm h2,
            Ne.symm h3]) hw

/-- The composition of the quadratic rule with itself over `σᵢσᵢσᵢ`. -/
noncomputable def quadSelfOverlap {n : ℕ} (i : Fin n) (hp : HeckeParams) :
    OverlapComposition (HeckeGen n) ℝ (heckeOrder n) where
  rule₁ := heckeRelation i hp
  rule₂ := heckeRelation i hp
  left := [⟨i⟩]
  overlap := [⟨i⟩]
  right := [⟨i⟩]
  lm₁_decomp := by rw [heckeRelation_lm]; rfl
  lm₂_decomp := by rw [heckeRelation_lm]; rfl
  overlap_nonempty := by simp

/-- **The quadratic self-overlap has S-polynomial identically zero** — for every
`n` and every generator. -/
theorem quadSelfOverlap_spoly_isZero {n : ℕ} (i : Fin n) (hp : HeckeParams) :
    (quadSelfOverlap i hp).spoly.isZero := by
  intro m
  show (heckeRelation i hp).lc (heckeOrder n)
      * (AlgElement.contextMul [] (heckeRelation i hp).relation [⟨i⟩]).coeff m
    - (heckeRelation i hp).lc (heckeOrder n)
      * (AlgElement.contextMul [⟨i⟩] (heckeRelation i hp).relation []).coeff m = 0
  rw [AlgElement.contextMul_gen_comm ⟨i⟩ _ (heckeRelation_coeff_comm i hp) m, sub_self]

theorem quadSelfOverlap_resolves {n : ℕ} (hn : 0 < n) (i : Fin n) (hp : HeckeParams) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (quadSelfOverlap i hp).spoly nf ∧ nf.isZero :=
  reducesToNF_self_of_isZero (quadSelfOverlap_spoly_isZero i hp)

/-! ## §4o  Bokut–Shiao against far-commutation — the family §4g does one case of

`refuting_overlap_resolves` (§4g) is one composition at `(i,j) = (3,1)`, proved by
`decide` on concrete words. It is not an isolated fact: it is the `n = 4`,
`j = i − 1` instance of a family that resolves for every `n` and for the same
reason, and this section proves the family.

**The shape.** `bsWord₁ i j` ends in `σᵢ`; the far-commutation rule `σᵢσ_{j₀}`
begins with `σᵢ`. They overlap in that single letter (§4m says every proper
overlap is one letter), over the ambient word `descWord i j ++ [σᵢ, σ_{j₀}]`. Take
`j₀` to be the index just below `j`, so that the far-commutation rule extends the
descending run by exactly one step.

**Why it resolves.** Write out the S-polynomial:

    lc₂ • (BS · σ_{j₀}) − lc₁ • (descWord i j · FC)
      = (bsWord₁ i j ++ [σ_{j₀}] − bsWord₂ i' i j ++ [σ_{j₀}])
        − (descWord i j ++ [σᵢ, σ_{j₀}] − descWord i j ++ [σ_{j₀}, σᵢ])

`bsWord₁ i j ++ [σ_{j₀}]` *is* `descWord i j ++ [σᵢ, σ_{j₀}]`, so those cancel
without any word-distinctness argument. What survives is
`descWord i j ++ [σ_{j₀}, σᵢ] − bsWord₂ i' i j ++ [σ_{j₀}]`, and `descWord_snoc`
turns both into the Bokut–Shiao words one index lower:

    descWord i j ++ [σ_{j₀}] ++ [σᵢ] = descWord i j₀ ++ [σᵢ] = bsWord₁ i j₀
    bsWord₂ i' i j ++ [σ_{j₀}]                                = bsWord₂ i' i j₀

So the S-polynomial **is** `bokutShiaoRelation i' i j₀`, and one application of
that rule in empty context annihilates it. The obstruction at depth `j` is
repaired by the rule at depth `j₀ = j − 1`: the family completes itself
downwards. -/

/-- The mirror of `filter_desc_cons` at the bottom end. `List.finRange n` is
`Pairwise (· < ·)`, so once the head is `j₀` every later index is at least
`j = j₀ + 1` and the two predicates agree on the tail; before the head is
reached both fail, because `a < j₀ < j`. -/
theorem filter_desc_snoc {n : ℕ} {i j j₀ : Fin n}
    (hj : j₀.val + 1 = j.val) (hij : j.val ≤ i.val) :
    ∀ l : List (Fin n), l.Pairwise (fun a b => a.val < b.val) → j₀ ∈ l →
      l.filter (fun k => decide (j₀.val ≤ k.val ∧ k.val ≤ i.val))
        = j₀ :: l.filter (fun k => decide (j.val ≤ k.val ∧ k.val ≤ i.val)) := by
  intro l
  induction l with
  | nil => intro _ hm; simp at hm
  | cons a t ih =>
    intro hp hm
    rw [List.pairwise_cons] at hp
    obtain ⟨halt, hpt⟩ := hp
    rcases List.mem_cons.mp hm with haj | hmt
    · -- the head is `j₀`; every later index is at least `j`, so the tails agree
      subst haj
      have htail : t.filter (fun k => decide (j₀.val ≤ k.val ∧ k.val ≤ i.val))
          = t.filter (fun k => decide (j.val ≤ k.val ∧ k.val ≤ i.val)) := by
        refine List.filter_congr (fun b hb => ?_)
        have := halt b hb
        simp only [decide_eq_decide]
        omega
      simp only [List.filter_cons, decide_eq_true_eq, htail]
      rw [if_pos (by omega : j₀.val ≤ j₀.val ∧ j₀.val ≤ i.val),
        if_neg (by omega : ¬ (j.val ≤ j₀.val ∧ j₀.val ≤ i.val))]
    · -- the head is below `j₀`, so both predicates fail on it
      have hlt : a.val < j₀.val := halt _ hmt
      simp only [List.filter_cons, decide_eq_true_eq]
      rw [if_neg (by omega : ¬ (j₀.val ≤ a.val ∧ a.val ≤ i.val)),
        if_neg (by omega : ¬ (j.val ≤ a.val ∧ a.val ≤ i.val))]
      exact ih hpt hmt

/-- **The snoc lemma**: extending the descending range one index lower appends
that letter. Dual to `descWord_cons`, and the only new word identity §4o needs. -/
theorem descWord_snoc {n : ℕ} {i j j₀ : Fin n}
    (hj : j₀.val + 1 = j.val) (hij : j.val ≤ i.val) :
    descWord i j₀ = descWord i j ++ [(⟨j₀⟩ : HeckeGen n)] := by
  simp only [descWord, filter_desc_snoc hj hij (List.finRange n)
    (List.pairwise_lt_finRange n) (List.mem_finRange j₀),
    List.reverse_cons, List.map_append, List.map_cons, List.map_nil]

/-! ### Leading coefficients, and membership -/

/-- The two Bokut–Shiao words are distinct: they differ at their first letter,
`σᵢ` against `σᵢ₋₁`. `bokutShiaoRelation_lc` needs this to read the leading
coefficient off a two-term `ofTerms`, and `monicStep` needs it as `hLR`. -/
theorem bsWord₂_ne_bsWord₁ {n : ℕ} {i' i j : Fin n}
    (hi : i'.val + 1 = i.val) (hj : j.val ≤ i'.val) :
    bsWord₂ i' i j ≠ bsWord₁ i j := by
  have hii' : i' ≠ i := fun hcon => absurd (congrArg Fin.val hcon) (by omega)
  rw [bsWord₁_cons hi hj, bsWord₂]
  simp [hii']

/-- The Bokut–Shiao rule is monic: deg-lex picks `bsWord₁`, which carries `+1`. -/
theorem bokutShiaoRelation_lc {n : ℕ} {i' i j : Fin n}
    (hi : i'.val + 1 = i.val) (hj : j.val ≤ i'.val) :
    (bokutShiaoRelation i' i j).lc (heckeOrder n) = 1 := by
  have hne := bsWord₂_ne_bsWord₁ hi hj
  show (bokutShiaoRelation i' i j).relation.coeff
    ((bokutShiaoRelation i' i j).lm (heckeOrder n)) = 1
  rw [bokutShiaoRelation_lm hi hj]
  simp [bokutShiaoRelation, AlgElement.ofTerms_coeff, hne]

/-- The far-commutation rule is monic. -/
theorem farCommRelation_lc {n : ℕ} (i j : Fin n) (hij : j.val < i.val) :
    (farCommRelation i j).lc (heckeOrder n) = 1 := by
  have hji : j ≠ i := fun hcon => absurd (congrArg Fin.val hcon) (by omega)
  show (farCommRelation i j).relation.coeff
    ((farCommRelation i j).lm (heckeOrder n)) = 1
  rw [farCommRelation_lm i j hij]
  simp [farCommRelation, AlgElement.ofTerms_coeff, hji]

/-- Every Bokut–Shiao rule really is a rule of the completed system. The `(3,1)`
instance is `Completion.bs31_mem`; this is it for all indices. -/
theorem bokutShiaoRelation_mem {n : ℕ} (hn : 0 < n) (hp : HeckeParams) {i' i j : Fin n}
    (hi : i'.val + 1 = i.val) (hj : j.val ≤ i'.val) :
    bokutShiaoRelation i' i j ∈ (heckeCompletedRewritingSystem n hn hp).rules := by
  refine List.mem_append_right _ ?_
  refine List.mem_flatMap.mpr ⟨i, List.mem_finRange i, ?_⟩
  refine List.mem_flatMap.mpr ⟨i', List.mem_finRange i', ?_⟩
  exact List.mem_filterMap.mpr ⟨j, List.mem_finRange j, by rw [if_pos ⟨hi, hj⟩]⟩

/-! ### The composition, and its S-polynomial -/

namespace BokutShiaoFarComm

variable {n : ℕ} {i' i j j₀ : Fin n}

/-- The composition of `bokutShiaoRelation i' i j` with `farCommRelation i j₀`,
overlapping in the single letter `σᵢ`. -/
noncomputable def oc (hi : i'.val + 1 = i.val) (hj : j.val ≤ i'.val)
    (hj0 : j₀.val + 1 = j.val) : OverlapComposition (HeckeGen n) ℝ (heckeOrder n) where
  rule₁ := bokutShiaoRelation i' i j
  rule₂ := farCommRelation i j₀
  left := descWord i j
  overlap := [⟨i⟩]
  right := [⟨j₀⟩]
  lm₁_decomp := by rw [bokutShiaoRelation_lm hi hj]; rfl
  lm₂_decomp := by rw [farCommRelation_lm i j₀ (by omega)]; rfl
  overlap_nonempty := by simp

/-- **The S-polynomial is the Bokut–Shiao relation one index lower.** Coefficient
by coefficient — the ambient word cancels identically, so no word-distinctness
argument is needed anywhere. -/
theorem oc_spoly_coeff (hi : i'.val + 1 = i.val) (hj : j.val ≤ i'.val)
    (hj0 : j₀.val + 1 = j.val) (m : Monomial (HeckeGen n)) :
    (oc hi hj hj0).spoly.coeff m = (bokutShiaoRelation i' i j₀).relation.coeff m := by
  have wA : ([] ++ bsWord₁ i j ++ [(⟨j₀⟩ : HeckeGen n)])
      = descWord i j ++ [(⟨i⟩ : HeckeGen n), ⟨j₀⟩] := by
    simp [bsWord₁]
  have wB : ([] ++ bsWord₂ i' i j ++ [(⟨j₀⟩ : HeckeGen n)]) = bsWord₂ i' i j₀ := by
    rw [bsWord₂, bsWord₂, descWord_snoc hj0 hj]
    simp
  have vA : (descWord i j ++ [(⟨i⟩ : HeckeGen n), ⟨j₀⟩] ++ ([] : Monomial (HeckeGen n)))
      = descWord i j ++ [(⟨i⟩ : HeckeGen n), ⟨j₀⟩] := by simp
  have vB : (descWord i j ++ [(⟨j₀⟩ : HeckeGen n), ⟨i⟩] ++ ([] : Monomial (HeckeGen n)))
      = bsWord₁ i j₀ := by
    rw [bsWord₁, descWord_snoc hj0 (by omega : j.val ≤ i.val)]
    simp
  show (farCommRelation i j₀).lc (heckeOrder n)
      * (AlgElement.contextMul []
          (AlgElement.ofTerms [(bsWord₁ i j, (1 : ℝ)), (bsWord₂ i' i j, -1)])
          [⟨j₀⟩]).coeff m
    - (bokutShiaoRelation i' i j).lc (heckeOrder n)
      * (AlgElement.contextMul (descWord i j)
          (AlgElement.ofTerms
            [([(⟨i⟩ : HeckeGen n), ⟨j₀⟩], (1 : ℝ)), ([(⟨j₀⟩ : HeckeGen n), ⟨i⟩], -1)])
          []).coeff m
    = (AlgElement.ofTerms [(bsWord₁ i j₀, (1 : ℝ)), (bsWord₂ i' i j₀, -1)]).coeff m
  rw [farCommRelation_lc i j₀ (by omega), bokutShiaoRelation_lc hi hj, one_mul, one_mul,
    AlgElement.contextMul_ofTerms_pair_coeff, AlgElement.contextMul_ofTerms_pair_coeff,
    wA, wB, vA, vB, AlgElement.ofTerms_coeff, AlgElement.ofTerms_coeff,
    AlgElement.ofTerms_coeff]
  simp only [List.filter_cons, List.filter_nil, decide_eq_true_eq]
  split_ifs <;> norm_num

/-- **One step, to zero** — the general form of `refuting_overlap_resolves`. -/
theorem oc_resolves (hn : 0 < n) (hp : HeckeParams) (hi : i'.val + 1 = i.val)
    (hj : j.val ≤ i'.val) (hj0 : j₀.val + 1 = j.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (oc hi hj hj0).spoly AlgElement.zero := by
  have hj0i' : j₀.val ≤ i'.val := by omega
  have hlm : (bokutShiaoRelation i' i j₀).lm (heckeOrder n) = bsWord₁ i j₀ :=
    bokutShiaoRelation_lm hi hj0i'
  have hcoeff : (oc hi hj hj0).spoly.coeff ([] ++ bsWord₁ i j₀ ++ []) = 1 := by
    rw [show ([] ++ bsWord₁ i j₀ ++ [] : Monomial (HeckeGen n)) = bsWord₁ i j₀ by simp,
      oc_spoly_coeff hi hj hj0, ← hlm]
    exact bokutShiaoRelation_lc hi hj0i'
  refine ⟨bokutShiaoRelation i' i j₀, bokutShiaoRelation_mem hn hp hi hj0i', [], [], 1,
    ?_, ?_, ?_⟩
  · rw [hlm, hcoeff]; norm_num
  · rw [hlm, hcoeff, bokutShiaoRelation_lc hi hj0i']; norm_num
  · intro m
    show (0 : ℝ) = (oc hi hj hj0).spoly.coeff m
      - 1 * (AlgElement.contextMul [] (bokutShiaoRelation i' i j₀).relation []).coeff m
    rw [AlgElement.contextMul_nil_nil_coeff, oc_spoly_coeff hi hj hj0]
    ring

theorem oc_reduces_to_zero (hn : 0 < n) (hp : HeckeParams) (hi : i'.val + 1 = i.val)
    (hj : j.val ≤ i'.val) (hj0 : j₀.val + 1 = j.val) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (oc hi hj hj0).spoly nf ∧ nf.isZero :=
  ⟨AlgElement.zero,
    ⟨MultiStepReduction.step (MultiStepReduction.refl _) (oc_resolves hn hp hi hj hj0),
      isNormalForm_of_isZero AlgElement.isZero_zero⟩,
    AlgElement.isZero_zero⟩

end BokutShiaoFarComm

/-! ### The Yang–Baxter rule against far-commutation

§4j puts `yangBaxterRelation i' i` and `bokutShiaoRelation i' i i'` on the same
leading monomial, so the completed system carries *two* rules that compose with
`farCommRelation i j₀` in the shape above, and both are obligations. The second
one is `BokutShiaoFarComm.oc` at `j = i − 1`; this is the first.

They differ by a sign and nothing else: the two relations are exact negatives and
their leading coefficients are `+1` and `−1`, so the S-polynomial here is the
negative of the one there, and the same rule annihilates it with coefficient `−1`
in place of `+1`. `Completion.refuting_overlap_resolves` — §4e's obstruction — is
this composition at `n = 4`, `(i', i, j₀) = (2, 3, 1)`. -/

namespace YangBaxterFarComm

variable {n : ℕ} {i' i j₀ : Fin n}

/-- `descWord i (i−1) = σᵢσᵢ₋₁`. -/
theorem descWord_at_pred (hi : i'.val + 1 = i.val) :
    descWord i i' = [(⟨i⟩ : HeckeGen n), ⟨i'⟩] := by
  rw [descWord_cons hi (le_refl _), descWord_self]

/-- The composition of `yangBaxterRelation i' i` with `farCommRelation i j₀`. -/
noncomputable def oc (hi : i'.val + 1 = i.val) (hj0 : j₀.val + 1 = i'.val) :
    OverlapComposition (HeckeGen n) ℝ (heckeOrder n) where
  rule₁ := yangBaxterRelation i' i
  rule₂ := farCommRelation i j₀
  left := descWord i i'
  overlap := [⟨i⟩]
  right := [⟨j₀⟩]
  lm₁_decomp := by rw [yangBaxterRelation_lm i' i (by omega), descWord_at_pred hi]; rfl
  lm₂_decomp := by rw [farCommRelation_lm i j₀ (by omega)]; rfl
  overlap_nonempty := by simp

/-- **The S-polynomial is minus the Bokut–Shiao relation at `j₀`.** -/
theorem oc_spoly_coeff (hi : i'.val + 1 = i.val) (hj0 : j₀.val + 1 = i'.val)
    (m : Monomial (HeckeGen n)) :
    (oc hi hj0).spoly.coeff m = -((bokutShiaoRelation i' i j₀).relation.coeff m) := by
  have hdesc : descWord i j₀ = descWord i i' ++ [(⟨j₀⟩ : HeckeGen n)] :=
    descWord_snoc hj0 (by omega)
  have wA : ([] ++ [(⟨i'⟩ : HeckeGen n), ⟨i⟩, ⟨i'⟩] ++ [(⟨j₀⟩ : HeckeGen n)])
      = bsWord₂ i' i j₀ := by
    rw [bsWord₂, descWord_snoc hj0 (le_refl _), descWord_self]
    simp
  have wB : ([] ++ [(⟨i⟩ : HeckeGen n), ⟨i'⟩, ⟨i⟩] ++ [(⟨j₀⟩ : HeckeGen n)])
      = descWord i i' ++ [(⟨i⟩ : HeckeGen n), ⟨j₀⟩] ++ ([] : Monomial (HeckeGen n)) := by
    rw [descWord_at_pred hi]; simp
  have vB : (descWord i i' ++ [(⟨j₀⟩ : HeckeGen n), ⟨i⟩] ++ ([] : Monomial (HeckeGen n)))
      = bsWord₁ i j₀ := by
    rw [bsWord₁, hdesc]; simp
  show (farCommRelation i j₀).lc (heckeOrder n)
      * (AlgElement.contextMul []
          (AlgElement.ofTerms [([(⟨i'⟩ : HeckeGen n), ⟨i⟩, ⟨i'⟩], (1 : ℝ)),
                               ([(⟨i⟩ : HeckeGen n), ⟨i'⟩, ⟨i⟩], -1)]) [⟨j₀⟩]).coeff m
    - (yangBaxterRelation i' i).lc (heckeOrder n)
      * (AlgElement.contextMul (descWord i i')
          (AlgElement.ofTerms
            [([(⟨i⟩ : HeckeGen n), ⟨j₀⟩], (1 : ℝ)), ([(⟨j₀⟩ : HeckeGen n), ⟨i⟩], -1)])
          []).coeff m
    = -((AlgElement.ofTerms [(bsWord₁ i j₀, (1 : ℝ)), (bsWord₂ i' i j₀, -1)]).coeff m)
  rw [farCommRelation_lc i j₀ (by omega), DegenerateYbBs.yangBaxter_lc hi, one_mul,
    AlgElement.contextMul_ofTerms_pair_coeff, AlgElement.contextMul_ofTerms_pair_coeff,
    wA, wB, vB, AlgElement.ofTerms_coeff, AlgElement.ofTerms_coeff,
    AlgElement.ofTerms_coeff]
  simp only [List.filter_cons, List.filter_nil, decide_eq_true_eq]
  split_ifs <;> norm_num

/-- **One step, to zero**, with coefficient `−1` where the Bokut–Shiao version
uses `+1`. -/
theorem oc_resolves (hn : 0 < n) (hp : HeckeParams) (hi : i'.val + 1 = i.val)
    (hj0 : j₀.val + 1 = i'.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (oc hi hj0).spoly AlgElement.zero := by
  have hj0i' : j₀.val ≤ i'.val := by omega
  have hlm : (bokutShiaoRelation i' i j₀).lm (heckeOrder n) = bsWord₁ i j₀ :=
    bokutShiaoRelation_lm hi hj0i'
  have hcoeff : (oc hi hj0).spoly.coeff ([] ++ bsWord₁ i j₀ ++ []) = -1 := by
    rw [show ([] ++ bsWord₁ i j₀ ++ [] : Monomial (HeckeGen n)) = bsWord₁ i j₀ by simp,
      oc_spoly_coeff hi hj0, ← hlm]
    exact congrArg Neg.neg (bokutShiaoRelation_lc hi hj0i')
  refine ⟨bokutShiaoRelation i' i j₀, bokutShiaoRelation_mem hn hp hi hj0i', [], [], -1,
    ?_, ?_, ?_⟩
  · rw [hlm, hcoeff]; norm_num
  · rw [hlm, hcoeff, bokutShiaoRelation_lc hi hj0i']; norm_num
  · intro m
    show (0 : ℝ) = (oc hi hj0).spoly.coeff m
      - (-1) * (AlgElement.contextMul [] (bokutShiaoRelation i' i j₀).relation []).coeff m
    rw [AlgElement.contextMul_nil_nil_coeff, oc_spoly_coeff hi hj0]
    ring

theorem oc_reduces_to_zero (hn : 0 < n) (hp : HeckeParams) (hi : i'.val + 1 = i.val)
    (hj0 : j₀.val + 1 = i'.val) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (oc hi hj0).spoly nf ∧ nf.isZero :=
  ⟨AlgElement.zero,
    ⟨MultiStepReduction.step (MultiStepReduction.refl _) (oc_resolves hn hp hi hj0),
      isNormalForm_of_isZero AlgElement.isZero_zero⟩,
    AlgElement.isZero_zero⟩

end YangBaxterFarComm

/-! ## §4p  Any two-term rule against the quadratic rule — one family, three steps

§4n and §4o each resolve a composition in *no* steps or *one*. This is the first
family that needs a genuine reduction chain, and it is the largest single block
left: **twelve** of the `n = 4` shapes, and again general in `n`.

**The observation that makes it one family.** Every two-term rule of the
completed system has its two words in *cyclic* position — the leading monomial is
`u' ++ [σₓ]` and the other word is `σ_y :: u'`, the same `u'` in both:

    farCommRelation i j      u' = [σᵢ]              x = j    y = j
    yangBaxterRelation i' i  u' = [σᵢ, σᵢ₋₁]        x = i    y = i−1
    bokutShiaoRelation i' i j  u' = descWord i j    x = i    y = i−1

(the last because `descWord i j = σᵢ :: descWord i₋₁ j`, so
`bsWord₂ i' i j = σᵢ₋₁ :: descWord i j`.) Nothing else about the rule is used.

**The chain.** The leading monomial ends in `σₓ`, so it overlaps `σₓσₓ` in that
one letter, over `u' ++ [σₓ, σₓ]`. The ambient word cancels and

    spoly = −(σ_y :: u' ++ [σₓ]) + h·(u' ++ [σₓ]) + u'      (times `c`)

Then, in three steps:

1. `σ_y :: u' ++ [σₓ]` **is** `σ_y · (leading monomial)`, so `r` applies in the
   context `(σ_y, ε)` and turns it into `σ_y σ_y u'`;
2. which begins `σ_yσ_y`, so the quadratic rule at `y` applies — *a different
   generator from the one the composition is about*, which is why this needs a
   chain rather than a single annihilation — leaving `h·(σ_y :: u') + u'`;
3. what is left is `h` times `r`'s own relation, killed by `r` in empty context.

Step 3 needs `h ≠ 0`, and that is where `HeckeParams` finally earns its
`q > 0 ∧ q ≠ 1`: the composition does **not** resolve at `q = 1`. -/

/-- `h = q − q⁻¹ ≠ 0`. `q > 0` and `q ≠ 1` are exactly what rules out `q² = 1`. -/
theorem HeckeParams.h_ne_zero (hp : HeckeParams) : hp.q - hp.q⁻¹ ≠ 0 := by
  have hq : hp.q ≠ 0 := ne_of_gt hp.q_pos
  intro hzero
  have hqq : hp.q = hp.q⁻¹ := sub_eq_zero.mp hzero
  have hsq : hp.q * hp.q = 1 := by
    nth_rewrite 2 [hqq]
    exact mul_inv_cancel₀ hq
  have hfac : (hp.q - 1) * (hp.q + 1) = 0 := by
    have h2 : (hp.q - 1) * (hp.q + 1) = hp.q * hp.q - 1 := by ring
    rw [h2, hsq, sub_self]
  rcases mul_eq_zero.mp hfac with h | h
  · exact hp.q_ne_one (by linarith)
  · linarith [hp.q_pos]

/-- The quadratic rule is monic. -/
theorem heckeRelation_lc {n : ℕ} (i : Fin n) (hp : HeckeParams) :
    (heckeRelation i hp).lc (heckeOrder n) = 1 := by
  show (heckeRelation i hp).relation.coeff
    ((heckeRelation i hp).lm (heckeOrder n)) = 1
  rw [heckeRelation_lm]
  simp [heckeRelation, AlgElement.ofTerms_coeff]

/-- …and is a rule of the completed system. -/
theorem heckeRelation_mem {n : ℕ} (hn : 0 < n) (hp : HeckeParams) (i : Fin n) :
    heckeRelation i hp ∈ (heckeCompletedRewritingSystem n hn hp).rules :=
  List.mem_append_left _ (List.mem_append_left _ (List.mem_append_left _
    (List.mem_map.mpr ⟨i, List.mem_finRange i, rfl⟩)))

/-- The Yang–Baxter rule is a rule of the completed system. -/
theorem yangBaxterRelation_mem {n : ℕ} (hn : 0 < n) (hp : HeckeParams) {i' i : Fin n}
    (hi : i'.val + 1 = i.val) :
    yangBaxterRelation i' i ∈ (heckeCompletedRewritingSystem n hn hp).rules :=
  List.mem_append_left _ (List.mem_append_left _ (List.mem_append_right _
    (List.mem_flatMap.mpr ⟨i', List.mem_finRange i',
      List.mem_filterMap.mpr ⟨i, List.mem_finRange i, by rw [if_pos hi.symm]⟩⟩)))

/-- The far-commutation rule is a rule of the completed system. -/
theorem farCommRelation_mem {n : ℕ} (hn : 0 < n) (hp : HeckeParams) {i j : Fin n}
    (hij : j.val + 1 < i.val) :
    farCommRelation i j ∈ (heckeCompletedRewritingSystem n hn hp).rules :=
  List.mem_append_left _ (List.mem_append_right _
    (List.mem_flatMap.mpr ⟨i, List.mem_finRange i,
      List.mem_filterMap.mpr ⟨j, List.mem_finRange j, by rw [if_pos hij]⟩⟩))

namespace CyclicQuad

variable {n : ℕ}

/-- The composition of a two-term rule whose leading monomial ends in `σₓ` with
the quadratic rule at `σₓ`. -/
noncomputable def oc (hp : HeckeParams) (r : ReductionRule (HeckeGen n) ℝ)
    (u' : Monomial (HeckeGen n)) (x : Fin n)
    (hlm : r.lm (heckeOrder n) = u' ++ [(⟨x⟩ : HeckeGen n)]) :
    OverlapComposition (HeckeGen n) ℝ (heckeOrder n) where
  rule₁ := r
  rule₂ := heckeRelation x hp
  left := u'
  overlap := [⟨x⟩]
  right := [⟨x⟩]
  lm₁_decomp := hlm
  lm₂_decomp := by rw [heckeRelation_lm]; rfl
  overlap_nonempty := by simp

variable (hp : HeckeParams) (r : ReductionRule (HeckeGen n) ℝ)
  (u' : Monomial (HeckeGen n)) (x y : Fin n) (c : ℝ)

/-- **The S-polynomial**, three terms, with the ambient word already cancelled. -/
theorem oc_spoly_coeff
    (hrel : ∀ w, r.relation.coeff w = (AlgElement.ofTerms
      [(u' ++ [(⟨x⟩ : HeckeGen n)], c), ((⟨y⟩ : HeckeGen n) :: u', -c)]).coeff w)
    (hlm : r.lm (heckeOrder n) = u' ++ [(⟨x⟩ : HeckeGen n)])
    (hlc : r.lc (heckeOrder n) = c) (m : Monomial (HeckeGen n)) :
    (oc hp r u' x hlm).spoly.coeff m
      = (AlgElement.ofTerms
          [((⟨y⟩ : HeckeGen n) :: (u' ++ [(⟨x⟩ : HeckeGen n)]), -c),
           (u' ++ [(⟨x⟩ : HeckeGen n)], c * (hp.q - hp.q⁻¹)),
           (u', c)]).coeff m := by
  show (heckeRelation x hp).lc (heckeOrder n)
      * (AlgElement.contextMul [] r.relation [⟨x⟩]).coeff m
    - r.lc (heckeOrder n)
      * (AlgElement.contextMul u' (heckeRelation x hp).relation []).coeff m
    = _
  rw [heckeRelation_lc, hlc, one_mul,
    AlgElement.contextMul_coeff_congr [] [(⟨x⟩ : HeckeGen n)] hrel m]
  simp only [heckeRelation, AlgElement.contextMul_ofTerms_coeff, List.map_cons,
    List.map_nil, List.nil_append, List.append_nil, List.cons_append,
    List.append_assoc, AlgElement.ofTerms_coeff,
    List.filter_cons, List.filter_nil, decide_eq_true_eq]
  split_ifs <;>
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

/-- The leading monomial and the other word have the same length, so length
cannot separate them — but `lc = c ≠ 0` can: were they equal the two terms would
cancel and the leading coefficient would be `0`. -/
theorem word_ne (hrel : ∀ w, r.relation.coeff w = (AlgElement.ofTerms
      [(u' ++ [(⟨x⟩ : HeckeGen n)], c), ((⟨y⟩ : HeckeGen n) :: u', -c)]).coeff w)
    (hlm : r.lm (heckeOrder n) = u' ++ [(⟨x⟩ : HeckeGen n)])
    (hlc : r.lc (heckeOrder n) = c) (hc : c ≠ 0) :
    ((⟨y⟩ : HeckeGen n) :: u') ≠ u' ++ [(⟨x⟩ : HeckeGen n)] := by
  intro heq
  refine hc ?_
  rw [← hlc]
  show r.relation.coeff (r.lm (heckeOrder n)) = 0
  rw [hlm, hrel, ← heq]
  simp [AlgElement.ofTerms_coeff]

/-- **Three steps, to zero.**

Step 1 applies `r` in the context `(σ_y, ε)`, step 2 the quadratic rule at `y` in
the context `(ε, u')`, step 3 `r` again in empty context. Only the three
"the targeted coefficient is non-zero" conditions need any word distinguished
from another; every `CoeffEq` holds unconditionally, because the cancellations
are between *coefficients* and do not care whether the words happen to
coincide. -/
theorem oc_reduces_to_zero (hn : 0 < n)
    (hrel : ∀ w, r.relation.coeff w = (AlgElement.ofTerms
      [(u' ++ [(⟨x⟩ : HeckeGen n)], c), ((⟨y⟩ : HeckeGen n) :: u', -c)]).coeff w)
    (hlm : r.lm (heckeOrder n) = u' ++ [(⟨x⟩ : HeckeGen n)])
    (hlc : r.lc (heckeOrder n) = c) (hc : c ≠ 0)
    (hr : r ∈ (heckeCompletedRewritingSystem n hn hp).rules) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (oc hp r u' x hlm).spoly nf ∧ nf.isZero := by
  have hh := hp.h_ne_zero
  have hwne := word_ne r u' x y c hrel hlm hlc hc
  have hne₁₂ : (u' ++ [(⟨x⟩ : HeckeGen n)])
      ≠ (⟨y⟩ : HeckeGen n) :: (u' ++ [(⟨x⟩ : HeckeGen n)]) := by
    intro h; have := congrArg List.length h
    simp only [List.length_append, List.length_cons, List.length_nil] at this
    omega
  have hne₁₃ : u' ≠ (⟨y⟩ : HeckeGen n) :: (u' ++ [(⟨x⟩ : HeckeGen n)]) := by
    intro h; have := congrArg List.length h
    simp only [List.length_append, List.length_cons, List.length_nil] at this
    omega
  have hneV₂ : (u' ++ [(⟨x⟩ : HeckeGen n)])
      ≠ (⟨y⟩ : HeckeGen n) :: (⟨y⟩ : HeckeGen n) :: u' := by
    intro h; have := congrArg List.length h
    simp only [List.length_append, List.length_cons, List.length_nil] at this
    omega
  have hneV₃ : u' ≠ (⟨y⟩ : HeckeGen n) :: (⟨y⟩ : HeckeGen n) :: u' := by
    intro h; have := congrArg List.length h
    simp only [List.length_cons] at this
    omega
  have s₁ : SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (oc hp r u' x hlm).spoly
      (AlgElement.ofTerms
        [((⟨y⟩ : HeckeGen n) :: (⟨y⟩ : HeckeGen n) :: u', -c),
         (u' ++ [(⟨x⟩ : HeckeGen n)], c * (hp.q - hp.q⁻¹)), (u', c)]) := by
    have hval : (oc hp r u' x hlm).spoly.coeff
        ([(⟨y⟩ : HeckeGen n)] ++ r.lm (heckeOrder n) ++ []) = -c := by
      rw [hlm, show ([(⟨y⟩ : HeckeGen n)] ++ (u' ++ [(⟨x⟩ : HeckeGen n)]) ++ [])
          = (⟨y⟩ : HeckeGen n) :: (u' ++ [(⟨x⟩ : HeckeGen n)]) by simp,
        oc_spoly_coeff hp r u' x y c hrel hlm hlc]
      simp [AlgElement.ofTerms_coeff, hne₁₂, hne₁₃]
    refine ⟨r, hr, [⟨y⟩], [], -1, ?_, ?_, ?_⟩
    · rw [hval]; simpa using hc
    · rw [hval, hlc]; ring
    · intro m
      show _ = (oc hp r u' x hlm).spoly.coeff m
        - (-1) * (AlgElement.contextMul [(⟨y⟩ : HeckeGen n)] r.relation []).coeff m
      rw [oc_spoly_coeff hp r u' x y c hrel hlm hlc,
        AlgElement.contextMul_coeff_congr [(⟨y⟩ : HeckeGen n)] [] hrel m,
        AlgElement.contextMul_ofTerms_coeff]
      simp only [List.map_cons, List.map_nil, List.nil_append, List.append_nil,
        List.cons_append, AlgElement.ofTerms_coeff,
        List.filter_cons, List.filter_nil, decide_eq_true_eq]
      split_ifs <;>
        simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring
  have s₂ : SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms
        [((⟨y⟩ : HeckeGen n) :: (⟨y⟩ : HeckeGen n) :: u', -c),
         (u' ++ [(⟨x⟩ : HeckeGen n)], c * (hp.q - hp.q⁻¹)), (u', c)])
      (AlgElement.ofTerms
        [(u' ++ [(⟨x⟩ : HeckeGen n)], c * (hp.q - hp.q⁻¹)),
         ((⟨y⟩ : HeckeGen n) :: u', -(c * (hp.q - hp.q⁻¹)))]) := by
    have hval : (AlgElement.ofTerms
        [((⟨y⟩ : HeckeGen n) :: (⟨y⟩ : HeckeGen n) :: u', -c),
         (u' ++ [(⟨x⟩ : HeckeGen n)], c * (hp.q - hp.q⁻¹)), (u', c)]).coeff
        ([] ++ (heckeRelation y hp).lm (heckeOrder n) ++ u') = -c := by
      rw [heckeRelation_lm, show (([] : Monomial (HeckeGen n)) ++ [⟨y⟩, ⟨y⟩] ++ u')
        = (⟨y⟩ : HeckeGen n) :: (⟨y⟩ : HeckeGen n) :: u' by simp]
      simp [AlgElement.ofTerms_coeff, hneV₂, hneV₃]
    refine ⟨heckeRelation y hp, heckeRelation_mem hn hp y, [], u', -c, ?_, ?_, ?_⟩
    · rw [hval]; simpa using hc
    · rw [hval, heckeRelation_lc]; ring
    · intro m
      show _ = _ - (-c) * (AlgElement.contextMul [] (heckeRelation y hp).relation u').coeff m
      simp only [heckeRelation, AlgElement.contextMul_ofTerms_coeff, List.map_cons,
        List.map_nil, List.nil_append, List.cons_append,
        AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil, decide_eq_true_eq]
      split_ifs <;>
        simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring
  have s₃ : SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms
        [(u' ++ [(⟨x⟩ : HeckeGen n)], c * (hp.q - hp.q⁻¹)),
         ((⟨y⟩ : HeckeGen n) :: u', -(c * (hp.q - hp.q⁻¹)))])
      AlgElement.zero := by
    have hval : (AlgElement.ofTerms
        [(u' ++ [(⟨x⟩ : HeckeGen n)], c * (hp.q - hp.q⁻¹)),
         ((⟨y⟩ : HeckeGen n) :: u', -(c * (hp.q - hp.q⁻¹)))]).coeff
        ([] ++ r.lm (heckeOrder n) ++ []) = c * (hp.q - hp.q⁻¹) := by
      rw [hlm, show (([] : Monomial (HeckeGen n)) ++ (u' ++ [⟨x⟩]) ++ [])
        = u' ++ [(⟨x⟩ : HeckeGen n)] by simp]
      simp [AlgElement.ofTerms_coeff, hwne]
    refine ⟨r, hr, [], [], hp.q - hp.q⁻¹, ?_, ?_, ?_⟩
    · rw [hval]; exact mul_ne_zero hc hh
    · rw [hval, hlc]; ring
    · intro m
      show (0 : ℝ) = _
        - (hp.q - hp.q⁻¹) * (AlgElement.contextMul [] r.relation []).coeff m
      rw [AlgElement.contextMul_coeff_congr [] [] hrel m,
        AlgElement.contextMul_ofTerms_coeff]
      simp only [List.map_cons, List.map_nil, List.nil_append, List.append_nil,
        AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil, decide_eq_true_eq]
      split_ifs <;>
        simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring
  exact ⟨AlgElement.zero,
    ⟨(((MultiStepReduction.refl _).step s₁).step s₂).step s₃,
      isNormalForm_of_isZero AlgElement.isZero_zero⟩,
    AlgElement.isZero_zero⟩

/-! ### The three instances

Each is one application of `oc_reduces_to_zero`; all the work is exhibiting the
rule's two words in cyclic form. Nothing else about the rule enters, which is the
point of stating the family abstractly. -/

/-- Far-commutation: `u' = [σᵢ]`, `x = y = j`, `c = 1`. -/
theorem farComm_quad_resolves {n : ℕ} (hn : 0 < n) (hp : HeckeParams) {i j : Fin n}
    (hij : j.val + 1 < i.val) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (oc hp (farCommRelation i j) [(⟨i⟩ : HeckeGen n)] j
        (farCommRelation_lm i j (by omega))).spoly nf ∧ nf.isZero :=
  oc_reduces_to_zero hp (farCommRelation i j) [(⟨i⟩ : HeckeGen n)] j j 1 hn
    (fun _ => rfl) (farCommRelation_lm i j (by omega))
    (farCommRelation_lc i j (by omega)) one_ne_zero
    (farCommRelation_mem hn hp hij)

/-- Yang–Baxter: `u' = [σᵢ, σᵢ₋₁]`, `x = i`, `y = i−1`, `c = −1`. Its two terms
appear in the opposite order to the family's normal form, which is exactly why
`hrel` is stated coefficientwise. -/
theorem yangBaxter_quad_resolves {n : ℕ} (hn : 0 < n) (hp : HeckeParams) {i' i : Fin n}
    (hi : i'.val + 1 = i.val) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (oc hp (yangBaxterRelation i' i) [(⟨i⟩ : HeckeGen n), ⟨i'⟩] i
        (yangBaxterRelation_lm i' i (by omega))).spoly nf ∧ nf.isZero := by
  refine oc_reduces_to_zero hp (yangBaxterRelation i' i)
    [(⟨i⟩ : HeckeGen n), ⟨i'⟩] i i' (-1) hn ?_
    (yangBaxterRelation_lm i' i (by omega))
    (DegenerateYbBs.yangBaxter_lc hi) (by norm_num)
    (yangBaxterRelation_mem hn hp hi)
  intro w
  show (AlgElement.ofTerms [([(⟨i'⟩ : HeckeGen n), ⟨i⟩, ⟨i'⟩], (1 : ℝ)),
      ([(⟨i⟩ : HeckeGen n), ⟨i'⟩, ⟨i⟩], -1)]).coeff w = _
  simp only [List.cons_append, List.nil_append, AlgElement.ofTerms_coeff,
    List.filter_cons, List.filter_nil, decide_eq_true_eq]
  split_ifs <;>
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

/-- Bokut–Shiao: `u' = descWord i j`, `x = i`, `y = i−1`, `c = 1`. The cyclic form
is `descWord_cons` — `bsWord₂ i' i j = σᵢ₋₁ :: descWord i j`. -/
theorem bokutShiao_quad_resolves {n : ℕ} (hn : 0 < n) (hp : HeckeParams)
    {i' i j : Fin n} (hi : i'.val + 1 = i.val) (hj : j.val ≤ i'.val) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (oc hp (bokutShiaoRelation i' i j) (descWord i j) i
        (bokutShiaoRelation_lm hi hj)).spoly nf ∧ nf.isZero := by
  refine oc_reduces_to_zero hp (bokutShiaoRelation i' i j) (descWord i j) i i' 1 hn ?_
    (bokutShiaoRelation_lm hi hj) (bokutShiaoRelation_lc hi hj) one_ne_zero
    (bokutShiaoRelation_mem hn hp hi hj)
  intro w
  have hcyc : bsWord₂ i' i j = (⟨i'⟩ : HeckeGen n) :: descWord i j := by
    rw [bsWord₂, descWord_cons hi hj]
  show (AlgElement.ofTerms [(bsWord₁ i j, (1 : ℝ)), (bsWord₂ i' i j, -1)]).coeff w = _
  rw [hcyc]; rfl

end CyclicQuad

/-! ## §4q  The quadratic rule on the **left** — the mirror of §4p, and not its corollary

§4p composes a two-term rule with the quadratic rule at the letter its leading
monomial *ends* with. This is the other side: the quadratic rule first, against a
rule whose leading monomial *begins* with `σₓ`. The two are not related by any
symmetry the presentation has — `mulNF₄`-style left and right actions are
different maps, and the cyclic-position hypothesis the chain needs is the
**other** one:

    §4p    lm r = u' ++ [σₓ]   and   the other word is   σ_y :: u'
    §4q    lm r = σₓ :: u''    and   the other word is   u'' ++ [σ_z]

Both hold for far-commutation and Yang–Baxter. Only §4p's holds for a general
Bokut–Shiao rule, because `bsWord₂ i' i j = σᵢ₋₁ :: descWord i j` puts the extra
letter on the *left*. §4q therefore reaches Bokut–Shiao only at `j = i − 1`,
where the rule is Yang–Baxter anyway — and that is exactly why `Q2 × B120` needs
eight steps rather than three.

**The chain.** The ambient word is `σₓσₓ ++ u''`, the leading terms cancel, and

    spoly = c · [ (σₓ :: u'') ++ [σ_z]  −  h · (σₓ :: u'')  −  u'' ]

1. `(σₓ :: u'') ++ [σ_z]` is `lm r` followed by one letter, so `r` applies in the
   context `(ε, σ_z)` and turns it into `u'' ++ [σ_z, σ_z]`;
2. which ends `σ_zσ_z`, so the quadratic rule **at `z`** applies in the context
   `(u'', ε)`, leaving `h · (u'' ++ [σ_z]) + u''`;
3. what is left is `−h` times `r`'s own relation, killed by `r` in empty context.

As in §4p, step 3 needs `h ≠ 0`, and every `CoeffEq` holds unconditionally —
only the three "targeted coefficient is non-zero" side conditions need words
distinguished, and only one of those is not a length argument. -/

namespace CyclicQuadLeft

variable {n : ℕ}

variable (hp : HeckeParams) (r : ReductionRule (HeckeGen n) ℝ)
  (u'' : Monomial (HeckeGen n)) (x z : Fin n) (c : ℝ)

/-- The composition of the quadratic rule at `σₓ` with a two-term rule whose
leading monomial begins with `σₓ`. -/
noncomputable def oc (hlm : r.lm (heckeOrder n) = (⟨x⟩ : HeckeGen n) :: u'') :
    OverlapComposition (HeckeGen n) ℝ (heckeOrder n) where
  rule₁ := heckeRelation x hp
  rule₂ := r
  left := [⟨x⟩]
  overlap := [⟨x⟩]
  right := u''
  lm₁_decomp := by rw [heckeRelation_lm]; rfl
  lm₂_decomp := hlm
  overlap_nonempty := by simp

/-- **The S-polynomial**, three terms, ambient word already cancelled. -/
theorem oc_spoly_coeff
    (hrel : ∀ w, r.relation.coeff w = (AlgElement.ofTerms
      [((⟨x⟩ : HeckeGen n) :: u'', c), (u'' ++ [(⟨z⟩ : HeckeGen n)], -c)]).coeff w)
    (hlm : r.lm (heckeOrder n) = (⟨x⟩ : HeckeGen n) :: u'')
    (hlc : r.lc (heckeOrder n) = c) (m : Monomial (HeckeGen n)) :
    (oc hp r u'' x hlm).spoly.coeff m
      = (AlgElement.ofTerms
          [(((⟨x⟩ : HeckeGen n) :: u'') ++ [(⟨z⟩ : HeckeGen n)], c),
           ((⟨x⟩ : HeckeGen n) :: u'', -(c * (hp.q - hp.q⁻¹))),
           (u'', -c)]).coeff m := by
  show r.lc (heckeOrder n)
      * (AlgElement.contextMul [] (heckeRelation x hp).relation u'').coeff m
    - (heckeRelation x hp).lc (heckeOrder n)
      * (AlgElement.contextMul [(⟨x⟩ : HeckeGen n)] r.relation []).coeff m
    = _
  rw [heckeRelation_lc, hlc, one_mul,
    AlgElement.contextMul_coeff_congr [(⟨x⟩ : HeckeGen n)] [] hrel m]
  simp only [heckeRelation, AlgElement.contextMul_ofTerms_coeff, List.map_cons,
    List.map_nil, List.nil_append, List.append_nil, List.cons_append,
    AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil, decide_eq_true_eq]
  split_ifs <;>
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

/-- The leading monomial and the other word have the same length, so length
cannot separate them; `lc = c ≠ 0` can. -/
theorem word_ne
    (hrel : ∀ w, r.relation.coeff w = (AlgElement.ofTerms
      [((⟨x⟩ : HeckeGen n) :: u'', c), (u'' ++ [(⟨z⟩ : HeckeGen n)], -c)]).coeff w)
    (hlm : r.lm (heckeOrder n) = (⟨x⟩ : HeckeGen n) :: u'')
    (hlc : r.lc (heckeOrder n) = c) (hc : c ≠ 0) :
    (u'' ++ [(⟨z⟩ : HeckeGen n)]) ≠ (⟨x⟩ : HeckeGen n) :: u'' := by
  intro heq
  refine hc ?_
  rw [← hlc]
  show r.relation.coeff (r.lm (heckeOrder n)) = 0
  rw [hlm, hrel, ← heq]
  simp [AlgElement.ofTerms_coeff]

/-- **Three steps, to zero.** -/
theorem oc_reduces_to_zero (hn : 0 < n)
    (hrel : ∀ w, r.relation.coeff w = (AlgElement.ofTerms
      [((⟨x⟩ : HeckeGen n) :: u'', c), (u'' ++ [(⟨z⟩ : HeckeGen n)], -c)]).coeff w)
    (hlm : r.lm (heckeOrder n) = (⟨x⟩ : HeckeGen n) :: u'')
    (hlc : r.lc (heckeOrder n) = c) (hc : c ≠ 0)
    (hr : r ∈ (heckeCompletedRewritingSystem n hn hp).rules) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (oc hp r u'' x hlm).spoly nf ∧ nf.isZero := by
  have hh := hp.h_ne_zero
  have hwne := word_ne r u'' x z c hrel hlm hlc hc
  have hneL : ((⟨x⟩ : HeckeGen n) :: (u'' ++ [(⟨z⟩ : HeckeGen n)]))
      ≠ (⟨x⟩ : HeckeGen n) :: u'' := by
    intro h; have := congrArg List.length h
    simp only [List.length_append, List.length_cons] at this
    omega
  have hneL' : ((⟨x⟩ : HeckeGen n) :: (u'' ++ [(⟨z⟩ : HeckeGen n)])) ≠ u'' := by
    intro h; have := congrArg List.length h
    simp only [List.length_append, List.length_cons] at this
    omega
  have hneV : (u'' ++ [(⟨z⟩ : HeckeGen n), (⟨z⟩ : HeckeGen n)])
      ≠ (⟨x⟩ : HeckeGen n) :: u'' := by
    intro h; have := congrArg List.length h
    simp only [List.length_append, List.length_cons] at this
    omega
  have hneV' : (u'' ++ [(⟨z⟩ : HeckeGen n), (⟨z⟩ : HeckeGen n)]) ≠ u'' := by
    intro h; have := congrArg List.length h
    simp only [List.length_append, List.length_cons] at this
    omega
  have s₁ : SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (oc hp r u'' x hlm).spoly
      (AlgElement.ofTerms
        [(u'' ++ [(⟨z⟩ : HeckeGen n), (⟨z⟩ : HeckeGen n)], c),
         ((⟨x⟩ : HeckeGen n) :: u'', -(c * (hp.q - hp.q⁻¹))), (u'', -c)]) := by
    have hval : (oc hp r u'' x hlm).spoly.coeff
        ([] ++ r.lm (heckeOrder n) ++ [(⟨z⟩ : HeckeGen n)]) = c := by
      rw [hlm, show (([] : Monomial (HeckeGen n)) ++ ((⟨x⟩ : HeckeGen n) :: u'')
            ++ [(⟨z⟩ : HeckeGen n)])
          = ((⟨x⟩ : HeckeGen n) :: u'') ++ [(⟨z⟩ : HeckeGen n)] by simp,
        oc_spoly_coeff hp r u'' x z c hrel hlm hlc]
      simp [AlgElement.ofTerms_coeff, Ne.symm hneL, Ne.symm hneL']
    refine ⟨r, hr, [], [⟨z⟩], 1, ?_, ?_, ?_⟩
    · rw [hval]; exact hc
    · rw [hval, hlc]; ring
    · intro m
      show _ = (oc hp r u'' x hlm).spoly.coeff m
        - 1 * (AlgElement.contextMul [] r.relation [(⟨z⟩ : HeckeGen n)]).coeff m
      rw [oc_spoly_coeff hp r u'' x z c hrel hlm hlc,
        AlgElement.contextMul_coeff_congr [] [(⟨z⟩ : HeckeGen n)] hrel m,
        AlgElement.contextMul_ofTerms_coeff]
      simp only [List.map_cons, List.map_nil, List.nil_append,
        List.cons_append, List.append_assoc,
        AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil, decide_eq_true_eq]
      split_ifs <;>
        simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring
  have s₂ : SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms
        [(u'' ++ [(⟨z⟩ : HeckeGen n), (⟨z⟩ : HeckeGen n)], c),
         ((⟨x⟩ : HeckeGen n) :: u'', -(c * (hp.q - hp.q⁻¹))), (u'', -c)])
      (AlgElement.ofTerms
        [(u'' ++ [(⟨z⟩ : HeckeGen n)], c * (hp.q - hp.q⁻¹)),
         ((⟨x⟩ : HeckeGen n) :: u'', -(c * (hp.q - hp.q⁻¹)))]) := by
    have hval : (AlgElement.ofTerms
        [(u'' ++ [(⟨z⟩ : HeckeGen n), (⟨z⟩ : HeckeGen n)], c),
         ((⟨x⟩ : HeckeGen n) :: u'', -(c * (hp.q - hp.q⁻¹))), (u'', -c)]).coeff
        (u'' ++ (heckeRelation z hp).lm (heckeOrder n) ++ []) = c := by
      rw [heckeRelation_lm, show (u'' ++ [(⟨z⟩ : HeckeGen n), ⟨z⟩] ++ ([] : Monomial (HeckeGen n)))
        = u'' ++ [(⟨z⟩ : HeckeGen n), (⟨z⟩ : HeckeGen n)] by simp]
      simp [AlgElement.ofTerms_coeff, Ne.symm hneV, Ne.symm hneV']
    refine ⟨heckeRelation z hp, heckeRelation_mem hn hp z, u'', [], c, ?_, ?_, ?_⟩
    · rw [hval]; exact hc
    · rw [hval, heckeRelation_lc]; ring
    · intro m
      show _ = _ - c * (AlgElement.contextMul u'' (heckeRelation z hp).relation []).coeff m
      simp only [heckeRelation, AlgElement.contextMul_ofTerms_coeff, List.map_cons,
        List.map_nil, List.append_nil,
        AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil, decide_eq_true_eq]
      split_ifs <;>
        simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring
  have s₃ : SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms
        [(u'' ++ [(⟨z⟩ : HeckeGen n)], c * (hp.q - hp.q⁻¹)),
         ((⟨x⟩ : HeckeGen n) :: u'', -(c * (hp.q - hp.q⁻¹)))])
      AlgElement.zero := by
    have hval : (AlgElement.ofTerms
        [(u'' ++ [(⟨z⟩ : HeckeGen n)], c * (hp.q - hp.q⁻¹)),
         ((⟨x⟩ : HeckeGen n) :: u'', -(c * (hp.q - hp.q⁻¹)))]).coeff
        ([] ++ r.lm (heckeOrder n) ++ []) = -(c * (hp.q - hp.q⁻¹)) := by
      rw [hlm, show (([] : Monomial (HeckeGen n)) ++ ((⟨x⟩ : HeckeGen n) :: u'') ++ [])
        = (⟨x⟩ : HeckeGen n) :: u'' by simp]
      simp [AlgElement.ofTerms_coeff, hwne]
    refine ⟨r, hr, [], [], -(hp.q - hp.q⁻¹), ?_, ?_, ?_⟩
    · rw [hval]
      exact neg_ne_zero.mpr (mul_ne_zero hc hh)
    · rw [hval, hlc]; ring
    · intro m
      show (0 : ℝ) = _
        - (-(hp.q - hp.q⁻¹)) * (AlgElement.contextMul [] r.relation []).coeff m
      rw [AlgElement.contextMul_coeff_congr [] [] hrel m,
        AlgElement.contextMul_ofTerms_coeff]
      simp only [List.map_cons, List.map_nil, List.nil_append, List.append_nil,
        AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil, decide_eq_true_eq]
      split_ifs <;>
        simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring
  exact ⟨AlgElement.zero,
    ⟨(((MultiStepReduction.refl _).step s₁).step s₂).step s₃,
      isNormalForm_of_isZero AlgElement.isZero_zero⟩,
    AlgElement.isZero_zero⟩

/-! ### The instances

Far-commutation and Yang–Baxter satisfy §4q's cyclic-position hypothesis, and
Bokut–Shiao does **only at `j = i − 1`**, where §4j identifies it with
Yang–Baxter. That is the asymmetry with §4p, and it is not cosmetic: it is why
the general Bokut–Shiao rule against the quadratic rule on the left is an
eight-step composition rather than a three-step one, and so is *not* covered
here. -/

/-- Far-commutation: `u'' = [σⱼ]`, `x = z = i`, `c = 1`. -/
theorem quad_farComm_resolves {n : ℕ} (hn : 0 < n) (hp : HeckeParams) {i j : Fin n}
    (hij : j.val + 1 < i.val) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (oc hp (farCommRelation i j) [(⟨j⟩ : HeckeGen n)] i
        (farCommRelation_lm i j (by omega))).spoly nf ∧ nf.isZero :=
  oc_reduces_to_zero hp (farCommRelation i j) [(⟨j⟩ : HeckeGen n)] i i 1 hn
    (fun _ => rfl) (farCommRelation_lm i j (by omega))
    (farCommRelation_lc i j (by omega)) one_ne_zero
    (farCommRelation_mem hn hp hij)

/-- Yang–Baxter: `u'' = [σᵢ₋₁, σᵢ]`, `x = i`, `z = i − 1`, `c = −1`. Terms in the
opposite order to the family's normal form again, hence the coefficientwise
`hrel`. -/
theorem quad_yangBaxter_resolves {n : ℕ} (hn : 0 < n) (hp : HeckeParams) {i' i : Fin n}
    (hi : i'.val + 1 = i.val) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (oc hp (yangBaxterRelation i' i) [(⟨i'⟩ : HeckeGen n), ⟨i⟩] i
        (yangBaxterRelation_lm i' i (by omega))).spoly nf ∧ nf.isZero := by
  refine oc_reduces_to_zero hp (yangBaxterRelation i' i)
    [(⟨i'⟩ : HeckeGen n), ⟨i⟩] i i' (-1) hn ?_
    (yangBaxterRelation_lm i' i (by omega))
    (DegenerateYbBs.yangBaxter_lc hi) (by norm_num)
    (yangBaxterRelation_mem hn hp hi)
  intro w
  show (AlgElement.ofTerms [([(⟨i'⟩ : HeckeGen n), ⟨i⟩, ⟨i'⟩], (1 : ℝ)),
      ([(⟨i⟩ : HeckeGen n), ⟨i'⟩, ⟨i⟩], -1)]).coeff w = _
  simp only [List.cons_append, List.nil_append, AlgElement.ofTerms_coeff,
    List.filter_cons, List.filter_nil, decide_eq_true_eq]
  split_ifs <;>
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

/-- Bokut–Shiao **at `j = i − 1` only**. `bsWord₂ i' i j = σᵢ₋₁ :: descWord i j`
puts the extra letter on the left, so for `j < i − 1` the other word is not
`u'' ++ [σ_z]` and this family does not reach it. -/
theorem quad_bokutShiao_resolves {n : ℕ} (hn : 0 < n) (hp : HeckeParams) {i' i : Fin n}
    (hi : i'.val + 1 = i.val) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (oc hp (bokutShiaoRelation i' i i') [(⟨i'⟩ : HeckeGen n), ⟨i⟩] i
        (by rw [bokutShiaoRelation_lm hi (le_refl _), bsWord₁_at_pred hi])).spoly nf
      ∧ nf.isZero := by
  refine oc_reduces_to_zero hp (bokutShiaoRelation i' i i')
    [(⟨i'⟩ : HeckeGen n), ⟨i⟩] i i' 1 hn ?_
    (by rw [bokutShiaoRelation_lm hi (le_refl _), bsWord₁_at_pred hi])
    (bokutShiaoRelation_lc hi (le_refl _)) one_ne_zero
    (bokutShiaoRelation_mem hn hp hi (le_refl _))
  intro w
  rw [bokutShiaoRelation_at_pred hi]; rfl

end CyclicQuadLeft

/-! ## §4r  The braid self-overlap `σᵢσᵢ₋₁σᵢσᵢ₋₁σᵢ`

The single largest block of what remains at `n = 4`: **twelve** of the forty
compositions, and the classical one — the braid relation overlapping itself.

Three words carry it (`σ₁σ₀σ₁σ₀σ₁`, `σ₂σ₁σ₂σ₁σ₂`, `σ₃σ₂σ₃σ₂σ₃`) and each carries
*two* rules with the same leading monomial (§4j: Yang–Baxter, and Bokut–Shiao at
`j = i − 1`), so four ordered rule-pairs per word. Stating the family for an
abstract pair `r₁, r₂` — each with leading monomial `σᵢσᵢ₋₁σᵢ` and relation
`c·σᵢσᵢ₋₁σᵢ − c·σᵢ₋₁σᵢσᵢ₋₁` — covers all twelve at once, and generally in `n`.

**The S-polynomial is two terms.** Both rules lead on the ambient word, so it
cancels and nothing about `c₁`, `c₂` survives except their product:

    spoly = c₁c₂ · ( σᵢσᵢ₋₁σᵢ₋₁σᵢσᵢ₋₁  −  σᵢ₋₁σᵢσᵢ₋₁σᵢ₋₁σᵢ )

**The chain is eight steps**, derived from the `n = 4` confluence engine and
recorded here because it is the specification the remaining proof has to meet.
Writing `I = σᵢ`, `J = σᵢ₋₁`, and `K = c₁c₂`:

| # | target | rule | context | coefficient |
|---|---|---|---|---|
| 1 | `IJJIJ` | `Q_{i-1}` | `(I ∣ IJ)` | `K` |
| 2 | `JIJJI` | `Q_{i-1}` | `(JI ∣ I)` | `−K` |
| 3 | `IJIJ` | `r₁` | `(ε ∣ J)` | `K·h·c₁` |
| 4 | `JIJI` | `r₁` | `(J ∣ ε)` | `−K·h·c₁` |
| 5 | `JIJJ` | `Q_{i-1}` | `(JI ∣ ε)` | `K·h` |
| 6 | `JJIJ` | `Q_{i-1}` | `(ε ∣ IJ)` | `−K·h` |
| 7 | `IIJ` | `Q_i` | `(ε ∣ J)` | `K` |
| 8 | `JII` | `Q_i` | `(J ∣ ε)` | `−K` |

Four applications of the quadratic rule at `i − 1`, two of the braid rule itself,
two of the quadratic rule at `i`. No intermediate exceeds **five** terms, and
`h²` appears in exactly one of them (`F₅`) before cancelling. Steps 3 and 4 need
`c₁ · c₁ = 1` — both instances have `c = ±1` — because the step coefficient must
satisfy `c₃ · lc(r₁) = K·h` and `lc(r₁) = c₁`.

`h ≠ 0` is needed for steps 3–6, as in §4p and §4q. -/

namespace BraidSelfOverlap

variable {n : ℕ} (hp : HeckeParams) (i' i : Fin n) (c₁ c₂ : ℝ)

/-- `σᵢσᵢ₋₁σᵢ` — the shared leading monomial. -/
def wHi : Monomial (HeckeGen n) := [⟨i⟩, ⟨i'⟩, ⟨i⟩]

/-- `σᵢ₋₁σᵢσᵢ₋₁` — the other word of both rules. -/
def wLo : Monomial (HeckeGen n) := [⟨i'⟩, ⟨i⟩, ⟨i'⟩]

/-- The composition of two rules that both lead on `σᵢσᵢ₋₁σᵢ`, overlapping in the
middle letter — the braid relation against itself. -/
noncomputable def oc (r₁ r₂ : ReductionRule (HeckeGen n) ℝ)
    (hlm₁ : r₁.lm (heckeOrder n) = wHi i' i)
    (hlm₂ : r₂.lm (heckeOrder n) = wHi i' i) :
    OverlapComposition (HeckeGen n) ℝ (heckeOrder n) where
  rule₁ := r₁
  rule₂ := r₂
  left := [⟨i⟩, ⟨i'⟩]
  overlap := [⟨i⟩]
  right := [⟨i'⟩, ⟨i⟩]
  lm₁_decomp := hlm₁
  lm₂_decomp := hlm₂
  overlap_nonempty := by simp

/-- **The S-polynomial: two terms, and the leading coefficients enter only as
their product.** The ambient word `σᵢσᵢ₋₁σᵢσᵢ₋₁σᵢ` is reached from both sides and
cancels. -/
theorem oc_spoly_coeff (r₁ r₂ : ReductionRule (HeckeGen n) ℝ)
    (hrel₁ : ∀ w, r₁.relation.coeff w
      = (AlgElement.ofTerms [(wHi i' i, c₁), (wLo i' i, -c₁)]).coeff w)
    (hrel₂ : ∀ w, r₂.relation.coeff w
      = (AlgElement.ofTerms [(wHi i' i, c₂), (wLo i' i, -c₂)]).coeff w)
    (hlm₁ : r₁.lm (heckeOrder n) = wHi i' i) (hlm₂ : r₂.lm (heckeOrder n) = wHi i' i)
    (hlc₁ : r₁.lc (heckeOrder n) = c₁) (hlc₂ : r₂.lc (heckeOrder n) = c₂)
    (m : Monomial (HeckeGen n)) :
    (oc i' i r₁ r₂ hlm₁ hlm₂).spoly.coeff m
      = (AlgElement.ofTerms
          [([(⟨i⟩ : HeckeGen n), ⟨i'⟩, ⟨i'⟩, ⟨i⟩, ⟨i'⟩], c₁ * c₂),
           ([(⟨i'⟩ : HeckeGen n), ⟨i⟩, ⟨i'⟩, ⟨i'⟩, ⟨i⟩], -(c₁ * c₂))]).coeff m := by
  show r₂.lc (heckeOrder n)
      * (AlgElement.contextMul [] r₁.relation [(⟨i'⟩ : HeckeGen n), ⟨i⟩]).coeff m
    - r₁.lc (heckeOrder n)
      * (AlgElement.contextMul [(⟨i⟩ : HeckeGen n), ⟨i'⟩] r₂.relation []).coeff m
    = _
  rw [hlc₁, hlc₂,
    AlgElement.contextMul_coeff_congr [] [(⟨i'⟩ : HeckeGen n), ⟨i⟩] hrel₁ m,
    AlgElement.contextMul_coeff_congr [(⟨i⟩ : HeckeGen n), ⟨i'⟩] [] hrel₂ m,
    AlgElement.contextMul_ofTerms_coeff, AlgElement.contextMul_ofTerms_coeff]
  simp only [wHi, wLo, List.map_cons, List.map_nil, List.nil_append, List.append_nil,
    List.cons_append, AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil,
    decide_eq_true_eq]
  split_ifs <;>
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

/-! ### The chain

`F₀ … F₇` are the stages, `F₀` the S-polynomial. Named rather than inlined: each
appears three times — a step's source, its target, and its coefficient lemma —
and five-term elements written out three times over are unreadable.

Each step is its own theorem. Heartbeats are budgeted **per declaration**, and
eight steps against five-term elements do not fit one 200 000 budget; the same
splitting the H₄ generator tables needed. -/

/-- Stage `0` of the chain — the S-polynomial. -/
noncomputable def F0 (_hp : HeckeParams) (i' i : Fin n) (c₁ c₂ : ℝ) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [([(⟨i⟩ : HeckeGen n), ⟨i'⟩, ⟨i'⟩, ⟨i⟩, ⟨i'⟩], c₁ * c₂),
     ([(⟨i'⟩ : HeckeGen n), ⟨i⟩, ⟨i'⟩, ⟨i'⟩, ⟨i⟩], -(c₁ * c₂))]

/-- Stage `1` of the chain. -/
noncomputable def F1 (hp : HeckeParams) (i' i : Fin n) (c₁ c₂ : ℝ) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [([(⟨i⟩ : HeckeGen n), ⟨i⟩, ⟨i'⟩], c₁ * c₂),
     ([(⟨i⟩ : HeckeGen n), ⟨i'⟩, ⟨i⟩, ⟨i'⟩], c₁ * c₂ * (hp.q - hp.q⁻¹)),
     ([(⟨i'⟩ : HeckeGen n), ⟨i⟩, ⟨i'⟩, ⟨i'⟩, ⟨i⟩], -(c₁ * c₂))]

/-- Stage `2` of the chain. -/
noncomputable def F2 (hp : HeckeParams) (i' i : Fin n) (c₁ c₂ : ℝ) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [([(⟨i⟩ : HeckeGen n), ⟨i⟩, ⟨i'⟩], c₁ * c₂),
     ([(⟨i⟩ : HeckeGen n), ⟨i'⟩, ⟨i⟩, ⟨i'⟩], c₁ * c₂ * (hp.q - hp.q⁻¹)),
     ([(⟨i'⟩ : HeckeGen n), ⟨i⟩, ⟨i⟩], -(c₁ * c₂)),
     ([(⟨i'⟩ : HeckeGen n), ⟨i⟩, ⟨i'⟩, ⟨i⟩], -(c₁ * c₂ * (hp.q - hp.q⁻¹)))]

/-- Stage `3` of the chain. -/
noncomputable def F3 (hp : HeckeParams) (i' i : Fin n) (c₁ c₂ : ℝ) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [([(⟨i⟩ : HeckeGen n), ⟨i⟩, ⟨i'⟩], c₁ * c₂),
     ([(⟨i'⟩ : HeckeGen n), ⟨i⟩, ⟨i⟩], -(c₁ * c₂)),
     ([(⟨i'⟩ : HeckeGen n), ⟨i⟩, ⟨i'⟩, ⟨i'⟩], c₁ * c₂ * (hp.q - hp.q⁻¹)),
     ([(⟨i'⟩ : HeckeGen n), ⟨i⟩, ⟨i'⟩, ⟨i⟩], -(c₁ * c₂ * (hp.q - hp.q⁻¹)))]

/-- Stage `4` of the chain. -/
noncomputable def F4 (hp : HeckeParams) (i' i : Fin n) (c₁ c₂ : ℝ) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [([(⟨i⟩ : HeckeGen n), ⟨i⟩, ⟨i'⟩], c₁ * c₂),
     ([(⟨i'⟩ : HeckeGen n), ⟨i⟩, ⟨i⟩], -(c₁ * c₂)),
     ([(⟨i'⟩ : HeckeGen n), ⟨i⟩, ⟨i'⟩, ⟨i'⟩], c₁ * c₂ * (hp.q - hp.q⁻¹)),
     ([(⟨i'⟩ : HeckeGen n), ⟨i'⟩, ⟨i⟩, ⟨i'⟩], -(c₁ * c₂ * (hp.q - hp.q⁻¹)))]

/-- Stage `5` of the chain. -/
noncomputable def F5 (hp : HeckeParams) (i' i : Fin n) (c₁ c₂ : ℝ) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [([(⟨i⟩ : HeckeGen n), ⟨i⟩, ⟨i'⟩], c₁ * c₂),
     ([(⟨i'⟩ : HeckeGen n), ⟨i⟩, ⟨i⟩], -(c₁ * c₂)),
     ([(⟨i'⟩ : HeckeGen n), ⟨i⟩], c₁ * c₂ * (hp.q - hp.q⁻¹)),
     ([(⟨i'⟩ : HeckeGen n), ⟨i⟩, ⟨i'⟩], c₁ * c₂ * (hp.q - hp.q⁻¹) * (hp.q - hp.q⁻¹)),
     ([(⟨i'⟩ : HeckeGen n), ⟨i'⟩, ⟨i⟩, ⟨i'⟩], -(c₁ * c₂ * (hp.q - hp.q⁻¹)))]

/-- Stage `6` of the chain. -/
noncomputable def F6 (hp : HeckeParams) (i' i : Fin n) (c₁ c₂ : ℝ) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [([(⟨i⟩ : HeckeGen n), ⟨i⟩, ⟨i'⟩], c₁ * c₂),
     ([(⟨i'⟩ : HeckeGen n), ⟨i⟩, ⟨i⟩], -(c₁ * c₂)),
     ([(⟨i'⟩ : HeckeGen n), ⟨i⟩], c₁ * c₂ * (hp.q - hp.q⁻¹)),
     ([(⟨i⟩ : HeckeGen n), ⟨i'⟩], -(c₁ * c₂ * (hp.q - hp.q⁻¹)))]

/-- Stage `7` of the chain. -/
noncomputable def F7 (hp : HeckeParams) (i' i : Fin n) (c₁ c₂ : ℝ) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [([(⟨i'⟩ : HeckeGen n), ⟨i⟩, ⟨i⟩], -(c₁ * c₂)),
     ([(⟨i'⟩ : HeckeGen n)], c₁ * c₂),
     ([(⟨i'⟩ : HeckeGen n), ⟨i⟩], c₁ * c₂ * (hp.q - hp.q⁻¹))]

theorem chainStep1 (hn : 0 < n) (hne : ((⟨i⟩ : HeckeGen n)) ≠ ⟨i'⟩) (hK : c₁ * c₂ ≠ 0) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (F0 hp i' i c₁ c₂) (F1 hp i' i c₁ c₂) := by
  have hv : (F0 hp i' i c₁ c₂).coeff ([(⟨i⟩ : HeckeGen n)] ++ (heckeRelation i' hp).lm (heckeOrder n) ++ [(⟨i⟩ : HeckeGen n), ⟨i'⟩]) = c₁ * c₂ := by
    rw [heckeRelation_lm, show ([(⟨i⟩ : HeckeGen n)] ++ [(⟨i'⟩ : HeckeGen n), ⟨i'⟩] ++ [(⟨i⟩ : HeckeGen n), ⟨i'⟩] : Monomial (HeckeGen n)) = [(⟨i⟩ : HeckeGen n), ⟨i'⟩, ⟨i'⟩, ⟨i⟩, ⟨i'⟩] by simp]
    simp [F0, AlgElement.ofTerms_coeff, hne, hne.symm]
  refine ⟨heckeRelation i' hp, heckeRelation_mem hn hp i', [(⟨i⟩ : HeckeGen n)], [(⟨i⟩ : HeckeGen n), ⟨i'⟩], c₁ * c₂, ?_, ?_, ?_⟩
  · rw [hv]; exact hK
  · rw [hv, heckeRelation_lc]; ring
  · intro m
    show _ = _ - (c₁ * c₂) * (AlgElement.contextMul [(⟨i⟩ : HeckeGen n)] (heckeRelation i' hp).relation [(⟨i⟩ : HeckeGen n), ⟨i'⟩]).coeff m
    simp only [F0, F1, heckeRelation,
      AlgElement.contextMul_ofTerms_coeff,
      List.map_cons, List.map_nil, List.nil_append,
      List.cons_append, AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil,
      decide_eq_true_eq]
    split_ifs <;>
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

theorem chainStep2 (hn : 0 < n) (hne : ((⟨i⟩ : HeckeGen n)) ≠ ⟨i'⟩) (hK : c₁ * c₂ ≠ 0) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (F1 hp i' i c₁ c₂) (F2 hp i' i c₁ c₂) := by
  have hv : (F1 hp i' i c₁ c₂).coeff ([(⟨i'⟩ : HeckeGen n), ⟨i⟩] ++ (heckeRelation i' hp).lm (heckeOrder n) ++ [(⟨i⟩ : HeckeGen n)]) = -(c₁ * c₂) := by
    rw [heckeRelation_lm, show ([(⟨i'⟩ : HeckeGen n), ⟨i⟩] ++ [(⟨i'⟩ : HeckeGen n), ⟨i'⟩] ++ [(⟨i⟩ : HeckeGen n)] : Monomial (HeckeGen n)) = [(⟨i'⟩ : HeckeGen n), ⟨i⟩, ⟨i'⟩, ⟨i'⟩, ⟨i⟩] by simp]
    simp [F1, AlgElement.ofTerms_coeff, hne, hne.symm]
  refine ⟨heckeRelation i' hp, heckeRelation_mem hn hp i', [(⟨i'⟩ : HeckeGen n), ⟨i⟩], [(⟨i⟩ : HeckeGen n)], -(c₁ * c₂), ?_, ?_, ?_⟩
  · rw [hv]; exact neg_ne_zero.mpr hK
  · rw [hv, heckeRelation_lc]; ring
  · intro m
    show _ = _ - (-(c₁ * c₂)) * (AlgElement.contextMul [(⟨i'⟩ : HeckeGen n), ⟨i⟩] (heckeRelation i' hp).relation [(⟨i⟩ : HeckeGen n)]).coeff m
    simp only [F1, F2, heckeRelation,
      AlgElement.contextMul_ofTerms_coeff,
      List.map_cons, List.map_nil, List.nil_append,
      List.cons_append, AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil,
      decide_eq_true_eq]
    split_ifs <;>
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

theorem chainStep3 (hn : 0 < n) (hne : ((⟨i⟩ : HeckeGen n)) ≠ ⟨i'⟩) (hK : c₁ * c₂ ≠ 0) (hh : (hp.q - hp.q⁻¹) ≠ 0)
    (r₁ : ReductionRule (HeckeGen n) ℝ)
    (hrel₁ : ∀ w, r₁.relation.coeff w
      = (AlgElement.ofTerms [(wHi i' i, c₁), (wLo i' i, -c₁)]).coeff w)
    (hlm₁ : r₁.lm (heckeOrder n) = wHi i' i) (hlc₁ : r₁.lc (heckeOrder n) = c₁)
    (hsq : c₁ * c₁ = 1) (hr₁ : r₁ ∈ (heckeCompletedRewritingSystem n hn hp).rules) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (F2 hp i' i c₁ c₂) (F3 hp i' i c₁ c₂) := by
  have hv : (F2 hp i' i c₁ c₂).coeff ([] ++ (r₁).lm (heckeOrder n) ++ [(⟨i'⟩ : HeckeGen n)]) = c₁ * c₂ * (hp.q - hp.q⁻¹) := by
    rw [hlm₁, show ([] ++ wHi i' i ++ [(⟨i'⟩ : HeckeGen n)] : Monomial (HeckeGen n)) = [(⟨i⟩ : HeckeGen n), ⟨i'⟩, ⟨i⟩, ⟨i'⟩] by simp [wHi]]
    simp [F2, AlgElement.ofTerms_coeff, hne, hne.symm]
  have hc3 : c₁ ^ 3 = c₁ := by
    have h3 : c₁ ^ 3 = c₁ * (c₁ * c₁) := by ring
    rw [h3, hsq, mul_one]
  refine ⟨r₁, hr₁, [], [(⟨i'⟩ : HeckeGen n)], c₁ * c₂ * (hp.q - hp.q⁻¹) * c₁, ?_, ?_, ?_⟩
  · rw [hv]; exact mul_ne_zero hK hh
  · rw [hv, hlc₁]
    rw [mul_assoc, hsq, mul_one]
  · intro m
    show _ = _ - (c₁ * c₂ * (hp.q - hp.q⁻¹) * c₁) * (AlgElement.contextMul [] (r₁).relation [(⟨i'⟩ : HeckeGen n)]).coeff m
    rw [AlgElement.contextMul_coeff_congr [] [(⟨i'⟩ : HeckeGen n)] hrel₁ m,
      AlgElement.contextMul_ofTerms_coeff]
    simp only [F2, F3, wHi, wLo,
      List.map_cons, List.map_nil, List.nil_append,
      List.cons_append, AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil,
      decide_eq_true_eq]
    split_ifs <;>
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;>
      ring_nf <;> (try simp only [hc3]) <;> (try ring)

theorem chainStep4 (hn : 0 < n) (hne : ((⟨i⟩ : HeckeGen n)) ≠ ⟨i'⟩) (hK : c₁ * c₂ ≠ 0) (hh : (hp.q - hp.q⁻¹) ≠ 0)
    (r₁ : ReductionRule (HeckeGen n) ℝ)
    (hrel₁ : ∀ w, r₁.relation.coeff w
      = (AlgElement.ofTerms [(wHi i' i, c₁), (wLo i' i, -c₁)]).coeff w)
    (hlm₁ : r₁.lm (heckeOrder n) = wHi i' i) (hlc₁ : r₁.lc (heckeOrder n) = c₁)
    (hsq : c₁ * c₁ = 1) (hr₁ : r₁ ∈ (heckeCompletedRewritingSystem n hn hp).rules) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (F3 hp i' i c₁ c₂) (F4 hp i' i c₁ c₂) := by
  have hv : (F3 hp i' i c₁ c₂).coeff ([(⟨i'⟩ : HeckeGen n)] ++ (r₁).lm (heckeOrder n) ++ []) = -(c₁ * c₂ * (hp.q - hp.q⁻¹)) := by
    rw [hlm₁, show ([(⟨i'⟩ : HeckeGen n)] ++ wHi i' i ++ [] : Monomial (HeckeGen n)) = [(⟨i'⟩ : HeckeGen n), ⟨i⟩, ⟨i'⟩, ⟨i⟩] by simp [wHi]]
    simp [F3, AlgElement.ofTerms_coeff, hne, hne.symm]
  have hc3 : c₁ ^ 3 = c₁ := by
    have h3 : c₁ ^ 3 = c₁ * (c₁ * c₁) := by ring
    rw [h3, hsq, mul_one]
  refine ⟨r₁, hr₁, [(⟨i'⟩ : HeckeGen n)], [], -(c₁ * c₂ * (hp.q - hp.q⁻¹) * c₁), ?_, ?_, ?_⟩
  · rw [hv]; exact neg_ne_zero.mpr (mul_ne_zero hK hh)
  · rw [hv, hlc₁]
    rw [neg_mul, mul_assoc, hsq, mul_one]
  · intro m
    show _ = _ - (-(c₁ * c₂ * (hp.q - hp.q⁻¹) * c₁)) * (AlgElement.contextMul [(⟨i'⟩ : HeckeGen n)] (r₁).relation []).coeff m
    rw [AlgElement.contextMul_coeff_congr [(⟨i'⟩ : HeckeGen n)] [] hrel₁ m,
      AlgElement.contextMul_ofTerms_coeff]
    simp only [F3, F4, wHi, wLo,
      List.map_cons, List.map_nil, List.nil_append, List.append_nil,
      List.cons_append, AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil,
      decide_eq_true_eq]
    split_ifs <;>
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;>
      ring_nf <;> (try simp only [hc3]) <;> (try ring)

theorem chainStep5 (hn : 0 < n) (hne : ((⟨i⟩ : HeckeGen n)) ≠ ⟨i'⟩) (hK : c₁ * c₂ ≠ 0) (hh : (hp.q - hp.q⁻¹) ≠ 0) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (F4 hp i' i c₁ c₂) (F5 hp i' i c₁ c₂) := by
  have hv : (F4 hp i' i c₁ c₂).coeff ([(⟨i'⟩ : HeckeGen n), ⟨i⟩] ++ (heckeRelation i' hp).lm (heckeOrder n) ++ []) = c₁ * c₂ * (hp.q - hp.q⁻¹) := by
    rw [heckeRelation_lm, show ([(⟨i'⟩ : HeckeGen n), ⟨i⟩] ++ [(⟨i'⟩ : HeckeGen n), ⟨i'⟩] ++ [] : Monomial (HeckeGen n)) = [(⟨i'⟩ : HeckeGen n), ⟨i⟩, ⟨i'⟩, ⟨i'⟩] by simp]
    simp [F4, AlgElement.ofTerms_coeff, hne, hne.symm]
  refine ⟨heckeRelation i' hp, heckeRelation_mem hn hp i', [(⟨i'⟩ : HeckeGen n), ⟨i⟩], [], c₁ * c₂ * (hp.q - hp.q⁻¹), ?_, ?_, ?_⟩
  · rw [hv]; exact mul_ne_zero hK hh
  · rw [hv, heckeRelation_lc]; ring
  · intro m
    show _ = _ - (c₁ * c₂ * (hp.q - hp.q⁻¹)) * (AlgElement.contextMul [(⟨i'⟩ : HeckeGen n), ⟨i⟩] (heckeRelation i' hp).relation []).coeff m
    simp only [F4, F5, heckeRelation,
      AlgElement.contextMul_ofTerms_coeff,
      List.map_cons, List.map_nil, List.nil_append, List.append_nil,
      List.cons_append, AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil,
      decide_eq_true_eq]
    split_ifs <;>
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

theorem chainStep6 (hn : 0 < n) (hne : ((⟨i⟩ : HeckeGen n)) ≠ ⟨i'⟩) (hK : c₁ * c₂ ≠ 0) (hh : (hp.q - hp.q⁻¹) ≠ 0) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (F5 hp i' i c₁ c₂) (F6 hp i' i c₁ c₂) := by
  have hv : (F5 hp i' i c₁ c₂).coeff ([] ++ (heckeRelation i' hp).lm (heckeOrder n) ++ [(⟨i⟩ : HeckeGen n), ⟨i'⟩]) = -(c₁ * c₂ * (hp.q - hp.q⁻¹)) := by
    rw [heckeRelation_lm, show ([] ++ [(⟨i'⟩ : HeckeGen n), ⟨i'⟩] ++ [(⟨i⟩ : HeckeGen n), ⟨i'⟩] : Monomial (HeckeGen n)) = [(⟨i'⟩ : HeckeGen n), ⟨i'⟩, ⟨i⟩, ⟨i'⟩] by simp]
    simp [F5, AlgElement.ofTerms_coeff, hne]
  refine ⟨heckeRelation i' hp, heckeRelation_mem hn hp i', [], [(⟨i⟩ : HeckeGen n), ⟨i'⟩], -(c₁ * c₂ * (hp.q - hp.q⁻¹)), ?_, ?_, ?_⟩
  · rw [hv]; exact neg_ne_zero.mpr (mul_ne_zero hK hh)
  · rw [hv, heckeRelation_lc]; ring
  · intro m
    show _ = _ - (-(c₁ * c₂ * (hp.q - hp.q⁻¹))) * (AlgElement.contextMul [] (heckeRelation i' hp).relation [(⟨i⟩ : HeckeGen n), ⟨i'⟩]).coeff m
    simp only [F5, F6, heckeRelation,
      AlgElement.contextMul_ofTerms_coeff,
      List.map_cons, List.map_nil, List.nil_append,
      List.cons_append, AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil,
      decide_eq_true_eq]
    split_ifs <;>
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

theorem chainStep7 (hn : 0 < n) (hne : ((⟨i⟩ : HeckeGen n)) ≠ ⟨i'⟩) (hK : c₁ * c₂ ≠ 0) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (F6 hp i' i c₁ c₂) (F7 hp i' i c₁ c₂) := by
  have hv : (F6 hp i' i c₁ c₂).coeff ([] ++ (heckeRelation i hp).lm (heckeOrder n) ++ [(⟨i'⟩ : HeckeGen n)]) = c₁ * c₂ := by
    rw [heckeRelation_lm, show ([] ++ [(⟨i⟩ : HeckeGen n), ⟨i⟩] ++ [(⟨i'⟩ : HeckeGen n)] : Monomial (HeckeGen n)) = [(⟨i⟩ : HeckeGen n), ⟨i⟩, ⟨i'⟩] by simp]
    simp [F6, AlgElement.ofTerms_coeff, hne, hne.symm]
  refine ⟨heckeRelation i hp, heckeRelation_mem hn hp i, [], [(⟨i'⟩ : HeckeGen n)], c₁ * c₂, ?_, ?_, ?_⟩
  · rw [hv]; exact hK
  · rw [hv, heckeRelation_lc]; ring
  · intro m
    show _ = _ - (c₁ * c₂) * (AlgElement.contextMul [] (heckeRelation i hp).relation [(⟨i'⟩ : HeckeGen n)]).coeff m
    simp only [F6, F7, heckeRelation,
      AlgElement.contextMul_ofTerms_coeff,
      List.map_cons, List.map_nil, List.nil_append,
      List.cons_append, AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil,
      decide_eq_true_eq]
    split_ifs <;>
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

theorem chainStep8 (hn : 0 < n) (hK : c₁ * c₂ ≠ 0) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (F7 hp i' i c₁ c₂) (AlgElement.zero) := by
  have hv : (F7 hp i' i c₁ c₂).coeff ([(⟨i'⟩ : HeckeGen n)] ++ (heckeRelation i hp).lm (heckeOrder n) ++ []) = -(c₁ * c₂) := by
    rw [heckeRelation_lm, show ([(⟨i'⟩ : HeckeGen n)] ++ [(⟨i⟩ : HeckeGen n), ⟨i⟩] ++ [] : Monomial (HeckeGen n)) = [(⟨i'⟩ : HeckeGen n), ⟨i⟩, ⟨i⟩] by simp]
    simp [F7, AlgElement.ofTerms_coeff]
  refine ⟨heckeRelation i hp, heckeRelation_mem hn hp i, [(⟨i'⟩ : HeckeGen n)], [], -(c₁ * c₂), ?_, ?_, ?_⟩
  · rw [hv]; exact neg_ne_zero.mpr hK
  · rw [hv, heckeRelation_lc]; ring
  · intro m
    show _ = _ - (-(c₁ * c₂)) * (AlgElement.contextMul [(⟨i'⟩ : HeckeGen n)] (heckeRelation i hp).relation []).coeff m
    simp only [F7, heckeRelation,
      AlgElement.contextMul_ofTerms_coeff,
      AlgElement.zero, List.map_cons, List.map_nil, List.nil_append, List.append_nil,
      List.cons_append, AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil,
      decide_eq_true_eq]
    split_ifs <;>
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

/-- **Eight steps, to zero.**

`reducesToZero_congr` (§6) makes the last join: the chain runs on `F₀`, and
`oc_spoly_coeff` says the S-polynomial is coefficientwise `F₀`. That congruence
was built for the negation transfer; this is where it first pays. -/
theorem oc_reduces_to_zero (hn : 0 < n) (r₁ r₂ : ReductionRule (HeckeGen n) ℝ)
    (hrel₁ : ∀ w, r₁.relation.coeff w
      = (AlgElement.ofTerms [(wHi i' i, c₁), (wLo i' i, -c₁)]).coeff w)
    (hrel₂ : ∀ w, r₂.relation.coeff w
      = (AlgElement.ofTerms [(wHi i' i, c₂), (wLo i' i, -c₂)]).coeff w)
    (hlm₁ : r₁.lm (heckeOrder n) = wHi i' i) (hlm₂ : r₂.lm (heckeOrder n) = wHi i' i)
    (hlc₁ : r₁.lc (heckeOrder n) = c₁) (hlc₂ : r₂.lc (heckeOrder n) = c₂)
    (hc₁ : c₁ ≠ 0) (hc₂ : c₂ ≠ 0) (hsq : c₁ * c₁ = 1) (hii : i'.val + 1 = i.val)
    (hr₁ : r₁ ∈ (heckeCompletedRewritingSystem n hn hp).rules) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (oc i' i r₁ r₂ hlm₁ hlm₂).spoly nf ∧ nf.isZero := by
  have hh := hp.h_ne_zero
  have hK : c₁ * c₂ ≠ 0 := mul_ne_zero hc₁ hc₂
  have hne : ((⟨i⟩ : HeckeGen n)) ≠ ⟨i'⟩ := by
    intro hcon
    have := congrArg HeckeGen.rank hcon
    simp only [HeckeGen.rank] at this
    omega
  refine reducesToZero_congr ⟨AlgElement.zero,
    ⟨(MultiStepReduction.refl _)
      |>.step (chainStep1 hp i' i c₁ c₂ hn hne hK)
      |>.step (chainStep2 hp i' i c₁ c₂ hn hne hK)
      |>.step (chainStep3 hp i' i c₁ c₂ hn hne hK hh r₁ hrel₁ hlm₁ hlc₁ hsq hr₁)
      |>.step (chainStep4 hp i' i c₁ c₂ hn hne hK hh r₁ hrel₁ hlm₁ hlc₁ hsq hr₁)
      |>.step (chainStep5 hp i' i c₁ c₂ hn hne hK hh)
      |>.step (chainStep6 hp i' i c₁ c₂ hn hne hK hh)
      |>.step (chainStep7 hp i' i c₁ c₂ hn hne hK)
      |>.step (chainStep8 hp i' i c₁ c₂ hn hK),
      isNormalForm_of_isZero AlgElement.isZero_zero⟩, AlgElement.isZero_zero⟩ ?_
  intro m
  exact oc_spoly_coeff i' i c₁ c₂ r₁ r₂ hrel₁ hrel₂ hlm₁ hlm₂ hlc₁ hlc₂ m

/-! ### The four instances

`wHi i' i` is the shared leading monomial of `yangBaxterRelation i' i` and
`bokutShiaoRelation i' i i'` (§4j), so each of `r₁`, `r₂` may be either — four
ordered pairs, and at `n = 4` three choices of `i`, giving the **twelve**
compositions this family exists for.

Only `r₁` needs `c₁ * c₁ = 1` and membership; `r₂` enters through its relation,
leading monomial and leading coefficient alone. -/

/-- The Yang–Baxter rule in the shape §4r wants, at `c = −1`. Its two terms are
listed in the opposite order, hence the coefficientwise statement. -/
theorem yb_hrel (_hi : i'.val + 1 = i.val) (w : Monomial (HeckeGen n)) :
    (yangBaxterRelation i' i).relation.coeff w
      = (AlgElement.ofTerms [(wHi i' i, (-1 : ℝ)), (wLo i' i, -(-1 : ℝ))]).coeff w := by
  show (AlgElement.ofTerms [([(⟨i'⟩ : HeckeGen n), ⟨i⟩, ⟨i'⟩], (1 : ℝ)),
      ([(⟨i⟩ : HeckeGen n), ⟨i'⟩, ⟨i⟩], -1)]).coeff w = _
  simp only [wHi, wLo, AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil,
    decide_eq_true_eq]
  split_ifs <;>
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

/-- The Bokut–Shiao rule at `j = i − 1`, at `c = 1`. Same terms, same order. -/
theorem bs_hrel (hi : i'.val + 1 = i.val) (w : Monomial (HeckeGen n)) :
    (bokutShiaoRelation i' i i').relation.coeff w
      = (AlgElement.ofTerms [(wHi i' i, (1 : ℝ)), (wLo i' i, -(1 : ℝ))]).coeff w := by
  rw [bokutShiaoRelation_at_pred hi]; rfl

theorem yb_hlm (hi : i'.val + 1 = i.val) :
    (yangBaxterRelation i' i).lm (heckeOrder n) = wHi i' i :=
  yangBaxterRelation_lm i' i (by omega)

theorem bs_hlm (hi : i'.val + 1 = i.val) :
    (bokutShiaoRelation i' i i').lm (heckeOrder n) = wHi i' i := by
  rw [bokutShiaoRelation_lm hi (le_refl _), bsWord₁_at_pred hi]; rfl

/-- **Yang–Baxter against Yang–Baxter.** -/
theorem yb_yb_resolves (hn : 0 < n) (hi : i'.val + 1 = i.val) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (oc i' i (yangBaxterRelation i' i) (yangBaxterRelation i' i)
        (yb_hlm i' i hi) (yb_hlm i' i hi)).spoly nf ∧ nf.isZero :=
  oc_reduces_to_zero hp i' i (-1) (-1) hn _ _ (yb_hrel i' i hi) (yb_hrel i' i hi)
    (yb_hlm i' i hi) (yb_hlm i' i hi)
    (DegenerateYbBs.yangBaxter_lc hi) (DegenerateYbBs.yangBaxter_lc hi)
    (by norm_num) (by norm_num) (by norm_num) hi (yangBaxterRelation_mem hn hp hi)

/-- **Yang–Baxter against Bokut–Shiao.** -/
theorem yb_bs_resolves (hn : 0 < n) (hi : i'.val + 1 = i.val) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (oc i' i (yangBaxterRelation i' i) (bokutShiaoRelation i' i i')
        (yb_hlm i' i hi) (bs_hlm i' i hi)).spoly nf ∧ nf.isZero :=
  oc_reduces_to_zero hp i' i (-1) 1 hn _ _ (yb_hrel i' i hi) (bs_hrel i' i hi)
    (yb_hlm i' i hi) (bs_hlm i' i hi)
    (DegenerateYbBs.yangBaxter_lc hi) (bokutShiaoRelation_lc hi (le_refl _))
    (by norm_num) one_ne_zero (by norm_num) hi (yangBaxterRelation_mem hn hp hi)

/-- **Bokut–Shiao against Yang–Baxter.** -/
theorem bs_yb_resolves (hn : 0 < n) (hi : i'.val + 1 = i.val) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (oc i' i (bokutShiaoRelation i' i i') (yangBaxterRelation i' i)
        (bs_hlm i' i hi) (yb_hlm i' i hi)).spoly nf ∧ nf.isZero :=
  oc_reduces_to_zero hp i' i 1 (-1) hn _ _ (bs_hrel i' i hi) (yb_hrel i' i hi)
    (bs_hlm i' i hi) (yb_hlm i' i hi)
    (bokutShiaoRelation_lc hi (le_refl _)) (DegenerateYbBs.yangBaxter_lc hi)
    one_ne_zero (by norm_num) (by norm_num) hi
    (bokutShiaoRelation_mem hn hp hi (le_refl _))

/-- **Bokut–Shiao against Bokut–Shiao.** -/
theorem bs_bs_resolves (hn : 0 < n) (hi : i'.val + 1 = i.val) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (oc i' i (bokutShiaoRelation i' i i') (bokutShiaoRelation i' i i')
        (bs_hlm i' i hi) (bs_hlm i' i hi)).spoly nf ∧ nf.isZero :=
  oc_reduces_to_zero hp i' i 1 1 hn _ _ (bs_hrel i' i hi) (bs_hrel i' i hi)
    (bs_hlm i' i hi) (bs_hlm i' i hi)
    (bokutShiaoRelation_lc hi (le_refl _)) (bokutShiaoRelation_lc hi (le_refl _))
    one_ne_zero one_ne_zero (by norm_num) hi
    (bokutShiaoRelation_mem hn hp hi (le_refl _))

end BraidSelfOverlap

/-! ## §4s  Bokut–Shiao against far-commutation at the **same** index

§4o did `j₀ + 1 = j` — the far-commutation rule extending the descending run by
one step, which resolves in a single application. This is the neighbouring case
`j₀ = j`, where the two rules share their bottom index. It does not resolve in
one step: the shared index puts `σⱼσⱼ` at the end of both words, so the quadratic
rule fires twice before the Bokut–Shiao rules can.

Writing `jp` for `j + 1` and using `descWord_snoc` (§4o) —
`descWord i j = descWord i jp ++ [σⱼ]`, and hence
`bsWord₂ i' i j = bsWord₂ i' i jp ++ [σⱼ]` — the S-polynomial is

    (descWord i jp ++ [σⱼ, σⱼ, σᵢ])  −  (bsWord₂ i' i jp ++ [σⱼ, σⱼ])

and both terms end in `σⱼσⱼ`. Four steps:

| # | target | rule | context | coefficient |
|---|---|---|---|---|
| 1 | the first term | `Q_j` | `(descWord i jp ∣ σᵢ)` | `1` |
| 2 | the second | `Q_j` | `(bsWord₂ i' i jp ∣ ε)` | `−1` |
| 3 | `bsWord₁ i j` | Bokut–Shiao at `j` | `(ε ∣ ε)` | `h` |
| 4 | `bsWord₁ i jp` | Bokut–Shiao at `jp` | `(ε ∣ ε)` | `1` |

Steps 3 and 4 use the family's **own** rules at two adjacent depths — the `h`
term the two squares leave behind is the Bokut–Shiao relation at `j`, the
constant term is the one at `jp`. That is the same downward self-completion §4o
exhibited, arriving here through the quadratic rule rather than directly.

**Where the side condition comes from.** Step 4 needs `bokutShiaoRelation i' i jp`
to *be* a rule, that is `j + 1 ≤ i − 1` — which is exactly the condition for
`σᵢσⱼ` to be a far-commutation word in the first place, so nothing is left over.
At `j = i − 1` there is no composition to resolve: `σᵢσᵢ₋₁` is a braid word, not a
commuting pair, and that case is §4r's. At `n = 4` this family is **three**
compositions, `(i', i, j) ∈ {(1,2,0), (2,3,0), (2,3,1)}`.

Every word in the chain is `descWord i jp` prefixed or suffixed, and the single
fact that tells the two sides apart is the first letter — `σᵢ` on the `bsWord₁`
side (because `descWord i jp` begins with `σᵢ`), `σᵢ₋₁` on the `bsWord₂` side.
`head_ne` is that observation, and apart from one length count it is the only
word-distinctness the chain needs. -/

namespace BokutShiaoFarCommSame

variable {n : ℕ}

/-- The composition of `bokutShiaoRelation i' i j` with `farCommRelation i j`,
overlapping in the single letter `σᵢ` — the same shape as §4o, with the
far-commutation rule's bottom index moved up to `j`. -/
noncomputable def oc {i' i j : Fin n} (hi : i'.val + 1 = i.val) (hj : j.val ≤ i'.val) :
    OverlapComposition (HeckeGen n) ℝ (heckeOrder n) where
  rule₁ := bokutShiaoRelation i' i j
  rule₂ := farCommRelation i j
  left := descWord i j
  overlap := [⟨i⟩]
  right := [⟨j⟩]
  lm₁_decomp := by rw [bokutShiaoRelation_lm hi hj]; rfl
  lm₂_decomp := by rw [farCommRelation_lm i j (by omega)]; rfl
  overlap_nonempty := by simp

/-- **The one word-distinctness fact the chain needs.** `descWord i jp` begins
with `σᵢ` (`descWord_cons`), and every `bsWord₂`-side word of the chain begins
with `σᵢ₋₁`; no length arithmetic and no knowledge of the tail is involved. -/
theorem head_ne {i' i jp : Fin n} (hi : i'.val + 1 = i.val) (hj : jp.val ≤ i'.val)
    (v w : Monomial (HeckeGen n)) :
    ((⟨i'⟩ : HeckeGen n) :: v) ≠ descWord i jp ++ w := by
  rw [descWord_cons hi hj, List.cons_append]
  intro hcon
  injection hcon with h1 _
  have := congrArg HeckeGen.rank h1
  simp only [HeckeGen.rank] at this
  omega

/-- `head_ne` the other way round; both directions occur, because the targeted
word is sometimes on the left of the comparison and sometimes on the right. -/
theorem head_ne' {i' i jp : Fin n} (hi : i'.val + 1 = i.val) (hj : jp.val ≤ i'.val)
    (v w : Monomial (HeckeGen n)) :
    descWord i jp ++ w ≠ (⟨i'⟩ : HeckeGen n) :: v :=
  fun hcon => head_ne hi hj v w hcon.symm

/-! ### The chain

`F₀ … F₃` are the stages, `F₀` the S-polynomial, and each step is its own
theorem — heartbeats are budgeted per declaration. -/

/-- Stage `0` — the S-polynomial. Both terms end in `σⱼσⱼ`. -/
noncomputable def F0 (_hp : HeckeParams) (i' i j jp : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(descWord i jp ++ [(⟨j⟩ : HeckeGen n), ⟨j⟩, ⟨i⟩], (1 : ℝ)),
     ((⟨i'⟩ : HeckeGen n) :: (descWord i jp ++ [(⟨j⟩ : HeckeGen n), ⟨j⟩]), -1)]

/-- Stage `1` — the square in the first term is out. -/
noncomputable def F1 (hp : HeckeParams) (i' i j jp : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(descWord i jp ++ [(⟨j⟩ : HeckeGen n), ⟨i⟩], hp.q - hp.q⁻¹),
     (descWord i jp ++ [(⟨i⟩ : HeckeGen n)], 1),
     ((⟨i'⟩ : HeckeGen n) :: (descWord i jp ++ [(⟨j⟩ : HeckeGen n), ⟨j⟩]), -1)]

/-- Stage `2` — both squares out. What is left is `h ·` the Bokut–Shiao relation
at `j`, plus the Bokut–Shiao relation at `jp`. -/
noncomputable def F2 (hp : HeckeParams) (i' i j jp : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(descWord i jp ++ [(⟨j⟩ : HeckeGen n), ⟨i⟩], hp.q - hp.q⁻¹),
     (descWord i jp ++ [(⟨i⟩ : HeckeGen n)], 1),
     ((⟨i'⟩ : HeckeGen n) :: (descWord i jp ++ [(⟨j⟩ : HeckeGen n)]), -(hp.q - hp.q⁻¹)),
     ((⟨i'⟩ : HeckeGen n) :: descWord i jp, -1)]

/-- Stage `3` — exactly the Bokut–Shiao relation at `jp`, which annihilates it. -/
noncomputable def F3 (_hp : HeckeParams) (i' i jp : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(descWord i jp ++ [(⟨i⟩ : HeckeGen n)], (1 : ℝ)),
     ((⟨i'⟩ : HeckeGen n) :: descWord i jp, -1)]

/-- **The S-polynomial.** The ambient word `descWord i j ++ [σᵢ, σⱼ]` is reached
from both sides and cancels identically; `descWord_snoc` then exhibits what
survives as `F₀`, with the square visible in both terms. -/
theorem oc_spoly_coeff (hp : HeckeParams) {i' i j jp : Fin n}
    (hi : i'.val + 1 = i.val) (hj : j.val ≤ i'.val) (hjp : j.val + 1 = jp.val)
    (hjpi : jp.val ≤ i'.val) (m : Monomial (HeckeGen n)) :
    (oc hi hj).spoly.coeff m = (F0 hp i' i j jp).coeff m := by
  have hDj : descWord i j = descWord i jp ++ [(⟨j⟩ : HeckeGen n)] :=
    descWord_snoc hjp (by omega : jp.val ≤ i.val)
  have hcyc : bsWord₂ i' i j = (⟨i'⟩ : HeckeGen n) :: descWord i j := by
    rw [bsWord₂, descWord_cons hi hj]
  show (farCommRelation i j).lc (heckeOrder n)
      * (AlgElement.contextMul [] (bokutShiaoRelation i' i j).relation [⟨j⟩]).coeff m
    - (bokutShiaoRelation i' i j).lc (heckeOrder n)
      * (AlgElement.contextMul (descWord i j) (farCommRelation i j).relation []).coeff m
    = _
  rw [farCommRelation_lc i j (by omega), bokutShiaoRelation_lc hi hj, one_mul, one_mul]
  simp only [F0, bokutShiaoRelation, farCommRelation, bsWord₁, hcyc, hDj,
    AlgElement.contextMul_ofTerms_coeff, List.map_cons, List.map_nil, List.nil_append,
    List.append_nil, List.cons_append, List.append_assoc,
    AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil, decide_eq_true_eq]
  split_ifs <;>
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

/-- Step 1 — the quadratic rule at `j`, in the context `(descWord i jp ∣ σᵢ)`. -/
theorem chainStep1 (hp : HeckeParams) (i' i j jp : Fin n) (hn : 0 < n)
    (hi : i'.val + 1 = i.val) (hjpi : jp.val ≤ i'.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (F0 hp i' i j jp) (F1 hp i' i j jp) := by
  have hv : (F0 hp i' i j jp).coeff
      (descWord i jp ++ (heckeRelation j hp).lm (heckeOrder n) ++ [(⟨i⟩ : HeckeGen n)])
      = 1 := by
    rw [heckeRelation_lm,
      show (descWord i jp ++ [(⟨j⟩ : HeckeGen n), ⟨j⟩] ++ [(⟨i⟩ : HeckeGen n)])
        = descWord i jp ++ [(⟨j⟩ : HeckeGen n), ⟨j⟩, ⟨i⟩] by simp]
    simp [F0, AlgElement.ofTerms_coeff, head_ne hi hjpi]
  refine ⟨heckeRelation j hp, heckeRelation_mem hn hp j, descWord i jp,
    [(⟨i⟩ : HeckeGen n)], 1, ?_, ?_, ?_⟩
  · rw [hv]; norm_num
  · rw [hv, heckeRelation_lc]; ring
  · intro m
    show _ = _ - (1 : ℝ) * (AlgElement.contextMul (descWord i jp)
      (heckeRelation j hp).relation [(⟨i⟩ : HeckeGen n)]).coeff m
    simp only [F0, F1, heckeRelation, AlgElement.contextMul_ofTerms_coeff,
      List.map_cons, List.map_nil, List.nil_append,
      List.cons_append, List.append_assoc,
      AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil, decide_eq_true_eq]
    split_ifs <;>
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

/-- Step 2 — the quadratic rule at `j` again, now in the context
`(σᵢ₋₁ descWord i jp ∣ ε)`; that prefix *is* `bsWord₂ i' i jp`, by
`descWord_cons`. -/
theorem chainStep2 (hp : HeckeParams) (i' i j jp : Fin n) (hn : 0 < n)
    (hi : i'.val + 1 = i.val) (hjpi : jp.val ≤ i'.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (F1 hp i' i j jp) (F2 hp i' i j jp) := by
  have hv : (F1 hp i' i j jp).coeff
      ((⟨i'⟩ : HeckeGen n) :: descWord i jp ++ (heckeRelation j hp).lm (heckeOrder n) ++ [])
      = -1 := by
    rw [heckeRelation_lm,
      show ((⟨i'⟩ : HeckeGen n) :: descWord i jp ++ [(⟨j⟩ : HeckeGen n), ⟨j⟩] ++ [])
        = (⟨i'⟩ : HeckeGen n) :: (descWord i jp ++ [(⟨j⟩ : HeckeGen n), ⟨j⟩]) by simp]
    simp [F1, AlgElement.ofTerms_coeff, head_ne' hi hjpi]
  refine ⟨heckeRelation j hp, heckeRelation_mem hn hp j,
    (⟨i'⟩ : HeckeGen n) :: descWord i jp, [], -1, ?_, ?_, ?_⟩
  · rw [hv]; norm_num
  · rw [hv, heckeRelation_lc]; ring
  · intro m
    show _ = _ - (-1 : ℝ) * (AlgElement.contextMul ((⟨i'⟩ : HeckeGen n) :: descWord i jp)
      (heckeRelation j hp).relation []).coeff m
    simp only [F1, F2, heckeRelation, AlgElement.contextMul_ofTerms_coeff,
      List.map_cons, List.map_nil, List.append_nil,
      List.cons_append,
      AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil, decide_eq_true_eq]
    split_ifs <;>
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

/-- Step 3 — the family's own rule at depth `j`, in empty context, clearing the
`h` term the two squares left. -/
theorem chainStep3 (hp : HeckeParams) (i' i j jp : Fin n) (hn : 0 < n)
    (hi : i'.val + 1 = i.val) (hj : j.val ≤ i'.val) (hjp : j.val + 1 = jp.val)
    (hjpi : jp.val ≤ i'.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (F2 hp i' i j jp) (F3 hp i' i jp) := by
  have hh := hp.h_ne_zero
  have hDj : descWord i j = descWord i jp ++ [(⟨j⟩ : HeckeGen n)] :=
    descWord_snoc hjp (by omega : jp.val ≤ i.val)
  have hcyc : bsWord₂ i' i j = (⟨i'⟩ : HeckeGen n) :: descWord i j := by
    rw [bsWord₂, descWord_cons hi hj]
  have hlen : descWord i jp ++ [(⟨i⟩ : HeckeGen n)]
      ≠ descWord i jp ++ [(⟨j⟩ : HeckeGen n), ⟨i⟩] := by
    intro hcon
    have := congrArg List.length hcon
    simp only [List.length_append, List.length_cons, List.length_nil] at this
    omega
  have hw : ([] : Monomial (HeckeGen n))
      ++ (bokutShiaoRelation i' i j).lm (heckeOrder n) ++ []
      = descWord i jp ++ [(⟨j⟩ : HeckeGen n), ⟨i⟩] := by
    rw [bokutShiaoRelation_lm hi hj]
    simp only [bsWord₁, hDj]
    simp
  have hv : (F2 hp i' i j jp).coeff
      (([] : Monomial (HeckeGen n)) ++ (bokutShiaoRelation i' i j).lm (heckeOrder n) ++ [])
      = hp.q - hp.q⁻¹ := by
    rw [hw]
    simp [F2, AlgElement.ofTerms_coeff, head_ne hi hjpi, hlen]
  refine ⟨bokutShiaoRelation i' i j, bokutShiaoRelation_mem hn hp hi hj, [], [],
    hp.q - hp.q⁻¹, ?_, ?_, ?_⟩
  · rw [hv]; exact hh
  · rw [hv, bokutShiaoRelation_lc hi hj]; ring
  · intro m
    show _ = _ - (hp.q - hp.q⁻¹)
      * (AlgElement.contextMul [] (bokutShiaoRelation i' i j).relation []).coeff m
    simp only [F2, F3, bokutShiaoRelation, bsWord₁, hcyc, hDj,
      AlgElement.contextMul_ofTerms_coeff, List.map_cons, List.map_nil,
      List.nil_append, List.append_nil, List.cons_append, List.append_assoc,
      AlgElement.ofTerms_coeff, List.filter_cons,
      List.filter_nil, decide_eq_true_eq]
    split_ifs <;>
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

/-- Step 4 — the family's own rule at depth `jp`, in empty context. `F₃` *is*
that relation, so the step lands on zero. -/
theorem chainStep4 (hp : HeckeParams) (i' i jp : Fin n) (hn : 0 < n)
    (hi : i'.val + 1 = i.val) (hjpi : jp.val ≤ i'.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (F3 hp i' i jp) AlgElement.zero := by
  have hcyc : bsWord₂ i' i jp = (⟨i'⟩ : HeckeGen n) :: descWord i jp := by
    rw [bsWord₂, descWord_cons hi hjpi]
  have hw : ([] : Monomial (HeckeGen n))
      ++ (bokutShiaoRelation i' i jp).lm (heckeOrder n) ++ []
      = descWord i jp ++ [(⟨i⟩ : HeckeGen n)] := by
    rw [bokutShiaoRelation_lm hi hjpi]
    simp only [bsWord₁]
    simp
  have hv : (F3 hp i' i jp).coeff
      (([] : Monomial (HeckeGen n)) ++ (bokutShiaoRelation i' i jp).lm (heckeOrder n) ++ [])
      = 1 := by
    rw [hw]
    simp [F3, AlgElement.ofTerms_coeff, head_ne hi hjpi]
  refine ⟨bokutShiaoRelation i' i jp, bokutShiaoRelation_mem hn hp hi hjpi, [], [], 1,
    ?_, ?_, ?_⟩
  · rw [hv]; norm_num
  · rw [hv, bokutShiaoRelation_lc hi hjpi]; ring
  · intro m
    show _ = _ - (1 : ℝ)
      * (AlgElement.contextMul [] (bokutShiaoRelation i' i jp).relation []).coeff m
    simp only [F3, bokutShiaoRelation, bsWord₁, hcyc, AlgElement.zero,
      AlgElement.contextMul_ofTerms_coeff, List.map_cons, List.map_nil,
      List.nil_append, List.append_nil,
      AlgElement.ofTerms_coeff, List.filter_cons,
      List.filter_nil, decide_eq_true_eq]
    split_ifs <;>
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

/-- **Four steps, to zero.** `reducesToZero_congr` (§6) joins the chain, which
runs on `F₀`, to the S-polynomial, which `oc_spoly_coeff` says is `F₀`
coefficientwise. -/
theorem oc_reduces_to_zero (hp : HeckeParams) {i' i j jp : Fin n} (hn : 0 < n)
    (hi : i'.val + 1 = i.val) (hj : j.val ≤ i'.val) (hjp : j.val + 1 = jp.val)
    (hjpi : jp.val ≤ i'.val) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (oc hi hj).spoly nf ∧ nf.isZero := by
  refine reducesToZero_congr ⟨AlgElement.zero,
    ⟨(MultiStepReduction.refl _)
      |>.step (chainStep1 hp i' i j jp hn hi hjpi)
      |>.step (chainStep2 hp i' i j jp hn hi hjpi)
      |>.step (chainStep3 hp i' i j jp hn hi hj hjp hjpi)
      |>.step (chainStep4 hp i' i jp hn hi hjpi),
      isNormalForm_of_isZero AlgElement.isZero_zero⟩, AlgElement.isZero_zero⟩ ?_
  intro m
  exact oc_spoly_coeff hp hi hj hjp hjpi m

/-- **The family, in the form the enumeration meets it.** The hypothesis is the
far-commutation side condition `j + 1 < i` and nothing else: it is what makes
`σᵢσⱼ` a rule of the system, and simultaneously what makes `jp = j + 1` a legal
Bokut–Shiao depth for step 4. -/
theorem resolves (hp : HeckeParams) {i' i j : Fin n} (hn : 0 < n)
    (hi : i'.val + 1 = i.val) (hj : j.val ≤ i'.val) (hfar : j.val + 1 < i.val) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (oc hi hj).spoly nf ∧ nf.isZero := by
  have hlt : j.val + 1 < n := Nat.lt_trans hfar i.isLt
  exact oc_reduces_to_zero hp hn hi hj (jp := ⟨j.val + 1, hlt⟩) rfl
    (show j.val + 1 ≤ i'.val by omega)

end BokutShiaoFarCommSame

/-! ## §4t  The quadratic rule against a **general** Bokut–Shiao rule

§4q covers the quadratic rule on the left against far-commutation, Yang–Baxter,
and Bokut–Shiao at `j = i − 1` — everything whose second word has the cyclic
shape `u'' ++ [σ_z]`. It says explicitly why the general Bokut–Shiao rule is not
among them: `bsWord₂ i' i j = σᵢ₋₁ :: descWord i j` puts the extra letter on the
**left**, so for `j < i − 1` no `σ_z` closes the cycle. This section is those
missing instances — three of the ninety-two at `n = 4`, and the first family in
this arc whose chain length is not constant.

**The shape.** With `v` for `descWord i−2 j`, so that
`descWord i' j = σᵢ₋₁ :: v`, the two words of the rule are

    bsWord₁ i j = σᵢ σᵢ₋₁ v σᵢ        bsWord₂ i' i j = σᵢ₋₁ σᵢ σᵢ₋₁ v

and the composition is `Q_i` against it over `σᵢ σᵢ σᵢ₋₁ v σᵢ`. The S-polynomial
is three terms,

    spoly = σᵢ σᵢ₋₁ σᵢ σᵢ₋₁ v  −  h · bsWord₁ i j  −  σᵢ₋₁ v σᵢ

**The chain is `3 + |v|` steps**, and only the first three are fixed:

| # | target | rule | context | coefficient |
|---|---|---|---|---|
| 1 | `σᵢσᵢ₋₁σᵢσᵢ₋₁v` | Yang–Baxter | `(ε ∣ σᵢ₋₁ v)` | `−1` |
| 2 | `σᵢ₋₁σᵢσᵢ₋₁σᵢ₋₁v` | `Q_{i−1}` | `(σᵢ₋₁σᵢ ∣ v)` | `1` |
| 3 | `bsWord₁ i j` | Bokut–Shiao at `j` | `(ε ∣ ε)` | `−h` |
| 4… | — | far-commutation | — | `1` |

Step 1 straightens the braid, step 2 squares out the `σᵢ₋₁σᵢ₋₁` that leaves, and
step 3 spends the `h` term against the rule's own relation. What remains is

    σᵢ₋₁ σᵢ v  −  σᵢ₋₁ v σᵢ

— one letter `σᵢ` on the wrong side of `v`, and every letter of `v` has index at
most `i − 2`, so each is a *far-commutation* letter for `σᵢ`. The rest of the
chain walks `σᵢ` across `v` one letter at a time and the two terms cancel. That
is `|v| = i − 1 − j` steps, giving `3 + (i−1−j)` in total — the `4, 4, 5` the
`n = 4` confluence engine reports for `Q2 × B120`, `Q3 × B231`, `Q3 × B230`.

**`farComm_transport` is the induction**, and it is stated for an arbitrary word
and an arbitrary left context rather than for `descWord`: transporting a
generator across a block of generators it commutes with is not special to this
composition, and the remaining `B × B` families will want it too. -/

/-- Every letter of `descWord i j` has index at most `i`. The bound the transport
needs: it is what makes each letter of `v` a far-commutation partner of `σᵢ`. -/
theorem descWord_index_le {n : ℕ} {i j : Fin n} {y : HeckeGen n}
    (hy : y ∈ descWord i j) : y.index.val ≤ i.val := by
  simp only [descWord, List.mem_map, List.mem_reverse, List.mem_filter,
    List.mem_finRange, true_and, decide_eq_true_eq] at hy
  obtain ⟨k, hk, hky⟩ := hy
  rw [← hky]
  exact hk.2

/-- **Far-commutation transport.** If every letter of `w` commutes far with `σₓ`,
then `c · (a σₓ w) − c · (a w σₓ)` reduces, in `|w|` steps, to an element that is
coefficientwise zero — one far-commutation application per letter, each in the
context accumulated so far.

Stated for an arbitrary `w` and an arbitrary left context `a`, because the
induction has to move `a` anyway: the letter just passed becomes part of the
context for the next step. -/
theorem farComm_transport {n : ℕ} (hn : 0 < n) (hp : HeckeParams) (x : Fin n)
    (c : ℝ) (hc : c ≠ 0) :
    ∀ (w a : Monomial (HeckeGen n)), (∀ y ∈ w, y.index.val + 1 < x.val) →
      MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
        (AlgElement.ofTerms
          [(a ++ ((⟨x⟩ : HeckeGen n) :: w), c),
           (a ++ (w ++ [(⟨x⟩ : HeckeGen n)]), -c)])
        (AlgElement.ofTerms
          [(a ++ (w ++ [(⟨x⟩ : HeckeGen n)]), c),
           (a ++ (w ++ [(⟨x⟩ : HeckeGen n)]), -c)]) := by
  intro w
  induction w with
  | nil => intro a _; exact MultiStepReduction.refl _
  | cons y w ih =>
    intro a hw
    obtain ⟨yi⟩ := y
    have hy : yi.val + 1 < x.val := hw _ (by simp)
    have hyx : (⟨yi⟩ : HeckeGen n) ≠ ⟨x⟩ := by
      intro hcon
      have := congrArg HeckeGen.rank hcon
      simp only [HeckeGen.rank] at this
      omega
    have key := ih (a ++ [(⟨yi⟩ : HeckeGen n)]) (fun z hz => hw z (by simp [hz]))
    simp only [List.append_assoc, List.singleton_append] at key
    show MultiStepReduction _ _ (AlgElement.ofTerms
      [(a ++ ((⟨x⟩ : HeckeGen n) :: (⟨yi⟩ : HeckeGen n) :: w), c),
       (a ++ ((⟨yi⟩ : HeckeGen n) :: (w ++ [(⟨x⟩ : HeckeGen n)])), -c)]) _
    refine MultiStepReduction.head ?_ key
    have hne : a ++ ((⟨yi⟩ : HeckeGen n) :: (w ++ [(⟨x⟩ : HeckeGen n)]))
        ≠ a ++ ((⟨x⟩ : HeckeGen n) :: (⟨yi⟩ : HeckeGen n) :: w) := by
      intro hcon
      have h2 : ((⟨yi⟩ : HeckeGen n) :: (w ++ [(⟨x⟩ : HeckeGen n)]))
          = ((⟨x⟩ : HeckeGen n) :: (⟨yi⟩ : HeckeGen n) :: w) := by simpa using hcon
      injection h2 with h3 _
      exact hyx h3
    have hv : (AlgElement.ofTerms
        [(a ++ ((⟨x⟩ : HeckeGen n) :: (⟨yi⟩ : HeckeGen n) :: w), c),
         (a ++ ((⟨yi⟩ : HeckeGen n) :: (w ++ [(⟨x⟩ : HeckeGen n)])), -c)]).coeff
        (a ++ (farCommRelation x yi).lm (heckeOrder n) ++ w) = c := by
      rw [farCommRelation_lm x yi (by omega),
        show (a ++ [(⟨x⟩ : HeckeGen n), (⟨yi⟩ : HeckeGen n)] ++ w)
          = a ++ ((⟨x⟩ : HeckeGen n) :: (⟨yi⟩ : HeckeGen n) :: w) by simp]
      simp [AlgElement.ofTerms_coeff, hne]
    refine ⟨farCommRelation x yi, farCommRelation_mem hn hp hy, a, w, c, ?_, ?_, ?_⟩
    · rw [hv]; exact hc
    · rw [hv, farCommRelation_lc x yi (by omega)]; ring
    · intro m
      show _ = _ - c * (AlgElement.contextMul a (farCommRelation x yi).relation w).coeff m
      simp only [farCommRelation, AlgElement.contextMul_ofTerms_coeff, List.map_cons,
        List.map_nil, List.cons_append, List.nil_append, List.append_assoc,
        AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil, decide_eq_true_eq]
      split_ifs <;>
        simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

namespace QuadBokutShiao

variable {n : ℕ}

/-- The rule's leading monomial, in the form §4q's `oc` wants: it begins with
`σᵢ`, and the tail is `σᵢ₋₁ v σᵢ`. -/
theorem bs_lm {i' i j : Fin n} (hi : i'.val + 1 = i.val) (hj : j.val ≤ i'.val)
    {v : Monomial (HeckeGen n)} (hv : descWord i' j = (⟨i'⟩ : HeckeGen n) :: v) :
    (bokutShiaoRelation i' i j).lm (heckeOrder n)
      = (⟨i⟩ : HeckeGen n) :: ((⟨i'⟩ : HeckeGen n) :: (v ++ [(⟨i⟩ : HeckeGen n)])) := by
  rw [bokutShiaoRelation_lm hi hj, bsWord₁, descWord_cons hi hj, hv]
  rfl

/-- Stage `0` — the S-polynomial. The ambient word `σᵢσᵢσᵢ₋₁vσᵢ` cancels. -/
noncomputable def G0 (hp : HeckeParams) (i' i : Fin n) (v : Monomial (HeckeGen n)) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [((⟨i⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n) :: (⟨i⟩ : HeckeGen n)
        :: (⟨i'⟩ : HeckeGen n) :: v, (1 : ℝ)),
     ((⟨i⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n) :: (v ++ [(⟨i⟩ : HeckeGen n)]),
        -(hp.q - hp.q⁻¹)),
     ((⟨i'⟩ : HeckeGen n) :: (v ++ [(⟨i⟩ : HeckeGen n)]), -1)]

/-- Stage `1` — the braid is straightened. -/
noncomputable def G1 (hp : HeckeParams) (i' i : Fin n) (v : Monomial (HeckeGen n)) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [((⟨i'⟩ : HeckeGen n) :: (⟨i⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n)
        :: (⟨i'⟩ : HeckeGen n) :: v, (1 : ℝ)),
     ((⟨i⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n) :: (v ++ [(⟨i⟩ : HeckeGen n)]),
        -(hp.q - hp.q⁻¹)),
     ((⟨i'⟩ : HeckeGen n) :: (v ++ [(⟨i⟩ : HeckeGen n)]), -1)]

/-- Stage `2` — the square is out; the `h` term it leaves is `bsWord₂`. -/
noncomputable def G2 (hp : HeckeParams) (i' i : Fin n) (v : Monomial (HeckeGen n)) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [((⟨i'⟩ : HeckeGen n) :: (⟨i⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n) :: v,
        hp.q - hp.q⁻¹),
     ((⟨i'⟩ : HeckeGen n) :: (⟨i⟩ : HeckeGen n) :: v, 1),
     ((⟨i⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n) :: (v ++ [(⟨i⟩ : HeckeGen n)]),
        -(hp.q - hp.q⁻¹)),
     ((⟨i'⟩ : HeckeGen n) :: (v ++ [(⟨i⟩ : HeckeGen n)]), -1)]

/-- Stage `3` — one generator on the wrong side of `v`, and nothing else. This is
exactly `farComm_transport`'s starting shape with `a = [σᵢ₋₁]`. -/
noncomputable def G3 (_hp : HeckeParams) (i' i : Fin n) (v : Monomial (HeckeGen n)) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [([(⟨i'⟩ : HeckeGen n)] ++ ((⟨i⟩ : HeckeGen n) :: v), (1 : ℝ)),
     ([(⟨i'⟩ : HeckeGen n)] ++ (v ++ [(⟨i⟩ : HeckeGen n)]), -1)]

/-- Stage `4` — what the transport lands on: two equal words with opposite
coefficients, coefficientwise zero. -/
noncomputable def G4 (_hp : HeckeParams) (i' i : Fin n) (v : Monomial (HeckeGen n)) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [([(⟨i'⟩ : HeckeGen n)] ++ (v ++ [(⟨i⟩ : HeckeGen n)]), (1 : ℝ)),
     ([(⟨i'⟩ : HeckeGen n)] ++ (v ++ [(⟨i⟩ : HeckeGen n)]), -1)]

theorem G4_isZero (hp : HeckeParams) (i' i : Fin n) (v : Monomial (HeckeGen n)) :
    (G4 hp i' i v).isZero := by
  intro m
  simp only [G4, AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil,
    decide_eq_true_eq]
  split_ifs <;>
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  ring

/-- **The S-polynomial.** `Q_i`'s leading term and the rule's leading term are
both the ambient word `σᵢσᵢσᵢ₋₁vσᵢ`, so they cancel without any word-distinctness
argument; three terms survive. -/
theorem oc_spoly_coeff (hp : HeckeParams) {i' i j : Fin n}
    (hi : i'.val + 1 = i.val) (hj : j.val ≤ i'.val) {v : Monomial (HeckeGen n)}
    (hv : descWord i' j = (⟨i'⟩ : HeckeGen n) :: v) (m : Monomial (HeckeGen n)) :
    (CyclicQuadLeft.oc hp (bokutShiaoRelation i' i j)
      ((⟨i'⟩ : HeckeGen n) :: (v ++ [(⟨i⟩ : HeckeGen n)])) i
      (bs_lm hi hj hv)).spoly.coeff m
      = (G0 hp i' i v).coeff m := by
  have hb₁ : bsWord₁ i j
      = (⟨i⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n) :: (v ++ [(⟨i⟩ : HeckeGen n)]) := by
    rw [bsWord₁, descWord_cons hi hj, hv]; rfl
  have hb₂ : bsWord₂ i' i j
      = (⟨i'⟩ : HeckeGen n) :: (⟨i⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n) :: v := by
    rw [bsWord₂, hv]
  show (bokutShiaoRelation i' i j).lc (heckeOrder n)
      * (AlgElement.contextMul [] (heckeRelation i hp).relation
          ((⟨i'⟩ : HeckeGen n) :: (v ++ [(⟨i⟩ : HeckeGen n)]))).coeff m
    - (heckeRelation i hp).lc (heckeOrder n)
      * (AlgElement.contextMul [(⟨i⟩ : HeckeGen n)]
          (bokutShiaoRelation i' i j).relation []).coeff m
    = _
  rw [heckeRelation_lc, bokutShiaoRelation_lc hi hj, one_mul, one_mul]
  simp only [G0, heckeRelation, bokutShiaoRelation, hb₁, hb₂,
    AlgElement.contextMul_ofTerms_coeff, List.map_cons, List.map_nil, List.nil_append,
    List.append_nil, List.cons_append, AlgElement.ofTerms_coeff, List.filter_cons,
    List.filter_nil, decide_eq_true_eq]
  split_ifs <;>
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

/-- Step 1 — Yang–Baxter, in the context `(ε ∣ σᵢ₋₁ v)`. Its leading coefficient
is `−1`, so the step coefficient is `−1` too. -/
theorem chainStep1 (hp : HeckeParams) (i' i : Fin n) (v : Monomial (HeckeGen n))
    (hn : 0 < n) (hi : i'.val + 1 = i.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (G0 hp i' i v) (G1 hp i' i v) := by
  have hv : (G0 hp i' i v).coeff
      ([] ++ (yangBaxterRelation i' i).lm (heckeOrder n)
        ++ ((⟨i'⟩ : HeckeGen n) :: v)) = 1 := by
    rw [yangBaxterRelation_lm i' i (by omega),
      show (([] : Monomial (HeckeGen n)) ++ [(⟨i⟩ : HeckeGen n), ⟨i'⟩, ⟨i⟩]
          ++ ((⟨i'⟩ : HeckeGen n) :: v))
        = (⟨i⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n) :: (⟨i⟩ : HeckeGen n)
            :: (⟨i'⟩ : HeckeGen n) :: v by simp]
    have h₂ : ((⟨i⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n) :: (v ++ [(⟨i⟩ : HeckeGen n)]))
        ≠ (⟨i⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n) :: (⟨i⟩ : HeckeGen n)
            :: (⟨i'⟩ : HeckeGen n) :: v := by
      intro hcon
      have := congrArg List.length hcon
      simp only [List.length_cons, List.length_append, List.length_nil] at this
      omega
    have h₃ : ((⟨i'⟩ : HeckeGen n) :: (v ++ [(⟨i⟩ : HeckeGen n)]))
        ≠ (⟨i⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n) :: (⟨i⟩ : HeckeGen n)
            :: (⟨i'⟩ : HeckeGen n) :: v := by
      intro hcon
      have := congrArg List.length hcon
      simp only [List.length_cons, List.length_append, List.length_nil] at this
      omega
    simp [G0, AlgElement.ofTerms_coeff, h₂, h₃]
  refine ⟨yangBaxterRelation i' i, yangBaxterRelation_mem hn hp hi, [],
    (⟨i'⟩ : HeckeGen n) :: v, -1, ?_, ?_, ?_⟩
  · rw [hv]; norm_num
  · rw [hv, DegenerateYbBs.yangBaxter_lc hi]; ring
  · intro m
    show _ = _ - (-1 : ℝ) * (AlgElement.contextMul [] (yangBaxterRelation i' i).relation
      ((⟨i'⟩ : HeckeGen n) :: v)).coeff m
    simp only [G0, G1, yangBaxterRelation, AlgElement.contextMul_ofTerms_coeff,
      List.map_cons, List.map_nil, List.nil_append, List.cons_append,
      AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil, decide_eq_true_eq]
    split_ifs <;>
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

/-- Step 2 — the quadratic rule at `i − 1`, on the `σᵢ₋₁σᵢ₋₁` the braid step
left, in the context `(σᵢ₋₁σᵢ ∣ v)`. -/
theorem chainStep2 (hp : HeckeParams) (i' i : Fin n) (v : Monomial (HeckeGen n))
    (hn : 0 < n) (_hi : i'.val + 1 = i.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (G1 hp i' i v) (G2 hp i' i v) := by
  have hv : (G1 hp i' i v).coeff
      ([(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
        ++ (heckeRelation i' hp).lm (heckeOrder n) ++ v) = 1 := by
    rw [heckeRelation_lm,
      show ([(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
          ++ [(⟨i'⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)] ++ v)
        = (⟨i'⟩ : HeckeGen n) :: (⟨i⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n)
            :: (⟨i'⟩ : HeckeGen n) :: v by simp]
    have h₂ : ((⟨i⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n) :: (v ++ [(⟨i⟩ : HeckeGen n)]))
        ≠ (⟨i'⟩ : HeckeGen n) :: (⟨i⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n)
            :: (⟨i'⟩ : HeckeGen n) :: v := by
      intro hcon
      have := congrArg List.length hcon
      simp only [List.length_cons, List.length_append, List.length_nil] at this
      omega
    have h₃ : ((⟨i'⟩ : HeckeGen n) :: (v ++ [(⟨i⟩ : HeckeGen n)]))
        ≠ (⟨i'⟩ : HeckeGen n) :: (⟨i⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n)
            :: (⟨i'⟩ : HeckeGen n) :: v := by
      intro hcon
      have := congrArg List.length hcon
      simp only [List.length_cons, List.length_append, List.length_nil] at this
      omega
    simp [G1, AlgElement.ofTerms_coeff, h₂, h₃]
  refine ⟨heckeRelation i' hp, heckeRelation_mem hn hp i',
    [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)], v, 1, ?_, ?_, ?_⟩
  · rw [hv]; norm_num
  · rw [hv, heckeRelation_lc]; ring
  · intro m
    show _ = _ - (1 : ℝ) * (AlgElement.contextMul
      [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] (heckeRelation i' hp).relation v).coeff m
    simp only [G1, G2, heckeRelation, AlgElement.contextMul_ofTerms_coeff,
      List.map_cons, List.map_nil, List.nil_append, List.cons_append,
      AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil, decide_eq_true_eq]
    split_ifs <;>
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

/-- Step 3 — the rule's own relation in empty context, spending the `h` term.
The only distinctness here that is not a length count: `bsWord₁` and `bsWord₂`
have the same length and are separated by their first letter. -/
theorem chainStep3 (hp : HeckeParams) {i' i j : Fin n} (v : Monomial (HeckeGen n))
    (hn : 0 < n) (hi : i'.val + 1 = i.val) (hj : j.val ≤ i'.val)
    (hvd : descWord i' j = (⟨i'⟩ : HeckeGen n) :: v) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (G2 hp i' i v) (G3 hp i' i v) := by
  have hh := hp.h_ne_zero
  have hii' : (⟨i⟩ : HeckeGen n) ≠ ⟨i'⟩ := by
    intro hcon
    have := congrArg HeckeGen.rank hcon
    simp only [HeckeGen.rank] at this
    omega
  have hb₁ : bsWord₁ i j
      = (⟨i⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n) :: (v ++ [(⟨i⟩ : HeckeGen n)]) := by
    rw [bsWord₁, descWord_cons hi hj, hvd]; rfl
  have hb₂ : bsWord₂ i' i j
      = (⟨i'⟩ : HeckeGen n) :: (⟨i⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n) :: v := by
    rw [bsWord₂, hvd]
  have hw : ([] : Monomial (HeckeGen n))
      ++ (bokutShiaoRelation i' i j).lm (heckeOrder n) ++ []
      = (⟨i⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n) :: (v ++ [(⟨i⟩ : HeckeGen n)]) := by
    rw [bokutShiaoRelation_lm hi hj, hb₁]; simp
  have hv : (G2 hp i' i v).coeff
      (([] : Monomial (HeckeGen n)) ++ (bokutShiaoRelation i' i j).lm (heckeOrder n) ++ [])
      = -(hp.q - hp.q⁻¹) := by
    rw [hw]
    have h₁ : ((⟨i'⟩ : HeckeGen n) :: (⟨i⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n) :: v)
        ≠ (⟨i⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n) :: (v ++ [(⟨i⟩ : HeckeGen n)]) := by
      intro hcon
      injection hcon with h _
      exact hii' h.symm
    have h₂ : ((⟨i'⟩ : HeckeGen n) :: (⟨i⟩ : HeckeGen n) :: v)
        ≠ (⟨i⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n) :: (v ++ [(⟨i⟩ : HeckeGen n)]) := by
      intro hcon
      have := congrArg List.length hcon
      simp only [List.length_cons, List.length_append, List.length_nil] at this
      omega
    have h₄ : ((⟨i'⟩ : HeckeGen n) :: (v ++ [(⟨i⟩ : HeckeGen n)]))
        ≠ (⟨i⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n) :: (v ++ [(⟨i⟩ : HeckeGen n)]) := by
      intro hcon
      have := congrArg List.length hcon
      simp only [List.length_cons, List.length_append, List.length_nil] at this
      omega
    simp [G2, AlgElement.ofTerms_coeff, h₁, h₂, h₄]
  refine ⟨bokutShiaoRelation i' i j, bokutShiaoRelation_mem hn hp hi hj, [], [],
    -(hp.q - hp.q⁻¹), ?_, ?_, ?_⟩
  · rw [hv]; exact neg_ne_zero.mpr hh
  · rw [hv, bokutShiaoRelation_lc hi hj]; ring
  · intro m
    show _ = _ - (-(hp.q - hp.q⁻¹))
      * (AlgElement.contextMul [] (bokutShiaoRelation i' i j).relation []).coeff m
    simp only [G2, G3, bokutShiaoRelation, hb₁, hb₂,
      AlgElement.contextMul_ofTerms_coeff, List.map_cons, List.map_nil,
      List.nil_append, List.append_nil, List.cons_append,
      AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil, decide_eq_true_eq]
    split_ifs <;>
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

/-- **Three fixed steps, then `|v|` far-commutation steps, to zero.** -/
theorem oc_reduces_to_zero (hp : HeckeParams) {i' i j : Fin n} (hn : 0 < n)
    (hi : i'.val + 1 = i.val) (hj : j.val ≤ i'.val) {v : Monomial (HeckeGen n)}
    (hvd : descWord i' j = (⟨i'⟩ : HeckeGen n) :: v)
    (hvfar : ∀ y ∈ v, y.index.val + 1 < i.val) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (CyclicQuadLeft.oc hp (bokutShiaoRelation i' i j)
        ((⟨i'⟩ : HeckeGen n) :: (v ++ [(⟨i⟩ : HeckeGen n)])) i
        (bs_lm hi hj hvd)).spoly nf ∧ nf.isZero := by
  refine reducesToZero_congr ⟨G4 hp i' i v,
    ⟨((MultiStepReduction.refl (G0 hp i' i v))
      |>.step (chainStep1 hp i' i v hn hi)
      |>.step (chainStep2 hp i' i v hn hi)
      |>.step (chainStep3 hp v hn hi hj hvd)).trans
        (farComm_transport hn hp i 1 one_ne_zero v [(⟨i'⟩ : HeckeGen n)] hvfar),
      isNormalForm_of_isZero (G4_isZero hp i' i v)⟩, G4_isZero hp i' i v⟩ ?_
  intro m
  exact oc_spoly_coeff hp hi hj hvd m

/-- **The family, in the form the enumeration meets it.** `v` is `descWord i−2 j`,
which exists exactly when `j < i − 1` — the condition §4q's cyclic hypothesis
fails under, so this covers precisely what §4q leaves open. -/
theorem resolves (hp : HeckeParams) {i'' i' i j : Fin n} (hn : 0 < n)
    (hi : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val) (hj : j.val ≤ i''.val) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (CyclicQuadLeft.oc hp (bokutShiaoRelation i' i j)
        ((⟨i'⟩ : HeckeGen n) :: (descWord i'' j ++ [(⟨i⟩ : HeckeGen n)])) i
        (bs_lm hi (by omega) (descWord_cons hi'' hj))).spoly nf ∧ nf.isZero :=
  oc_reduces_to_zero hp hn hi (by omega) (descWord_cons hi'' hj)
    (fun _ hy => by have := descWord_index_le hy; omega)

end QuadBokutShiao

/-! ## §4u  Far-commutation on the **left**, against Bokut–Shiao or Yang–Baxter

§4o, §4s and §4t all have the far-commutation rule on the right of the
composition. This is the other side: `farCommRelation x m` leads on `σₓσ_m`, a
Bokut–Shiao or Yang–Baxter rule leads on a word *beginning* with `σ_m`, and the
two overlap in that single letter.

**The shape.** Write the second rule as `c · (σ_m :: u'') − c · w₂` — leading
monomial `σ_m :: u''`, other word `w₂`, monic up to `c`. Both Bokut–Shiao and
Yang–Baxter are of this form, and at `j = i − 1` both rules sit on the same
leading monomial (§4j), which is why this section proves two instances rather
than one. The ambient word `σₓ σ_m u''` cancels and

    spoly = c · (σₓ :: w₂)  −  c · (σ_m :: σₓ :: u'')

**Why it resolves, and why it is a transport.** `σₓ` commutes far with *every*
letter of the second rule, because `m + 1 < x` is the far-commutation side
condition and every letter of `w₂` and of `u''` has index at most `m`. So `σₓ` is
a passenger in both terms, and the chain simply walks it to the right end of
each:

| phase | term | steps |
|---|---|---|
| 1 | `σₓ :: w₂` → `w₂ ++ [σₓ]` | `\|w₂\|` |
| 2 | `σ_m :: σₓ :: u''` → `σ_m :: (u'' ++ [σₓ])` | `\|u''\|` |
| 3 | the rule itself, in the context `(ε ∣ σₓ)` | `1` |

After phase 2 the second term is `(σ_m :: u'') ++ [σₓ]` — the rule's leading
monomial with `σₓ` appended — so one application of the rule in the context
`(ε ∣ σₓ)` turns it into `w₂ ++ [σₓ]` and the two terms cancel. Total
`|w₂| + |u''| + 1`, which is `6` for both `n = 4` instances.

**Why the transport needs a passenger.** `farComm_transport` (§4t) moves a
generator across a word in an element whose *other* term is the transport's own
destination, so the two cancel at the end. Here the other term is a bystander: it
has to be carried along untouched, and the step's "targeted coefficient is
non-zero" condition needs it distinguished from every intermediate word. Hence
`farComm_transport_snd` and `farComm_transport_fst` — the same induction with the
bystander in the second and the first list slot. Both slots are genuinely needed:
each phase transports a different term, so whichever slot phase 1 leaves the
moving term in, phase 2 needs the other one. -/

/-- **Transport with a bystander, moving term first.** The collision hypothesis
is stated over every splitting `u ++ v = w`, because that enumerates exactly the
intermediate words the run passes through: `σₓ` sits after `u` and before `v`. -/
theorem farComm_transport_snd {n : ℕ} (hn : 0 < n) (hp : HeckeParams) (x : Fin n)
    (c d : ℝ) (hc : c ≠ 0) (p : Monomial (HeckeGen n)) :
    ∀ (w a : Monomial (HeckeGen n)), (∀ y ∈ w, y.index.val + 1 < x.val) →
      (∀ u v : Monomial (HeckeGen n), u ++ v = w →
          p ≠ a ++ (u ++ ((⟨x⟩ : HeckeGen n) :: v))) →
      MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
        (AlgElement.ofTerms [(a ++ ((⟨x⟩ : HeckeGen n) :: w), c), (p, d)])
        (AlgElement.ofTerms [(a ++ (w ++ [(⟨x⟩ : HeckeGen n)]), c), (p, d)]) := by
  intro w
  induction w with
  | nil => intro a _ _; exact MultiStepReduction.refl _
  | cons y w ih =>
    intro a hw hpw
    obtain ⟨yi⟩ := y
    have hy : yi.val + 1 < x.val := hw _ (by simp)
    have hyx : (⟨yi⟩ : HeckeGen n) ≠ ⟨x⟩ := by
      intro hcon
      have := congrArg HeckeGen.rank hcon
      simp only [HeckeGen.rank] at this
      omega
    have key := ih (a ++ [(⟨yi⟩ : HeckeGen n)]) (fun z hz => hw z (by simp [hz]))
      (fun u v huv => by
        have := hpw ((⟨yi⟩ : HeckeGen n) :: u) v (by rw [List.cons_append, huv])
        simpa only [List.append_assoc, List.singleton_append, List.cons_append, List.nil_append] using this)
    simp only [List.append_assoc, List.singleton_append] at key
    show MultiStepReduction _ _ (AlgElement.ofTerms
      [(a ++ ((⟨x⟩ : HeckeGen n) :: (⟨yi⟩ : HeckeGen n) :: w), c), (p, d)]) _
    refine MultiStepReduction.head ?_ key
    have hne : p ≠ a ++ ((⟨x⟩ : HeckeGen n) :: (⟨yi⟩ : HeckeGen n) :: w) :=
      hpw [] ((⟨yi⟩ : HeckeGen n) :: w) rfl
    have hv : (AlgElement.ofTerms
        [(a ++ ((⟨x⟩ : HeckeGen n) :: (⟨yi⟩ : HeckeGen n) :: w), c), (p, d)]).coeff
        (a ++ (farCommRelation x yi).lm (heckeOrder n) ++ w) = c := by
      rw [farCommRelation_lm x yi (by omega),
        show (a ++ [(⟨x⟩ : HeckeGen n), (⟨yi⟩ : HeckeGen n)] ++ w)
          = a ++ ((⟨x⟩ : HeckeGen n) :: (⟨yi⟩ : HeckeGen n) :: w) by simp]
      simp [AlgElement.ofTerms_coeff, hne]
    refine ⟨farCommRelation x yi, farCommRelation_mem hn hp hy, a, w, c, ?_, ?_, ?_⟩
    · rw [hv]; exact hc
    · rw [hv, farCommRelation_lc x yi (by omega)]; ring
    · intro m
      show _ = _ - c * (AlgElement.contextMul a (farCommRelation x yi).relation w).coeff m
      simp only [farCommRelation, AlgElement.contextMul_ofTerms_coeff, List.map_cons,
        List.map_nil, List.cons_append, List.nil_append, List.append_assoc,
        AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil, decide_eq_true_eq]
      split_ifs <;>
        simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

/-- **Transport with a bystander, moving term second.** The mirror of
`farComm_transport_snd` in the list slot, not in the direction of travel. -/
theorem farComm_transport_fst {n : ℕ} (hn : 0 < n) (hp : HeckeParams) (x : Fin n)
    (c d : ℝ) (hc : c ≠ 0) (p : Monomial (HeckeGen n)) :
    ∀ (w a : Monomial (HeckeGen n)), (∀ y ∈ w, y.index.val + 1 < x.val) →
      (∀ u v : Monomial (HeckeGen n), u ++ v = w →
          p ≠ a ++ (u ++ ((⟨x⟩ : HeckeGen n) :: v))) →
      MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
        (AlgElement.ofTerms [(p, d), (a ++ ((⟨x⟩ : HeckeGen n) :: w), c)])
        (AlgElement.ofTerms [(p, d), (a ++ (w ++ [(⟨x⟩ : HeckeGen n)]), c)]) := by
  intro w
  induction w with
  | nil => intro a _ _; exact MultiStepReduction.refl _
  | cons y w ih =>
    intro a hw hpw
    obtain ⟨yi⟩ := y
    have hy : yi.val + 1 < x.val := hw _ (by simp)
    have hyx : (⟨yi⟩ : HeckeGen n) ≠ ⟨x⟩ := by
      intro hcon
      have := congrArg HeckeGen.rank hcon
      simp only [HeckeGen.rank] at this
      omega
    have key := ih (a ++ [(⟨yi⟩ : HeckeGen n)]) (fun z hz => hw z (by simp [hz]))
      (fun u v huv => by
        have := hpw ((⟨yi⟩ : HeckeGen n) :: u) v (by rw [List.cons_append, huv])
        simpa only [List.append_assoc, List.singleton_append, List.cons_append, List.nil_append] using this)
    simp only [List.append_assoc, List.singleton_append] at key
    show MultiStepReduction _ _ (AlgElement.ofTerms
      [(p, d), (a ++ ((⟨x⟩ : HeckeGen n) :: (⟨yi⟩ : HeckeGen n) :: w), c)]) _
    refine MultiStepReduction.head ?_ key
    have hne : p ≠ a ++ ((⟨x⟩ : HeckeGen n) :: (⟨yi⟩ : HeckeGen n) :: w) :=
      hpw [] ((⟨yi⟩ : HeckeGen n) :: w) rfl
    have hv : (AlgElement.ofTerms
        [(p, d), (a ++ ((⟨x⟩ : HeckeGen n) :: (⟨yi⟩ : HeckeGen n) :: w), c)]).coeff
        (a ++ (farCommRelation x yi).lm (heckeOrder n) ++ w) = c := by
      rw [farCommRelation_lm x yi (by omega),
        show (a ++ [(⟨x⟩ : HeckeGen n), (⟨yi⟩ : HeckeGen n)] ++ w)
          = a ++ ((⟨x⟩ : HeckeGen n) :: (⟨yi⟩ : HeckeGen n) :: w) by simp]
      simp [AlgElement.ofTerms_coeff, hne]
    refine ⟨farCommRelation x yi, farCommRelation_mem hn hp hy, a, w, c, ?_, ?_, ?_⟩
    · rw [hv]; exact hc
    · rw [hv, farCommRelation_lc x yi (by omega)]; ring
    · intro m
      show _ = _ - c * (AlgElement.contextMul a (farCommRelation x yi).relation w).coeff m
      simp only [farCommRelation, AlgElement.contextMul_ofTerms_coeff, List.map_cons,
        List.map_nil, List.cons_append, List.nil_append, List.append_assoc,
        AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil, decide_eq_true_eq]
      split_ifs <;>
        simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

namespace FarCommCyclic

variable {n : ℕ}

/-- The composition of `farCommRelation x m` with a rule whose leading monomial
begins with `σ_m`, overlapping in that letter. -/
noncomputable def oc (r : ReductionRule (HeckeGen n) ℝ) (x m : Fin n)
    (u'' : Monomial (HeckeGen n))
    (hlm : r.lm (heckeOrder n) = (⟨m⟩ : HeckeGen n) :: u'')
    (hmx : m.val + 1 < x.val) : OverlapComposition (HeckeGen n) ℝ (heckeOrder n) where
  rule₁ := farCommRelation x m
  rule₂ := r
  left := [⟨x⟩]
  overlap := [⟨m⟩]
  right := u''
  lm₁_decomp := by rw [farCommRelation_lm x m (by omega)]; rfl
  lm₂_decomp := hlm
  overlap_nonempty := by simp

/-- Stage `0` — the S-polynomial, two terms; the ambient word `σₓ σ_m u''` is
reached from both sides and cancels. -/
noncomputable def E0 (x m : Fin n) (q : HeckeGen n)
    (t u'' : Monomial (HeckeGen n)) (c : ℝ) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [((⟨x⟩ : HeckeGen n) :: (q :: t), c),
     ((⟨m⟩ : HeckeGen n) :: ((⟨x⟩ : HeckeGen n) :: u''), -c)]

/-- Stage `1` — `σₓ` has crossed `w₂`. -/
noncomputable def E1 (x m : Fin n) (q : HeckeGen n)
    (t u'' : Monomial (HeckeGen n)) (c : ℝ) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [((q :: t) ++ [(⟨x⟩ : HeckeGen n)], c),
     ((⟨m⟩ : HeckeGen n) :: ((⟨x⟩ : HeckeGen n) :: u''), -c)]

/-- Stage `2` — `σₓ` has crossed `u''` too, so the second term is the rule's
leading monomial with `σₓ` appended. -/
noncomputable def E2 (x m : Fin n) (q : HeckeGen n)
    (t u'' : Monomial (HeckeGen n)) (c : ℝ) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [((q :: t) ++ [(⟨x⟩ : HeckeGen n)], c),
     ((⟨m⟩ : HeckeGen n) :: (u'' ++ [(⟨x⟩ : HeckeGen n)]), -c)]

/-- **The S-polynomial.** -/
theorem oc_spoly_coeff (r : ReductionRule (HeckeGen n) ℝ) (x m : Fin n)
    {q : HeckeGen n} {t u'' : Monomial (HeckeGen n)} {c : ℝ}
    (hrel : ∀ w, r.relation.coeff w
      = (AlgElement.ofTerms [((⟨m⟩ : HeckeGen n) :: u'', c), (q :: t, -c)]).coeff w)
    (hlm : r.lm (heckeOrder n) = (⟨m⟩ : HeckeGen n) :: u'')
    (hlc : r.lc (heckeOrder n) = c) (hmx : m.val + 1 < x.val)
    (w : Monomial (HeckeGen n)) :
    (oc r x m u'' hlm hmx).spoly.coeff w = (E0 x m q t u'' c).coeff w := by
  show r.lc (heckeOrder n)
      * (AlgElement.contextMul [] (farCommRelation x m).relation u'').coeff w
    - (farCommRelation x m).lc (heckeOrder n)
      * (AlgElement.contextMul [(⟨x⟩ : HeckeGen n)] r.relation []).coeff w
    = _
  rw [hlc, farCommRelation_lc x m (by omega), one_mul,
    AlgElement.contextMul_coeff_congr [(⟨x⟩ : HeckeGen n)] [] hrel w]
  simp only [E0, farCommRelation, AlgElement.contextMul_ofTerms_coeff, List.map_cons,
    List.map_nil, List.nil_append, List.append_nil, List.cons_append,
    AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil, decide_eq_true_eq]
  split_ifs <;>
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

/-- Phase 3 — the rule itself, in the context `(ε ∣ σₓ)`, landing on zero. -/
theorem chainStep3 (hp : HeckeParams) (r : ReductionRule (HeckeGen n) ℝ) (x m : Fin n)
    {q : HeckeGen n} {t u'' : Monomial (HeckeGen n)} {c : ℝ} (hn : 0 < n)
    (hrel : ∀ w, r.relation.coeff w
      = (AlgElement.ofTerms [((⟨m⟩ : HeckeGen n) :: u'', c), (q :: t, -c)]).coeff w)
    (hlm : r.lm (heckeOrder n) = (⟨m⟩ : HeckeGen n) :: u'')
    (hlc : r.lc (heckeOrder n) = c) (hc : c ≠ 0) (hqm : q ≠ (⟨m⟩ : HeckeGen n))
    (hr : r ∈ (heckeCompletedRewritingSystem n hn hp).rules) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (E2 x m q t u'' c) AlgElement.zero := by
  have hne : (q :: (t ++ [(⟨x⟩ : HeckeGen n)]))
      ≠ (⟨m⟩ : HeckeGen n) :: (u'' ++ [(⟨x⟩ : HeckeGen n)]) := by
    intro hcon
    injection hcon with h1 _
    exact hqm h1
  have hv : (E2 x m q t u'' c).coeff
      (([] : Monomial (HeckeGen n)) ++ r.lm (heckeOrder n)
        ++ [(⟨x⟩ : HeckeGen n)]) = -c := by
    rw [hlm, show (([] : Monomial (HeckeGen n)) ++ ((⟨m⟩ : HeckeGen n) :: u'')
        ++ [(⟨x⟩ : HeckeGen n)])
      = (⟨m⟩ : HeckeGen n) :: (u'' ++ [(⟨x⟩ : HeckeGen n)]) by simp]
    simp [E2, AlgElement.ofTerms_coeff, hne]
  refine ⟨r, hr, [], [(⟨x⟩ : HeckeGen n)], -1, ?_, ?_, ?_⟩
  · rw [hv]; exact neg_ne_zero.mpr hc
  · rw [hv, hlc]; ring
  · intro m'
    show _ = _ - (-1 : ℝ)
      * (AlgElement.contextMul [] r.relation [(⟨x⟩ : HeckeGen n)]).coeff m'
    rw [AlgElement.contextMul_coeff_congr [] [(⟨x⟩ : HeckeGen n)] hrel m']
    simp only [E2, AlgElement.zero, AlgElement.contextMul_ofTerms_coeff, List.map_cons,
      List.map_nil, List.nil_append, List.cons_append,
      AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil, decide_eq_true_eq]
    split_ifs <;>
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

/-- **Two transports and one rule application, to zero.**

`hfar₂` and `hfaru` are the two far-commutation blanket conditions: every letter
of the rule's other word, and of the tail of its leading monomial, is far below
`σₓ`. For both instances they follow from `m + 1 < x` and the fact that no letter
of either word has index above `m`. -/
theorem oc_reduces_to_zero (hp : HeckeParams) (r : ReductionRule (HeckeGen n) ℝ)
    (x m : Fin n) {q : HeckeGen n} {t u'' : Monomial (HeckeGen n)} {c : ℝ} (hn : 0 < n)
    (hrel : ∀ w, r.relation.coeff w
      = (AlgElement.ofTerms [((⟨m⟩ : HeckeGen n) :: u'', c), (q :: t, -c)]).coeff w)
    (hlm : r.lm (heckeOrder n) = (⟨m⟩ : HeckeGen n) :: u'')
    (hlc : r.lc (heckeOrder n) = c) (hc : c ≠ 0) (hmx : m.val + 1 < x.val)
    (hqm : q ≠ (⟨m⟩ : HeckeGen n))
    (hfar₂ : ∀ y ∈ q :: t, y.index.val + 1 < x.val)
    (hfaru : ∀ y ∈ u'', y.index.val + 1 < x.val)
    (hr : r ∈ (heckeCompletedRewritingSystem n hn hp).rules) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (oc r x m u'' hlm hmx).spoly nf ∧ nf.isZero := by
  have hmxg : (⟨m⟩ : HeckeGen n) ≠ ⟨x⟩ := by
    intro hcon
    have := congrArg HeckeGen.rank hcon
    simp only [HeckeGen.rank] at this
    omega
  -- phase 1: `σₓ` crosses `w₂ = q :: t`, with the second term a bystander
  have ph1 : MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (E0 x m q t u'' c) (E1 x m q t u'' c) :=
    farComm_transport_snd hn hp x c (-c) hc
      ((⟨m⟩ : HeckeGen n) :: ((⟨x⟩ : HeckeGen n) :: u'')) (q :: t) [] hfar₂
      (by
        intro u v huv
        cases u with
        | nil =>
          simp only [List.nil_append] at huv ⊢
          intro hcon
          injection hcon with h1 _
          exact hmxg h1
        | cons b u' =>
          rw [List.cons_append] at huv
          injection huv with hb _
          subst hb
          simp only [List.nil_append, List.cons_append]
          intro hcon
          injection hcon with h1 _
          exact hqm h1.symm)
  -- phase 2: `σₓ` crosses `u''`, with the first term a bystander
  have ph2 : MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (E1 x m q t u'' c) (E2 x m q t u'' c) :=
    farComm_transport_fst hn hp x (-c) c (neg_ne_zero.mpr hc)
      ((q :: t) ++ [(⟨x⟩ : HeckeGen n)]) u'' [(⟨m⟩ : HeckeGen n)] hfaru
      (by
        intro u v _
        simp only [List.cons_append]
        intro hcon
        injection hcon with h1 _
        exact hqm h1)
  refine reducesToZero_congr ⟨AlgElement.zero,
    ⟨(ph1.trans ph2).step (chainStep3 hp r x m hn hrel hlm hlc hc hqm hr),
      isNormalForm_of_isZero AlgElement.isZero_zero⟩, AlgElement.isZero_zero⟩ ?_
  intro w
  exact oc_spoly_coeff r x m hrel hlm hlc hmx w

/-! ### The two instances

At `j = m − 1` the Bokut–Shiao and Yang–Baxter rules lead on the same word (§4j),
so the composition exists with either as `rule₂` — the same doubling §4r has, and
the two `n = 4` members of this family, `F31 × B010` and `F31 × Y01`. -/

/-- Every letter of `bsWord₂ m' m j` has index at most `m`. -/
theorem bsWord₂_index_le {m' m j : Fin n} (hm : m'.val + 1 = m.val)
    {y : HeckeGen n} (hy : y ∈ bsWord₂ m' m j) : y.index.val ≤ m.val := by
  rcases List.mem_cons.mp hy with rfl | hy
  · show m'.val ≤ m.val
    omega
  rcases List.mem_cons.mp hy with rfl | hy
  · show m.val ≤ m.val
    omega
  have := descWord_index_le hy
  omega

/-- **Bokut–Shiao**: `u'' = descWord m−1 j ++ [σ_m]`, `w₂ = bsWord₂`, `c = 1`. -/
theorem bokutShiao_resolves (hp : HeckeParams) {x m' m j : Fin n} (hn : 0 < n)
    (hm : m'.val + 1 = m.val) (hj : j.val ≤ m'.val) (hmx : m.val + 1 < x.val) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (oc (bokutShiaoRelation m' m j) x m (descWord m' j ++ [(⟨m⟩ : HeckeGen n)])
        (by rw [bokutShiaoRelation_lm hm hj, bsWord₁_cons hm hj]) hmx).spoly nf
      ∧ nf.isZero := by
  have hqm : (⟨m'⟩ : HeckeGen n) ≠ ⟨m⟩ := by
    intro hcon
    have := congrArg HeckeGen.rank hcon
    simp only [HeckeGen.rank] at this
    omega
  refine oc_reduces_to_zero hp (bokutShiaoRelation m' m j) x m
    (q := (⟨m'⟩ : HeckeGen n)) (t := (⟨m⟩ : HeckeGen n) :: descWord m' j) hn ?_
    (by rw [bokutShiaoRelation_lm hm hj, bsWord₁_cons hm hj])
    (bokutShiaoRelation_lc hm hj) one_ne_zero hmx hqm ?_ ?_
    (bokutShiaoRelation_mem hn hp hm hj)
  · intro w
    show (AlgElement.ofTerms [(bsWord₁ m j, (1 : ℝ)), (bsWord₂ m' m j, -1)]).coeff w = _
    rw [bsWord₁_cons hm hj, bsWord₂]
  · intro y hy
    have := bsWord₂_index_le hm (show y ∈ bsWord₂ m' m j from hy)
    omega
  · intro y hy
    rcases List.mem_append.mp hy with hy | hy
    · have := descWord_index_le hy
      omega
    · have hym : y = (⟨m⟩ : HeckeGen n) := List.mem_singleton.mp hy
      subst hym
      show m.val + 1 < x.val
      omega

/-- **Yang–Baxter**: `u'' = [σ_{m−1}, σ_m]`, `w₂ = σ_{m−1}σ_mσ_{m−1}`, `c = −1`.
Its two terms are listed in the opposite order, hence the coefficientwise
`hrel`. -/
theorem yangBaxter_resolves (hp : HeckeParams) {x m' m : Fin n} (hn : 0 < n)
    (hm : m'.val + 1 = m.val) (hmx : m.val + 1 < x.val) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (oc (yangBaxterRelation m' m) x m [(⟨m'⟩ : HeckeGen n), (⟨m⟩ : HeckeGen n)]
        (by rw [yangBaxterRelation_lm m' m (by omega)]) hmx).spoly nf
      ∧ nf.isZero := by
  have hqm : (⟨m'⟩ : HeckeGen n) ≠ ⟨m⟩ := by
    intro hcon
    have := congrArg HeckeGen.rank hcon
    simp only [HeckeGen.rank] at this
    omega
  refine oc_reduces_to_zero hp (yangBaxterRelation m' m) x m
    (q := (⟨m'⟩ : HeckeGen n)) (t := [(⟨m⟩ : HeckeGen n), (⟨m'⟩ : HeckeGen n)]) hn ?_
    (by rw [yangBaxterRelation_lm m' m (by omega)])
    (DegenerateYbBs.yangBaxter_lc hm) (by norm_num) hmx hqm ?_ ?_
    (yangBaxterRelation_mem hn hp hm)
  · intro w
    show (AlgElement.ofTerms [([(⟨m'⟩ : HeckeGen n), ⟨m⟩, ⟨m'⟩], (1 : ℝ)),
        ([(⟨m⟩ : HeckeGen n), ⟨m'⟩, ⟨m⟩], -1)]).coeff w = _
    simp only [AlgElement.ofTerms_coeff,
      List.filter_cons, List.filter_nil, decide_eq_true_eq]
    split_ifs <;>
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring
  · intro y hy
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hy
    rcases hy with rfl | rfl | rfl
    · show m'.val + 1 < x.val
      omega
    · show m.val + 1 < x.val
      omega
    · show m'.val + 1 < x.val
      omega
  · intro y hy
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hy
    rcases hy with rfl | rfl
    · show m'.val + 1 < x.val
      omega
    · show m.val + 1 < x.val
      omega

end FarCommCyclic

/-! ## §4v  Bokut–Shiao or Yang–Baxter against far-commutation **below** the run

The third and last regime of `BS/YB × farCommRelation i j₀`. §4o is `j₀ + 1 = j`
(one step: the S-polynomial *is* the Bokut–Shiao rule one index lower) and §4s is
`j₀ = j` (four steps: a square at each end). This is `j₀ + 1 < j`, where `σ_{j₀}`
sits strictly below the whole descending run and therefore commutes past *all* of
it. The S-polynomial is

    spoly = c · (descWord i j ++ [σ_{j₀}, σᵢ])  −  c · (w₂ ++ [σ_{j₀}])

writing the first rule as `c · bsWord₁ i j − c · w₂`, and both terms have a
stray `σ_{j₀}` that wants to be at the front:

| phase | term | steps |
|---|---|---|
| 1 | `descWord i j σ_{j₀} σᵢ` → `σ_{j₀} descWord i j σᵢ` | `\|descWord i j\|` |
| 2 | `w₂ σ_{j₀}` → `σ_{j₀} w₂` | `\|w₂\|` |
| 3 | the rule, in the context `(σ_{j₀} ∣ ε)` | `1` |

After phase 1 the first term is `σ_{j₀} :: bsWord₁ i j`, so one application of
the rule in the context `(σ_{j₀} ∣ ε)` turns it into `σ_{j₀} :: w₂` and the terms
cancel. Six steps for both `n = 4` instances.

**This is the mirror transport, and it is a different lemma.** §4t and §4u move a
*big* generator rightwards through small ones; here a *small* generator moves
leftwards through big ones. Same rule `σ_aσ_b → σ_bσ_a`, opposite role in it: the
moving letter is the second factor of the leading monomial rather than the first,
so the induction recurses at the other end of the word and needs a **right**
context, which neither earlier transport carries.

`farComm_transport_left` is therefore stated once, in a form that also removes
the list-slot duplication §4u had to live with: the moving term sits at an
arbitrary position `L₁ ++ (·) :: L₂` of the `ofTerms` list, so one lemma serves
both phases. `ofTerms_coeff_mid` is what makes that work — the coefficient of a
singled-out term, given that no other term carries its word.

**Where the last regime went.** `j < j₀` (the `n = 4` composition `B230 × F31`)
is *not* this: `σ_{j₀}` lands inside the run's index range, so it does not commute
past `σ_{j₀±1}`, and the chain instead fires the Bokut–Shiao rule at the inner
index `j₀` first. That one is left. -/

/-- Every letter of `descWord i j` has index at least `j` — the lower bound to
`descWord_index_le`, and what makes each letter a far-commutation partner of a
generator strictly below `j`. -/
theorem descWord_index_ge {n : ℕ} {i j : Fin n} {y : HeckeGen n}
    (hy : y ∈ descWord i j) : j.val ≤ y.index.val := by
  simp only [descWord, List.mem_map, List.mem_reverse, List.mem_filter,
    List.mem_finRange, true_and, decide_eq_true_eq] at hy
  obtain ⟨k, hk, hky⟩ := hy
  rw [← hky]
  exact hk.1

/-- The coefficient of one singled-out term of an `ofTerms` list, when no other
term carries the same word. Stating the transport for a term at an arbitrary
position needs exactly this. -/
theorem ofTerms_coeff_mid {n : ℕ} (L₁ L₂ : List (Monomial (HeckeGen n) × ℝ))
    (W : Monomial (HeckeGen n)) (c : ℝ)
    (h : ∀ r ∈ (L₁ ++ L₂).map Prod.fst, r ≠ W) :
    (AlgElement.ofTerms (L₁ ++ (W, c) :: L₂)).coeff W = c := by
  have hnil : ∀ L : List (Monomial (HeckeGen n) × ℝ),
      (∀ r ∈ L.map Prod.fst, r ≠ W) → L.filter (fun p => decide (p.1 = W)) = [] := by
    intro L hL
    refine List.filter_eq_nil_iff.mpr ?_
    intro a ha
    simp only [decide_eq_true_eq]
    exact hL a.1 (List.mem_map.mpr ⟨a, ha, rfl⟩)
  have h₁ := hnil L₁ (fun r hr => h r (by rw [List.map_append]; exact List.mem_append_left _ hr))
  have h₂ := hnil L₂ (fun r hr => h r (by rw [List.map_append]; exact List.mem_append_right _ hr))
  simp [AlgElement.ofTerms_coeff, List.filter_append, h₁, h₂]

/-! ### §4ak  A cancelling pair drops out

The `a ≤ b` chain's term list is not fixed-shape. `hecke_chain_cancellation.py`
measures its profile: the two quadratic steps each add a term (peak four), and
then **two** later steps remove two at once — which no rewrite can do, since a
far-commutation takes one term to one term. Each is a pair reconverging on a
single word with opposite coefficients and annihilating. Worked at `a = 4`,
`b = 6`, step 24 rewrites `h · σ_i σ_{i−4} ⋯` into precisely the word already
carried by `−h`, and the two vanish.

The first such event is mid-prefix; the second **is the final step**, so the
chain does not terminate by a separate mechanism — reaching zero is itself a
cancellation. That is why the lemma below is needed twice, and why the second
use is what will deliver "reduces to zero".

`MultiStepReduction` is stated through `CoeffEq`, so the cancellation is *sound*
with no help at all (§6 already carries the congruences). What is missing is the
**shape** bridge: without it every lemma downstream of a cancellation would have
to be stated against a list whose first two entries are dead weight. -/

set_option linter.unnecessarySeqFocus false in
/-- **Two terms on one word with opposite coefficients contribute nothing, even
with other terms between them.**

The adjacent case is what §4ak's cancellations need at the top level; the
`a ≤ b` closing phase needs the split one. There the four-term element is
`[(Vh, h), (V1, 1), (Uh, −h), (U1, −1)]`, and the two terms that reconverge are
the two `h`-weighted ones — with `(V1, 1)` sitting between them. That ordering
is not a choice: `trio` emits its `h`-weighted word immediately before its plain
one, in place, so the two lineages interleave as `V, V, U, U`.

`ofTerms_cancel_pair` is this at `M = []`. -/
theorem ofTerms_cancel_split {n : ℕ} (w : Monomial (HeckeGen n)) (c : ℝ)
    (L₁ M L₂ : List (Monomial (HeckeGen n) × ℝ)) :
    AlgElement.CoeffEq
      (AlgElement.ofTerms (L₁ ++ (w, c) :: (M ++ (w, -c) :: L₂)))
      (AlgElement.ofTerms (L₁ ++ (M ++ L₂))) := by
  intro m
  simp only [AlgElement.ofTerms_coeff, List.filter_append, List.filter_cons,
    List.map_append, List.sum_append, decide_eq_true_eq]
  -- The append normalisation has to run AGAIN after `split_ifs`: resolving the
  -- inner `if` leaves `(w, -c) :: filter L₂` sitting inside `filter M ++ …`,
  -- which `map_append` had already passed over. And `simp only` closes some
  -- branches outright while making no progress on others -- "no progress" being
  -- an ERROR rather than a no-op -- so both it and `ring` are guarded. Same
  -- hazard the adjacent-pair proof below documents from the other side.
  split_ifs <;>
    (try simp only [List.map_append, List.sum_append, List.map_cons,
      List.sum_cons]) <;>
    (try ring)

set_option linter.unnecessarySeqFocus false in
/-- **Two terms on one word with opposite coefficients contribute nothing.**
The bridge between the chain's term list before and after a cancellation. -/
theorem ofTerms_cancel_pair {n : ℕ} (w : Monomial (HeckeGen n)) (c : ℝ)
    (L₁ L₂ : List (Monomial (HeckeGen n) × ℝ)) :
    AlgElement.CoeffEq
      (AlgElement.ofTerms (L₁ ++ (w, c) :: (w, -c) :: L₂))
      (AlgElement.ofTerms (L₁ ++ L₂)) := by
  intro m
  simp only [AlgElement.ofTerms_coeff, List.filter_append, List.filter_cons,
    List.map_append, List.sum_append, decide_eq_true_eq]
  -- `linter.unnecessarySeqFocus` proposes `(simp only …; ring)` here. That is
  -- WRONG: `simp only` already closes several of the `split_ifs` branches, so
  -- the sequenced `ring` fails with "no goals to be solved". The option is
  -- disabled for this declaration rather than the suggestion taken.
  split_ifs <;> simp only [List.map_cons, List.sum_cons] <;> ring

/-- **Far-commutation transport, leftwards.** If every letter of `w` is strictly
more than one above `σ_z`, then `σ_z` may be walked from the right end of `w` to
its left end, one far-commutation application per letter, inside any contexts
`a`, `b` and at any position of the term list.

The induction recurses on the *head* of `w` and appends its step at the end,
which is the opposite end from `farComm_transport`: there the moving letter
leads, here it trails. The collision hypothesis enumerates the intermediate words
by splitting `w`, exactly as in §4u.

That enumeration includes the split `u = []`, which names the transport's *final*
word — and the proof never uses it: `hcol` is applied only with a cons-headed
first argument, and the `nil` case discards it outright. So `u ≠ []` suffices,
and it matters. In the corner chain of §4af the bystanding term *is* the final
word, so the unrestricted hypothesis is false exactly where the transport is
needed. `farComm_transport_left` below is this with the stronger hypothesis,
kept because §4v's callers already supply it. -/
theorem farComm_transport_left_sources {n : ℕ} (hn : 0 < n) (hp : HeckeParams)
    (z : Fin n)
    (c : ℝ) (hc : c ≠ 0) (L₁ L₂ : List (Monomial (HeckeGen n) × ℝ)) :
    ∀ (w a b : Monomial (HeckeGen n)), (∀ y ∈ w, z.val + 1 < y.index.val) →
      (∀ u v : Monomial (HeckeGen n), u ++ v = w → u ≠ [] →
          ∀ r ∈ (L₁ ++ L₂).map Prod.fst,
            r ≠ a ++ (u ++ ((⟨z⟩ : HeckeGen n) :: (v ++ b)))) →
      MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
        (AlgElement.ofTerms
          (L₁ ++ (a ++ (w ++ ((⟨z⟩ : HeckeGen n) :: b)), c) :: L₂))
        (AlgElement.ofTerms
          (L₁ ++ (a ++ ((⟨z⟩ : HeckeGen n) :: (w ++ b)), c) :: L₂)) := by
  intro w
  induction w with
  | nil => intro a b _ _; exact MultiStepReduction.refl _
  | cons y w ih =>
    intro a b hw hcol
    obtain ⟨yi⟩ := y
    have hy : z.val + 1 < yi.val := hw _ (by simp)
    have hyz : (⟨yi⟩ : HeckeGen n) ≠ ⟨z⟩ := by
      intro hcon
      have := congrArg HeckeGen.rank hcon
      simp only [HeckeGen.rank] at this
      omega
    have key := ih (a ++ [(⟨yi⟩ : HeckeGen n)]) b (fun t ht => hw t (by simp [ht]))
      (fun u v huv _ => by
        have := hcol ((⟨yi⟩ : HeckeGen n) :: u) v (by rw [List.cons_append, huv])
          (by simp)
        simpa only [List.append_assoc, List.singleton_append, List.cons_append, List.nil_append] using this)
    simp only [List.append_assoc, List.singleton_append] at key
    show MultiStepReduction _ _ (AlgElement.ofTerms
      (L₁ ++ (a ++ ((⟨yi⟩ : HeckeGen n) :: (w ++ ((⟨z⟩ : HeckeGen n) :: b))), c) :: L₂)) _
    refine MultiStepReduction.step key ?_
    have hv : (AlgElement.ofTerms
        (L₁ ++ (a ++ ((⟨yi⟩ : HeckeGen n) :: ((⟨z⟩ : HeckeGen n) :: (w ++ b))), c) :: L₂)).coeff
        (a ++ (farCommRelation yi z).lm (heckeOrder n) ++ (w ++ b)) = c := by
      rw [farCommRelation_lm yi z (by omega),
        show (a ++ [(⟨yi⟩ : HeckeGen n), (⟨z⟩ : HeckeGen n)] ++ (w ++ b))
          = a ++ ((⟨yi⟩ : HeckeGen n) :: ((⟨z⟩ : HeckeGen n) :: (w ++ b))) by simp]
      refine ofTerms_coeff_mid L₁ L₂ _ c (fun r hr => ?_)
      have := hcol [(⟨yi⟩ : HeckeGen n)] w rfl (by simp) r hr
      simpa only [List.singleton_append, List.cons_append, List.nil_append] using this
    refine ⟨farCommRelation yi z, farCommRelation_mem hn hp hy, a, w ++ b, c, ?_, ?_, ?_⟩
    · rw [hv]; exact hc
    · rw [hv, farCommRelation_lc yi z (by omega)]; ring
    · intro m
      show _ = _ - c
        * (AlgElement.contextMul a (farCommRelation yi z).relation (w ++ b)).coeff m
      simp only [farCommRelation, AlgElement.contextMul_ofTerms_coeff, List.map_cons,
        List.map_nil, List.cons_append, List.nil_append, List.append_assoc,
        AlgElement.ofTerms_coeff, List.filter_append, List.filter_cons, List.filter_nil,
        List.map_append, List.sum_append, decide_eq_true_eq]
      split_ifs <;>
        simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

/-- The transport with the unrestricted collision hypothesis — every split of `w`,
including the one naming the final word. Weaker than
`farComm_transport_left_sources` and kept for §4v's callers. -/
theorem farComm_transport_left {n : ℕ} (hn : 0 < n) (hp : HeckeParams) (z : Fin n)
    (c : ℝ) (hc : c ≠ 0) (L₁ L₂ : List (Monomial (HeckeGen n) × ℝ)) :
    ∀ (w a b : Monomial (HeckeGen n)), (∀ y ∈ w, z.val + 1 < y.index.val) →
      (∀ u v : Monomial (HeckeGen n), u ++ v = w →
          ∀ r ∈ (L₁ ++ L₂).map Prod.fst,
            r ≠ a ++ (u ++ ((⟨z⟩ : HeckeGen n) :: (v ++ b)))) →
      MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
        (AlgElement.ofTerms
          (L₁ ++ (a ++ (w ++ ((⟨z⟩ : HeckeGen n) :: b)), c) :: L₂))
        (AlgElement.ofTerms
          (L₁ ++ (a ++ ((⟨z⟩ : HeckeGen n) :: (w ++ b)), c) :: L₂)) :=
  fun w a b hw hcol =>
    farComm_transport_left_sources hn hp z c hc L₁ L₂ w a b hw
      (fun u v huv _ => hcol u v huv)

namespace CyclicFarCommLow

variable {n : ℕ}

/-- The composition of a rule leading on `σᵢ D' σᵢ` with the far-commutation rule
`σᵢ σ_{j₀}`, overlapping in the trailing `σᵢ`. -/
noncomputable def oc (r : ReductionRule (HeckeGen n) ℝ) (i j₀ : Fin n)
    (D' : Monomial (HeckeGen n))
    (hlm : r.lm (heckeOrder n)
      = ((⟨i⟩ : HeckeGen n) :: D') ++ [(⟨i⟩ : HeckeGen n)])
    (hij : j₀.val + 1 < i.val) : OverlapComposition (HeckeGen n) ℝ (heckeOrder n) where
  rule₁ := r
  rule₂ := farCommRelation i j₀
  left := (⟨i⟩ : HeckeGen n) :: D'
  overlap := [⟨i⟩]
  right := [⟨j₀⟩]
  lm₁_decomp := hlm
  lm₂_decomp := by rw [farCommRelation_lm i j₀ (by omega)]; rfl
  overlap_nonempty := by simp

/-- Stage `0` — the S-polynomial. The ambient word cancels; each surviving term
carries a stray `σ_{j₀}`. -/
noncomputable def E0 (i j₀ : Fin n) (q : HeckeGen n) (D' s : Monomial (HeckeGen n))
    (c : ℝ) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(((⟨i⟩ : HeckeGen n) :: D') ++ ((⟨j₀⟩ : HeckeGen n) :: [(⟨i⟩ : HeckeGen n)]), c),
     ((q :: s) ++ [(⟨j₀⟩ : HeckeGen n)], -c)]

/-- Stage `1` — `σ_{j₀}` has crossed the descending run. -/
noncomputable def E1 (i j₀ : Fin n) (q : HeckeGen n) (D' s : Monomial (HeckeGen n))
    (c : ℝ) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [((⟨j₀⟩ : HeckeGen n) :: (((⟨i⟩ : HeckeGen n) :: D') ++ [(⟨i⟩ : HeckeGen n)]), c),
     ((q :: s) ++ [(⟨j₀⟩ : HeckeGen n)], -c)]

/-- Stage `2` — and the rule's other word too, so the first term is now the
leading monomial in the context `(σ_{j₀} ∣ ε)`. -/
noncomputable def E2 (i j₀ : Fin n) (q : HeckeGen n) (D' s : Monomial (HeckeGen n))
    (c : ℝ) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [((⟨j₀⟩ : HeckeGen n) :: (((⟨i⟩ : HeckeGen n) :: D') ++ [(⟨i⟩ : HeckeGen n)]), c),
     ((⟨j₀⟩ : HeckeGen n) :: ((q :: s) ++ ([] : Monomial (HeckeGen n))), -c)]

/-- **The S-polynomial.** -/
theorem oc_spoly_coeff (r : ReductionRule (HeckeGen n) ℝ) (i j₀ : Fin n)
    {q : HeckeGen n} {D' s : Monomial (HeckeGen n)} {c : ℝ}
    (hrel : ∀ w, r.relation.coeff w
      = (AlgElement.ofTerms
          [(((⟨i⟩ : HeckeGen n) :: D') ++ [(⟨i⟩ : HeckeGen n)], c), (q :: s, -c)]).coeff w)
    (hlm : r.lm (heckeOrder n) = ((⟨i⟩ : HeckeGen n) :: D') ++ [(⟨i⟩ : HeckeGen n)])
    (hlc : r.lc (heckeOrder n) = c) (hij : j₀.val + 1 < i.val)
    (w : Monomial (HeckeGen n)) :
    (oc r i j₀ D' hlm hij).spoly.coeff w = (E0 i j₀ q D' s c).coeff w := by
  show (farCommRelation i j₀).lc (heckeOrder n)
      * (AlgElement.contextMul [] r.relation [⟨j₀⟩]).coeff w
    - r.lc (heckeOrder n)
      * (AlgElement.contextMul ((⟨i⟩ : HeckeGen n) :: D')
          (farCommRelation i j₀).relation []).coeff w
    = _
  rw [hlc, farCommRelation_lc i j₀ (by omega), one_mul,
    AlgElement.contextMul_coeff_congr [] [(⟨j₀⟩ : HeckeGen n)] hrel w]
  simp only [E0, farCommRelation, AlgElement.contextMul_ofTerms_coeff, List.map_cons,
    List.map_nil, List.nil_append, List.append_nil, List.cons_append, List.append_assoc,
    AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil, decide_eq_true_eq]
  split_ifs <;>
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

/-- Phase 3 — the rule itself, in the context `(σ_{j₀} ∣ ε)`, landing on zero.
The one distinctness needed is the first letter: the rule's other word begins
with `q`, its leading monomial with `σᵢ`. -/
theorem chainStep3 (hp : HeckeParams) (r : ReductionRule (HeckeGen n) ℝ) (i j₀ : Fin n)
    {q : HeckeGen n} {D' s : Monomial (HeckeGen n)} {c : ℝ} (hn : 0 < n)
    (hrel : ∀ w, r.relation.coeff w
      = (AlgElement.ofTerms
          [(((⟨i⟩ : HeckeGen n) :: D') ++ [(⟨i⟩ : HeckeGen n)], c), (q :: s, -c)]).coeff w)
    (hlm : r.lm (heckeOrder n) = ((⟨i⟩ : HeckeGen n) :: D') ++ [(⟨i⟩ : HeckeGen n)])
    (hlc : r.lc (heckeOrder n) = c) (hc : c ≠ 0) (hqi : q ≠ (⟨i⟩ : HeckeGen n))
    (hr : r ∈ (heckeCompletedRewritingSystem n hn hp).rules) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (E2 i j₀ q D' s c) AlgElement.zero := by
  have hne : ((⟨j₀⟩ : HeckeGen n) :: (q :: s))
      ≠ (⟨j₀⟩ : HeckeGen n) :: ((⟨i⟩ : HeckeGen n) :: (D' ++ [(⟨i⟩ : HeckeGen n)])) := by
    intro hcon
    injection hcon with _ h2
    injection h2 with h3 _
    exact hqi h3
  have hv : (E2 i j₀ q D' s c).coeff
      ([(⟨j₀⟩ : HeckeGen n)] ++ r.lm (heckeOrder n) ++ []) = c := by
    rw [hlm, show ([(⟨j₀⟩ : HeckeGen n)] ++ (((⟨i⟩ : HeckeGen n) :: D')
        ++ [(⟨i⟩ : HeckeGen n)]) ++ [])
      = (⟨j₀⟩ : HeckeGen n) :: ((⟨i⟩ : HeckeGen n) :: (D' ++ [(⟨i⟩ : HeckeGen n)]))
      by simp]
    simp [E2, AlgElement.ofTerms_coeff, hne]
  refine ⟨r, hr, [(⟨j₀⟩ : HeckeGen n)], [], 1, ?_, ?_, ?_⟩
  · rw [hv]; exact hc
  · rw [hv, hlc]; ring
  · intro m
    show _ = _ - (1 : ℝ)
      * (AlgElement.contextMul [(⟨j₀⟩ : HeckeGen n)] r.relation []).coeff m
    rw [AlgElement.contextMul_coeff_congr [(⟨j₀⟩ : HeckeGen n)] [] hrel m]
    simp only [E2, AlgElement.zero, AlgElement.contextMul_ofTerms_coeff, List.map_cons,
      List.map_nil, List.nil_append, List.append_nil, List.cons_append,
      AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil, decide_eq_true_eq]
    split_ifs <;>
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

/-- **Two leftward transports and one rule application, to zero.**

Every side condition reduces to the two letter inequalities `q ≠ σᵢ` and
`q ≠ σ_{j₀}`: the rule's other word begins with a letter that is neither the top
of the run nor the travelling generator, which is what keeps it distinguishable
from every intermediate word of both transports. -/
theorem oc_reduces_to_zero (hp : HeckeParams) (r : ReductionRule (HeckeGen n) ℝ)
    (i j₀ : Fin n) {q : HeckeGen n} {D' s : Monomial (HeckeGen n)} {c : ℝ} (hn : 0 < n)
    (hrel : ∀ w, r.relation.coeff w
      = (AlgElement.ofTerms
          [(((⟨i⟩ : HeckeGen n) :: D') ++ [(⟨i⟩ : HeckeGen n)], c), (q :: s, -c)]).coeff w)
    (hlm : r.lm (heckeOrder n) = ((⟨i⟩ : HeckeGen n) :: D') ++ [(⟨i⟩ : HeckeGen n)])
    (hlc : r.lc (heckeOrder n) = c) (hc : c ≠ 0) (hij : j₀.val + 1 < i.val)
    (hqi : q ≠ (⟨i⟩ : HeckeGen n)) (hqj : q ≠ (⟨j₀⟩ : HeckeGen n))
    (hfarD : ∀ y ∈ (⟨i⟩ : HeckeGen n) :: D', j₀.val + 1 < y.index.val)
    (hfar₂ : ∀ y ∈ q :: s, j₀.val + 1 < y.index.val)
    (hr : r ∈ (heckeCompletedRewritingSystem n hn hp).rules) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (oc r i j₀ D' hlm hij).spoly nf ∧ nf.isZero := by
  -- phase 1: `σ_{j₀}` crosses the descending run, the other term a bystander
  have ph1 : MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (E0 i j₀ q D' s c) (E1 i j₀ q D' s c) :=
    farComm_transport_left hn hp j₀ c hc [] [((q :: s) ++ [(⟨j₀⟩ : HeckeGen n)], -c)]
      ((⟨i⟩ : HeckeGen n) :: D') [] [(⟨i⟩ : HeckeGen n)] hfarD
      (by
        intro u v huv r' hr'
        simp only [List.nil_append, List.map_cons, List.map_nil, List.mem_cons,
          List.not_mem_nil, or_false] at hr'
        subst hr'
        cases u with
        | nil =>
          simp only [List.nil_append, List.cons_append]
          intro hcon
          injection hcon with h1 _
          exact hqj h1
        | cons a u' =>
          rw [List.cons_append] at huv
          injection huv with ha _
          subst ha
          simp only [List.cons_append]
          intro hcon
          injection hcon with h1 _
          exact hqi h1)
  -- phase 2: and across the rule's other word, the first term a bystander
  have ph2 : MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (E1 i j₀ q D' s c) (E2 i j₀ q D' s c) :=
    farComm_transport_left hn hp j₀ (-c) (neg_ne_zero.mpr hc)
      [((⟨j₀⟩ : HeckeGen n) :: (((⟨i⟩ : HeckeGen n) :: D') ++ [(⟨i⟩ : HeckeGen n)]), c)] []
      (q :: s) [] [] hfar₂
      (by
        intro u v huv r' hr'
        simp only [List.append_nil, List.map_cons, List.map_nil, List.mem_cons,
          List.not_mem_nil, or_false] at hr'
        subst hr'
        cases u with
        | nil =>
          simp only [List.nil_append] at huv
          subst huv
          simp only [List.nil_append, List.append_nil, List.cons_append]
          intro hcon
          injection hcon with _ h2
          injection h2 with h3 _
          exact hqi h3.symm
        | cons a u' =>
          rw [List.cons_append] at huv
          injection huv with ha _
          subst ha
          simp only [List.nil_append, List.append_nil, List.cons_append]
          intro hcon
          injection hcon with h1 _
          exact hqj h1.symm)
  refine reducesToZero_congr ⟨AlgElement.zero,
    ⟨(ph1.trans ph2).step (chainStep3 hp r i j₀ hn hrel hlm hlc hc hqi hr),
      isNormalForm_of_isZero AlgElement.isZero_zero⟩, AlgElement.isZero_zero⟩ ?_
  intro w
  exact oc_spoly_coeff r i j₀ hrel hlm hlc hij w

/-! ### The two instances

As in §4r and §4u, at `j = i − 1` the Bokut–Shiao and Yang–Baxter rules lead on
the same word, so both must be discharged. Those are the `n = 4` members
`B232 × F30` and `Y23 × F30`. -/

/-- Every letter of `bsWord₂ i' i j` has index at least `j`. -/
theorem bsWord₂_index_ge {i' i j : Fin n} (hi : i'.val + 1 = i.val)
    (hj : j.val ≤ i'.val) {y : HeckeGen n} (hy : y ∈ bsWord₂ i' i j) :
    j.val ≤ y.index.val := by
  rcases List.mem_cons.mp hy with rfl | hy
  · show j.val ≤ i'.val
    omega
  rcases List.mem_cons.mp hy with rfl | hy
  · show j.val ≤ i.val
    omega
  exact descWord_index_ge hy

/-- **Bokut–Shiao**, at any `j` with `j₀ + 1 < j`. -/
theorem bokutShiao_resolves (hp : HeckeParams) {i' i j j₀ : Fin n} (hn : 0 < n)
    (hi : i'.val + 1 = i.val) (hj : j.val ≤ i'.val) (hj₀ : j₀.val + 1 < j.val) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (oc (bokutShiaoRelation i' i j) i j₀ (descWord i' j)
        (by rw [bokutShiaoRelation_lm hi hj, bsWord₁, descWord_cons hi hj])
        (by omega)).spoly nf ∧ nf.isZero := by
  have hqi : (⟨i'⟩ : HeckeGen n) ≠ ⟨i⟩ := by
    intro hcon
    have := congrArg HeckeGen.rank hcon
    simp only [HeckeGen.rank] at this
    omega
  have hqj : (⟨i'⟩ : HeckeGen n) ≠ ⟨j₀⟩ := by
    intro hcon
    have := congrArg HeckeGen.rank hcon
    simp only [HeckeGen.rank] at this
    omega
  refine oc_reduces_to_zero hp (bokutShiaoRelation i' i j) i j₀
    (q := (⟨i'⟩ : HeckeGen n)) (s := (⟨i⟩ : HeckeGen n) :: descWord i' j) hn ?_
    (by rw [bokutShiaoRelation_lm hi hj, bsWord₁, descWord_cons hi hj])
    (bokutShiaoRelation_lc hi hj) one_ne_zero (by omega) hqi hqj ?_ ?_
    (bokutShiaoRelation_mem hn hp hi hj)
  · intro w
    show (AlgElement.ofTerms [(bsWord₁ i j, (1 : ℝ)), (bsWord₂ i' i j, -1)]).coeff w = _
    rw [bsWord₁, descWord_cons hi hj, bsWord₂]
  · intro y hy
    rw [← descWord_cons hi hj] at hy
    have := descWord_index_ge hy
    omega
  · intro y hy
    have := bsWord₂_index_ge hi hj (show y ∈ bsWord₂ i' i j from hy)
    omega

/-- **Yang–Baxter**, which exists only at `j = i − 1`. -/
theorem yangBaxter_resolves (hp : HeckeParams) {i' i j₀ : Fin n} (hn : 0 < n)
    (hi : i'.val + 1 = i.val) (hj₀ : j₀.val + 1 < i'.val) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (oc (yangBaxterRelation i' i) i j₀ [(⟨i'⟩ : HeckeGen n)]
        (by rw [yangBaxterRelation_lm i' i (by omega)]; rfl)
        (by omega)).spoly nf ∧ nf.isZero := by
  have hqi : (⟨i'⟩ : HeckeGen n) ≠ ⟨i⟩ := by
    intro hcon
    have := congrArg HeckeGen.rank hcon
    simp only [HeckeGen.rank] at this
    omega
  have hqj : (⟨i'⟩ : HeckeGen n) ≠ ⟨j₀⟩ := by
    intro hcon
    have := congrArg HeckeGen.rank hcon
    simp only [HeckeGen.rank] at this
    omega
  refine oc_reduces_to_zero hp (yangBaxterRelation i' i) i j₀
    (q := (⟨i'⟩ : HeckeGen n)) (s := [(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)]) hn ?_
    (by rw [yangBaxterRelation_lm i' i (by omega)]; rfl)
    (DegenerateYbBs.yangBaxter_lc hi) (by norm_num) (by omega) hqi hqj ?_ ?_
    (yangBaxterRelation_mem hn hp hi)
  · intro w
    show (AlgElement.ofTerms [([(⟨i'⟩ : HeckeGen n), ⟨i⟩, ⟨i'⟩], (1 : ℝ)),
        ([(⟨i⟩ : HeckeGen n), ⟨i'⟩, ⟨i⟩], -1)]).coeff w = _
    simp only [AlgElement.ofTerms_coeff, List.cons_append, List.nil_append,
      List.filter_cons, List.filter_nil, decide_eq_true_eq]
    split_ifs <;>
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring
  · intro y hy
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hy
    rcases hy with rfl | rfl
    · show j₀.val + 1 < i.val
      omega
    · show j₀.val + 1 < i'.val
      omega
  · intro y hy
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hy
    rcases hy with rfl | rfl | rfl
    · show j₀.val + 1 < i'.val
      omega
    · show j₀.val + 1 < i.val
      omega
    · show j₀.val + 1 < i'.val
      omega

end CyclicFarCommLow

/-! ## §4w  Far-commutation **inside** the descending run — the last regime

The fourth and last position `j₀` can take relative to `descWord i j`, and the
one that is not a transport. §4o (`j₀ + 1 = j`), §4s (`j₀ = j`) and §4v
(`j₀ + 1 < j`) all have `σ_{j₀}` at or below the bottom of the run. Here
`j < j₀`, so `σ_{j₀}` is a letter the run already contains, and it does *not*
commute past its own neighbours `σ_{j₀±1}`.

**What happens instead.** Split the run at `j₀`:

    descWord i j = descWord i jup ++ (σ_{j₀} :: descWord j₀' j)

writing `jup` for `j₀ + 1` and `j₀'` for `j₀ − 1`. Then the first term of the
S-polynomial ends in

    descWord j₀ j ++ [σ_{j₀}]  =  bsWord₁ j₀ j

— the Bokut–Shiao word at the **inner** index `j₀`. So the inner rule fires
first, and what it leaves is `σ_{j₀'} :: σ_{j₀} :: descWord j₀' j`, whose leading
`σ_{j₀'}` is *now* below everything above it and can be transported to the front.
The same thing happens in the second term. Five stages:

| # | target | rule | context |
|---|---|---|---|
| 1 | `bsWord₁ j₀ j` in term 1 | Bokut–Shiao at `j₀` | `(σᵢ descWord i' jup ∣ σᵢ)` |
| 2… | `σ_{j₀'}` to the front | far-commutation | `\|descWord i jup\|` steps |
| 3 | `bsWord₁ j₀ j` in term 2 | Bokut–Shiao at `j₀` | `(σᵢ₋₁σᵢ descWord i' jup ∣ ε)` |
| 4… | `σ_{j₀'}` to the front | far-commutation | `\|descWord i' jup\| + 2` steps |
| 5 | `bsWord₁ i j` | Bokut–Shiao at `j` | `(σ_{j₀'} ∣ ε)` |

After stage 2 the first term is `σ_{j₀'} :: bsWord₁ i j` and after stage 4 the
second is `σ_{j₀'} :: bsWord₂ i' i j`, so the outer rule in the context
`(σ_{j₀'} ∣ ε)` closes the gap. Eight steps at `n = 4`, matching `B230 × F31`.

**Only Bokut–Shiao occurs here.** `j < j₀` and `j₀ + 1 < i` force
`j < j₀ ≤ i − 2 < i − 1`, so `j ≠ i − 1` and the Yang–Baxter rule never leads on
`bsWord₁ i j`. Unlike §4r, §4u and §4v there is no second instance to discharge —
the regime that creates the nesting also rules out the doubling.

The composition is §4v's, so `CyclicFarCommLow.oc` and its S-polynomial are
reused verbatim; only the chain is new. What is new besides the chain is
`descWord_split`, and that is a word identity the `B × B` block will want too. -/

/-- **The descending run splits at any interior index.** Proved by walking the
bottom index down with `descWord_snoc`, so the induction is on the gap
`k' − j` rather than on `List.finRange`. -/
theorem descWord_split_aux {n : ℕ} {i k k' : Fin n} (hk : k'.val + 1 = k.val)
    (hki : k.val ≤ i.val) :
    ∀ (d : ℕ) (j : Fin n), k'.val = j.val + d →
      descWord i j = descWord i k ++ descWord k' j := by
  intro d
  induction d with
  | zero =>
    intro j hj
    have hjk : j = k' := Fin.ext (by omega)
    subst hjk
    rw [descWord_snoc hk hki, descWord_self]
  | succ d ih =>
    intro j hj
    have hk' := k'.isLt
    have hlt : j.val + 1 < n := by omega
    have h1 : descWord i j
        = descWord i ⟨j.val + 1, hlt⟩ ++ [(⟨j⟩ : HeckeGen n)] :=
      descWord_snoc rfl (show j.val + 1 ≤ i.val by omega)
    have h2 : descWord k' j
        = descWord k' ⟨j.val + 1, hlt⟩ ++ [(⟨j⟩ : HeckeGen n)] :=
      descWord_snoc rfl (show j.val + 1 ≤ k'.val by omega)
    rw [h1, h2, ih ⟨j.val + 1, hlt⟩ (show k'.val = j.val + 1 + d by omega),
      List.append_assoc]

/-- `descWord i j = descWord i k ++ descWord k' j` whenever `k' + 1 = k` and the
split point lies inside the run. -/
theorem descWord_split {n : ℕ} {i j k k' : Fin n} (hk : k'.val + 1 = k.val)
    (hj : j.val ≤ k'.val) (hki : k.val ≤ i.val) :
    descWord i j = descWord i k ++ descWord k' j :=
  descWord_split_aux hk hki (k'.val - j.val) j (by omega)

namespace CyclicFarCommInner

variable {n : ℕ}

/-- Stage `1` — the inner Bokut–Shiao rule has fired in the first term. -/
noncomputable def T1 (i' i j₀' j₀ : Fin n) (A' B : Monomial (HeckeGen n)) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(((⟨i⟩ : HeckeGen n) :: A') ++ ((⟨j₀'⟩ : HeckeGen n)
        :: ((⟨j₀⟩ : HeckeGen n) :: (B ++ [(⟨i⟩ : HeckeGen n)]))), (1 : ℝ)),
     (((⟨i'⟩ : HeckeGen n) :: ((⟨i⟩ : HeckeGen n) :: (A' ++ ((⟨j₀⟩ : HeckeGen n) :: B))))
        ++ [(⟨j₀⟩ : HeckeGen n)], -1)]

/-- Stage `2` — `σ_{j₀'}` has crossed the upper run, so the first term is
`σ_{j₀'} :: bsWord₁ i j`. -/
noncomputable def T2 (i' i j₀' j₀ : Fin n) (A' B : Monomial (HeckeGen n)) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [((⟨j₀'⟩ : HeckeGen n) :: (((⟨i⟩ : HeckeGen n) :: A')
        ++ ((⟨j₀⟩ : HeckeGen n) :: (B ++ [(⟨i⟩ : HeckeGen n)]))), (1 : ℝ)),
     (((⟨i'⟩ : HeckeGen n) :: ((⟨i⟩ : HeckeGen n) :: (A' ++ ((⟨j₀⟩ : HeckeGen n) :: B))))
        ++ [(⟨j₀⟩ : HeckeGen n)], -1)]

/-- Stage `3` — the inner rule has fired in the second term too. -/
noncomputable def T3 (i' i j₀' j₀ : Fin n) (A' B : Monomial (HeckeGen n)) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [((⟨j₀'⟩ : HeckeGen n) :: (((⟨i⟩ : HeckeGen n) :: A')
        ++ ((⟨j₀⟩ : HeckeGen n) :: (B ++ [(⟨i⟩ : HeckeGen n)]))), (1 : ℝ)),
     (([(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] ++ A') ++ ((⟨j₀'⟩ : HeckeGen n)
        :: ((⟨j₀⟩ : HeckeGen n) :: B)), -1)]

/-- Stage `4` — both terms now begin with `σ_{j₀'}`, and what follows is the
outer rule's two words. -/
noncomputable def T4 (i' i j₀' j₀ : Fin n) (A' B : Monomial (HeckeGen n)) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [((⟨j₀'⟩ : HeckeGen n) :: (((⟨i⟩ : HeckeGen n) :: A')
        ++ ((⟨j₀⟩ : HeckeGen n) :: (B ++ [(⟨i⟩ : HeckeGen n)]))), (1 : ℝ)),
     ((⟨j₀'⟩ : HeckeGen n) :: (([(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] ++ A')
        ++ ((⟨j₀⟩ : HeckeGen n) :: B)), -1)]

section

variable (hp : HeckeParams) {i' i j₀' j₀ j : Fin n} {A' B : Monomial (HeckeGen n)}

/-- Step 1 — the inner Bokut–Shiao rule, in the context `(σᵢ A' ∣ σᵢ)`. -/
theorem chainStep1 (hn : 0 < n) (hjj : j₀'.val + 1 = j₀.val) (hjle : j.val ≤ j₀'.val)
    (hii' : (⟨i'⟩ : HeckeGen n) ≠ ⟨i⟩)
    (hB : descWord j₀' j = B) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (CyclicFarCommLow.E0 i j₀ (⟨i'⟩ : HeckeGen n)
        (A' ++ ((⟨j₀⟩ : HeckeGen n) :: B))
        ((⟨i⟩ : HeckeGen n) :: (A' ++ ((⟨j₀⟩ : HeckeGen n) :: B))) 1)
      (T1 i' i j₀' j₀ A' B) := by
  have hlm : (bokutShiaoRelation j₀' j₀ j).lm (heckeOrder n)
      = ((⟨j₀⟩ : HeckeGen n) :: B) ++ [(⟨j₀⟩ : HeckeGen n)] := by
    rw [bokutShiaoRelation_lm hjj hjle, bsWord₁, descWord_cons hjj hjle, hB]
  have hrel : ∀ w, (bokutShiaoRelation j₀' j₀ j).relation.coeff w
      = (AlgElement.ofTerms
          [(((⟨j₀⟩ : HeckeGen n) :: B) ++ [(⟨j₀⟩ : HeckeGen n)], (1 : ℝ)),
           ((⟨j₀'⟩ : HeckeGen n) :: ((⟨j₀⟩ : HeckeGen n) :: B), -1)]).coeff w := by
    intro w
    show (AlgElement.ofTerms [(bsWord₁ j₀ j, (1 : ℝ)), (bsWord₂ j₀' j₀ j, -1)]).coeff w = _
    rw [bsWord₁, descWord_cons hjj hjle, hB, bsWord₂, hB]
  have hne : ((⟨i'⟩ : HeckeGen n) :: ((⟨i⟩ : HeckeGen n)
        :: (A' ++ ((⟨j₀⟩ : HeckeGen n) :: (B ++ [(⟨j₀⟩ : HeckeGen n)])))))
      ≠ (⟨i⟩ : HeckeGen n) :: (A' ++ ((⟨j₀⟩ : HeckeGen n)
          :: (B ++ [(⟨j₀⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]))) := by
    intro hcon
    injection hcon with h1 _
    exact hii' h1
  have hv : (CyclicFarCommLow.E0 i j₀ (⟨i'⟩ : HeckeGen n)
      (A' ++ ((⟨j₀⟩ : HeckeGen n) :: B))
      ((⟨i⟩ : HeckeGen n) :: (A' ++ ((⟨j₀⟩ : HeckeGen n) :: B))) 1).coeff
      (((⟨i⟩ : HeckeGen n) :: A') ++ (bokutShiaoRelation j₀' j₀ j).lm (heckeOrder n)
        ++ [(⟨i⟩ : HeckeGen n)]) = 1 := by
    rw [hlm, show (((⟨i⟩ : HeckeGen n) :: A') ++ (((⟨j₀⟩ : HeckeGen n) :: B)
        ++ [(⟨j₀⟩ : HeckeGen n)]) ++ [(⟨i⟩ : HeckeGen n)])
      = (⟨i⟩ : HeckeGen n) :: (A' ++ ((⟨j₀⟩ : HeckeGen n)
          :: (B ++ [(⟨j₀⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]))) by simp]
    simp [CyclicFarCommLow.E0, AlgElement.ofTerms_coeff, hne]
  refine ⟨bokutShiaoRelation j₀' j₀ j, bokutShiaoRelation_mem hn hp hjj hjle,
    (⟨i⟩ : HeckeGen n) :: A', [(⟨i⟩ : HeckeGen n)], 1, ?_, ?_, ?_⟩
  · rw [hv]; norm_num
  · rw [hv, bokutShiaoRelation_lc hjj hjle]; ring
  · intro m
    show _ = _ - (1 : ℝ) * (AlgElement.contextMul ((⟨i⟩ : HeckeGen n) :: A')
      (bokutShiaoRelation j₀' j₀ j).relation [(⟨i⟩ : HeckeGen n)]).coeff m
    rw [AlgElement.contextMul_coeff_congr ((⟨i⟩ : HeckeGen n) :: A')
      [(⟨i⟩ : HeckeGen n)] hrel m]
    simp only [CyclicFarCommLow.E0, T1, AlgElement.contextMul_ofTerms_coeff,
      List.map_cons, List.map_nil, List.nil_append, List.cons_append,
      List.append_assoc, AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil,
      decide_eq_true_eq]
    split_ifs <;>
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

/-- Step 3 — the inner rule again, now in the second term. -/
theorem chainStep3 (hn : 0 < n) (hjj : j₀'.val + 1 = j₀.val) (hjle : j.val ≤ j₀'.val)
    (hjq : (⟨j₀'⟩ : HeckeGen n) ≠ ⟨i'⟩)
    (hB : descWord j₀' j = B) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T2 i' i j₀' j₀ A' B) (T3 i' i j₀' j₀ A' B) := by
  have hlm : (bokutShiaoRelation j₀' j₀ j).lm (heckeOrder n)
      = ((⟨j₀⟩ : HeckeGen n) :: B) ++ [(⟨j₀⟩ : HeckeGen n)] := by
    rw [bokutShiaoRelation_lm hjj hjle, bsWord₁, descWord_cons hjj hjle, hB]
  have hrel : ∀ w, (bokutShiaoRelation j₀' j₀ j).relation.coeff w
      = (AlgElement.ofTerms
          [(((⟨j₀⟩ : HeckeGen n) :: B) ++ [(⟨j₀⟩ : HeckeGen n)], (1 : ℝ)),
           ((⟨j₀'⟩ : HeckeGen n) :: ((⟨j₀⟩ : HeckeGen n) :: B), -1)]).coeff w := by
    intro w
    show (AlgElement.ofTerms [(bsWord₁ j₀ j, (1 : ℝ)), (bsWord₂ j₀' j₀ j, -1)]).coeff w = _
    rw [bsWord₁, descWord_cons hjj hjle, hB, bsWord₂, hB]
  have hne : ((⟨j₀'⟩ : HeckeGen n) :: ((⟨i⟩ : HeckeGen n)
        :: (A' ++ ((⟨j₀⟩ : HeckeGen n) :: (B ++ [(⟨i⟩ : HeckeGen n)])))))
      ≠ (⟨i'⟩ : HeckeGen n) :: ((⟨i⟩ : HeckeGen n) :: (A' ++ ((⟨j₀⟩ : HeckeGen n)
          :: (B ++ [(⟨j₀⟩ : HeckeGen n)])))) := by
    intro hcon
    injection hcon with h1 _
    exact hjq h1
  have hv : (T2 i' i j₀' j₀ A' B).coeff
      (([(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] ++ A')
        ++ (bokutShiaoRelation j₀' j₀ j).lm (heckeOrder n) ++ []) = -1 := by
    rw [hlm, show (([(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] ++ A')
        ++ (((⟨j₀⟩ : HeckeGen n) :: B) ++ [(⟨j₀⟩ : HeckeGen n)]) ++ [])
      = (⟨i'⟩ : HeckeGen n) :: ((⟨i⟩ : HeckeGen n) :: (A' ++ ((⟨j₀⟩ : HeckeGen n)
          :: (B ++ [(⟨j₀⟩ : HeckeGen n)])))) by simp]
    simp [T2, AlgElement.ofTerms_coeff, hne]
  refine ⟨bokutShiaoRelation j₀' j₀ j, bokutShiaoRelation_mem hn hp hjj hjle,
    [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] ++ A', [], -1, ?_, ?_, ?_⟩
  · rw [hv]; norm_num
  · rw [hv, bokutShiaoRelation_lc hjj hjle]; ring
  · intro m
    show _ = _ - (-1 : ℝ) * (AlgElement.contextMul
      ([(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] ++ A')
      (bokutShiaoRelation j₀' j₀ j).relation []).coeff m
    rw [AlgElement.contextMul_coeff_congr
      ([(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] ++ A') [] hrel m]
    simp only [T2, T3, AlgElement.contextMul_ofTerms_coeff,
      List.map_cons, List.map_nil, List.nil_append, List.append_nil, List.cons_append,
      List.append_assoc, AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil,
      decide_eq_true_eq]
    split_ifs <;>
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

/-- Step 5 — the outer rule, in the context `(σ_{j₀'} ∣ ε)`, landing on zero. -/
theorem chainStep5 (hn : 0 < n) (hi : i'.val + 1 = i.val) (hj : j.val ≤ i'.val)
    (hii' : (⟨i'⟩ : HeckeGen n) ≠ ⟨i⟩)
    (hsplit : descWord i j = ((⟨i⟩ : HeckeGen n) :: A') ++ ((⟨j₀⟩ : HeckeGen n) :: B))
    (hsplit' : descWord i' j = A' ++ ((⟨j₀⟩ : HeckeGen n) :: B)) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T4 i' i j₀' j₀ A' B) AlgElement.zero := by
  have hlm : (bokutShiaoRelation i' i j).lm (heckeOrder n)
      = ((⟨i⟩ : HeckeGen n) :: A') ++ ((⟨j₀⟩ : HeckeGen n) :: (B ++ [(⟨i⟩ : HeckeGen n)])) := by
    rw [bokutShiaoRelation_lm hi hj, bsWord₁, hsplit]
    simp
  have hrel : ∀ w, (bokutShiaoRelation i' i j).relation.coeff w
      = (AlgElement.ofTerms
          [(((⟨i⟩ : HeckeGen n) :: A') ++ ((⟨j₀⟩ : HeckeGen n)
              :: (B ++ [(⟨i⟩ : HeckeGen n)])), (1 : ℝ)),
           ([(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] ++ A'
              ++ ((⟨j₀⟩ : HeckeGen n) :: B), -1)]).coeff w := by
    intro w
    show (AlgElement.ofTerms [(bsWord₁ i j, (1 : ℝ)), (bsWord₂ i' i j, -1)]).coeff w = _
    rw [bsWord₁, hsplit, bsWord₂, hsplit']
    simp only [List.cons_append, List.nil_append, List.append_assoc]
  have hne : ((⟨j₀'⟩ : HeckeGen n) :: ((⟨i'⟩ : HeckeGen n) :: ((⟨i⟩ : HeckeGen n)
        :: (A' ++ ((⟨j₀⟩ : HeckeGen n) :: B)))))
      ≠ (⟨j₀'⟩ : HeckeGen n) :: ((⟨i⟩ : HeckeGen n) :: (A' ++ ((⟨j₀⟩ : HeckeGen n)
          :: (B ++ [(⟨i⟩ : HeckeGen n)])))) := by
    intro hcon
    injection hcon with _ h2
    injection h2 with h3 _
    exact hii' h3
  have hv : (T4 i' i j₀' j₀ A' B).coeff
      ([(⟨j₀'⟩ : HeckeGen n)] ++ (bokutShiaoRelation i' i j).lm (heckeOrder n) ++ [])
      = 1 := by
    rw [hlm, show ([(⟨j₀'⟩ : HeckeGen n)] ++ (((⟨i⟩ : HeckeGen n) :: A')
        ++ ((⟨j₀⟩ : HeckeGen n) :: (B ++ [(⟨i⟩ : HeckeGen n)]))) ++ [])
      = (⟨j₀'⟩ : HeckeGen n) :: ((⟨i⟩ : HeckeGen n) :: (A' ++ ((⟨j₀⟩ : HeckeGen n)
          :: (B ++ [(⟨i⟩ : HeckeGen n)])))) by simp]
    simp [T4, AlgElement.ofTerms_coeff, hne]
  refine ⟨bokutShiaoRelation i' i j, bokutShiaoRelation_mem hn hp hi hj,
    [(⟨j₀'⟩ : HeckeGen n)], [], 1, ?_, ?_, ?_⟩
  · rw [hv]; norm_num
  · rw [hv, bokutShiaoRelation_lc hi hj]; ring
  · intro m
    show _ = _ - (1 : ℝ) * (AlgElement.contextMul [(⟨j₀'⟩ : HeckeGen n)]
      (bokutShiaoRelation i' i j).relation []).coeff m
    rw [AlgElement.contextMul_coeff_congr [(⟨j₀'⟩ : HeckeGen n)] [] hrel m]
    simp only [T4, AlgElement.zero, AlgElement.contextMul_ofTerms_coeff,
      List.map_cons, List.map_nil, List.nil_append, List.append_nil, List.cons_append,
      AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil,
      decide_eq_true_eq]
    split_ifs <;>
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

end

/-- **Five stages, to zero.** -/
theorem oc_reduces_to_zero (hp : HeckeParams) {i' i j₀' j₀ j : Fin n}
    {A' B : Monomial (HeckeGen n)} (hn : 0 < n)
    (hi : i'.val + 1 = i.val) (hjj : j₀'.val + 1 = j₀.val)
    (hji : j₀.val + 1 ≤ i'.val) (hjle : j.val ≤ j₀'.val)
    (hsplit : descWord i j = ((⟨i⟩ : HeckeGen n) :: A') ++ ((⟨j₀⟩ : HeckeGen n) :: B))
    (hsplit' : descWord i' j = A' ++ ((⟨j₀⟩ : HeckeGen n) :: B))
    (hB : descWord j₀' j = B)
    (hfarA : ∀ y ∈ A', j₀'.val + 1 < y.index.val) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (CyclicFarCommLow.oc (bokutShiaoRelation i' i j) i j₀
        (A' ++ ((⟨j₀⟩ : HeckeGen n) :: B))
        (by rw [bokutShiaoRelation_lm hi (by omega), bsWord₁, hsplit]; rfl)
        (by omega)).spoly nf ∧ nf.isZero := by
  have hii' : (⟨i'⟩ : HeckeGen n) ≠ ⟨i⟩ := by
    intro hcon
    have := congrArg HeckeGen.rank hcon
    simp only [HeckeGen.rank] at this
    omega
  have hjq : (⟨j₀'⟩ : HeckeGen n) ≠ ⟨i'⟩ := by
    intro hcon
    have := congrArg HeckeGen.rank hcon
    simp only [HeckeGen.rank] at this
    omega
  have hqi : (⟨i'⟩ : HeckeGen n) ≠ ⟨j₀'⟩ := fun h => hjq h.symm
  have hfar1 : ∀ y ∈ (⟨i⟩ : HeckeGen n) :: A', j₀'.val + 1 < y.index.val := by
    intro y hy
    rcases List.mem_cons.mp hy with rfl | hy
    · show j₀'.val + 1 < i.val
      omega
    · exact hfarA y hy
  have hfar2 : ∀ y ∈ [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] ++ A',
      j₀'.val + 1 < y.index.val := by
    intro y hy
    rcases List.mem_append.mp hy with hy | hy
    · simp only [List.mem_cons, List.not_mem_nil, or_false] at hy
      rcases hy with rfl | rfl
      · show j₀'.val + 1 < i'.val
        omega
      · show j₀'.val + 1 < i.val
        omega
    · exact hfarA y hy
  -- stage 2: `σ_{j₀'}` crosses the upper run in the first term
  have ph1 : MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T1 i' i j₀' j₀ A' B) (T2 i' i j₀' j₀ A' B) :=
    farComm_transport_left hn hp j₀' 1 one_ne_zero []
      [(((⟨i'⟩ : HeckeGen n) :: ((⟨i⟩ : HeckeGen n)
          :: (A' ++ ((⟨j₀⟩ : HeckeGen n) :: B)))) ++ [(⟨j₀⟩ : HeckeGen n)], (-1 : ℝ))]
      ((⟨i⟩ : HeckeGen n) :: A') [] ((⟨j₀⟩ : HeckeGen n) :: (B ++ [(⟨i⟩ : HeckeGen n)]))
      hfar1
      (by
        intro u v huv r hr
        simp only [List.nil_append, List.map_cons, List.map_nil, List.mem_cons,
          List.not_mem_nil, or_false] at hr
        subst hr
        cases u with
        | nil =>
          simp only [List.nil_append, List.cons_append]
          intro hcon
          injection hcon with h1 _
          exact hqi h1
        | cons a u' =>
          rw [List.cons_append] at huv
          injection huv with ha _
          subst ha
          simp only [List.cons_append]
          intro hcon
          injection hcon with h1 _
          exact hii' h1)
  -- stage 4: and in the second term, across `σᵢ₋₁ σᵢ A'`
  have ph2 : MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T3 i' i j₀' j₀ A' B) (T4 i' i j₀' j₀ A' B) :=
    farComm_transport_left hn hp j₀' (-1) (by norm_num)
      [((⟨j₀'⟩ : HeckeGen n) :: (((⟨i⟩ : HeckeGen n) :: A')
          ++ ((⟨j₀⟩ : HeckeGen n) :: (B ++ [(⟨i⟩ : HeckeGen n)]))), (1 : ℝ))] []
      ([(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] ++ A') [] ((⟨j₀⟩ : HeckeGen n) :: B)
      hfar2
      (by
        intro u v huv r hr
        simp only [List.append_nil, List.map_cons, List.map_nil, List.mem_cons,
          List.not_mem_nil, or_false] at hr
        subst hr
        cases u with
        | nil =>
          simp only [List.nil_append] at huv
          subst huv
          simp only [List.nil_append, List.cons_append]
          intro hcon
          injection hcon with _ h2
          injection h2 with h3 _
          exact hii' h3.symm
        | cons a u' =>
          simp only [List.cons_append, List.nil_append] at huv
          injection huv with ha _
          subst ha
          simp only [List.nil_append, List.cons_append]
          intro hcon
          injection hcon with h1 _
          exact hjq h1)
  refine reducesToZero_congr ⟨AlgElement.zero,
    ⟨((((MultiStepReduction.refl _).step
        (chainStep1 hp hn hjj hjle hii' hB)).trans ph1).step
        (chainStep3 hp hn hjj hjle hjq hB)).trans ph2
      |>.step (chainStep5 hp hn hi (by omega) hii' hsplit hsplit'),
      isNormalForm_of_isZero AlgElement.isZero_zero⟩, AlgElement.isZero_zero⟩ ?_
  intro w
  refine CyclicFarCommLow.oc_spoly_coeff (bokutShiaoRelation i' i j) i j₀ ?_
    (by rw [bokutShiaoRelation_lm hi (by omega), bsWord₁, hsplit]; rfl)
    (bokutShiaoRelation_lc hi (by omega)) (by omega) w
  intro w'
  show (AlgElement.ofTerms [(bsWord₁ i j, (1 : ℝ)), (bsWord₂ i' i j, -1)]).coeff w' = _
  rw [bsWord₁, hsplit, bsWord₂, hsplit']
  rfl

/-- **The family, at the indices the enumeration presents it with.** `jup` names
`j₀ + 1`; the two splits of the descending run come from `descWord_split`, and
`A'` is the piece above `j₀`. -/
theorem resolves (hp : HeckeParams) {i' i j₀' j₀ jup j : Fin n} (hn : 0 < n)
    (hi : i'.val + 1 = i.val) (hjj : j₀'.val + 1 = j₀.val) (hjp : j₀.val + 1 = jup.val)
    (hji : jup.val ≤ i'.val) (hjle : j.val ≤ j₀'.val) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (CyclicFarCommLow.oc (bokutShiaoRelation i' i j) i j₀
        (descWord i' jup ++ ((⟨j₀⟩ : HeckeGen n) :: descWord j₀' j))
        (by rw [bokutShiaoRelation_lm hi (by omega), bsWord₁,
              descWord_split hjp (by omega) (by omega), descWord_cons hjj hjle,
              descWord_cons hi (by omega)]; rfl)
        (by omega)).spoly nf ∧ nf.isZero := by
  refine oc_reduces_to_zero hp hn hi hjj (by omega) hjle ?_ ?_ rfl ?_
  · rw [descWord_split hjp (by omega) (by omega), descWord_cons hjj hjle,
      descWord_cons hi (by omega)]
  · rw [descWord_split hjp (by omega) (by omega), descWord_cons hjj hjle]
  · intro y hy
    have := descWord_index_ge hy
    omega

end CyclicFarCommInner

/-! ## §4x  Bokut–Shiao against the braid word — the first `B × B` sub-family

`B × B` is the last shape, seventeen compositions at `n = 4` with chains of nine
to twenty-five steps. It is not one family: writing `a = i − j₁` and
`b = i − j₂` for the two depths, the engine's chain lengths depend only on
`(a, b)` and split it up as

    (1,1) → 8    §4r, the braid self-overlap
    (a,1) → 9    this section
    (1,2) → 10       (1,3) → 12
    (a,2) → 15       (2,3) → 19       (3,3) → 25

This section is the column `b = 1`, i.e. `j₂ = i − 1`, where the second rule
leads on the braid word `σᵢσᵢ₋₁σᵢ` — six of the seventeen, and the one whose
chain is uniform in `a`.

**The S-polynomial, in the shape that makes the chain visible.** Both rules lead
on a word ending in `σᵢ`, they overlap in that letter, and the ambient word
cancels. With `E = descWord i−1 j₁`, so that `descWord i j₁ = σᵢ :: E`:

    spoly = c₂ · ( σᵢ E σᵢ₋₁ σᵢ σᵢ₋₁  −  σᵢ₋₁ σᵢ E σᵢ₋₁ σᵢ )

`c₂` is the second rule's leading coefficient — `1` for Bokut–Shiao at
`j = i − 1`, `−1` for Yang–Baxter, the two rules §4j puts on that word. The first
rule cannot be Yang–Baxter: `j₁ ≤ i − 2` here, so it leads on a longer word.

**Both terms reduce to `σᵢ₋₂ σᵢ₋₁ σᵢ₋₂ σᵢ E`**, and every step is one of three
rules — Bokut–Shiao at `(i−2, i−1, j₁)`, far-commutation `σᵢσᵢ₋₂`, and the outer
rule itself:

| | term 1 | | term 2 |
|---|---|---|---|
| 1 | `BS(i−2,i−1,j₁)` at `(σᵢ ∣ σᵢσᵢ₋₁)` | 6 | `BS(i−2,i−1,j₁)` at `(σᵢ₋₁σᵢ ∣ σᵢ)` |
| 2 | `σᵢσᵢ₋₂` at `(ε ∣ E σᵢ σᵢ₋₁)` | 7 | `σᵢσᵢ₋₂` at `(σᵢ₋₁ ∣ E σᵢ)` |
| 3 | `BS(i−1,i,j₁)` at `(σᵢ₋₂ ∣ σᵢ₋₁)` | 8 | `BS(i−1,i,j₁)` at `(σᵢ₋₁σᵢ₋₂ ∣ ε)` |
| 4 | `BS(i−2,i−1,j₁)` at `(σᵢ₋₂σᵢ₋₁σᵢ ∣ ε)` | 9 | `BS(i−2,i−1,i−2)` at `(ε ∣ σᵢ E)` |
| 5 | `σᵢσᵢ₋₂` at `(σᵢ₋₂σᵢ₋₁ ∣ E)` | | |

Five steps for the first term, four for the second, nine in all — independent of
`a`, which is why this column is flat where the others grow. The two branches
differ only in their last step: term 1 finishes by commuting `σᵢ` past `σᵢ₋₂`,
term 2 by straightening the braid `σᵢ₋₁σᵢ₋₂σᵢ₋₁`.

**Every intermediate is told apart by its first letter.** The nine stages begin
with `σᵢ`, `σᵢ`, `σᵢ₋₂`, `σᵢ₋₂`, `σᵢ₋₂` and `σᵢ₋₁`, `σᵢ₋₁`, `σᵢ₋₁`, `σᵢ₋₁`
against a passenger beginning with `σᵢ₋₁` and then `σᵢ₋₂` — so no length count
and no word-uniqueness argument is needed anywhere in the section.

`monicStep` is the other thing that keeps this short: every rule the chain
applies is monic, every stage is two terms, and the step is always "rewrite the
first term, carry the second" — so one lemma discharges all nine. -/

/-- **One step of a two-term chain, by a monic two-word rule.** The stage words
are arbitrary and tied to the rule's by equations, so consecutive steps compose
without the decompositions having to agree syntactically. -/
theorem monicStep {n : ℕ} (hn : 0 < n) (hp : HeckeParams)
    (r : ReductionRule (HeckeGen n) ℝ)
    (hr : r ∈ (heckeCompletedRewritingSystem n hn hp).rules)
    {L R : Monomial (HeckeGen n)}
    (hrel : ∀ w, r.relation.coeff w
      = (AlgElement.ofTerms [(L, (1 : ℝ)), (R, -1)]).coeff w)
    (hlm : r.lm (heckeOrder n) = L) (hLR : R ≠ L)
    (L₁ L₂ : List (Monomial (HeckeGen n) × ℝ))
    (a b W W' : Monomial (HeckeGen n)) (c : ℝ) (hc : c ≠ 0)
    (hW : W = a ++ L ++ b) (hW' : W' = a ++ R ++ b)
    (hne : ∀ q ∈ (L₁ ++ L₂).map Prod.fst, q ≠ W) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms (L₁ ++ (W, c) :: L₂))
      (AlgElement.ofTerms (L₁ ++ (W', c) :: L₂)) := by
  have hlc : r.lc (heckeOrder n) = 1 := by
    show r.relation.coeff (r.lm (heckeOrder n)) = 1
    rw [hlm, hrel]
    simp [AlgElement.ofTerms_coeff, hLR]
  have hv : (AlgElement.ofTerms (L₁ ++ (W, c) :: L₂)).coeff
      (a ++ r.lm (heckeOrder n) ++ b) = c := by
    rw [hlm, ← hW]
    exact ofTerms_coeff_mid L₁ L₂ W c hne
  refine ⟨r, hr, a, b, c, ?_, ?_, ?_⟩
  · rw [hv]; exact hc
  · rw [hv, hlc]; ring
  · intro m
    show _ = _ - c * (AlgElement.contextMul a r.relation b).coeff m
    rw [AlgElement.contextMul_coeff_congr a b hrel m,
      AlgElement.contextMul_ofTerms_coeff]
    subst hW
    subst hW'
    simp only [List.map_cons, List.map_nil, AlgElement.ofTerms_coeff,
      List.filter_append, List.filter_cons, List.filter_nil,
      List.map_append, List.sum_append, decide_eq_true_eq]
    split_ifs <;>
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

/-! ### §4ah  The same, for the quadratic rule

`monicStep` above asks the rule to be monic with **two** words, `L − R`, so that
a step is a substitution: one term in, one term out. The quadratic rule
`σ_z² − h·σ_z − 1` has **three**, so a step by it is not a substitution — the
term `(a σ_z² b, c)` becomes the *pair* `(a σ_z b, h·c)` and `(a b, c)`. That is
the whole reason `monicStep` does not reach the corner's two quadratic steps,
and the eight-step chain of §4y writes five of its steps out by hand.

`quadStep` is the missing companion. It is `monicStep`'s statement with the
one-term output replaced by the two-term one, and its proof is the same shape:
the coefficient at the targeted word is read off by `ofTerms_coeff_mid`, and the
`CoeffEq` obligation is a `split_ifs <;> ring` once both sides are unfolded.

**One lemma covers both occurrences.** `hecke_quad_pair_shape.py` measured the
two quadratic steps of the `a ≤ b` regime and found they apply the *same* rule,
`heckeRelation j₁`, after the *same* Yang–Baxter step, differing only in their
contexts — the second has `σ_{i−2}` prepended on the left and lacks a trailing
`σ_i` on the right. Since the contexts here are parameters, that difference
costs nothing: the assembly supplies them and the step lemma never sees it. -/

/-- **One step of a chain, by the quadratic rule.** Unlike `monicStep` the
output has one more term than the input: the quadratic rule has three words, so
the targeted term is replaced by two, with coefficients `c·(q − q⁻¹)` and `c`.

The contexts `a`, `b` and the surrounding terms `L₁`, `L₂` are arbitrary, and
`W` is tied to the rule's leading word by an equation rather than being it on
the nose, so consecutive steps compose without their decompositions having to
agree syntactically — the same reason `monicStep` is stated that way. -/
theorem quadStep {n : ℕ} (hn : 0 < n) (hp : HeckeParams) (z : Fin n)
    (L₁ L₂ : List (Monomial (HeckeGen n) × ℝ))
    (a b W : Monomial (HeckeGen n)) (c : ℝ) (hc : c ≠ 0)
    (hW : W = a ++ [(⟨z⟩ : HeckeGen n), ⟨z⟩] ++ b)
    (hne : ∀ w ∈ (L₁ ++ L₂).map Prod.fst, w ≠ W) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms (L₁ ++ (W, c) :: L₂))
      (AlgElement.ofTerms (L₁ ++ (a ++ [(⟨z⟩ : HeckeGen n)] ++ b,
          c * (hp.q - hp.q⁻¹)) :: (a ++ b, c) :: L₂)) := by
  have hv : (AlgElement.ofTerms (L₁ ++ (W, c) :: L₂)).coeff
      (a ++ (heckeRelation z hp).lm (heckeOrder n) ++ b) = c := by
    rw [heckeRelation_lm, ← hW]
    exact ofTerms_coeff_mid L₁ L₂ W c hne
  refine ⟨heckeRelation z hp, heckeRelation_mem hn hp z, a, b, c, ?_, ?_, ?_⟩
  · rw [hv]; exact hc
  · rw [hv, heckeRelation_lc]; ring
  · intro m
    show _ = _ - c * (AlgElement.contextMul a (heckeRelation z hp).relation b).coeff m
    subst hW
    simp only [heckeRelation, AlgElement.contextMul_ofTerms_coeff,
      List.map_cons, List.map_nil, List.append_nil,
      AlgElement.ofTerms_coeff, List.filter_append,
      List.filter_cons, List.filter_nil, List.map_append, List.sum_append,
      decide_eq_true_eq]
    split_ifs <;>
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

namespace BokutShiaoBraid

variable {n : ℕ}

/-- The composition of `bokutShiaoRelation i' i j₁` with a rule leading on the
braid word `σᵢσᵢ₋₁σᵢ`, overlapping in the trailing `σᵢ`. -/
noncomputable def oc (r₂ : ReductionRule (HeckeGen n) ℝ) {i' i j₁ : Fin n}
    (hi : i'.val + 1 = i.val) (hj : j₁.val ≤ i'.val)
    (hlm₂ : r₂.lm (heckeOrder n) = BraidSelfOverlap.wHi i' i) :
    OverlapComposition (HeckeGen n) ℝ (heckeOrder n) where
  rule₁ := bokutShiaoRelation i' i j₁
  rule₂ := r₂
  left := descWord i j₁
  overlap := [⟨i⟩]
  right := [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
  lm₁_decomp := by rw [bokutShiaoRelation_lm hi hj]; rfl
  lm₂_decomp := hlm₂
  overlap_nonempty := by simp

/-! ### The nine stages

`A₀ … A₅` are the first term as it reduces, `B₀ … B₃` the second; the chain runs
`A₀ → A₅` with `B₀` a passenger, then `B₀ → B₃` with `A₅` a passenger, and `B₃`
lands on `A₅`. -/

/-- Stage words of the first term. -/
def A0 (i' i : Fin n) (E : Monomial (HeckeGen n)) : Monomial (HeckeGen n) :=
  (⟨i⟩ : HeckeGen n) :: (E ++ [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)])

/-- After the first Bokut–Shiao application. -/
def A1 (i'' i' i : Fin n) (E : Monomial (HeckeGen n)) : Monomial (HeckeGen n) :=
  (⟨i⟩ : HeckeGen n) :: ((⟨i''⟩ : HeckeGen n)
    :: (E ++ [(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)]))

/-- After commuting `σᵢ` past `σᵢ₋₂`. -/
def A2 (i'' i' i : Fin n) (E : Monomial (HeckeGen n)) : Monomial (HeckeGen n) :=
  (⟨i''⟩ : HeckeGen n) :: ((⟨i⟩ : HeckeGen n)
    :: (E ++ [(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)]))

/-- After the outer rule. -/
def A3 (i'' i' i : Fin n) (E : Monomial (HeckeGen n)) : Monomial (HeckeGen n) :=
  (⟨i''⟩ : HeckeGen n) :: ((⟨i'⟩ : HeckeGen n) :: ((⟨i⟩ : HeckeGen n)
    :: (E ++ [(⟨i'⟩ : HeckeGen n)])))

/-- After the second Bokut–Shiao application. -/
def A4 (i'' i' i : Fin n) (E : Monomial (HeckeGen n)) : Monomial (HeckeGen n) :=
  (⟨i''⟩ : HeckeGen n) :: ((⟨i'⟩ : HeckeGen n) :: ((⟨i⟩ : HeckeGen n)
    :: ((⟨i''⟩ : HeckeGen n) :: E)))

/-- **The common endpoint of both branches.** -/
def A5 (i'' i' i : Fin n) (E : Monomial (HeckeGen n)) : Monomial (HeckeGen n) :=
  (⟨i''⟩ : HeckeGen n) :: ((⟨i'⟩ : HeckeGen n) :: ((⟨i''⟩ : HeckeGen n)
    :: ((⟨i⟩ : HeckeGen n) :: E)))

/-- Stage words of the second term. -/
def B0 (i' i : Fin n) (E : Monomial (HeckeGen n)) : Monomial (HeckeGen n) :=
  (⟨i'⟩ : HeckeGen n) :: ((⟨i⟩ : HeckeGen n)
    :: (E ++ [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]))

/-- After the first Bokut–Shiao application. -/
def B1 (i'' i' i : Fin n) (E : Monomial (HeckeGen n)) : Monomial (HeckeGen n) :=
  (⟨i'⟩ : HeckeGen n) :: ((⟨i⟩ : HeckeGen n) :: ((⟨i''⟩ : HeckeGen n)
    :: (E ++ [(⟨i⟩ : HeckeGen n)])))

/-- After commuting `σᵢ` past `σᵢ₋₂`. -/
def B2 (i'' i' i : Fin n) (E : Monomial (HeckeGen n)) : Monomial (HeckeGen n) :=
  (⟨i'⟩ : HeckeGen n) :: ((⟨i''⟩ : HeckeGen n) :: ((⟨i⟩ : HeckeGen n)
    :: (E ++ [(⟨i⟩ : HeckeGen n)])))

/-- After the outer rule; one braid straightening from `A₅`. -/
def B3 (i'' i' i : Fin n) (E : Monomial (HeckeGen n)) : Monomial (HeckeGen n) :=
  (⟨i'⟩ : HeckeGen n) :: ((⟨i''⟩ : HeckeGen n) :: ((⟨i'⟩ : HeckeGen n)
    :: ((⟨i⟩ : HeckeGen n) :: E)))

/-- Stage `k` of the chain: the live term, the passenger, and the coefficient. -/
noncomputable def stage (W P : Monomial (HeckeGen n)) (c : ℝ) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(W, c), (P, -c)]

section

variable {i'' i' i j₁ : Fin n} {E : Monomial (HeckeGen n)}

/-- The lower Bokut–Shiao rule, in the two-word form `monicStep` wants. -/
theorem lower_hrel (hi'' : i''.val + 1 = i'.val) (hj : j₁.val ≤ i''.val)
    (hE : descWord i' j₁ = E) (w : Monomial (HeckeGen n)) :
    (bokutShiaoRelation i'' i' j₁).relation.coeff w
      = (AlgElement.ofTerms
          [(E ++ [(⟨i'⟩ : HeckeGen n)], (1 : ℝ)), ((⟨i''⟩ : HeckeGen n) :: E, -1)]).coeff w := by
  show (AlgElement.ofTerms [(bsWord₁ i' j₁, (1 : ℝ)), (bsWord₂ i'' i' j₁, -1)]).coeff w = _
  rw [bsWord₁, hE, bsWord₂, ← hE, descWord_cons hi'' hj]

theorem lower_hlm (hi'' : i''.val + 1 = i'.val) (hj : j₁.val ≤ i''.val)
    (hE : descWord i' j₁ = E) :
    (bokutShiaoRelation i'' i' j₁).lm (heckeOrder n) = E ++ [(⟨i'⟩ : HeckeGen n)] := by
  rw [bokutShiaoRelation_lm hi'' hj, bsWord₁, hE]

/-- The outer Bokut–Shiao rule, in the same form. -/
theorem outer_hrel (hi : i'.val + 1 = i.val) (hj : j₁.val ≤ i'.val)
    (hE : descWord i' j₁ = E) (w : Monomial (HeckeGen n)) :
    (bokutShiaoRelation i' i j₁).relation.coeff w
      = (AlgElement.ofTerms
          [((⟨i⟩ : HeckeGen n) :: (E ++ [(⟨i⟩ : HeckeGen n)]), (1 : ℝ)),
           ((⟨i'⟩ : HeckeGen n) :: ((⟨i⟩ : HeckeGen n) :: E), -1)]).coeff w := by
  show (AlgElement.ofTerms [(bsWord₁ i j₁, (1 : ℝ)), (bsWord₂ i' i j₁, -1)]).coeff w = _
  rw [bsWord₁, descWord_cons hi hj, hE, bsWord₂, hE]
  rfl

theorem outer_hlm (hi : i'.val + 1 = i.val) (hj : j₁.val ≤ i'.val)
    (hE : descWord i' j₁ = E) :
    (bokutShiaoRelation i' i j₁).lm (heckeOrder n)
      = (⟨i⟩ : HeckeGen n) :: (E ++ [(⟨i⟩ : HeckeGen n)]) := by
  rw [bokutShiaoRelation_lm hi hj, bsWord₁, descWord_cons hi hj, hE]
  rfl

/-- Far-commutation between the top generator and the one two below it. -/
theorem far_hrel (i'' i : Fin n) (w : Monomial (HeckeGen n)) :
    (farCommRelation i i'').relation.coeff w
      = (AlgElement.ofTerms
          [([(⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)], (1 : ℝ)),
           ([(⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)], -1)]).coeff w := rfl

/-- The braid rule at the lower level, which is the Bokut–Shiao rule at
`j = i − 2`. -/
theorem braid_hrel (hi'' : i''.val + 1 = i'.val) (w : Monomial (HeckeGen n)) :
    (bokutShiaoRelation i'' i' i'').relation.coeff w
      = (AlgElement.ofTerms
          [([(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)], (1 : ℝ)),
           ([(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)], -1)]).coeff w := by
  show (AlgElement.ofTerms [(bsWord₁ i' i'', (1 : ℝ)), (bsWord₂ i'' i' i'', -1)]).coeff w = _
  rw [bsWord₁_at_pred hi'', bsWord₂_at_pred i'' i']

theorem braid_hlm (hi'' : i''.val + 1 = i'.val) :
    (bokutShiaoRelation i'' i' i'').lm (heckeOrder n)
      = [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)] := by
  rw [bokutShiaoRelation_lm hi'' (le_refl _), bsWord₁_at_pred hi'']

end

/-! ### The chain

Nine applications of `monicStep`. Steps 1–5 move the first term with the second
as passenger (`L₁ = []`), steps 6–9 the other way round (`L₂ = []`); the
list-position-general form of `monicStep` is what lets one lemma do both. -/

section

variable (hp : HeckeParams) {i'' i' i j₁ : Fin n} {E F : Monomial (HeckeGen n)} {c : ℝ}

/-- The three generators in play are pairwise distinct, which is the only
word-distinctness the whole section needs. -/
theorem gen_ne (hi : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val) :
    (⟨i⟩ : HeckeGen n) ≠ ⟨i'⟩ ∧ (⟨i⟩ : HeckeGen n) ≠ ⟨i''⟩
      ∧ (⟨i'⟩ : HeckeGen n) ≠ ⟨i''⟩ := by
  refine ⟨?_, ?_, ?_⟩ <;>
    · intro hcon
      have := congrArg HeckeGen.rank hcon
      simp only [HeckeGen.rank] at this
      omega

theorem chain1 (hn : 0 < n) (hi'' : i''.val + 1 = i'.val) (hj : j₁.val ≤ i''.val)
    (hE : descWord i' j₁ = E) (hEF : E = (⟨i'⟩ : HeckeGen n) :: F)
    (hne : (⟨i'⟩ : HeckeGen n) ≠ ⟨i''⟩) (hni : (⟨i'⟩ : HeckeGen n) ≠ ⟨i⟩)
    (hc : c ≠ 0) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (stage (A0 i' i E) (B0 i' i E) c) (stage (A1 i'' i' i E) (B0 i' i E) c) :=
  monicStep hn hp _ (bokutShiaoRelation_mem hn hp hi'' hj) (lower_hrel hi'' hj hE)
    (lower_hlm hi'' hj hE)
    (by rw [hEF]; intro hcon; injection hcon with h1 _; exact hne h1.symm)
    [] [(B0 i' i E, -c)] [(⟨i⟩ : HeckeGen n)]
    [(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)] _ _ c hc
    (by simp [A0]) (by simp [A1])
    (by
      intro q hq
      simp only [List.nil_append, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hq
      subst hq
      simp only [A0, B0]
      intro hcon
      injection hcon with h1 _
      exact hni h1)

theorem chain2 (hn : 0 < n) (hi'' : i''.val + 1 = i'.val) (hij : i''.val + 1 < i.val)
    (hne : (⟨i'⟩ : HeckeGen n) ≠ ⟨i⟩) (hnc : (⟨i''⟩ : HeckeGen n) ≠ ⟨i⟩) (hc : c ≠ 0) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (stage (A1 i'' i' i E) (B0 i' i E) c) (stage (A2 i'' i' i E) (B0 i' i E) c) :=
  monicStep hn hp _ (farCommRelation_mem hn hp hij) (far_hrel i'' i)
    (farCommRelation_lm i i'' (by omega))
    (by intro hcon; injection hcon with h1 _; exact hnc h1)
    [] [(B0 i' i E, -c)] [] (E ++ [(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)]) _ _ c hc
    (by simp [A1]) (by simp [A2])
    (by
      intro q hq
      simp only [List.nil_append, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hq
      subst hq
      simp only [A1, B0]
      intro hcon
      injection hcon with h1 _
      exact hne h1)

theorem chain3 (hn : 0 < n) (hi : i'.val + 1 = i.val) (hj : j₁.val ≤ i'.val)
    (hE : descWord i' j₁ = E) (hne : (⟨i'⟩ : HeckeGen n) ≠ ⟨i''⟩)
    (hni : (⟨i'⟩ : HeckeGen n) ≠ ⟨i⟩) (hc : c ≠ 0) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (stage (A2 i'' i' i E) (B0 i' i E) c) (stage (A3 i'' i' i E) (B0 i' i E) c) :=
  monicStep hn hp _ (bokutShiaoRelation_mem hn hp hi hj) (outer_hrel hi hj hE)
    (outer_hlm hi hj hE)
    (by intro hcon; injection hcon with h1 _; exact hni h1)
    [] [(B0 i' i E, -c)] [(⟨i''⟩ : HeckeGen n)] [(⟨i'⟩ : HeckeGen n)] _ _ c hc
    (by simp [A2]) (by simp [A3])
    (by
      intro q hq
      simp only [List.nil_append, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hq
      subst hq
      simp only [A2, B0]
      intro hcon
      injection hcon with h1 _
      exact hne h1)

theorem chain4 (hn : 0 < n) (hi'' : i''.val + 1 = i'.val) (hj : j₁.val ≤ i''.val)
    (hE : descWord i' j₁ = E) (hEF : E = (⟨i'⟩ : HeckeGen n) :: F)
    (hne : (⟨i'⟩ : HeckeGen n) ≠ ⟨i''⟩) (hc : c ≠ 0) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (stage (A3 i'' i' i E) (B0 i' i E) c) (stage (A4 i'' i' i E) (B0 i' i E) c) :=
  monicStep hn hp _ (bokutShiaoRelation_mem hn hp hi'' hj) (lower_hrel hi'' hj hE)
    (lower_hlm hi'' hj hE)
    (by rw [hEF]; intro hcon; injection hcon with h1 _; exact hne h1.symm)
    [] [(B0 i' i E, -c)]
    [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] [] _ _ c hc
    (by simp [A3]) (by simp [A4])
    (by
      intro q hq
      simp only [List.nil_append, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hq
      subst hq
      simp only [A3, B0]
      intro hcon
      injection hcon with h1 _
      exact hne h1)

theorem chain5 (hn : 0 < n) (hij : i''.val + 1 < i.val)
    (hne : (⟨i'⟩ : HeckeGen n) ≠ ⟨i''⟩) (hnc : (⟨i''⟩ : HeckeGen n) ≠ ⟨i⟩) (hc : c ≠ 0) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (stage (A4 i'' i' i E) (B0 i' i E) c) (stage (A5 i'' i' i E) (B0 i' i E) c) :=
  monicStep hn hp _ (farCommRelation_mem hn hp hij) (far_hrel i'' i)
    (farCommRelation_lm i i'' (by omega))
    (by intro hcon; injection hcon with h1 _; exact hnc h1)
    [] [(B0 i' i E, -c)] [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)] E _ _ c hc
    (by simp [A4]) (by simp [A5])
    (by
      intro q hq
      simp only [List.nil_append, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hq
      subst hq
      simp only [A4, B0]
      intro hcon
      injection hcon with h1 _
      exact hne h1)

theorem chain6 (hn : 0 < n) (hi'' : i''.val + 1 = i'.val) (hj : j₁.val ≤ i''.val)
    (hE : descWord i' j₁ = E) (hEF : E = (⟨i'⟩ : HeckeGen n) :: F)
    (hne : (⟨i'⟩ : HeckeGen n) ≠ ⟨i''⟩) (hc : c ≠ 0) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (stage (A5 i'' i' i E) (B0 i' i E) c) (stage (A5 i'' i' i E) (B1 i'' i' i E) c) :=
  monicStep hn hp _ (bokutShiaoRelation_mem hn hp hi'' hj) (lower_hrel hi'' hj hE)
    (lower_hlm hi'' hj hE)
    (by rw [hEF]; intro hcon; injection hcon with h1 _; exact hne h1.symm)
    [(A5 i'' i' i E, c)] [] [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
    [(⟨i⟩ : HeckeGen n)] _ _ (-c) (neg_ne_zero.mpr hc)
    (by simp [B0]) (by simp [B1])
    (by
      intro q hq
      simp only [List.append_nil, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hq
      subst hq
      simp only [A5, B0]
      intro hcon
      injection hcon with h1 _
      exact hne h1.symm)

theorem chain7 (hn : 0 < n) (hij : i''.val + 1 < i.val)
    (hne : (⟨i'⟩ : HeckeGen n) ≠ ⟨i''⟩) (hnc : (⟨i''⟩ : HeckeGen n) ≠ ⟨i⟩) (hc : c ≠ 0) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (stage (A5 i'' i' i E) (B1 i'' i' i E) c) (stage (A5 i'' i' i E) (B2 i'' i' i E) c) :=
  monicStep hn hp _ (farCommRelation_mem hn hp hij) (far_hrel i'' i)
    (farCommRelation_lm i i'' (by omega))
    (by intro hcon; injection hcon with h1 _; exact hnc h1)
    [(A5 i'' i' i E, c)] [] [(⟨i'⟩ : HeckeGen n)] (E ++ [(⟨i⟩ : HeckeGen n)]) _ _ (-c)
    (neg_ne_zero.mpr hc)
    (by simp [B1]) (by simp [B2])
    (by
      intro q hq
      simp only [List.append_nil, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hq
      subst hq
      simp only [A5, B1]
      intro hcon
      injection hcon with h1 _
      exact hne h1.symm)

theorem chain8 (hn : 0 < n) (hi : i'.val + 1 = i.val) (hj : j₁.val ≤ i'.val)
    (hE : descWord i' j₁ = E) (hne : (⟨i'⟩ : HeckeGen n) ≠ ⟨i''⟩)
    (hni : (⟨i'⟩ : HeckeGen n) ≠ ⟨i⟩) (hc : c ≠ 0) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (stage (A5 i'' i' i E) (B2 i'' i' i E) c) (stage (A5 i'' i' i E) (B3 i'' i' i E) c) :=
  monicStep hn hp _ (bokutShiaoRelation_mem hn hp hi hj) (outer_hrel hi hj hE)
    (outer_hlm hi hj hE)
    (by intro hcon; injection hcon with h1 _; exact hni h1)
    [(A5 i'' i' i E, c)] [] [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] [] _ _ (-c)
    (neg_ne_zero.mpr hc)
    (by simp [B2]) (by simp [B3])
    (by
      intro q hq
      simp only [List.append_nil, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hq
      subst hq
      simp only [A5, B2]
      intro hcon
      injection hcon with h1 _
      exact hne h1.symm)

theorem chain9 (hn : 0 < n) (hi'' : i''.val + 1 = i'.val)
    (hne : (⟨i'⟩ : HeckeGen n) ≠ ⟨i''⟩) (hc : c ≠ 0) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (stage (A5 i'' i' i E) (B3 i'' i' i E) c) (stage (A5 i'' i' i E) (A5 i'' i' i E) c) :=
  monicStep hn hp _ (bokutShiaoRelation_mem hn hp hi'' (le_refl _)) (braid_hrel hi'')
    (braid_hlm hi'')
    (by intro hcon; injection hcon with h1 _; exact hne h1.symm)
    [(A5 i'' i' i E, c)] [] [] ((⟨i⟩ : HeckeGen n) :: E) _ _ (-c) (neg_ne_zero.mpr hc)
    (by simp [B3]) (by simp [A5])
    (by
      intro q hq
      simp only [List.append_nil, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hq
      subst hq
      simp only [A5, B3]
      intro hcon
      injection hcon with h1 _
      exact hne h1.symm)

end

/-- The chain's endpoint is coefficientwise zero: the same word with opposite
coefficients. -/
theorem stage_self_isZero (W : Monomial (HeckeGen n)) (c : ℝ) :
    (stage W W c).isZero := by
  intro m
  simp only [stage, AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil,
    decide_eq_true_eq]
  split_ifs <;>
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  ring

/-- **The S-polynomial**, in the two-term shape the chain starts from. -/
theorem oc_spoly_coeff (r₂ : ReductionRule (HeckeGen n) ℝ) {i' i j₁ : Fin n}
    {E : Monomial (HeckeGen n)} {c₂ : ℝ}
    (hi : i'.val + 1 = i.val) (hj : j₁.val ≤ i'.val)
    (hlm₂ : r₂.lm (heckeOrder n) = BraidSelfOverlap.wHi i' i)
    (hlc₂ : r₂.lc (heckeOrder n) = c₂)
    (hrel₂ : ∀ w, r₂.relation.coeff w
      = (AlgElement.ofTerms
          [(BraidSelfOverlap.wHi i' i, c₂), (BraidSelfOverlap.wLo i' i, -c₂)]).coeff w)
    (hE : descWord i' j₁ = E) (m : Monomial (HeckeGen n)) :
    (oc r₂ hi hj hlm₂).spoly.coeff m = (stage (A0 i' i E) (B0 i' i E) c₂).coeff m := by
  show r₂.lc (heckeOrder n)
      * (AlgElement.contextMul [] (bokutShiaoRelation i' i j₁).relation
          [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]).coeff m
    - (bokutShiaoRelation i' i j₁).lc (heckeOrder n)
      * (AlgElement.contextMul (descWord i j₁) r₂.relation []).coeff m
    = _
  rw [hlc₂, bokutShiaoRelation_lc hi hj, one_mul,
    AlgElement.contextMul_coeff_congr [] [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
      (outer_hrel hi hj hE) m,
    AlgElement.contextMul_coeff_congr (descWord i j₁) [] hrel₂ m,
    descWord_cons hi hj, hE]
  simp only [stage, A0, B0, BraidSelfOverlap.wHi, BraidSelfOverlap.wLo,
    AlgElement.contextMul_ofTerms_coeff, List.map_cons, List.map_nil, List.nil_append,
    List.append_nil, List.cons_append, List.append_assoc, AlgElement.ofTerms_coeff,
    List.filter_cons, List.filter_nil, decide_eq_true_eq]
  split_ifs <;>
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

/-- **Nine steps, to zero.** -/
theorem oc_reduces_to_zero (hp : HeckeParams) (r₂ : ReductionRule (HeckeGen n) ℝ)
    {i'' i' i j₁ : Fin n} {c₂ : ℝ} (hn : 0 < n)
    (hi : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val) (hj : j₁.val ≤ i''.val)
    (hlm₂ : r₂.lm (heckeOrder n) = BraidSelfOverlap.wHi i' i)
    (hlc₂ : r₂.lc (heckeOrder n) = c₂)
    (hrel₂ : ∀ w, r₂.relation.coeff w
      = (AlgElement.ofTerms
          [(BraidSelfOverlap.wHi i' i, c₂), (BraidSelfOverlap.wLo i' i, -c₂)]).coeff w)
    (hc₂ : c₂ ≠ 0) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (oc r₂ (j₁ := j₁) hi (by omega) hlm₂).spoly nf ∧ nf.isZero := by
  obtain ⟨hii', hii'', hi'i''⟩ := gen_ne (i := i) (i' := i') (i'' := i'') hi hi''
  have hE : descWord i' j₁ = descWord i' j₁ := rfl
  have hEF : descWord i' j₁ = (⟨i'⟩ : HeckeGen n) :: descWord i'' j₁ :=
    descWord_cons hi'' hj
  have hij : i''.val + 1 < i.val := by omega
  have hj' : j₁.val ≤ i'.val := by omega
  refine reducesToZero_congr ⟨stage (A5 i'' i' i (descWord i' j₁))
      (A5 i'' i' i (descWord i' j₁)) c₂,
    ⟨(MultiStepReduction.refl _)
      |>.step (chain1 hp hn hi'' hj hE hEF hi'i'' hii'.symm hc₂)
      |>.step (chain2 hp hn hi'' hij hii'.symm hii''.symm hc₂)
      |>.step (chain3 hp hn hi hj' hE hi'i'' hii'.symm hc₂)
      |>.step (chain4 hp hn hi'' hj hE hEF hi'i'' hc₂)
      |>.step (chain5 hp hn hij hi'i'' hii''.symm hc₂)
      |>.step (chain6 hp hn hi'' hj hE hEF hi'i'' hc₂)
      |>.step (chain7 hp hn hij hi'i'' hii''.symm hc₂)
      |>.step (chain8 hp hn hi hj' hE hi'i'' hii'.symm hc₂)
      |>.step (chain9 hp hn hi'' hi'i'' hc₂),
      isNormalForm_of_isZero (stage_self_isZero _ _)⟩, stage_self_isZero _ _⟩ ?_
  intro m
  exact oc_spoly_coeff r₂ hi hj' hlm₂ hlc₂ hrel₂ hE m

/-! ### The two instances

`wHi i' i` carries both `yangBaxterRelation i' i` and `bokutShiaoRelation i' i i'`
(§4j), so the composition exists with either as `rule₂` — the six `n = 4` members
of this family. `rule₁` cannot double: `j₁ ≤ i − 2` puts its leading monomial
strictly longer than the braid word. -/

/-- **Against Yang–Baxter.** -/
theorem yangBaxter_resolves (hp : HeckeParams) {i'' i' i j₁ : Fin n} (hn : 0 < n)
    (hi : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val) (hj : j₁.val ≤ i''.val) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (oc (yangBaxterRelation i' i) (j₁ := j₁) hi (by omega)
        (BraidSelfOverlap.yb_hlm i' i hi)).spoly nf ∧ nf.isZero :=
  oc_reduces_to_zero hp (yangBaxterRelation i' i) hn hi hi'' hj
    (BraidSelfOverlap.yb_hlm i' i hi) (DegenerateYbBs.yangBaxter_lc hi)
    (BraidSelfOverlap.yb_hrel i' i hi) (by norm_num)

/-- **Against Bokut–Shiao at `j = i − 1`.** -/
theorem bokutShiao_resolves (hp : HeckeParams) {i'' i' i j₁ : Fin n} (hn : 0 < n)
    (hi : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val) (hj : j₁.val ≤ i''.val) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (oc (bokutShiaoRelation i' i i') (j₁ := j₁) hi (by omega)
        (BraidSelfOverlap.bs_hlm i' i hi)).spoly nf ∧ nf.isZero :=
  oc_reduces_to_zero hp (bokutShiaoRelation i' i i') hn hi hi'' hj
    (BraidSelfOverlap.bs_hlm i' i hi) (bokutShiaoRelation_lc hi (le_refl _))
    (BraidSelfOverlap.bs_hrel i' i hi) one_ne_zero

end BokutShiaoBraid

/-! ## §4y  Preparation for the `a = 1` row of `B × B`: transport at any position

`farComm_transport` (§4t) moves a generator rightwards but only in an element
whose other term is the transport's own destination; `farComm_transport_snd` /
`_fst` (§4u) add a single bystander. The `a = 1` row of `B × B` needs it with
*two* bystanders and `h`-weighted coefficients, so here is the rightward
transport in the same `L₁ ++ (·) :: L₂` form `farComm_transport_left` (§4v) and
`monicStep` (§4x) already use — the moving term at an arbitrary position of the
term list, everything else carried untouched.

With this, all four transports in the file are instances of two lemmas
(`farComm_transport_left`, `farComm_transport_right`) at arbitrary list
positions, and the earlier special cases are only kept because they are already
used. -/

/-- **Far-commutation transport, rightwards, at any list position.** The mirror
of `farComm_transport_left_sources`: there a generator below the block moves
left, here a generator above it moves right. The induction recurses on the head
of `w` and prepends its step, the opposite end from the leftward version.

As on the left, the collision hypothesis enumerates the intermediate words by
splitting `w`, and one of those splits names the transport's own *final* word,
which the proof never needs. **On this side that split is `v = []`, not
`u = []`** — the two ends swap with the direction of travel, since here the
moving letter starts at the left of `w` and finishes at its right. Concretely
`hcol` is used at `u = []` with `v = y :: w` for the single step, which is
non-empty, and the recursion passes `v` through untouched.

The distinction matters because the bystanding term of the corner chain *is*
the transport's final word, so the unrestricted hypothesis is false exactly
where the transport is needed — the same trap §4v hit on the left, and it would
be hit again here by mirroring the wrong end. `farComm_transport_right` below is
this with the stronger hypothesis, kept because §4y's callers already supply
it. -/
theorem farComm_transport_right_sources {n : ℕ} (hn : 0 < n) (hp : HeckeParams)
    (x : Fin n)
    (c : ℝ) (hc : c ≠ 0) (L₁ L₂ : List (Monomial (HeckeGen n) × ℝ)) :
    ∀ (w a b : Monomial (HeckeGen n)), (∀ y ∈ w, y.index.val + 1 < x.val) →
      (∀ u v : Monomial (HeckeGen n), u ++ v = w → v ≠ [] →
          ∀ r ∈ (L₁ ++ L₂).map Prod.fst,
            r ≠ a ++ (u ++ ((⟨x⟩ : HeckeGen n) :: (v ++ b)))) →
      MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
        (AlgElement.ofTerms
          (L₁ ++ (a ++ ((⟨x⟩ : HeckeGen n) :: (w ++ b)), c) :: L₂))
        (AlgElement.ofTerms
          (L₁ ++ (a ++ (w ++ ((⟨x⟩ : HeckeGen n) :: b)), c) :: L₂)) := by
  intro w
  induction w with
  | nil => intro a b _ _; exact MultiStepReduction.refl _
  | cons y w ih =>
    intro a b hw hcol
    obtain ⟨yi⟩ := y
    have hy : yi.val + 1 < x.val := hw _ (by simp)
    have hyx : (⟨yi⟩ : HeckeGen n) ≠ ⟨x⟩ := by
      intro hcon
      have := congrArg HeckeGen.rank hcon
      simp only [HeckeGen.rank] at this
      omega
    have key := ih (a ++ [(⟨yi⟩ : HeckeGen n)]) b (fun t ht => hw t (by simp [ht]))
      (fun u v huv hv => by
        have := hcol ((⟨yi⟩ : HeckeGen n) :: u) v (by rw [List.cons_append, huv]) hv
        simpa only [List.append_assoc, List.singleton_append, List.cons_append, List.nil_append] using this)
    simp only [List.append_assoc, List.singleton_append] at key
    show MultiStepReduction _ _ (AlgElement.ofTerms
      (L₁ ++ (a ++ ((⟨x⟩ : HeckeGen n) :: ((⟨yi⟩ : HeckeGen n) :: (w ++ b))), c) :: L₂)) _
    refine MultiStepReduction.head ?_ key
    have hv : (AlgElement.ofTerms
        (L₁ ++ (a ++ ((⟨x⟩ : HeckeGen n) :: ((⟨yi⟩ : HeckeGen n) :: (w ++ b))), c) :: L₂)).coeff
        (a ++ (farCommRelation x yi).lm (heckeOrder n) ++ (w ++ b)) = c := by
      rw [farCommRelation_lm x yi (by omega),
        show (a ++ [(⟨x⟩ : HeckeGen n), (⟨yi⟩ : HeckeGen n)] ++ (w ++ b))
          = a ++ ((⟨x⟩ : HeckeGen n) :: ((⟨yi⟩ : HeckeGen n) :: (w ++ b))) by simp]
      refine ofTerms_coeff_mid L₁ L₂ _ c (fun r hr => ?_)
      have := hcol [] ((⟨yi⟩ : HeckeGen n) :: w) rfl (by simp) r hr
      simpa only [List.nil_append, List.cons_append] using this
    refine ⟨farCommRelation x yi, farCommRelation_mem hn hp hy, a, w ++ b, c, ?_, ?_, ?_⟩
    · rw [hv]; exact hc
    · rw [hv, farCommRelation_lc x yi (by omega)]; ring
    · intro m
      show _ = _ - c
        * (AlgElement.contextMul a (farCommRelation x yi).relation (w ++ b)).coeff m
      simp only [farCommRelation, AlgElement.contextMul_ofTerms_coeff, List.map_cons,
        List.map_nil, List.cons_append, List.nil_append, List.append_assoc,
        AlgElement.ofTerms_coeff, List.filter_append, List.filter_cons, List.filter_nil,
        List.map_append, List.sum_append, decide_eq_true_eq]
      split_ifs <;>
        simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

/-- The rightward transport with the unrestricted collision hypothesis — every
split of `w`, including the one naming the final word. Weaker than
`farComm_transport_right_sources` and kept for §4y's callers, exactly as
`farComm_transport_left` is kept for §4v's. -/
theorem farComm_transport_right {n : ℕ} (hn : 0 < n) (hp : HeckeParams) (x : Fin n)
    (c : ℝ) (hc : c ≠ 0) (L₁ L₂ : List (Monomial (HeckeGen n) × ℝ)) :
    ∀ (w a b : Monomial (HeckeGen n)), (∀ y ∈ w, y.index.val + 1 < x.val) →
      (∀ u v : Monomial (HeckeGen n), u ++ v = w →
          ∀ r ∈ (L₁ ++ L₂).map Prod.fst,
            r ≠ a ++ (u ++ ((⟨x⟩ : HeckeGen n) :: (v ++ b)))) →
      MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
        (AlgElement.ofTerms
          (L₁ ++ (a ++ ((⟨x⟩ : HeckeGen n) :: (w ++ b)), c) :: L₂))
        (AlgElement.ofTerms
          (L₁ ++ (a ++ (w ++ ((⟨x⟩ : HeckeGen n) :: b)), c) :: L₂)) :=
  fun w a b hw hcol =>
    farComm_transport_right_sources hn hp x c hc L₁ L₂ w a b hw
      (fun u v huv _ => hcol u v huv)

/-! ### §4ai  A whole block transported past a run

The `a ≤ b` regime's blocks are `a` levels (or `a − 1` on the diagonal), each
one letter transported rightwards past a run of far-commutations, and
`hecke_block_transport_shape.py` measures the level lengths as
`min(b−a−1+k, b−a+2)` off the diagonal and `min(k, 2)` on it. The consequence
worth acting on is that the number of *short* levels is **fixed** — two, or one
on the diagonal — so every remaining level passes the *same* run
`descWord (j₁+1) j₂`. The block is therefore a fixed prologue followed by a
uniform loop, not a nested loop with a growing inner run.

`blockTransportRight` is that uniform part, and stating it needs no reference to
the block at all: it is "carry a whole word `X` rightwards past a whole word
`W`", by induction peeling `X` from its right end. Each peel is one
`farComm_transport_right_sources`, and the letter just moved joins `B`, which is
exactly the transition the measurement shows between consecutive levels.

**The parked-term hypothesis is `loopTwoGen`'s, and for the same reason.**
Enumerating the intermediate words here would mean splitting `X` *and* `W`
simultaneously, which is unusable in practice. But every word any step of this
induction rewrites has the form `A ++ z` — the accumulator only ever grows to
the right of `A` — so the single hypothesis "no parked term begins with `A`"
discharges every collision obligation at once. In the corner it holds because
the two terms start with different letters. -/

/-- **A whole block carried rightwards past a run, with the source-only
collision hypothesis.** `X` and `W` swap, provided every letter of `X` is at
least two above every letter of `W`, inside any context and at any position of
the term list.

The induction peels `X` from the **right**: its last letter transports across
`W` first and then joins `B`, so the recursion re-enters with `X` one shorter
and `B` one longer. Peeling from the left would not compose — the head of `X`
is separated from `W` by the rest of `X`, so no single transport applies.

`hpark` below — no other term extends `A` — is *sufficient* but not necessary,
and `hecke_prefix_head_separation.py` measures where the difference bites: at
`2a` steps of the corner's closing phase no choice of left context satisfies
`hpark`, while **every source in the chain is unique**, so the precise condition
holds throughout.

What the transport actually needs is that no other term equal a word it
*rewrites*. Peeling `X` from the right, those are exactly

    A ++ P ++ u ++ (x :: (v ++ (S ++ B)))    for  P ++ (x :: S) = X,
                                                   u ++ v = W,  v ≠ []

— one per letter of `X` and per interior split of `W`. The `v ≠ []` exclusion is
`farComm_transport_right_sources`'s own (§4ah): it drops the split naming each
transport's final word, which is produced and never rewritten. This lemma
threads that family through the recursion instead of over-approximating it. -/
theorem blockTransportRightSources {n : ℕ} (hn : 0 < n) (hp : HeckeParams)
    (c : ℝ) (hc : c ≠ 0) (L₁ L₂ : List (Monomial (HeckeGen n) × ℝ))
    (A W : Monomial (HeckeGen n)) :
    ∀ (X B : Monomial (HeckeGen n)),
      (∀ x ∈ X, ∀ y ∈ W, y.index.val + 1 < x.index.val) →
      (∀ (P S u v : Monomial (HeckeGen n)) (x : HeckeGen n),
          P ++ (x :: S) = X → u ++ v = W → v ≠ [] →
          ∀ r ∈ (L₁ ++ L₂).map Prod.fst,
            r ≠ A ++ (P ++ (u ++ (x :: (v ++ (S ++ B)))))) →
      MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
        (AlgElement.ofTerms (L₁ ++ (A ++ (X ++ (W ++ B)), c) :: L₂))
        (AlgElement.ofTerms (L₁ ++ (A ++ (W ++ (X ++ B)), c) :: L₂)) := by
  intro X
  induction X using List.reverseRecOn with
  | nil =>
      intro B _ _
      simp only [List.nil_append]
      exact MultiStepReduction.refl _
  | append_singleton X' xg ih =>
      intro B hfar hcol
      obtain ⟨xi⟩ := xg
      have hstep := farComm_transport_right_sources hn hp xi c hc L₁ L₂ W (A ++ X') B
        (fun y hy => hfar ⟨xi⟩ (by simp) y hy)
        (fun u v huv hv r hr => by
          have := hcol X' [] u v ⟨xi⟩ (by simp) huv hv r hr
          simpa only [List.append_assoc, List.nil_append] using this)
      have hrec := ih ((⟨xi⟩ : HeckeGen n) :: B)
        (fun x hx => hfar x (List.mem_append_left _ hx))
        (fun P S u v x hPS huv hv r hr => by
          have := hcol P (S ++ [(⟨xi⟩ : HeckeGen n)]) u v x
            (by rw [← hPS]; simp) huv hv r hr
          simpa only [List.append_assoc, List.cons_append,
            List.singleton_append, List.nil_append] using this)
      simp only [List.append_assoc, List.cons_append] at hstep hrec ⊢
      exact MultiStepReduction.trans hstep hrec

/-- The block transport with the unrestricted hypothesis — `hpark` supplies
every case of the source family at once. Kept because §4aj's callers already
supply it, exactly as `farComm_transport_right` is kept for §4y's. -/
theorem blockTransportRight {n : ℕ} (hn : 0 < n) (hp : HeckeParams)
    (c : ℝ) (hc : c ≠ 0) (L₁ L₂ : List (Monomial (HeckeGen n) × ℝ))
    (A : Monomial (HeckeGen n))
    (hpark : ∀ r ∈ (L₁ ++ L₂).map Prod.fst, ∀ z : Monomial (HeckeGen n), r ≠ A ++ z)
    (W : Monomial (HeckeGen n)) :
    ∀ (X B : Monomial (HeckeGen n)),
      (∀ x ∈ X, ∀ y ∈ W, y.index.val + 1 < x.index.val) →
      MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
        (AlgElement.ofTerms (L₁ ++ (A ++ (X ++ (W ++ B)), c) :: L₂))
        (AlgElement.ofTerms (L₁ ++ (A ++ (W ++ (X ++ B)), c) :: L₂)) :=
  fun X B hfar =>
    blockTransportRightSources hn hp c hc L₁ L₂ A W X B hfar
      (fun _ _ _ _ _ _ _ _ r hr => hpark r hr _)

/-! ### §4aj  The whole block, in three steps

With `blockTransportRight` in hand the block closes. The per-level blueprint —
measured over 102 levels in `hecke_block_transport_shape.py`, uniform on and off
the diagonal — says the level with high letter `σ_h` passes
`descWord (min(h−2, j₁+1)) j₂` and carries `descWord (h−1) (j₁+1) ++ [σ_i]` on
its right. Only two levels sit below the cap, so the block is

    h = j₁+1   one transport across `descWord (j₁−1) j₂`
    h = j₁+2   one transport across `descWord j₁ j₂`
    h ≥ j₁+3   one `blockTransportRight`, `X = descWord i (j₁+3)`

and the two short levels need no lemma of their own — they are
`farComm_transport_right_sources` applications, with the blueprint supplying
their arguments.

**What makes the three compose is the left contexts, and they are forced.**
Writing `A` for the block transport's context, the earlier steps must run at

    A₂ = A ++ descWord i (j₁+3) ++ [σ_{j₁+1}]
    A₁ = A₂ ++ [σ_{j₁+2}, σ_{j₁}]

and then each step's target is the next one's source *on the nose*, because
`descWord j₁ j₂ = σ_{j₁} :: descWord (j₁−1) j₂` and
`descWord (j₁+1) j₂ = σ_{j₁+1} :: descWord j₁ j₂` peel exactly the letters the
contexts carry. Those two `descWord_cons` peelings and
`descWord (j₁+2) (j₁+1) = [σ_{j₁+2}, σ_{j₁+1}]` are the whole of the gluing.

**No bound relating `j₁+3` to `i` is needed.** The obvious hypothesis
`j₁+3 ≤ i` is *not* required and is not taken: if it fails, `descWord i (j₁+3)`
is empty and the middle step is vacuous, which is exactly the degenerate
short-block case. Stating it would have narrowed the lemma for nothing.

**Two corrections to the first version of this section, both about scope.**

*The diagonal was excluded.* `blockPass` originally carried
`hj₂ : j₂ ≤ j₁ − 1`, and `b = a` means `j₂ = j₁`, so it could not be
instantiated there at all — yet `a ≤ b` includes the diagonal, and the diagonal
block is real (`a − 1` levels rather than `a`, starting one level higher). The
first level is simply absent there, so the fix is to name the rest:
`blockPassFromTwo` asks only `j₂ ≤ j₁` and covers the diagonal, with
`blockPass` = one leading transport + it.

*The trailing word was hardcoded.* Both versions ended `… ++ [σ_i]`. That is
right for the top-level block, but the *same* block shape occurs inside the
prefix as `small(a)`, where what sits to the right is `descWord j₁ j₂` instead.
Measured over 131 levels, top-level and `small(a)` obey one blueprint,

    W = descWord (min(h−2, j₁+1)) j_eff        B = descWord (h−1) (j₁+1) ++ T

differing only in `j_eff` and the tail `T`. Making `T` a parameter is what lets
one lemma serve both — and `small(a)` is where the prefix's own
`block · two steps · block` self-similarity stops being an observation and
becomes literal reuse. -/

/-- **The block from its second level on, with the source-only collision
hypothesis.** Two families, one per underlying transport: the `σ_jpp` step
across `descWord j₁ j₂`, and the block carried across `descWord jp j₂`. See
`blockTransportRightSources` (§4ai) for why `hpark` is stronger than needed. -/
theorem blockPassFromTwoSources {n : ℕ} (hn : 0 < n) (hp : HeckeParams)
    {i j₂ j₁ jp jpp jppp : Fin n}
    (hjp : j₁.val + 1 = jp.val) (hjpp : jp.val + 1 = jpp.val)
    (hjppp : jpp.val + 1 = jppp.val)
    (hj₂ : j₂.val ≤ j₁.val)
    (c : ℝ) (hc : c ≠ 0) (L₁ L₂ : List (Monomial (HeckeGen n) × ℝ))
    (A T : Monomial (HeckeGen n))
    (hcol₁ : ∀ u v : Monomial (HeckeGen n), u ++ v = descWord j₁ j₂ → v ≠ [] →
      ∀ r ∈ (L₁ ++ L₂).map Prod.fst,
        r ≠ A ++ (descWord i jppp ++ ([(⟨jp⟩ : HeckeGen n)] ++
          (u ++ ((⟨jpp⟩ : HeckeGen n) :: (v ++ ([(⟨jp⟩ : HeckeGen n)] ++ T)))))))
    (hcol₂ : ∀ (P S u v : Monomial (HeckeGen n)) (x : HeckeGen n),
      P ++ (x :: S) = descWord i jppp → u ++ v = descWord jp j₂ → v ≠ [] →
      ∀ r ∈ (L₁ ++ L₂).map Prod.fst,
        r ≠ A ++ (P ++ (u ++ (x :: (v ++ (S ++ (descWord jpp jp ++ T))))))) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms (L₁ ++
        (A ++ (descWord i jppp ++ ([(⟨jp⟩ : HeckeGen n)] ++
          ((⟨jpp⟩ : HeckeGen n) :: (descWord j₁ j₂ ++ ([(⟨jp⟩ : HeckeGen n)] ++ T))))), c)
          :: L₂))
      (AlgElement.ofTerms (L₁ ++
        (A ++ (descWord jp j₂ ++ (descWord i jppp ++ (descWord jpp jp ++ T))), c) :: L₂)) := by
  have hd2 : descWord jp j₂ = (⟨jp⟩ : HeckeGen n) :: descWord j₁ j₂ :=
    descWord_cons hjp hj₂
  have hd3 : descWord jpp jp = [(⟨jpp⟩ : HeckeGen n), ⟨jp⟩] := by
    rw [descWord_cons hjpp (le_refl _), descWord_self]
  have s2 := farComm_transport_right_sources hn hp jpp c hc L₁ L₂
    (descWord j₁ j₂)
    (A ++ (descWord i jppp ++ [(⟨jp⟩ : HeckeGen n)]))
    ([(⟨jp⟩ : HeckeGen n)] ++ T)
    (fun y hy => by have := descWord_index_le hy; omega)
    (fun u v huv hv r hr => by
      have := hcol₁ u v huv hv r hr
      simpa only [List.append_assoc] using this)
  have s3 := blockTransportRightSources hn hp c hc L₁ L₂ A (descWord jp j₂)
    (descWord i jppp) (descWord jpp jp ++ T)
    (fun x hx y hy => by
      have hx' := descWord_index_ge hx
      have hy' := descWord_index_le hy
      omega)
    hcol₂
  rw [hd2, hd3] at s3 ⊢
  simp only [List.append_assoc, List.cons_append, List.nil_append] at s2 s3 ⊢
  exact MultiStepReduction.trans s2 s3

/-- **The block from its second level on.** The two levels below the cap are
`h = j₁+1` and `h = j₁+2`; this covers the second and everything above it, which
is all of the block when the first level is absent.

It asks only `j₂ ≤ j₁`, **not** `j₂ < j₁`, and that is the point: at `b = a` the
two coincide, so a lemma demanding the strict inequality cannot be instantiated
on the diagonal at all. The trailing word `T` is a parameter for the same
reason — see §4aj. -/
theorem blockPassFromTwo {n : ℕ} (hn : 0 < n) (hp : HeckeParams)
    {i j₂ j₁ jp jpp jppp : Fin n}
    (hjp : j₁.val + 1 = jp.val) (hjpp : jp.val + 1 = jpp.val)
    (hjppp : jpp.val + 1 = jppp.val)
    (hj₂ : j₂.val ≤ j₁.val)
    (c : ℝ) (hc : c ≠ 0) (L₁ L₂ : List (Monomial (HeckeGen n) × ℝ))
    (A T : Monomial (HeckeGen n))
    (hpark : ∀ r ∈ (L₁ ++ L₂).map Prod.fst, ∀ z : Monomial (HeckeGen n), r ≠ A ++ z) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms (L₁ ++
        (A ++ (descWord i jppp ++ ([(⟨jp⟩ : HeckeGen n)] ++
          ((⟨jpp⟩ : HeckeGen n) :: (descWord j₁ j₂ ++ ([(⟨jp⟩ : HeckeGen n)] ++ T))))), c)
          :: L₂))
      (AlgElement.ofTerms (L₁ ++
        (A ++ (descWord jp j₂ ++ (descWord i jppp ++ (descWord jpp jp ++ T))), c) :: L₂)) :=
  blockPassFromTwoSources hn hp hjp hjpp hjppp hj₂ c hc L₁ L₂ A T
    (fun _ _ _ _ r hr => hpark r hr _)
    (fun _ _ _ _ _ _ _ _ r hr => hpark r hr _)

/-- **The block off the diagonal, with the source-only collision hypothesis.**
Three families: the leading `σ_jp` transport across `descWord jm j₂`, plus the
two `blockPassFromTwoSources` asks. -/
theorem blockPassSources {n : ℕ} (hn : 0 < n) (hp : HeckeParams)
    {i j₂ jm j₁ jp jpp jppp : Fin n}
    (hjm : jm.val + 1 = j₁.val) (hjp : j₁.val + 1 = jp.val)
    (hjpp : jp.val + 1 = jpp.val) (hjppp : jpp.val + 1 = jppp.val)
    (hj₂ : j₂.val ≤ jm.val)
    (c : ℝ) (hc : c ≠ 0) (L₁ L₂ : List (Monomial (HeckeGen n) × ℝ))
    (A T : Monomial (HeckeGen n))
    (hcol₀ : ∀ u v : Monomial (HeckeGen n), u ++ v = descWord jm j₂ → v ≠ [] →
      ∀ r ∈ (L₁ ++ L₂).map Prod.fst,
        r ≠ A ++ (descWord i jppp ++ ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩, ⟨j₁⟩] ++
          (u ++ ((⟨jp⟩ : HeckeGen n) :: (v ++ T))))))
    (hcol₁ : ∀ u v : Monomial (HeckeGen n), u ++ v = descWord j₁ j₂ → v ≠ [] →
      ∀ r ∈ (L₁ ++ L₂).map Prod.fst,
        r ≠ A ++ (descWord i jppp ++ ([(⟨jp⟩ : HeckeGen n)] ++
          (u ++ ((⟨jpp⟩ : HeckeGen n) :: (v ++ ([(⟨jp⟩ : HeckeGen n)] ++ T)))))))
    (hcol₂ : ∀ (P S u v : Monomial (HeckeGen n)) (x : HeckeGen n),
      P ++ (x :: S) = descWord i jppp → u ++ v = descWord jp j₂ → v ≠ [] →
      ∀ r ∈ (L₁ ++ L₂).map Prod.fst,
        r ≠ A ++ (P ++ (u ++ (x :: (v ++ (S ++ (descWord jpp jp ++ T))))))) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms (L₁ ++
        (A ++ (descWord i jppp ++ ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩, ⟨j₁⟩] ++
          ((⟨jp⟩ : HeckeGen n) :: (descWord jm j₂ ++ T)))), c) :: L₂))
      (AlgElement.ofTerms (L₁ ++
        (A ++ (descWord jp j₂ ++ (descWord i jppp ++ (descWord jpp jp ++ T))), c) :: L₂)) := by
  have hd1 : descWord j₁ j₂ = (⟨j₁⟩ : HeckeGen n) :: descWord jm j₂ :=
    descWord_cons hjm hj₂
  have s1 := farComm_transport_right_sources hn hp jp c hc L₁ L₂
    (descWord jm j₂)
    (A ++ (descWord i jppp ++ [(⟨jp⟩ : HeckeGen n), ⟨jpp⟩, ⟨j₁⟩])) T
    (fun y hy => by have := descWord_index_le hy; omega)
    (fun u v huv hv r hr => by
      have := hcol₀ u v huv hv r hr
      simpa only [List.append_assoc] using this)
  have hj₂' : j₂.val ≤ j₁.val := by omega
  have s23 := blockPassFromTwoSources (i := i) (j₂ := j₂) (j₁ := j₁) (jp := jp)
    (jpp := jpp) (jppp := jppp) hn hp hjp hjpp hjppp hj₂' c hc L₁ L₂ A T
    hcol₁ hcol₂
  rw [hd1] at s23
  simp only [List.append_assoc, List.cons_append, List.nil_append] at s1 s23 ⊢
  exact MultiStepReduction.trans s1 s23

/-- **The block, at general depth, off the diagonal.** One pass of the `a ≤ b`
regime's far-commutation block when `j₂ < j₁`: the first level below the cap,
then `blockPassFromTwo` for the rest.

The left context `A` and the trailing word `T` are both arbitrary — the block
never has to know what the prefix left on either side of it. -/
theorem blockPass {n : ℕ} (hn : 0 < n) (hp : HeckeParams)
    {i j₂ jm j₁ jp jpp jppp : Fin n}
    (hjm : jm.val + 1 = j₁.val) (hjp : j₁.val + 1 = jp.val)
    (hjpp : jp.val + 1 = jpp.val) (hjppp : jpp.val + 1 = jppp.val)
    (hj₂ : j₂.val ≤ jm.val)
    (c : ℝ) (hc : c ≠ 0) (L₁ L₂ : List (Monomial (HeckeGen n) × ℝ))
    (A T : Monomial (HeckeGen n))
    (hpark : ∀ r ∈ (L₁ ++ L₂).map Prod.fst, ∀ z : Monomial (HeckeGen n), r ≠ A ++ z) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms (L₁ ++
        (A ++ (descWord i jppp ++ ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩, ⟨j₁⟩] ++
          ((⟨jp⟩ : HeckeGen n) :: (descWord jm j₂ ++ T)))), c) :: L₂))
      (AlgElement.ofTerms (L₁ ++
        (A ++ (descWord jp j₂ ++ (descWord i jppp ++ (descWord jpp jp ++ T))), c) :: L₂)) :=
  blockPassSources hn hp hjm hjp hjpp hjppp hj₂ c hc L₁ L₂ A T
    (fun _ _ _ _ r hr => hpark r hr _)
    (fun _ _ _ _ r hr => hpark r hr _)
    (fun _ _ _ _ _ _ _ _ r hr => hpark r hr _)

/-! ### §4al  The quadratic pair, at general depth

The prefix uses the quadratic rule exactly twice, and each time the step before
it is a Yang–Baxter. `hecke_quad_pair_shape.py` measured both occurrences and
they differ only in their surrounding words, so one lemma covers them — but the
mechanism is worth stating, because it is what makes the pair a *pair* rather
than two unrelated steps:

    L ++ [σ_{j₁+1}, σ_{j₁}, σ_{j₁+1}] ++ (σ_{j₁} :: R)
      Y →   L ++ [σ_{j₁}, σ_{j₁+1}] ++ [σ_{j₁}, σ_{j₁}] ++ R
      Q →   (L ++ [σ_{j₁}, σ_{j₁+1}, σ_{j₁}] ++ R,  c·h)
            (L ++ [σ_{j₁}, σ_{j₁+1}] ++ R,          c)

The Yang–Baxter step ends by emitting a `σ_{j₁}`, and `R` already *begins* with
one. The two land adjacent, and that is the quadratic redex. Neither step
creates it alone.

**The Yang–Baxter step does not go through `yangBaxterRelation`.** That rule
carries `−1` at its own leading word, so it is not monic and `monicStep` cannot
take it. The route is `bokutShiaoRelation j₁ (j₁+1) j₁`, which is the same
relation at `j = i − 1` (§4j) but monic and with the leading word the right way
round — `braid_hrel` / `braid_hlm` are exactly that repackaging. -/

/-- **The Yang–Baxter step and the quadratic step it sets up.** One term in, two
out, with the `h`-weighted one first. `L` and `R` are arbitrary: the pair occurs
twice in the prefix and the two occurrences differ only in them. -/
theorem quadPair {n : ℕ} (hn : 0 < n) (hp : HeckeParams)
    {j₁ jp : Fin n} (hjp : j₁.val + 1 = jp.val)
    (c : ℝ) (hc : c ≠ 0) (L₁ L₂ : List (Monomial (HeckeGen n) × ℝ))
    (L R : Monomial (HeckeGen n))
    (hpark : ∀ r ∈ (L₁ ++ L₂).map Prod.fst, ∀ z : Monomial (HeckeGen n), r ≠ L ++ z) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms (L₁ ++
        (L ++ ([(⟨jp⟩ : HeckeGen n), ⟨j₁⟩, ⟨jp⟩] ++ ((⟨j₁⟩ : HeckeGen n) :: R)), c) :: L₂))
      (AlgElement.ofTerms (L₁ ++
        (L ++ ([(⟨j₁⟩ : HeckeGen n), ⟨jp⟩] ++ ((⟨j₁⟩ : HeckeGen n) :: R)),
            c * (hp.q - hp.q⁻¹))
          :: (L ++ ([(⟨j₁⟩ : HeckeGen n), ⟨jp⟩] ++ R), c) :: L₂)) := by
  have hne : (⟨j₁⟩ : HeckeGen n) ≠ ⟨jp⟩ := by
    intro hcon
    have := congrArg HeckeGen.rank hcon
    simp only [HeckeGen.rank] at this
    omega
  -- the Yang-Baxter step, taken through the Bokut-Shiao rule at j = i-1,
  -- which is the same relation but monic (4j)
  have s1 := monicStep hn hp _
    (bokutShiaoRelation_mem hn hp hjp (le_refl _))
    (BokutShiaoBraid.braid_hrel hjp) (BokutShiaoBraid.braid_hlm hjp)
    (by simp [hne]) L₁ L₂ L ((⟨j₁⟩ : HeckeGen n) :: R) _ _ c hc rfl rfl
    (fun q hq => by
      have := hpark q hq ([(⟨jp⟩ : HeckeGen n), ⟨j₁⟩, ⟨jp⟩] ++ ((⟨j₁⟩ : HeckeGen n) :: R))
      simpa using this)
  -- the quadratic step: Y's output puts a second σ_{j₁} against R's head
  have s2 := quadStep hn hp j₁ L₁ L₂ (L ++ [(⟨j₁⟩ : HeckeGen n), ⟨jp⟩]) R _ c hc rfl
    (fun q hq => by
      have := hpark q hq ([(⟨j₁⟩ : HeckeGen n), ⟨jp⟩] ++ ([(⟨j₁⟩ : HeckeGen n), ⟨j₁⟩] ++ R))
      simpa only [List.append_assoc, List.cons_append, List.nil_append] using this)
  simp only [List.append_assoc, List.cons_append, List.nil_append] at s1 s2 ⊢
  exact MultiStepReduction.head s1 (MultiStepReduction.head s2 (MultiStepReduction.refl _))

/-- **The descending run begins with its top index**, whenever it is non-empty.
Splits on `j = i` (`descWord_self`) and `j < i` (`descWord_cons` at `i − 1`). -/
theorem descWord_head {n : ℕ} {i j : Fin n} (hj : j.val ≤ i.val) :
    ∃ t, descWord i j = (⟨i⟩ : HeckeGen n) :: t := by
  rcases Nat.eq_or_lt_of_le hj with heq | hlt
  · have hji : j = i := Fin.ext heq
    subst hji
    exact ⟨[], descWord_self j⟩
  · have hi1 : i.val - 1 < n := by omega
    refine ⟨descWord ⟨i.val - 1, hi1⟩ j, ?_⟩
    exact descWord_cons (i' := ⟨i.val - 1, hi1⟩)
      (show i.val - 1 + 1 = i.val by omega) (show j.val ≤ i.val - 1 by omega)

namespace BraidBokutShiao

variable {n : ℕ}

/-! ### The words

Thirteen of them, all over the common tail `T = descWord i−2 j₂`. Their lengths
are what separates them at almost every step: `t+5, t+4, t+3, t+2, t+1` with only
three collisions, resolved by a first or fourth letter. -/

/-- `σᵢ σᵢ₋₁ σᵢ₋₁ σᵢ σᵢ₋₁ T` — the first term of the S-polynomial. -/
def w1 (i' i : Fin n) (T : Monomial (HeckeGen n)) : Monomial (HeckeGen n) :=
  (⟨i⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n) :: (⟨i⟩ : HeckeGen n)
    :: (⟨i'⟩ : HeckeGen n) :: T

/-- `σᵢ₋₁ σᵢ σᵢ₋₁ σᵢ₋₁ T σᵢ` — the second. -/
def w2 (i' i : Fin n) (T : Monomial (HeckeGen n)) : Monomial (HeckeGen n) :=
  (⟨i'⟩ : HeckeGen n) :: (⟨i⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n)
    :: (T ++ [(⟨i⟩ : HeckeGen n)])

def v1 (i' i : Fin n) (T : Monomial (HeckeGen n)) : Monomial (HeckeGen n) :=
  (⟨i⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n) :: (⟨i⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n) :: T

def v2 (i' i : Fin n) (T : Monomial (HeckeGen n)) : Monomial (HeckeGen n) :=
  (⟨i⟩ : HeckeGen n) :: (⟨i⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n) :: T

def v3 (i' i : Fin n) (T : Monomial (HeckeGen n)) : Monomial (HeckeGen n) :=
  (⟨i'⟩ : HeckeGen n) :: (⟨i⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n)
    :: (T ++ [(⟨i⟩ : HeckeGen n)])

def v4 (i' i : Fin n) (T : Monomial (HeckeGen n)) : Monomial (HeckeGen n) :=
  (⟨i'⟩ : HeckeGen n) :: (⟨i⟩ : HeckeGen n) :: (T ++ [(⟨i⟩ : HeckeGen n)])

def v5 (i' i : Fin n) (T : Monomial (HeckeGen n)) : Monomial (HeckeGen n) :=
  (⟨i'⟩ : HeckeGen n) :: (⟨i⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n) :: T

def v6 (i' i : Fin n) (T : Monomial (HeckeGen n)) : Monomial (HeckeGen n) :=
  (⟨i'⟩ : HeckeGen n) :: (⟨i⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n) :: T

def v7 (i' i : Fin n) (T : Monomial (HeckeGen n)) : Monomial (HeckeGen n) :=
  (⟨i'⟩ : HeckeGen n) :: (⟨i⟩ : HeckeGen n) :: T

def v8 (i' i : Fin n) (T : Monomial (HeckeGen n)) : Monomial (HeckeGen n) :=
  (⟨i'⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n) :: (⟨i⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n) :: T

def v9 (i' i : Fin n) (T : Monomial (HeckeGen n)) : Monomial (HeckeGen n) :=
  (⟨i⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n) :: T

def v10 (i' : Fin n) (T : Monomial (HeckeGen n)) : Monomial (HeckeGen n) :=
  (⟨i'⟩ : HeckeGen n) :: T

def v11 (i' i : Fin n) (T : Monomial (HeckeGen n)) : Monomial (HeckeGen n) :=
  (⟨i'⟩ : HeckeGen n) :: (T ++ [(⟨i⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)])

def v12 (i' i : Fin n) (T : Monomial (HeckeGen n)) : Monomial (HeckeGen n) :=
  (⟨i'⟩ : HeckeGen n) :: (T ++ [(⟨i⟩ : HeckeGen n)])

/-! ### The eleven stages -/

noncomputable def S0 (_hp : HeckeParams) (i' i : Fin n) (T : Monomial (HeckeGen n)) (c : ℝ) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(w1 i' i T, c), (w2 i' i T, -c)]

noncomputable def S1 (hp : HeckeParams) (i' i : Fin n) (T : Monomial (HeckeGen n)) (c : ℝ) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(v1 i' i T, c * (hp.q - hp.q⁻¹)), (v2 i' i T, c), (w2 i' i T, -c)]

noncomputable def S2 (hp : HeckeParams) (i' i : Fin n) (T : Monomial (HeckeGen n)) (c : ℝ) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(v1 i' i T, c * (hp.q - hp.q⁻¹)), (v2 i' i T, c),
     (v3 i' i T, -(c * (hp.q - hp.q⁻¹))), (v4 i' i T, -c)]

noncomputable def S3 (hp : HeckeParams) (i' i : Fin n) (T : Monomial (HeckeGen n)) (c : ℝ) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(v5 i' i T, c * (hp.q - hp.q⁻¹)), (v2 i' i T, c),
     (v3 i' i T, -(c * (hp.q - hp.q⁻¹))), (v4 i' i T, -c)]

noncomputable def S4 (hp : HeckeParams) (i' i : Fin n) (T : Monomial (HeckeGen n)) (c : ℝ) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(v6 i' i T, c * (hp.q - hp.q⁻¹) * (hp.q - hp.q⁻¹)), (v7 i' i T, c * (hp.q - hp.q⁻¹)),
     (v2 i' i T, c), (v3 i' i T, -(c * (hp.q - hp.q⁻¹))), (v4 i' i T, -c)]

noncomputable def S5 (hp : HeckeParams) (i' i : Fin n) (T : Monomial (HeckeGen n)) (c : ℝ) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(v6 i' i T, c * (hp.q - hp.q⁻¹) * (hp.q - hp.q⁻¹)), (v7 i' i T, c * (hp.q - hp.q⁻¹)),
     (v2 i' i T, c), (v8 i' i T, -(c * (hp.q - hp.q⁻¹))), (v4 i' i T, -c)]

noncomputable def S6 (hp : HeckeParams) (i' i : Fin n) (T : Monomial (HeckeGen n)) (c : ℝ) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(v7 i' i T, c * (hp.q - hp.q⁻¹)), (v2 i' i T, c),
     (v9 i' i T, -(c * (hp.q - hp.q⁻¹))), (v4 i' i T, -c)]

noncomputable def S7 (hp : HeckeParams) (i' i : Fin n) (T : Monomial (HeckeGen n)) (c : ℝ) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(v7 i' i T, c * (hp.q - hp.q⁻¹)), (v10 i' T, c), (v4 i' i T, -c)]

noncomputable def S8 (hp : HeckeParams) (i' i : Fin n) (T : Monomial (HeckeGen n)) (c : ℝ) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(v7 i' i T, c * (hp.q - hp.q⁻¹)), (v10 i' T, c), (v11 i' i T, -c)]

noncomputable def S9 (hp : HeckeParams) (i' i : Fin n) (T : Monomial (HeckeGen n)) (c : ℝ) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(v7 i' i T, c * (hp.q - hp.q⁻¹)), (v12 i' i T, -(c * (hp.q - hp.q⁻¹)))]

noncomputable def S10 (hp : HeckeParams) (i' i : Fin n) (T : Monomial (HeckeGen n)) (c : ℝ) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(v12 i' i T, c * (hp.q - hp.q⁻¹)), (v12 i' i T, -(c * (hp.q - hp.q⁻¹)))]

theorem S10_isZero (hp : HeckeParams) (i' i : Fin n) (T : Monomial (HeckeGen n)) (c : ℝ) :
    (S10 hp i' i T c).isZero := by
  intro m
  simp only [S10, AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil,
    decide_eq_true_eq]
  split_ifs <;>
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  ring

/-- The composition of a rule leading on the braid word `σᵢσᵢ₋₁σᵢ` with
`bokutShiaoRelation i' i j₂`, overlapping in the trailing `σᵢ`. -/
noncomputable def oc (r₁ : ReductionRule (HeckeGen n) ℝ) {i' i j₂ : Fin n}
    {T : Monomial (HeckeGen n)}
    (hlm₁ : r₁.lm (heckeOrder n) = BraidSelfOverlap.wHi i' i)
    (hi : i'.val + 1 = i.val) (hj : j₂.val ≤ i'.val)
    (hT : descWord i' j₂ = (⟨i'⟩ : HeckeGen n) :: T) :
    OverlapComposition (HeckeGen n) ℝ (heckeOrder n) where
  rule₁ := r₁
  rule₂ := bokutShiaoRelation i' i j₂
  left := [(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)]
  overlap := [⟨i⟩]
  right := (⟨i'⟩ : HeckeGen n) :: (T ++ [(⟨i⟩ : HeckeGen n)])
  lm₁_decomp := hlm₁
  lm₂_decomp := by
    rw [bokutShiaoRelation_lm hi hj, bsWord₁, descWord_cons hi hj, hT]
    rfl
  overlap_nonempty := by simp

/-- The outer Bokut–Shiao rule in two-word form over `T`. -/
theorem rule₂_hrel {i' i j₂ : Fin n} {T : Monomial (HeckeGen n)}
    (hi : i'.val + 1 = i.val) (hj : j₂.val ≤ i'.val)
    (hT : descWord i' j₂ = (⟨i'⟩ : HeckeGen n) :: T) (w : Monomial (HeckeGen n)) :
    (bokutShiaoRelation i' i j₂).relation.coeff w
      = (AlgElement.ofTerms
          [((⟨i⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n) :: (T ++ [(⟨i⟩ : HeckeGen n)]), (1 : ℝ)),
           (v6 i' i T, -1)]).coeff w := by
  show (AlgElement.ofTerms [(bsWord₁ i j₂, (1 : ℝ)), (bsWord₂ i' i j₂, -1)]).coeff w = _
  rw [bsWord₁, descWord_cons hi hj, hT, bsWord₂, hT, v6]
  rfl

theorem rule₂_hlm {i' i j₂ : Fin n} {T : Monomial (HeckeGen n)}
    (hi : i'.val + 1 = i.val) (hj : j₂.val ≤ i'.val)
    (hT : descWord i' j₂ = (⟨i'⟩ : HeckeGen n) :: T) :
    (bokutShiaoRelation i' i j₂).lm (heckeOrder n)
      = (⟨i⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n) :: (T ++ [(⟨i⟩ : HeckeGen n)]) := by
  rw [bokutShiaoRelation_lm hi hj, bsWord₁, descWord_cons hi hj, hT]
  rfl

/-- **The S-polynomial.** The ambient word `σᵢσᵢ₋₁σᵢσᵢ₋₁Tσᵢ` is reached from both
sides and cancels; each surviving term carries a square `σᵢ₋₁σᵢ₋₁`. -/
theorem oc_spoly_coeff (r₁ : ReductionRule (HeckeGen n) ℝ) {i' i j₂ : Fin n}
    {T : Monomial (HeckeGen n)} {c : ℝ}
    (hlm₁ : r₁.lm (heckeOrder n) = BraidSelfOverlap.wHi i' i)
    (hlc₁ : r₁.lc (heckeOrder n) = c)
    (hrel₁ : ∀ w, r₁.relation.coeff w
      = (AlgElement.ofTerms
          [(BraidSelfOverlap.wHi i' i, c), (BraidSelfOverlap.wLo i' i, -c)]).coeff w)
    (hi : i'.val + 1 = i.val) (hj : j₂.val ≤ i'.val)
    (hT : descWord i' j₂ = (⟨i'⟩ : HeckeGen n) :: T) (hp : HeckeParams)
    (m : Monomial (HeckeGen n)) :
    (oc r₁ hlm₁ hi hj hT).spoly.coeff m = (S0 hp i' i T c).coeff m := by
  show (bokutShiaoRelation i' i j₂).lc (heckeOrder n)
      * (AlgElement.contextMul [] r₁.relation
          ((⟨i'⟩ : HeckeGen n) :: (T ++ [(⟨i⟩ : HeckeGen n)]))).coeff m
    - r₁.lc (heckeOrder n)
      * (AlgElement.contextMul [(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)]
          (bokutShiaoRelation i' i j₂).relation []).coeff m
    = _
  rw [hlc₁, bokutShiaoRelation_lc hi hj, one_mul,
    AlgElement.contextMul_coeff_congr [] ((⟨i'⟩ : HeckeGen n) :: (T ++ [(⟨i⟩ : HeckeGen n)]))
      hrel₁ m,
    AlgElement.contextMul_coeff_congr [(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)] []
      (rule₂_hrel hi hj hT) m]
  simp only [S0, w1, w2, v6, BraidSelfOverlap.wHi, BraidSelfOverlap.wLo,
    AlgElement.contextMul_ofTerms_coeff, List.map_cons, List.map_nil, List.nil_append,
    List.append_nil, List.cons_append, AlgElement.ofTerms_coeff,
    List.filter_cons, List.filter_nil, decide_eq_true_eq]
  split_ifs <;>
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

/-! ### The eight fixed steps

Five of them apply the quadratic rule, which has three words, so `monicStep`
(§4x) does not reach them and each is written out. The distinctness obligations
are lengths — `t+5, t+4, t+3, t+2, t+1` over the shared tail — with three
exceptions resolved by a first letter and one (step 4) by a fourth. -/

section

variable (hp : HeckeParams) {i'' i' i j₂ : Fin n} {T T' : Monomial (HeckeGen n)} {c : ℝ}

theorem chainA1 (hn : 0 < n) (hii' : (⟨i'⟩ : HeckeGen n) ≠ ⟨i⟩) (hc : c ≠ 0) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (S0 hp i' i T c) (S1 hp i' i T c) := by
  have hv : (S0 hp i' i T c).coeff
      ([(⟨i⟩ : HeckeGen n)] ++ (heckeRelation i' hp).lm (heckeOrder n)
        ++ ((⟨i⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n) :: T)) = c := by
    rw [heckeRelation_lm, show ([(⟨i⟩ : HeckeGen n)] ++ [(⟨i'⟩ : HeckeGen n), ⟨i'⟩]
        ++ ((⟨i⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n) :: T)) = w1 i' i T by simp [w1]]
    have h2 : w2 i' i T ≠ w1 i' i T := by
      simp only [w1, w2]
      intro hcon
      injection hcon with h1 _
      exact hii' h1
    simp [S0, AlgElement.ofTerms_coeff, h2]
  refine ⟨heckeRelation i' hp, heckeRelation_mem hn hp i', [(⟨i⟩ : HeckeGen n)],
    (⟨i⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n) :: T, c, ?_, ?_, ?_⟩
  · rw [hv]; exact hc
  · rw [hv, heckeRelation_lc]; ring
  · intro m
    show _ = _ - c * (AlgElement.contextMul [(⟨i⟩ : HeckeGen n)]
      (heckeRelation i' hp).relation
      ((⟨i⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n) :: T)).coeff m
    simp only [S0, S1, w1, w2, v1, v2, heckeRelation, AlgElement.contextMul_ofTerms_coeff,
      List.map_cons, List.map_nil, List.nil_append, List.cons_append,
      AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil,
      decide_eq_true_eq]
    split_ifs <;>
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

theorem chainA2 (hn : 0 < n) (hc : c ≠ 0) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (S1 hp i' i T c) (S2 hp i' i T c) := by
  have hlen : ∀ W : Monomial (HeckeGen n), W.length ≠ (w2 i' i T).length → W ≠ w2 i' i T :=
    fun W h hcon => h (by rw [hcon])
  have hv : (S1 hp i' i T c).coeff
      ([(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] ++ (heckeRelation i' hp).lm (heckeOrder n)
        ++ (T ++ [(⟨i⟩ : HeckeGen n)])) = -c := by
    rw [heckeRelation_lm, show ([(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
        ++ [(⟨i'⟩ : HeckeGen n), ⟨i'⟩] ++ (T ++ [(⟨i⟩ : HeckeGen n)])) = w2 i' i T
      by simp [w2]]
    have h1 : v1 i' i T ≠ w2 i' i T := by
      refine hlen _ ?_
      simp only [v1, w2, List.length_cons, List.length_append, List.length_nil]
      omega
    have h2 : v2 i' i T ≠ w2 i' i T := by
      refine hlen _ ?_
      simp only [v2, w2, List.length_cons, List.length_append, List.length_nil]
      omega
    simp [S1, AlgElement.ofTerms_coeff, h1, h2]
  refine ⟨heckeRelation i' hp, heckeRelation_mem hn hp i',
    [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)], T ++ [(⟨i⟩ : HeckeGen n)], -c, ?_, ?_, ?_⟩
  · rw [hv]; exact neg_ne_zero.mpr hc
  · rw [hv, heckeRelation_lc]; ring
  · intro m
    show _ = _ - (-c) * (AlgElement.contextMul
      [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] (heckeRelation i' hp).relation
      (T ++ [(⟨i⟩ : HeckeGen n)])).coeff m
    simp only [S1, S2, w2, v1, v2, v3, v4, heckeRelation,
      AlgElement.contextMul_ofTerms_coeff, List.map_cons, List.map_nil, List.nil_append,
      List.cons_append, AlgElement.ofTerms_coeff,
      List.filter_cons, List.filter_nil, decide_eq_true_eq]
    split_ifs <;>
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

theorem chainA3 (hn : 0 < n) (hi : i'.val + 1 = i.val)
    (hii' : (⟨i'⟩ : HeckeGen n) ≠ ⟨i⟩) (hc : c ≠ 0) (hh : hp.q - hp.q⁻¹ ≠ 0) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (S2 hp i' i T c) (S3 hp i' i T c) := by
  have hlen : ∀ W : Monomial (HeckeGen n), W.length ≠ (v1 i' i T).length → W ≠ v1 i' i T :=
    fun W h hcon => h (by rw [hcon])
  have hv : (S2 hp i' i T c).coeff
      ([] ++ (bokutShiaoRelation i' i i').lm (heckeOrder n)
        ++ ((⟨i'⟩ : HeckeGen n) :: T)) = c * (hp.q - hp.q⁻¹) := by
    rw [BraidSelfOverlap.bs_hlm i' i hi,
      show (([] : Monomial (HeckeGen n)) ++ BraidSelfOverlap.wHi i' i
        ++ ((⟨i'⟩ : HeckeGen n) :: T)) = v1 i' i T by simp [BraidSelfOverlap.wHi, v1]]
    have h2 : v2 i' i T ≠ v1 i' i T := by
      refine hlen _ ?_
      simp only [v1, v2, List.length_cons]
      omega
    have h3 : v3 i' i T ≠ v1 i' i T := by
      simp only [v1, v3]
      intro hcon
      injection hcon with h1 _
      exact hii' h1
    have h4 : v4 i' i T ≠ v1 i' i T := by
      refine hlen _ ?_
      simp only [v1, v4, List.length_cons, List.length_append, List.length_nil]
      omega
    simp [S2, AlgElement.ofTerms_coeff, h2, h3, h4]
  refine ⟨bokutShiaoRelation i' i i', bokutShiaoRelation_mem hn hp hi (le_refl _), [],
    (⟨i'⟩ : HeckeGen n) :: T, c * (hp.q - hp.q⁻¹), ?_, ?_, ?_⟩
  · rw [hv]; exact mul_ne_zero hc hh
  · rw [hv, bokutShiaoRelation_lc hi (le_refl _)]; ring
  · intro m
    show _ = _ - (c * (hp.q - hp.q⁻¹)) * (AlgElement.contextMul []
      (bokutShiaoRelation i' i i').relation ((⟨i'⟩ : HeckeGen n) :: T)).coeff m
    rw [AlgElement.contextMul_coeff_congr [] ((⟨i'⟩ : HeckeGen n) :: T)
      (BraidSelfOverlap.bs_hrel i' i hi) m]
    simp only [S2, S3, v1, v2, v3, v4, v5, BraidSelfOverlap.wHi, BraidSelfOverlap.wLo,
      AlgElement.contextMul_ofTerms_coeff, List.map_cons, List.map_nil, List.nil_append,
      List.cons_append, AlgElement.ofTerms_coeff,
      List.filter_cons, List.filter_nil, decide_eq_true_eq]
    split_ifs <;>
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

theorem chainA4 (hn : 0 < n) (hT : T = (⟨i''⟩ : HeckeGen n) :: T')
    (hi'i'' : (⟨i'⟩ : HeckeGen n) ≠ ⟨i''⟩) (hc : c ≠ 0) (hh : hp.q - hp.q⁻¹ ≠ 0) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (S3 hp i' i T c) (S4 hp i' i T c) := by
  have hlen : ∀ W : Monomial (HeckeGen n), W.length ≠ (v5 i' i T).length → W ≠ v5 i' i T :=
    fun W h hcon => h (by rw [hcon])
  have hv : (S3 hp i' i T c).coeff
      ([(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] ++ (heckeRelation i' hp).lm (heckeOrder n)
        ++ T) = c * (hp.q - hp.q⁻¹) := by
    rw [heckeRelation_lm, show ([(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
        ++ [(⟨i'⟩ : HeckeGen n), ⟨i'⟩] ++ T) = v5 i' i T by simp [v5]]
    have h2 : v2 i' i T ≠ v5 i' i T := by
      refine hlen _ ?_
      simp only [v2, v5, List.length_cons]
      omega
    have h3 : v3 i' i T ≠ v5 i' i T := by
      simp only [v3, v5, hT]
      intro hcon
      injection hcon with _ h2'
      injection h2' with _ h3'
      injection h3' with _ h4'
      injection h4' with h5' _
      exact hi'i'' h5'.symm
    have h4 : v4 i' i T ≠ v5 i' i T := by
      refine hlen _ ?_
      simp only [v4, v5, List.length_cons, List.length_append, List.length_nil]
      omega
    simp [S3, AlgElement.ofTerms_coeff, h2, h3, h4]
  refine ⟨heckeRelation i' hp, heckeRelation_mem hn hp i',
    [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)], T, c * (hp.q - hp.q⁻¹), ?_, ?_, ?_⟩
  · rw [hv]; exact mul_ne_zero hc hh
  · rw [hv, heckeRelation_lc]; ring
  · intro m
    show _ = _ - (c * (hp.q - hp.q⁻¹)) * (AlgElement.contextMul
      [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] (heckeRelation i' hp).relation T).coeff m
    simp only [S3, S4, v2, v3, v4, v5, v6, v7, heckeRelation,
      AlgElement.contextMul_ofTerms_coeff, List.map_cons, List.map_nil, List.nil_append,
      List.cons_append, AlgElement.ofTerms_coeff,
      List.filter_cons, List.filter_nil, decide_eq_true_eq]
    split_ifs <;>
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

end

section

variable (hp : HeckeParams) {i'' i' i j₂ : Fin n} {T T' : Monomial (HeckeGen n)} {c : ℝ}

theorem chainA5 (hn : 0 < n) (hi : i'.val + 1 = i.val) (hj : j₂.val ≤ i'.val)
    (hT : descWord i' j₂ = (⟨i'⟩ : HeckeGen n) :: T) (hc : c ≠ 0)
    (hh : hp.q - hp.q⁻¹ ≠ 0) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (S4 hp i' i T c) (S5 hp i' i T c) := by
  have hlen : ∀ W : Monomial (HeckeGen n), W.length ≠ (v3 i' i T).length → W ≠ v3 i' i T :=
    fun W h hcon => h (by rw [hcon])
  have hv : (S4 hp i' i T c).coeff
      ([(⟨i'⟩ : HeckeGen n)] ++ (bokutShiaoRelation i' i j₂).lm (heckeOrder n) ++ [])
      = -(c * (hp.q - hp.q⁻¹)) := by
    rw [rule₂_hlm hi hj hT, show ([(⟨i'⟩ : HeckeGen n)] ++ ((⟨i⟩ : HeckeGen n)
        :: (⟨i'⟩ : HeckeGen n) :: (T ++ [(⟨i⟩ : HeckeGen n)])) ++ []) = v3 i' i T
      by simp [v3]]
    have h6 : v6 i' i T ≠ v3 i' i T := by
      refine hlen _ ?_
      simp only [v3, v6, List.length_cons, List.length_append, List.length_nil]; omega
    have h7 : v7 i' i T ≠ v3 i' i T := by
      refine hlen _ ?_
      simp only [v3, v7, List.length_cons, List.length_append, List.length_nil]; omega
    have h2 : v2 i' i T ≠ v3 i' i T := by
      refine hlen _ ?_
      simp only [v2, v3, List.length_cons, List.length_append, List.length_nil]; omega
    have h4 : v4 i' i T ≠ v3 i' i T := by
      refine hlen _ ?_
      simp only [v3, v4, List.length_cons, List.length_append, List.length_nil]; omega
    simp [S4, AlgElement.ofTerms_coeff, h6, h7, h2, h4]
  refine ⟨bokutShiaoRelation i' i j₂, bokutShiaoRelation_mem hn hp hi hj,
    [(⟨i'⟩ : HeckeGen n)], [], -(c * (hp.q - hp.q⁻¹)), ?_, ?_, ?_⟩
  · rw [hv]; exact neg_ne_zero.mpr (mul_ne_zero hc hh)
  · rw [hv, bokutShiaoRelation_lc hi hj]; ring
  · intro m
    show _ = _ - (-(c * (hp.q - hp.q⁻¹))) * (AlgElement.contextMul [(⟨i'⟩ : HeckeGen n)]
      (bokutShiaoRelation i' i j₂).relation []).coeff m
    rw [AlgElement.contextMul_coeff_congr [(⟨i'⟩ : HeckeGen n)] []
      (rule₂_hrel hi hj hT) m]
    simp only [S4, S5, v2, v3, v4, v6, v7, v8,
      AlgElement.contextMul_ofTerms_coeff, List.map_cons, List.map_nil, List.nil_append,
      List.append_nil, List.cons_append, AlgElement.ofTerms_coeff,
      List.filter_cons, List.filter_nil, decide_eq_true_eq]
    split_ifs <;>
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

theorem chainA6 (hn : 0 < n) (hc : c ≠ 0) (hh : hp.q - hp.q⁻¹ ≠ 0) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (S5 hp i' i T c) (S6 hp i' i T c) := by
  have hlen : ∀ W : Monomial (HeckeGen n), W.length ≠ (v8 i' i T).length → W ≠ v8 i' i T :=
    fun W h hcon => h (by rw [hcon])
  have hv : (S5 hp i' i T c).coeff
      ([] ++ (heckeRelation i' hp).lm (heckeOrder n)
        ++ ((⟨i⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n) :: T))
      = -(c * (hp.q - hp.q⁻¹)) := by
    rw [heckeRelation_lm, show (([] : Monomial (HeckeGen n)) ++ [(⟨i'⟩ : HeckeGen n), ⟨i'⟩]
        ++ ((⟨i⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n) :: T)) = v8 i' i T by simp [v8]]
    have h6 : v6 i' i T ≠ v8 i' i T := by
      refine hlen _ ?_; simp only [v6, v8, List.length_cons]; omega
    have h7 : v7 i' i T ≠ v8 i' i T := by
      refine hlen _ ?_; simp only [v7, v8, List.length_cons]; omega
    have h2 : v2 i' i T ≠ v8 i' i T := by
      refine hlen _ ?_; simp only [v2, v8, List.length_cons]; omega
    have h4 : v4 i' i T ≠ v8 i' i T := by
      refine hlen _ ?_
      simp only [v4, v8, List.length_cons, List.length_append, List.length_nil]; omega
    simp [S5, AlgElement.ofTerms_coeff, h6, h7, h2, h4]
  refine ⟨heckeRelation i' hp, heckeRelation_mem hn hp i', [],
    (⟨i⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n) :: T, -(c * (hp.q - hp.q⁻¹)), ?_, ?_, ?_⟩
  · rw [hv]; exact neg_ne_zero.mpr (mul_ne_zero hc hh)
  · rw [hv, heckeRelation_lc]; ring
  · intro m
    show _ = _ - (-(c * (hp.q - hp.q⁻¹))) * (AlgElement.contextMul []
      (heckeRelation i' hp).relation
      ((⟨i⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n) :: T)).coeff m
    simp only [S5, S6, v2, v4, v6, v7, v8, v9, heckeRelation,
      AlgElement.contextMul_ofTerms_coeff, List.map_cons, List.map_nil, List.nil_append,
      List.cons_append, AlgElement.ofTerms_coeff,
      List.filter_cons, List.filter_nil, decide_eq_true_eq]
    split_ifs <;>
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

theorem chainA7 (hn : 0 < n) (hii' : (⟨i'⟩ : HeckeGen n) ≠ ⟨i⟩) (hc : c ≠ 0) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (S6 hp i' i T c) (S7 hp i' i T c) := by
  have hlen : ∀ W : Monomial (HeckeGen n), W.length ≠ (v2 i' i T).length → W ≠ v2 i' i T :=
    fun W h hcon => h (by rw [hcon])
  have hv : (S6 hp i' i T c).coeff
      ([] ++ (heckeRelation i hp).lm (heckeOrder n) ++ ((⟨i'⟩ : HeckeGen n) :: T)) = c := by
    rw [heckeRelation_lm, show (([] : Monomial (HeckeGen n)) ++ [(⟨i⟩ : HeckeGen n), ⟨i⟩]
        ++ ((⟨i'⟩ : HeckeGen n) :: T)) = v2 i' i T by simp [v2]]
    have h7 : v7 i' i T ≠ v2 i' i T := by
      refine hlen _ ?_; simp only [v2, v7, List.length_cons]; omega
    have h9 : v9 i' i T ≠ v2 i' i T := by
      refine hlen _ ?_; simp only [v2, v9, List.length_cons]; omega
    have h4 : v4 i' i T ≠ v2 i' i T := by
      simp only [v2, v4]
      intro hcon
      injection hcon with h1 _
      exact hii' h1
    simp [S6, AlgElement.ofTerms_coeff, h7, h9, h4]
  refine ⟨heckeRelation i hp, heckeRelation_mem hn hp i, [],
    (⟨i'⟩ : HeckeGen n) :: T, c, ?_, ?_, ?_⟩
  · rw [hv]; exact hc
  · rw [hv, heckeRelation_lc]; ring
  · intro m
    show _ = _ - c * (AlgElement.contextMul [] (heckeRelation i hp).relation
      ((⟨i'⟩ : HeckeGen n) :: T)).coeff m
    simp only [S6, S7, v2, v4, v7, v9, v10, heckeRelation,
      AlgElement.contextMul_ofTerms_coeff, List.map_cons, List.map_nil, List.nil_append,
      List.cons_append, AlgElement.ofTerms_coeff,
      List.filter_cons, List.filter_nil, decide_eq_true_eq]
    split_ifs <;>
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

theorem chainA8 (hn : 0 < n) (hc : c ≠ 0) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (S8 hp i' i T c) (S9 hp i' i T c) := by
  have hlen : ∀ W : Monomial (HeckeGen n), W.length ≠ (v11 i' i T).length → W ≠ v11 i' i T :=
    fun W h hcon => h (by rw [hcon])
  have hv : (S8 hp i' i T c).coeff
      (((⟨i'⟩ : HeckeGen n) :: T) ++ (heckeRelation i hp).lm (heckeOrder n) ++ []) = -c := by
    rw [heckeRelation_lm, show (((⟨i'⟩ : HeckeGen n) :: T) ++ [(⟨i⟩ : HeckeGen n), ⟨i⟩] ++ [])
      = v11 i' i T by simp [v11]]
    have h7 : v7 i' i T ≠ v11 i' i T := by
      refine hlen _ ?_
      simp only [v7, v11, List.length_cons, List.length_append, List.length_nil]; omega
    have h10 : v10 i' T ≠ v11 i' i T := by
      refine hlen _ ?_
      simp only [v10, v11, List.length_cons, List.length_append, List.length_nil]; omega
    simp [S8, AlgElement.ofTerms_coeff, h7, h10]
  refine ⟨heckeRelation i hp, heckeRelation_mem hn hp i, (⟨i'⟩ : HeckeGen n) :: T, [],
    -c, ?_, ?_, ?_⟩
  · rw [hv]; exact neg_ne_zero.mpr hc
  · rw [hv, heckeRelation_lc]; ring
  · intro m
    show _ = _ - (-c) * (AlgElement.contextMul ((⟨i'⟩ : HeckeGen n) :: T)
      (heckeRelation i hp).relation []).coeff m
    simp only [S8, S9, v7, v10, v11, v12, heckeRelation,
      AlgElement.contextMul_ofTerms_coeff, List.map_cons, List.map_nil,
      List.append_nil, List.cons_append, AlgElement.ofTerms_coeff,
      List.filter_cons, List.filter_nil, decide_eq_true_eq]
    split_ifs <;>
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

end

/-- **Eight steps and two transports, to zero.** -/
theorem oc_reduces_to_zero (hp : HeckeParams) (r₁ : ReductionRule (HeckeGen n) ℝ)
    {i'' i' i j₂ : Fin n} {c : ℝ} (hn : 0 < n)
    (hlm₁ : r₁.lm (heckeOrder n) = BraidSelfOverlap.wHi i' i)
    (hlc₁ : r₁.lc (heckeOrder n) = c)
    (hrel₁ : ∀ w, r₁.relation.coeff w
      = (AlgElement.ofTerms
          [(BraidSelfOverlap.wHi i' i, c), (BraidSelfOverlap.wLo i' i, -c)]).coeff w)
    (hc : c ≠ 0) (hi : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hj : j₂.val ≤ i''.val) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (oc r₁ hlm₁ hi (by omega) (descWord_cons hi'' hj)).spoly nf ∧ nf.isZero := by
  have hh := hp.h_ne_zero
  have hii' : (⟨i'⟩ : HeckeGen n) ≠ ⟨i⟩ := by
    intro hcon
    have := congrArg HeckeGen.rank hcon
    simp only [HeckeGen.rank] at this
    omega
  have hi'i'' : (⟨i'⟩ : HeckeGen n) ≠ ⟨i''⟩ := by
    intro hcon
    have := congrArg HeckeGen.rank hcon
    simp only [HeckeGen.rank] at this
    omega
  obtain ⟨T', hT'⟩ := descWord_head (i := i'') (j := j₂) hj
  have hT : descWord i' j₂ = (⟨i'⟩ : HeckeGen n) :: descWord i'' j₂ :=
    descWord_cons hi'' hj
  have hfar : ∀ y ∈ descWord i'' j₂, y.index.val + 1 < i.val := by
    intro y hy
    have := descWord_index_le hy
    omega
  -- the first transport: the trailing generator crosses `T`, two terms carried
  have ph1 : MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (S7 hp i' i (descWord i'' j₂) c) (S8 hp i' i (descWord i'' j₂) c) :=
    farComm_transport_right hn hp i (-c) (neg_ne_zero.mpr hc)
      [(v7 i' i (descWord i'' j₂), c * (hp.q - hp.q⁻¹)),
       (v10 i' (descWord i'' j₂), c)] []
      (descWord i'' j₂) [(⟨i'⟩ : HeckeGen n)] [(⟨i⟩ : HeckeGen n)] hfar
      (by
        intro u v huv r hr
        have hlen := congrArg List.length huv
        simp only [List.length_append] at hlen
        simp only [List.append_nil, List.map_cons, List.map_nil, List.mem_cons,
          List.not_mem_nil, or_false] at hr
        rcases hr with rfl | rfl
        · simp only [v7]
          intro hcon
          have := congrArg List.length hcon
          simp only [List.length_cons, List.length_append, List.length_nil,
            List.singleton_append] at this
          omega
        · simp only [v10]
          intro hcon
          have := congrArg List.length hcon
          simp only [List.length_cons, List.length_append, List.length_nil,
            List.singleton_append] at this
          omega)
  -- the second: what is left is the cancelling form of §4t
  have ph2 : MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (S9 hp i' i (descWord i'' j₂) c) (S10 hp i' i (descWord i'' j₂) c) :=
    farComm_transport hn hp i (c * (hp.q - hp.q⁻¹)) (mul_ne_zero hc hh)
      (descWord i'' j₂) [(⟨i'⟩ : HeckeGen n)] hfar
  refine reducesToZero_congr ⟨S10 hp i' i (descWord i'' j₂) c,
    ⟨((((MultiStepReduction.refl (S0 hp i' i (descWord i'' j₂) c))
      |>.step (chainA1 hp hn hii' hc)
      |>.step (chainA2 hp hn hc)
      |>.step (chainA3 hp hn hi hii' hc hh)
      |>.step (chainA4 hp hn hT' hi'i'' hc hh)
      |>.step (chainA5 hp hn hi (by omega) hT hc hh)
      |>.step (chainA6 hp hn hc hh)
      |>.step (chainA7 hp hn hii' hc)).trans ph1).step (chainA8 hp hn hc)).trans ph2,
      isNormalForm_of_isZero (S10_isZero hp i' i (descWord i'' j₂) c)⟩,
    S10_isZero hp i' i (descWord i'' j₂) c⟩ ?_
  intro m
  exact oc_spoly_coeff r₁ hlm₁ hlc₁ hrel₁ hi (by omega) hT hp m

/-! ### The two instances

`rule₁` leads on the braid word, so it doubles (§4j); `rule₂` cannot, because
`j₂ ≤ i − 2` puts its leading monomial strictly longer. Those are the six `n = 4`
members of the `a = 1` row. -/

/-- **Yang–Baxter against the outer Bokut–Shiao rule.** -/
theorem yangBaxter_resolves (hp : HeckeParams) {i'' i' i j₂ : Fin n} (hn : 0 < n)
    (hi : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val) (hj : j₂.val ≤ i''.val) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (oc (yangBaxterRelation i' i) (BraidSelfOverlap.yb_hlm i' i hi) hi (by omega)
        (descWord_cons hi'' hj)).spoly nf ∧ nf.isZero :=
  oc_reduces_to_zero hp (yangBaxterRelation i' i) hn (BraidSelfOverlap.yb_hlm i' i hi)
    (DegenerateYbBs.yangBaxter_lc hi) (BraidSelfOverlap.yb_hrel i' i hi) (by norm_num)
    hi hi'' hj

/-- **Bokut–Shiao at `j = i − 1` against it.** -/
theorem bokutShiao_resolves (hp : HeckeParams) {i'' i' i j₂ : Fin n} (hn : 0 < n)
    (hi : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val) (hj : j₂.val ≤ i''.val) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (oc (bokutShiaoRelation i' i i') (BraidSelfOverlap.bs_hlm i' i hi) hi (by omega)
        (descWord_cons hi'' hj)).spoly nf ∧ nf.isZero :=
  oc_reduces_to_zero hp (bokutShiaoRelation i' i i') hn (BraidSelfOverlap.bs_hlm i' i hi)
    (bokutShiaoRelation_lc hi (le_refl _)) (BraidSelfOverlap.bs_hrel i' i hi) one_ne_zero
    hi hi'' hj

end BraidBokutShiao

/-! ## §4z  Both depths at `i − 2` — the first corner case of `B × B`

The five that remain after §4x and §4y all have `a, b ≥ 2`: both rules at general
depth, neither on the braid word. This is the corner `a = b = 2`, i.e.
`j₁ = j₂ = i − 2`, where the composition is a Bokut–Shiao rule **against
itself** at a proper overlap — the analogue of §4r one level down.

Because `a, b ≥ 2` puts both leading monomials strictly longer than the braid
word, neither rule can be Yang–Baxter: there is no §4j doubling here, and the
family is one composition per `i` rather than four. At `n = 4` that is
`B120 × B120` and `B231 × B231`.

**Everything is explicit.** With `x = σᵢ`, `y = σᵢ₋₁`, `z = σᵢ₋₂`, both depths
pinned at `i − 2` make `descWord i j₁ = xyz` and `descWord i−1 j₂ = yz`, so every
word in the chain is a literal five-, six- or seven-letter list in three
generators. The S-polynomial is

    spoly = x y z y x y z  −  y x y z y z x

and the chain is fifteen steps. **Thirteen of them apply a two-word monic rule**
— the braid rule at `(i−2, i−1)`, the braid rule at `(i−1, i)`, far-commutation
`σᵢσᵢ₋₂`, and the rule itself — so `monicStep` (§4x) discharges each in a few
lines. Only steps 4 and 7 are quadratic, and those are written out.

The two quadratic steps are where `h` enters, and it leaves again at step 11:
`z y x z y z` and `z y z x y z` both carry `h` there with opposite signs and
cancel, taking the element from four live terms back to two. The `h`-weighted
pair is kept in the term list rather than merged, because `monicStep` produces
the unmerged list and a merge would need its own step; carrying it costs nothing
since the surviving stages are still told apart by length or third letter.

**No transports.** Unlike §4y this corner needs none: with both depths at
`i − 2` there is no run left to cross, which is exactly why it is the corner to
do first. The remaining three — `(3,2)`, `(2,3)`, `(3,3)` at 15, 19 and 25 steps
— reintroduce the runs and with them the transports. -/

namespace BokutShiaoCorner

variable {n : ℕ}

/-- The three generators in play are pairwise distinct. -/
theorem gen3_ne {i'' i' i : Fin n} (hi : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val) :
    (⟨i⟩ : HeckeGen n) ≠ ⟨i'⟩ ∧ (⟨i⟩ : HeckeGen n) ≠ ⟨i''⟩
      ∧ (⟨i'⟩ : HeckeGen n) ≠ ⟨i''⟩ := by
  refine ⟨?_, ?_, ?_⟩ <;>
    · intro hcon
      have := congrArg HeckeGen.rank hcon
      simp only [HeckeGen.rank] at this
      omega

/-- `descWord i−1 (i−2) = σᵢ₋₁σᵢ₋₂`. -/
theorem descWord2 {i'' i' : Fin n} (hi'' : i''.val + 1 = i'.val) :
    descWord i' i'' = [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] := by
  rw [descWord_cons hi'' (le_refl _), descWord_self]

/-- `descWord i (i−2) = σᵢσᵢ₋₁σᵢ₋₂`. -/
theorem descWord3 {i'' i' i : Fin n} (hi : i'.val + 1 = i.val)
    (hi'' : i''.val + 1 = i'.val) :
    descWord i i'' = [(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] := by
  rw [descWord_cons hi (by omega), descWord2 hi'']

section

variable (hp : HeckeParams) {i'' i' i : Fin n}

/-- The rule of the composition, in two-word form. -/
theorem outer_hrel (hi : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (w : Monomial (HeckeGen n)) :
    (bokutShiaoRelation i' i i'').relation.coeff w
      = (AlgElement.ofTerms
          [([(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n),
              (⟨i⟩ : HeckeGen n)], (1 : ℝ)),
           ([(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n),
              (⟨i''⟩ : HeckeGen n)], -1)]).coeff w := by
  show (AlgElement.ofTerms
    [(bsWord₁ i i'', (1 : ℝ)), (bsWord₂ i' i i'', -1)]).coeff w = _
  rw [bsWord₁, descWord3 hi hi'', bsWord₂, descWord2 hi'']
  rfl

theorem outer_hlm (hi : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val) :
    (bokutShiaoRelation i' i i'').lm (heckeOrder n)
      = [(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n),
         (⟨i⟩ : HeckeGen n)] := by
  rw [bokutShiaoRelation_lm hi (by omega), bsWord₁, descWord3 hi hi'']
  rfl

end

def p0 (i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)]
def p1 (i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)]
def p2 (i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)]
def q0 (i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
def q1 (i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
def q2 (i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
def q3 (i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
def p3 (i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)]
def p4 (i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)]
def p5 (i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)]
def p6 (i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)]
def q4 (i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
def q5 (i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)]
def q6 (i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)]
def q7 (i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
def q8 (i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)]
def q9 (i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)]

noncomputable def U0 (_hp : HeckeParams) (i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(p0 i'' i' i, 1),
     (q0 i'' i' i, -1)]
noncomputable def U1 (_hp : HeckeParams) (i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(p1 i'' i' i, 1),
     (q0 i'' i' i, -1)]
noncomputable def U2 (_hp : HeckeParams) (i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(p2 i'' i' i, 1),
     (q0 i'' i' i, -1)]
noncomputable def U3 (_hp : HeckeParams) (i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(p2 i'' i' i, 1),
     (q1 i'' i' i, -1)]
noncomputable def U4 (hp : HeckeParams) (i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(p2 i'' i' i, 1),
     (q2 i'' i' i, -(hp.q - hp.q⁻¹)),
     (q3 i'' i' i, -1)]
noncomputable def U5 (hp : HeckeParams) (i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(p3 i'' i' i, 1),
     (q2 i'' i' i, -(hp.q - hp.q⁻¹)),
     (q3 i'' i' i, -1)]
noncomputable def U6 (hp : HeckeParams) (i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(p4 i'' i' i, 1),
     (q2 i'' i' i, -(hp.q - hp.q⁻¹)),
     (q3 i'' i' i, -1)]
noncomputable def U7 (hp : HeckeParams) (i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(p5 i'' i' i, hp.q - hp.q⁻¹),
     (p6 i'' i' i, 1),
     (q2 i'' i' i, -(hp.q - hp.q⁻¹)),
     (q3 i'' i' i, -1)]
noncomputable def U8 (hp : HeckeParams) (i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(p5 i'' i' i, hp.q - hp.q⁻¹),
     (p6 i'' i' i, 1),
     (q4 i'' i' i, -(hp.q - hp.q⁻¹)),
     (q3 i'' i' i, -1)]
noncomputable def U9 (hp : HeckeParams) (i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(p5 i'' i' i, hp.q - hp.q⁻¹),
     (p6 i'' i' i, 1),
     (q5 i'' i' i, -(hp.q - hp.q⁻¹)),
     (q3 i'' i' i, -1)]
noncomputable def U10 (hp : HeckeParams) (i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(p5 i'' i' i, hp.q - hp.q⁻¹),
     (p6 i'' i' i, 1),
     (q6 i'' i' i, -(hp.q - hp.q⁻¹)),
     (q3 i'' i' i, -1)]
noncomputable def U11 (hp : HeckeParams) (i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(q6 i'' i' i, hp.q - hp.q⁻¹),
     (p6 i'' i' i, 1),
     (q6 i'' i' i, -(hp.q - hp.q⁻¹)),
     (q3 i'' i' i, -1)]
noncomputable def U12 (hp : HeckeParams) (i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(q6 i'' i' i, hp.q - hp.q⁻¹),
     (p6 i'' i' i, 1),
     (q6 i'' i' i, -(hp.q - hp.q⁻¹)),
     (q7 i'' i' i, -1)]
noncomputable def U13 (hp : HeckeParams) (i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(q6 i'' i' i, hp.q - hp.q⁻¹),
     (p6 i'' i' i, 1),
     (q6 i'' i' i, -(hp.q - hp.q⁻¹)),
     (q8 i'' i' i, -1)]
noncomputable def U14 (hp : HeckeParams) (i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(q6 i'' i' i, hp.q - hp.q⁻¹),
     (p6 i'' i' i, 1),
     (q6 i'' i' i, -(hp.q - hp.q⁻¹)),
     (q9 i'' i' i, -1)]
noncomputable def U15 (hp : HeckeParams) (i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(q6 i'' i' i, hp.q - hp.q⁻¹),
     (q9 i'' i' i, 1),
     (q6 i'' i' i, -(hp.q - hp.q⁻¹)),
     (q9 i'' i' i, -1)]

section

variable (hp : HeckeParams) {i'' i' i : Fin n}

theorem z1 (hn : 0 < n) (hi : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (U0 hp i'' i' i) (U1 hp i'' i' i) := by
  obtain ⟨hxy, hxz, hyz⟩ := gen3_ne hi hi''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hzy := hyz.symm
  exact monicStep hn hp (bokutShiaoRelation i'' i' i'') (bokutShiaoRelation_mem hn hp hi'' (le_refl _))
    (BraidSelfOverlap.bs_hrel i'' i' hi'') (BraidSelfOverlap.bs_hlm i'' i' hi'')
    (by simp [BraidSelfOverlap.wHi, BraidSelfOverlap.wLo, *])
    [] [(q0 i'' i' i, -1)]
    [(⟨i⟩ : HeckeGen n)] [(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] _ _ 1 one_ne_zero (by rfl) (by rfl)
    (by simp [p0, q0, *])

theorem z2 (hn : 0 < n) (hi : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (U1 hp i'' i' i) (U2 hp i'' i' i) := by
  obtain ⟨hxy, hxz, hyz⟩ := gen3_ne hi hi''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hzy := hyz.symm
  exact monicStep hn hp (farCommRelation i i'') (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i'' i) (farCommRelation_lm i i'' (by omega))
    (by simp [*])
    [] [(q0 i'' i' i, -1)]
    [] [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] _ _ 1 one_ne_zero (by rfl) (by rfl)
    (by simp [p1, q0, *])

theorem z3 (hn : 0 < n) (hi : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (U2 hp i'' i' i) (U3 hp i'' i' i) := by
  obtain ⟨hxy, hxz, hyz⟩ := gen3_ne hi hi''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hzy := hyz.symm
  exact monicStep hn hp (bokutShiaoRelation i'' i' i'') (bokutShiaoRelation_mem hn hp hi'' (le_refl _))
    (BraidSelfOverlap.bs_hrel i'' i' hi'') (BraidSelfOverlap.bs_hlm i'' i' hi'')
    (by simp [BraidSelfOverlap.wHi, BraidSelfOverlap.wLo, *])
    [(p2 i'' i' i, 1)] []
    [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] [(⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] _ _ (-1) (neg_ne_zero.mpr one_ne_zero) (by rfl) (by rfl)
    (by simp [q0, p2, *])

theorem z5 (hn : 0 < n) (hi : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (U4 hp i'' i' i) (U5 hp i'' i' i) := by
  obtain ⟨hxy, hxz, hyz⟩ := gen3_ne hi hi''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hzy := hyz.symm
  exact monicStep hn hp (bokutShiaoRelation i' i i'') (bokutShiaoRelation_mem hn hp hi (by omega))
    (outer_hrel hi hi'') (outer_hlm hi hi'')
    (by simp [*])
    [] [(q2 i'' i' i, -(hp.q - hp.q⁻¹)), (q3 i'' i' i, -1)]
    [(⟨i''⟩ : HeckeGen n)] [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] _ _ 1 one_ne_zero (by rfl) (by rfl)
    (by simp [p2, q2, q3, *])

theorem z6 (hn : 0 < n) (hi : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (U5 hp i'' i' i) (U6 hp i'' i' i) := by
  obtain ⟨hxy, hxz, hyz⟩ := gen3_ne hi hi''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hzy := hyz.symm
  exact monicStep hn hp (bokutShiaoRelation i'' i' i'') (bokutShiaoRelation_mem hn hp hi'' (le_refl _))
    (BraidSelfOverlap.bs_hrel i'' i' hi'') (BraidSelfOverlap.bs_hlm i'' i' hi'')
    (by simp [BraidSelfOverlap.wHi, BraidSelfOverlap.wLo, *])
    [] [(q2 i'' i' i, -(hp.q - hp.q⁻¹)), (q3 i'' i' i, -1)]
    [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] [(⟨i''⟩ : HeckeGen n)] _ _ 1 one_ne_zero (by rfl) (by rfl)
    (by simp [p3, q2, q3, *])

theorem z8 (hn : 0 < n) (hi : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (U7 hp i'' i' i) (U8 hp i'' i' i) := by
  obtain ⟨hxy, hxz, hyz⟩ := gen3_ne hi hi''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hzy := hyz.symm
  have hh := hp.h_ne_zero
  exact monicStep hn hp (farCommRelation i i'') (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i'' i) (farCommRelation_lm i i'' (by omega))
    (by simp [*])
    [(p5 i'' i' i, hp.q - hp.q⁻¹), (p6 i'' i' i, 1)] [(q3 i'' i' i, -1)]
    [(⟨i'⟩ : HeckeGen n)] [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] _ _ (-(hp.q - hp.q⁻¹)) (neg_ne_zero.mpr hh) (by rfl) (by rfl)
    (by simp [q2, p5, p6, q3, *])

theorem z9 (hn : 0 < n) (hi : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (U8 hp i'' i' i) (U9 hp i'' i' i) := by
  obtain ⟨hxy, hxz, hyz⟩ := gen3_ne hi hi''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hzy := hyz.symm
  have hh := hp.h_ne_zero
  exact monicStep hn hp (bokutShiaoRelation i' i i'') (bokutShiaoRelation_mem hn hp hi (by omega))
    (outer_hrel hi hi'') (outer_hlm hi hi'')
    (by simp [*])
    [(p5 i'' i' i, hp.q - hp.q⁻¹), (p6 i'' i' i, 1)] [(q3 i'' i' i, -1)]
    [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] [] _ _ (-(hp.q - hp.q⁻¹)) (neg_ne_zero.mpr hh) (by rfl) (by rfl)
    (by simp [q4, p5, p6, q3, *])

theorem z10 (hn : 0 < n) (hi : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (U9 hp i'' i' i) (U10 hp i'' i' i) := by
  obtain ⟨hxy, hxz, hyz⟩ := gen3_ne hi hi''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hzy := hyz.symm
  have hh := hp.h_ne_zero
  exact monicStep hn hp (bokutShiaoRelation i'' i' i'') (bokutShiaoRelation_mem hn hp hi'' (le_refl _))
    (BraidSelfOverlap.bs_hrel i'' i' hi'') (BraidSelfOverlap.bs_hlm i'' i' hi'')
    (by simp [BraidSelfOverlap.wHi, BraidSelfOverlap.wLo, *])
    [(p5 i'' i' i, hp.q - hp.q⁻¹), (p6 i'' i' i, 1)] [(q3 i'' i' i, -1)]
    [] [(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] _ _ (-(hp.q - hp.q⁻¹)) (neg_ne_zero.mpr hh) (by rfl) (by rfl)
    (by simp [q5, p5, p6, q3, *])

theorem z11 (hn : 0 < n) (hi : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (U10 hp i'' i' i) (U11 hp i'' i' i) := by
  obtain ⟨hxy, hxz, hyz⟩ := gen3_ne hi hi''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hzy := hyz.symm
  have hh := hp.h_ne_zero
  exact monicStep hn hp (farCommRelation i i'') (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i'' i) (farCommRelation_lm i i'' (by omega))
    (by simp [*])
    [] [(p6 i'' i' i, 1), (q6 i'' i' i, -(hp.q - hp.q⁻¹)), (q3 i'' i' i, -1)]
    [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)] [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] _ _ (hp.q - hp.q⁻¹) hh (by rfl) (by rfl)
    (by simp [p5, p6, q6, q3, *])

theorem z12 (hn : 0 < n) (hi : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (U11 hp i'' i' i) (U12 hp i'' i' i) := by
  obtain ⟨hxy, hxz, hyz⟩ := gen3_ne hi hi''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hzy := hyz.symm
  exact monicStep hn hp (farCommRelation i i'') (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i'' i) (farCommRelation_lm i i'' (by omega))
    (by simp [*])
    [(q6 i'' i' i, hp.q - hp.q⁻¹), (p6 i'' i' i, 1), (q6 i'' i' i, -(hp.q - hp.q⁻¹))] []
    [(⟨i'⟩ : HeckeGen n)] [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] _ _ (-1) (neg_ne_zero.mpr one_ne_zero) (by rfl) (by rfl)
    (by simp [q3, q6, p6, *])

theorem z13 (hn : 0 < n) (hi : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (U12 hp i'' i' i) (U13 hp i'' i' i) := by
  obtain ⟨hxy, hxz, hyz⟩ := gen3_ne hi hi''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hzy := hyz.symm
  exact monicStep hn hp (bokutShiaoRelation i' i i') (bokutShiaoRelation_mem hn hp hi (le_refl _))
    (BraidSelfOverlap.bs_hrel i' i hi) (BraidSelfOverlap.bs_hlm i' i hi)
    (by simp [BraidSelfOverlap.wHi, BraidSelfOverlap.wLo, *])
    [(q6 i'' i' i, hp.q - hp.q⁻¹), (p6 i'' i' i, 1), (q6 i'' i' i, -(hp.q - hp.q⁻¹))] []
    [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] [] _ _ (-1) (neg_ne_zero.mpr one_ne_zero) (by rfl) (by rfl)
    (by simp [q7, q6, p6, *])

theorem z14 (hn : 0 < n) (hi : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (U13 hp i'' i' i) (U14 hp i'' i' i) := by
  obtain ⟨hxy, hxz, hyz⟩ := gen3_ne hi hi''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hzy := hyz.symm
  exact monicStep hn hp (bokutShiaoRelation i'' i' i'') (bokutShiaoRelation_mem hn hp hi'' (le_refl _))
    (BraidSelfOverlap.bs_hrel i'' i' hi'') (BraidSelfOverlap.bs_hlm i'' i' hi'')
    (by simp [BraidSelfOverlap.wHi, BraidSelfOverlap.wLo, *])
    [(q6 i'' i' i, hp.q - hp.q⁻¹), (p6 i'' i' i, 1), (q6 i'' i' i, -(hp.q - hp.q⁻¹))] []
    [] [(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)] _ _ (-1) (neg_ne_zero.mpr one_ne_zero) (by rfl) (by rfl)
    (by simp [q8, q6, p6, *])

theorem z15 (hn : 0 < n) (hi : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (U14 hp i'' i' i) (U15 hp i'' i' i) := by
  obtain ⟨hxy, hxz, hyz⟩ := gen3_ne hi hi''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hzy := hyz.symm
  exact monicStep hn hp (farCommRelation i i'') (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i'' i) (farCommRelation_lm i i'' (by omega))
    (by simp [*])
    [(q6 i'' i' i, hp.q - hp.q⁻¹)] [(q6 i'' i' i, -(hp.q - hp.q⁻¹)), (q9 i'' i' i, -1)]
    [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)] [(⟨i'⟩ : HeckeGen n)] _ _ 1 one_ne_zero (by rfl) (by rfl)
    (by simp [p6, q6, q9, *])
end

section

variable (hp : HeckeParams) {i'' i' i : Fin n}

/-- Step 4 — the quadratic rule at `i − 2`, on the square the braid step left. -/
theorem z4 (hn : 0 < n) (hi : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (U3 hp i'' i' i) (U4 hp i'' i' i) := by
  obtain ⟨hxy, hxz, hyz⟩ := gen3_ne hi hi''
  have hyx := hxy.symm; have hzx := hxz.symm; have hzy := hyz.symm
  have hv : (U3 hp i'' i' i).coeff
      ([(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)]
        ++ (heckeRelation i'' hp).lm (heckeOrder n) ++ [(⟨i⟩ : HeckeGen n)]) = -1 := by
    rw [heckeRelation_lm, show ([(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n),
        (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)] ++ [(⟨i''⟩ : HeckeGen n), ⟨i''⟩]
        ++ [(⟨i⟩ : HeckeGen n)]) = q1 i'' i' i from rfl]
    simp [U3, p2, q1, AlgElement.ofTerms_coeff, *]
  refine ⟨heckeRelation i'' hp, heckeRelation_mem hn hp i'',
    [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)],
    [(⟨i⟩ : HeckeGen n)], -1, ?_, ?_, ?_⟩
  · rw [hv]; norm_num
  · rw [hv, heckeRelation_lc]; ring
  · intro m
    show _ = _ - (-1 : ℝ) * (AlgElement.contextMul
      [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)]
      (heckeRelation i'' hp).relation [(⟨i⟩ : HeckeGen n)]).coeff m
    simp only [U3, U4, p2, q1, q2, q3, heckeRelation,
      AlgElement.contextMul_ofTerms_coeff, List.map_cons, List.map_nil, List.nil_append,
      List.cons_append, AlgElement.ofTerms_coeff, List.filter_cons,
      List.filter_nil, decide_eq_true_eq]
    split_ifs <;>
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

/-- Step 7 — the quadratic rule at `i − 2` again, on the trailing square. -/
theorem z7 (hn : 0 < n) (hi : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (U6 hp i'' i' i) (U7 hp i'' i' i) := by
  obtain ⟨hxy, hxz, hyz⟩ := gen3_ne hi hi''
  have hyx := hxy.symm; have hzx := hxz.symm; have hzy := hyz.symm
  have hv : (U6 hp i'' i' i).coeff
      ([(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n),
        (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)]
        ++ (heckeRelation i'' hp).lm (heckeOrder n) ++ []) = 1 := by
    rw [heckeRelation_lm, show ([(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n),
        (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)]
        ++ [(⟨i''⟩ : HeckeGen n), ⟨i''⟩] ++ []) = p4 i'' i' i from rfl]
    simp [U6, p4, q2, q3, AlgElement.ofTerms_coeff, *]
  refine ⟨heckeRelation i'' hp, heckeRelation_mem hn hp i'',
    [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n),
     (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)], [], 1, ?_, ?_, ?_⟩
  · rw [hv]; norm_num
  · rw [hv, heckeRelation_lc]; ring
  · intro m
    show _ = _ - (1 : ℝ) * (AlgElement.contextMul
      [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n),
       (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)]
      (heckeRelation i'' hp).relation []).coeff m
    simp only [U6, U7, p4, p5, p6, q2, q3, heckeRelation,
      AlgElement.contextMul_ofTerms_coeff, List.map_cons, List.map_nil, List.nil_append,
      List.append_nil, List.cons_append, AlgElement.ofTerms_coeff, List.filter_cons,
      List.filter_nil, decide_eq_true_eq]
    split_ifs <;>
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

end

theorem U15_isZero (hp : HeckeParams) (i'' i' i : Fin n) : (U15 hp i'' i' i).isZero := by
  intro m
  simp only [U15, AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil,
    decide_eq_true_eq]
  split_ifs <;>
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

/-- The composition of `bokutShiaoRelation i' i i''` with itself, overlapping in
the trailing `σᵢ`. -/
noncomputable def oc (i'' i' i : Fin n) (hi : i'.val + 1 = i.val)
    (hi'' : i''.val + 1 = i'.val) : OverlapComposition (HeckeGen n) ℝ (heckeOrder n) where
  rule₁ := bokutShiaoRelation i' i i''
  rule₂ := bokutShiaoRelation i' i i''
  left := [(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)]
  overlap := [⟨i⟩]
  right := [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
  lm₁_decomp := by rw [outer_hlm hi hi'']; rfl
  lm₂_decomp := by rw [outer_hlm hi hi'']; rfl
  overlap_nonempty := by simp

/-- **The S-polynomial.** -/
theorem oc_spoly_coeff (hp : HeckeParams) {i'' i' i : Fin n} (hi : i'.val + 1 = i.val)
    (hi'' : i''.val + 1 = i'.val) (m : Monomial (HeckeGen n)) :
    (oc i'' i' i hi hi'').spoly.coeff m = (U0 hp i'' i' i).coeff m := by
  show (bokutShiaoRelation i' i i'').lc (heckeOrder n)
      * (AlgElement.contextMul [] (bokutShiaoRelation i' i i'').relation
          [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]).coeff m
    - (bokutShiaoRelation i' i i'').lc (heckeOrder n)
      * (AlgElement.contextMul
          [(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)]
          (bokutShiaoRelation i' i i'').relation []).coeff m
    = _
  rw [bokutShiaoRelation_lc hi (by omega), one_mul, one_mul,
    AlgElement.contextMul_coeff_congr []
      [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
      (outer_hrel hi hi'') m,
    AlgElement.contextMul_coeff_congr
      [(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] []
      (outer_hrel hi hi'') m]
  simp only [U0, p0, q0, AlgElement.contextMul_ofTerms_coeff, List.map_cons,
    List.map_nil, List.nil_append, List.append_nil, List.cons_append,
    AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil, decide_eq_true_eq]
  split_ifs <;>
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

/-- **Fifteen steps, to zero.** -/
theorem resolves (hp : HeckeParams) {i'' i' i : Fin n} (hn : 0 < n)
    (hi : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (oc i'' i' i hi hi'').spoly nf ∧ nf.isZero := by
  refine reducesToZero_congr ⟨U15 hp i'' i' i,
    ⟨(MultiStepReduction.refl (U0 hp i'' i' i))
      |>.step (z1 hp hn hi hi'') |>.step (z2 hp hn hi hi'') |>.step (z3 hp hn hi hi'')
      |>.step (z4 hp hn hi hi'') |>.step (z5 hp hn hi hi'') |>.step (z6 hp hn hi hi'')
      |>.step (z7 hp hn hi hi'') |>.step (z8 hp hn hi hi'') |>.step (z9 hp hn hi hi'')
      |>.step (z10 hp hn hi hi'') |>.step (z11 hp hn hi hi'') |>.step (z12 hp hn hi hi'')
      |>.step (z13 hp hn hi hi'') |>.step (z14 hp hn hi hi'') |>.step (z15 hp hn hi hi''),
      isNormalForm_of_isZero (U15_isZero hp i'' i' i)⟩, U15_isZero hp i'' i' i⟩ ?_
  intro m
  exact oc_spoly_coeff hp hi hi'' m

end BokutShiaoCorner

/-! ## §4aa  Depths `i−3` and `i−2` — the unequal corner, and the cheapest of the three

Of the three that remain after §4z this is the one to take next, because
**nothing in it is quadratic**: all fifteen steps apply a two-word monic rule and
every stage has exactly two terms, so `monicStep` discharges the whole chain and
`h` never appears. `(a, b) = (3, 2)`, i.e. `j₁ = i − 3` and `j₂ = i − 2`.

Writing `x = σᵢ`, `y = σᵢ₋₁`, `z = σᵢ₋₂`, `w = σᵢ₋₃`, both depths are pinned, so
`descWord i j₁ = xyzw` and `descWord i−1 j₂ = yz` and every word is an explicit
eight-letter list in four generators:

    spoly = x y z w y x y z  −  y x y z w y z x

Seven steps take the second term to `z y z w x y z w`, eight take the first to
the same word, and they cancel. Six rules occur — the Bokut–Shiao rule at
`(i−2,i−1,i−3)`, the braid rule at `(i−3,i−2)`, the three far-commutations
`σᵢσᵢ₋₂`, `σᵢσᵢ₋₃`, `σᵢ₋₁σᵢ₋₃`, and the composition's own first rule.

**Why the count is 15 and not less.** Reducing the two terms *separately* to
normal form takes 8 and 7 steps, and 8 + 7 = 15 — the chain is exactly the two
reductions, with no shared intermediate to cut. That holds for all four corner
cases (`(2,2)`: 7+8=15, `(2,3)`: 9+10=19, `(3,3)`: 12+13=25), so there is no
shorter route to be found by looking for a common midpoint; an earlier guess that
one existed was wrong.

Every distinctness is a first, second, third or fourth letter among four
generators. -/

namespace BokutShiaoCornerUneq

variable {n : ℕ}

/-- The four generators in play are pairwise distinct. -/
theorem gen4_ne {i''' i'' i' i : Fin n} (hi' : i'.val + 1 = i.val)
    (hi'' : i''.val + 1 = i'.val) (hi''' : i'''.val + 1 = i''.val) :
    (⟨i⟩ : HeckeGen n) ≠ ⟨i'⟩ ∧ (⟨i⟩ : HeckeGen n) ≠ ⟨i''⟩
      ∧ (⟨i⟩ : HeckeGen n) ≠ ⟨i'''⟩ ∧ (⟨i'⟩ : HeckeGen n) ≠ ⟨i''⟩
      ∧ (⟨i'⟩ : HeckeGen n) ≠ ⟨i'''⟩ ∧ (⟨i''⟩ : HeckeGen n) ≠ ⟨i'''⟩ := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    · intro hcon
      have := congrArg HeckeGen.rank hcon
      simp only [HeckeGen.rank] at this
      omega

section

variable {i''' i'' i' i : Fin n}

theorem dw_zw (hi''' : i'''.val + 1 = i''.val) :
    descWord i'' i''' = [(⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)] := by
  rw [descWord_cons hi''' (le_refl _), descWord_self]

theorem dw_yzw (hi'' : i''.val + 1 = i'.val) (hi''' : i'''.val + 1 = i''.val) :
    descWord i' i''' = [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)] := by
  rw [descWord_cons hi'' (by omega), dw_zw hi''']

theorem dw_xyzw (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    descWord i i''' = [(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n),
      (⟨i'''⟩ : HeckeGen n)] := by
  rw [descWord_cons hi' (by omega), dw_yzw hi'' hi''']

theorem dw_yz (hi'' : i''.val + 1 = i'.val) :
    descWord i' i'' = [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] := by
  rw [descWord_cons hi'' (le_refl _), descWord_self]

/-- The Bokut–Shiao rule with top index `i−1` and bottom `i−3`. -/
theorem bs_yw_hrel (hi'' : i''.val + 1 = i'.val) (hi''' : i'''.val + 1 = i''.val)
    (v : Monomial (HeckeGen n)) :
    (bokutShiaoRelation i'' i' i''').relation.coeff v
      = (AlgElement.ofTerms
          [([(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n),
              (⟨i'⟩ : HeckeGen n)], (1 : ℝ)),
           ([(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n),
              (⟨i'''⟩ : HeckeGen n)], -1)]).coeff v := by
  show (AlgElement.ofTerms
    [(bsWord₁ i' i''', (1 : ℝ)), (bsWord₂ i'' i' i''', -1)]).coeff v = _
  rw [bsWord₁, dw_yzw hi'' hi''', bsWord₂, dw_zw hi''']
  rfl

theorem bs_yw_hlm (hi'' : i''.val + 1 = i'.val) (hi''' : i'''.val + 1 = i''.val) :
    (bokutShiaoRelation i'' i' i''').lm (heckeOrder n)
      = [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n),
         (⟨i'⟩ : HeckeGen n)] := by
  rw [bokutShiaoRelation_lm hi'' (by omega), bsWord₁, dw_yzw hi'' hi''']
  rfl

/-- The composition's first rule: top `i`, bottom `i−3`. -/
theorem bs_xw_hrel (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) (v : Monomial (HeckeGen n)) :
    (bokutShiaoRelation i' i i''').relation.coeff v
      = (AlgElement.ofTerms
          [([(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n),
              (⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)], (1 : ℝ)),
           ([(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n),
              (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)], -1)]).coeff v := by
  show (AlgElement.ofTerms
    [(bsWord₁ i i''', (1 : ℝ)), (bsWord₂ i' i i''', -1)]).coeff v = _
  rw [bsWord₁, dw_xyzw hi' hi'' hi''', bsWord₂, dw_yzw hi'' hi''']
  rfl

theorem bs_xw_hlm (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    (bokutShiaoRelation i' i i''').lm (heckeOrder n)
      = [(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n),
         (⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] := by
  rw [bokutShiaoRelation_lm hi' (by omega), bsWord₁, dw_xyzw hi' hi'' hi''']
  rfl

/-- The composition's second rule: top `i`, bottom `i−2`. -/
theorem bs_xz_hrel (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (v : Monomial (HeckeGen n)) :
    (bokutShiaoRelation i' i i'').relation.coeff v
      = (AlgElement.ofTerms
          [([(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n),
              (⟨i⟩ : HeckeGen n)], (1 : ℝ)),
           ([(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n),
              (⟨i''⟩ : HeckeGen n)], -1)]).coeff v := by
  show (AlgElement.ofTerms
    [(bsWord₁ i i'', (1 : ℝ)), (bsWord₂ i' i i'', -1)]).coeff v = _
  rw [bsWord₁, descWord_cons hi' (by omega), dw_yz hi'', bsWord₂, dw_yz hi'']
  rfl

theorem bs_xz_hlm (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val) :
    (bokutShiaoRelation i' i i'').lm (heckeOrder n)
      = [(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n),
         (⟨i⟩ : HeckeGen n)] := by
  rw [bokutShiaoRelation_lm hi' (by omega), bsWord₁, descWord_cons hi' (by omega),
    dw_yz hi'']
  rfl

end

def V0 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)]
def V1 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)]
def V2 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)]
def V3 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)]
def V4 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)]
def V5 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)]
def V6 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)]
def V7 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)]
def V8 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)]
def U0 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
def U1 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
def U2 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
def U3 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
def U4 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
def U5 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
def U6 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)]
def U7 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)]

noncomputable def T0 (i''' i'' i' i : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V0 i''' i'' i' i, (1 : ℝ)), (U0 i''' i'' i' i, -1)]

noncomputable def T1 (i''' i'' i' i : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V1 i''' i'' i' i, (1 : ℝ)), (U0 i''' i'' i' i, -1)]

noncomputable def T2 (i''' i'' i' i : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V2 i''' i'' i' i, (1 : ℝ)), (U0 i''' i'' i' i, -1)]

noncomputable def T3 (i''' i'' i' i : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V2 i''' i'' i' i, (1 : ℝ)), (U1 i''' i'' i' i, -1)]

noncomputable def T4 (i''' i'' i' i : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V2 i''' i'' i' i, (1 : ℝ)), (U2 i''' i'' i' i, -1)]

noncomputable def T5 (i''' i'' i' i : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V2 i''' i'' i' i, (1 : ℝ)), (U3 i''' i'' i' i, -1)]

noncomputable def T6 (i''' i'' i' i : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V2 i''' i'' i' i, (1 : ℝ)), (U4 i''' i'' i' i, -1)]

noncomputable def T7 (i''' i'' i' i : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V2 i''' i'' i' i, (1 : ℝ)), (U5 i''' i'' i' i, -1)]

noncomputable def T8 (i''' i'' i' i : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V2 i''' i'' i' i, (1 : ℝ)), (U6 i''' i'' i' i, -1)]

noncomputable def T9 (i''' i'' i' i : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V2 i''' i'' i' i, (1 : ℝ)), (U7 i''' i'' i' i, -1)]

noncomputable def T10 (i''' i'' i' i : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V3 i''' i'' i' i, (1 : ℝ)), (U7 i''' i'' i' i, -1)]

noncomputable def T11 (i''' i'' i' i : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V4 i''' i'' i' i, (1 : ℝ)), (U7 i''' i'' i' i, -1)]

noncomputable def T12 (i''' i'' i' i : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V5 i''' i'' i' i, (1 : ℝ)), (U7 i''' i'' i' i, -1)]

noncomputable def T13 (i''' i'' i' i : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V6 i''' i'' i' i, (1 : ℝ)), (U7 i''' i'' i' i, -1)]

noncomputable def T14 (i''' i'' i' i : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V7 i''' i'' i' i, (1 : ℝ)), (U7 i''' i'' i' i, -1)]

noncomputable def T15 (i''' i'' i' i : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V8 i''' i'' i' i, (1 : ℝ)), (U7 i''' i'' i' i, -1)]

section

variable (hp : HeckeParams) {i''' i'' i' i : Fin n}

theorem s1 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T0 i''' i'' i' i) (T1 i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (bokutShiaoRelation i'' i' i''') (bokutShiaoRelation_mem hn hp hi'' (by omega))
    (bs_yw_hrel hi'' hi''') (bs_yw_hlm hi'' hi''')
    (by simp [*])
    [] [(U0 i''' i'' i' i, -1)]
    [(⟨i⟩ : HeckeGen n)] [(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] _ _ 1 one_ne_zero (by rfl) (by rfl)
    (by simp [V0, U0, *])

theorem s2 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T1 i''' i'' i' i) (T2 i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (farCommRelation i i'') (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i'' i) (farCommRelation_lm i i'' (by omega))
    (by simp [*])
    [] [(U0 i''' i'' i' i, -1)]
    [] [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] _ _ 1 one_ne_zero (by rfl) (by rfl)
    (by simp [V1, U0, *])

theorem s3 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T2 i''' i'' i' i) (T3 i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (bokutShiaoRelation i'' i' i''') (bokutShiaoRelation_mem hn hp hi'' (by omega))
    (bs_yw_hrel hi'' hi''') (bs_yw_hlm hi'' hi''')
    (by simp [*])
    [(V2 i''' i'' i' i, (1 : ℝ))] []
    [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] [(⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] _ _ (-1) (neg_ne_zero.mpr one_ne_zero) (by rfl) (by rfl)
    (by simp [U0, V2, *])

theorem s4 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T3 i''' i'' i' i) (T4 i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (bokutShiaoRelation i''' i'' i''') (bokutShiaoRelation_mem hn hp hi''' (le_refl _))
    (BraidSelfOverlap.bs_hrel i''' i'' hi''') (BraidSelfOverlap.bs_hlm i''' i'' hi''')
    (by simp [BraidSelfOverlap.wHi, BraidSelfOverlap.wLo, *])
    [(V2 i''' i'' i' i, (1 : ℝ))] []
    [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)] [(⟨i⟩ : HeckeGen n)] _ _ (-1) (neg_ne_zero.mpr one_ne_zero) (by rfl) (by rfl)
    (by simp [U1, V2, *])

theorem s5 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T4 i''' i'' i' i) (T5 i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (farCommRelation i' i''') (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i''' i') (farCommRelation_lm i' i''' (by omega))
    (by simp [*])
    [(V2 i''' i'' i' i, (1 : ℝ))] []
    [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] [(⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] _ _ (-1) (neg_ne_zero.mpr one_ne_zero) (by rfl) (by rfl)
    (by simp [U2, V2, *])

theorem s6 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T5 i''' i'' i' i) (T6 i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (farCommRelation i i'') (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i'' i) (farCommRelation_lm i i'' (by omega))
    (by simp [*])
    [(V2 i''' i'' i' i, (1 : ℝ))] []
    [(⟨i'⟩ : HeckeGen n)] [(⟨i'''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] _ _ (-1) (neg_ne_zero.mpr one_ne_zero) (by rfl) (by rfl)
    (by simp [U3, V2, *])

theorem s7 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T6 i''' i'' i' i) (T7 i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (farCommRelation i i''') (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i''' i) (farCommRelation_lm i i''' (by omega))
    (by simp [*])
    [(V2 i''' i'' i' i, (1 : ℝ))] []
    [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] _ _ (-1) (neg_ne_zero.mpr one_ne_zero) (by rfl) (by rfl)
    (by simp [U4, V2, *])

theorem s8 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T7 i''' i'' i' i) (T8 i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (bokutShiaoRelation i' i i''') (bokutShiaoRelation_mem hn hp hi' (by omega))
    (bs_xw_hrel hi' hi'' hi''') (bs_xw_hlm hi' hi'' hi''')
    (by simp [*])
    [(V2 i''' i'' i' i, (1 : ℝ))] []
    [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)] [] _ _ (-1) (neg_ne_zero.mpr one_ne_zero) (by rfl) (by rfl)
    (by simp [U5, V2, *])

theorem s9 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T8 i''' i'' i' i) (T9 i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (bokutShiaoRelation i'' i' i''') (bokutShiaoRelation_mem hn hp hi'' (by omega))
    (bs_yw_hrel hi'' hi''') (bs_yw_hlm hi'' hi''')
    (by simp [*])
    [(V2 i''' i'' i' i, (1 : ℝ))] []
    [] [(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)] _ _ (-1) (neg_ne_zero.mpr one_ne_zero) (by rfl) (by rfl)
    (by simp [U6, V2, *])

theorem s10 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T9 i''' i'' i' i) (T10 i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (bokutShiaoRelation i' i i''') (bokutShiaoRelation_mem hn hp hi' (by omega))
    (bs_xw_hrel hi' hi'' hi''') (bs_xw_hlm hi' hi'' hi''')
    (by simp [*])
    [] [(U7 i''' i'' i' i, -1)]
    [(⟨i''⟩ : HeckeGen n)] [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] _ _ 1 one_ne_zero (by rfl) (by rfl)
    (by simp [V2, U7, *])

theorem s11 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T10 i''' i'' i' i) (T11 i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (bokutShiaoRelation i'' i' i''') (bokutShiaoRelation_mem hn hp hi'' (by omega))
    (bs_yw_hrel hi'' hi''') (bs_yw_hlm hi'' hi''')
    (by simp [*])
    [] [(U7 i''' i'' i' i, -1)]
    [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] [(⟨i''⟩ : HeckeGen n)] _ _ 1 one_ne_zero (by rfl) (by rfl)
    (by simp [V3, U7, *])

theorem s12 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T11 i''' i'' i' i) (T12 i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (bokutShiaoRelation i''' i'' i''') (bokutShiaoRelation_mem hn hp hi''' (le_refl _))
    (BraidSelfOverlap.bs_hrel i''' i'' hi''') (BraidSelfOverlap.bs_hlm i''' i'' hi''')
    (by simp [BraidSelfOverlap.wHi, BraidSelfOverlap.wLo, *])
    [] [(U7 i''' i'' i' i, -1)]
    [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)] [] _ _ 1 one_ne_zero (by rfl) (by rfl)
    (by simp [V4, U7, *])

theorem s13 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T12 i''' i'' i' i) (T13 i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (farCommRelation i' i''') (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i''' i') (farCommRelation_lm i' i''' (by omega))
    (by simp [*])
    [] [(U7 i''' i'' i' i, -1)]
    [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] [(⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)] _ _ 1 one_ne_zero (by rfl) (by rfl)
    (by simp [V5, U7, *])

theorem s14 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T13 i''' i'' i' i) (T14 i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (farCommRelation i i'') (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i'' i) (farCommRelation_lm i i'' (by omega))
    (by simp [*])
    [] [(U7 i''' i'' i' i, -1)]
    [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)] [(⟨i'''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)] _ _ 1 one_ne_zero (by rfl) (by rfl)
    (by simp [V6, U7, *])

theorem s15 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T14 i''' i'' i' i) (T15 i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (farCommRelation i i''') (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i''' i) (farCommRelation_lm i i''' (by omega))
    (by simp [*])
    [] [(U7 i''' i'' i' i, -1)]
    [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)] _ _ 1 one_ne_zero (by rfl) (by rfl)
    (by simp [V7, U7, *])
end

theorem T15_isZero (i''' i'' i' i : Fin n) : (T15 i''' i'' i' i).isZero := by
  intro m
  simp only [T15, V8, U7, AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil,
    decide_eq_true_eq]
  split_ifs <;>
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  ring

/-- The composition of the rule at depth `i−3` with the rule at depth `i−2`,
overlapping in the trailing `σᵢ`. -/
noncomputable def oc (i''' i'' i' i : Fin n) (hi' : i'.val + 1 = i.val)
    (hi'' : i''.val + 1 = i'.val) (hi''' : i'''.val + 1 = i''.val) :
    OverlapComposition (HeckeGen n) ℝ (heckeOrder n) where
  rule₁ := bokutShiaoRelation i' i i'''
  rule₂ := bokutShiaoRelation i' i i''
  left := [(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n),
           (⟨i'''⟩ : HeckeGen n)]
  overlap := [⟨i⟩]
  right := [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
  lm₁_decomp := by rw [bs_xw_hlm hi' hi'' hi''']; rfl
  lm₂_decomp := by rw [bs_xz_hlm hi' hi'']; rfl
  overlap_nonempty := by simp

/-- **The S-polynomial.** -/
theorem oc_spoly_coeff {i''' i'' i' i : Fin n} (hi' : i'.val + 1 = i.val)
    (hi'' : i''.val + 1 = i'.val) (hi''' : i'''.val + 1 = i''.val)
    (m : Monomial (HeckeGen n)) :
    (oc i''' i'' i' i hi' hi'' hi''').spoly.coeff m = (T0 i''' i'' i' i).coeff m := by
  show (bokutShiaoRelation i' i i'').lc (heckeOrder n)
      * (AlgElement.contextMul [] (bokutShiaoRelation i' i i''').relation
          [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]).coeff m
    - (bokutShiaoRelation i' i i''').lc (heckeOrder n)
      * (AlgElement.contextMul
          [(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n),
           (⟨i'''⟩ : HeckeGen n)]
          (bokutShiaoRelation i' i i'').relation []).coeff m
    = _
  rw [bokutShiaoRelation_lc hi' (by omega), bokutShiaoRelation_lc hi' (by omega),
    one_mul, one_mul,
    AlgElement.contextMul_coeff_congr []
      [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
      (bs_xw_hrel hi' hi'' hi''') m,
    AlgElement.contextMul_coeff_congr
      [(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n),
       (⟨i'''⟩ : HeckeGen n)] [] (bs_xz_hrel hi' hi'') m]
  simp only [T0, V0, U0, AlgElement.contextMul_ofTerms_coeff, List.map_cons,
    List.map_nil, List.nil_append, List.append_nil, List.cons_append,
    AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil, decide_eq_true_eq]
  split_ifs <;>
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

/-- **Fifteen steps, to zero, with no quadratic rule anywhere.** -/
theorem resolves (hp : HeckeParams) {i''' i'' i' i : Fin n} (hn : 0 < n)
    (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (oc i''' i'' i' i hi' hi'' hi''').spoly nf ∧ nf.isZero := by
  refine reducesToZero_congr ⟨T15 i''' i'' i' i,
    ⟨(MultiStepReduction.refl (T0 i''' i'' i' i))
      |>.step (s1 hp hn hi' hi'' hi''') |>.step (s2 hp hn hi' hi'' hi''')
      |>.step (s3 hp hn hi' hi'' hi''') |>.step (s4 hp hn hi' hi'' hi''')
      |>.step (s5 hp hn hi' hi'' hi''') |>.step (s6 hp hn hi' hi'' hi''')
      |>.step (s7 hp hn hi' hi'' hi''') |>.step (s8 hp hn hi' hi'' hi''')
      |>.step (s9 hp hn hi' hi'' hi''') |>.step (s10 hp hn hi' hi'' hi''')
      |>.step (s11 hp hn hi' hi'' hi''') |>.step (s12 hp hn hi' hi'' hi''')
      |>.step (s13 hp hn hi' hi'' hi''') |>.step (s14 hp hn hi' hi'' hi''')
      |>.step (s15 hp hn hi' hi'' hi'''),
      isNormalForm_of_isZero (T15_isZero i''' i'' i' i)⟩, T15_isZero i''' i'' i' i⟩ ?_
  intro m
  exact oc_spoly_coeff hi' hi'' hi''' m

end BokutShiaoCornerUneq

/-! ## §4ab  Depths `i−2` and `i−3` — the mirror of §4aa, and not its mirror image

`(a, b) = (2, 3)`: the depths of §4aa the other way round. That does **not**
transpose the chain — §4aa needs no quadratic rule at all and runs in fifteen
steps, this one needs two and runs in nineteen. The asymmetry is real: the two
depths enter the S-polynomial in different positions,

    spoly = D₁ σᵢ₋₁ σᵢ E₂  −  σᵢ₋₁ D₁ E₂ σᵢ

so swapping them is not a symmetry of the problem.

With `x = σᵢ`, `y = σᵢ₋₁`, `z = σᵢ₋₂`, `w = σᵢ₋₃`, here `D₁ = xyz` and
`E₂ = yzw`:

    spoly = x y z y x y z w  −  y x y z y z w x

Seventeen of the nineteen steps apply a two-word monic rule and go through
`monicStep`; the two quadratic ones, at steps 4 and 7, are written out and are
where `h` enters. It leaves at step 11, where `z y x z y z w` and `z y z x y z w`
carry `h` with opposite signs — the same cancellation shape as §4z, and again the
pair is carried unmerged rather than costing a step.

Nine rules occur: the braid rule at each of the three adjacent pairs, all three
far-commutations, the Bokut–Shiao rule at `(i−2,i−1,i−3)`, and the composition's
own two rules. Every helper they need was already proved in §4aa. -/

namespace BokutShiaoCornerLow

variable {n : ℕ}

def A0 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)]
def A1 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)]
def A2 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)]
def A3 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)]
def A4 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)]
def A5 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)]
def A6 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)]
def A7 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)]
def A8 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)]
def B0 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
def B1 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
def B2 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
def B3 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
def B4 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
def B5 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)]
def B6 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)]
def B7 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
def B8 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
def B9 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
def B10 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)]
def B11 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)]

noncomputable def S0 (_hp : HeckeParams) (i''' i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(A0 i''' i'' i' i, (1 : ℝ)),
     (B0 i''' i'' i' i, -1)]

noncomputable def S1 (_hp : HeckeParams) (i''' i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(A1 i''' i'' i' i, (1 : ℝ)),
     (B0 i''' i'' i' i, -1)]

noncomputable def S2 (_hp : HeckeParams) (i''' i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(A2 i''' i'' i' i, (1 : ℝ)),
     (B0 i''' i'' i' i, -1)]

noncomputable def S3 (_hp : HeckeParams) (i''' i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(A2 i''' i'' i' i, (1 : ℝ)),
     (B1 i''' i'' i' i, -1)]

noncomputable def S4 (hp : HeckeParams) (i''' i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(A2 i''' i'' i' i, (1 : ℝ)),
     (B2 i''' i'' i' i, -(hp.q - hp.q⁻¹)),
     (B3 i''' i'' i' i, -1)]

noncomputable def S5 (hp : HeckeParams) (i''' i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(A3 i''' i'' i' i, (1 : ℝ)),
     (B2 i''' i'' i' i, -(hp.q - hp.q⁻¹)),
     (B3 i''' i'' i' i, -1)]

noncomputable def S6 (hp : HeckeParams) (i''' i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(A4 i''' i'' i' i, (1 : ℝ)),
     (B2 i''' i'' i' i, -(hp.q - hp.q⁻¹)),
     (B3 i''' i'' i' i, -1)]

noncomputable def S7 (hp : HeckeParams) (i''' i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(A5 i''' i'' i' i, hp.q - hp.q⁻¹),
     (A6 i''' i'' i' i, 1),
     (B2 i''' i'' i' i, -(hp.q - hp.q⁻¹)),
     (B3 i''' i'' i' i, -1)]

noncomputable def S8 (hp : HeckeParams) (i''' i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(A5 i''' i'' i' i, hp.q - hp.q⁻¹),
     (A6 i''' i'' i' i, 1),
     (B4 i''' i'' i' i, -(hp.q - hp.q⁻¹)),
     (B3 i''' i'' i' i, -1)]

noncomputable def S9 (hp : HeckeParams) (i''' i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(A5 i''' i'' i' i, hp.q - hp.q⁻¹),
     (A6 i''' i'' i' i, 1),
     (B5 i''' i'' i' i, -(hp.q - hp.q⁻¹)),
     (B3 i''' i'' i' i, -1)]

noncomputable def S10 (hp : HeckeParams) (i''' i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(A5 i''' i'' i' i, hp.q - hp.q⁻¹),
     (A6 i''' i'' i' i, 1),
     (B6 i''' i'' i' i, -(hp.q - hp.q⁻¹)),
     (B3 i''' i'' i' i, -1)]

noncomputable def S11 (hp : HeckeParams) (i''' i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(B6 i''' i'' i' i, hp.q - hp.q⁻¹),
     (A6 i''' i'' i' i, 1),
     (B6 i''' i'' i' i, -(hp.q - hp.q⁻¹)),
     (B3 i''' i'' i' i, -1)]

noncomputable def S12 (hp : HeckeParams) (i''' i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(B6 i''' i'' i' i, hp.q - hp.q⁻¹),
     (A6 i''' i'' i' i, 1),
     (B6 i''' i'' i' i, -(hp.q - hp.q⁻¹)),
     (B7 i''' i'' i' i, -1)]

noncomputable def S13 (hp : HeckeParams) (i''' i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(B6 i''' i'' i' i, hp.q - hp.q⁻¹),
     (A6 i''' i'' i' i, 1),
     (B6 i''' i'' i' i, -(hp.q - hp.q⁻¹)),
     (B8 i''' i'' i' i, -1)]

noncomputable def S14 (hp : HeckeParams) (i''' i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(B6 i''' i'' i' i, hp.q - hp.q⁻¹),
     (A6 i''' i'' i' i, 1),
     (B6 i''' i'' i' i, -(hp.q - hp.q⁻¹)),
     (B9 i''' i'' i' i, -1)]

noncomputable def S15 (hp : HeckeParams) (i''' i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(B6 i''' i'' i' i, hp.q - hp.q⁻¹),
     (A6 i''' i'' i' i, 1),
     (B6 i''' i'' i' i, -(hp.q - hp.q⁻¹)),
     (B10 i''' i'' i' i, -1)]

noncomputable def S16 (hp : HeckeParams) (i''' i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(B6 i''' i'' i' i, hp.q - hp.q⁻¹),
     (A6 i''' i'' i' i, 1),
     (B6 i''' i'' i' i, -(hp.q - hp.q⁻¹)),
     (B11 i''' i'' i' i, -1)]

noncomputable def S17 (hp : HeckeParams) (i''' i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(B6 i''' i'' i' i, hp.q - hp.q⁻¹),
     (A7 i''' i'' i' i, 1),
     (B6 i''' i'' i' i, -(hp.q - hp.q⁻¹)),
     (B11 i''' i'' i' i, -1)]

noncomputable def S18 (hp : HeckeParams) (i''' i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(B6 i''' i'' i' i, hp.q - hp.q⁻¹),
     (A8 i''' i'' i' i, 1),
     (B6 i''' i'' i' i, -(hp.q - hp.q⁻¹)),
     (B11 i''' i'' i' i, -1)]

noncomputable def S19 (hp : HeckeParams) (i''' i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(B6 i''' i'' i' i, hp.q - hp.q⁻¹),
     (B11 i''' i'' i' i, 1),
     (B6 i''' i'' i' i, -(hp.q - hp.q⁻¹)),
     (B11 i''' i'' i' i, -1)]

section

variable (hp : HeckeParams) {i''' i'' i' i : Fin n}

theorem c1 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (S0 hp i''' i'' i' i) (S1 hp i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (bokutShiaoRelation i'' i' i'') (bokutShiaoRelation_mem hn hp hi'' (le_refl _))
    (BraidSelfOverlap.bs_hrel i'' i' hi'') (BraidSelfOverlap.bs_hlm i'' i' hi'')
    (by simp [BraidSelfOverlap.wHi, BraidSelfOverlap.wLo, *])
    [] [(B0 i''' i'' i' i, -1)]
    [(⟨i⟩ : HeckeGen n)] [(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)] _ _ (1 : ℝ) one_ne_zero (by rfl) (by rfl)
    (by simp [A0, B0, *])

theorem c2 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (S1 hp i''' i'' i' i) (S2 hp i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (farCommRelation i i'') (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i'' i) (farCommRelation_lm i i'' (by omega))
    (by simp [*])
    [] [(B0 i''' i'' i' i, -1)]
    [] [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)] _ _ (1 : ℝ) one_ne_zero (by rfl) (by rfl)
    (by simp [A1, B0, *])

theorem c3 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (S2 hp i''' i'' i' i) (S3 hp i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (bokutShiaoRelation i'' i' i'') (bokutShiaoRelation_mem hn hp hi'' (le_refl _))
    (BraidSelfOverlap.bs_hrel i'' i' hi'') (BraidSelfOverlap.bs_hlm i'' i' hi'')
    (by simp [BraidSelfOverlap.wHi, BraidSelfOverlap.wLo, *])
    [(A2 i''' i'' i' i, (1 : ℝ))] []
    [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] [(⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] _ _ (-1) (neg_ne_zero.mpr one_ne_zero) (by rfl) (by rfl)
    (by simp [B0, A2, *])

theorem c5 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (S4 hp i''' i'' i' i) (S5 hp i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (bokutShiaoRelation i' i i'') (bokutShiaoRelation_mem hn hp hi' (by omega))
    (BokutShiaoCornerUneq.bs_xz_hrel hi' hi'') (BokutShiaoCornerUneq.bs_xz_hlm hi' hi'')
    (by simp [*])
    [] [(B2 i''' i'' i' i, -(hp.q - hp.q⁻¹)), (B3 i''' i'' i' i, -1)]
    [(⟨i''⟩ : HeckeGen n)] [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)] _ _ (1 : ℝ) one_ne_zero (by rfl) (by rfl)
    (by simp [A2, B2, B3, *])

theorem c6 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (S5 hp i''' i'' i' i) (S6 hp i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (bokutShiaoRelation i'' i' i'') (bokutShiaoRelation_mem hn hp hi'' (le_refl _))
    (BraidSelfOverlap.bs_hrel i'' i' hi'') (BraidSelfOverlap.bs_hlm i'' i' hi'')
    (by simp [BraidSelfOverlap.wHi, BraidSelfOverlap.wLo, *])
    [] [(B2 i''' i'' i' i, -(hp.q - hp.q⁻¹)), (B3 i''' i'' i' i, -1)]
    [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] [(⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)] _ _ (1 : ℝ) one_ne_zero (by rfl) (by rfl)
    (by simp [A3, B2, B3, *])

theorem c8 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (S7 hp i''' i'' i' i) (S8 hp i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  have hh := hp.h_ne_zero
  exact monicStep hn hp (farCommRelation i i'') (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i'' i) (farCommRelation_lm i i'' (by omega))
    (by simp [*])
    [(A5 i''' i'' i' i, hp.q - hp.q⁻¹), (A6 i''' i'' i' i, 1)] [(B3 i''' i'' i' i, -1)]
    [(⟨i'⟩ : HeckeGen n)] [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] _ _ (-(hp.q - hp.q⁻¹)) (neg_ne_zero.mpr hh) (by rfl) (by rfl)
    (by simp [B2, A5, A6, B3, *])

theorem c9 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (S8 hp i''' i'' i' i) (S9 hp i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  have hh := hp.h_ne_zero
  exact monicStep hn hp (bokutShiaoRelation i' i i''') (bokutShiaoRelation_mem hn hp hi' (by omega))
    (BokutShiaoCornerUneq.bs_xw_hrel hi' hi'' hi''') (BokutShiaoCornerUneq.bs_xw_hlm hi' hi'' hi''')
    (by simp [*])
    [(A5 i''' i'' i' i, hp.q - hp.q⁻¹), (A6 i''' i'' i' i, 1)] [(B3 i''' i'' i' i, -1)]
    [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] [] _ _ (-(hp.q - hp.q⁻¹)) (neg_ne_zero.mpr hh) (by rfl) (by rfl)
    (by simp [B4, A5, A6, B3, *])

theorem c10 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (S9 hp i''' i'' i' i) (S10 hp i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  have hh := hp.h_ne_zero
  exact monicStep hn hp (bokutShiaoRelation i'' i' i'') (bokutShiaoRelation_mem hn hp hi'' (le_refl _))
    (BraidSelfOverlap.bs_hrel i'' i' hi'') (BraidSelfOverlap.bs_hlm i'' i' hi'')
    (by simp [BraidSelfOverlap.wHi, BraidSelfOverlap.wLo, *])
    [(A5 i''' i'' i' i, hp.q - hp.q⁻¹), (A6 i''' i'' i' i, 1)] [(B3 i''' i'' i' i, -1)]
    [] [(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)] _ _ (-(hp.q - hp.q⁻¹)) (neg_ne_zero.mpr hh) (by rfl) (by rfl)
    (by simp [B5, A5, A6, B3, *])

theorem c11 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (S10 hp i''' i'' i' i) (S11 hp i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  have hh := hp.h_ne_zero
  exact monicStep hn hp (farCommRelation i i'') (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i'' i) (farCommRelation_lm i i'' (by omega))
    (by simp [*])
    [] [(A6 i''' i'' i' i, 1), (B6 i''' i'' i' i, -(hp.q - hp.q⁻¹)), (B3 i''' i'' i' i, -1)]
    [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)] [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)] _ _ (hp.q - hp.q⁻¹) hh (by rfl) (by rfl)
    (by simp [A5, A6, B3, B6, *])

theorem c12 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (S11 hp i''' i'' i' i) (S12 hp i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (farCommRelation i' i''') (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i''' i') (farCommRelation_lm i' i''' (by omega))
    (by simp [*])
    [(B6 i''' i'' i' i, hp.q - hp.q⁻¹), (A6 i''' i'' i' i, 1), (B6 i''' i'' i' i, -(hp.q - hp.q⁻¹))] []
    [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] [(⟨i⟩ : HeckeGen n)] _ _ (-1) (neg_ne_zero.mpr one_ne_zero) (by rfl) (by rfl)
    (by simp [B3, A6, B6, *])

theorem c13 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (S12 hp i''' i'' i' i) (S13 hp i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (farCommRelation i i'') (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i'' i) (farCommRelation_lm i i'' (by omega))
    (by simp [*])
    [(B6 i''' i'' i' i, hp.q - hp.q⁻¹), (A6 i''' i'' i' i, 1), (B6 i''' i'' i' i, -(hp.q - hp.q⁻¹))] []
    [(⟨i'⟩ : HeckeGen n)] [(⟨i'''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] _ _ (-1) (neg_ne_zero.mpr one_ne_zero) (by rfl) (by rfl)
    (by simp [B7, A6, B6, *])

theorem c14 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (S13 hp i''' i'' i' i) (S14 hp i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (farCommRelation i i''') (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i''' i) (farCommRelation_lm i i''' (by omega))
    (by simp [*])
    [(B6 i''' i'' i' i, hp.q - hp.q⁻¹), (A6 i''' i'' i' i, 1), (B6 i''' i'' i' i, -(hp.q - hp.q⁻¹))] []
    [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] _ _ (-1) (neg_ne_zero.mpr one_ne_zero) (by rfl) (by rfl)
    (by simp [B8, A6, B6, *])

theorem c15 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (S14 hp i''' i'' i' i) (S15 hp i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (bokutShiaoRelation i' i i') (bokutShiaoRelation_mem hn hp hi' (le_refl _))
    (BraidSelfOverlap.bs_hrel i' i hi') (BraidSelfOverlap.bs_hlm i' i hi')
    (by simp [BraidSelfOverlap.wHi, BraidSelfOverlap.wLo, *])
    [(B6 i''' i'' i' i, hp.q - hp.q⁻¹), (A6 i''' i'' i' i, 1), (B6 i''' i'' i' i, -(hp.q - hp.q⁻¹))] []
    [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)] [] _ _ (-1) (neg_ne_zero.mpr one_ne_zero) (by rfl) (by rfl)
    (by simp [B9, A6, B6, *])

theorem c16 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (S15 hp i''' i'' i' i) (S16 hp i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (bokutShiaoRelation i'' i' i''') (bokutShiaoRelation_mem hn hp hi'' (by omega))
    (BokutShiaoCornerUneq.bs_yw_hrel hi'' hi''') (BokutShiaoCornerUneq.bs_yw_hlm hi'' hi''')
    (by simp [*])
    [(B6 i''' i'' i' i, hp.q - hp.q⁻¹), (A6 i''' i'' i' i, 1), (B6 i''' i'' i' i, -(hp.q - hp.q⁻¹))] []
    [] [(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)] _ _ (-1) (neg_ne_zero.mpr one_ne_zero) (by rfl) (by rfl)
    (by simp [B10, A6, B6, *])

theorem c17 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (S16 hp i''' i'' i' i) (S17 hp i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (farCommRelation i' i''') (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i''' i') (farCommRelation_lm i' i''' (by omega))
    (by simp [*])
    [(B6 i''' i'' i' i, hp.q - hp.q⁻¹)] [(B6 i''' i'' i' i, -(hp.q - hp.q⁻¹)), (B11 i''' i'' i' i, -1)]
    [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] [] _ _ 1 one_ne_zero (by rfl) (by rfl)
    (by simp [A6, B11, B6, *])

theorem c18 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (S17 hp i''' i'' i' i) (S18 hp i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (farCommRelation i i'') (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i'' i) (farCommRelation_lm i i'' (by omega))
    (by simp [*])
    [(B6 i''' i'' i' i, hp.q - hp.q⁻¹)] [(B6 i''' i'' i' i, -(hp.q - hp.q⁻¹)), (B11 i''' i'' i' i, -1)]
    [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)] [(⟨i'''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)] _ _ 1 one_ne_zero (by rfl) (by rfl)
    (by simp [A7, B11, B6, *])

theorem c19 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (S18 hp i''' i'' i' i) (S19 hp i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (farCommRelation i i''') (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i''' i) (farCommRelation_lm i i''' (by omega))
    (by simp [*])
    [(B6 i''' i'' i' i, hp.q - hp.q⁻¹)] [(B6 i''' i'' i' i, -(hp.q - hp.q⁻¹)), (B11 i''' i'' i' i, -1)]
    [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] [(⟨i'⟩ : HeckeGen n)] _ _ 1 one_ne_zero (by rfl) (by rfl)
    (by simp [A8, B11, B6, *])
end

section

variable (hp : HeckeParams) {i''' i'' i' i : Fin n}

/-- Step 4 — the quadratic rule at `i−2`, on the square the braid step left. -/
theorem c4 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (S3 hp i''' i'' i' i) (S4 hp i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzy := hyz.symm
  have hv : (S3 hp i''' i'' i' i).coeff
      ([(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)]
        ++ (heckeRelation i'' hp).lm (heckeOrder n)
        ++ [(⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]) = -1 := by
    rw [heckeRelation_lm, show ([(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n),
        (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)] ++ [(⟨i''⟩ : HeckeGen n), ⟨i''⟩]
        ++ [(⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]) = B1 i''' i'' i' i from rfl]
    simp [S3, A2, B1, AlgElement.ofTerms_coeff, *]
  refine ⟨heckeRelation i'' hp, heckeRelation_mem hn hp i'',
    [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)],
    [(⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)], -1, ?_, ?_, ?_⟩
  · rw [hv]; norm_num
  · rw [hv, heckeRelation_lc]; ring
  · intro m
    show _ = _ - (-1 : ℝ) * (AlgElement.contextMul
      [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)]
      (heckeRelation i'' hp).relation
      [(⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]).coeff m
    simp only [S3, S4, A2, B1, B2, B3, heckeRelation,
      AlgElement.contextMul_ofTerms_coeff, List.map_cons, List.map_nil, List.nil_append,
      List.cons_append, AlgElement.ofTerms_coeff, List.filter_cons,
      List.filter_nil, decide_eq_true_eq]
    split_ifs <;>
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

/-- Step 7 — the quadratic rule at `i−2` again, on the other square. -/
theorem c7 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (S6 hp i''' i'' i' i) (S7 hp i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzy := hyz.symm
  have hv : (S6 hp i''' i'' i' i).coeff
      ([(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n),
        (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)]
        ++ (heckeRelation i'' hp).lm (heckeOrder n) ++ [(⟨i'''⟩ : HeckeGen n)]) = 1 := by
    rw [heckeRelation_lm, show ([(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n),
        (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)]
        ++ [(⟨i''⟩ : HeckeGen n), ⟨i''⟩] ++ [(⟨i'''⟩ : HeckeGen n)]) = A4 i''' i'' i' i
      from rfl]
    simp [S6, A4, B2, B3, AlgElement.ofTerms_coeff, *]
  refine ⟨heckeRelation i'' hp, heckeRelation_mem hn hp i'',
    [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n),
     (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)], [(⟨i'''⟩ : HeckeGen n)], 1, ?_, ?_, ?_⟩
  · rw [hv]; norm_num
  · rw [hv, heckeRelation_lc]; ring
  · intro m
    show _ = _ - (1 : ℝ) * (AlgElement.contextMul
      [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n),
       (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)]
      (heckeRelation i'' hp).relation [(⟨i'''⟩ : HeckeGen n)]).coeff m
    simp only [S6, S7, A4, A5, A6, B2, B3, heckeRelation,
      AlgElement.contextMul_ofTerms_coeff, List.map_cons, List.map_nil, List.nil_append,
      List.cons_append, AlgElement.ofTerms_coeff, List.filter_cons,
      List.filter_nil, decide_eq_true_eq]
    split_ifs <;>
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

end

theorem S19_isZero (hp : HeckeParams) (i''' i'' i' i : Fin n) :
    (S19 hp i''' i'' i' i).isZero := by
  intro m
  simp only [S19, AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil,
    decide_eq_true_eq]
  split_ifs <;>
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

/-- The composition of the rule at depth `i−2` with the rule at depth `i−3`. -/
noncomputable def oc (i''' i'' i' i : Fin n) (hi' : i'.val + 1 = i.val)
    (hi'' : i''.val + 1 = i'.val) (hi''' : i'''.val + 1 = i''.val) :
    OverlapComposition (HeckeGen n) ℝ (heckeOrder n) where
  rule₁ := bokutShiaoRelation i' i i''
  rule₂ := bokutShiaoRelation i' i i'''
  left := [(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)]
  overlap := [⟨i⟩]
  right := [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n),
            (⟨i⟩ : HeckeGen n)]
  lm₁_decomp := by rw [BokutShiaoCornerUneq.bs_xz_hlm hi' hi'']; rfl
  lm₂_decomp := by rw [BokutShiaoCornerUneq.bs_xw_hlm hi' hi'' hi''']; rfl
  overlap_nonempty := by simp

/-- **The S-polynomial.** -/
theorem oc_spoly_coeff (hp : HeckeParams) {i''' i'' i' i : Fin n}
    (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) (m : Monomial (HeckeGen n)) :
    (oc i''' i'' i' i hi' hi'' hi''').spoly.coeff m = (S0 hp i''' i'' i' i).coeff m := by
  show (bokutShiaoRelation i' i i''').lc (heckeOrder n)
      * (AlgElement.contextMul [] (bokutShiaoRelation i' i i'').relation
          [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n),
           (⟨i⟩ : HeckeGen n)]).coeff m
    - (bokutShiaoRelation i' i i'').lc (heckeOrder n)
      * (AlgElement.contextMul
          [(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)]
          (bokutShiaoRelation i' i i''').relation []).coeff m
    = _
  rw [bokutShiaoRelation_lc hi' (by omega), bokutShiaoRelation_lc hi' (by omega),
    one_mul, one_mul,
    AlgElement.contextMul_coeff_congr []
      [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n),
       (⟨i⟩ : HeckeGen n)] (BokutShiaoCornerUneq.bs_xz_hrel hi' hi'') m,
    AlgElement.contextMul_coeff_congr
      [(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] []
      (BokutShiaoCornerUneq.bs_xw_hrel hi' hi'' hi''') m]
  simp only [S0, A0, B0, AlgElement.contextMul_ofTerms_coeff, List.map_cons,
    List.map_nil, List.nil_append, List.append_nil, List.cons_append,
    AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil, decide_eq_true_eq]
  split_ifs <;>
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

/-- **Nineteen steps, to zero.** -/
theorem resolves (hp : HeckeParams) {i''' i'' i' i : Fin n} (hn : 0 < n)
    (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (oc i''' i'' i' i hi' hi'' hi''').spoly nf ∧ nf.isZero := by
  refine reducesToZero_congr ⟨S19 hp i''' i'' i' i,
    ⟨(MultiStepReduction.refl (S0 hp i''' i'' i' i))
      |>.step (c1 hp hn hi' hi'' hi''') |>.step (c2 hp hn hi' hi'' hi''')
      |>.step (c3 hp hn hi' hi'' hi''') |>.step (c4 hp hn hi' hi'' hi''')
      |>.step (c5 hp hn hi' hi'' hi''') |>.step (c6 hp hn hi' hi'' hi''')
      |>.step (c7 hp hn hi' hi'' hi''') |>.step (c8 hp hn hi' hi'' hi''')
      |>.step (c9 hp hn hi' hi'' hi''') |>.step (c10 hp hn hi' hi'' hi''')
      |>.step (c11 hp hn hi' hi'' hi''') |>.step (c12 hp hn hi' hi'' hi''')
      |>.step (c13 hp hn hi' hi'' hi''') |>.step (c14 hp hn hi' hi'' hi''')
      |>.step (c15 hp hn hi' hi'' hi''') |>.step (c16 hp hn hi' hi'' hi''')
      |>.step (c17 hp hn hi' hi'' hi''') |>.step (c18 hp hn hi' hi'' hi''')
      |>.step (c19 hp hn hi' hi'' hi'''),
      isNormalForm_of_isZero (S19_isZero hp i''' i'' i' i)⟩, S19_isZero hp i''' i'' i' i⟩ ?_
  intro m
  exact oc_spoly_coeff hp hi' hi'' hi''' m

end BokutShiaoCornerLow

/-! ## §4ac  Both depths at `i−3` — the last composition, and the longest

`(a, b) = (3, 3)`, twenty-five steps: the largest single obligation in the arc,
and the one that closes the `n = 4` enumeration. Structurally it is §4z at one
more level of depth — the Bokut–Shiao rule against itself, both depths pinned at
`i − 3` — and it inherits §4z's shape exactly: two quadratic steps, an `h` that
enters there and cancels in the middle, and everything else a two-word monic
rule.

With `x = σᵢ`, `y = σᵢ₋₁`, `z = σᵢ₋₂`, `w = σᵢ₋₃`, `descWord i j₁ = xyzw` and
`descWord i−1 j₂ = yzw`:

    spoly = x y z w y x y z w  −  y x y z w y z w x

Twenty-three of the twenty-five steps go through `monicStep`; the two quadratic
ones are at steps 5 and 9, both at `σᵢ₋₃`, and `h` cancels at step 17 where
`z y z x w y z w` and `z y z w x y z w` meet with opposite signs.

Its length is not a sign of extra difficulty — reducing the two terms separately
takes 12 and 13 steps, and 12 + 13 = 25. Every corner case is exactly the sum of
its two reductions; this one just has the longest pair. -/

namespace BokutShiaoCornerDeep

variable {n : ℕ}

def C0 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)]
def C1 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)]
def C2 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)]
def C3 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)]
def C4 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)]
def C5 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)]
def C6 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)]
def C7 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)]
def C8 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)]
def C9 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)]
def C10 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)]
def C11 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)]
def D0 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
def D1 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
def D2 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
def D3 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
def D4 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
def D5 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
def D6 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
def D7 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
def D8 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)]
def D9 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)]
def D10 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
def D11 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
def D12 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
def D13 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)]
def D14 (i''' i'' i' i : Fin n) : Monomial (HeckeGen n) := [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)]

noncomputable def T0 (_hp : HeckeParams) (i''' i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(C0 i''' i'' i' i, (1 : ℝ)),
     (D0 i''' i'' i' i, -1)]

noncomputable def T1 (_hp : HeckeParams) (i''' i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(C1 i''' i'' i' i, (1 : ℝ)),
     (D0 i''' i'' i' i, -1)]

noncomputable def T2 (_hp : HeckeParams) (i''' i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(C2 i''' i'' i' i, (1 : ℝ)),
     (D0 i''' i'' i' i, -1)]

noncomputable def T3 (_hp : HeckeParams) (i''' i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(C2 i''' i'' i' i, (1 : ℝ)),
     (D1 i''' i'' i' i, -1)]

noncomputable def T4 (_hp : HeckeParams) (i''' i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(C2 i''' i'' i' i, (1 : ℝ)),
     (D2 i''' i'' i' i, -1)]

noncomputable def T5 (hp : HeckeParams) (i''' i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(C2 i''' i'' i' i, (1 : ℝ)),
     (D3 i''' i'' i' i, -(hp.q - hp.q⁻¹)),
     (D4 i''' i'' i' i, -1)]

noncomputable def T6 (hp : HeckeParams) (i''' i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(C3 i''' i'' i' i, (1 : ℝ)),
     (D3 i''' i'' i' i, -(hp.q - hp.q⁻¹)),
     (D4 i''' i'' i' i, -1)]

noncomputable def T7 (hp : HeckeParams) (i''' i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(C4 i''' i'' i' i, (1 : ℝ)),
     (D3 i''' i'' i' i, -(hp.q - hp.q⁻¹)),
     (D4 i''' i'' i' i, -1)]

noncomputable def T8 (hp : HeckeParams) (i''' i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(C5 i''' i'' i' i, (1 : ℝ)),
     (D3 i''' i'' i' i, -(hp.q - hp.q⁻¹)),
     (D4 i''' i'' i' i, -1)]

noncomputable def T9 (hp : HeckeParams) (i''' i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(C6 i''' i'' i' i, hp.q - hp.q⁻¹),
     (C7 i''' i'' i' i, 1),
     (D3 i''' i'' i' i, -(hp.q - hp.q⁻¹)),
     (D4 i''' i'' i' i, -1)]

noncomputable def T10 (hp : HeckeParams) (i''' i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(C6 i''' i'' i' i, hp.q - hp.q⁻¹),
     (C7 i''' i'' i' i, 1),
     (D5 i''' i'' i' i, -(hp.q - hp.q⁻¹)),
     (D4 i''' i'' i' i, -1)]

noncomputable def T11 (hp : HeckeParams) (i''' i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(C6 i''' i'' i' i, hp.q - hp.q⁻¹),
     (C7 i''' i'' i' i, 1),
     (D6 i''' i'' i' i, -(hp.q - hp.q⁻¹)),
     (D4 i''' i'' i' i, -1)]

noncomputable def T12 (hp : HeckeParams) (i''' i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(C6 i''' i'' i' i, hp.q - hp.q⁻¹),
     (C7 i''' i'' i' i, 1),
     (D7 i''' i'' i' i, -(hp.q - hp.q⁻¹)),
     (D4 i''' i'' i' i, -1)]

noncomputable def T13 (hp : HeckeParams) (i''' i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(C6 i''' i'' i' i, hp.q - hp.q⁻¹),
     (C7 i''' i'' i' i, 1),
     (D8 i''' i'' i' i, -(hp.q - hp.q⁻¹)),
     (D4 i''' i'' i' i, -1)]

noncomputable def T14 (hp : HeckeParams) (i''' i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(C6 i''' i'' i' i, hp.q - hp.q⁻¹),
     (C7 i''' i'' i' i, 1),
     (D9 i''' i'' i' i, -(hp.q - hp.q⁻¹)),
     (D4 i''' i'' i' i, -1)]

noncomputable def T15 (hp : HeckeParams) (i''' i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(C8 i''' i'' i' i, hp.q - hp.q⁻¹),
     (C7 i''' i'' i' i, 1),
     (D9 i''' i'' i' i, -(hp.q - hp.q⁻¹)),
     (D4 i''' i'' i' i, -1)]

noncomputable def T16 (hp : HeckeParams) (i''' i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(C9 i''' i'' i' i, hp.q - hp.q⁻¹),
     (C7 i''' i'' i' i, 1),
     (D9 i''' i'' i' i, -(hp.q - hp.q⁻¹)),
     (D4 i''' i'' i' i, -1)]

noncomputable def T17 (hp : HeckeParams) (i''' i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(D9 i''' i'' i' i, hp.q - hp.q⁻¹),
     (C7 i''' i'' i' i, 1),
     (D9 i''' i'' i' i, -(hp.q - hp.q⁻¹)),
     (D4 i''' i'' i' i, -1)]

noncomputable def T18 (hp : HeckeParams) (i''' i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(D9 i''' i'' i' i, hp.q - hp.q⁻¹),
     (C7 i''' i'' i' i, 1),
     (D9 i''' i'' i' i, -(hp.q - hp.q⁻¹)),
     (D10 i''' i'' i' i, -1)]

noncomputable def T19 (hp : HeckeParams) (i''' i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(D9 i''' i'' i' i, hp.q - hp.q⁻¹),
     (C7 i''' i'' i' i, 1),
     (D9 i''' i'' i' i, -(hp.q - hp.q⁻¹)),
     (D11 i''' i'' i' i, -1)]

noncomputable def T20 (hp : HeckeParams) (i''' i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(D9 i''' i'' i' i, hp.q - hp.q⁻¹),
     (C7 i''' i'' i' i, 1),
     (D9 i''' i'' i' i, -(hp.q - hp.q⁻¹)),
     (D12 i''' i'' i' i, -1)]

noncomputable def T21 (hp : HeckeParams) (i''' i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(D9 i''' i'' i' i, hp.q - hp.q⁻¹),
     (C7 i''' i'' i' i, 1),
     (D9 i''' i'' i' i, -(hp.q - hp.q⁻¹)),
     (D13 i''' i'' i' i, -1)]

noncomputable def T22 (hp : HeckeParams) (i''' i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(D9 i''' i'' i' i, hp.q - hp.q⁻¹),
     (C7 i''' i'' i' i, 1),
     (D9 i''' i'' i' i, -(hp.q - hp.q⁻¹)),
     (D14 i''' i'' i' i, -1)]

noncomputable def T23 (hp : HeckeParams) (i''' i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(D9 i''' i'' i' i, hp.q - hp.q⁻¹),
     (C10 i''' i'' i' i, 1),
     (D9 i''' i'' i' i, -(hp.q - hp.q⁻¹)),
     (D14 i''' i'' i' i, -1)]

noncomputable def T24 (hp : HeckeParams) (i''' i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(D9 i''' i'' i' i, hp.q - hp.q⁻¹),
     (C11 i''' i'' i' i, 1),
     (D9 i''' i'' i' i, -(hp.q - hp.q⁻¹)),
     (D14 i''' i'' i' i, -1)]

noncomputable def T25 (hp : HeckeParams) (i''' i'' i' i : Fin n) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(D9 i''' i'' i' i, hp.q - hp.q⁻¹),
     (D14 i''' i'' i' i, 1),
     (D9 i''' i'' i' i, -(hp.q - hp.q⁻¹)),
     (D14 i''' i'' i' i, -1)]

section

variable (hp : HeckeParams) {i''' i'' i' i : Fin n}

theorem d1 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T0 hp i''' i'' i' i) (T1 hp i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (bokutShiaoRelation i'' i' i''') (bokutShiaoRelation_mem hn hp hi'' (by omega))
    (BokutShiaoCornerUneq.bs_yw_hrel hi'' hi''') (BokutShiaoCornerUneq.bs_yw_hlm hi'' hi''')
    (by simp [*])
    [] [(D0 i''' i'' i' i, -1)]
    [(⟨i⟩ : HeckeGen n)] [(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)] _ _ (1 : ℝ) one_ne_zero (by rfl) (by rfl)
    (by simp [C0, D0, *])

theorem d2 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T1 hp i''' i'' i' i) (T2 hp i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (farCommRelation i i'') (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i'' i) (farCommRelation_lm i i'' (by omega))
    (by simp [*])
    [] [(D0 i''' i'' i' i, -1)]
    [] [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)] _ _ (1 : ℝ) one_ne_zero (by rfl) (by rfl)
    (by simp [C1, D0, *])

theorem d3 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T2 hp i''' i'' i' i) (T3 hp i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (bokutShiaoRelation i'' i' i''') (bokutShiaoRelation_mem hn hp hi'' (by omega))
    (BokutShiaoCornerUneq.bs_yw_hrel hi'' hi''') (BokutShiaoCornerUneq.bs_yw_hlm hi'' hi''')
    (by simp [*])
    [(C2 i''' i'' i' i, (1 : ℝ))] []
    [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] [(⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] _ _ (-1) (neg_ne_zero.mpr one_ne_zero) (by rfl) (by rfl)
    (by simp [D0, C2, *])

theorem d4 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T3 hp i''' i'' i' i) (T4 hp i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (bokutShiaoRelation i''' i'' i''') (bokutShiaoRelation_mem hn hp hi''' (le_refl _))
    (BraidSelfOverlap.bs_hrel i''' i'' hi''') (BraidSelfOverlap.bs_hlm i''' i'' hi''')
    (by simp [BraidSelfOverlap.wHi, BraidSelfOverlap.wLo, *])
    [(C2 i''' i'' i' i, (1 : ℝ))] []
    [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)] [(⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] _ _ (-1) (neg_ne_zero.mpr one_ne_zero) (by rfl) (by rfl)
    (by simp [D1, C2, *])

theorem d6 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T5 hp i''' i'' i' i) (T6 hp i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (bokutShiaoRelation i' i i''') (bokutShiaoRelation_mem hn hp hi' (by omega))
    (BokutShiaoCornerUneq.bs_xw_hrel hi' hi'' hi''') (BokutShiaoCornerUneq.bs_xw_hlm hi' hi'' hi''')
    (by simp [*])
    [] [(D3 i''' i'' i' i, -(hp.q - hp.q⁻¹)), (D4 i''' i'' i' i, -1)]
    [(⟨i''⟩ : HeckeGen n)] [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)] _ _ (1 : ℝ) one_ne_zero (by rfl) (by rfl)
    (by simp [C2, D3, D4, *])

theorem d7 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T6 hp i''' i'' i' i) (T7 hp i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (bokutShiaoRelation i'' i' i''') (bokutShiaoRelation_mem hn hp hi'' (by omega))
    (BokutShiaoCornerUneq.bs_yw_hrel hi'' hi''') (BokutShiaoCornerUneq.bs_yw_hlm hi'' hi''')
    (by simp [*])
    [] [(D3 i''' i'' i' i, -(hp.q - hp.q⁻¹)), (D4 i''' i'' i' i, -1)]
    [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] [(⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)] _ _ (1 : ℝ) one_ne_zero (by rfl) (by rfl)
    (by simp [C3, D3, D4, *])

theorem d8 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T7 hp i''' i'' i' i) (T8 hp i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (bokutShiaoRelation i''' i'' i''') (bokutShiaoRelation_mem hn hp hi''' (le_refl _))
    (BraidSelfOverlap.bs_hrel i''' i'' hi''') (BraidSelfOverlap.bs_hlm i''' i'' hi''')
    (by simp [BraidSelfOverlap.wHi, BraidSelfOverlap.wLo, *])
    [] [(D3 i''' i'' i' i, -(hp.q - hp.q⁻¹)), (D4 i''' i'' i' i, -1)]
    [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)] [(⟨i'''⟩ : HeckeGen n)] _ _ (1 : ℝ) one_ne_zero (by rfl) (by rfl)
    (by simp [C4, D3, D4, *])

theorem d10 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T9 hp i''' i'' i' i) (T10 hp i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  have hh := hp.h_ne_zero
  exact monicStep hn hp (farCommRelation i' i''') (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i''' i') (farCommRelation_lm i' i''' (by omega))
    (by simp [*])
    [(C6 i''' i'' i' i, hp.q - hp.q⁻¹), (C7 i''' i'' i' i, 1)] [(D4 i''' i'' i' i, -1)]
    [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] [(⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] _ _ (-(hp.q - hp.q⁻¹)) (neg_ne_zero.mpr hh) (by rfl) (by rfl)
    (by simp [D3, C6, C7, D4, *])

theorem d11 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T10 hp i''' i'' i' i) (T11 hp i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  have hh := hp.h_ne_zero
  exact monicStep hn hp (farCommRelation i i'') (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i'' i) (farCommRelation_lm i i'' (by omega))
    (by simp [*])
    [(C6 i''' i'' i' i, hp.q - hp.q⁻¹), (C7 i''' i'' i' i, 1)] [(D4 i''' i'' i' i, -1)]
    [(⟨i'⟩ : HeckeGen n)] [(⟨i'''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] _ _ (-(hp.q - hp.q⁻¹)) (neg_ne_zero.mpr hh) (by rfl) (by rfl)
    (by simp [D5, C6, C7, D4, *])

theorem d12 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T11 hp i''' i'' i' i) (T12 hp i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  have hh := hp.h_ne_zero
  exact monicStep hn hp (farCommRelation i i''') (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i''' i) (farCommRelation_lm i i''' (by omega))
    (by simp [*])
    [(C6 i''' i'' i' i, hp.q - hp.q⁻¹), (C7 i''' i'' i' i, 1)] [(D4 i''' i'' i' i, -1)]
    [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] _ _ (-(hp.q - hp.q⁻¹)) (neg_ne_zero.mpr hh) (by rfl) (by rfl)
    (by simp [D6, C6, C7, D4, *])

theorem d13 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T12 hp i''' i'' i' i) (T13 hp i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  have hh := hp.h_ne_zero
  exact monicStep hn hp (bokutShiaoRelation i' i i''') (bokutShiaoRelation_mem hn hp hi' (by omega))
    (BokutShiaoCornerUneq.bs_xw_hrel hi' hi'' hi''') (BokutShiaoCornerUneq.bs_xw_hlm hi' hi'' hi''')
    (by simp [*])
    [(C6 i''' i'' i' i, hp.q - hp.q⁻¹), (C7 i''' i'' i' i, 1)] [(D4 i''' i'' i' i, -1)]
    [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)] [] _ _ (-(hp.q - hp.q⁻¹)) (neg_ne_zero.mpr hh) (by rfl) (by rfl)
    (by simp [D7, C6, C7, D4, *])

theorem d14 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T13 hp i''' i'' i' i) (T14 hp i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  have hh := hp.h_ne_zero
  exact monicStep hn hp (bokutShiaoRelation i'' i' i''') (bokutShiaoRelation_mem hn hp hi'' (by omega))
    (BokutShiaoCornerUneq.bs_yw_hrel hi'' hi''') (BokutShiaoCornerUneq.bs_yw_hlm hi'' hi''')
    (by simp [*])
    [(C6 i''' i'' i' i, hp.q - hp.q⁻¹), (C7 i''' i'' i' i, 1)] [(D4 i''' i'' i' i, -1)]
    [] [(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)] _ _ (-(hp.q - hp.q⁻¹)) (neg_ne_zero.mpr hh) (by rfl) (by rfl)
    (by simp [D8, C6, C7, D4, *])

theorem d15 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T14 hp i''' i'' i' i) (T15 hp i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  have hh := hp.h_ne_zero
  exact monicStep hn hp (farCommRelation i' i''') (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i''' i') (farCommRelation_lm i' i''' (by omega))
    (by simp [*])
    [] [(C7 i''' i'' i' i, 1), (D9 i''' i'' i' i, -(hp.q - hp.q⁻¹)), (D4 i''' i'' i' i, -1)]
    [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] [(⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)] _ _ (hp.q - hp.q⁻¹) hh (by rfl) (by rfl)
    (by simp [C6, C7, D4, D9, *])

theorem d16 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T15 hp i''' i'' i' i) (T16 hp i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  have hh := hp.h_ne_zero
  exact monicStep hn hp (farCommRelation i i'') (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i'' i) (farCommRelation_lm i i'' (by omega))
    (by simp [*])
    [] [(C7 i''' i'' i' i, 1), (D9 i''' i'' i' i, -(hp.q - hp.q⁻¹)), (D4 i''' i'' i' i, -1)]
    [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)] [(⟨i'''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)] _ _ (hp.q - hp.q⁻¹) hh (by rfl) (by rfl)
    (by simp [C8, C7, D4, D9, *])

theorem d17 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T16 hp i''' i'' i' i) (T17 hp i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  have hh := hp.h_ne_zero
  exact monicStep hn hp (farCommRelation i i''') (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i''' i) (farCommRelation_lm i i''' (by omega))
    (by simp [*])
    [] [(C7 i''' i'' i' i, 1), (D9 i''' i'' i' i, -(hp.q - hp.q⁻¹)), (D4 i''' i'' i' i, -1)]
    [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)] _ _ (hp.q - hp.q⁻¹) hh (by rfl) (by rfl)
    (by simp [C9, C7, D4, D9, *])

theorem d18 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T17 hp i''' i'' i' i) (T18 hp i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (farCommRelation i' i''') (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i''' i') (farCommRelation_lm i' i''' (by omega))
    (by simp [*])
    [(D9 i''' i'' i' i, hp.q - hp.q⁻¹), (C7 i''' i'' i' i, 1), (D9 i''' i'' i' i, -(hp.q - hp.q⁻¹))] []
    [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] [(⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] _ _ (-1) (neg_ne_zero.mpr one_ne_zero) (by rfl) (by rfl)
    (by simp [D4, C7, D9, *])

theorem d19 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T18 hp i''' i'' i' i) (T19 hp i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (farCommRelation i i'') (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i'' i) (farCommRelation_lm i i'' (by omega))
    (by simp [*])
    [(D9 i''' i'' i' i, hp.q - hp.q⁻¹), (C7 i''' i'' i' i, 1), (D9 i''' i'' i' i, -(hp.q - hp.q⁻¹))] []
    [(⟨i'⟩ : HeckeGen n)] [(⟨i'''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] _ _ (-1) (neg_ne_zero.mpr one_ne_zero) (by rfl) (by rfl)
    (by simp [D10, C7, D9, *])

theorem d20 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T19 hp i''' i'' i' i) (T20 hp i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (farCommRelation i i''') (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i''' i) (farCommRelation_lm i i''' (by omega))
    (by simp [*])
    [(D9 i''' i'' i' i, hp.q - hp.q⁻¹), (C7 i''' i'' i' i, 1), (D9 i''' i'' i' i, -(hp.q - hp.q⁻¹))] []
    [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] _ _ (-1) (neg_ne_zero.mpr one_ne_zero) (by rfl) (by rfl)
    (by simp [D11, C7, D9, *])

theorem d21 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T20 hp i''' i'' i' i) (T21 hp i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (bokutShiaoRelation i' i i'') (bokutShiaoRelation_mem hn hp hi' (by omega))
    (BokutShiaoCornerUneq.bs_xz_hrel hi' hi'') (BokutShiaoCornerUneq.bs_xz_hlm hi' hi'')
    (by simp [*])
    [(D9 i''' i'' i' i, hp.q - hp.q⁻¹), (C7 i''' i'' i' i, 1), (D9 i''' i'' i' i, -(hp.q - hp.q⁻¹))] []
    [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)] [] _ _ (-1) (neg_ne_zero.mpr one_ne_zero) (by rfl) (by rfl)
    (by simp [D12, C7, D9, *])

theorem d22 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T21 hp i''' i'' i' i) (T22 hp i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (bokutShiaoRelation i'' i' i''') (bokutShiaoRelation_mem hn hp hi'' (by omega))
    (BokutShiaoCornerUneq.bs_yw_hrel hi'' hi''') (BokutShiaoCornerUneq.bs_yw_hlm hi'' hi''')
    (by simp [*])
    [(D9 i''' i'' i' i, hp.q - hp.q⁻¹), (C7 i''' i'' i' i, 1), (D9 i''' i'' i' i, -(hp.q - hp.q⁻¹))] []
    [] [(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] _ _ (-1) (neg_ne_zero.mpr one_ne_zero) (by rfl) (by rfl)
    (by simp [D13, C7, D9, *])

theorem d23 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T22 hp i''' i'' i' i) (T23 hp i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (farCommRelation i' i''') (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i''' i') (farCommRelation_lm i' i''' (by omega))
    (by simp [*])
    [(D9 i''' i'' i' i, hp.q - hp.q⁻¹)] [(D9 i''' i'' i' i, -(hp.q - hp.q⁻¹)), (D14 i''' i'' i' i, -1)]
    [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] [(⟨i''⟩ : HeckeGen n)] _ _ 1 one_ne_zero (by rfl) (by rfl)
    (by simp [C7, D14, D9, *])

theorem d24 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T23 hp i''' i'' i' i) (T24 hp i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (farCommRelation i i'') (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i'' i) (farCommRelation_lm i i'' (by omega))
    (by simp [*])
    [(D9 i''' i'' i' i, hp.q - hp.q⁻¹)] [(D9 i''' i'' i' i, -(hp.q - hp.q⁻¹)), (D14 i''' i'' i' i, -1)]
    [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)] [(⟨i'''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] _ _ 1 one_ne_zero (by rfl) (by rfl)
    (by simp [C10, D14, D9, *])

theorem d25 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T24 hp i''' i'' i' i) (T25 hp i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (farCommRelation i i''') (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i''' i) (farCommRelation_lm i i''' (by omega))
    (by simp [*])
    [(D9 i''' i'' i' i, hp.q - hp.q⁻¹)] [(D9 i''' i'' i' i, -(hp.q - hp.q⁻¹)), (D14 i''' i'' i' i, -1)]
    [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] _ _ 1 one_ne_zero (by rfl) (by rfl)
    (by simp [C11, D14, D9, *])
end

section

variable (hp : HeckeParams) {i''' i'' i' i : Fin n}

/-- Step 5 — the quadratic rule at `i−3`. -/
theorem d5 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T4 hp i''' i'' i' i) (T5 hp i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzy := hyz.symm
  have hv : (T4 hp i''' i'' i' i).coeff
      ([(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n),
        (⟨i'⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)]
        ++ (heckeRelation i''' hp).lm (heckeOrder n) ++ [(⟨i⟩ : HeckeGen n)]) = -1 := by
    rw [heckeRelation_lm, show ([(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n),
        (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n),
        (⟨i''⟩ : HeckeGen n)] ++ [(⟨i'''⟩ : HeckeGen n), ⟨i'''⟩]
        ++ [(⟨i⟩ : HeckeGen n)]) = D2 i''' i'' i' i from rfl]
    simp [T4, C2, D2, AlgElement.ofTerms_coeff, *]
  refine ⟨heckeRelation i''' hp, heckeRelation_mem hn hp i''',
    [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n),
     (⟨i'⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)],
    [(⟨i⟩ : HeckeGen n)], -1, ?_, ?_, ?_⟩
  · rw [hv]; norm_num
  · rw [hv, heckeRelation_lc]; ring
  · intro m
    show _ = _ - (-1 : ℝ) * (AlgElement.contextMul
      [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n),
       (⟨i'⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)]
      (heckeRelation i''' hp).relation [(⟨i⟩ : HeckeGen n)]).coeff m
    simp only [T4, T5, C2, D2, D3, D4, heckeRelation,
      AlgElement.contextMul_ofTerms_coeff, List.map_cons, List.map_nil, List.nil_append,
      List.cons_append, AlgElement.ofTerms_coeff, List.filter_cons,
      List.filter_nil, decide_eq_true_eq]
    split_ifs <;>
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

/-- Step 9 — the quadratic rule at `i−3` again. -/
theorem d9 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T8 hp i''' i'' i' i) (T9 hp i''' i'' i' i) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ := BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzy := hyz.symm
  have hv : (T8 hp i''' i'' i' i).coeff
      ([(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n),
        (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n),
        (⟨i''⟩ : HeckeGen n)]
        ++ (heckeRelation i''' hp).lm (heckeOrder n) ++ []) = 1 := by
    rw [heckeRelation_lm, show ([(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n),
        (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n),
        (⟨i'''⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)]
        ++ [(⟨i'''⟩ : HeckeGen n), ⟨i'''⟩] ++ []) = C5 i''' i'' i' i from rfl]
    simp [T8, C5, D3, D4, AlgElement.ofTerms_coeff, *]
  refine ⟨heckeRelation i''' hp, heckeRelation_mem hn hp i''',
    [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n),
     (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n),
     (⟨i''⟩ : HeckeGen n)], [], 1, ?_, ?_, ?_⟩
  · rw [hv]; norm_num
  · rw [hv, heckeRelation_lc]; ring
  · intro m
    show _ = _ - (1 : ℝ) * (AlgElement.contextMul
      [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n),
       (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n),
       (⟨i''⟩ : HeckeGen n)] (heckeRelation i''' hp).relation []).coeff m
    simp only [T8, T9, C5, C6, C7, D3, D4, heckeRelation,
      AlgElement.contextMul_ofTerms_coeff, List.map_cons, List.map_nil, List.nil_append,
      List.append_nil, List.cons_append, AlgElement.ofTerms_coeff, List.filter_cons,
      List.filter_nil, decide_eq_true_eq]
    split_ifs <;>
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

end

theorem T25_isZero (hp : HeckeParams) (i''' i'' i' i : Fin n) :
    (T25 hp i''' i'' i' i).isZero := by
  intro m
  simp only [T25, AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil,
    decide_eq_true_eq]
  split_ifs <;>
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

/-- The rule at depth `i−3` against itself. -/
noncomputable def oc (i''' i'' i' i : Fin n) (hi' : i'.val + 1 = i.val)
    (hi'' : i''.val + 1 = i'.val) (hi''' : i'''.val + 1 = i''.val) :
    OverlapComposition (HeckeGen n) ℝ (heckeOrder n) where
  rule₁ := bokutShiaoRelation i' i i'''
  rule₂ := bokutShiaoRelation i' i i'''
  left := [(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n),
           (⟨i'''⟩ : HeckeGen n)]
  overlap := [⟨i⟩]
  right := [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n),
            (⟨i⟩ : HeckeGen n)]
  lm₁_decomp := by rw [BokutShiaoCornerUneq.bs_xw_hlm hi' hi'' hi''']; rfl
  lm₂_decomp := by rw [BokutShiaoCornerUneq.bs_xw_hlm hi' hi'' hi''']; rfl
  overlap_nonempty := by simp

/-- **The S-polynomial.** -/
theorem oc_spoly_coeff (hp : HeckeParams) {i''' i'' i' i : Fin n}
    (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) (m : Monomial (HeckeGen n)) :
    (oc i''' i'' i' i hi' hi'' hi''').spoly.coeff m = (T0 hp i''' i'' i' i).coeff m := by
  show (bokutShiaoRelation i' i i''').lc (heckeOrder n)
      * (AlgElement.contextMul [] (bokutShiaoRelation i' i i''').relation
          [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n),
           (⟨i⟩ : HeckeGen n)]).coeff m
    - (bokutShiaoRelation i' i i''').lc (heckeOrder n)
      * (AlgElement.contextMul
          [(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n),
           (⟨i'''⟩ : HeckeGen n)]
          (bokutShiaoRelation i' i i''').relation []).coeff m
    = _
  rw [bokutShiaoRelation_lc hi' (by omega), one_mul, one_mul,
    AlgElement.contextMul_coeff_congr []
      [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n),
       (⟨i⟩ : HeckeGen n)] (BokutShiaoCornerUneq.bs_xw_hrel hi' hi'' hi''') m,
    AlgElement.contextMul_coeff_congr
      [(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n),
       (⟨i'''⟩ : HeckeGen n)] [] (BokutShiaoCornerUneq.bs_xw_hrel hi' hi'' hi''') m]
  simp only [T0, C0, D0, AlgElement.contextMul_ofTerms_coeff, List.map_cons,
    List.map_nil, List.nil_append, List.append_nil, List.cons_append,
    AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil, decide_eq_true_eq]
  split_ifs <;>
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

/-- **Twenty-five steps, to zero** — the last composition of the `n = 4`
enumeration. -/
theorem resolves (hp : HeckeParams) {i''' i'' i' i : Fin n} (hn : 0 < n)
    (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (oc i''' i'' i' i hi' hi'' hi''').spoly nf ∧ nf.isZero := by
  refine reducesToZero_congr ⟨T25 hp i''' i'' i' i,
    ⟨(MultiStepReduction.refl (T0 hp i''' i'' i' i))
      |>.step (d1 hp hn hi' hi'' hi''') |>.step (d2 hp hn hi' hi'' hi''')
      |>.step (d3 hp hn hi' hi'' hi''') |>.step (d4 hp hn hi' hi'' hi''')
      |>.step (d5 hp hn hi' hi'' hi''') |>.step (d6 hp hn hi' hi'' hi''')
      |>.step (d7 hp hn hi' hi'' hi''') |>.step (d8 hp hn hi' hi'' hi''')
      |>.step (d9 hp hn hi' hi'' hi''') |>.step (d10 hp hn hi' hi'' hi''')
      |>.step (d11 hp hn hi' hi'' hi''') |>.step (d12 hp hn hi' hi'' hi''')
      |>.step (d13 hp hn hi' hi'' hi''') |>.step (d14 hp hn hi' hi'' hi''')
      |>.step (d15 hp hn hi' hi'' hi''') |>.step (d16 hp hn hi' hi'' hi''')
      |>.step (d17 hp hn hi' hi'' hi''') |>.step (d18 hp hn hi' hi'' hi''')
      |>.step (d19 hp hn hi' hi'' hi''') |>.step (d20 hp hn hi' hi'' hi''')
      |>.step (d21 hp hn hi' hi'' hi''') |>.step (d22 hp hn hi' hi'' hi''')
      |>.step (d23 hp hn hi' hi'' hi''') |>.step (d24 hp hn hi' hi'' hi''')
      |>.step (d25 hp hn hi' hi'' hi'''),
      isNormalForm_of_isZero (T25_isZero hp i''' i'' i' i)⟩, T25_isZero hp i''' i'' i' i⟩ ?_
  intro m
  exact oc_spoly_coeff hp hi' hi'' hi''' m

end BokutShiaoCornerDeep

/-! ## §4ad  `B × B` at general depth: the whole `b = 2` column

§4z–§4ac closed the Bokut–Shiao-against-Bokut–Shiao corner at four fixed depths,
`(a, b) ∈ {(2,2), (3,2), (2,3), (3,3)}`, writing `a = i − j₁` and `b = i − j₂`.
Those are cases, not a family. The chain length is *quadratic* in the depths —
`2ab − a² + 5a + 1` steps when `a ≤ b`, `b² + 3b + 5` when `a > b` — so no fixed
script covers the corner, and the general statement needs an induction on both.

This section takes the first genuinely general slice: **`b = 2`, and `a`
arbitrary**. It is the tractable half, because in the `a > b` regime the length
does not depend on `a` at all — the extra depth rides along inertly rather than
contributing work. That is precisely what the proof exhibits. Writing

    x = σᵢ,   y = σᵢ₋₁,   z = σᵢ₋₂,   u = σᵢ₋₃,   E = descWord (i−3) j

so that `descWord i j = x y z E`, every one of the seventeen words in the chain
has the shape

    (explicit prefix) ++ E ++ (explicit suffix)

and `E` is never inspected — not by a rule, not by a distinctness obligation.
The chain is fifteen steps at every depth, all of them monic, so `monicStep`
(§4x) discharges the lot and the deformation parameter `h` never appears.

The only hypothesis on the depth is `j ≤ i − 3`, so this **subsumes §4aa**, which
is the case `j = i − 3` (there `E = [σᵢ₋₃]`). §4aa is kept rather than replaced
because its chain is the one the confluence engine produces at that depth: when
`j = i − 3` the rule used at steps 5 and 13 degenerates to the braid word, and
the engine picks the Yang–Baxter rule sharing that leading monomial — a rule of
leading coefficient `−1`, which is why §4aa reads differently step for step.
Both rules are in the completed system and both chains are valid.

Six rules occur. Three are Bokut–Shiao at the general bottom `j`, with tops `i`,
`i−1` and `i−2`; one is the fixed-depth Bokut–Shiao at `(i−2, i−1, i−3)` (§4aa's,
reused); and three are far-commutations, `σᵢσᵢ₋₂`, `σᵢσᵢ₋₃` and `σᵢ₋₁σᵢ₋₃`.
Every distinctness obligation is settled by a first, second, third or fourth
letter among the four generators, which is what leaves the depth free.

**Why fifteen.** Reducing the two terms of the S-polynomial separately takes 8
and 7 steps, and 8 + 7 = 15: as in every other corner case, the chain is exactly
the two independent reductions with no shared intermediate to cut. Here that
split is visible in the stage list — `V0 ⋯ V8` is the first term's reduction,
`U0 ⋯ U7` the second's, and they meet at `V8 = U7`. -/

namespace BokutShiaoCornerDepth

variable {n : ℕ}

section

variable {i''' i'' i' i j : Fin n}

/-- The run with its top letter split off. -/
theorem dw_y (hi'' : i''.val + 1 = i'.val) (hi''' : i'''.val + 1 = i''.val)
    (hj : j.val ≤ i'''.val) :
    descWord i' j = (⟨i'⟩ : HeckeGen n) :: (⟨i''⟩ : HeckeGen n) :: descWord i''' j := by
  rw [descWord_cons hi'' (by omega), descWord_cons hi''' hj]

/-- The run with its top two letters split off. -/
theorem dw_x (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) (hj : j.val ≤ i'''.val) :
    descWord i j = (⟨i⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n) :: (⟨i''⟩ : HeckeGen n) :: descWord i''' j := by
  rw [descWord_cons hi' (by omega), dw_y hi'' hi''' hj]

/-- The Bokut–Shiao rule with top `i` and the general bottom `j`. -/
theorem bs_x_hrel (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) (hj : j.val ≤ i'''.val)
    (v : Monomial (HeckeGen n)) :
    (bokutShiaoRelation i' i j).relation.coeff v
      = (AlgElement.ofTerms
          [([(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] ++ descWord i''' j ++ [(⟨i⟩ : HeckeGen n)], (1 : ℝ)),
           ([(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] ++ descWord i''' j, -1)]).coeff v := by
  show (AlgElement.ofTerms
    [(bsWord₁ i j, (1 : ℝ)), (bsWord₂ i' i j, -1)]).coeff v = _
  rw [bsWord₁, dw_x hi' hi'' hi''' hj, bsWord₂, dw_y hi'' hi''' hj]
  rfl

theorem bs_x_hlm (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) (hj : j.val ≤ i'''.val) :
    (bokutShiaoRelation i' i j).lm (heckeOrder n)
      = [(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] ++ descWord i''' j ++ [(⟨i⟩ : HeckeGen n)] := by
  rw [bokutShiaoRelation_lm hi' (by omega), bsWord₁, dw_x hi' hi'' hi''' hj]
  rfl

/-- The Bokut–Shiao rule with top `i−1` and the general bottom `j`. -/
theorem bs_y_hrel (hi'' : i''.val + 1 = i'.val) (hi''' : i'''.val + 1 = i''.val)
    (hj : j.val ≤ i'''.val)
    (v : Monomial (HeckeGen n)) :
    (bokutShiaoRelation i'' i' j).relation.coeff v
      = (AlgElement.ofTerms
          [([(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] ++ descWord i''' j ++ [(⟨i'⟩ : HeckeGen n)], (1 : ℝ)),
           ([(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] ++ descWord i''' j, -1)]).coeff v := by
  show (AlgElement.ofTerms
    [(bsWord₁ i' j, (1 : ℝ)), (bsWord₂ i'' i' j, -1)]).coeff v = _
  rw [bsWord₁, dw_y hi'' hi''' hj, bsWord₂, descWord_cons hi''' hj]
  rfl

theorem bs_y_hlm (hi'' : i''.val + 1 = i'.val) (hi''' : i'''.val + 1 = i''.val)
    (hj : j.val ≤ i'''.val) :
    (bokutShiaoRelation i'' i' j).lm (heckeOrder n)
      = [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] ++ descWord i''' j ++ [(⟨i'⟩ : HeckeGen n)] := by
  rw [bokutShiaoRelation_lm hi'' (by omega), bsWord₁, dw_y hi'' hi''' hj]
  rfl

/-- The Bokut–Shiao rule with top `i−2` and the general bottom `j`. -/
theorem bs_z_hrel (hi''' : i'''.val + 1 = i''.val) (hj : j.val ≤ i'''.val)
    (v : Monomial (HeckeGen n)) :
    (bokutShiaoRelation i''' i'' j).relation.coeff v
      = (AlgElement.ofTerms
          [([(⟨i''⟩ : HeckeGen n)] ++ descWord i''' j ++ [(⟨i''⟩ : HeckeGen n)], (1 : ℝ)),
           ([(⟨i'''⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] ++ descWord i''' j, -1)]).coeff v := by
  show (AlgElement.ofTerms
    [(bsWord₁ i'' j, (1 : ℝ)), (bsWord₂ i''' i'' j, -1)]).coeff v = _
  rw [bsWord₁, descWord_cons hi''' hj, bsWord₂]
  rfl

theorem bs_z_hlm (hi''' : i'''.val + 1 = i''.val) (hj : j.val ≤ i'''.val) :
    (bokutShiaoRelation i''' i'' j).lm (heckeOrder n)
      = [(⟨i''⟩ : HeckeGen n)] ++ descWord i''' j ++ [(⟨i''⟩ : HeckeGen n)] := by
  rw [bokutShiaoRelation_lm hi''' hj, bsWord₁, descWord_cons hi''' hj]
  rfl

end

def V0 (i''' i'' i' i j : Fin n) : Monomial (HeckeGen n) := [(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] ++ descWord i''' j ++ [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)]
def V1 (i''' i'' i' i j : Fin n) : Monomial (HeckeGen n) := [(⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] ++ descWord i''' j ++ [(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)]
def V2 (i''' i'' i' i j : Fin n) : Monomial (HeckeGen n) := [(⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] ++ descWord i''' j ++ [(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)]
def V3 (i''' i'' i' i j : Fin n) : Monomial (HeckeGen n) := [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] ++ descWord i''' j ++ [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)]
def V4 (i''' i'' i' i j : Fin n) : Monomial (HeckeGen n) := [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] ++ descWord i''' j ++ [(⟨i''⟩ : HeckeGen n)]
def V5 (i''' i'' i' i j : Fin n) : Monomial (HeckeGen n) := [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] ++ descWord i''' j ++ [(⟨i''⟩ : HeckeGen n)]
def V6 (i''' i'' i' i j : Fin n) : Monomial (HeckeGen n) := [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] ++ descWord i''' j
def V7 (i''' i'' i' i j : Fin n) : Monomial (HeckeGen n) := [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] ++ descWord i''' j
def V8 (i''' i'' i' i j : Fin n) : Monomial (HeckeGen n) := [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] ++ descWord i''' j
def U0 (i''' i'' i' i j : Fin n) : Monomial (HeckeGen n) := [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] ++ descWord i''' j ++ [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
def U1 (i''' i'' i' i j : Fin n) : Monomial (HeckeGen n) := [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] ++ descWord i''' j ++ [(⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
def U2 (i''' i'' i' i j : Fin n) : Monomial (HeckeGen n) := [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] ++ descWord i''' j ++ [(⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
def U3 (i''' i'' i' i j : Fin n) : Monomial (HeckeGen n) := [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] ++ descWord i''' j ++ [(⟨i⟩ : HeckeGen n)]
def U4 (i''' i'' i' i j : Fin n) : Monomial (HeckeGen n) := [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] ++ descWord i''' j ++ [(⟨i⟩ : HeckeGen n)]
def U5 (i''' i'' i' i j : Fin n) : Monomial (HeckeGen n) := [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] ++ descWord i''' j ++ [(⟨i⟩ : HeckeGen n)]
def U6 (i''' i'' i' i j : Fin n) : Monomial (HeckeGen n) := [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] ++ descWord i''' j
def U7 (i''' i'' i' i j : Fin n) : Monomial (HeckeGen n) := [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] ++ descWord i''' j

noncomputable def T0 (i''' i'' i' i j : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V0 i''' i'' i' i j, (1 : ℝ)), (U0 i''' i'' i' i j, -1)]

noncomputable def T1 (i''' i'' i' i j : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V1 i''' i'' i' i j, (1 : ℝ)), (U0 i''' i'' i' i j, -1)]

noncomputable def T2 (i''' i'' i' i j : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V2 i''' i'' i' i j, (1 : ℝ)), (U0 i''' i'' i' i j, -1)]

noncomputable def T3 (i''' i'' i' i j : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V2 i''' i'' i' i j, (1 : ℝ)), (U1 i''' i'' i' i j, -1)]

noncomputable def T4 (i''' i'' i' i j : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V2 i''' i'' i' i j, (1 : ℝ)), (U2 i''' i'' i' i j, -1)]

noncomputable def T5 (i''' i'' i' i j : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V2 i''' i'' i' i j, (1 : ℝ)), (U3 i''' i'' i' i j, -1)]

noncomputable def T6 (i''' i'' i' i j : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V2 i''' i'' i' i j, (1 : ℝ)), (U4 i''' i'' i' i j, -1)]

noncomputable def T7 (i''' i'' i' i j : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V2 i''' i'' i' i j, (1 : ℝ)), (U5 i''' i'' i' i j, -1)]

noncomputable def T8 (i''' i'' i' i j : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V2 i''' i'' i' i j, (1 : ℝ)), (U6 i''' i'' i' i j, -1)]

noncomputable def T9 (i''' i'' i' i j : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V2 i''' i'' i' i j, (1 : ℝ)), (U7 i''' i'' i' i j, -1)]

noncomputable def T10 (i''' i'' i' i j : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V3 i''' i'' i' i j, (1 : ℝ)), (U7 i''' i'' i' i j, -1)]

noncomputable def T11 (i''' i'' i' i j : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V4 i''' i'' i' i j, (1 : ℝ)), (U7 i''' i'' i' i j, -1)]

noncomputable def T12 (i''' i'' i' i j : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V5 i''' i'' i' i j, (1 : ℝ)), (U7 i''' i'' i' i j, -1)]

noncomputable def T13 (i''' i'' i' i j : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V6 i''' i'' i' i j, (1 : ℝ)), (U7 i''' i'' i' i j, -1)]

noncomputable def T14 (i''' i'' i' i j : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V7 i''' i'' i' i j, (1 : ℝ)), (U7 i''' i'' i' i j, -1)]

noncomputable def T15 (i''' i'' i' i j : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V8 i''' i'' i' i j, (1 : ℝ)), (U7 i''' i'' i' i j, -1)]

section

variable (hp : HeckeParams) {i''' i'' i' i j : Fin n}

theorem s1 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) (hj : j.val ≤ i'''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T0 i''' i'' i' i j) (T1 i''' i'' i' i j) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ :=
    BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (bokutShiaoRelation i'' i' j) (bokutShiaoRelation_mem hn hp hi'' (by omega))
    (bs_y_hrel hi'' hi''' hj) (bs_y_hlm hi'' hi''' hj)
    (by simp [*])
    [] [(U0 i''' i'' i' i j, -1)]
    ([(⟨i⟩ : HeckeGen n)]) ([(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)]) _ _ 1 one_ne_zero
    (by simp [V0]) (by simp [V1])
    (by simp [V0, U0, *])

theorem s2 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) (_hj : j.val ≤ i'''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T1 i''' i'' i' i j) (T2 i''' i'' i' i j) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ :=
    BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (farCommRelation i i'') (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i'' i) (farCommRelation_lm i i'' (by omega))
    (by simp [*])
    [] [(U0 i''' i'' i' i j, -1)]
    ([]) ([(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] ++ descWord i''' j ++ [(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)]) _ _ 1 one_ne_zero
    (by simp [V1]) (by simp [V2])
    (by simp [V1, U0, *])

theorem s3 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) (hj : j.val ≤ i'''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T2 i''' i'' i' i j) (T3 i''' i'' i' i j) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ :=
    BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (bokutShiaoRelation i'' i' j) (bokutShiaoRelation_mem hn hp hi'' (by omega))
    (bs_y_hrel hi'' hi''' hj) (bs_y_hlm hi'' hi''' hj)
    (by simp [*])
    [(V2 i''' i'' i' i j, (1 : ℝ))] []
    ([(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]) ([(⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]) _ _ (-1) (neg_ne_zero.mpr one_ne_zero)
    (by simp [U0]) (by simp [U1])
    (by simp [U0, V2, *])

theorem s4 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) (_hj : j.val ≤ i'''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T3 i''' i'' i' i j) (T4 i''' i'' i' i j) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ :=
    BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (farCommRelation i i'') (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i'' i) (farCommRelation_lm i i'' (by omega))
    (by simp [*])
    [(V2 i''' i'' i' i j, (1 : ℝ))] []
    ([(⟨i'⟩ : HeckeGen n)]) ([(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] ++ descWord i''' j ++ [(⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]) _ _ (-1) (neg_ne_zero.mpr one_ne_zero)
    (by simp [U1]) (by simp [U2])
    (by simp [U1, V2, *])

theorem s5 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) (hj : j.val ≤ i'''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T4 i''' i'' i' i j) (T5 i''' i'' i' i j) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ :=
    BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (bokutShiaoRelation i''' i'' j) (bokutShiaoRelation_mem hn hp hi''' hj)
    (bs_z_hrel hi''' hj) (bs_z_hlm hi''' hj)
    (by simp [*])
    [(V2 i''' i'' i' i j, (1 : ℝ))] []
    ([(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)]) ([(⟨i⟩ : HeckeGen n)]) _ _ (-1) (neg_ne_zero.mpr one_ne_zero)
    (by simp [U2]) (by simp [U3])
    (by simp [U2, V2, *])

theorem s6 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) (_hj : j.val ≤ i'''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T5 i''' i'' i' i j) (T6 i''' i'' i' i j) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ :=
    BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (farCommRelation i' i''') (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i''' i') (farCommRelation_lm i' i''' (by omega))
    (by simp [*])
    [(V2 i''' i'' i' i j, (1 : ℝ))] []
    ([(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]) ([(⟨i''⟩ : HeckeGen n)] ++ descWord i''' j ++ [(⟨i⟩ : HeckeGen n)]) _ _ (-1) (neg_ne_zero.mpr one_ne_zero)
    (by simp [U3]) (by simp [U4])
    (by simp [U3, V2, *])

theorem s7 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) (_hj : j.val ≤ i'''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T6 i''' i'' i' i j) (T7 i''' i'' i' i j) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ :=
    BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (farCommRelation i i''') (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i''' i) (farCommRelation_lm i i''' (by omega))
    (by simp [*])
    [(V2 i''' i'' i' i j, (1 : ℝ))] []
    ([(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)]) ([(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] ++ descWord i''' j ++ [(⟨i⟩ : HeckeGen n)]) _ _ (-1) (neg_ne_zero.mpr one_ne_zero)
    (by simp [U4]) (by simp [U5])
    (by simp [U4, V2, *])

theorem s8 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) (hj : j.val ≤ i'''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T7 i''' i'' i' i j) (T8 i''' i'' i' i j) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ :=
    BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (bokutShiaoRelation i' i j) (bokutShiaoRelation_mem hn hp hi' (by omega))
    (bs_x_hrel hi' hi'' hi''' hj) (bs_x_hlm hi' hi'' hi''' hj)
    (by simp [*])
    [(V2 i''' i'' i' i j, (1 : ℝ))] []
    ([(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i'''⟩ : HeckeGen n)]) ([]) _ _ (-1) (neg_ne_zero.mpr one_ne_zero)
    (by simp [U5]) (by simp [U6])
    (by simp [U5, V2, *])

theorem s9 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) (_hj : j.val ≤ i'''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T8 i''' i'' i' i j) (T9 i''' i'' i' i j) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ :=
    BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (bokutShiaoRelation i'' i' i''') (bokutShiaoRelation_mem hn hp hi'' (by omega))
    (BokutShiaoCornerUneq.bs_yw_hrel hi'' hi''') (BokutShiaoCornerUneq.bs_yw_hlm hi'' hi''')
    (by simp [*])
    [(V2 i''' i'' i' i j, (1 : ℝ))] []
    ([]) ([(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] ++ descWord i''' j) _ _ (-1) (neg_ne_zero.mpr one_ne_zero)
    (by simp [U6]) (by simp [U7])
    (by simp [U6, V2, *])

theorem s10 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) (hj : j.val ≤ i'''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T9 i''' i'' i' i j) (T10 i''' i'' i' i j) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ :=
    BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (bokutShiaoRelation i' i j) (bokutShiaoRelation_mem hn hp hi' (by omega))
    (bs_x_hrel hi' hi'' hi''' hj) (bs_x_hlm hi' hi'' hi''' hj)
    (by simp [*])
    [] [(U7 i''' i'' i' i j, -1)]
    ([(⟨i''⟩ : HeckeGen n)]) ([(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)]) _ _ 1 one_ne_zero
    (by simp [V2]) (by simp [V3])
    (by simp [V2, U7, *])

theorem s11 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) (hj : j.val ≤ i'''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T10 i''' i'' i' i j) (T11 i''' i'' i' i j) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ :=
    BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (bokutShiaoRelation i'' i' j) (bokutShiaoRelation_mem hn hp hi'' (by omega))
    (bs_y_hrel hi'' hi''' hj) (bs_y_hlm hi'' hi''' hj)
    (by simp [*])
    [] [(U7 i''' i'' i' i j, -1)]
    ([(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]) ([(⟨i''⟩ : HeckeGen n)]) _ _ 1 one_ne_zero
    (by simp [V3]) (by simp [V4])
    (by simp [V3, U7, *])

theorem s12 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) (_hj : j.val ≤ i'''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T11 i''' i'' i' i j) (T12 i''' i'' i' i j) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ :=
    BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (farCommRelation i i'') (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i'' i) (farCommRelation_lm i i'' (by omega))
    (by simp [*])
    [] [(U7 i''' i'' i' i j, -1)]
    ([(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)]) ([(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] ++ descWord i''' j ++ [(⟨i''⟩ : HeckeGen n)]) _ _ 1 one_ne_zero
    (by simp [V4]) (by simp [V5])
    (by simp [V4, U7, *])

theorem s13 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) (hj : j.val ≤ i'''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T12 i''' i'' i' i j) (T13 i''' i'' i' i j) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ :=
    BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (bokutShiaoRelation i''' i'' j) (bokutShiaoRelation_mem hn hp hi''' hj)
    (bs_z_hrel hi''' hj) (bs_z_hlm hi''' hj)
    (by simp [*])
    [] [(U7 i''' i'' i' i j, -1)]
    ([(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)]) ([]) _ _ 1 one_ne_zero
    (by simp [V5]) (by simp [V6])
    (by simp [V5, U7, *])

theorem s14 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) (_hj : j.val ≤ i'''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T13 i''' i'' i' i j) (T14 i''' i'' i' i j) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ :=
    BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (farCommRelation i' i''') (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i''' i') (farCommRelation_lm i' i''' (by omega))
    (by simp [*])
    [] [(U7 i''' i'' i' i j, -1)]
    ([(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]) ([(⟨i''⟩ : HeckeGen n)] ++ descWord i''' j) _ _ 1 one_ne_zero
    (by simp [V6]) (by simp [V7])
    (by simp [V6, U7, *])

theorem s15 (hn : 0 < n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) (_hj : j.val ≤ i'''.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T14 i''' i'' i' i j) (T15 i''' i'' i' i j) := by
  obtain ⟨hxy, hxz, hxw, hyz, hyw, hzw⟩ :=
    BokutShiaoCornerUneq.gen4_ne hi' hi'' hi'''
  have hyx := hxy.symm
  have hzx := hxz.symm
  have hwx := hxw.symm
  have hzy := hyz.symm
  have hwy := hyw.symm
  have hwz := hzw.symm
  exact monicStep hn hp (farCommRelation i i''') (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i''' i) (farCommRelation_lm i i''' (by omega))
    (by simp [*])
    [] [(U7 i''' i'' i' i j, -1)]
    ([(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)]) ([(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] ++ descWord i''' j) _ _ 1 one_ne_zero
    (by simp [V7]) (by simp [V8])
    (by simp [V7, U7, *])

end

theorem T15_isZero (i''' i'' i' i j : Fin n) : (T15 i''' i'' i' i j).isZero := by
  intro m
  simp only [T15, V8, U7, AlgElement.ofTerms_coeff, List.filter_cons,
    List.filter_nil, decide_eq_true_eq]
  split_ifs <;>
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  ring

/-- The composition of the rule at the general depth `j` with the rule at
depth `i−2`, overlapping in the trailing `σᵢ`. -/
noncomputable def oc (i''' i'' i' i j : Fin n) (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) (hj : j.val ≤ i'''.val) :
    OverlapComposition (HeckeGen n) ℝ (heckeOrder n) where
  rule₁ := bokutShiaoRelation i' i j
  rule₂ := bokutShiaoRelation i' i i''
  left := [(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] ++ descWord i''' j
  overlap := [(⟨i⟩ : HeckeGen n)]
  right := [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
  lm₁_decomp := by rw [bs_x_hlm hi' hi'' hi''' hj]
  lm₂_decomp := by rw [BokutShiaoCornerUneq.bs_xz_hlm hi' hi'']; rfl
  overlap_nonempty := by simp

/-- **The S-polynomial.** -/
theorem oc_spoly_coeff {i''' i'' i' i j : Fin n} (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) (hj : j.val ≤ i'''.val)
    (m : Monomial (HeckeGen n)) :
    (oc i''' i'' i' i j hi' hi'' hi''' hj).spoly.coeff m = (T0 i''' i'' i' i j).coeff m := by
  show (bokutShiaoRelation i' i i'').lc (heckeOrder n)
      * (AlgElement.contextMul [] (bokutShiaoRelation i' i j).relation
          [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]).coeff m
    - (bokutShiaoRelation i' i j).lc (heckeOrder n)
      * (AlgElement.contextMul ([(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] ++ descWord i''' j)
          (bokutShiaoRelation i' i i'').relation []).coeff m
    = _
  rw [bokutShiaoRelation_lc hi' (by omega), bokutShiaoRelation_lc hi' (by omega),
    one_mul, one_mul,
    AlgElement.contextMul_coeff_congr [] [(⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
      (bs_x_hrel hi' hi'' hi''' hj) m,
    AlgElement.contextMul_coeff_congr ([(⟨i⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)] ++ descWord i''' j) []
      (BokutShiaoCornerUneq.bs_xz_hrel hi' hi'') m]
  simp only [T0, V0, U0, AlgElement.contextMul_ofTerms_coeff, List.map_cons,
    List.map_nil, List.nil_append, List.append_nil, List.cons_append,
    List.append_assoc, AlgElement.ofTerms_coeff, List.filter_cons,
    List.filter_nil, decide_eq_true_eq]
  split_ifs <;>
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

/-- **Fifteen steps, to zero, at every depth `j ≤ i − 3`.** -/
theorem resolves (hp : HeckeParams) {i''' i'' i' i j : Fin n} (hn : 0 < n)
    (hi' : i'.val + 1 = i.val) (hi'' : i''.val + 1 = i'.val)
    (hi''' : i'''.val + 1 = i''.val) (hj : j.val ≤ i'''.val) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (oc i''' i'' i' i j hi' hi'' hi''' hj).spoly nf ∧ nf.isZero := by
  refine reducesToZero_congr ⟨T15 i''' i'' i' i j,
    ⟨(MultiStepReduction.refl (T0 i''' i'' i' i j))
      |>.step (s1 hp hn hi' hi'' hi''' hj)
      |>.step (s2 hp hn hi' hi'' hi''' hj)
      |>.step (s3 hp hn hi' hi'' hi''' hj)
      |>.step (s4 hp hn hi' hi'' hi''' hj)
      |>.step (s5 hp hn hi' hi'' hi''' hj)
      |>.step (s6 hp hn hi' hi'' hi''' hj)
      |>.step (s7 hp hn hi' hi'' hi''' hj)
      |>.step (s8 hp hn hi' hi'' hi''' hj)
      |>.step (s9 hp hn hi' hi'' hi''' hj)
      |>.step (s10 hp hn hi' hi'' hi''' hj)
      |>.step (s11 hp hn hi' hi'' hi''' hj)
      |>.step (s12 hp hn hi' hi'' hi''' hj)
      |>.step (s13 hp hn hi' hi'' hi''' hj)
      |>.step (s14 hp hn hi' hi'' hi''' hj)
      |>.step (s15 hp hn hi' hi'' hi''' hj),
      isNormalForm_of_isZero (T15_isZero i''' i'' i' i j)⟩, T15_isZero i''' i'' i' i j⟩ ?_
  intro m
  exact oc_spoly_coeff hi' hi'' hi''' hj m

end BokutShiaoCornerDepth

/-! ## §4ae  The corner's `b = 3` column

§4ad closed the corner's `b = 2` column for every depth `a`. This is the same
statement one level down: `b = 3`, and `a` arbitrary. Naming the generators by
distance below the top index — `i₀ = σᵢ`, `i₁ = σᵢ₋₁`, … — and writing
`E = descWord i₄ j` for the part of the descending run that grows with `a`, every
word is again `(explicit prefix) ++ E ++ (explicit suffix)` with `E` never
inspected. Twenty-three steps, all monic, `h` never appears, and the only
hypothesis on the depth is `j ≤ i − 4`.

**What the extra level costs, exactly.** Setting the two columns side by side
with rules named relatively, the `b = 3` chain is the `b = 2` chain with one
block inserted twice — once into each term's reduction:

    b = 2:  B₂₁ F₀₂ │ B₂₁ F₀₂ B₃₂ F₁₃ F₀₃                    │ B₁₀ B₂₁⁽ᵛ⁾ │ B₁₀ B₂₁ F₀₂ B₃₂ F₁₃ F₀₃
    b = 3:  B₂₁ F₀₂ │ B₂₁ F₀₂ B₃₂ F₁₃ F₀₃ ⟨B₄₃ F₂₄ F₁₄ F₀₄⟩  │ B₁₀ B₂₁⁽ᵛ⁾ │ B₁₀ B₂₁ F₀₂ B₃₂ F₁₃ F₀₃ ⟨B₄₃ F₂₄ F₁₄ F₀₄⟩

The inserted block is one Bokut–Shiao step at the next generator down, then a run
of far-commutations carrying the newly exposed letter leftwards past the prefix.
Its length is `b + 1`, so `steps(b) = steps(b−1) + 2(b + 1)` from `steps(2) = 15`,
which is the `b² + 3b + 5` the rank sweep fitted: 15, 23, 33, …

That far-commutation run is not new work in disguise — it is exactly
`farComm_transport_left` (§4v), a low generator moving left past a run of
generators that all far-commute with it, whose side condition `descWord_index_ge`
already supplies. Writing the column out step by step, as here, is the honest
thing to do while `b` is fixed; the transport lemma is what an induction *on* `b`
would have to use instead, because there the block's length is not a constant.

Both this section and §4ad are emitted from the confluence engine's own trace
rather than transcribed: the generator was checked by re-deriving §4ad's
seventeen words and fifteen rules and finding them identical.

**Why twenty-three.** Reducing the two terms of the S-polynomial separately takes
12 and 11 steps, and 12 + 11 = 23. The first term runs `V0 ⋯ V11` and then one
further step onto the second term's endpoint, which is why the section has no
`V12`: that word is `U11`, reached from the other side. As in every corner case
the chain is exactly the two independent reductions, with no shared intermediate
to cut. -/

namespace BokutShiaoCornerDepth3

variable {n : ℕ}

section

variable {i₀ i₁ i₂ i₃ i₄ j : Fin n}

/-- The 5 generators in play are pairwise distinct. -/
theorem gen_ne (h₁ : i₁.val + 1 = i₀.val) (h₂ : i₂.val + 1 = i₁.val) (h₃ : i₃.val + 1 = i₂.val) (h₄ : i₄.val + 1 = i₃.val) :
    (⟨i₀⟩ : HeckeGen n) ≠ (⟨i₁⟩ : HeckeGen n)
      ∧ (⟨i₀⟩ : HeckeGen n) ≠ (⟨i₂⟩ : HeckeGen n)
      ∧ (⟨i₀⟩ : HeckeGen n) ≠ (⟨i₃⟩ : HeckeGen n)
      ∧ (⟨i₀⟩ : HeckeGen n) ≠ (⟨i₄⟩ : HeckeGen n)
      ∧ (⟨i₁⟩ : HeckeGen n) ≠ (⟨i₂⟩ : HeckeGen n)
      ∧ (⟨i₁⟩ : HeckeGen n) ≠ (⟨i₃⟩ : HeckeGen n)
      ∧ (⟨i₁⟩ : HeckeGen n) ≠ (⟨i₄⟩ : HeckeGen n)
      ∧ (⟨i₂⟩ : HeckeGen n) ≠ (⟨i₃⟩ : HeckeGen n)
      ∧ (⟨i₂⟩ : HeckeGen n) ≠ (⟨i₄⟩ : HeckeGen n)
      ∧ (⟨i₃⟩ : HeckeGen n) ≠ (⟨i₄⟩ : HeckeGen n) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    · intro hcon
      have := congrArg HeckeGen.rank hcon
      simp only [HeckeGen.rank] at this
      omega

/-- The run from `i₃` with its explicit head split off. -/
theorem dw3 (h₄ : i₄.val + 1 = i₃.val) (hj : j.val ≤ i₄.val) :
    descWord i₃ j = [(⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j := by
  rw [descWord_cons h₄ hj]
  rfl

/-- The run from `i₂` with its explicit head split off. -/
theorem dw2 (h₃ : i₃.val + 1 = i₂.val) (h₄ : i₄.val + 1 = i₃.val) (hj : j.val ≤ i₄.val) :
    descWord i₂ j = [(⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j := by
  rw [descWord_cons h₃ (by omega), dw3 h₄ hj]
  rfl

/-- The run from `i₁` with its explicit head split off. -/
theorem dw1 (h₂ : i₂.val + 1 = i₁.val) (h₃ : i₃.val + 1 = i₂.val) (h₄ : i₄.val + 1 = i₃.val) (hj : j.val ≤ i₄.val) :
    descWord i₁ j = [(⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j := by
  rw [descWord_cons h₂ (by omega), dw2 h₃ h₄ hj]
  rfl

/-- The run from `i₀` with its explicit head split off. -/
theorem dw0 (h₁ : i₁.val + 1 = i₀.val) (h₂ : i₂.val + 1 = i₁.val) (h₃ : i₃.val + 1 = i₂.val) (h₄ : i₄.val + 1 = i₃.val) (hj : j.val ≤ i₄.val) :
    descWord i₀ j = [(⟨i₀⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j := by
  rw [descWord_cons h₁ (by omega), dw1 h₂ h₃ h₄ hj]
  rfl

theorem dwLit3_3 :
    descWord i₃ i₃ = [(⟨i₃⟩ : HeckeGen n)] := by
  rw [descWord_self]

theorem dwLit2_3 (h₃ : i₃.val + 1 = i₂.val) :
    descWord i₂ i₃ = [(⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] := by
  rw [descWord_cons h₃ (by omega), dwLit3_3]

theorem dwLit1_3 (h₂ : i₂.val + 1 = i₁.val) (h₃ : i₃.val + 1 = i₂.val) :
    descWord i₁ i₃ = [(⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] := by
  rw [descWord_cons h₂ (by omega), dwLit2_3 h₃]

theorem dwLit0_3 (h₁ : i₁.val + 1 = i₀.val) (h₂ : i₂.val + 1 = i₁.val) (h₃ : i₃.val + 1 = i₂.val) :
    descWord i₀ i₃ = [(⟨i₀⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] := by
  rw [descWord_cons h₁ (by omega), dwLit1_3 h₂ h₃]

theorem dwLit4_4 :
    descWord i₄ i₄ = [(⟨i₄⟩ : HeckeGen n)] := by
  rw [descWord_self]

theorem dwLit3_4 (h₄ : i₄.val + 1 = i₃.val) :
    descWord i₃ i₄ = [(⟨i₃⟩ : HeckeGen n), (⟨i₄⟩ : HeckeGen n)] := by
  rw [descWord_cons h₄ (by omega), dwLit4_4]

theorem dwLit2_4 (h₃ : i₃.val + 1 = i₂.val) (h₄ : i₄.val + 1 = i₃.val) :
    descWord i₂ i₄ = [(⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n), (⟨i₄⟩ : HeckeGen n)] := by
  rw [descWord_cons h₃ (by omega), dwLit3_4 h₄]

theorem dwLit1_4 (h₂ : i₂.val + 1 = i₁.val) (h₃ : i₃.val + 1 = i₂.val) (h₄ : i₄.val + 1 = i₃.val) :
    descWord i₁ i₄ = [(⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n), (⟨i₄⟩ : HeckeGen n)] := by
  rw [descWord_cons h₂ (by omega), dwLit2_4 h₃ h₄]

theorem dwLit0_4 (h₁ : i₁.val + 1 = i₀.val) (h₂ : i₂.val + 1 = i₁.val) (h₃ : i₃.val + 1 = i₂.val) (h₄ : i₄.val + 1 = i₃.val) :
    descWord i₀ i₄ = [(⟨i₀⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n), (⟨i₄⟩ : HeckeGen n)] := by
  rw [descWord_cons h₁ (by omega), dwLit1_4 h₂ h₃ h₄]

theorem bsJ1_hrel (h₂ : i₂.val + 1 = i₁.val) (h₃ : i₃.val + 1 = i₂.val) (h₄ : i₄.val + 1 = i₃.val) (hj : j.val ≤ i₄.val)
    (v : Monomial (HeckeGen n)) :
    (bokutShiaoRelation i₂ i₁ j).relation.coeff v
      = (AlgElement.ofTerms
          [([(⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j ++ [(⟨i₁⟩ : HeckeGen n)], (1 : ℝ)),
           ([(⟨i₂⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j, -1)]).coeff v := by
  show (AlgElement.ofTerms
    [(bsWord₁ i₁ j, (1 : ℝ)), (bsWord₂ i₂ i₁ j, -1)]).coeff v = _
  rw [bsWord₁, dw1 h₂ h₃ h₄ hj, bsWord₂, dw2 h₃ h₄ hj]
  rfl

theorem bsJ1_hlm (h₂ : i₂.val + 1 = i₁.val) (h₃ : i₃.val + 1 = i₂.val) (h₄ : i₄.val + 1 = i₃.val) (hj : j.val ≤ i₄.val) :
    (bokutShiaoRelation i₂ i₁ j).lm (heckeOrder n)
      = [(⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j ++ [(⟨i₁⟩ : HeckeGen n)] := by
  rw [bokutShiaoRelation_lm h₂ (by omega), bsWord₁, dw1 h₂ h₃ h₄ hj]

theorem bsJ2_hrel (h₃ : i₃.val + 1 = i₂.val) (h₄ : i₄.val + 1 = i₃.val) (hj : j.val ≤ i₄.val)
    (v : Monomial (HeckeGen n)) :
    (bokutShiaoRelation i₃ i₂ j).relation.coeff v
      = (AlgElement.ofTerms
          [([(⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j ++ [(⟨i₂⟩ : HeckeGen n)], (1 : ℝ)),
           ([(⟨i₃⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j, -1)]).coeff v := by
  show (AlgElement.ofTerms
    [(bsWord₁ i₂ j, (1 : ℝ)), (bsWord₂ i₃ i₂ j, -1)]).coeff v = _
  rw [bsWord₁, dw2 h₃ h₄ hj, bsWord₂, dw3 h₄ hj]
  rfl

theorem bsJ2_hlm (h₃ : i₃.val + 1 = i₂.val) (h₄ : i₄.val + 1 = i₃.val) (hj : j.val ≤ i₄.val) :
    (bokutShiaoRelation i₃ i₂ j).lm (heckeOrder n)
      = [(⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j ++ [(⟨i₂⟩ : HeckeGen n)] := by
  rw [bokutShiaoRelation_lm h₃ (by omega), bsWord₁, dw2 h₃ h₄ hj]

theorem bsJ3_hrel (h₄ : i₄.val + 1 = i₃.val) (hj : j.val ≤ i₄.val)
    (v : Monomial (HeckeGen n)) :
    (bokutShiaoRelation i₄ i₃ j).relation.coeff v
      = (AlgElement.ofTerms
          [([(⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j ++ [(⟨i₃⟩ : HeckeGen n)], (1 : ℝ)),
           ([(⟨i₄⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j, -1)]).coeff v := by
  show (AlgElement.ofTerms
    [(bsWord₁ i₃ j, (1 : ℝ)), (bsWord₂ i₄ i₃ j, -1)]).coeff v = _
  rw [bsWord₁, dw3 h₄ hj, bsWord₂]
  rfl

theorem bsJ3_hlm (h₄ : i₄.val + 1 = i₃.val) (hj : j.val ≤ i₄.val) :
    (bokutShiaoRelation i₄ i₃ j).lm (heckeOrder n)
      = [(⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j ++ [(⟨i₃⟩ : HeckeGen n)] := by
  rw [bokutShiaoRelation_lm h₄ (by omega), bsWord₁, dw3 h₄ hj]

theorem bsJ0_hrel (h₁ : i₁.val + 1 = i₀.val) (h₂ : i₂.val + 1 = i₁.val) (h₃ : i₃.val + 1 = i₂.val) (h₄ : i₄.val + 1 = i₃.val) (hj : j.val ≤ i₄.val)
    (v : Monomial (HeckeGen n)) :
    (bokutShiaoRelation i₁ i₀ j).relation.coeff v
      = (AlgElement.ofTerms
          [([(⟨i₀⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j ++ [(⟨i₀⟩ : HeckeGen n)], (1 : ℝ)),
           ([(⟨i₁⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j, -1)]).coeff v := by
  show (AlgElement.ofTerms
    [(bsWord₁ i₀ j, (1 : ℝ)), (bsWord₂ i₁ i₀ j, -1)]).coeff v = _
  rw [bsWord₁, dw0 h₁ h₂ h₃ h₄ hj, bsWord₂, dw1 h₂ h₃ h₄ hj]
  rfl

theorem bsJ0_hlm (h₁ : i₁.val + 1 = i₀.val) (h₂ : i₂.val + 1 = i₁.val) (h₃ : i₃.val + 1 = i₂.val) (h₄ : i₄.val + 1 = i₃.val) (hj : j.val ≤ i₄.val) :
    (bokutShiaoRelation i₁ i₀ j).lm (heckeOrder n)
      = [(⟨i₀⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j ++ [(⟨i₀⟩ : HeckeGen n)] := by
  rw [bokutShiaoRelation_lm h₁ (by omega), bsWord₁, dw0 h₁ h₂ h₃ h₄ hj]

theorem bsF2_1_4_hrel (h₂ : i₂.val + 1 = i₁.val) (h₃ : i₃.val + 1 = i₂.val) (h₄ : i₄.val + 1 = i₃.val)
    (v : Monomial (HeckeGen n)) :
    (bokutShiaoRelation i₂ i₁ i₄).relation.coeff v
      = (AlgElement.ofTerms
          [([(⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n), (⟨i₄⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n)], (1 : ℝ)),
           ([(⟨i₂⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n), (⟨i₄⟩ : HeckeGen n)], -1)]).coeff v := by
  show (AlgElement.ofTerms
    [(bsWord₁ i₁ i₄, (1 : ℝ)), (bsWord₂ i₂ i₁ i₄, -1)]).coeff v = _
  rw [bsWord₁, dwLit1_4 h₂ h₃ h₄, bsWord₂, dwLit2_4 h₃ h₄]
  rfl

theorem bsF2_1_4_hlm (h₂ : i₂.val + 1 = i₁.val) (h₃ : i₃.val + 1 = i₂.val) (h₄ : i₄.val + 1 = i₃.val) :
    (bokutShiaoRelation i₂ i₁ i₄).lm (heckeOrder n)
      = [(⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n), (⟨i₄⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n)] := by
  rw [bokutShiaoRelation_lm h₂ (by omega), bsWord₁, dwLit1_4 h₂ h₃ h₄]
  rfl

theorem bsF1_0_3_hrel (h₁ : i₁.val + 1 = i₀.val) (h₂ : i₂.val + 1 = i₁.val) (h₃ : i₃.val + 1 = i₂.val)
    (v : Monomial (HeckeGen n)) :
    (bokutShiaoRelation i₁ i₀ i₃).relation.coeff v
      = (AlgElement.ofTerms
          [([(⟨i₀⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n)], (1 : ℝ)),
           ([(⟨i₁⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)], -1)]).coeff v := by
  show (AlgElement.ofTerms
    [(bsWord₁ i₀ i₃, (1 : ℝ)), (bsWord₂ i₁ i₀ i₃, -1)]).coeff v = _
  rw [bsWord₁, dwLit0_3 h₁ h₂ h₃, bsWord₂, dwLit1_3 h₂ h₃]
  rfl

theorem bsF1_0_3_hlm (h₁ : i₁.val + 1 = i₀.val) (h₂ : i₂.val + 1 = i₁.val) (h₃ : i₃.val + 1 = i₂.val) :
    (bokutShiaoRelation i₁ i₀ i₃).lm (heckeOrder n)
      = [(⟨i₀⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n)] := by
  rw [bokutShiaoRelation_lm h₁ (by omega), bsWord₁, dwLit0_3 h₁ h₂ h₃]
  rfl

end

def V0 (i₀ i₁ i₂ i₃ i₄ j : Fin n) : Monomial (HeckeGen n) := [(⟨i₀⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j ++ [(⟨i₁⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)]
def U0 (i₀ i₁ i₂ i₃ i₄ j : Fin n) : Monomial (HeckeGen n) := [(⟨i₁⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j ++ [(⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n)]
def V1 (i₀ i₁ i₂ i₃ i₄ j : Fin n) : Monomial (HeckeGen n) := [(⟨i₀⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j ++ [(⟨i₀⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)]
def V2 (i₀ i₁ i₂ i₃ i₄ j : Fin n) : Monomial (HeckeGen n) := [(⟨i₂⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j ++ [(⟨i₀⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)]
def U1 (i₀ i₁ i₂ i₃ i₄ j : Fin n) : Monomial (HeckeGen n) := [(⟨i₁⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j ++ [(⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n)]
def U2 (i₀ i₁ i₂ i₃ i₄ j : Fin n) : Monomial (HeckeGen n) := [(⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j ++ [(⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n)]
def U3 (i₀ i₁ i₂ i₃ i₄ j : Fin n) : Monomial (HeckeGen n) := [(⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j ++ [(⟨i₃⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n)]
def U4 (i₀ i₁ i₂ i₃ i₄ j : Fin n) : Monomial (HeckeGen n) := [(⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j ++ [(⟨i₃⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n)]
def U5 (i₀ i₁ i₂ i₃ i₄ j : Fin n) : Monomial (HeckeGen n) := [(⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j ++ [(⟨i₃⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n)]
def U6 (i₀ i₁ i₂ i₃ i₄ j : Fin n) : Monomial (HeckeGen n) := [(⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₄⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j ++ [(⟨i₀⟩ : HeckeGen n)]
def U7 (i₀ i₁ i₂ i₃ i₄ j : Fin n) : Monomial (HeckeGen n) := [(⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₄⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j ++ [(⟨i₀⟩ : HeckeGen n)]
def U8 (i₀ i₁ i₂ i₃ i₄ j : Fin n) : Monomial (HeckeGen n) := [(⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n), (⟨i₄⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j ++ [(⟨i₀⟩ : HeckeGen n)]
def U9 (i₀ i₁ i₂ i₃ i₄ j : Fin n) : Monomial (HeckeGen n) := [(⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n), (⟨i₄⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j ++ [(⟨i₀⟩ : HeckeGen n)]
def U10 (i₀ i₁ i₂ i₃ i₄ j : Fin n) : Monomial (HeckeGen n) := [(⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n), (⟨i₄⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j
def U11 (i₀ i₁ i₂ i₃ i₄ j : Fin n) : Monomial (HeckeGen n) := [(⟨i₂⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n), (⟨i₄⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j
def V3 (i₀ i₁ i₂ i₃ i₄ j : Fin n) : Monomial (HeckeGen n) := [(⟨i₂⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j ++ [(⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)]
def V4 (i₀ i₁ i₂ i₃ i₄ j : Fin n) : Monomial (HeckeGen n) := [(⟨i₂⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j ++ [(⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)]
def V5 (i₀ i₁ i₂ i₃ i₄ j : Fin n) : Monomial (HeckeGen n) := [(⟨i₂⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j ++ [(⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)]
def V6 (i₀ i₁ i₂ i₃ i₄ j : Fin n) : Monomial (HeckeGen n) := [(⟨i₂⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j ++ [(⟨i₃⟩ : HeckeGen n)]
def V7 (i₀ i₁ i₂ i₃ i₄ j : Fin n) : Monomial (HeckeGen n) := [(⟨i₂⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j ++ [(⟨i₃⟩ : HeckeGen n)]
def V8 (i₀ i₁ i₂ i₃ i₄ j : Fin n) : Monomial (HeckeGen n) := [(⟨i₂⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j ++ [(⟨i₃⟩ : HeckeGen n)]
def V9 (i₀ i₁ i₂ i₃ i₄ j : Fin n) : Monomial (HeckeGen n) := [(⟨i₂⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₄⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j
def V10 (i₀ i₁ i₂ i₃ i₄ j : Fin n) : Monomial (HeckeGen n) := [(⟨i₂⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₄⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j
def V11 (i₀ i₁ i₂ i₃ i₄ j : Fin n) : Monomial (HeckeGen n) := [(⟨i₂⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n), (⟨i₄⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j

noncomputable def T0 (i₀ i₁ i₂ i₃ i₄ j : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V0 i₀ i₁ i₂ i₃ i₄ j, (1 : ℝ)), (U0 i₀ i₁ i₂ i₃ i₄ j, -1)]

noncomputable def T1 (i₀ i₁ i₂ i₃ i₄ j : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V1 i₀ i₁ i₂ i₃ i₄ j, (1 : ℝ)), (U0 i₀ i₁ i₂ i₃ i₄ j, -1)]

noncomputable def T2 (i₀ i₁ i₂ i₃ i₄ j : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V2 i₀ i₁ i₂ i₃ i₄ j, (1 : ℝ)), (U0 i₀ i₁ i₂ i₃ i₄ j, -1)]

noncomputable def T3 (i₀ i₁ i₂ i₃ i₄ j : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V2 i₀ i₁ i₂ i₃ i₄ j, (1 : ℝ)), (U1 i₀ i₁ i₂ i₃ i₄ j, -1)]

noncomputable def T4 (i₀ i₁ i₂ i₃ i₄ j : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V2 i₀ i₁ i₂ i₃ i₄ j, (1 : ℝ)), (U2 i₀ i₁ i₂ i₃ i₄ j, -1)]

noncomputable def T5 (i₀ i₁ i₂ i₃ i₄ j : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V2 i₀ i₁ i₂ i₃ i₄ j, (1 : ℝ)), (U3 i₀ i₁ i₂ i₃ i₄ j, -1)]

noncomputable def T6 (i₀ i₁ i₂ i₃ i₄ j : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V2 i₀ i₁ i₂ i₃ i₄ j, (1 : ℝ)), (U4 i₀ i₁ i₂ i₃ i₄ j, -1)]

noncomputable def T7 (i₀ i₁ i₂ i₃ i₄ j : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V2 i₀ i₁ i₂ i₃ i₄ j, (1 : ℝ)), (U5 i₀ i₁ i₂ i₃ i₄ j, -1)]

noncomputable def T8 (i₀ i₁ i₂ i₃ i₄ j : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V2 i₀ i₁ i₂ i₃ i₄ j, (1 : ℝ)), (U6 i₀ i₁ i₂ i₃ i₄ j, -1)]

noncomputable def T9 (i₀ i₁ i₂ i₃ i₄ j : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V2 i₀ i₁ i₂ i₃ i₄ j, (1 : ℝ)), (U7 i₀ i₁ i₂ i₃ i₄ j, -1)]

noncomputable def T10 (i₀ i₁ i₂ i₃ i₄ j : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V2 i₀ i₁ i₂ i₃ i₄ j, (1 : ℝ)), (U8 i₀ i₁ i₂ i₃ i₄ j, -1)]

noncomputable def T11 (i₀ i₁ i₂ i₃ i₄ j : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V2 i₀ i₁ i₂ i₃ i₄ j, (1 : ℝ)), (U9 i₀ i₁ i₂ i₃ i₄ j, -1)]

noncomputable def T12 (i₀ i₁ i₂ i₃ i₄ j : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V2 i₀ i₁ i₂ i₃ i₄ j, (1 : ℝ)), (U10 i₀ i₁ i₂ i₃ i₄ j, -1)]

noncomputable def T13 (i₀ i₁ i₂ i₃ i₄ j : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V2 i₀ i₁ i₂ i₃ i₄ j, (1 : ℝ)), (U11 i₀ i₁ i₂ i₃ i₄ j, -1)]

noncomputable def T14 (i₀ i₁ i₂ i₃ i₄ j : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V3 i₀ i₁ i₂ i₃ i₄ j, (1 : ℝ)), (U11 i₀ i₁ i₂ i₃ i₄ j, -1)]

noncomputable def T15 (i₀ i₁ i₂ i₃ i₄ j : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V4 i₀ i₁ i₂ i₃ i₄ j, (1 : ℝ)), (U11 i₀ i₁ i₂ i₃ i₄ j, -1)]

noncomputable def T16 (i₀ i₁ i₂ i₃ i₄ j : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V5 i₀ i₁ i₂ i₃ i₄ j, (1 : ℝ)), (U11 i₀ i₁ i₂ i₃ i₄ j, -1)]

noncomputable def T17 (i₀ i₁ i₂ i₃ i₄ j : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V6 i₀ i₁ i₂ i₃ i₄ j, (1 : ℝ)), (U11 i₀ i₁ i₂ i₃ i₄ j, -1)]

noncomputable def T18 (i₀ i₁ i₂ i₃ i₄ j : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V7 i₀ i₁ i₂ i₃ i₄ j, (1 : ℝ)), (U11 i₀ i₁ i₂ i₃ i₄ j, -1)]

noncomputable def T19 (i₀ i₁ i₂ i₃ i₄ j : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V8 i₀ i₁ i₂ i₃ i₄ j, (1 : ℝ)), (U11 i₀ i₁ i₂ i₃ i₄ j, -1)]

noncomputable def T20 (i₀ i₁ i₂ i₃ i₄ j : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V9 i₀ i₁ i₂ i₃ i₄ j, (1 : ℝ)), (U11 i₀ i₁ i₂ i₃ i₄ j, -1)]

noncomputable def T21 (i₀ i₁ i₂ i₃ i₄ j : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V10 i₀ i₁ i₂ i₃ i₄ j, (1 : ℝ)), (U11 i₀ i₁ i₂ i₃ i₄ j, -1)]

noncomputable def T22 (i₀ i₁ i₂ i₃ i₄ j : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V11 i₀ i₁ i₂ i₃ i₄ j, (1 : ℝ)), (U11 i₀ i₁ i₂ i₃ i₄ j, -1)]

noncomputable def T23 (i₀ i₁ i₂ i₃ i₄ j : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(U11 i₀ i₁ i₂ i₃ i₄ j, (1 : ℝ)), (U11 i₀ i₁ i₂ i₃ i₄ j, -1)]

section

variable (hp : HeckeParams) {i₀ i₁ i₂ i₃ i₄ j : Fin n}

theorem s1 (hn : 0 < n) (h₁ : i₁.val + 1 = i₀.val) (h₂ : i₂.val + 1 = i₁.val) (h₃ : i₃.val + 1 = i₂.val) (h₄ : i₄.val + 1 = i₃.val) (hj : j.val ≤ i₄.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T0 i₀ i₁ i₂ i₃ i₄ j) (T1 i₀ i₁ i₂ i₃ i₄ j) := by
  obtain ⟨g01, g02, g03, g04, g12, g13, g14, g23, g24, g34⟩ := gen_ne h₁ h₂ h₃ h₄
  have g10 := g01.symm
  have g20 := g02.symm
  have g30 := g03.symm
  have g40 := g04.symm
  have g21 := g12.symm
  have g31 := g13.symm
  have g41 := g14.symm
  have g32 := g23.symm
  have g42 := g24.symm
  have g43 := g34.symm
  exact monicStep hn hp (bokutShiaoRelation i₂ i₁ j) (bokutShiaoRelation_mem hn hp h₂ (by omega))
    (bsJ1_hrel h₂ h₃ h₄ hj) (bsJ1_hlm h₂ h₃ h₄ hj)
    (by simp [*])
    [] [(U0 i₀ i₁ i₂ i₃ i₄ j, -1)]
    ([(⟨i₀⟩ : HeckeGen n)]) ([(⟨i₀⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)]) _ _ 1 one_ne_zero
    (by simp [V0]) (by simp [V1])
    (by simp [V0, U0, *])

theorem s2 (hn : 0 < n) (h₁ : i₁.val + 1 = i₀.val) (h₂ : i₂.val + 1 = i₁.val) (h₃ : i₃.val + 1 = i₂.val) (h₄ : i₄.val + 1 = i₃.val) (_hj : j.val ≤ i₄.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T1 i₀ i₁ i₂ i₃ i₄ j) (T2 i₀ i₁ i₂ i₃ i₄ j) := by
  obtain ⟨g01, g02, g03, g04, g12, g13, g14, g23, g24, g34⟩ := gen_ne h₁ h₂ h₃ h₄
  have g10 := g01.symm
  have g20 := g02.symm
  have g30 := g03.symm
  have g40 := g04.symm
  have g21 := g12.symm
  have g31 := g13.symm
  have g41 := g14.symm
  have g32 := g23.symm
  have g42 := g24.symm
  have g43 := g34.symm
  exact monicStep hn hp (farCommRelation i₀ i₂) (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i₂ i₀) (farCommRelation_lm i₀ i₂ (by omega))
    (by simp [*])
    [] [(U0 i₀ i₁ i₂ i₃ i₄ j, -1)]
    ([]) ([(⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j ++ [(⟨i₀⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)]) _ _ 1 one_ne_zero
    (by simp [V1]) (by simp [V2])
    (by simp [V1, U0, *])

theorem s3 (hn : 0 < n) (h₁ : i₁.val + 1 = i₀.val) (h₂ : i₂.val + 1 = i₁.val) (h₃ : i₃.val + 1 = i₂.val) (h₄ : i₄.val + 1 = i₃.val) (hj : j.val ≤ i₄.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T2 i₀ i₁ i₂ i₃ i₄ j) (T3 i₀ i₁ i₂ i₃ i₄ j) := by
  obtain ⟨g01, g02, g03, g04, g12, g13, g14, g23, g24, g34⟩ := gen_ne h₁ h₂ h₃ h₄
  have g10 := g01.symm
  have g20 := g02.symm
  have g30 := g03.symm
  have g40 := g04.symm
  have g21 := g12.symm
  have g31 := g13.symm
  have g41 := g14.symm
  have g32 := g23.symm
  have g42 := g24.symm
  have g43 := g34.symm
  exact monicStep hn hp (bokutShiaoRelation i₂ i₁ j) (bokutShiaoRelation_mem hn hp h₂ (by omega))
    (bsJ1_hrel h₂ h₃ h₄ hj) (bsJ1_hlm h₂ h₃ h₄ hj)
    (by simp [*])
    [(V2 i₀ i₁ i₂ i₃ i₄ j, (1 : ℝ))] []
    ([(⟨i₁⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n)]) ([(⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n)]) _ _ (-1) (neg_ne_zero.mpr one_ne_zero)
    (by simp [U0]) (by simp [U1])
    (by simp [U0, V2, *])

theorem s4 (hn : 0 < n) (h₁ : i₁.val + 1 = i₀.val) (h₂ : i₂.val + 1 = i₁.val) (h₃ : i₃.val + 1 = i₂.val) (h₄ : i₄.val + 1 = i₃.val) (_hj : j.val ≤ i₄.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T3 i₀ i₁ i₂ i₃ i₄ j) (T4 i₀ i₁ i₂ i₃ i₄ j) := by
  obtain ⟨g01, g02, g03, g04, g12, g13, g14, g23, g24, g34⟩ := gen_ne h₁ h₂ h₃ h₄
  have g10 := g01.symm
  have g20 := g02.symm
  have g30 := g03.symm
  have g40 := g04.symm
  have g21 := g12.symm
  have g31 := g13.symm
  have g41 := g14.symm
  have g32 := g23.symm
  have g42 := g24.symm
  have g43 := g34.symm
  exact monicStep hn hp (farCommRelation i₀ i₂) (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i₂ i₀) (farCommRelation_lm i₀ i₂ (by omega))
    (by simp [*])
    [(V2 i₀ i₁ i₂ i₃ i₄ j, (1 : ℝ))] []
    ([(⟨i₁⟩ : HeckeGen n)]) ([(⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j ++ [(⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n)]) _ _ (-1) (neg_ne_zero.mpr one_ne_zero)
    (by simp [U1]) (by simp [U2])
    (by simp [U1, V2, *])

theorem s5 (hn : 0 < n) (h₁ : i₁.val + 1 = i₀.val) (h₂ : i₂.val + 1 = i₁.val) (h₃ : i₃.val + 1 = i₂.val) (h₄ : i₄.val + 1 = i₃.val) (hj : j.val ≤ i₄.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T4 i₀ i₁ i₂ i₃ i₄ j) (T5 i₀ i₁ i₂ i₃ i₄ j) := by
  obtain ⟨g01, g02, g03, g04, g12, g13, g14, g23, g24, g34⟩ := gen_ne h₁ h₂ h₃ h₄
  have g10 := g01.symm
  have g20 := g02.symm
  have g30 := g03.symm
  have g40 := g04.symm
  have g21 := g12.symm
  have g31 := g13.symm
  have g41 := g14.symm
  have g32 := g23.symm
  have g42 := g24.symm
  have g43 := g34.symm
  exact monicStep hn hp (bokutShiaoRelation i₃ i₂ j) (bokutShiaoRelation_mem hn hp h₃ (by omega))
    (bsJ2_hrel h₃ h₄ hj) (bsJ2_hlm h₃ h₄ hj)
    (by simp [*])
    [(V2 i₀ i₁ i₂ i₃ i₄ j, (1 : ℝ))] []
    ([(⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n)]) ([(⟨i₃⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n)]) _ _ (-1) (neg_ne_zero.mpr one_ne_zero)
    (by simp [U2]) (by simp [U3])
    (by simp [U2, V2, *])

theorem s6 (hn : 0 < n) (h₁ : i₁.val + 1 = i₀.val) (h₂ : i₂.val + 1 = i₁.val) (h₃ : i₃.val + 1 = i₂.val) (h₄ : i₄.val + 1 = i₃.val) (_hj : j.val ≤ i₄.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T5 i₀ i₁ i₂ i₃ i₄ j) (T6 i₀ i₁ i₂ i₃ i₄ j) := by
  obtain ⟨g01, g02, g03, g04, g12, g13, g14, g23, g24, g34⟩ := gen_ne h₁ h₂ h₃ h₄
  have g10 := g01.symm
  have g20 := g02.symm
  have g30 := g03.symm
  have g40 := g04.symm
  have g21 := g12.symm
  have g31 := g13.symm
  have g41 := g14.symm
  have g32 := g23.symm
  have g42 := g24.symm
  have g43 := g34.symm
  exact monicStep hn hp (farCommRelation i₁ i₃) (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i₃ i₁) (farCommRelation_lm i₁ i₃ (by omega))
    (by simp [*])
    [(V2 i₀ i₁ i₂ i₃ i₄ j, (1 : ℝ))] []
    ([(⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n)]) ([(⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j ++ [(⟨i₃⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n)]) _ _ (-1) (neg_ne_zero.mpr one_ne_zero)
    (by simp [U3]) (by simp [U4])
    (by simp [U3, V2, *])

theorem s7 (hn : 0 < n) (h₁ : i₁.val + 1 = i₀.val) (h₂ : i₂.val + 1 = i₁.val) (h₃ : i₃.val + 1 = i₂.val) (h₄ : i₄.val + 1 = i₃.val) (_hj : j.val ≤ i₄.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T6 i₀ i₁ i₂ i₃ i₄ j) (T7 i₀ i₁ i₂ i₃ i₄ j) := by
  obtain ⟨g01, g02, g03, g04, g12, g13, g14, g23, g24, g34⟩ := gen_ne h₁ h₂ h₃ h₄
  have g10 := g01.symm
  have g20 := g02.symm
  have g30 := g03.symm
  have g40 := g04.symm
  have g21 := g12.symm
  have g31 := g13.symm
  have g41 := g14.symm
  have g32 := g23.symm
  have g42 := g24.symm
  have g43 := g34.symm
  exact monicStep hn hp (farCommRelation i₀ i₃) (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i₃ i₀) (farCommRelation_lm i₀ i₃ (by omega))
    (by simp [*])
    [(V2 i₀ i₁ i₂ i₃ i₄ j, (1 : ℝ))] []
    ([(⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n)]) ([(⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j ++ [(⟨i₃⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n)]) _ _ (-1) (neg_ne_zero.mpr one_ne_zero)
    (by simp [U4]) (by simp [U5])
    (by simp [U4, V2, *])

theorem s8 (hn : 0 < n) (h₁ : i₁.val + 1 = i₀.val) (h₂ : i₂.val + 1 = i₁.val) (h₃ : i₃.val + 1 = i₂.val) (h₄ : i₄.val + 1 = i₃.val) (hj : j.val ≤ i₄.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T7 i₀ i₁ i₂ i₃ i₄ j) (T8 i₀ i₁ i₂ i₃ i₄ j) := by
  obtain ⟨g01, g02, g03, g04, g12, g13, g14, g23, g24, g34⟩ := gen_ne h₁ h₂ h₃ h₄
  have g10 := g01.symm
  have g20 := g02.symm
  have g30 := g03.symm
  have g40 := g04.symm
  have g21 := g12.symm
  have g31 := g13.symm
  have g41 := g14.symm
  have g32 := g23.symm
  have g42 := g24.symm
  have g43 := g34.symm
  exact monicStep hn hp (bokutShiaoRelation i₄ i₃ j) (bokutShiaoRelation_mem hn hp h₄ (by omega))
    (bsJ3_hrel h₄ hj) (bsJ3_hlm h₄ hj)
    (by simp [*])
    [(V2 i₀ i₁ i₂ i₃ i₄ j, (1 : ℝ))] []
    ([(⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n)]) ([(⟨i₀⟩ : HeckeGen n)]) _ _ (-1) (neg_ne_zero.mpr one_ne_zero)
    (by simp [U5]) (by simp [U6])
    (by simp [U5, V2, *])

theorem s9 (hn : 0 < n) (h₁ : i₁.val + 1 = i₀.val) (h₂ : i₂.val + 1 = i₁.val) (h₃ : i₃.val + 1 = i₂.val) (h₄ : i₄.val + 1 = i₃.val) (_hj : j.val ≤ i₄.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T8 i₀ i₁ i₂ i₃ i₄ j) (T9 i₀ i₁ i₂ i₃ i₄ j) := by
  obtain ⟨g01, g02, g03, g04, g12, g13, g14, g23, g24, g34⟩ := gen_ne h₁ h₂ h₃ h₄
  have g10 := g01.symm
  have g20 := g02.symm
  have g30 := g03.symm
  have g40 := g04.symm
  have g21 := g12.symm
  have g31 := g13.symm
  have g41 := g14.symm
  have g32 := g23.symm
  have g42 := g24.symm
  have g43 := g34.symm
  exact monicStep hn hp (farCommRelation i₂ i₄) (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i₄ i₂) (farCommRelation_lm i₂ i₄ (by omega))
    (by simp [*])
    [(V2 i₀ i₁ i₂ i₃ i₄ j, (1 : ℝ))] []
    ([(⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n)]) ([(⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j ++ [(⟨i₀⟩ : HeckeGen n)]) _ _ (-1) (neg_ne_zero.mpr one_ne_zero)
    (by simp [U6]) (by simp [U7])
    (by simp [U6, V2, *])

theorem s10 (hn : 0 < n) (h₁ : i₁.val + 1 = i₀.val) (h₂ : i₂.val + 1 = i₁.val) (h₃ : i₃.val + 1 = i₂.val) (h₄ : i₄.val + 1 = i₃.val) (_hj : j.val ≤ i₄.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T9 i₀ i₁ i₂ i₃ i₄ j) (T10 i₀ i₁ i₂ i₃ i₄ j) := by
  obtain ⟨g01, g02, g03, g04, g12, g13, g14, g23, g24, g34⟩ := gen_ne h₁ h₂ h₃ h₄
  have g10 := g01.symm
  have g20 := g02.symm
  have g30 := g03.symm
  have g40 := g04.symm
  have g21 := g12.symm
  have g31 := g13.symm
  have g41 := g14.symm
  have g32 := g23.symm
  have g42 := g24.symm
  have g43 := g34.symm
  exact monicStep hn hp (farCommRelation i₁ i₄) (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i₄ i₁) (farCommRelation_lm i₁ i₄ (by omega))
    (by simp [*])
    [(V2 i₀ i₁ i₂ i₃ i₄ j, (1 : ℝ))] []
    ([(⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n)]) ([(⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j ++ [(⟨i₀⟩ : HeckeGen n)]) _ _ (-1) (neg_ne_zero.mpr one_ne_zero)
    (by simp [U7]) (by simp [U8])
    (by simp [U7, V2, *])

theorem s11 (hn : 0 < n) (h₁ : i₁.val + 1 = i₀.val) (h₂ : i₂.val + 1 = i₁.val) (h₃ : i₃.val + 1 = i₂.val) (h₄ : i₄.val + 1 = i₃.val) (_hj : j.val ≤ i₄.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T10 i₀ i₁ i₂ i₃ i₄ j) (T11 i₀ i₁ i₂ i₃ i₄ j) := by
  obtain ⟨g01, g02, g03, g04, g12, g13, g14, g23, g24, g34⟩ := gen_ne h₁ h₂ h₃ h₄
  have g10 := g01.symm
  have g20 := g02.symm
  have g30 := g03.symm
  have g40 := g04.symm
  have g21 := g12.symm
  have g31 := g13.symm
  have g41 := g14.symm
  have g32 := g23.symm
  have g42 := g24.symm
  have g43 := g34.symm
  exact monicStep hn hp (farCommRelation i₀ i₄) (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i₄ i₀) (farCommRelation_lm i₀ i₄ (by omega))
    (by simp [*])
    [(V2 i₀ i₁ i₂ i₃ i₄ j, (1 : ℝ))] []
    ([(⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)]) ([(⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j ++ [(⟨i₀⟩ : HeckeGen n)]) _ _ (-1) (neg_ne_zero.mpr one_ne_zero)
    (by simp [U8]) (by simp [U9])
    (by simp [U8, V2, *])

theorem s12 (hn : 0 < n) (h₁ : i₁.val + 1 = i₀.val) (h₂ : i₂.val + 1 = i₁.val) (h₃ : i₃.val + 1 = i₂.val) (h₄ : i₄.val + 1 = i₃.val) (hj : j.val ≤ i₄.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T11 i₀ i₁ i₂ i₃ i₄ j) (T12 i₀ i₁ i₂ i₃ i₄ j) := by
  obtain ⟨g01, g02, g03, g04, g12, g13, g14, g23, g24, g34⟩ := gen_ne h₁ h₂ h₃ h₄
  have g10 := g01.symm
  have g20 := g02.symm
  have g30 := g03.symm
  have g40 := g04.symm
  have g21 := g12.symm
  have g31 := g13.symm
  have g41 := g14.symm
  have g32 := g23.symm
  have g42 := g24.symm
  have g43 := g34.symm
  exact monicStep hn hp (bokutShiaoRelation i₁ i₀ j) (bokutShiaoRelation_mem hn hp h₁ (by omega))
    (bsJ0_hrel h₁ h₂ h₃ h₄ hj) (bsJ0_hlm h₁ h₂ h₃ h₄ hj)
    (by simp [*])
    [(V2 i₀ i₁ i₂ i₃ i₄ j, (1 : ℝ))] []
    ([(⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n), (⟨i₄⟩ : HeckeGen n)]) ([]) _ _ (-1) (neg_ne_zero.mpr one_ne_zero)
    (by simp [U9]) (by simp [U10])
    (by simp [U9, V2, *])

theorem s13 (hn : 0 < n) (h₁ : i₁.val + 1 = i₀.val) (h₂ : i₂.val + 1 = i₁.val) (h₃ : i₃.val + 1 = i₂.val) (h₄ : i₄.val + 1 = i₃.val) (_hj : j.val ≤ i₄.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T12 i₀ i₁ i₂ i₃ i₄ j) (T13 i₀ i₁ i₂ i₃ i₄ j) := by
  obtain ⟨g01, g02, g03, g04, g12, g13, g14, g23, g24, g34⟩ := gen_ne h₁ h₂ h₃ h₄
  have g10 := g01.symm
  have g20 := g02.symm
  have g30 := g03.symm
  have g40 := g04.symm
  have g21 := g12.symm
  have g31 := g13.symm
  have g41 := g14.symm
  have g32 := g23.symm
  have g42 := g24.symm
  have g43 := g34.symm
  exact monicStep hn hp (bokutShiaoRelation i₂ i₁ i₄) (bokutShiaoRelation_mem hn hp h₂ (by omega))
    (bsF2_1_4_hrel h₂ h₃ h₄) (bsF2_1_4_hlm h₂ h₃ h₄)
    (by simp [*])
    [(V2 i₀ i₁ i₂ i₃ i₄ j, (1 : ℝ))] []
    ([]) ([(⟨i₀⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j) _ _ (-1) (neg_ne_zero.mpr one_ne_zero)
    (by simp [U10]) (by simp [U11])
    (by simp [U10, V2, *])

theorem s14 (hn : 0 < n) (h₁ : i₁.val + 1 = i₀.val) (h₂ : i₂.val + 1 = i₁.val) (h₃ : i₃.val + 1 = i₂.val) (h₄ : i₄.val + 1 = i₃.val) (hj : j.val ≤ i₄.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T13 i₀ i₁ i₂ i₃ i₄ j) (T14 i₀ i₁ i₂ i₃ i₄ j) := by
  obtain ⟨g01, g02, g03, g04, g12, g13, g14, g23, g24, g34⟩ := gen_ne h₁ h₂ h₃ h₄
  have g10 := g01.symm
  have g20 := g02.symm
  have g30 := g03.symm
  have g40 := g04.symm
  have g21 := g12.symm
  have g31 := g13.symm
  have g41 := g14.symm
  have g32 := g23.symm
  have g42 := g24.symm
  have g43 := g34.symm
  exact monicStep hn hp (bokutShiaoRelation i₁ i₀ j) (bokutShiaoRelation_mem hn hp h₁ (by omega))
    (bsJ0_hrel h₁ h₂ h₃ h₄ hj) (bsJ0_hlm h₁ h₂ h₃ h₄ hj)
    (by simp [*])
    [] [(U11 i₀ i₁ i₂ i₃ i₄ j, -1)]
    ([(⟨i₂⟩ : HeckeGen n)]) ([(⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)]) _ _ 1 one_ne_zero
    (by simp [V2]) (by simp [V3])
    (by simp [V2, U11, *])

theorem s15 (hn : 0 < n) (h₁ : i₁.val + 1 = i₀.val) (h₂ : i₂.val + 1 = i₁.val) (h₃ : i₃.val + 1 = i₂.val) (h₄ : i₄.val + 1 = i₃.val) (hj : j.val ≤ i₄.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T14 i₀ i₁ i₂ i₃ i₄ j) (T15 i₀ i₁ i₂ i₃ i₄ j) := by
  obtain ⟨g01, g02, g03, g04, g12, g13, g14, g23, g24, g34⟩ := gen_ne h₁ h₂ h₃ h₄
  have g10 := g01.symm
  have g20 := g02.symm
  have g30 := g03.symm
  have g40 := g04.symm
  have g21 := g12.symm
  have g31 := g13.symm
  have g41 := g14.symm
  have g32 := g23.symm
  have g42 := g24.symm
  have g43 := g34.symm
  exact monicStep hn hp (bokutShiaoRelation i₂ i₁ j) (bokutShiaoRelation_mem hn hp h₂ (by omega))
    (bsJ1_hrel h₂ h₃ h₄ hj) (bsJ1_hlm h₂ h₃ h₄ hj)
    (by simp [*])
    [] [(U11 i₀ i₁ i₂ i₃ i₄ j, -1)]
    ([(⟨i₂⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n)]) ([(⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)]) _ _ 1 one_ne_zero
    (by simp [V3]) (by simp [V4])
    (by simp [V3, U11, *])

theorem s16 (hn : 0 < n) (h₁ : i₁.val + 1 = i₀.val) (h₂ : i₂.val + 1 = i₁.val) (h₃ : i₃.val + 1 = i₂.val) (h₄ : i₄.val + 1 = i₃.val) (_hj : j.val ≤ i₄.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T15 i₀ i₁ i₂ i₃ i₄ j) (T16 i₀ i₁ i₂ i₃ i₄ j) := by
  obtain ⟨g01, g02, g03, g04, g12, g13, g14, g23, g24, g34⟩ := gen_ne h₁ h₂ h₃ h₄
  have g10 := g01.symm
  have g20 := g02.symm
  have g30 := g03.symm
  have g40 := g04.symm
  have g21 := g12.symm
  have g31 := g13.symm
  have g41 := g14.symm
  have g32 := g23.symm
  have g42 := g24.symm
  have g43 := g34.symm
  exact monicStep hn hp (farCommRelation i₀ i₂) (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i₂ i₀) (farCommRelation_lm i₀ i₂ (by omega))
    (by simp [*])
    [] [(U11 i₀ i₁ i₂ i₃ i₄ j, -1)]
    ([(⟨i₂⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n)]) ([(⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j ++ [(⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)]) _ _ 1 one_ne_zero
    (by simp [V4]) (by simp [V5])
    (by simp [V4, U11, *])

theorem s17 (hn : 0 < n) (h₁ : i₁.val + 1 = i₀.val) (h₂ : i₂.val + 1 = i₁.val) (h₃ : i₃.val + 1 = i₂.val) (h₄ : i₄.val + 1 = i₃.val) (hj : j.val ≤ i₄.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T16 i₀ i₁ i₂ i₃ i₄ j) (T17 i₀ i₁ i₂ i₃ i₄ j) := by
  obtain ⟨g01, g02, g03, g04, g12, g13, g14, g23, g24, g34⟩ := gen_ne h₁ h₂ h₃ h₄
  have g10 := g01.symm
  have g20 := g02.symm
  have g30 := g03.symm
  have g40 := g04.symm
  have g21 := g12.symm
  have g31 := g13.symm
  have g41 := g14.symm
  have g32 := g23.symm
  have g42 := g24.symm
  have g43 := g34.symm
  exact monicStep hn hp (bokutShiaoRelation i₃ i₂ j) (bokutShiaoRelation_mem hn hp h₃ (by omega))
    (bsJ2_hrel h₃ h₄ hj) (bsJ2_hlm h₃ h₄ hj)
    (by simp [*])
    [] [(U11 i₀ i₁ i₂ i₃ i₄ j, -1)]
    ([(⟨i₂⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n)]) ([(⟨i₃⟩ : HeckeGen n)]) _ _ 1 one_ne_zero
    (by simp [V5]) (by simp [V6])
    (by simp [V5, U11, *])

theorem s18 (hn : 0 < n) (h₁ : i₁.val + 1 = i₀.val) (h₂ : i₂.val + 1 = i₁.val) (h₃ : i₃.val + 1 = i₂.val) (h₄ : i₄.val + 1 = i₃.val) (_hj : j.val ≤ i₄.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T17 i₀ i₁ i₂ i₃ i₄ j) (T18 i₀ i₁ i₂ i₃ i₄ j) := by
  obtain ⟨g01, g02, g03, g04, g12, g13, g14, g23, g24, g34⟩ := gen_ne h₁ h₂ h₃ h₄
  have g10 := g01.symm
  have g20 := g02.symm
  have g30 := g03.symm
  have g40 := g04.symm
  have g21 := g12.symm
  have g31 := g13.symm
  have g41 := g14.symm
  have g32 := g23.symm
  have g42 := g24.symm
  have g43 := g34.symm
  exact monicStep hn hp (farCommRelation i₁ i₃) (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i₃ i₁) (farCommRelation_lm i₁ i₃ (by omega))
    (by simp [*])
    [] [(U11 i₀ i₁ i₂ i₃ i₄ j, -1)]
    ([(⟨i₂⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n)]) ([(⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j ++ [(⟨i₃⟩ : HeckeGen n)]) _ _ 1 one_ne_zero
    (by simp [V6]) (by simp [V7])
    (by simp [V6, U11, *])

theorem s19 (hn : 0 < n) (h₁ : i₁.val + 1 = i₀.val) (h₂ : i₂.val + 1 = i₁.val) (h₃ : i₃.val + 1 = i₂.val) (h₄ : i₄.val + 1 = i₃.val) (_hj : j.val ≤ i₄.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T18 i₀ i₁ i₂ i₃ i₄ j) (T19 i₀ i₁ i₂ i₃ i₄ j) := by
  obtain ⟨g01, g02, g03, g04, g12, g13, g14, g23, g24, g34⟩ := gen_ne h₁ h₂ h₃ h₄
  have g10 := g01.symm
  have g20 := g02.symm
  have g30 := g03.symm
  have g40 := g04.symm
  have g21 := g12.symm
  have g31 := g13.symm
  have g41 := g14.symm
  have g32 := g23.symm
  have g42 := g24.symm
  have g43 := g34.symm
  exact monicStep hn hp (farCommRelation i₀ i₃) (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i₃ i₀) (farCommRelation_lm i₀ i₃ (by omega))
    (by simp [*])
    [] [(U11 i₀ i₁ i₂ i₃ i₄ j, -1)]
    ([(⟨i₂⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n)]) ([(⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j ++ [(⟨i₃⟩ : HeckeGen n)]) _ _ 1 one_ne_zero
    (by simp [V7]) (by simp [V8])
    (by simp [V7, U11, *])

theorem s20 (hn : 0 < n) (h₁ : i₁.val + 1 = i₀.val) (h₂ : i₂.val + 1 = i₁.val) (h₃ : i₃.val + 1 = i₂.val) (h₄ : i₄.val + 1 = i₃.val) (hj : j.val ≤ i₄.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T19 i₀ i₁ i₂ i₃ i₄ j) (T20 i₀ i₁ i₂ i₃ i₄ j) := by
  obtain ⟨g01, g02, g03, g04, g12, g13, g14, g23, g24, g34⟩ := gen_ne h₁ h₂ h₃ h₄
  have g10 := g01.symm
  have g20 := g02.symm
  have g30 := g03.symm
  have g40 := g04.symm
  have g21 := g12.symm
  have g31 := g13.symm
  have g41 := g14.symm
  have g32 := g23.symm
  have g42 := g24.symm
  have g43 := g34.symm
  exact monicStep hn hp (bokutShiaoRelation i₄ i₃ j) (bokutShiaoRelation_mem hn hp h₄ (by omega))
    (bsJ3_hrel h₄ hj) (bsJ3_hlm h₄ hj)
    (by simp [*])
    [] [(U11 i₀ i₁ i₂ i₃ i₄ j, -1)]
    ([(⟨i₂⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n)]) ([]) _ _ 1 one_ne_zero
    (by simp [V8]) (by simp [V9])
    (by simp [V8, U11, *])

theorem s21 (hn : 0 < n) (h₁ : i₁.val + 1 = i₀.val) (h₂ : i₂.val + 1 = i₁.val) (h₃ : i₃.val + 1 = i₂.val) (h₄ : i₄.val + 1 = i₃.val) (_hj : j.val ≤ i₄.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T20 i₀ i₁ i₂ i₃ i₄ j) (T21 i₀ i₁ i₂ i₃ i₄ j) := by
  obtain ⟨g01, g02, g03, g04, g12, g13, g14, g23, g24, g34⟩ := gen_ne h₁ h₂ h₃ h₄
  have g10 := g01.symm
  have g20 := g02.symm
  have g30 := g03.symm
  have g40 := g04.symm
  have g21 := g12.symm
  have g31 := g13.symm
  have g41 := g14.symm
  have g32 := g23.symm
  have g42 := g24.symm
  have g43 := g34.symm
  exact monicStep hn hp (farCommRelation i₂ i₄) (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i₄ i₂) (farCommRelation_lm i₂ i₄ (by omega))
    (by simp [*])
    [] [(U11 i₀ i₁ i₂ i₃ i₄ j, -1)]
    ([(⟨i₂⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n)]) ([(⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j) _ _ 1 one_ne_zero
    (by simp [V9]) (by simp [V10])
    (by simp [V9, U11, *])

theorem s22 (hn : 0 < n) (h₁ : i₁.val + 1 = i₀.val) (h₂ : i₂.val + 1 = i₁.val) (h₃ : i₃.val + 1 = i₂.val) (h₄ : i₄.val + 1 = i₃.val) (_hj : j.val ≤ i₄.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T21 i₀ i₁ i₂ i₃ i₄ j) (T22 i₀ i₁ i₂ i₃ i₄ j) := by
  obtain ⟨g01, g02, g03, g04, g12, g13, g14, g23, g24, g34⟩ := gen_ne h₁ h₂ h₃ h₄
  have g10 := g01.symm
  have g20 := g02.symm
  have g30 := g03.symm
  have g40 := g04.symm
  have g21 := g12.symm
  have g31 := g13.symm
  have g41 := g14.symm
  have g32 := g23.symm
  have g42 := g24.symm
  have g43 := g34.symm
  exact monicStep hn hp (farCommRelation i₁ i₄) (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i₄ i₁) (farCommRelation_lm i₁ i₄ (by omega))
    (by simp [*])
    [] [(U11 i₀ i₁ i₂ i₃ i₄ j, -1)]
    ([(⟨i₂⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n)]) ([(⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j) _ _ 1 one_ne_zero
    (by simp [V10]) (by simp [V11])
    (by simp [V10, U11, *])

theorem s23 (hn : 0 < n) (h₁ : i₁.val + 1 = i₀.val) (h₂ : i₂.val + 1 = i₁.val) (h₃ : i₃.val + 1 = i₂.val) (h₄ : i₄.val + 1 = i₃.val) (_hj : j.val ≤ i₄.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T22 i₀ i₁ i₂ i₃ i₄ j) (T23 i₀ i₁ i₂ i₃ i₄ j) := by
  obtain ⟨g01, g02, g03, g04, g12, g13, g14, g23, g24, g34⟩ := gen_ne h₁ h₂ h₃ h₄
  have g10 := g01.symm
  have g20 := g02.symm
  have g30 := g03.symm
  have g40 := g04.symm
  have g21 := g12.symm
  have g31 := g13.symm
  have g41 := g14.symm
  have g32 := g23.symm
  have g42 := g24.symm
  have g43 := g34.symm
  exact monicStep hn hp (farCommRelation i₀ i₄) (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i₄ i₀) (farCommRelation_lm i₀ i₄ (by omega))
    (by simp [*])
    [] [(U11 i₀ i₁ i₂ i₃ i₄ j, -1)]
    ([(⟨i₂⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)]) ([(⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j) _ _ 1 one_ne_zero
    (by simp [V11]) (by simp [U11])
    (by simp [V11, U11, *])

end

theorem T23_isZero (i₀ i₁ i₂ i₃ i₄ j : Fin n) : (T23 i₀ i₁ i₂ i₃ i₄ j).isZero := by
  intro m
  simp only [T23, U11, U11,
    AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil,
    decide_eq_true_eq]
  split_ifs <;>
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  ring

/-- The composition of the rule at the general depth `j` with the rule at
depth `3`, overlapping in the trailing `σᵢ`. -/
noncomputable def oc (i₀ i₁ i₂ i₃ i₄ j : Fin n) (h₁ : i₁.val + 1 = i₀.val) (h₂ : i₂.val + 1 = i₁.val) (h₃ : i₃.val + 1 = i₂.val) (h₄ : i₄.val + 1 = i₃.val) (hj : j.val ≤ i₄.val) :
    OverlapComposition (HeckeGen n) ℝ (heckeOrder n) where
  rule₁ := bokutShiaoRelation i₁ i₀ j
  rule₂ := bokutShiaoRelation i₁ i₀ i₃
  left := [(⟨i₀⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j
  overlap := [(⟨i₀⟩ : HeckeGen n)]
  right := [(⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n)]
  lm₁_decomp := by rw [bsJ0_hlm h₁ h₂ h₃ h₄ hj]
  lm₂_decomp := by rw [bsF1_0_3_hlm h₁ h₂ h₃]; rfl
  overlap_nonempty := by simp

/-- **The S-polynomial.** -/
theorem oc_spoly_coeff {i₀ i₁ i₂ i₃ i₄ j : Fin n} (h₁ : i₁.val + 1 = i₀.val) (h₂ : i₂.val + 1 = i₁.val) (h₃ : i₃.val + 1 = i₂.val) (h₄ : i₄.val + 1 = i₃.val) (hj : j.val ≤ i₄.val)
    (m : Monomial (HeckeGen n)) :
    (oc i₀ i₁ i₂ i₃ i₄ j h₁ h₂ h₃ h₄ hj).spoly.coeff m = (T0 i₀ i₁ i₂ i₃ i₄ j).coeff m := by
  show (bokutShiaoRelation i₁ i₀ i₃).lc (heckeOrder n)
      * (AlgElement.contextMul [] (bokutShiaoRelation i₁ i₀ j).relation
          [(⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n)]).coeff m
    - (bokutShiaoRelation i₁ i₀ j).lc (heckeOrder n)
      * (AlgElement.contextMul ([(⟨i₀⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j)
          (bokutShiaoRelation i₁ i₀ i₃).relation []).coeff m
    = _
  rw [bokutShiaoRelation_lc h₁ (by omega), bokutShiaoRelation_lc h₁ (by omega),
    one_mul, one_mul,
    AlgElement.contextMul_coeff_congr [] [(⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n), (⟨i₀⟩ : HeckeGen n)]
      (bsJ0_hrel h₁ h₂ h₃ h₄ hj) m,
    AlgElement.contextMul_coeff_congr ([(⟨i₀⟩ : HeckeGen n), (⟨i₁⟩ : HeckeGen n), (⟨i₂⟩ : HeckeGen n), (⟨i₃⟩ : HeckeGen n)] ++ descWord i₄ j) []
      (bsF1_0_3_hrel h₁ h₂ h₃) m]
  simp only [T0, V0, U0,
    AlgElement.contextMul_ofTerms_coeff, List.map_cons,
    List.map_nil, List.nil_append, List.append_nil, List.cons_append,
    List.append_assoc, AlgElement.ofTerms_coeff, List.filter_cons,
    List.filter_nil, decide_eq_true_eq]
  split_ifs <;>
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

/-- **23 steps, to zero, at every depth `j ≤ i − 4`.** -/
theorem resolves (hp : HeckeParams) {i₀ i₁ i₂ i₃ i₄ j : Fin n} (hn : 0 < n)
    (h₁ : i₁.val + 1 = i₀.val) (h₂ : i₂.val + 1 = i₁.val) (h₃ : i₃.val + 1 = i₂.val) (h₄ : i₄.val + 1 = i₃.val) (hj : j.val ≤ i₄.val) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (oc i₀ i₁ i₂ i₃ i₄ j h₁ h₂ h₃ h₄ hj).spoly nf ∧ nf.isZero := by
  refine reducesToZero_congr ⟨T23 i₀ i₁ i₂ i₃ i₄ j,
    ⟨(MultiStepReduction.refl (T0 i₀ i₁ i₂ i₃ i₄ j))
      |>.step (s1 hp hn h₁ h₂ h₃ h₄ hj)
      |>.step (s2 hp hn h₁ h₂ h₃ h₄ hj)
      |>.step (s3 hp hn h₁ h₂ h₃ h₄ hj)
      |>.step (s4 hp hn h₁ h₂ h₃ h₄ hj)
      |>.step (s5 hp hn h₁ h₂ h₃ h₄ hj)
      |>.step (s6 hp hn h₁ h₂ h₃ h₄ hj)
      |>.step (s7 hp hn h₁ h₂ h₃ h₄ hj)
      |>.step (s8 hp hn h₁ h₂ h₃ h₄ hj)
      |>.step (s9 hp hn h₁ h₂ h₃ h₄ hj)
      |>.step (s10 hp hn h₁ h₂ h₃ h₄ hj)
      |>.step (s11 hp hn h₁ h₂ h₃ h₄ hj)
      |>.step (s12 hp hn h₁ h₂ h₃ h₄ hj)
      |>.step (s13 hp hn h₁ h₂ h₃ h₄ hj)
      |>.step (s14 hp hn h₁ h₂ h₃ h₄ hj)
      |>.step (s15 hp hn h₁ h₂ h₃ h₄ hj)
      |>.step (s16 hp hn h₁ h₂ h₃ h₄ hj)
      |>.step (s17 hp hn h₁ h₂ h₃ h₄ hj)
      |>.step (s18 hp hn h₁ h₂ h₃ h₄ hj)
      |>.step (s19 hp hn h₁ h₂ h₃ h₄ hj)
      |>.step (s20 hp hn h₁ h₂ h₃ h₄ hj)
      |>.step (s21 hp hn h₁ h₂ h₃ h₄ hj)
      |>.step (s22 hp hn h₁ h₂ h₃ h₄ hj)
      |>.step (s23 hp hn h₁ h₂ h₃ h₄ hj),
      isNormalForm_of_isZero (T23_isZero i₀ i₁ i₂ i₃ i₄ j)⟩, T23_isZero i₀ i₁ i₂ i₃ i₄ j⟩ ?_
  intro m
  exact oc_spoly_coeff h₁ h₂ h₃ h₄ hj m

end BokutShiaoCornerDepth3

/-! ## §4af  The block that drives the whole `a > b` corner

§4ad and §4ae close the corner's `b = 2` and `b = 3` columns by writing their
fifteen and twenty-three steps out one at a time. That does not scale: the chain
is `b² + 3b + 5` steps long, so column `b` needs a longer script than column
`b − 1` and no fixed script covers them all.

It does not have to. Setting the two columns side by side shows the chain is not
a flat list of steps but **a loop over a single index**, and this section proves
the body of that loop once and for all.

Write `D = descWord i j₁` for the long run and `j₂` for the short one. The claim
is that both terms of the S-polynomial march down through the invariants

    V side:   R ++ D ++ descWord k j₂                →  (R ++ [σ_{k−1}]) ++ D ++ descWord (k−1) j₂
    U side:   Q ++ D ++ descWord k j₂ ++ [σᵢ]        →  (Q ++ [σ_{k−1}]) ++ D ++ descWord (k−1) j₂ ++ [σᵢ]

as `k` runs from `i` down past `j₂`, and that each pass is the same two moves:

* one **Bokut–Shiao step at top `k`**, which is available because the letter `σ_k`
  ending `descWord k j₁` inside `D` is immediately followed by the `σ_k` that
  heads `descWord k j₂` — the two runs meet exactly there, which is what makes
  the redex `bsWord₁ k j₁`; and
* one **leftward transport** of the newly exposed `σ_{k−1}` across the letters of
  `D` lying above `k`, which is `farComm_transport_left` (§4v), its side
  condition supplied by `descWord_index_ge` (every letter of a descending run
  from `i` down to `k+1` has index `> (k−1) + 1`).

`blockStep` below is that pass. The part of `D` above `k` enters as an abstract
`Y` rather than as `descWord i (k+1)`, which costs nothing and avoids naming
`k + 1` — needed, since the first pass has `k = i` and no such index exists.

The counts this predicts are exactly the measured ones. The `V` side runs the
loop for `k = i` down to `j₂`, preceded by two setup steps; the `U` side runs it
for `k = i−1` down to `j₂` and is followed by two closing steps. Each pass at
depth `d = i − k` costs `1 + d`, so

    V = 2 + (b+1) + b(b+1)/2,   U = b + b(b+1)/2 + 2,   V + U = b² + 3b + 5

matching the confluence engine at every `b` from 2 to 7 and every `a > b`,
including `a = b + 1`, where the engine's own deg-lex strategy interleaves the
passes differently but the chain built from these blocks is still a legal
reduction — a `SingleStepReduction` may rewrite any redex, not only the largest.
-/

/-- A descending run from below its own floor is empty. -/
theorem descWord_of_lt {n : ℕ} {i j : Fin n} (hij : i.val < j.val) :
    descWord i j = [] := by
  simp only [descWord, List.map_eq_nil_iff, List.reverse_eq_nil_iff,
    List.filter_eq_nil_iff, decide_eq_true_eq]
  intro k _
  omega

/-- `descWord_cons` at the boundary. The original needs the floor to lie at or
below `i − 1`; this needs it only at or below `i`, the extra case being `j = i`,
where the tail is empty rather than a shorter run. The corner loop's last pass
is exactly that case, so it cannot use the original. -/
theorem descWord_cons_le {n : ℕ} {i' i j : Fin n}
    (hi : i'.val + 1 = i.val) (hj : j.val ≤ i.val) :
    descWord i j = (⟨i⟩ : HeckeGen n) :: descWord i' j := by
  rcases le_or_gt j.val i'.val with h | h
  · exact descWord_cons hi h
  · have hji : j = i := Fin.ext (by omega)
    subst hji
    rw [descWord_self, descWord_of_lt h]

namespace CornerBlock

variable {n : ℕ}

/-- **One pass of the corner loop**: a Bokut–Shiao step at top `k`, then the
newly exposed `σ_{k−1}` carried left across `Y`.

`Y` is the part of the long run `descWord i j₁` lying above `k`; `R` is whatever
has already accumulated to the left, `S` whatever trails on the right (empty on
the `V` side, `[σᵢ]` on the `U` side). The two collision hypotheses are the ones
`monicStep` and `farComm_transport_left` ask for: the other terms of the element
must miss the word being rewritten, and must miss every word the transport passes
through. -/
theorem blockStep (hn : 0 < n) (hp : HeckeParams) {i j₁ j₂ k kd : Fin n}
    (hk : kd.val + 1 = k.val) (hj₁ : j₁.val ≤ kd.val) (hj₂ : j₂.val ≤ k.val)
    (Y R S : Monomial (HeckeGen n))
    (hY : ∀ y ∈ Y, kd.val + 1 < y.index.val)
    (hD : descWord i j₁ = Y ++ ((⟨k⟩ : HeckeGen n) :: descWord kd j₁))
    (c : ℝ) (hc : c ≠ 0) (L₁ L₂ : List (Monomial (HeckeGen n) × ℝ))
    (hne : ∀ q ∈ (L₁ ++ L₂).map Prod.fst,
      q ≠ R ++ (descWord i j₁ ++ (descWord k j₂ ++ S)))
    (hcol : ∀ u v : Monomial (HeckeGen n), u ++ v = Y → u ≠ [] →
      ∀ q ∈ (L₁ ++ L₂).map Prod.fst,
        q ≠ R ++ (u ++ ((⟨kd⟩ : HeckeGen n) ::
          (v ++ (((⟨k⟩ : HeckeGen n) :: descWord kd j₁) ++ (descWord kd j₂ ++ S)))))) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms
        (L₁ ++ (R ++ (descWord i j₁ ++ (descWord k j₂ ++ S)), c) :: L₂))
      (AlgElement.ofTerms
        (L₁ ++ (R ++ ((⟨kd⟩ : HeckeGen n)
          :: (descWord i j₁ ++ (descWord kd j₂ ++ S))), c) :: L₂)) := by
  have hkdk : (⟨kd⟩ : HeckeGen n) ≠ ⟨k⟩ := by
    intro hcon
    have := congrArg HeckeGen.rank hcon
    simp only [HeckeGen.rank] at this
    omega
  have hdk : descWord k j₂ = (⟨k⟩ : HeckeGen n) :: descWord kd j₂ :=
    descWord_cons_le hk hj₂
  have hLR : bsWord₂ kd k j₁ ≠ bsWord₁ k j₁ := by
    rw [bsWord₁_cons hk hj₁, bsWord₂]
    simp [hkdk]
  -- the word after the Bokut–Shiao step, before anything is transported
  refine MultiStepReduction.head
    (g := AlgElement.ofTerms (L₁ ++ (R ++ (Y ++ ((⟨kd⟩ : HeckeGen n) ::
      (((⟨k⟩ : HeckeGen n) :: descWord kd j₁) ++ (descWord kd j₂ ++ S)))), c) :: L₂))
    ?_ ?_
  · exact monicStep hn hp (bokutShiaoRelation kd k j₁)
      (bokutShiaoRelation_mem hn hp hk hj₁)
      (fun v => rfl) (bokutShiaoRelation_lm hk hj₁) hLR
      L₁ L₂ (R ++ Y) (descWord kd j₂ ++ S) _ _ c hc
      (by rw [hD, hdk, bsWord₁, descWord_cons hk hj₁]; simp)
      (by rw [bsWord₂]; simp)
      (by simpa using hne)
  · have := farComm_transport_left_sources hn hp kd c hc L₁ L₂ Y R
      (((⟨k⟩ : HeckeGen n) :: descWord kd j₁) ++ (descWord kd j₂ ++ S)) hY hcol
    rw [hD]
    simpa using this

/-- **The loop's first pass**, where `k = i` and nothing lies above it: `Y` is
empty and the transport is the identity, so the pass is the Bokut–Shiao step
alone. Only two non-collision facts are needed, one per endpoint — with `Y` empty
the transport passes through no intermediate word. -/
theorem blockStep_top (hn : 0 < n) (hp : HeckeParams) {i j₁ j₂ kd : Fin n}
    (hk : kd.val + 1 = i.val) (hj₁ : j₁.val ≤ kd.val) (hj₂ : j₂.val ≤ kd.val)
    (R S : Monomial (HeckeGen n)) (c : ℝ) (hc : c ≠ 0)
    (L₁ L₂ : List (Monomial (HeckeGen n) × ℝ))
    (hne : ∀ q ∈ (L₁ ++ L₂).map Prod.fst,
      q ≠ R ++ (descWord i j₁ ++ (descWord i j₂ ++ S)))
    :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms
        (L₁ ++ (R ++ (descWord i j₁ ++ (descWord i j₂ ++ S)), c) :: L₂))
      (AlgElement.ofTerms
        (L₁ ++ (R ++ ((⟨kd⟩ : HeckeGen n)
          :: (descWord i j₁ ++ (descWord kd j₂ ++ S))), c) :: L₂)) := by
  refine blockStep hn hp hk hj₁ (by omega) [] R S (by simp)
    (by rw [descWord_cons hk hj₁]; rfl) c hc L₁ L₂ hne ?_
  intro u v huv hu
  exact absurd (List.append_eq_nil_iff.mp huv).1 hu

/-- **The loop.** `blockStep` iterated: `k` walks down from its starting value to
`e`, one pass per index, and what those passes leave behind is the descending run
`descWord kd ed` accumulated in front.

The induction is on the number of passes still to come. It carries `Y` — the part
of the long run lying above `k` — as a parameter rather than as `descWord i (k+1)`,
so each pass hands the next one `Y ++ [σ_k]` and no index above `k` is ever named.

Stated for a single term, where the collision hypotheses of `blockStep` are
vacuous. That is the whole combinatorial content of the `a > b` corner: what
remains for the two-term S-polynomial is bookkeeping about which words the
bystanding term must avoid, not further rewriting. -/
theorem loop (hn : 0 < n) (hp : HeckeParams) {i j₁ j₂ e ed : Fin n}
    (hed : ed.val + 1 = e.val) (hj₁ : j₁.val ≤ ed.val) (hj₂ : j₂.val ≤ e.val)
    (S : Monomial (HeckeGen n)) (c : ℝ) (hc : c ≠ 0) :
    ∀ (m : ℕ) (k kd : Fin n) (A Y : Monomial (HeckeGen n)),
      kd.val + 1 = k.val → k.val = e.val + m →
      (∀ y ∈ Y, kd.val + 1 < y.index.val) →
      descWord i j₁ = Y ++ ((⟨k⟩ : HeckeGen n) :: descWord kd j₁) →
      MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
        (AlgElement.ofTerms [(A ++ (descWord i j₁ ++ (descWord k j₂ ++ S)), c)])
        (AlgElement.ofTerms
          [(A ++ (descWord kd ed ++ (descWord i j₁ ++ (descWord ed j₂ ++ S))), c)]) := by
  intro m
  induction m with
  | zero =>
    intro k kd A Y hk hke hY hD
    have hke' : k.val = e.val := by omega
    have hj₂k : j₂.val ≤ k.val := by omega
    have hkde : kd = ed := Fin.ext (by omega)
    subst hkde
    have hstep := blockStep hn hp hk hj₁ hj₂k Y A S hY hD c hc [] []
      (by simp) (by simp)
    rw [descWord_self]
    simpa using hstep
  | succ m ih =>
    intro k kd A Y hk hke hY hD
    have hkdlt : kd.val < n := kd.isLt
    have hkdlow : ed.val ≤ kd.val := by omega
    have hkdpos : 0 < kd.val := by omega
    have hj₁kd : j₁.val ≤ kd.val := by omega
    have hj₂k : j₂.val ≤ k.val := by omega
    refine MultiStepReduction.trans
      (blockStep hn hp hk hj₁kd hj₂k Y A S hY hD c hc [] [] (by simp) (by simp)) ?_
    obtain ⟨kdd, hkdd⟩ : ∃ kdd : Fin n, kdd.val + 1 = kd.val :=
      ⟨⟨kd.val - 1, by omega⟩, by show kd.val - 1 + 1 = kd.val; omega⟩
    have hsplit : descWord kd j₁ = (⟨kd⟩ : HeckeGen n) :: descWord kdd j₁ :=
      descWord_cons_le hkdd (by omega)
    have hrun : descWord kd ed = (⟨kd⟩ : HeckeGen n) :: descWord kdd ed :=
      descWord_cons_le hkdd (by omega)
    have hnext := ih kd kdd (A ++ [(⟨kd⟩ : HeckeGen n)]) (Y ++ [(⟨k⟩ : HeckeGen n)])
      hkdd (by omega)
      (by
        intro y hy
        rcases List.mem_append.mp hy with hy | hy
        · have := hY y hy
          omega
        · have hyk : y = (⟨k⟩ : HeckeGen n) := by simpa using hy
          subst hyk
          show kdd.val + 1 < k.val
          omega)
      (by rw [hD, hsplit]; simp)
    rw [hrun]
    simpa using hnext

/-- **The loop, entered at the top.** The first pass has `k = i`, so nothing of
the long run lies above it and `Y` is empty; `m` is the number of passes less one.
This is the form the corner's two terms are actually reduced by, and it witnesses
that `loop`'s hypotheses are satisfiable. -/
theorem loopFromTop (hn : 0 < n) (hp : HeckeParams) {i j₁ j₂ e ed idd : Fin n}
    (m : ℕ) (hed : ed.val + 1 = e.val) (hj₁ : j₁.val ≤ ed.val)
    (hj₂ : j₂.val ≤ e.val) (hid : idd.val + 1 = i.val) (hm : i.val = e.val + m)
    (A S : Monomial (HeckeGen n)) (c : ℝ) (hc : c ≠ 0) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms [(A ++ (descWord i j₁ ++ (descWord i j₂ ++ S)), c)])
      (AlgElement.ofTerms
        [(A ++ (descWord idd ed ++ (descWord i j₁ ++ (descWord ed j₂ ++ S))), c)]) :=
  loop hn hp hed hj₁ hj₂ S c hc m i idd A [] hid hm (by simp)
    (by rw [descWord_cons_le hid (by omega)]; simp)

/-! ### Carrying a bystanding term through the loop

The corner's S-polynomial has two terms, so each pass of the loop rewrites one
while the other sits by, and `blockStep` must be told the bystander is not the
word being rewritten. Two facts make that uniform.

First, **the bystander does not move**. At pass `k` it is
`A ++ descWord kd ed ++ ⋯`, and after the pass `A` has grown by `σ_kd` while the
run has shortened to `descWord kdd ed` — so `A ++ [σ_kd] ++ descWord kdd ed` is
again `A ++ descWord kd ed`. It is literally the same word at every pass.

Second, **every word a pass rewrites begins, after `A`, with `σ_i`**, the head of
the long run: the pass's own source is `A ++ (descWord i j₁ ++ ⋯)`, and each word
the transport visits is `A ++ (u ++ ⋯)` with `u` a non-empty prefix of the part of
the long run above `k`. The bystander instead begins with `σ_kd`, and `kd < i`.
So one letter separates the bystander from everything in sight. -/

/-- Two words with a common prefix differ as soon as the next letter does. -/
theorem append_cons_ne {n : ℕ} {A B C : Monomial (HeckeGen n)} {x y : HeckeGen n}
    (hxy : x ≠ y) : A ++ (x :: B) ≠ A ++ (y :: C) := by
  intro hcon
  have h := List.append_cancel_left hcon
  injection h with h1 _
  exact hxy h1

/-- The bystander is not the word the pass rewrites. -/
theorem pass_hne {n : ℕ} {i j₁ j₂ k kd ed : Fin n} (hji : j₁.val ≤ i.val)
    (hedkd : ed.val ≤ kd.val) (hkdi : kd.val < i.val)
    (A S : Monomial (HeckeGen n)) (c' : ℝ) :
    ∀ q ∈ (([] : List (Monomial (HeckeGen n) × ℝ)) ++
        [(A ++ (descWord kd ed ++ (descWord i j₁ ++ (descWord ed j₂ ++ S))), c')]).map
        Prod.fst,
      q ≠ A ++ (descWord i j₁ ++ (descWord k j₂ ++ S)) := by
  intro q hq
  simp only [List.nil_append, List.map_cons, List.map_nil, List.mem_cons,
    List.not_mem_nil, or_false] at hq
  subst hq
  obtain ⟨T, hT⟩ := descWord_head hedkd
  obtain ⟨Dt, hDt⟩ := descWord_head hji
  have hgen : (⟨kd⟩ : HeckeGen n) ≠ ⟨i⟩ := by
    intro hcon
    have := congrArg HeckeGen.rank hcon
    simp only [HeckeGen.rank] at this
    omega
  rw [hT, hDt]
  simp only [List.cons_append]
  exact append_cons_ne hgen

/-- The bystander is not any word the pass's transport visits. Each such word
starts, after `A`, with a letter of the run above `k`, and every one of those is
more than one above `σ_kd`. -/
theorem pass_hcol {n : ℕ} {i j₁ j₂ k kd ed : Fin n} (hedkd : ed.val ≤ kd.val)
    (A S Y : Monomial (HeckeGen n)) (c' : ℝ)
    (hY : ∀ y ∈ Y, kd.val + 1 < y.index.val) :
    ∀ u v : Monomial (HeckeGen n), u ++ v = Y → u ≠ [] →
      ∀ q ∈ (([] : List (Monomial (HeckeGen n) × ℝ)) ++
          [(A ++ (descWord kd ed ++ (descWord i j₁ ++ (descWord ed j₂ ++ S))), c')]).map
          Prod.fst,
        q ≠ A ++ (u ++ ((⟨kd⟩ : HeckeGen n) ::
          (v ++ (((⟨k⟩ : HeckeGen n) :: descWord kd j₁) ++ (descWord kd j₂ ++ S))))) := by
  intro u v huv hu q hq
  simp only [List.nil_append, List.map_cons, List.map_nil, List.mem_cons,
    List.not_mem_nil, or_false] at hq
  subst hq
  obtain ⟨y₀, u', rfl⟩ := List.exists_cons_of_ne_nil hu
  have hy₀ : y₀ ∈ Y := by rw [← huv]; simp
  have hlt := hY y₀ hy₀
  have hgen : (⟨kd⟩ : HeckeGen n) ≠ y₀ := by
    intro hcon
    have h2 : y₀.index = kd := by rw [← hcon]
    rw [h2] at hlt
    omega
  obtain ⟨T, hT⟩ := descWord_head hedkd
  rw [hT]
  simp only [List.cons_append]
  exact append_cons_ne hgen

/-- **The loop, with the S-polynomial's other term riding along.** Same walk as
`loop`, but the element carries a second term throughout — the word the loop is
heading for, which is what the corner's two reductions meet at. Because the
bystander does not move (see above), it is one fixed word and the two
distinctness obligations of each pass are discharged uniformly by `pass_hne` and
`pass_hcol`. -/
theorem loopTwo (hn : 0 < n) (hp : HeckeParams) {i j₁ j₂ e ed : Fin n}
    (hed : ed.val + 1 = e.val) (hj₁ : j₁.val ≤ ed.val) (hj₂ : j₂.val ≤ e.val)
    (hji : j₁.val ≤ i.val) (S : Monomial (HeckeGen n)) (c c' : ℝ) (hc : c ≠ 0) :
    ∀ (m : ℕ) (k kd : Fin n) (A Y : Monomial (HeckeGen n)),
      kd.val + 1 = k.val → k.val = e.val + m → k.val ≤ i.val →
      (∀ y ∈ Y, kd.val + 1 < y.index.val) →
      descWord i j₁ = Y ++ ((⟨k⟩ : HeckeGen n) :: descWord kd j₁) →
      MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
        (AlgElement.ofTerms
          [(A ++ (descWord i j₁ ++ (descWord k j₂ ++ S)), c),
           (A ++ (descWord kd ed ++ (descWord i j₁ ++ (descWord ed j₂ ++ S))), c')])
        (AlgElement.ofTerms
          [(A ++ (descWord kd ed ++ (descWord i j₁ ++ (descWord ed j₂ ++ S))), c),
           (A ++ (descWord kd ed ++ (descWord i j₁ ++ (descWord ed j₂ ++ S))), c')]) := by
  intro m
  induction m with
  | zero =>
    intro k kd A Y hk hke hki hY hD
    have hj₂k : j₂.val ≤ k.val := by omega
    have hkdi : kd.val < i.val := by omega
    have hkde : kd = ed := Fin.ext (by omega)
    subst hkde
    have hstep := blockStep hn hp hk hj₁ hj₂k Y A S hY hD c hc []
      [(A ++ (descWord kd kd ++ (descWord i j₁ ++ (descWord kd j₂ ++ S))), c')]
      (pass_hne hji (le_refl _) hkdi A S c')
      (pass_hcol (le_refl _) A S Y c' hY)
    simpa [descWord_self] using hstep
  | succ m ih =>
    intro k kd A Y hk hke hki hY hD
    have hkdlt : kd.val < n := kd.isLt
    have hkdlow : ed.val ≤ kd.val := by omega
    have hkdpos : 0 < kd.val := by omega
    have hj₁kd : j₁.val ≤ kd.val := by omega
    have hj₂k : j₂.val ≤ k.val := by omega
    have hkdi : kd.val < i.val := by omega
    refine MultiStepReduction.trans
      (blockStep hn hp hk hj₁kd hj₂k Y A S hY hD c hc []
        [(A ++ (descWord kd ed ++ (descWord i j₁ ++ (descWord ed j₂ ++ S))), c')]
        (pass_hne hji hkdlow hkdi A S c')
        (pass_hcol hkdlow A S Y c' hY)) ?_
    obtain ⟨kdd, hkdd⟩ : ∃ kdd : Fin n, kdd.val + 1 = kd.val :=
      ⟨⟨kd.val - 1, by omega⟩, by show kd.val - 1 + 1 = kd.val; omega⟩
    have hsplit : descWord kd j₁ = (⟨kd⟩ : HeckeGen n) :: descWord kdd j₁ :=
      descWord_cons_le hkdd (by omega)
    have hrun : descWord kd ed = (⟨kd⟩ : HeckeGen n) :: descWord kdd ed :=
      descWord_cons_le hkdd (by omega)
    have hnext := ih kd kdd (A ++ [(⟨kd⟩ : HeckeGen n)]) (Y ++ [(⟨k⟩ : HeckeGen n)])
      hkdd (by omega) (by omega)
      (by
        intro y hy
        rcases List.mem_append.mp hy with hy | hy
        · have := hY y hy
          omega
        · have hyk : y = (⟨k⟩ : HeckeGen n) := by simpa using hy
          subst hyk
          show kdd.val + 1 < k.val
          omega)
      (by rw [hD, hsplit]; simp)
    rw [hrun]
    simpa using hnext

/-- `loopTwo` entered at the top, where `Y` is empty. This is the shape in which
each of the corner's two terms is actually reduced: `A` is what already sits to
the left of the long run, `S` what trails it (empty for the first term, `[σᵢ]` for
the second), and the second listed term is the word they meet at. -/
theorem loopTwoFromTop (hn : 0 < n) (hp : HeckeParams) {i j₁ j₂ e ed idd : Fin n}
    (m : ℕ) (hed : ed.val + 1 = e.val) (hj₁ : j₁.val ≤ ed.val)
    (hj₂ : j₂.val ≤ e.val) (hid : idd.val + 1 = i.val) (hm : i.val = e.val + m)
    (A S : Monomial (HeckeGen n)) (c c' : ℝ) (hc : c ≠ 0) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms
        [(A ++ (descWord i j₁ ++ (descWord i j₂ ++ S)), c),
         (A ++ (descWord idd ed ++ (descWord i j₁ ++ (descWord ed j₂ ++ S))), c')])
      (AlgElement.ofTerms
        [(A ++ (descWord idd ed ++ (descWord i j₁ ++ (descWord ed j₂ ++ S))), c),
         (A ++ (descWord idd ed ++ (descWord i j₁ ++ (descWord ed j₂ ++ S))), c')]) :=
  loopTwo hn hp hed hj₁ hj₂ (by omega) S c c' hc m i idd A [] hid hm (le_refl _)
    (by simp) (by rw [descWord_cons_le hid (by omega)]; simp)

/-- **The loop against an arbitrary term list, with the source-only collision
hypothesis.**

Two generalisations of `loopTwo` at once, both forced by the corner.

**Source-only collisions.** `loopTwoGen` below asks that the parked word `P` be
no extension of `A` at all. That is sufficient — every word any pass rewrites
does have the form `A ++ z` — but not necessary, and
`hecke_prefix_head_separation.py` measures where the difference bites: at `2a`
steps of the corner's closing phase no choice of left context satisfies it, while
**every source in the chain is unique**, so the precise condition holds
throughout.

What the loop actually needs is that each parked word differ from the two
families `blockStep` asks about, at every level. The accumulator only ever grows
on the right of `A`, so quantifying over that growth `D` makes the hypothesis
closed under the recursion: descending a level replaces `D` by `σ_kd :: D`.

**An arbitrary term list.** `blockStep` has taken general `L₁`/`L₂` all along;
`loopTwo` and its descendants fixed them to `[(P, c')]` and `[]`, which puts the
parked term *first*. `ofTerms` is a representation rather than a normal form, so
that choice is not free: a chain ending at `[(P, c'), (w, c)]` does not compose
with one starting at `[(w, c), (P, c')]`, even though the two are the same
element. Carrying `L₁` and `L₂` through the induction removes the choice, and
`loopTwoGenSources` / `loopTwoGenRightSources` are the two slots. The corner's
opening phase needs both: the U-side loop parks V and the V-side loop parks U. -/
theorem loopListSources (hn : 0 < n) (hp : HeckeParams) {i j₁ j₂ e ed : Fin n}
    (hed : ed.val + 1 = e.val) (hj₁ : j₁.val ≤ ed.val) (hj₂ : j₂.val ≤ e.val)
    (S : Monomial (HeckeGen n)) (L₁ L₂ : List (Monomial (HeckeGen n) × ℝ))
    (c : ℝ) (hc : c ≠ 0) :
    ∀ (m : ℕ) (k kd : Fin n) (A Y : Monomial (HeckeGen n)),
      kd.val + 1 = k.val → k.val = e.val + m →
      (∀ P ∈ (L₁ ++ L₂).map Prod.fst,
        ∀ (D Y' : Monomial (HeckeGen n)) (k' kd' : Fin n),
        (P ≠ A ++ (D ++ (descWord i j₁ ++ (descWord k' j₂ ++ S)))) ∧
        (∀ u v : Monomial (HeckeGen n), u ++ v = Y' → u ≠ [] →
          P ≠ A ++ (D ++ (u ++ ((⟨kd'⟩ : HeckeGen n) ::
            (v ++ (((⟨k'⟩ : HeckeGen n) :: descWord kd' j₁) ++
              (descWord kd' j₂ ++ S)))))))) →
      (∀ y ∈ Y, kd.val + 1 < y.index.val) →
      descWord i j₁ = Y ++ ((⟨k⟩ : HeckeGen n) :: descWord kd j₁) →
      MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
        (AlgElement.ofTerms
          (L₁ ++ (A ++ (descWord i j₁ ++ (descWord k j₂ ++ S)), c) :: L₂))
        (AlgElement.ofTerms
          (L₁ ++
            (A ++ (descWord kd ed ++ (descWord i j₁ ++ (descWord ed j₂ ++ S))), c)
              :: L₂)) := by
  intro m
  induction m with
  | zero =>
    intro k kd A Y hk hke hP hY hD
    have hj₂k : j₂.val ≤ k.val := by omega
    have hkde : kd = ed := Fin.ext (by omega)
    subst hkde
    have hstep := blockStep hn hp hk hj₁ hj₂k Y A S hY hD c hc L₁ L₂
      (fun q hq => by simpa only [List.nil_append] using (hP q hq [] Y k kd).1)
      (fun u v huv hu q hq => by
        simpa only [List.nil_append] using (hP q hq [] Y k kd).2 u v huv hu)
    simpa [descWord_self] using hstep
  | succ m ih =>
    intro k kd A Y hk hke hP hY hD
    have hkdlt : kd.val < n := kd.isLt
    have hkdlow : ed.val ≤ kd.val := by omega
    have hkdpos : 0 < kd.val := by omega
    have hj₁kd : j₁.val ≤ kd.val := by omega
    have hj₂k : j₂.val ≤ k.val := by omega
    refine MultiStepReduction.trans
      (blockStep hn hp hk hj₁kd hj₂k Y A S hY hD c hc L₁ L₂
        (fun q hq => by simpa only [List.nil_append] using (hP q hq [] Y k kd).1)
        (fun u v huv hu q hq => by
          simpa only [List.nil_append] using (hP q hq [] Y k kd).2 u v huv hu)) ?_
    obtain ⟨kdd, hkdd⟩ : ∃ kdd : Fin n, kdd.val + 1 = kd.val :=
      ⟨⟨kd.val - 1, by omega⟩, by show kd.val - 1 + 1 = kd.val; omega⟩
    have hsplit : descWord kd j₁ = (⟨kd⟩ : HeckeGen n) :: descWord kdd j₁ :=
      descWord_cons_le hkdd (by omega)
    have hrun : descWord kd ed = (⟨kd⟩ : HeckeGen n) :: descWord kdd ed :=
      descWord_cons_le hkdd (by omega)
    have hnext := ih kd kdd (A ++ [(⟨kd⟩ : HeckeGen n)]) (Y ++ [(⟨k⟩ : HeckeGen n)])
      hkdd (by omega)
      (fun q hq D Y' k' kd' => by
        constructor
        · have := (hP q hq ([(⟨kd⟩ : HeckeGen n)] ++ D) Y' k' kd').1
          simpa only [List.append_assoc] using this
        · intro u v huv hu
          have := (hP q hq ([(⟨kd⟩ : HeckeGen n)] ++ D) Y' k' kd').2 u v huv hu
          simpa only [List.append_assoc] using this)
      (by
        intro y hy
        rcases List.mem_append.mp hy with hy | hy
        · have := hY y hy
          omega
        · have hyk : y = (⟨k⟩ : HeckeGen n) := by simpa using hy
          subst hyk
          show kdd.val + 1 < k.val
          omega)
      (by rw [hD, hsplit]; simp)
    rw [hrun]
    simpa using hnext

/-- **The loop with the parked term listed first**, the shape `loopTwoGen` and the
`a > b` corner use. `loopListSources` at `L₁ = [(P, c')]`, `L₂ = []`. -/
theorem loopTwoGenSources (hn : 0 < n) (hp : HeckeParams) {i j₁ j₂ e ed : Fin n}
    (hed : ed.val + 1 = e.val) (hj₁ : j₁.val ≤ ed.val) (hj₂ : j₂.val ≤ e.val)
    (S P : Monomial (HeckeGen n)) (c c' : ℝ) (hc : c ≠ 0) :
    ∀ (m : ℕ) (k kd : Fin n) (A Y : Monomial (HeckeGen n)),
      kd.val + 1 = k.val → k.val = e.val + m →
      (∀ (D Y' : Monomial (HeckeGen n)) (k' kd' : Fin n),
        (P ≠ A ++ (D ++ (descWord i j₁ ++ (descWord k' j₂ ++ S)))) ∧
        (∀ u v : Monomial (HeckeGen n), u ++ v = Y' → u ≠ [] →
          P ≠ A ++ (D ++ (u ++ ((⟨kd'⟩ : HeckeGen n) ::
            (v ++ (((⟨k'⟩ : HeckeGen n) :: descWord kd' j₁) ++
              (descWord kd' j₂ ++ S)))))))) →
      (∀ y ∈ Y, kd.val + 1 < y.index.val) →
      descWord i j₁ = Y ++ ((⟨k⟩ : HeckeGen n) :: descWord kd j₁) →
      MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
        (AlgElement.ofTerms
          [(P, c'), (A ++ (descWord i j₁ ++ (descWord k j₂ ++ S)), c)])
        (AlgElement.ofTerms
          [(P, c'),
           (A ++ (descWord kd ed ++ (descWord i j₁ ++ (descWord ed j₂ ++ S))), c)]) :=
  fun m k kd A Y hk hke hP hY hD =>
    loopListSources hn hp hed hj₁ hj₂ S [(P, c')] [] c hc m k kd A Y hk hke
      (fun q hq => by
        simp only [List.append_nil, List.map_cons, List.map_nil, List.mem_cons,
          List.not_mem_nil, or_false] at hq
        subst hq
        exact hP)
      hY hD

/-- **The loop with the parked term listed second.** `loopListSources` at
`L₁ = []`, `L₂ = [(P, c')]`.

`AlgElement.ofTerms` is a *representation*, not a normal form: the same element
with its two terms in the other order is a different value, so this does not
follow from `loopTwoGenSources` by rearrangement — it has to be the same
induction against the other slot of `blockStep`'s term list, which is what
`loopListSources` supplies.

The corner's opening phase needs exactly this. `loopTwoGen` forces the parked
term first, so the U-side loop ends at `[(V2, 1), (U0L, −1)]`; the V-side loop
that follows then has the *V* term active with the U term parked, and its source
must therefore list the U term first. Without this variant the two loops do not
compose without a change-of-representation argument. -/
theorem loopTwoGenRightSources (hn : 0 < n) (hp : HeckeParams) {i j₁ j₂ e ed : Fin n}
    (hed : ed.val + 1 = e.val) (hj₁ : j₁.val ≤ ed.val) (hj₂ : j₂.val ≤ e.val)
    (S P : Monomial (HeckeGen n)) (c c' : ℝ) (hc : c ≠ 0) :
    ∀ (m : ℕ) (k kd : Fin n) (A Y : Monomial (HeckeGen n)),
      kd.val + 1 = k.val → k.val = e.val + m →
      (∀ (D Y' : Monomial (HeckeGen n)) (k' kd' : Fin n),
        (P ≠ A ++ (D ++ (descWord i j₁ ++ (descWord k' j₂ ++ S)))) ∧
        (∀ u v : Monomial (HeckeGen n), u ++ v = Y' → u ≠ [] →
          P ≠ A ++ (D ++ (u ++ ((⟨kd'⟩ : HeckeGen n) ::
            (v ++ (((⟨k'⟩ : HeckeGen n) :: descWord kd' j₁) ++
              (descWord kd' j₂ ++ S)))))))) →
      (∀ y ∈ Y, kd.val + 1 < y.index.val) →
      descWord i j₁ = Y ++ ((⟨k⟩ : HeckeGen n) :: descWord kd j₁) →
      MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
        (AlgElement.ofTerms
          [(A ++ (descWord i j₁ ++ (descWord k j₂ ++ S)), c), (P, c')])
        (AlgElement.ofTerms
          [(A ++ (descWord kd ed ++ (descWord i j₁ ++ (descWord ed j₂ ++ S))), c),
           (P, c')]) :=
  fun m k kd A Y hk hke hP hY hD =>
    loopListSources hn hp hed hj₁ hj₂ S [] [(P, c')] c hc m k kd A Y hk hke
      (fun q hq => by
        simp only [List.nil_append, List.map_cons, List.map_nil, List.mem_cons,
          List.not_mem_nil, or_false] at hq
        subst hq
        exact hP)
      hY hD

/-- `loopTwoGenRightSources` with the sufficient collision hypothesis, matching
`loopTwoGen`. -/
theorem loopTwoGenRight (hn : 0 < n) (hp : HeckeParams) {i j₁ j₂ e ed : Fin n}
    (hed : ed.val + 1 = e.val) (hj₁ : j₁.val ≤ ed.val) (hj₂ : j₂.val ≤ e.val)
    (S P : Monomial (HeckeGen n)) (c c' : ℝ) (hc : c ≠ 0) :
    ∀ (m : ℕ) (k kd : Fin n) (A Y : Monomial (HeckeGen n)),
      kd.val + 1 = k.val → k.val = e.val + m →
      (∀ z : Monomial (HeckeGen n), P ≠ A ++ z) →
      (∀ y ∈ Y, kd.val + 1 < y.index.val) →
      descWord i j₁ = Y ++ ((⟨k⟩ : HeckeGen n) :: descWord kd j₁) →
      MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
        (AlgElement.ofTerms
          [(A ++ (descWord i j₁ ++ (descWord k j₂ ++ S)), c), (P, c')])
        (AlgElement.ofTerms
          [(A ++ (descWord kd ed ++ (descWord i j₁ ++ (descWord ed j₂ ++ S))), c),
           (P, c')]) :=
  fun m k kd A Y hk hke hpark hY hD =>
    loopTwoGenRightSources hn hp hed hj₁ hj₂ S P c c' hc m k kd A Y hk hke
      (fun _ _ _ _ => ⟨hpark _, fun _ _ _ _ => hpark _⟩) hY hD

/-- **The loop with a parked term that is not its endpoint.**

`loopTwo` carries the word the loop is heading for. The corner needs the other
arrangement too: while one term of the S-polynomial runs its loop, the other sits
parked at a word of its own. Every word any pass rewrites has the form
`A ++ z` — the accumulator only ever grows on the right of `A` — so a single
hypothesis, that the parked word is not of that form, discharges every
obligation of every pass at once. In the corner it holds for the cheapest of
reasons: the two terms start with different letters. -/
theorem loopTwoGen (hn : 0 < n) (hp : HeckeParams) {i j₁ j₂ e ed : Fin n}
    (hed : ed.val + 1 = e.val) (hj₁ : j₁.val ≤ ed.val) (hj₂ : j₂.val ≤ e.val)
    (S P : Monomial (HeckeGen n)) (c c' : ℝ) (hc : c ≠ 0) :
    ∀ (m : ℕ) (k kd : Fin n) (A Y : Monomial (HeckeGen n)),
      kd.val + 1 = k.val → k.val = e.val + m →
      (∀ z : Monomial (HeckeGen n), P ≠ A ++ z) →
      (∀ y ∈ Y, kd.val + 1 < y.index.val) →
      descWord i j₁ = Y ++ ((⟨k⟩ : HeckeGen n) :: descWord kd j₁) →
      MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
        (AlgElement.ofTerms
          [(P, c'), (A ++ (descWord i j₁ ++ (descWord k j₂ ++ S)), c)])
        (AlgElement.ofTerms
          [(P, c'),
           (A ++ (descWord kd ed ++ (descWord i j₁ ++ (descWord ed j₂ ++ S))), c)]) :=
  fun m k kd A Y hk hke hpark hY hD =>
    loopTwoGenSources hn hp hed hj₁ hj₂ S P c c' hc m k kd A Y hk hke
      (fun _ _ _ _ => ⟨hpark _, fun _ _ _ _ => hpark _⟩) hY hD

end CornerBlock

/-! ## §4ag  The `a > b` corner at every pair of depths

§4ad and §4ae close the columns `b = 2` and `b = 3` one at a time. §4af replaces
the quadratic middle of any such column by a loop. What is left is the ends, and
they are the same four steps whatever the depths are. This section assembles
them.

The chain runs in three phases, in the order the confluence engine takes them:

* **two setup steps** carry the first term from the S-polynomial to the loop's
  entry shape, with the second term parked at `U0`;
* **the second term's whole reduction** — its loop, then a Bokut–Shiao step at
  top `i` and the fixed-depth one at `(i−2, i−1, j₂−1)` — with the first term
  parked at `V2`;
* **the first term's loop**, with the second parked at the word they meet at.

Only the middle of each phase depends on the depths, and that is exactly what
§4af's loop absorbs. Writing `ed` for `j₂ − 1`, the meeting word is
`σᵢ₋₂ ++ descWord (i−1) ed ++ descWord i j₁`. -/

namespace CornerGeneral

variable {n : ℕ}

section

variable {i i₁ i₂ j₁ j₂ ed : Fin n}

/-- The S-polynomial's first term. -/
def V0 (i i₁ j₁ j₂ : Fin n) : Monomial (HeckeGen n) :=
  descWord i j₁ ++ ((⟨i₁⟩ : HeckeGen n) :: descWord i j₂)

/-- After the Bokut–Shiao step at top `i−1`. -/
def V1 (i i₁ i₂ j₁ j₂ : Fin n) : Monomial (HeckeGen n) :=
  [(⟨i⟩ : HeckeGen n)] ++ ((⟨i₂⟩ : HeckeGen n) :: (⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₁)
    ++ descWord i j₂

/-- The first term parked at the loop's entry shape. -/
def V2 (i i₂ j₁ j₂ : Fin n) : Monomial (HeckeGen n) :=
  [(⟨i₂⟩ : HeckeGen n)] ++ (descWord i j₁ ++ (descWord i j₂ ++ []))

/-- The S-polynomial's second term. -/
def U0 (i i₁ j₁ j₂ : Fin n) : Monomial (HeckeGen n) :=
  [(⟨i₁⟩ : HeckeGen n)] ++ (descWord i j₁ ++ (descWord i₁ j₂ ++ [(⟨i⟩ : HeckeGen n)]))

/-- The second term begins with `σᵢ₋₁`, the first with `σᵢ`: that is all the
setup steps need in order to tell them apart. -/
theorem U0_ne_cons (h₁ : i₁.val + 1 = i.val) (X : Monomial (HeckeGen n)) :
    U0 i i₁ j₁ j₂ ≠ (⟨i⟩ : HeckeGen n) :: X := by
  have hgen : (⟨i₁⟩ : HeckeGen n) ≠ ⟨i⟩ := by
    intro hcon
    have := congrArg HeckeGen.rank hcon
    simp only [HeckeGen.rank] at this
    omega
  intro hcon
  simp only [U0, List.singleton_append] at hcon
  injection hcon with h _
  exact hgen h

/-- **Setup step one**: the Bokut–Shiao rule at top `i−1` and the general bottom,
inside `σᵢ · − · descWord i j₂`. -/
theorem s1 (hn : 0 < n) (hp : HeckeParams) (h₁ : i₁.val + 1 = i.val)
    (h₂ : i₂.val + 1 = i₁.val) (hj₁ : j₁.val ≤ i₂.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms [(V0 i i₁ j₁ j₂, (1 : ℝ)), (U0 i i₁ j₁ j₂, -1)])
      (AlgElement.ofTerms [(V1 i i₁ i₂ j₁ j₂, (1 : ℝ)), (U0 i i₁ j₁ j₂, -1)]) := by
  have hgen : (⟨i₂⟩ : HeckeGen n) ≠ ⟨i₁⟩ := by
    intro hcon
    have := congrArg HeckeGen.rank hcon
    simp only [HeckeGen.rank] at this
    omega
  have hLR : bsWord₂ i₂ i₁ j₁ ≠ bsWord₁ i₁ j₁ := by
    rw [bsWord₁_cons h₂ hj₁, bsWord₂]
    simp [hgen]
  exact monicStep hn hp (bokutShiaoRelation i₂ i₁ j₁)
    (bokutShiaoRelation_mem hn hp h₂ hj₁)
    (fun v => rfl) (bokutShiaoRelation_lm h₂ hj₁) hLR
    [] [(U0 i i₁ j₁ j₂, -1)]
    [(⟨i⟩ : HeckeGen n)] (descWord i j₂) _ _ 1 one_ne_zero
    (by simp [V0, bsWord₁, descWord_cons h₁ (show j₁.val ≤ i₁.val by omega)])
    (by simp [V1, bsWord₂])
    (by
      intro q hq
      simp only [List.nil_append, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hq
      subst hq
      rw [V0, descWord_cons h₁ (show j₁.val ≤ i₁.val by omega)]
      simpa using U0_ne_cons h₁ _)

/-- **Setup step two**: `σᵢσᵢ₋₂ → σᵢ₋₂σᵢ`, which puts the first term into the
shape the loop is entered in. -/
theorem s2 (hn : 0 < n) (hp : HeckeParams) (h₁ : i₁.val + 1 = i.val)
    (h₂ : i₂.val + 1 = i₁.val) (hj₁ : j₁.val ≤ i₂.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms [(V1 i i₁ i₂ j₁ j₂, (1 : ℝ)), (U0 i i₁ j₁ j₂, -1)])
      (AlgElement.ofTerms [(V2 i i₂ j₁ j₂, (1 : ℝ)), (U0 i i₁ j₁ j₂, -1)]) := by
  have hgen : (⟨i₂⟩ : HeckeGen n) ≠ ⟨i⟩ := by
    intro hcon
    have := congrArg HeckeGen.rank hcon
    simp only [HeckeGen.rank] at this
    omega
  exact monicStep hn hp (farCommRelation i i₂)
    (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i₂ i) (farCommRelation_lm i i₂ (by omega))
    (by simp [hgen])
    [] [(U0 i i₁ j₁ j₂, -1)]
    [] (((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₁) ++ descWord i j₂) _ _ 1 one_ne_zero
    (by simp [V1])
    (by
      simp [V2, descWord_cons h₁ (show j₁.val ≤ i₁.val by omega),
        descWord_cons h₂ hj₁])
    (by
      intro q hq
      simp only [List.nil_append, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hq
      subst hq
      rw [V1]
      simpa using U0_ne_cons h₁ _)

/-- The second term after its loop. -/
def U1 (i i₁ i₂ j₁ j₂ ed : Fin n) : Monomial (HeckeGen n) :=
  [(⟨i₁⟩ : HeckeGen n)] ++ (descWord i₂ ed ++
    (descWord i j₁ ++ (descWord ed j₂ ++ [(⟨i⟩ : HeckeGen n)])))

/-- The second term after the Bokut–Shiao step at top `i`. -/
def U2 (i i₁ i₂ j₁ ed : Fin n) : Monomial (HeckeGen n) :=
  ([(⟨i₁⟩ : HeckeGen n)] ++ descWord i₂ ed)
    ++ ((⟨i₁⟩ : HeckeGen n) :: (⟨i⟩ : HeckeGen n) :: descWord i₁ j₁)

/-- The word the two reductions meet at. -/
def W (i i₁ i₂ j₁ j₂ ed : Fin n) : Monomial (HeckeGen n) :=
  [(⟨i₂⟩ : HeckeGen n)] ++ (descWord i₁ ed ++
    (descWord i j₁ ++ (descWord ed j₂ ++ [])))

/-- The parked first term begins with `σᵢ₋₂`, the second with `σᵢ₋₁`. -/
theorem V2_ne_cons (h₂ : i₂.val + 1 = i₁.val) (X : Monomial (HeckeGen n)) :
    V2 i i₂ j₁ j₂ ≠ (⟨i₁⟩ : HeckeGen n) :: X := by
  have hgen : (⟨i₂⟩ : HeckeGen n) ≠ ⟨i₁⟩ := by
    intro hcon
    have := congrArg HeckeGen.rank hcon
    simp only [HeckeGen.rank] at this
    omega
  intro hcon
  simp only [V2, List.singleton_append] at hcon
  injection hcon with h _
  exact hgen h

/-- **Closing step one**: the Bokut–Shiao rule at top `i`, at the tail. -/
theorem s3 (hn : 0 < n) (hp : HeckeParams) (h₁ : i₁.val + 1 = i.val)
    (h₂ : i₂.val + 1 = i₁.val) (hed : ed.val + 1 = j₂.val)
    (hj₁ : j₁.val ≤ ed.val) (hj₂ : j₂.val ≤ i₂.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms
        [(V2 i i₂ j₁ j₂, (1 : ℝ)), (U1 i i₁ i₂ j₁ j₂ ed, -1)])
      (AlgElement.ofTerms
        [(V2 i i₂ j₁ j₂, (1 : ℝ)), (U2 i i₁ i₂ j₁ ed, -1)]) := by
  have hedj : descWord ed j₂ = [] := descWord_of_lt (by omega)
  have hgen : (⟨i₁⟩ : HeckeGen n) ≠ ⟨i⟩ := by
    intro hcon
    have := congrArg HeckeGen.rank hcon
    simp only [HeckeGen.rank] at this
    omega
  have hLR : bsWord₂ i₁ i j₁ ≠ bsWord₁ i j₁ := by
    rw [bsWord₁_cons h₁ (show j₁.val ≤ i₁.val by omega), bsWord₂]
    simp [hgen]
  exact monicStep hn hp (bokutShiaoRelation i₁ i j₁)
    (bokutShiaoRelation_mem hn hp h₁ (show j₁.val ≤ i₁.val by omega))
    (fun v => rfl) (bokutShiaoRelation_lm h₁ (show j₁.val ≤ i₁.val by omega)) hLR
    [(V2 i i₂ j₁ j₂, (1 : ℝ))] []
    ([(⟨i₁⟩ : HeckeGen n)] ++ descWord i₂ ed) [] _ _ (-1)
    (neg_ne_zero.mpr one_ne_zero)
    (by simp [U1, bsWord₁, hedj])
    (by simp [U2, bsWord₂])
    (by
      intro q hq
      simp only [List.append_nil, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hq
      subst hq
      rw [U1]
      simpa using V2_ne_cons h₂ _)

/-- **Closing step two**: the fixed-depth Bokut–Shiao rule at `(i−2, i−1, j₂−1)`,
at the head. This lands on the word the first term's loop is heading for. -/
theorem s4 (hn : 0 < n) (hp : HeckeParams) (h₁ : i₁.val + 1 = i.val)
    (h₂ : i₂.val + 1 = i₁.val) (hed : ed.val + 1 = j₂.val)
    (hj₁ : j₁.val ≤ ed.val) (hj₂ : j₂.val ≤ i₂.val) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms
        [(V2 i i₂ j₁ j₂, (1 : ℝ)), (U2 i i₁ i₂ j₁ ed, -1)])
      (AlgElement.ofTerms
        [(V2 i i₂ j₁ j₂, (1 : ℝ)), (W i i₁ i₂ j₁ j₂ ed, -1)]) := by
  have hedj : descWord ed j₂ = [] := descWord_of_lt (by omega)
  have hedi₂ : ed.val ≤ i₂.val := by omega
  have hgen : (⟨i₂⟩ : HeckeGen n) ≠ ⟨i₁⟩ := by
    intro hcon
    have := congrArg HeckeGen.rank hcon
    simp only [HeckeGen.rank] at this
    omega
  have hLR : bsWord₂ i₂ i₁ ed ≠ bsWord₁ i₁ ed := by
    rw [bsWord₁_cons h₂ hedi₂, bsWord₂]
    simp [hgen]
  exact monicStep hn hp (bokutShiaoRelation i₂ i₁ ed)
    (bokutShiaoRelation_mem hn hp h₂ hedi₂)
    (fun v => rfl) (bokutShiaoRelation_lm h₂ hedi₂) hLR
    [(V2 i i₂ j₁ j₂, (1 : ℝ))] []
    [] (descWord i j₁) _ _ (-1) (neg_ne_zero.mpr one_ne_zero)
    (by
      simp [U2, bsWord₁, descWord_cons h₂ hedi₂,
        descWord_cons h₁ (show j₁.val ≤ i₁.val by omega)])
    (by simp [W, bsWord₂, hedj, descWord_cons h₂ hedi₂])
    (by
      intro q hq
      simp only [List.append_nil, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hq
      subst hq
      rw [U2]
      simpa using V2_ne_cons h₂ _)

end

noncomputable def T0 (i i₁ j₁ j₂ : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V0 i i₁ j₁ j₂, (1 : ℝ)), (U0 i i₁ j₁ j₂, -1)]

noncomputable def T1 (i i₁ i₂ j₁ j₂ : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V1 i i₁ i₂ j₁ j₂, (1 : ℝ)), (U0 i i₁ j₁ j₂, -1)]

noncomputable def T2 (i i₁ i₂ j₁ j₂ : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V2 i i₂ j₁ j₂, (1 : ℝ)), (U0 i i₁ j₁ j₂, -1)]

noncomputable def T3 (i i₁ i₂ j₁ j₂ ed : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V2 i i₂ j₁ j₂, (1 : ℝ)), (U1 i i₁ i₂ j₁ j₂ ed, -1)]

noncomputable def T4 (i i₁ i₂ j₁ j₂ ed : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V2 i i₂ j₁ j₂, (1 : ℝ)), (U2 i i₁ i₂ j₁ ed, -1)]

noncomputable def T5 (i i₁ i₂ j₁ j₂ ed : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms [(V2 i i₂ j₁ j₂, (1 : ℝ)), (W i i₁ i₂ j₁ j₂ ed, -1)]

noncomputable def T6 (i i₁ i₂ j₁ j₂ ed : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(W i i₁ i₂ j₁ j₂ ed, (1 : ℝ)), (W i i₁ i₂ j₁ j₂ ed, -1)]

theorem T6_isZero (i i₁ i₂ j₁ j₂ ed : Fin n) : (T6 i i₁ i₂ j₁ j₂ ed).isZero := by
  intro m
  simp only [T6, AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil,
    decide_eq_true_eq]
  split_ifs <;>
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  ring

section

variable {i i₁ i₂ j₁ j₂ ed : Fin n}

/-- **The whole chain.** Two setup steps, the second term's loop, its two closing
steps, then the first term's loop — and the two terms coincide. -/
theorem chain (hn : 0 < n) (hp : HeckeParams) (h₁ : i₁.val + 1 = i.val)
    (h₂ : i₂.val + 1 = i₁.val) (hed : ed.val + 1 = j₂.val)
    (hj₁ : j₁.val ≤ ed.val) (hj₂ : j₂.val ≤ i₂.val) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T0 i i₁ j₁ j₂) (T6 i i₁ i₂ j₁ j₂ ed) := by
  have hsetup : MultiStepReduction (heckeOrder n)
      (heckeCompletedRewritingSystem n hn hp) (T0 i i₁ j₁ j₂) (T2 i i₁ i₂ j₁ j₂) :=
    ((MultiStepReduction.refl _).step (s1 hn hp h₁ h₂ (by omega))).step
      (s2 hn hp h₁ h₂ (by omega))
  have hloopU : MultiStepReduction (heckeOrder n)
      (heckeCompletedRewritingSystem n hn hp) (T2 i i₁ i₂ j₁ j₂)
      (T3 i i₁ i₂ j₁ j₂ ed) :=
    CornerBlock.loopTwoGen hn hp hed hj₁ (le_refl _) [(⟨i⟩ : HeckeGen n)] (V2 i i₂ j₁ j₂)
      (-1) 1 (neg_ne_zero.mpr one_ne_zero)
      (i₁.val - j₂.val) i₁ i₂ [(⟨i₁⟩ : HeckeGen n)] [(⟨i⟩ : HeckeGen n)]
      h₂ (by omega)
      (fun z => by simpa using V2_ne_cons h₂ z)
      (by
        intro y hy
        have hyi : y = (⟨i⟩ : HeckeGen n) := by simpa using hy
        subst hyi
        show i₂.val + 1 < i.val
        omega)
      (by
        rw [descWord_cons h₁ (show j₁.val ≤ i₁.val by omega),
          descWord_cons h₂ (show j₁.val ≤ i₂.val by omega)]
        simp)
  have hclose : MultiStepReduction (heckeOrder n)
      (heckeCompletedRewritingSystem n hn hp) (T3 i i₁ i₂ j₁ j₂ ed)
      (T5 i i₁ i₂ j₁ j₂ ed) :=
    ((MultiStepReduction.refl _).step (s3 hn hp h₁ h₂ hed hj₁ hj₂)).step
      (s4 hn hp h₁ h₂ hed hj₁ hj₂)
  have hloopV : MultiStepReduction (heckeOrder n)
      (heckeCompletedRewritingSystem n hn hp) (T5 i i₁ i₂ j₁ j₂ ed)
      (T6 i i₁ i₂ j₁ j₂ ed) :=
    CornerBlock.loopTwoFromTop hn hp (i.val - j₂.val) hed hj₁ (le_refl _) h₁ (by omega)
      [(⟨i₂⟩ : HeckeGen n)] [] 1 (-1) one_ne_zero
  exact (hsetup.trans hloopU).trans (hclose.trans hloopV)

end

/-- The composition: the Bokut–Shiao rule at the deeper bottom `j₁` against the
one at `j₂`, overlapping in the trailing `σᵢ`. -/
noncomputable def oc (i i₁ j₁ j₂ : Fin n) (h₁ : i₁.val + 1 = i.val)
    (hj₁ : j₁.val ≤ i₁.val) (hj₂ : j₂.val ≤ i₁.val) :
    OverlapComposition (HeckeGen n) ℝ (heckeOrder n) where
  rule₁ := bokutShiaoRelation i₁ i j₁
  rule₂ := bokutShiaoRelation i₁ i j₂
  left := descWord i j₁
  overlap := [(⟨i⟩ : HeckeGen n)]
  right := descWord i₁ j₂ ++ [(⟨i⟩ : HeckeGen n)]
  lm₁_decomp := by rw [bokutShiaoRelation_lm h₁ hj₁]; rfl
  lm₂_decomp := by
    rw [bokutShiaoRelation_lm h₁ hj₂, bsWord₁, descWord_cons h₁ hj₂]
    simp
  overlap_nonempty := by simp

/-- **The S-polynomial** is `V0 − U0`. The two leading words cancel because the
short run splits as `descWord i j₂ = σᵢ :: descWord (i−1) j₂`, which is exactly
the overlap.

**This is regime-independent, and that is worth stating.** Neither `oc` nor this
identity relates `j₁` to `j₂` — both ask only `j₁ ≤ i₁` and `j₂ ≤ i₁`. So the
overlap composition and its S-polynomial are *already* established for the
`a ≤ b` regime (`j₂ ≤ j₁`), diagonal `j₂ = j₁` included, and not only for the
`a > b` regime this namespace's `chain` and `resolves` go on to close. What is
regime-specific is the reduction chain from `T0` to zero, nothing before it.

Recorded because the `a ≤ b` arc (bean `qou-auq3`) had been carrying
"`OverlapComposition` + `spoly`" on its open list, which was wrong: both were in
the corpus, generic in both depths, the whole time. Verified by instantiating
this lemma at `j₂ ≤ j₁` and at `j₂ = j₁`. -/
theorem oc_spoly_coeff {i i₁ j₁ j₂ : Fin n} (h₁ : i₁.val + 1 = i.val)
    (hj₁ : j₁.val ≤ i₁.val) (hj₂ : j₂.val ≤ i₁.val) (m : Monomial (HeckeGen n)) :
    (oc i i₁ j₁ j₂ h₁ hj₁ hj₂).spoly.coeff m = (T0 i i₁ j₁ j₂).coeff m := by
  show (bokutShiaoRelation i₁ i j₂).lc (heckeOrder n)
      * (AlgElement.contextMul [] (bokutShiaoRelation i₁ i j₁).relation
          (descWord i₁ j₂ ++ [(⟨i⟩ : HeckeGen n)])).coeff m
    - (bokutShiaoRelation i₁ i j₁).lc (heckeOrder n)
      * (AlgElement.contextMul (descWord i j₁)
          (bokutShiaoRelation i₁ i j₂).relation []).coeff m
    = _
  rw [bokutShiaoRelation_lc h₁ hj₂, bokutShiaoRelation_lc h₁ hj₁, one_mul, one_mul]
  simp only [T0, V0, U0, bokutShiaoRelation, bsWord₁, bsWord₂,
    descWord_cons h₁ hj₂, descWord_cons h₁ hj₁,
    AlgElement.contextMul_ofTerms_coeff, List.map_cons, List.map_nil,
    List.nil_append, List.append_nil, List.cons_append, List.append_assoc,
    AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil,
    decide_eq_true_eq]
  split_ifs <;>
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

/-- **The `a > b` corner, at every pair of depths.** The Bokut–Shiao rule at
bottom `j₁` composed with the one at bottom `j₂`, whenever `j₁ < j₂ ≤ i − 2`,
reduces to zero. No bound on either depth, and the chain's length — quadratic in
them — is carried entirely by §4af's loop. -/
theorem resolves (hp : HeckeParams) {i i₁ i₂ j₁ j₂ ed : Fin n} (hn : 0 < n)
    (h₁ : i₁.val + 1 = i.val) (h₂ : i₂.val + 1 = i₁.val)
    (hed : ed.val + 1 = j₂.val) (hj₁ : j₁.val ≤ ed.val) (hj₂ : j₂.val ≤ i₂.val) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (oc i i₁ j₁ j₂ h₁ (by omega) (by omega)).spoly nf ∧ nf.isZero := by
  refine reducesToZero_congr ⟨T6 i i₁ i₂ j₁ j₂ ed,
    ⟨chain hn hp h₁ h₂ hed hj₁ hj₂,
      isNormalForm_of_isZero (T6_isZero i i₁ i₂ j₁ j₂ ed)⟩,
    T6_isZero i i₁ i₂ j₁ j₂ ed⟩ ?_
  intro m
  exact oc_spoly_coeff h₁ (by omega) (by omega) m

end CornerGeneral

/-! ### §4am  The `a ≤ b` tail, assembled — and why the order is not the engine's

Everything the tail needs has been in the file since §4al: two `blockPass`
applications, two Bokut–Shiao steps, and the two `descWord` splittings that make
the terms meet. What was missing is the *schedule*, and it is not the engine's.

`hecke_tail_collision_check.py` measured `blockPass`'s collision hypothesis
`hpark` — no other term is any extension of the block's left context — at both
applications, under the order the confluence engine produces (block 1, the two
Bokut–Shiao steps, block 2). It **holds at the first and fails at the second**,
8/8 off the diagonal. It fails for one reason: that block's last step emits the
bystander, and that emission is the cancellation which ends the chain.

The reflex is to weaken `hpark` — to propagate down the source-only relaxation
`farComm_transport_right_sources` already carries, since `SingleStepReduction`
reads `f.coeff (a ++ lm ++ b)` off the **source** side and a collision on a word
the block only ever *produces* costs nothing. That is three lemmas restated, and
the relaxed proof would then owe an argument that a block's destination differs
from each of its own intermediate sources.

**None of it is needed.** The tail's two blocks act on *different terms*, so
their steps commute, and `MultiStepReduction` fixes no order beyond each step's
redex being present. Deg-lex runs block 1 first; that is the engine's scheduling
accident, not a constraint on the Lean. Run block 2 first and its bystander is
term 1 in its *pre*-block form, which does not extend `σ_{i−2} :: A` at all —
and by the time term 1 moves, term 2 sits at a word beginning `σ_{i−2}`, which
does not extend `A`. `hecke_tail_reorder_check.py` measures both, together with
every source being unique and the chain still reaching zero, 8/8.

The last step lands on the bystander, and that is legal: `monicStep` constrains
its **source** (`hne`), never its target. The landing *is* the cancellation, and
the two terms then differ only in sign — the `a > b` regime's own ending, where
`chain` stops at `T6` and `T6_isZero` finishes the job.

The two words meet because of two splittings of one descending run, nothing more:

    descWord id j₂ = descWord id jpp ++ descWord jp j₂
    descWord i  jp = descWord i jppp ++ descWord jpp jp

both instances of `descWord_split`. -/


theorem bsStep {n : ℕ} (hn : 0 < n) (hp : HeckeParams) {i' i j : Fin n}
    (hi : i'.val + 1 = i.val) (hj : j.val ≤ i'.val)
    (L₁ L₂ : List (Monomial (HeckeGen n) × ℝ))
    (a b W W' : Monomial (HeckeGen n)) (c : ℝ) (hc : c ≠ 0)
    (hW : W = a ++ bsWord₁ i j ++ b) (hW' : W' = a ++ bsWord₂ i' i j ++ b)
    (hne : ∀ q ∈ (L₁ ++ L₂).map Prod.fst, q ≠ W) :
    SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms (L₁ ++ (W, c) :: L₂))
      (AlgElement.ofTerms (L₁ ++ (W', c) :: L₂)) :=
  monicStep hn hp (bokutShiaoRelation i' i j) (bokutShiaoRelation_mem hn hp hi hj)
    (fun _ => rfl) (bokutShiaoRelation_lm hi hj) (bsWord₂_ne_bsWord₁ hi hj)
    L₁ L₂ a b W W' c hc hW hW' hne

theorem heckeGen_ne_of_val_ne {n : ℕ} {x y : Fin n} (h : x.val ≠ y.val) :
    (⟨x⟩ : HeckeGen n) ≠ ⟨y⟩ := by
  intro hcon
  have := congrArg HeckeGen.rank hcon
  simp only [HeckeGen.rank] at this
  omega

theorem tailChain {n : ℕ} (hn : 0 < n) (hp : HeckeParams)
    {i id idd j₂ jm j₁ jp jpp jppp : Fin n}
    (hid : id.val + 1 = i.val) (hidd : idd.val + 1 = id.val)
    (hjm : jm.val + 1 = j₁.val) (hjp : j₁.val + 1 = jp.val)
    (hjpp : jp.val + 1 = jpp.val) (hjppp : jpp.val + 1 = jppp.val)
    (hj₂ : j₂.val ≤ jm.val) (hjppid : jpp.val ≤ id.val)
    (c : ℝ) (hc : c ≠ 0) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms
        [((⟨idd⟩ : HeckeGen n) :: (descWord id jpp ++ (descWord i jppp ++
            ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩, ⟨j₁⟩] ++
              ((⟨jp⟩ : HeckeGen n) :: descWord jm j₂)))), c),
         (descWord id jpp ++ (descWord i jppp ++
            ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩, ⟨j₁⟩] ++
              ((⟨jp⟩ : HeckeGen n) :: (descWord jm j₂ ++ [(⟨i⟩ : HeckeGen n)])))), -c)])
      (AlgElement.ofTerms
        [((⟨idd⟩ : HeckeGen n) :: (descWord id jpp ++ (descWord jp j₂ ++
            (descWord i jppp ++ descWord jpp jp))), c),
         ((⟨idd⟩ : HeckeGen n) :: (descWord id jpp ++ (descWord jp j₂ ++
            (descWord i jppp ++ descWord jpp jp))), -c)]) := by
  have hcn : -c ≠ 0 := neg_ne_zero.mpr hc
  have hAcons : descWord id jpp = (⟨id⟩ : HeckeGen n) :: descWord idd jpp :=
    descWord_cons_le hidd hjppid
  have hDcons : descWord id j₂ = (⟨id⟩ : HeckeGen n) :: descWord idd j₂ :=
    descWord_cons_le hidd (by omega)
  have hidd_ne : (⟨idd⟩ : HeckeGen n) ≠ ⟨id⟩ := heckeGen_ne_of_val_ne (by omega)
  -- the two splittings that make the two terms meet
  have hsplitA : descWord id j₂ = descWord id jpp ++ descWord jp j₂ :=
    descWord_split hjpp (by omega) hjppid
  have hsplitI : descWord i jp = descWord i jppp ++ descWord jpp jp :=
    descWord_split hjppp (by omega) (by omega)
  have hicons : descWord i jp = (⟨i⟩ : HeckeGen n) :: descWord id jp :=
    descWord_cons hid (by omega)
  -- STEP 1 -- the block on the SECOND term, run first: its bystander is the
  -- first term in its PRE-block form, which does not extend `⟨idd⟩ :: A`.
  have s1 := blockPass (i := i) hn hp hjm hjp hjpp hjppp hj₂ c hc
    ([] : List (Monomial (HeckeGen n) × ℝ))
    [(descWord id jpp ++ (descWord i jppp ++
        ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩, ⟨j₁⟩] ++
          ((⟨jp⟩ : HeckeGen n) :: (descWord jm j₂ ++ [(⟨i⟩ : HeckeGen n)])))), -c)]
    ((⟨idd⟩ : HeckeGen n) :: descWord id jpp) []
    (fun r hr z => by
      simp only [List.nil_append, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hr
      subst hr
      intro hcon
      rw [hAcons] at hcon
      simp only [List.cons_append] at hcon
      exact hidd_ne (List.cons.inj hcon).1.symm)
  -- STEP 2 -- the block on the FIRST term, whose bystander is now term 2 at
  -- its destination -- which starts `⟨idd⟩` and so does not extend `A`.
  have s2 := blockPass (i := i) hn hp hjm hjp hjpp hjppp hj₂ (-c) hcn
    [((⟨idd⟩ : HeckeGen n) :: (descWord id jpp ++ (descWord jp j₂ ++
        (descWord i jppp ++ (descWord jpp jp ++ [])))), c)]
    ([] : List (Monomial (HeckeGen n) × ℝ))
    (descWord id jpp) [(⟨i⟩ : HeckeGen n)]
    (fun r hr z => by
      simp only [List.append_nil, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hr
      subst hr
      intro hcon
      rw [hAcons] at hcon
      simp only [List.cons_append] at hcon
      exact hidd_ne (List.cons.inj hcon).1)
  -- STEP 3 -- the first of the two closing Bokut-Shiao steps, at bottom `jp`.
  have s3 := bsStep (i' := id) (i := i) (j := jp) hn hp hid (by omega)
    [((⟨idd⟩ : HeckeGen n) :: (descWord id jpp ++ (descWord jp j₂ ++
        (descWord i jppp ++ (descWord jpp jp ++ [])))), c)]
    ([] : List (Monomial (HeckeGen n) × ℝ))
    (descWord id j₂) []
    (descWord id jpp ++ (descWord jp j₂ ++ (descWord i jppp ++
      (descWord jpp jp ++ [(⟨i⟩ : HeckeGen n)]))))
    (descWord id j₂ ++ bsWord₂ id i jp ++ [])
    (-c) hcn
    (by simp only [bsWord₁, hsplitA, hsplitI, List.append_assoc, List.append_nil])
    rfl
    (fun q hq => by
      simp only [List.append_nil, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hq
      subst hq
      intro hcon
      rw [hAcons] at hcon
      simp only [List.cons_append] at hcon
      exact hidd_ne (List.cons.inj hcon).1)
  -- STEP 4 -- the second, at bottom `j₂`, one level lower. Its target is the
  -- OTHER term's word: `monicStep` constrains the source only, so landing on
  -- the bystander is legal, and that landing IS the cancellation.
  have s4 := bsStep (i' := idd) (i := id) (j := j₂) hn hp hidd (by omega)
    [((⟨idd⟩ : HeckeGen n) :: (descWord id jpp ++ (descWord jp j₂ ++
        (descWord i jppp ++ (descWord jpp jp ++ [])))), c)]
    ([] : List (Monomial (HeckeGen n) × ℝ))
    [] ((⟨i⟩ : HeckeGen n) :: descWord id jp)
    (descWord id j₂ ++ bsWord₂ id i jp ++ [])
    ((⟨idd⟩ : HeckeGen n) :: (descWord id jpp ++ (descWord jp j₂ ++
      (descWord i jppp ++ descWord jpp jp))))
    (-c) hcn
    (by simp only [bsWord₁, bsWord₂, List.nil_append, List.append_nil,
      List.append_assoc, List.cons_append])
    (by simp only [bsWord₂, List.nil_append, List.cons_append, ← hDcons,
      ← hicons, hsplitA, hsplitI, List.append_assoc])
    (fun q hq => by
      simp only [List.append_nil, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hq
      subst hq
      intro hcon
      rw [hDcons] at hcon
      simp only [List.cons_append] at hcon
      exact hidd_ne (List.cons.inj hcon).1)
  simp only [List.nil_append, List.cons_append, List.append_nil]
    at s1 s2 s3 s4 ⊢
  exact ((s1.trans s2).step s3).step s4

/-- The tail's index hypotheses are satisfiable, so `tailChain` is not vacuous.
These are `a = 4`, `b = 6` at `n = 13` — the case the probes measure. -/
theorem tailChain_indices_nonvacuous :
    ∃ (i id idd j₂ jm j₁ jp jpp jppp : Fin 13),
      id.val + 1 = i.val ∧ idd.val + 1 = id.val ∧ jm.val + 1 = j₁.val ∧
      j₁.val + 1 = jp.val ∧ jp.val + 1 = jpp.val ∧ jpp.val + 1 = jppp.val ∧
      j₂.val ≤ jm.val ∧ jpp.val ≤ id.val :=
  ⟨11, 10, 9, 5, 6, 7, 8, 9, 10, by decide⟩


/-- **The tail from the block's second level on — the diagonal included.**

`tailChain` above asks `j₂ ≤ jm`, so it is off-diagonal only. This asks
`j₂ ≤ j₁`, and at `b = a` the two coincide: the same relation `blockPass` and
`blockPassFromTwo` stand in, one level up.

Neither statement subsumes the other, because their *sources* differ. On the
diagonal the block is one level shorter and `blockPassFromTwo`'s source word is
not `blockPass`'s — the trailing `σ_jp` sits on the other side of the descending
run, one transport later. So this is not `tailChain` with a weakened hypothesis;
it is the same four-step argument starting from the later word.

Everything after the two blocks is *identical* to `tailChain`'s, and measurement
says so rather than inspection: `hecke_tail_diagonal_check.py` finds the
diagonal's two Bokut–Shiao steps and its endpoint word to be the same as the
off-diagonal's, with only the block source differing — and finds the same
collision pattern, `hpark` failing under the engine's order at the second block
and holding under the reordered one, 4/4 at `a = b = 3..6`. -/
theorem tailChainFromTwo {n : ℕ} (hn : 0 < n) (hp : HeckeParams)
    {i id idd j₂ j₁ jp jpp jppp : Fin n}
    (hid : id.val + 1 = i.val) (hidd : idd.val + 1 = id.val)
    (hjp : j₁.val + 1 = jp.val)
    (hjpp : jp.val + 1 = jpp.val) (hjppp : jpp.val + 1 = jppp.val)
    (hj₂ : j₂.val ≤ j₁.val) (hjppid : jpp.val ≤ id.val)
    (c : ℝ) (hc : c ≠ 0) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms
        [((⟨idd⟩ : HeckeGen n) :: (descWord id jpp ++ (descWord i jppp ++
            ([(⟨jp⟩ : HeckeGen n)] ++ ((⟨jpp⟩ : HeckeGen n) ::
              (descWord j₁ j₂ ++ [(⟨jp⟩ : HeckeGen n)]))))), c),
         (descWord id jpp ++ (descWord i jppp ++
            ([(⟨jp⟩ : HeckeGen n)] ++ ((⟨jpp⟩ : HeckeGen n) ::
              (descWord j₁ j₂ ++ ([(⟨jp⟩ : HeckeGen n)] ++
                [(⟨i⟩ : HeckeGen n)]))))), -c)])
      (AlgElement.ofTerms
        [((⟨idd⟩ : HeckeGen n) :: (descWord id jpp ++ (descWord jp j₂ ++
            (descWord i jppp ++ descWord jpp jp))), c),
         ((⟨idd⟩ : HeckeGen n) :: (descWord id jpp ++ (descWord jp j₂ ++
            (descWord i jppp ++ descWord jpp jp))), -c)]) := by
  have hcn : -c ≠ 0 := neg_ne_zero.mpr hc
  have hAcons : descWord id jpp = (⟨id⟩ : HeckeGen n) :: descWord idd jpp :=
    descWord_cons_le hidd hjppid
  have hDcons : descWord id j₂ = (⟨id⟩ : HeckeGen n) :: descWord idd j₂ :=
    descWord_cons_le hidd (by omega)
  have hidd_ne : (⟨idd⟩ : HeckeGen n) ≠ ⟨id⟩ := heckeGen_ne_of_val_ne (by omega)
  have hsplitA : descWord id j₂ = descWord id jpp ++ descWord jp j₂ :=
    descWord_split hjpp (by omega) hjppid
  have hsplitI : descWord i jp = descWord i jppp ++ descWord jpp jp :=
    descWord_split hjppp (by omega) (by omega)
  have hicons : descWord i jp = (⟨i⟩ : HeckeGen n) :: descWord id jp :=
    descWord_cons hid (by omega)
  have s1 := blockPassFromTwo (i := i) hn hp hjp hjpp hjppp hj₂ c hc
    ([] : List (Monomial (HeckeGen n) × ℝ))
    [(descWord id jpp ++ (descWord i jppp ++
        ([(⟨jp⟩ : HeckeGen n)] ++ ((⟨jpp⟩ : HeckeGen n) ::
          (descWord j₁ j₂ ++ ([(⟨jp⟩ : HeckeGen n)] ++
            [(⟨i⟩ : HeckeGen n)]))))), -c)]
    ((⟨idd⟩ : HeckeGen n) :: descWord id jpp) []
    (fun r hr z => by
      simp only [List.nil_append, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hr
      subst hr
      intro hcon
      rw [hAcons] at hcon
      simp only [List.cons_append] at hcon
      exact hidd_ne (List.cons.inj hcon).1.symm)
  have s2 := blockPassFromTwo (i := i) hn hp hjp hjpp hjppp hj₂ (-c) hcn
    [((⟨idd⟩ : HeckeGen n) :: (descWord id jpp ++ (descWord jp j₂ ++
        (descWord i jppp ++ (descWord jpp jp ++ [])))), c)]
    ([] : List (Monomial (HeckeGen n) × ℝ))
    (descWord id jpp) [(⟨i⟩ : HeckeGen n)]
    (fun r hr z => by
      simp only [List.append_nil, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hr
      subst hr
      intro hcon
      rw [hAcons] at hcon
      simp only [List.cons_append] at hcon
      exact hidd_ne (List.cons.inj hcon).1)
  have s3 := bsStep (i' := id) (i := i) (j := jp) hn hp hid (by omega)
    [((⟨idd⟩ : HeckeGen n) :: (descWord id jpp ++ (descWord jp j₂ ++
        (descWord i jppp ++ (descWord jpp jp ++ [])))), c)]
    ([] : List (Monomial (HeckeGen n) × ℝ))
    (descWord id j₂) []
    (descWord id jpp ++ (descWord jp j₂ ++ (descWord i jppp ++
      (descWord jpp jp ++ [(⟨i⟩ : HeckeGen n)]))))
    (descWord id j₂ ++ bsWord₂ id i jp ++ [])
    (-c) hcn
    (by simp only [bsWord₁, hsplitA, hsplitI, List.append_assoc, List.append_nil])
    rfl
    (fun q hq => by
      simp only [List.append_nil, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hq
      subst hq
      intro hcon
      rw [hAcons] at hcon
      simp only [List.cons_append] at hcon
      exact hidd_ne (List.cons.inj hcon).1)
  have s4 := bsStep (i' := idd) (i := id) (j := j₂) hn hp hidd (by omega)
    [((⟨idd⟩ : HeckeGen n) :: (descWord id jpp ++ (descWord jp j₂ ++
        (descWord i jppp ++ (descWord jpp jp ++ [])))), c)]
    ([] : List (Monomial (HeckeGen n) × ℝ))
    [] ((⟨i⟩ : HeckeGen n) :: descWord id jp)
    (descWord id j₂ ++ bsWord₂ id i jp ++ [])
    ((⟨idd⟩ : HeckeGen n) :: (descWord id jpp ++ (descWord jp j₂ ++
      (descWord i jppp ++ descWord jpp jp))))
    (-c) hcn
    (by simp only [bsWord₁, bsWord₂, List.nil_append, List.append_nil,
      List.append_assoc, List.cons_append])
    (by simp only [bsWord₂, List.nil_append, List.cons_append, ← hDcons,
      ← hicons, hsplitA, hsplitI, List.append_assoc])
    (fun q hq => by
      simp only [List.append_nil, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hq
      subst hq
      intro hcon
      rw [hDcons] at hcon
      simp only [List.cons_append] at hcon
      exact hidd_ne (List.cons.inj hcon).1)
  simp only [List.nil_append, List.cons_append, List.append_nil]
    at s1 s2 s3 s4 ⊢
  exact ((s1.trans s2).step s3).step s4

/-- The diagonal `b = a` is inside `tailChainFromTwo`'s reach: `j₂ = j₁`. -/
theorem tailChainFromTwo_covers_diagonal :
    ∃ (i id idd j₂ j₁ jp jpp jppp : Fin 11),
      id.val + 1 = i.val ∧ idd.val + 1 = id.val ∧ j₁.val + 1 = jp.val ∧
      jp.val + 1 = jpp.val ∧ jpp.val + 1 = jppp.val ∧
      j₂.val = j₁.val ∧ jpp.val ≤ id.val :=
  ⟨9, 8, 7, 5, 5, 6, 7, 8, by decide⟩


/-! ### §4an  The `a ≤ b` chain's opening — most of it was already proved

Two facts about `CornerGeneral`, both established by instantiation rather than
by reading a signature, and both of which shrink the `a ≤ b` arc's open list.

**The overlap and the S-polynomial were never regime-specific.** Neither
`CornerGeneral.oc` nor `oc_spoly_coeff` relates `j₁` to `j₂` — see the note on
that lemma. So the `a ≤ b` corner starts from the *same* `T0`, diagonal
included, and `hecke_prefix_loop_fit.py`'s companion measurement confirms it
against the engine: the start element is exactly `ofTerms [(V0, 1), (U0, −1)]`.

**The first two steps were not either.** `s1` and `s2` ask only `i₁+1 = i`,
`i₂+1 = i₁` and `j₁ ≤ i₂` — Lean's unused-variable linter reports `j₂` unused
when they are instantiated, which is the sharpest possible statement of it. So
they carry the `a ≤ b` chain to `ofTerms [(V2, 1), (U0, −1)]` unchanged, and
that is exactly where the engine's own replay puts it after two steps.

What this namespace adds is the *second* term's head, which the `a > b` regime
does not share: there `s3`/`s4` need `hed : ed+1 = j₂` with `j₁ ≤ ed`, i.e.
`j₁ < j₂`, and cannot be instantiated here at all.

`uHead` is that head — and it is **`loopTwoGen` at `m = 0`**, not new work.
I first proved it by hand before checking; the instantiation is `k = i₁`,
`kd = ed = i₂`, `A = [σᵢ₋₁]`, `S = [σᵢ]`, `Y = [σᵢ]`, and the hypothesis
`descWord i j₁ = Y ++ (σ_k :: descWord kd j₁)` is just the run's first two
letters peeled off. Recorded because the consequence matters for the assembly:
if one level is `loopTwoGen` at `m = 0`, the **whole** U-side loop is
`loopTwoGen` at general `m`, so the opening phase's second lineage is a single
application rather than a chain.

It is the **same two-rule motif** as `s1`/`s2` — a Bokut–Shiao step then a
far-commutation — displaced one letter right, because `U0` carries a leading
`σᵢ₋₁` that `V0` does not:

    U0  = σᵢ₋₁ · σᵢ · (descWord i₁ j₁ ++ [σᵢ₋₁]) · descWord i₂ j₂ · σᵢ
      B →  σᵢ₋₁ · σᵢ · (σᵢ₋₂ σᵢ₋₁ descWord i₂ j₁) · descWord i₂ j₂ · σᵢ
      F →  σᵢ₋₁ · σᵢ₋₂ · σᵢ · σᵢ₋₁ · descWord i₂ j₁ · descWord i₂ j₂ · σᵢ

The Bokut–Shiao redex straddles the two descending runs — it is
`descWord i₁ j₁ ++ [σᵢ₋₁]`, whose last letter is `descWord i₁ j₂`'s first — and
the far-commutation then moves `σᵢ` right past `σᵢ₋₂`, which is legal because
`i₂ + 1 < i`. Both collision hypotheses are discharged by one letter: the
bystander `V2` opens `σᵢ₋₂` and every word here opens `σᵢ₋₁`. That is the
opening phase's head separation, which
`hecke_prefix_head_separation.py` measures to hold for the first `a²−3a+9`
steps and to fail thereafter. -/

namespace CornerLe
open CornerGeneral

variable {n : ℕ}

/-- The second term after its own two-step head. -/
def U0' (i i₁ i₂ j₁ j₂ : Fin n) : Monomial (HeckeGen n) :=
  [(⟨i₁⟩ : HeckeGen n), ⟨i₂⟩] ++
    (descWord i j₁ ++ (descWord i₂ j₂ ++ [(⟨i⟩ : HeckeGen n)]))

/-- The second term after its whole loop, at general depth. -/
def U0L (i i₁ i₂ j₁ j₂ jpp : Fin n) : Monomial (HeckeGen n) :=
  [(⟨i₁⟩ : HeckeGen n)] ++ (descWord i₂ jpp ++
    (descWord i j₁ ++ (descWord jpp j₂ ++ [(⟨i⟩ : HeckeGen n)])))

/-- **The second term's whole loop, at general depth.** `loopTwoGen` at
`m = i₁ − jppp`, which `hecke_opening_coverage.py` measures as the U side's
entire contribution to the opening phase — `2`, `5`, `9` steps at `a = 4, 5, 6`.

`uHead` below is this at `jppp = i₁`, i.e. `m = 0`, i.e. `a = 4`. That the
general case is the same lemma at a larger `m` is why the opening phase's second
lineage is one application rather than a chain of levels. -/
theorem uLoop (hn : 0 < n) (hp : HeckeParams) {i i₁ i₂ j₁ j₂ jpp jppp : Fin n}
    (h₁ : i₁.val + 1 = i.val) (h₂ : i₂.val + 1 = i₁.val)
    (hjpp : jpp.val + 1 = jppp.val) (hj₁ : j₁.val ≤ jpp.val)
    (hj₂ : j₂.val ≤ jppp.val) (htop : jppp.val ≤ i₁.val) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms [(V2 i i₂ j₁ j₂, (1 : ℝ)), (U0 i i₁ j₁ j₂, -1)])
      (AlgElement.ofTerms
        [(V2 i i₂ j₁ j₂, (1 : ℝ)), (U0L i i₁ i₂ j₁ j₂ jpp, -1)]) := by
  have hne2 : (⟨i₂⟩ : HeckeGen n) ≠ ⟨i₁⟩ := heckeGen_ne_of_val_ne (by omega)
  have key := CornerBlock.loopTwoGen (i := i) (j₁ := j₁) (j₂ := j₂)
    (e := jppp) (ed := jpp)
    hn hp hjpp hj₁ hj₂ [(⟨i⟩ : HeckeGen n)] (V2 i i₂ j₁ j₂)
    (-1) 1 (by norm_num)
    (i₁.val - jppp.val) i₁ i₂ [(⟨i₁⟩ : HeckeGen n)] [(⟨i⟩ : HeckeGen n)]
    h₂ (by omega)
    (fun z => by
      rw [V2]
      simp only [List.cons_append]
      intro hcon
      exact hne2 (List.cons.inj hcon).1)
    (by
      intro y hy
      simp only [List.mem_singleton] at hy
      subst hy
      show i₂.val + 1 < i.val
      omega)
    (by rw [descWord_cons h₁ (by omega), descWord_cons h₂ (by omega)]; simp)
  simpa [U0L, U0] using key

/-- The first term after its own loop, at general depth. -/
def V2L (i i₁ i₂ j₁ j₂ jpp : Fin n) : Monomial (HeckeGen n) :=
  [(⟨i₂⟩ : HeckeGen n)] ++ (descWord i₁ jpp ++
    (descWord i j₁ ++ (descWord jpp j₂ ++ [])))

/-- **The first term's whole loop, at general depth**, with the second parked at
the word its own loop left it on.

`V2` is already in the loop's entry shape on the nose —
`[σᵢ₋₂] ++ (descWord i j₁ ++ (descWord i j₂ ++ []))` — so this is
`loopTwoGenRight` at `A = [σᵢ₋₂]`, `k = i`, `S = []`, and `m = i − jppp`. That is
one more than `uLoop`'s `m = i₁ − jppp`, which is why
`hecke_opening_coverage.py` measures the two lineages at `L` and `L + 1` steps
for the same bottom `jppp`.

The two loops compose without any change of representation, and that is what
`loopTwoGenRight` bought: `uLoop` runs `loopTwoGen`, which lists the parked term
first, so it ends at `[(V2, 1), (U0L, −1)]` — V parked, U active. Here V is the
active one and U the parked one, so the source must list V first, which is the
same list. The collision hypothesis is one letter: `U0L` opens `σᵢ₋₁`, and every
word this loop touches extends `[σᵢ₋₂]`. -/
theorem vLoop (hn : 0 < n) (hp : HeckeParams) {i i₁ i₂ j₁ j₂ jpp jppp : Fin n}
    (h₁ : i₁.val + 1 = i.val) (h₂ : i₂.val + 1 = i₁.val)
    (hjpp : jpp.val + 1 = jppp.val) (hj₁ : j₁.val ≤ jpp.val)
    (hj₂ : j₂.val ≤ jppp.val) (htop : jppp.val ≤ i.val) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms
        [(V2 i i₂ j₁ j₂, (1 : ℝ)), (U0L i i₁ i₂ j₁ j₂ jpp, -1)])
      (AlgElement.ofTerms
        [(V2L i i₁ i₂ j₁ j₂ jpp, (1 : ℝ)), (U0L i i₁ i₂ j₁ j₂ jpp, -1)]) := by
  have hne1 : (⟨i₁⟩ : HeckeGen n) ≠ ⟨i₂⟩ := heckeGen_ne_of_val_ne (by omega)
  have key := CornerBlock.loopTwoGenRight (i := i) (j₁ := j₁) (j₂ := j₂)
    (e := jppp) (ed := jpp)
    hn hp hjpp hj₁ hj₂ [] (U0L i i₁ i₂ j₁ j₂ jpp)
    1 (-1) one_ne_zero
    (i.val - jppp.val) i i₁ [(⟨i₂⟩ : HeckeGen n)] []
    h₁ (by omega)
    (fun z => by
      rw [U0L]
      simp only [List.cons_append]
      intro hcon
      exact hne1 (List.cons.inj hcon).1)
    (by simp)
    (by rw [descWord_cons h₁ (by omega)]; simp)
  simpa [V2, V2L] using key

/-- **The trio**: one Bokut–Shiao step then `quadPair`, in the shape both
lineages of the opening phase use.

`hecke_opening_trio_shape.py` measures the six steps after `TL` as
`B(jp,jpp,j₁)`, `Y(j₁,jp)`, `Q(j₁)` twice, 6/6 — and the two occurrences differ
only in `A` and `T`, so this is one lemma applied twice rather than a U trio and
a V trio:

| | `A` | `T` |
|---|---|---|
| U | `[σᵢ₋₁] ++ descWord i₂ jpp ++ descWord i jppp` | `[σᵢ]` |
| V | `[σᵢ₋₂] ++ descWord i₁ jpp ++ descWord i jppp` | `[]` |

The Bokut–Shiao redex straddles the two descending runs: `descWord i j₁` splits
at `jppp`, leaving `descWord jpp j₁`, and `descWord jpp j₂` opens with `σ_jpp` —
so `descWord jpp j₁ ++ [σ_jpp]` is `bsWord₁ jpp j₁`, sitting on the join. Its
image `bsWord₂ jp jpp j₁ = [σ_jp, σ_jpp, σ_jp, σ_j₁]` then meets `descWord jp j₂`,
whose first two letters are `σ_jp, σ_j₁` — and `σ_jp σ_j₁ σ_jp` followed by
`σ_j₁` is exactly `quadPair`'s redex. Neither step creates it alone, which is
the same mechanism §4al describes one level down.

**`hj₂ : j₂ ≤ j₁` is the regime.** It is what makes `descWord jp j₂` open with
those two letters, and it is `b ≥ a` — so this lemma does not instantiate in the
`a > b` corner at all. The diagonal `b = a` is included: there `descWord j₁ j₂`
is the single letter `σ_j₁` and `descWord jm j₂` is empty.

One collision hypothesis serves both steps: no bystander extends `A`.
`quadPair` asks about `A ++ [σ_jp, σ_jpp]`, which is an extension of `A`, and
`bsStep` asks about a source that begins with `A`. At both call sites it is
discharged by a single letter — the U trio's `A` opens `σᵢ₋₁` against the parked
`V2L`'s `σᵢ₋₂`, and the V trio's the other way round. -/
theorem trio (hn : 0 < n) (hp : HeckeParams) {j₂ jm j₁ jp jpp : Fin n}
    (hjm : jm.val + 1 = j₁.val) (hjp : j₁.val + 1 = jp.val)
    (hjpp : jp.val + 1 = jpp.val) (hj₂ : j₂.val ≤ j₁.val)
    (c : ℝ) (hc : c ≠ 0) (L₁ L₂ : List (Monomial (HeckeGen n) × ℝ))
    (A T : Monomial (HeckeGen n))
    (hpark : ∀ r ∈ (L₁ ++ L₂).map Prod.fst, ∀ z : Monomial (HeckeGen n),
      r ≠ A ++ z) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms (L₁ ++
        (A ++ (bsWord₁ jpp j₁ ++ (descWord jp j₂ ++ T)), c) :: L₂))
      (AlgElement.ofTerms (L₁ ++
        (A ++ ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩] ++
          ([(⟨j₁⟩ : HeckeGen n), ⟨jp⟩] ++
            ((⟨j₁⟩ : HeckeGen n) :: (descWord jm j₂ ++ T)))),
          c * (hp.q - hp.q⁻¹))
        :: (A ++ ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩] ++
              ([(⟨j₁⟩ : HeckeGen n), ⟨jp⟩] ++ (descWord jm j₂ ++ T))), c)
        :: L₂)) := by
  -- `descWord jp j₂` opens `σ_jp, σ_j₁` — this is where `j₂ ≤ j₁` is used
  have hsplit : descWord jp j₂ =
      (⟨jp⟩ : HeckeGen n) :: ((⟨j₁⟩ : HeckeGen n) :: descWord jm j₂) := by
    rw [descWord_cons_le hjp (by omega), descWord_cons_le hjm hj₂]
  -- state the Bokut-Shiao step's TARGET already in `quadPair`'s source shape,
  -- so the two compose with no rewriting between them
  have hmid : (A ++ [(⟨jp⟩ : HeckeGen n), ⟨jpp⟩]) ++
        ([(⟨jp⟩ : HeckeGen n), ⟨j₁⟩, ⟨jp⟩] ++
          ((⟨j₁⟩ : HeckeGen n) :: (descWord jm j₂ ++ T)))
      = A ++ bsWord₂ jp jpp j₁ ++ (descWord jp j₂ ++ T) := by
    rw [bsWord₂, hsplit,
      descWord_cons_le (i' := j₁) (i := jp) (j := j₁) hjp (by omega),
      descWord_self]
    simp only [List.cons_append, List.append_assoc, List.nil_append]
  have hbs := bsStep (i' := jp) (i := jpp) (j := j₁) hn hp hjpp (by omega)
    L₁ L₂ A (descWord jp j₂ ++ T)
    (A ++ (bsWord₁ jpp j₁ ++ (descWord jp j₂ ++ T)))
    ((A ++ [(⟨jp⟩ : HeckeGen n), ⟨jpp⟩]) ++
      ([(⟨jp⟩ : HeckeGen n), ⟨j₁⟩, ⟨jp⟩] ++
        ((⟨j₁⟩ : HeckeGen n) :: (descWord jm j₂ ++ T))))
    c hc
    (by simp only [List.append_assoc])
    hmid
    (fun q hq => by
      have := hpark q hq (bsWord₁ jpp j₁ ++ (descWord jp j₂ ++ T))
      simpa only [List.append_assoc] using this)
  have hq := quadPair (j₁ := j₁) (jp := jp) hn hp hjp c hc L₁ L₂
    (A ++ [(⟨jp⟩ : HeckeGen n), ⟨jpp⟩]) (descWord jm j₂ ++ T)
    (fun r hr z => by
      have := hpark r hr ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩] ++ z)
      simpa only [List.append_assoc] using this)
  have hchain := ((MultiStepReduction.refl _).step hbs).trans hq
  simpa only [List.append_assoc, List.cons_append, List.singleton_append,
    List.nil_append] using hchain

/-- The chain after both loops, before either trio. -/
noncomputable def TL (i i₁ i₂ j₁ j₂ jpp : Fin n) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(V2L i i₁ i₂ j₁ j₂ jpp, (1 : ℝ)), (U0L i i₁ i₂ j₁ j₂ jpp, -1)]

/-- **The `a ≤ b` chain's opening phase, loops included** — the two setup steps
and both loops, in the one order in which they compose.

`hecke_opening_coverage.py` decomposes the opening's `a² − 3a + 9` steps into
five stretches: the two setup steps, the U loop (`L` steps), a trio, the V loop
(`L + 1` steps), and a second trio. This lemma is the first three of those five —
`2 + L + (L + 1) = 2L + 3` steps — because **both loops must precede both
trios**, and that ordering is a constraint, not a preference.

`L = (a² − 3a)/2`: measured `2, 5, 9` at `a = 4, 5, 6`, so `2L + 9` recovers the
phase length `13, 19, 27`. It is **not** `jpp − j₁`, which this docstring said
until `hecke_opening_trio_shape.py` measured it — that difference is `2` for
every `a`, and agrees only at `a = 4`. The loop's *level* parameter `m = a − 4`
is the thing that is linear in `a`; its step count is not, because each level
descends by a pass whose own length grows.

The probe measures why. `loopTwoGenRight` (like every loop lemma here) is stated
for a *two-term* element, while `quadPair`, which the trios use, takes general
`L₁`/`L₂`. Under the order the confluence engine itself produces, the U trio's
quadratic step **splits U into two terms** before the V loop has run — at step
6, 9 and 13 for `a = 4, 5, 6`, against V-loop completion at 9, 15 and 23 — so a
V loop scheduled after the U trio would face three terms and no loop lemma
applies. Running both loops first keeps the element at two terms throughout, and
the trios then run against the general-list `quadPair`.

That the reordering is *legal* is the same argument §4am makes for the tail: the
two lineages act on different terms, so their steps commute, and
`MultiStepReduction` fixes no order beyond each step's redex being present. Deg-lex
picks one; the Lean is not obliged to. -/
theorem openingLoops (hn : 0 < n) (hp : HeckeParams) {i i₁ i₂ j₁ j₂ jpp jppp : Fin n}
    (h₁ : i₁.val + 1 = i.val) (h₂ : i₂.val + 1 = i₁.val)
    (hjpp : jpp.val + 1 = jppp.val) (hj₁ : j₁.val ≤ jpp.val)
    (hj₂ : j₂.val ≤ jppp.val) (htop : jppp.val ≤ i₁.val) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T0 i i₁ j₁ j₂) (TL i i₁ i₂ j₁ j₂ jpp) := by
  have hj₁i₂ : j₁.val ≤ i₂.val := by omega
  have hsetup : MultiStepReduction (heckeOrder n)
      (heckeCompletedRewritingSystem n hn hp) (T0 i i₁ j₁ j₂) (T2 i i₁ i₂ j₁ j₂) :=
    ((MultiStepReduction.refl _).step (s1 hn hp h₁ h₂ hj₁i₂)).step
      (s2 hn hp h₁ h₂ hj₁i₂)
  have hU := uLoop hn hp h₁ h₂ hjpp hj₁ hj₂ htop
  -- `vLoop` asks only `jppp ≤ i`, which `jppp ≤ i₁ < i` gives. The distinction
  -- is not cosmetic: at `a = 3` the FIRST holds and the second does not.
  have hV := vLoop hn hp h₁ h₂ hjpp hj₁ hj₂ (by omega)
  rw [T0, TL] at *
  rw [T2] at hsetup
  exact (hsetup.trans hU).trans hV

/-- The trio's `A`, for a lineage whose leading letter is `x` and whose second
run starts at `y`. `U` takes `(x, y) = (i₁, i₂)`, `V` takes `(i₂, i₁)`. -/
def trioLeft (i x y jpp jppp : Fin n) : Monomial (HeckeGen n) :=
  [(⟨x⟩ : HeckeGen n)] ++ (descWord y jpp ++ descWord i jppp)

/-- **Both lineage words open on the trio's redex.** `descWord i j₁` splits at
`jppp`, and `descWord jpp j₂` opens with `σ_jpp`; the two halves meet as
`bsWord₁ jpp j₁`. This is the one rewriting that turns `U0L` and `V2L` into
`trio`'s source shape, and it is the same for both. -/
theorem lineage_eq_trio_source {n : ℕ} {i x y j₁ j₂ jp jpp jppp : Fin n}
    (hjpp : jp.val + 1 = jpp.val)
    (hjppp : jpp.val + 1 = jppp.val) (hj₁ : j₁.val ≤ jpp.val)
    (hj₂ : j₂.val ≤ jpp.val) (htop : jppp.val ≤ i.val)
    (T : Monomial (HeckeGen n)) :
    [(⟨x⟩ : HeckeGen n)] ++ (descWord y jpp ++
        (descWord i j₁ ++ (descWord jpp j₂ ++ T)))
      = trioLeft i x y jpp jppp ++
          (bsWord₁ jpp j₁ ++ (descWord jp j₂ ++ T)) := by
  rw [trioLeft, bsWord₁,
    descWord_split (k := jppp) (k' := jpp) hjppp hj₁ htop,
    descWord_cons_le (i' := jp) (i := jpp) (j := j₂) hjpp (by omega)]
  simp only [List.cons_append, List.append_assoc, List.nil_append]

/-- The chain after both trios: four terms, two per lineage. -/
noncomputable def TOpen (i i₁ i₂ j₁ j₂ jm jp jpp jppp : Fin n)
    (h : ℝ) : AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(trioLeft i i₂ i₁ jpp jppp ++ ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩] ++
        ([(⟨j₁⟩ : HeckeGen n), ⟨jp⟩] ++
          ((⟨j₁⟩ : HeckeGen n) :: descWord jm j₂))), h),
     (trioLeft i i₂ i₁ jpp jppp ++ ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩] ++
        ([(⟨j₁⟩ : HeckeGen n), ⟨jp⟩] ++ descWord jm j₂)), 1),
     (trioLeft i i₁ i₂ jpp jppp ++ ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩] ++
        ([(⟨j₁⟩ : HeckeGen n), ⟨jp⟩] ++
          ((⟨j₁⟩ : HeckeGen n) :: (descWord jm j₂ ++ [(⟨i⟩ : HeckeGen n)])))),
        -h),
     (trioLeft i i₁ i₂ jpp jppp ++ ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩] ++
        ([(⟨j₁⟩ : HeckeGen n), ⟨jp⟩] ++
          (descWord jm j₂ ++ [(⟨i⟩ : HeckeGen n)]))), -1)]

/-- **The `a ≤ b` chain's opening phase, whole** — `a² − 3a + 9` steps, from the
S-polynomial `T0` to the four-term `TOpen`.

Five stretches, in the one order in which the lemmas compose: `s1`, `s2`, the U
loop, the V loop, then `trio` twice. `hecke_opening_trio_shape.py` measures
`2 + L + (L+1) + 6 = 2L + 9` steps and `2L + 9 = a² − 3a + 9`, so this is the
whole phase and nothing is left over.

The two trios run U before V, which is deg-lex's order and also the one the term
list forces: `openingLoops` ends at `[(V2L, 1), (U0L, −1)]`, so U is the second
entry and V the parked one; after U's quadratic step splits it in two, V is the
first entry of three. Each trio's collision hypothesis is one letter — `U`'s
left context opens `σᵢ₋₁` against the parked `V2L`'s `σᵢ₋₂`, and `V`'s the other
way round against both of U's outputs, which share U's prefix. -/
theorem openingPhase_of_loops (hn : 0 < n) (hp : HeckeParams)
    {i i₁ i₂ j₁ j₂ jm jp jpp jppp : Fin n}
    (h₁ : i₁.val + 1 = i.val) (h₂ : i₂.val + 1 = i₁.val)
    (hjm : jm.val + 1 = j₁.val) (hjp : j₁.val + 1 = jp.val)
    (hjpp : jp.val + 1 = jpp.val) (hjppp : jpp.val + 1 = jppp.val)
    (hj₂ : j₂.val ≤ j₁.val) (htopi : jppp.val ≤ i.val)
    (hloops : MultiStepReduction (heckeOrder n)
      (heckeCompletedRewritingSystem n hn hp)
      (T0 i i₁ j₁ j₂) (TL i i₁ i₂ j₁ j₂ jpp)) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T0 i i₁ j₁ j₂) (TOpen i i₁ i₂ j₁ j₂ jm jp jpp jppp (hp.q - hp.q⁻¹)) := by
  have hj₁ : j₁.val ≤ jpp.val := by omega
  have hne : (⟨i₁⟩ : HeckeGen n) ≠ ⟨i₂⟩ := heckeGen_ne_of_val_ne (by omega)
  -- every index pinned by name: these are bare `have`s with no expected type,
  -- so an implicit the hypotheses do not determine stays a metavariable and
  -- the `by omega` beside it has nothing to prove about
  -- both lineage words, rewritten into `trio`'s source shape
  have hUeq := lineage_eq_trio_source (i := i) (x := i₁) (y := i₂) (j₁ := j₁)
    (j₂ := j₂) (jp := jp) (jpp := jpp) (jppp := jppp)
    hjpp hjppp hj₁ (by omega) (by omega) [(⟨i⟩ : HeckeGen n)]
  have hVeq := lineage_eq_trio_source (i := i) (x := i₂) (y := i₁) (j₁ := j₁)
    (j₂ := j₂) (jp := jp) (jpp := jpp) (jppp := jppp)
    hjpp hjppp hj₁ (by omega) (by omega) ([] : Monomial (HeckeGen n))
  have hU := trio hn hp hjm hjp hjpp hj₂ (-1) (by norm_num)
    [(V2L i i₁ i₂ j₁ j₂ jpp, (1 : ℝ))] [] (trioLeft i i₁ i₂ jpp jppp)
    [(⟨i⟩ : HeckeGen n)]
    (fun r hr z => by
      simp only [List.append_nil, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hr
      subst hr
      rw [V2L, trioLeft]
      simp only [List.cons_append]
      intro hcon
      exact hne (List.cons.inj hcon).1.symm)
  have hV := trio hn hp hjm hjp hjpp hj₂ (1 : ℝ) one_ne_zero []
    [(trioLeft i i₁ i₂ jpp jppp ++ ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩] ++
        ([(⟨j₁⟩ : HeckeGen n), ⟨jp⟩] ++
          ((⟨j₁⟩ : HeckeGen n) :: (descWord jm j₂ ++ [(⟨i⟩ : HeckeGen n)])))),
        -1 * (hp.q - hp.q⁻¹)),
     (trioLeft i i₁ i₂ jpp jppp ++ ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩] ++
        ([(⟨j₁⟩ : HeckeGen n), ⟨jp⟩] ++
          (descWord jm j₂ ++ [(⟨i⟩ : HeckeGen n)]))), -1)]
    (trioLeft i i₂ i₁ jpp jppp) ([] : Monomial (HeckeGen n))
    (fun r hr z => by
      simp only [List.nil_append, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hr
      rw [trioLeft] at *
      rcases hr with hr | hr <;> subst hr <;>
        · simp only [List.cons_append]
          intro hcon
          exact hne (List.cons.inj hcon).1
      )
  -- Put every endpoint in `trio`'s source shape. `hUeq`/`hVeq` are the only
  -- rewriting the composition needs; the three chains then meet syntactically.
  rw [TL, V2L, U0L, hUeq, hVeq] at hloops
  rw [V2L, hVeq] at hU
  rw [T0, TOpen]
  simp only [List.nil_append, List.append_nil, List.cons_append,
    one_mul, neg_one_mul] at hloops hU hV ⊢
  exact (hloops.trans hU).trans hV

/-! #### The closing phase's F-run

`hecke_closing_from_topen.py` measures the `4(a−1)` steps after `TOpen` as one
shape, uniform in `a` and `b`: an F-run of `2a−3` steps, two Bokut–Shiao steps,
the **same** F-run again, then the cancellation. Machine-checked — exactly two
adjacent `B` steps, the two runs literally equal.

The engine interleaves two letters through the run, but they are on one term, so
the order is free and the run **sequences into three lemma calls**. The first is
the bare far-commutation `σ_jpp σ_j₁ → σ_j₁ σ_jpp`, which makes `σ_jp` and
`σ_j₁` adjacent; the pair then transports left past `descWord i jppp` — first
`σ_jp`, whose every obstacle is `≥ jppp = jp + 1`… no: `≥ jppp`, and
`jp + 1 = jpp < jppp`, so all far-commute; then `σ_j₁`, for which they are
`≥ jppp = j₁ + 3`. That is `2(a−2)` engine steps replaced by two inductions.

**The `A`-prefix collision hypothesis is unavailable here, and this is the `2a`
hard core.** The two terms of one lineage share their whole left context —
`quadPair` splits a word into two that differ only in an interior `σ_j₁` — so
"no other term extends `A`" is false at exactly the `2a` steps
`hecke_prefix_head_separation.py` counted. Measured again at `TOpen`: `U1`
extends `Uh`'s `A`. What the steps actually need is `monicStep`'s `hne` and the
transports' split-indexed source condition, which this arc's `_sources`
relaxations supply — so the hypotheses below are stated in that form and not
collapsed. -/

/-- **The F-run over an arbitrary run `D`.** `fRun` below is this at
`D = descWord i jppp`, which is the only shape the `a ≥ 3` closing phase needs.

Two hypotheses replace `fRun`'s `jppp ≤ i`, and neither mentions `jppp`. `hD` is
what the two transports actually ask of the run — every letter far enough above
`j₁` and `jp` to commute — and `hclose` is what `descWord_split` was being used
to produce. So the run may be **empty**, which is the `a = 2` corner: there
`jpp = i`, `descWord i jppp` is empty, and `jppp ≤ i` is false while the run
still closes up (`[] ++ [σ_jpp, σ_jp]` is `descWord i jp` on the nose).

Same split as `fRun_target_eq_of_left` one section down — take the list identity
as a hypothesis, keep the `descWord_split` supplier as the named corollary. -/
theorem fRun_gen (hn : 0 < n) (hp : HeckeParams) {i j₁ jp jpp : Fin n}
    (hjp : j₁.val + 1 = jp.val) (hjpp : jp.val + 1 = jpp.val)
    (c : ℝ) (hc : c ≠ 0) (L₁ L₂ : List (Monomial (HeckeGen n) × ℝ))
    (A S D : Monomial (HeckeGen n))
    (hD : ∀ y ∈ D, jpp.val < y.index.val)
    (hclose : D ++ [(⟨jpp⟩ : HeckeGen n), ⟨jp⟩] = descWord i jp)
    (hne : ∀ q ∈ (L₁ ++ L₂).map Prod.fst,
      q ≠ A ++ (D ++ ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩, ⟨j₁⟩, ⟨jp⟩] ++ S)))
    (hcol₁ : ∀ u v : Monomial (HeckeGen n), u ++ v = D → u ≠ [] →
      ∀ r ∈ (L₁ ++ L₂).map Prod.fst,
        r ≠ A ++ (u ++ ((⟨jp⟩ : HeckeGen n) ::
          (v ++ ([(⟨j₁⟩ : HeckeGen n), ⟨jpp⟩, ⟨jp⟩] ++ S)))))
    (hcol₂ : ∀ u v : Monomial (HeckeGen n), u ++ v = D → u ≠ [] →
      ∀ r ∈ (L₁ ++ L₂).map Prod.fst,
        r ≠ (A ++ [(⟨jp⟩ : HeckeGen n)]) ++ (u ++ ((⟨j₁⟩ : HeckeGen n) ::
          (v ++ ([(⟨jpp⟩ : HeckeGen n), ⟨jp⟩] ++ S))))) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms (L₁ ++
        (A ++ (D ++ ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩, ⟨j₁⟩, ⟨jp⟩] ++ S)), c) :: L₂))
      (AlgElement.ofTerms (L₁ ++
        (A ++ ([(⟨jp⟩ : HeckeGen n), ⟨j₁⟩] ++ (descWord i jp ++ S)), c)
          :: L₂)) := by
  have hjpj₁ : j₁.val + 1 < jpp.val := by omega
  have hgen : (⟨j₁⟩ : HeckeGen n) ≠ ⟨jpp⟩ := heckeGen_ne_of_val_ne (by omega)
  -- stage 1: the bare far-commutation, making σ_jp and σ_j₁ adjacent
  have hswap := monicStep hn hp (farCommRelation jpp j₁)
    (farCommRelation_mem hn hp hjpj₁)
    (BokutShiaoBraid.far_hrel j₁ jpp)
    (farCommRelation_lm jpp j₁ (by omega))
    (by simp [hgen])
    L₁ L₂ (A ++ (D ++ [(⟨jp⟩ : HeckeGen n)]))
    ((⟨jp⟩ : HeckeGen n) :: S)
    -- both words named: a bare `have` pins no implicit, and `_` here left
    -- `monicStep`'s W and W' open (the same failure as `openingPhase`'s).
    -- W' is written in stage 2's SOURCE shape so the two compose directly.
    (A ++ (D ++ ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩, ⟨j₁⟩, ⟨jp⟩] ++ S)))
    (A ++ (D ++ ((⟨jp⟩ : HeckeGen n) ::
      ([(⟨j₁⟩ : HeckeGen n), ⟨jpp⟩, ⟨jp⟩] ++ S))))
    c hc
    (by simp only [List.append_assoc, List.cons_append, List.nil_append])
    (by simp only [List.append_assoc, List.cons_append, List.nil_append])
    (fun q hq => by
      have := hne q hq
      simpa only [List.append_assoc, List.cons_append, List.singleton_append,
        List.nil_append] using this)
  -- stage 2: σ_jp leftwards past the run; every obstacle is above jpp
  have hstep2 := farComm_transport_left_sources hn hp jp c hc L₁ L₂
    D A ([(⟨j₁⟩ : HeckeGen n), ⟨jpp⟩, ⟨jp⟩] ++ S)
    (fun y hy => by have := hD y hy; omega) hcol₁
  -- stage 3: σ_j₁ leftwards past the same run, now behind σ_jp
  have hstep3 := farComm_transport_left_sources hn hp j₁ c hc L₁ L₂
    D (A ++ [(⟨jp⟩ : HeckeGen n)])
    ([(⟨jpp⟩ : HeckeGen n), ⟨jp⟩] ++ S)
    (fun y hy => by have := hD y hy; omega) hcol₂
  -- normalise the three endpoints BEFORE composing: `MultiStepReduction.trans`
  -- needs them equal on the nose, and the three lemmas bracket their appends
  -- differently
  simp only [List.append_assoc, List.cons_append,
    List.nil_append] at hswap hstep2 hstep3
  have hchain := (((MultiStepReduction.refl _).step hswap).trans
    hstep2).trans hstep3
  rw [← hclose]
  simpa only [List.append_assoc, List.cons_append, List.singleton_append,
    List.nil_append] using hchain

/-- **The closing phase's F-run**, as three lemma calls rather than `2a−3`
steps. `S` is whatever trails the block: `σ_j₁ :: R` for the `h`-weighted term
of a lineage and `R` for the plain one, which is the only difference between
them.

`fRun_gen` at `D = descWord i jppp`; `htop` enters only through the run's
close-up, which is why the `a = 2` corner can use the general form. -/
theorem fRun (hn : 0 < n) (hp : HeckeParams) {i j₁ jp jpp jppp : Fin n}
    (hjp : j₁.val + 1 = jp.val) (hjpp : jp.val + 1 = jpp.val)
    (hjppp : jpp.val + 1 = jppp.val) (htop : jppp.val ≤ i.val)
    (c : ℝ) (hc : c ≠ 0) (L₁ L₂ : List (Monomial (HeckeGen n) × ℝ))
    (A S : Monomial (HeckeGen n))
    (hne : ∀ q ∈ (L₁ ++ L₂).map Prod.fst,
      q ≠ A ++ (descWord i jppp ++ ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩, ⟨j₁⟩, ⟨jp⟩]
        ++ S)))
    (hcol₁ : ∀ u v : Monomial (HeckeGen n), u ++ v = descWord i jppp → u ≠ [] →
      ∀ r ∈ (L₁ ++ L₂).map Prod.fst,
        r ≠ A ++ (u ++ ((⟨jp⟩ : HeckeGen n) ::
          (v ++ ([(⟨j₁⟩ : HeckeGen n), ⟨jpp⟩, ⟨jp⟩] ++ S)))))
    (hcol₂ : ∀ u v : Monomial (HeckeGen n), u ++ v = descWord i jppp → u ≠ [] →
      ∀ r ∈ (L₁ ++ L₂).map Prod.fst,
        r ≠ (A ++ [(⟨jp⟩ : HeckeGen n)]) ++ (u ++ ((⟨j₁⟩ : HeckeGen n) ::
          (v ++ ([(⟨jpp⟩ : HeckeGen n), ⟨jp⟩] ++ S))))) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms (L₁ ++
        (A ++ (descWord i jppp ++
          ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩, ⟨j₁⟩, ⟨jp⟩] ++ S)), c) :: L₂))
      (AlgElement.ofTerms (L₁ ++
        (A ++ ([(⟨jp⟩ : HeckeGen n), ⟨j₁⟩] ++ (descWord i jp ++ S)), c)
          :: L₂)) :=
  fRun_gen hn hp hjp hjpp c hc L₁ L₂ A S (descWord i jppp)
    (fun _ hy => by have := descWord_index_ge hy; omega)
    (by
      rw [descWord_split (k := jppp) (k' := jpp) (i := i) (j := jp) hjppp
        (by omega) htop,
        descWord_cons_le (i' := jp) (i := jpp) (j := jp) hjpp (by omega),
        descWord_self])
    hne hcol₁ hcol₂

/-- **The two Bokut–Shiao steps between the closing phase's two F-runs.**

After `fRun` the moved term reads `descWord i₁ j₁ ++ bsWord₁ i j₂`, because its
two halves close up: the left context `[σᵢ₋₁] ++ descWord i₂ jpp ++ [σ_jp, σ_j₁]`
*is* `descWord i₁ j₁`, and `descWord i j₁ ++ descWord jm j₂` is `descWord i j₂`.
Both are `descWord_split`, one at each end.

**The two steps sit at different bottoms, and that is invisible on the
diagonal.** The first is at `j₂`, the second at `j₁`. When `b = a` they coincide
and any check run only there would pass; at `b = a+1` the first redex is
`bsWord₁ i j₂`, three letters longer. Read off the trace at `a = 6, b = 7`, not
derived. -/
theorem closingBs (hn : 0 < n) (hp : HeckeParams) {i i₁ i₂ j₁ j₂ : Fin n}
    (h₁ : i₁.val + 1 = i.val) (h₂ : i₂.val + 1 = i₁.val)
    (hj₂ : j₂.val ≤ j₁.val) (hj₁ : j₁.val ≤ i₂.val)
    (c : ℝ) (hc : c ≠ 0) (L₁ L₂ : List (Monomial (HeckeGen n) × ℝ))
    (hne₀ : ∀ q ∈ (L₁ ++ L₂).map Prod.fst,
      q ≠ descWord i₁ j₁ ++ bsWord₁ i j₂)
    (hne₁ : ∀ q ∈ (L₁ ++ L₂).map Prod.fst,
      q ≠ bsWord₁ i₁ j₁ ++ ((⟨i⟩ : HeckeGen n) :: descWord i₁ j₂)) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms (L₁ ++ (descWord i₁ j₁ ++ bsWord₁ i j₂, c) :: L₂))
      (AlgElement.ofTerms (L₁ ++
        (bsWord₂ i₂ i₁ j₁ ++ ((⟨i⟩ : HeckeGen n) :: descWord i₁ j₂), c)
          :: L₂)) := by
  have hb₀ := bsStep (i' := i₁) (i := i) (j := j₂) hn hp h₁ (by omega)
    L₁ L₂ (descWord i₁ j₁) []
    (descWord i₁ j₁ ++ bsWord₁ i j₂)
    -- the target is written in the SECOND step's source shape, so the two
    -- compose with no rewriting between them
    (bsWord₁ i₁ j₁ ++ ((⟨i⟩ : HeckeGen n) :: descWord i₁ j₂))
    c hc
    (by simp only [List.append_nil])
    (by simp only [bsWord₁, bsWord₂, List.append_nil, List.append_assoc,
      List.cons_append, List.nil_append])
    hne₀
  have hb₁ := bsStep (i' := i₂) (i := i₁) (j := j₁) hn hp h₂ hj₁
    L₁ L₂ [] ((⟨i⟩ : HeckeGen n) :: descWord i₁ j₂)
    (bsWord₁ i₁ j₁ ++ ((⟨i⟩ : HeckeGen n) :: descWord i₁ j₂))
    (bsWord₂ i₂ i₁ j₁ ++ ((⟨i⟩ : HeckeGen n) :: descWord i₁ j₂))
    c hc
    (by simp only [List.nil_append])
    (by simp only [List.nil_append])
    hne₁
  exact ((MultiStepReduction.refl _).step hb₀).step hb₁

/-! #### Bridging `TOpen` to `fRun` and `fRun` to `closingBs`

Two list identities, each shared by both lineages. Neither is a step; they are
what lets the closing phase's four lemma calls meet on the nose. -/

/-- **A `TOpen` word is an `fRun` source.** Pure associativity once `trioLeft`
is unfolded — `fRun`'s left context is `trioLeft` without its trailing run. -/
theorem trio_out_eq_fRun_source {n : ℕ} (i x y j₁ jp jpp jppp : Fin n)
    (S : Monomial (HeckeGen n)) :
    trioLeft i x y jpp jppp ++ ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩] ++
        ([(⟨j₁⟩ : HeckeGen n), ⟨jp⟩] ++ S))
      = ([(⟨x⟩ : HeckeGen n)] ++ descWord y jpp) ++
          (descWord i jppp ++ ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩, ⟨j₁⟩, ⟨jp⟩] ++ S)) := by
  rw [trioLeft]
  simp only [List.append_assoc, List.cons_append, List.nil_append]

/-- **An `fRun` target closes up into two descending runs.** Both ends rejoin:
`descWord y jpp ++ [σ_jp, σ_j₁]` is `descWord y j₁`, and
`descWord i jp ++ (σ_j₁ :: descWord jm j₂)` is `descWord i j₂`. Both are
`descWord_split`; `hj₂ : j₂ ≤ j₁` is the regime, entering here as it does in
`trio`. -/
theorem fRun_target_eq_of_left {n : ℕ} {i x y j₂ jm j₁ jp jpp : Fin n}
    (hjm : jm.val + 1 = j₁.val) (hjp : j₁.val + 1 = jp.val)
    (hj₂ : j₂.val ≤ j₁.val)
    (hleft : descWord y j₁ = descWord y jpp ++ [(⟨jp⟩ : HeckeGen n), ⟨j₁⟩])
    (hi : jp.val ≤ i.val)
    (T : Monomial (HeckeGen n)) :
    ([(⟨x⟩ : HeckeGen n)] ++ descWord y jpp) ++
        ([(⟨jp⟩ : HeckeGen n), ⟨j₁⟩] ++
          (descWord i jp ++ ((⟨j₁⟩ : HeckeGen n) :: (descWord jm j₂ ++ T))))
      = [(⟨x⟩ : HeckeGen n)] ++ (descWord y j₁ ++ (descWord i j₂ ++ T)) := by
  have hright : descWord i j₂
      = descWord i jp ++ ((⟨j₁⟩ : HeckeGen n) :: descWord jm j₂) := by
    rw [descWord_split (k := jp) (k' := j₁) (i := i) (j := j₂) hjp
      (by omega) hi,
      descWord_cons_le (i' := jm) (i := j₁) (j := j₂) hjm hj₂]
  rw [hleft, hright]
  simp only [List.append_assoc, List.cons_append, List.nil_append]

/-- `fRun_target_eq_of_left` with the left split supplied by `descWord_split`,
which is what `a ≥ 4` has: there `jpp < jppp ≤ i₁`, so `jpp ≤ y` for both
`y = i₂` and `y = i₁`.

**At `a = 3` the U lineage has `y = i₂` and `jpp = i₁ > i₂`, so this supplier
does not apply** — and the identity is nonetheless true there, because
`descWord i₂ jpp` is *empty* and `jp = i₂`. That is a different proof, not a
weaker bound, which is why the split is a hypothesis rather than a side
condition. -/
theorem fRun_target_eq {n : ℕ} {i x y j₂ jm j₁ jp jpp : Fin n}
    (hjm : jm.val + 1 = j₁.val) (hjp : j₁.val + 1 = jp.val)
    (hjpp : jp.val + 1 = jpp.val) (hj₂ : j₂.val ≤ j₁.val)
    (hy : jpp.val ≤ y.val) (hi : jp.val ≤ i.val)
    (T : Monomial (HeckeGen n)) :
    ([(⟨x⟩ : HeckeGen n)] ++ descWord y jpp) ++
        ([(⟨jp⟩ : HeckeGen n), ⟨j₁⟩] ++
          (descWord i jp ++ ((⟨j₁⟩ : HeckeGen n) :: (descWord jm j₂ ++ T))))
      = [(⟨x⟩ : HeckeGen n)] ++ (descWord y j₁ ++ (descWord i j₂ ++ T)) :=
  fRun_target_eq_of_left hjm hjp hj₂
    (by
      rw [descWord_split (k := jpp) (k' := jp) (i := y) (j := j₁) hjpp
        (by omega) hy,
        descWord_cons_le (i' := j₁) (i := jp) (j := j₁) hjp (by omega),
        descWord_self])
    hi T

/-- The word both lineages converge on: `closingBs`'s target, and the V run's. -/
def WStar (i i₁ i₂ j₁ j₂ : Fin n) : Monomial (HeckeGen n) :=
  bsWord₂ i₂ i₁ j₁ ++ ((⟨i⟩ : HeckeGen n) :: descWord i₁ j₂)

/-- **The U lineage's whole closing run**: `fRun` then `closingBs`, carrying the
bystanders throughout, from a `TOpen` word to `WStar`.

**One hypothesis covers all five obligations.** Every word this run touches has
the form `A ++ X` for the *same* left context `A = [σᵢ₋₁] ++ descWord i₂ jpp` and
an `X` of the *same* length — because both rules involved are length-preserving.
Far-commutation swaps two adjacent letters; Bokut–Shiao takes
`descWord i j ++ [σᵢ]` to `σᵢ₋₁ :: σᵢ :: descWord (i−1) j`, and
`|descWord i j| = |descWord (i−1) j| + 1`. So `hsep` — no bystander equals `A`
followed by anything of that length — is exactly what is needed, and it is
*discharged* differently per bystander, which is the point:

* a word opening `σᵢ₋₂` fails at the first letter;
* `U1`, which opens `σᵢ₋₁` and shares the whole context, fails on **length**: it
  is `A ++ X₀` with `|X₀|` one short, so `List.append_cancel_left` reduces the
  question to `|X₀| ≠ |X|`.

No length *formula* appears: the same `descWord`s occur on both sides, so `omega`
closes each obligation with their lengths opaque.

An earlier version of this lemma packaged the hypothesis as "every bystander
opens `σᵢ₋₂`". That is **false at the call site** — the U run acts on `TOpen`'s
third entry, so `U1` is a bystander and opens `σᵢ₋₁` — and the lemma, though
true and sorry-free, could not be applied. Sorry-freeness does not check
instantiability. -/
theorem closingU (hn : 0 < n) (hp : HeckeParams)
    {i i₁ i₂ j₁ j₂ jm jp jpp jppp : Fin n}
    (h₁ : i₁.val + 1 = i.val) (h₂ : i₂.val + 1 = i₁.val)
    (hjm : jm.val + 1 = j₁.val) (hjp : j₁.val + 1 = jp.val)
    (hjpp : jp.val + 1 = jpp.val) (hjppp : jpp.val + 1 = jppp.val)
    (hj₂ : j₂.val ≤ j₁.val) (hjppi₁ : jpp.val ≤ i₁.val)
    (hleft : descWord i₂ j₁
      = descWord i₂ jpp ++ [(⟨jp⟩ : HeckeGen n), ⟨j₁⟩])
    (c : ℝ) (hc : c ≠ 0) (L₁ L₂ : List (Monomial (HeckeGen n) × ℝ))
    (hsep : ∀ r ∈ (L₁ ++ L₂).map Prod.fst, ∀ X : Monomial (HeckeGen n),
      X.length = (descWord i jppp).length + (descWord jm j₂).length + 6 →
      r ≠ ([(⟨i₁⟩ : HeckeGen n)] ++ descWord i₂ jpp) ++ X) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms (L₁ ++
        (trioLeft i i₁ i₂ jpp jppp ++ ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩] ++
          ([(⟨j₁⟩ : HeckeGen n), ⟨jp⟩] ++
            ((⟨j₁⟩ : HeckeGen n) :: (descWord jm j₂ ++ [(⟨i⟩ : HeckeGen n)])))),
          c) :: L₂))
      (AlgElement.ofTerms (L₁ ++ (WStar i i₁ i₂ j₁ j₂, c) :: L₂)) := by
  -- the three `descWord` length relations the obligations need; each is
  -- `congrArg List.length` on a split or a cons, never a closed formula
  have hDsplit : (descWord i j₂).length
      = (descWord i jppp).length + (descWord jpp j₂).length := by
    have := congrArg List.length (descWord_split (k := jppp) (k' := jpp)
      (i := i) (j := j₂) hjppp (by omega) (by omega))
    simpa only [List.length_append] using this
  have hDjpp : (descWord jpp j₂).length = (descWord jm j₂).length + 3 := by
    rw [descWord_cons_le (i' := jp) (i := jpp) (j := j₂) hjpp (by omega),
      descWord_cons_le (i' := j₁) (i := jp) (j := j₂) hjp (by omega),
      descWord_cons_le (i' := jm) (i := j₁) (j := j₂) hjm hj₂]
    simp
  have hDi₁ : (descWord i j₂).length = (descWord i₁ j₂).length + 1 := by
    rw [descWord_cons_le (i' := i₁) (i := i) (j := j₂) h₁ (by omega)]
    simp
  -- again through `descWord i₁ j₁`: `[σᵢ₋₁] ++ descWord i₂ jpp` IS
  -- `descWord i₁ jpp`, so the split needs `jpp ≤ i₁`, not `jpp ≤ i₂`
  have hAsplit : descWord i₁ j₁
      = ([(⟨i₁⟩ : HeckeGen n)] ++ descWord i₂ jpp) ++ descWord jp j₁ := by
    have hpre : [(⟨i₁⟩ : HeckeGen n)] ++ descWord i₂ jpp = descWord i₁ jpp := by
      rw [descWord_cons_le (i' := i₂) (i := i₁) (j := jpp) h₂ (by omega)]
      simp
    rw [hpre]
    exact descWord_split (k := jpp) (k' := jp) (i := i₁) (j := j₁) hjpp
      (by omega) (by omega)
  have hjpj₁ : descWord jp j₁ = [(⟨jp⟩ : HeckeGen n), ⟨j₁⟩] := by
    rw [descWord_cons_le (i' := j₁) (i := jp) (j := j₁) hjp (by omega),
      descWord_self]
  have hfr := fRun (i := i) (j₁ := j₁) (jp := jp) (jpp := jpp) (jppp := jppp)
    hn hp hjp hjpp hjppp (by omega) c hc L₁ L₂
    ([(⟨i₁⟩ : HeckeGen n)] ++ descWord i₂ jpp)
    ((⟨j₁⟩ : HeckeGen n) :: (descWord jm j₂ ++ [(⟨i⟩ : HeckeGen n)]))
    (fun q hq => by
      refine hsep q hq _ ?_
      simp only [List.length_append, List.length_cons, List.length_nil]
      omega)
    (fun u v huv _ r hr => by
      have hl := congrArg List.length huv
      simp only [List.length_append] at hl
      have := hsep r hr (u ++ ((⟨jp⟩ : HeckeGen n) ::
        (v ++ ([(⟨j₁⟩ : HeckeGen n), ⟨jpp⟩, ⟨jp⟩] ++
          ((⟨j₁⟩ : HeckeGen n) :: (descWord jm j₂ ++ [(⟨i⟩ : HeckeGen n)]))))))
        (by
          simp only [List.length_append, List.length_cons,
            List.length_nil]
          omega)
      simpa only [List.append_assoc] using this)
    (fun u v huv _ r hr => by
      have hl := congrArg List.length huv
      simp only [List.length_append] at hl
      have := hsep r hr ([(⟨jp⟩ : HeckeGen n)] ++ (u ++ ((⟨j₁⟩ : HeckeGen n) ::
        (v ++ ([(⟨jpp⟩ : HeckeGen n), ⟨jp⟩] ++
          ((⟨j₁⟩ : HeckeGen n) :: (descWord jm j₂ ++ [(⟨i⟩ : HeckeGen n)])))))))
        (by
          simp only [List.length_append, List.length_cons,
            List.length_nil]
          omega)
      simpa only [List.append_assoc] using this)
  have hbs := closingBs (i := i) (i₁ := i₁) (i₂ := i₂) (j₁ := j₁) (j₂ := j₂)
    hn hp h₁ h₂ hj₂ (by omega) c hc L₁ L₂
    (fun q hq => by
      have := hsep q hq (descWord jp j₁ ++ bsWord₁ i j₂)
        (by
          rw [hjpj₁, bsWord₁]
          simp only [List.length_append, List.length_cons,
            List.length_nil]
          omega)
      rw [hAsplit]
      simpa only [List.append_assoc] using this)
    (fun q hq => by
      have := hsep q hq (descWord jp j₁ ++ ([(⟨i₁⟩ : HeckeGen n)] ++
        ((⟨i⟩ : HeckeGen n) :: descWord i₁ j₂)))
        (by
          rw [hjpj₁]
          simp only [List.length_append, List.length_cons,
            List.length_nil]
          omega)
      rw [bsWord₁, hAsplit]
      simpa only [List.append_assoc] using this)
  rw [trio_out_eq_fRun_source] at *
  rw [fRun_target_eq_of_left (i := i) (x := i₁) (y := i₂) (j₂ := j₂) (jm := jm)
    (j₁ := j₁) (jp := jp) (jpp := jpp) hjm hjp hj₂ hleft (by omega)
    [(⟨i⟩ : HeckeGen n)]] at hfr
  have hUeq : [(⟨i₁⟩ : HeckeGen n)] ++
      (descWord i₂ j₁ ++ (descWord i j₂ ++ [(⟨i⟩ : HeckeGen n)]))
      = descWord i₁ j₁ ++ bsWord₁ i j₂ := by
    rw [bsWord₁, descWord_cons_le (i' := i₂) (i := i₁) (j := j₁) h₂ (by omega)]
    simp only [List.cons_append, List.nil_append]
  rw [hUeq] at hfr
  rw [WStar]
  exact hfr.trans hbs

/-- **`closingU` instantiated at `TOpen`** — the U lineage's run, in place, with
the real three bystanders.

This exists to *check that `closingU`'s hypothesis is reachable*, which the
previous version's was not. The discharge is the measured one: `Vh` and `V1`
open `σᵢ₋₂` and fail at the first letter; `U1` opens `σᵢ₋₁` and shares the whole
left context, so it fails on length — it is `A ++ X₀` with `|X₀|` exactly one
short of what `hsep` quantifies over, and taking `List.length` of both sides is
the whole argument. -/
theorem closingU_at_TOpen (hn : 0 < n) (hp : HeckeParams)
    {i i₁ i₂ j₁ j₂ jm jp jpp jppp : Fin n}
    (h₁ : i₁.val + 1 = i.val) (h₂ : i₂.val + 1 = i₁.val)
    (hjm : jm.val + 1 = j₁.val) (hjp : j₁.val + 1 = jp.val)
    (hjpp : jp.val + 1 = jpp.val) (hjppp : jpp.val + 1 = jppp.val)
    (hj₂ : j₂.val ≤ j₁.val) (hjppi₁ : jpp.val ≤ i₁.val)
    (hleft : descWord i₂ j₁
      = descWord i₂ jpp ++ [(⟨jp⟩ : HeckeGen n), ⟨j₁⟩]) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (TOpen i i₁ i₂ j₁ j₂ jm jp jpp jppp (hp.q - hp.q⁻¹))
      (AlgElement.ofTerms
        [(trioLeft i i₂ i₁ jpp jppp ++ ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩] ++
            ([(⟨j₁⟩ : HeckeGen n), ⟨jp⟩] ++
              ((⟨j₁⟩ : HeckeGen n) :: descWord jm j₂))), hp.q - hp.q⁻¹),
         (trioLeft i i₂ i₁ jpp jppp ++ ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩] ++
            ([(⟨j₁⟩ : HeckeGen n), ⟨jp⟩] ++ descWord jm j₂)), 1),
         (WStar i i₁ i₂ j₁ j₂, -(hp.q - hp.q⁻¹)),
         (trioLeft i i₁ i₂ jpp jppp ++ ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩] ++
            ([(⟨j₁⟩ : HeckeGen n), ⟨jp⟩] ++
              (descWord jm j₂ ++ [(⟨i⟩ : HeckeGen n)]))), -1)]) := by
  have hne : (⟨i₂⟩ : HeckeGen n) ≠ ⟨i₁⟩ := heckeGen_ne_of_val_ne (by omega)
  have key := closingU (i := i) (i₁ := i₁) (i₂ := i₂) (j₁ := j₁) (j₂ := j₂)
    (jm := jm) (jp := jp) (jpp := jpp) (jppp := jppp)
    hn hp h₁ h₂ hjm hjp hjpp hjppp hj₂ hjppi₁ hleft
    (-(hp.q - hp.q⁻¹)) (neg_ne_zero.mpr hp.h_ne_zero)
    [(trioLeft i i₂ i₁ jpp jppp ++ ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩] ++
        ([(⟨j₁⟩ : HeckeGen n), ⟨jp⟩] ++
          ((⟨j₁⟩ : HeckeGen n) :: descWord jm j₂))), hp.q - hp.q⁻¹),
     (trioLeft i i₂ i₁ jpp jppp ++ ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩] ++
        ([(⟨j₁⟩ : HeckeGen n), ⟨jp⟩] ++ descWord jm j₂)), 1)]
    [(trioLeft i i₁ i₂ jpp jppp ++ ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩] ++
        ([(⟨j₁⟩ : HeckeGen n), ⟨jp⟩] ++
          (descWord jm j₂ ++ [(⟨i⟩ : HeckeGen n)]))), -1)]
    (by
      intro r hr X hX hcon
      simp only [List.map_cons, List.map_nil, List.cons_append, List.nil_append,
        List.mem_cons, List.not_mem_nil, or_false] at hr
      rcases hr with hr | hr | hr <;> subst hr
      -- Vh and V1 open σᵢ₋₂; the run's words open σᵢ₋₁
      case _ | _ =>
        · rw [trioLeft] at hcon
          simp only [List.cons_append] at hcon
          exact hne (List.cons.inj hcon).1
      -- U1 shares the context; it is one letter short
      case _ =>
        · have hlen := congrArg List.length hcon
          rw [trioLeft] at hlen
          simp only [List.length_append, List.length_cons, List.length_nil,
            hX] at hlen
          omega)
  exact key

/-- `WStar` split at the V run's left context. Both ends of `descWord i₂ j₁`
are needed: `[σᵢ₋₂] ++ descWord i₁ jpp` is `σᵢ₋₂ :: σᵢ₋₁ :: descWord i₂ jpp`, and
`descWord i₂ j₁` continues past `jpp` by exactly `[σ_jp, σ_j₁]`. -/
theorem WStar_split {n : ℕ} {i i₁ i₂ j₁ j₂ jp jpp : Fin n}
    (h₂ : i₂.val + 1 = i₁.val) (hjp : j₁.val + 1 = jp.val)
    (hjpp : jp.val + 1 = jpp.val) (hjppi₁ : jpp.val ≤ i₁.val) :
    WStar i i₁ i₂ j₁ j₂
      = ([(⟨i₂⟩ : HeckeGen n)] ++ descWord i₁ jpp) ++
          ([(⟨jp⟩ : HeckeGen n), ⟨j₁⟩] ++
            ((⟨i⟩ : HeckeGen n) :: descWord i₁ j₂)) := by
  -- split `descWord i₁ j₁`, NOT `descWord i₂ j₁`: the former asks `jpp ≤ i₁`,
  -- which holds at `a = 3` (with equality) where `jpp ≤ i₂` does not
  have hcons : descWord i₁ j₁ = (⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₁ :=
    descWord_cons_le (i' := i₂) (i := i₁) (j := j₁) h₂ (by omega)
  have hsplit : descWord i₁ j₁ = descWord i₁ jpp ++ descWord jp j₁ :=
    descWord_split (k := jpp) (k' := jp) (i := i₁) (j := j₁) hjpp
      (by omega) hjppi₁
  have hjpj₁ : descWord jp j₁ = [(⟨jp⟩ : HeckeGen n), ⟨j₁⟩] := by
    rw [descWord_cons_le (i' := j₁) (i := jp) (j := j₁) hjp (by omega),
      descWord_self]
  rw [WStar, bsWord₂, ← hcons, hsplit, hjpj₁]
  simp

/-- **The V lineage's closing run, in place** — `fRun` alone: the V side does not
run `closingBs`, because its final step *is* the cancellation. It lands on
`WStar`, the word the U side reached two steps earlier.

All three bystanders are separated, and by three different arguments — measured
uniform across `a = 4,5,6` and `b ∈ {a, a+1}`, for each of `fRun`'s three
hypothesis families:

* `U1` opens `σᵢ₋₁` while every word here opens `σᵢ₋₂` — **head**;
* `V1` shares the head and is one letter short — **length**;
* `WStar` shares head *and* length — **peel**. After cancelling the common left
  context, every family word continues `σᵢ` (families 1 and 2) or `σ_jp, σᵢ`
  (family 3), where `WStar` continues `σ_jp, σ_j₁`. So the discriminator is
  `σᵢ ≠ σ_jp` or `σᵢ ≠ σ_j₁`, one letter in from the split.

`WStar` is the reason the packaged `hsep` of `closingU` does not transfer: it is
the one bystander neither head nor length reaches. -/
theorem closingV_at_TOpen (hn : 0 < n) (hp : HeckeParams)
    {i i₁ i₂ j₁ j₂ jm jp jpp jppp : Fin n}
    (h₁ : i₁.val + 1 = i.val) (h₂ : i₂.val + 1 = i₁.val)
    (hjm : jm.val + 1 = j₁.val) (hjp : j₁.val + 1 = jp.val)
    (hjpp : jp.val + 1 = jpp.val) (hjppp : jpp.val + 1 = jppp.val)
    (hj₂ : j₂.val ≤ j₁.val) (hjppi₁ : jpp.val ≤ i₁.val) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms
        [(trioLeft i i₂ i₁ jpp jppp ++ ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩] ++
            ([(⟨j₁⟩ : HeckeGen n), ⟨jp⟩] ++
              ((⟨j₁⟩ : HeckeGen n) :: descWord jm j₂))), hp.q - hp.q⁻¹),
         (trioLeft i i₂ i₁ jpp jppp ++ ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩] ++
            ([(⟨j₁⟩ : HeckeGen n), ⟨jp⟩] ++ descWord jm j₂)), 1),
         (WStar i i₁ i₂ j₁ j₂, -(hp.q - hp.q⁻¹)),
         (trioLeft i i₁ i₂ jpp jppp ++ ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩] ++
            ([(⟨j₁⟩ : HeckeGen n), ⟨jp⟩] ++
              (descWord jm j₂ ++ [(⟨i⟩ : HeckeGen n)]))), -1)])
      (AlgElement.ofTerms
        [(WStar i i₁ i₂ j₁ j₂, hp.q - hp.q⁻¹),
         (trioLeft i i₂ i₁ jpp jppp ++ ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩] ++
            ([(⟨j₁⟩ : HeckeGen n), ⟨jp⟩] ++ descWord jm j₂)), 1),
         (WStar i i₁ i₂ j₁ j₂, -(hp.q - hp.q⁻¹)),
         (trioLeft i i₁ i₂ jpp jppp ++ ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩] ++
            ([(⟨j₁⟩ : HeckeGen n), ⟨jp⟩] ++
              (descWord jm j₂ ++ [(⟨i⟩ : HeckeGen n)]))), -1)]) := by
  have hne : (⟨i₁⟩ : HeckeGen n) ≠ ⟨i₂⟩ := heckeGen_ne_of_val_ne (by omega)
  have hnei : (⟨i⟩ : HeckeGen n) ≠ ⟨jp⟩ := heckeGen_ne_of_val_ne (by omega)
  have hnej : (⟨i⟩ : HeckeGen n) ≠ ⟨j₁⟩ := heckeGen_ne_of_val_ne (by omega)
  have hWs := WStar_split (i := i) (i₁ := i₁) (i₂ := i₂) (j₁ := j₁) (j₂ := j₂)
    (jp := jp) (jpp := jpp) h₂ hjp hjpp (by omega)
  have hDi₁ : (descWord i j₂).length = (descWord i₁ j₂).length + 1 := by
    rw [descWord_cons_le (i' := i₁) (i := i) (j := j₂) h₁ (by omega)]
    simp
  have hDsplit : (descWord i j₂).length
      = (descWord i jppp).length + (descWord jpp j₂).length := by
    have := congrArg List.length (descWord_split (k := jppp) (k' := jpp)
      (i := i) (j := j₂) hjppp (by omega) (by omega))
    simpa only [List.length_append] using this
  have hDjpp : (descWord jpp j₂).length = (descWord jm j₂).length + 3 := by
    rw [descWord_cons_le (i' := jp) (i := jpp) (j := j₂) hjpp (by omega),
      descWord_cons_le (i' := j₁) (i := jp) (j := j₂) hjp (by omega),
      descWord_cons_le (i' := jm) (i := j₁) (j := j₂) hjm hj₂]
    simp
  -- one bystander-separation fact, applied at all three families
  have hsep : ∀ r ∈ ([(trioLeft i i₂ i₁ jpp jppp ++
          ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩] ++
            ([(⟨j₁⟩ : HeckeGen n), ⟨jp⟩] ++ descWord jm j₂)), (1 : ℝ)),
        (WStar i i₁ i₂ j₁ j₂, -(hp.q - hp.q⁻¹)),
        (trioLeft i i₁ i₂ jpp jppp ++ ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩] ++
          ([(⟨j₁⟩ : HeckeGen n), ⟨jp⟩] ++
            (descWord jm j₂ ++ [(⟨i⟩ : HeckeGen n)]))), -1)] : List _).map Prod.fst,
      ∀ Y : Monomial (HeckeGen n),
        Y.length = (descWord i jppp).length + (descWord jm j₂).length + 5 →
        (∃ Z : Monomial (HeckeGen n), Y = (⟨i⟩ : HeckeGen n) :: Z) ∨
          (∃ Z : Monomial (HeckeGen n), Y = (⟨jp⟩ : HeckeGen n) ::
            ((⟨i⟩ : HeckeGen n) :: Z)) →
        r ≠ ([(⟨i₂⟩ : HeckeGen n)] ++ descWord i₁ jpp) ++ Y := by
    intro r hr Y hY hshape hcon
    simp only [List.map_cons, List.map_nil, List.mem_cons, List.not_mem_nil,
      or_false] at hr
    rcases hr with hr | hr | hr <;> subst hr
    · -- V1: shares the head, one letter short
      have hlen := congrArg List.length hcon
      rw [trioLeft] at hlen
      simp only [List.length_append, List.length_cons, List.length_nil,
        hY] at hlen
      omega
    · -- WStar: shares head AND length; peel the context, compare one letter in
      rw [hWs] at hcon
      have hZ := List.append_cancel_left hcon
      rcases hshape with ⟨Z, hZ'⟩ | ⟨Z, hZ'⟩ <;> rw [hZ'] at hZ
      · exact hnei (List.cons.inj hZ).1.symm
      · exact hnej (List.cons.inj (List.cons.inj hZ).2).1.symm
    · -- U1: opens σᵢ₋₁ where every word here opens σᵢ₋₂
      rw [trioLeft] at hcon
      simp only [List.cons_append] at hcon
      exact hne (List.cons.inj hcon).1
  have key := fRun (i := i) (j₁ := j₁) (jp := jp) (jpp := jpp) (jppp := jppp)
    hn hp hjp hjpp hjppp (by omega) (hp.q - hp.q⁻¹) hp.h_ne_zero
    ([] : List (Monomial (HeckeGen n) × ℝ))
    [(trioLeft i i₂ i₁ jpp jppp ++ ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩] ++
        ([(⟨j₁⟩ : HeckeGen n), ⟨jp⟩] ++ descWord jm j₂)), (1 : ℝ)),
     (WStar i i₁ i₂ j₁ j₂, -(hp.q - hp.q⁻¹)),
     (trioLeft i i₁ i₂ jpp jppp ++ ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩] ++
        ([(⟨j₁⟩ : HeckeGen n), ⟨jp⟩] ++
          (descWord jm j₂ ++ [(⟨i⟩ : HeckeGen n)]))), -1)]
    ([(⟨i₂⟩ : HeckeGen n)] ++ descWord i₁ jpp)
    ((⟨j₁⟩ : HeckeGen n) :: descWord jm j₂)
    (fun q hq => by
      have := hsep q (by simpa using hq)
        (descWord i jppp ++ ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩, ⟨j₁⟩, ⟨jp⟩] ++
          ((⟨j₁⟩ : HeckeGen n) :: descWord jm j₂)))
        (by
          simp only [List.length_append, List.length_cons, List.length_nil]
          omega)
        (Or.inl ⟨descWord i₁ jppp ++
            ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩, ⟨j₁⟩, ⟨jp⟩] ++
              ((⟨j₁⟩ : HeckeGen n) :: descWord jm j₂)), by
          rw [descWord_cons_le (i' := i₁) (i := i) (j := jppp) h₁ (by omega)]
          simp⟩)
      simpa only [List.append_assoc] using this)
    (fun u v huv hu r hr => by
      have hl := congrArg List.length huv
      simp only [List.length_append] at hl
      obtain ⟨y, u', hu'⟩ : ∃ (y : HeckeGen n) (u' : Monomial (HeckeGen n)),
          u = y :: u' := by
        cases u with
        | nil => exact absurd rfl hu
        | cons y u' => exact ⟨y, u', rfl⟩
      have hy : y = (⟨i⟩ : HeckeGen n) := by
        have := huv
        rw [hu', descWord_cons_le (i' := i₁) (i := i) (j := jppp) h₁
          (by omega)] at this
        exact (List.cons.inj this).1
      have := hsep r (by simpa using hr)
        (u ++ ((⟨jp⟩ : HeckeGen n) :: (v ++
          ([(⟨j₁⟩ : HeckeGen n), ⟨jpp⟩, ⟨jp⟩] ++
            ((⟨j₁⟩ : HeckeGen n) :: descWord jm j₂)))))
        (by
          simp only [List.length_append, List.length_cons, List.length_nil]
          omega)
        (Or.inl ⟨u' ++ ((⟨jp⟩ : HeckeGen n) :: (v ++
            ([(⟨j₁⟩ : HeckeGen n), ⟨jpp⟩, ⟨jp⟩] ++
              ((⟨j₁⟩ : HeckeGen n) :: descWord jm j₂)))), by
          rw [hu', hy]; simp⟩)
      simpa only [List.append_assoc] using this)
    (fun u v huv hu r hr => by
      have hl := congrArg List.length huv
      simp only [List.length_append] at hl
      obtain ⟨y, u', hu'⟩ : ∃ (y : HeckeGen n) (u' : Monomial (HeckeGen n)),
          u = y :: u' := by
        cases u with
        | nil => exact absurd rfl hu
        | cons y u' => exact ⟨y, u', rfl⟩
      have hy : y = (⟨i⟩ : HeckeGen n) := by
        have := huv
        rw [hu', descWord_cons_le (i' := i₁) (i := i) (j := jppp) h₁
          (by omega)] at this
        exact (List.cons.inj this).1
      have := hsep r (by simpa using hr)
        ([(⟨jp⟩ : HeckeGen n)] ++ (u ++ ((⟨j₁⟩ : HeckeGen n) ::
          (v ++ ([(⟨jpp⟩ : HeckeGen n), ⟨jp⟩] ++
            ((⟨j₁⟩ : HeckeGen n) :: descWord jm j₂))))))
        (by
          simp only [List.length_append, List.length_cons, List.length_nil]
          omega)
        (Or.inr ⟨u' ++ ((⟨j₁⟩ : HeckeGen n) :: (v ++
            ([(⟨jpp⟩ : HeckeGen n), ⟨jp⟩] ++
              ((⟨j₁⟩ : HeckeGen n) :: descWord jm j₂)))), by
          rw [hu', hy]; simp⟩)
      simpa only [List.append_assoc] using this)
  -- `T = []` leaves `descWord jm j₂ ++ []` in the equation but not in `key`,
  -- so the rewrite has to be normalised before it will match
  have hteq := fRun_target_eq (i := i) (x := i₂) (y := i₁) (j₂ := j₂) (jm := jm)
    (j₁ := j₁) (jp := jp) (jpp := jpp) hjm hjp hjpp hj₂ (by omega)
    (by omega) ([] : Monomial (HeckeGen n))
  simp only [List.append_nil] at hteq
  rw [hteq] at key
  have hVeq : [(⟨i₂⟩ : HeckeGen n)] ++
      (descWord i₁ j₁ ++ descWord i j₂) = WStar i i₁ i₂ j₁ j₂ := by
    rw [WStar, bsWord₂,
      descWord_cons_le (i' := i₂) (i := i₁) (j := j₁) h₂ (by omega),
      descWord_cons_le (i' := i₁) (i := i) (j := j₂) h₁ (by omega)]
    simp
  rw [hVeq] at key
  -- normalise BOTH sides the same way; `rw ... at *` hit the hypotheses too and
  -- left the two associations different
  simp only [trio_out_eq_fRun_source, List.nil_append,
    List.append_assoc] at key ⊢
  exact key

/-- **`a ≥ 4`**: the loop stretch is `openingLoops`. -/
theorem openingPhase (hn : 0 < n) (hp : HeckeParams)
    {i i₁ i₂ j₁ j₂ jm jp jpp jppp : Fin n}
    (h₁ : i₁.val + 1 = i.val) (h₂ : i₂.val + 1 = i₁.val)
    (hjm : jm.val + 1 = j₁.val) (hjp : j₁.val + 1 = jp.val)
    (hjpp : jp.val + 1 = jpp.val) (hjppp : jpp.val + 1 = jppp.val)
    (hj₂ : j₂.val ≤ j₁.val) (htop : jppp.val ≤ i₁.val) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T0 i i₁ j₁ j₂) (TOpen i i₁ i₂ j₁ j₂ jm jp jpp jppp (hp.q - hp.q⁻¹)) :=
  openingPhase_of_loops hn hp h₁ h₂ hjm hjp hjpp hjppp hj₂ (by omega)
    (openingLoops (i := i) (i₁ := i₁) (i₂ := i₂) (j₁ := j₁) (j₂ := j₂)
      (jpp := jpp) (jppp := jppp) hn hp h₁ h₂ hjppp (by omega) (by omega) htop)

/-! #### `a = 3`: the same construction, with the U loop as the identity

`hecke_closing_from_topen.py`'s small-`a` sweep measures `a = 3` at
`s1, s2` = 2 steps, U loop = **0**, V loop = **1**, two trios = 6 — the same
`a² − 3a + 9 = 9` the general case gives, and the same five stretches.

The U loop is zero-length for a structural reason, not by accident: at `a = 3`,
`jpp = i₁`, so `descWord i₂ jpp` is empty and **`U0L` and `U0` are the same
word**. `uLoop` is not *absent* here, it is the identity — which is exactly what
its parameter `m = i₁ − jppp = −1` cannot express.

`vLoop` runs one pass, and needs only `jppp ≤ i`, which at `a = 3` holds with
equality. That weakening (three commits back) is what makes this case reachable
at all. -/

/-- `a = 3` collapses the U loop: `jpp = i₁` empties `descWord i₂ jpp`. -/
theorem U0L_eq_U0 {n : ℕ} {i i₁ i₂ j₁ j₂ jpp : Fin n}
    (h₂ : i₂.val + 1 = i₁.val) (hjppi : jpp = i₁) :
    U0L i i₁ i₂ j₁ j₂ jpp = U0 i i₁ j₁ j₂ := by
  subst hjppi
  rw [U0L, U0, descWord_of_lt (by omega)]
  simp

/-- **`a = 3`'s loop stretch**: `s1`, `s2`, then the V loop alone. -/
theorem openingLoops₃ (hn : 0 < n) (hp : HeckeParams)
    {i i₁ i₂ j₁ j₂ jp jpp jppp : Fin n}
    (h₁ : i₁.val + 1 = i.val) (h₂ : i₂.val + 1 = i₁.val)
    (hjp : j₁.val + 1 = jp.val) (hjpplow : jp.val + 1 = jpp.val)
    (hjpp : jpp.val + 1 = jppp.val) (hj₁ : j₁.val ≤ jpp.val)
    (hj₂ : j₂.val ≤ jppp.val) (hjppi : jpp = i₁) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T0 i i₁ j₁ j₂) (TL i i₁ i₂ j₁ j₂ jpp) := by
  have hjppv : jpp.val = i₁.val := congrArg Fin.val hjppi
  have hj₁i₂ : j₁.val ≤ i₂.val := by omega
  have hsetup : MultiStepReduction (heckeOrder n)
      (heckeCompletedRewritingSystem n hn hp) (T0 i i₁ j₁ j₂)
      (T2 i i₁ i₂ j₁ j₂) :=
    ((MultiStepReduction.refl _).step (s1 hn hp h₁ h₂ hj₁i₂)).step
      (s2 hn hp h₁ h₂ hj₁i₂)
  have hV := vLoop (i := i) (i₁ := i₁) (i₂ := i₂) (j₁ := j₁) (j₂ := j₂)
    (jpp := jpp) (jppp := jppp) hn hp h₁ h₂ hjpp hj₁ hj₂ (by omega)
  have hUU := U0L_eq_U0 (i := i) (i₁ := i₁) (i₂ := i₂) (j₁ := j₁) (j₂ := j₂)
    (jpp := jpp) h₂ hjppi
  -- rewrite `U0L → U0` in `hV` and in the GOAL. Doing it in `hsetup` instead
  -- hits its SOURCE too, which is `T0` and must stay `U0`.
  rw [T0, TL, hUU]
  rw [T2] at hsetup
  rw [hUU] at hV
  exact hsetup.trans hV

/-- **`a = 3`**: the loop stretch is `openingLoops₃`. Same `TOpen`, same trios. -/
theorem openingPhase₃ (hn : 0 < n) (hp : HeckeParams)
    {i i₁ i₂ j₁ j₂ jm jp jpp jppp : Fin n}
    (h₁ : i₁.val + 1 = i.val) (h₂ : i₂.val + 1 = i₁.val)
    (hjm : jm.val + 1 = j₁.val) (hjp : j₁.val + 1 = jp.val)
    (hjpp : jp.val + 1 = jpp.val) (hjppp : jpp.val + 1 = jppp.val)
    (hj₂ : j₂.val ≤ j₁.val) (hjppi : jpp = i₁) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T0 i i₁ j₁ j₂) (TOpen i i₁ i₂ j₁ j₂ jm jp jpp jppp (hp.q - hp.q⁻¹)) :=
  have hjppv : jpp.val = i₁.val := congrArg Fin.val hjppi
  openingPhase_of_loops hn hp h₁ h₂ hjm hjp hjpp hjppp hj₂ (by omega)
    (openingLoops₃ (i := i) (i₁ := i₁) (i₂ := i₂) (j₁ := j₁) (j₂ := j₂)
      (jp := jp) (jpp := jpp) (jppp := jppp) hn hp h₁ h₂ hjp hjpp hjppp
      (by omega) (by omega) hjppi)

/-- The chain at the prefix's first cancellation: four terms, two of them the
same word with opposite coefficients. -/
noncomputable def TCancel (i i₁ i₂ j₁ j₂ jm jp jpp jppp : Fin n) (h : ℝ) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(WStar i i₁ i₂ j₁ j₂, h),
     (trioLeft i i₂ i₁ jpp jppp ++ ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩] ++
        ([(⟨j₁⟩ : HeckeGen n), ⟨jp⟩] ++ descWord jm j₂)), 1),
     (WStar i i₁ i₂ j₁ j₂, -h),
     (trioLeft i i₁ i₂ jpp jppp ++ ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩] ++
        ([(⟨j₁⟩ : HeckeGen n), ⟨jp⟩] ++
          (descWord jm j₂ ++ [(⟨i⟩ : HeckeGen n)]))), -1)]

/-- **The `a ≤ b` chain's closing phase** — `4(a−1)` steps, `TOpen` to `TCancel`.

The U lineage's `fRun` and two Bokut–Shiao steps, then the V lineage's `fRun`,
whose last step lands on the word the U side already reached. The two halves
compose on the nose: `closingV_at_TOpen`'s source *is* `closingU_at_TOpen`'s
target, because both were stated against the same four-term list. -/
theorem closingPhase (hn : 0 < n) (hp : HeckeParams)
    {i i₁ i₂ j₁ j₂ jm jp jpp jppp : Fin n}
    (h₁ : i₁.val + 1 = i.val) (h₂ : i₂.val + 1 = i₁.val)
    (hjm : jm.val + 1 = j₁.val) (hjp : j₁.val + 1 = jp.val)
    (hjpp : jp.val + 1 = jpp.val) (hjppp : jpp.val + 1 = jppp.val)
    (hj₂ : j₂.val ≤ j₁.val) (htop : jppp.val ≤ i₁.val) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (TOpen i i₁ i₂ j₁ j₂ jm jp jpp jppp (hp.q - hp.q⁻¹))
      (TCancel i i₁ i₂ j₁ j₂ jm jp jpp jppp (hp.q - hp.q⁻¹)) := by
  rw [TCancel]
  exact (closingU_at_TOpen hn hp h₁ h₂ hjm hjp hjpp hjppp hj₂ (by omega)
      (by
        rw [descWord_split (k := jpp) (k' := jp) (i := i₂) (j := j₁) hjpp
          (by omega) (by omega),
          descWord_cons_le (i' := j₁) (i := jp) (j := j₁) hjp (by omega),
          descWord_self])).trans
    (closingV_at_TOpen hn hp h₁ h₂ hjm hjp hjpp hjppp hj₂ (by omega))

/-- **The cancellation.** `TCancel`'s two `WStar` entries carry `h` and `−h`, so
they contribute nothing; what survives is the two plain words. They are not
adjacent — `trio` emits each lineage's `h`-weighted word immediately before its
plain one — which is why this is `ofTerms_cancel_split` and not
`ofTerms_cancel_pair`. -/
theorem TCancel_coeffEq {n : ℕ} (i i₁ i₂ j₁ j₂ jm jp jpp jppp : Fin n) (h : ℝ) :
    AlgElement.CoeffEq (TCancel i i₁ i₂ j₁ j₂ jm jp jpp jppp h)
      (AlgElement.ofTerms
        [(trioLeft i i₂ i₁ jpp jppp ++ ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩] ++
            ([(⟨j₁⟩ : HeckeGen n), ⟨jp⟩] ++ descWord jm j₂)), (1 : ℝ)),
         (trioLeft i i₁ i₂ jpp jppp ++ ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩] ++
            ([(⟨j₁⟩ : HeckeGen n), ⟨jp⟩] ++
              (descWord jm j₂ ++ [(⟨i⟩ : HeckeGen n)]))), -1)]) := by
  have := ofTerms_cancel_split (WStar i i₁ i₂ j₁ j₂) h
    ([] : List (Monomial (HeckeGen n) × ℝ))
    [(trioLeft i i₂ i₁ jpp jppp ++ ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩] ++
        ([(⟨j₁⟩ : HeckeGen n), ⟨jp⟩] ++ descWord jm j₂)), (1 : ℝ))]
    [(trioLeft i i₁ i₂ jpp jppp ++ ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩] ++
        ([(⟨j₁⟩ : HeckeGen n), ⟨jp⟩] ++
          (descWord jm j₂ ++ [(⟨i⟩ : HeckeGen n)]))), -1)]
  rw [TCancel]
  simpa only [List.nil_append, List.cons_append, List.singleton_append] using this

/-- **The whole `a ≤ b` prefix** — all `a² + a + 5` steps, from the
S-polynomial to the first cancellation.

`openingPhase` is `a² − 3a + 9` of them and `closingPhase` the remaining
`4(a − 1)`; `hecke_closing_from_topen.py` measures the two against the prefix
length and they close exactly, 6/6 at `a = 4, 5, 6` and `b ∈ {a, a+1}` — the
diagonal `b = a` included.

`a = 3` is **not** covered: its loop parameter would be `m = −1`, so there is no
loop pass at all and the opening phase's shape does not arise. It needs its own
treatment. -/
theorem prefixChain (hn : 0 < n) (hp : HeckeParams)
    {i i₁ i₂ j₁ j₂ jm jp jpp jppp : Fin n}
    (h₁ : i₁.val + 1 = i.val) (h₂ : i₂.val + 1 = i₁.val)
    (hjm : jm.val + 1 = j₁.val) (hjp : j₁.val + 1 = jp.val)
    (hjpp : jp.val + 1 = jpp.val) (hjppp : jpp.val + 1 = jppp.val)
    (hj₂ : j₂.val ≤ j₁.val) (htop : jppp.val ≤ i₁.val) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T0 i i₁ j₁ j₂)
      (TCancel i i₁ i₂ j₁ j₂ jm jp jpp jppp (hp.q - hp.q⁻¹)) :=
  (openingPhase hn hp h₁ h₂ hjm hjp hjpp hjppp hj₂ htop).trans
    (closingPhase hn hp h₁ h₂ hjm hjp hjpp hjppp hj₂ htop)

/-- **`a = 3`'s closing phase.** Same `closingU_at_TOpen` and
`closingV_at_TOpen`; only the left split is supplied differently.

At `a = 3`, `jpp = i₁` forces `jp = i₂`, and then
`descWord i₂ jpp = descWord i₂ i₁` is **empty** while `descWord i₂ j₁` is
`descWord jp j₁ = [σ_jp, σ_j₁]`. So `hleft` holds with both sides equal to that
two-letter word — the same identity `descWord_split` gives for `a ≥ 4`, by a
different route. That is why it is a hypothesis. -/
theorem closingPhase₃ (hn : 0 < n) (hp : HeckeParams)
    {i i₁ i₂ j₁ j₂ jm jp jpp jppp : Fin n}
    (h₁ : i₁.val + 1 = i.val) (h₂ : i₂.val + 1 = i₁.val)
    (hjm : jm.val + 1 = j₁.val) (hjp : j₁.val + 1 = jp.val)
    (hjpp : jp.val + 1 = jpp.val) (hjppp : jpp.val + 1 = jppp.val)
    (hj₂ : j₂.val ≤ j₁.val) (hjppi : jpp = i₁) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (TOpen i i₁ i₂ j₁ j₂ jm jp jpp jppp (hp.q - hp.q⁻¹))
      (TCancel i i₁ i₂ j₁ j₂ jm jp jpp jppp (hp.q - hp.q⁻¹)) := by
  have hjppv : jpp.val = i₁.val := congrArg Fin.val hjppi
  have hjpi₂ : jp = i₂ := Fin.ext (by omega)
  rw [TCancel]
  exact (closingU_at_TOpen hn hp h₁ h₂ hjm hjp hjpp hjppp hj₂ (by omega)
      (by
        rw [descWord_of_lt (show i₂.val < jpp.val by omega), ← hjpi₂,
          descWord_cons_le (i' := j₁) (i := jp) (j := j₁) hjp (by omega),
          descWord_self]
        simp)).trans
    (closingV_at_TOpen hn hp h₁ h₂ hjm hjp hjpp hjppp hj₂ (by omega))

/-- **The whole `a = 3` prefix**, `a² + a + 5 = 17` steps. Same `TCancel`, same
five stretches; the U loop is the identity and the left split has its own
proof. -/
theorem prefixChain₃ (hn : 0 < n) (hp : HeckeParams)
    {i i₁ i₂ j₁ j₂ jm jp jpp jppp : Fin n}
    (h₁ : i₁.val + 1 = i.val) (h₂ : i₂.val + 1 = i₁.val)
    (hjm : jm.val + 1 = j₁.val) (hjp : j₁.val + 1 = jp.val)
    (hjpp : jp.val + 1 = jpp.val) (hjppp : jpp.val + 1 = jppp.val)
    (hj₂ : j₂.val ≤ j₁.val) (hjppi : jpp = i₁) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T0 i i₁ j₁ j₂)
      (TCancel i i₁ i₂ j₁ j₂ jm jp jpp jppp (hp.q - hp.q⁻¹)) :=
  (openingPhase₃ hn hp h₁ h₂ hjm hjp hjpp hjppp hj₂ hjppi).trans
    (closingPhase₃ hn hp h₁ h₂ hjm hjp hjpp hjppp hj₂ hjppi)

/-! #### `a = 2`: the quadratic pair is already in `U0`

`hecke_small_a_decomposition.py` measures the two remaining cases. `a = 2` is a
**partial** transfer: `s1`, `s2` reach `V2` unchanged and the V loop is trivial
(`jpp = i` empties `descWord i₁ jpp`, so `V2L = V2`), but the U loop never
reaches `U0L` and the trios do not apply.

The reason is the mirror of `a = 3`'s. There, `jpp = i₁` made the U loop the
**identity** — it collapsed *into* the general construction. Here `j₁ = i₂`
makes `descWord i j₁` only three letters, so `U0` **already carries** the braid
redex `[σ_jp, σ_j₁, σ_jp] ++ (σ_j₁ :: R)` that the `a ≥ 3` loop exists to build.
`a = 2` falls *out* of the construction because the loop's output pre-exists.

Measured 3/3: the redex sits at `L = [σ_jp, σ_jpp]`, which is exactly `trio`'s
`L` at `A = []`. -/

/-- **At `a = 2`, `U0` IS `quadPair`'s source.** `j₁ = i₂` forces `jp = i₁` and
`jpp = i`, and then `U0`'s three runs telescope into the braid redex with
`L = [σ_jp, σ_jpp]` and `R = descWord jm j₂ ++ [σ_jpp]`. -/
theorem U0_eq_quadPair_source₂ {n : ℕ} {i i₁ i₂ j₁ j₂ jm jp jpp : Fin n}
    (h₁ : i₁.val + 1 = i.val) (h₂ : i₂.val + 1 = i₁.val)
    (hjm : jm.val + 1 = j₁.val) (hjp : j₁.val + 1 = jp.val)
    (hjpp : jp.val + 1 = jpp.val) (hj₂ : j₂.val ≤ j₁.val)
    (hj₁i₂ : j₁ = i₂) :
    U0 i i₁ j₁ j₂
      = [(⟨jp⟩ : HeckeGen n), ⟨jpp⟩] ++
          ([(⟨jp⟩ : HeckeGen n), ⟨j₁⟩, ⟨jp⟩] ++
            ((⟨j₁⟩ : HeckeGen n) ::
              (descWord jm j₂ ++ [(⟨jpp⟩ : HeckeGen n)]))) := by
  have hj₁v : j₁.val = i₂.val := congrArg Fin.val hj₁i₂
  have hjpi₁ : jp = i₁ := Fin.ext (by omega)
  have hjppi : jpp = i := Fin.ext (by omega)
  -- these `subst`s rewrite i₁ → jp, i → jpp, i₂ → j₁ (that direction, not the
  -- reverse), so everything below is named in jp/jpp/j₁
  subst hjpi₁; subst hjppi; subst hj₁i₂
  rw [U0,
    -- descWord jpp j₁ = [σ_jpp, σ_jp, σ_j₁]
    descWord_cons_le (i' := jp) (i := jpp) (j := j₁) hjpp (by omega),
    descWord_cons_le (i' := j₁) (i := jp) (j := j₁) hjp (by omega),
    descWord_self,
    -- descWord jp j₂ = σ_jp :: σ_j₁ :: descWord jm j₂
    descWord_cons_le (i' := j₁) (i := jp) (j := j₂) hjp (by omega),
    descWord_cons_le (i' := jm) (i := j₁) (j := j₂) hjm hj₂]
  simp

/-- **`a = 2`'s U-side opening**: `quadPair` applied directly to `U0`, with no
loop and no `bsStep` before it. One term in, two out. -/
theorem uQuad₂ (hn : 0 < n) (hp : HeckeParams)
    {i i₁ i₂ j₁ j₂ jm jp jpp : Fin n}
    (h₁ : i₁.val + 1 = i.val) (h₂ : i₂.val + 1 = i₁.val)
    (hjm : jm.val + 1 = j₁.val) (hjp : j₁.val + 1 = jp.val)
    (hjpp : jp.val + 1 = jpp.val) (hj₂ : j₂.val ≤ j₁.val)
    (hj₁i₂ : j₁ = i₂)
    (c : ℝ) (hc : c ≠ 0) (L₁ L₂ : List (Monomial (HeckeGen n) × ℝ))
    (hpark : ∀ r ∈ (L₁ ++ L₂).map Prod.fst, ∀ z : Monomial (HeckeGen n),
      r ≠ [(⟨jp⟩ : HeckeGen n), ⟨jpp⟩] ++ z) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms (L₁ ++ (U0 i i₁ j₁ j₂, c) :: L₂))
      (AlgElement.ofTerms (L₁ ++
        ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩] ++ ([(⟨j₁⟩ : HeckeGen n), ⟨jp⟩] ++
          ((⟨j₁⟩ : HeckeGen n) ::
            (descWord jm j₂ ++ [(⟨jpp⟩ : HeckeGen n)]))),
          c * (hp.q - hp.q⁻¹))
        :: ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩] ++ ([(⟨j₁⟩ : HeckeGen n), ⟨jp⟩] ++
              (descWord jm j₂ ++ [(⟨jpp⟩ : HeckeGen n)])), c)
        :: L₂)) := by
  rw [U0_eq_quadPair_source₂ h₁ h₂ hjm hjp hjpp hj₂ hj₁i₂]
  exact quadPair (j₁ := j₁) (jp := jp) hn hp hjp c hc L₁ L₂
    [(⟨jp⟩ : HeckeGen n), ⟨jpp⟩]
    (descWord jm j₂ ++ [(⟨jpp⟩ : HeckeGen n)]) hpark

/-! ##### The `a = 2` opening — the same five stretches, three degenerate

`hecke_small_a_decomposition.py` originally measured where the U lineage *ends*,
which is its normal form, well past the prefix. Re-measured to the first
cancellation the picture is the opposite of what that suggested: the prefix is
**11 steps for every `b`**, and `a² + a + 5 = 11`. The general count holds at
`a = 2`, so does the phase split — `a² − 3a + 9 = 7` and `4(a − 1) = 4` — and
both phases are the same lemmas.

Three stretches degenerate, all because `j₁ = i₂` forces `jp = i₁`, `jpp = i`:

  * the **U loop is absent**, not the identity. `descWord i j₁` is three
    letters, so `U0` already carries `quadPair`'s redex and needs neither the
    loop nor the trio's `bsStep`: `uQuad₂` is `trio` minus its first step. At
    `a = 3` the loop is present and *is* the identity, so the two small cases
    degenerate in opposite directions.
  * the **V loop is trivial**: `descWord i₁ jpp` is empty, so `V2L = V2`, and
    `V2` is already the V trio's source.
  * both **F-runs are one step**: `descWord i jppp` is empty, which is what
    `fRun_gen` was split out for.

The V trio, both Bokut–Shiao steps and the cancellation transfer unchanged.
Every one of the eleven steps has its source word absent from the other terms,
so the source-only relaxations cover this corner too. -/

/-- The four words the `a = 2` opening leaves, two per lineage, `h`-weighted
first in each pair — `TOpen` with `jp = i₁`, `jpp = i`, and both `trioLeft`s
collapsed (`U`'s to `[]`, `V`'s to `[σᵢ₋₂]`). -/
noncomputable def TOpen₂ (i i₁ i₂ j₁ j₂ jm : Fin n) (h : ℝ) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [([(⟨i₂⟩ : HeckeGen n)] ++ ([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++
        ([(⟨j₁⟩ : HeckeGen n), ⟨i₁⟩] ++
          ((⟨j₁⟩ : HeckeGen n) :: descWord jm j₂))), h),
     ([(⟨i₂⟩ : HeckeGen n)] ++ ([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++
        ([(⟨j₁⟩ : HeckeGen n), ⟨i₁⟩] ++ descWord jm j₂)), 1),
     ([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++
        ([(⟨j₁⟩ : HeckeGen n), ⟨i₁⟩] ++
          ((⟨j₁⟩ : HeckeGen n) ::
            (descWord jm j₂ ++ [(⟨i⟩ : HeckeGen n)]))), -h),
     ([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++
        ([(⟨j₁⟩ : HeckeGen n), ⟨i₁⟩] ++
          (descWord jm j₂ ++ [(⟨i⟩ : HeckeGen n)])), -1)]

/-- **`V2` is the V trio's source at `a = 2`.** `descWord i j₂` opens `σᵢ`,
which joins `descWord i j₁` into `bsWord₁ i j₁` and leaves `descWord i₁ j₂` —
the same meeting-of-two-halves as `lineage_eq_trio_source`, with the loop's
`descWord y jpp` empty so no split is needed. -/
theorem V2_eq_trio_source₂ {n : ℕ} {i i₁ i₂ j₁ j₂ : Fin n}
    (h₁ : i₁.val + 1 = i.val) (hj₂i₁ : j₂.val ≤ i₁.val) :
    V2 i i₂ j₁ j₂
      = [(⟨i₂⟩ : HeckeGen n)] ++
          (bsWord₁ i j₁ ++ (descWord i₁ j₂ ++ ([] : Monomial (HeckeGen n)))) := by
  rw [V2, bsWord₁,
    descWord_cons_le (i' := i₁) (i := i) (j := j₂) h₁ (by omega)]
  simp only [List.append_assoc, List.cons_append, List.nil_append,
    List.append_nil]

/-- **The `a = 2` opening phase, whole** — `a² − 3a + 9 = 7` steps, `T0` to the
four-term `TOpen₂`. Four stretches rather than five: `s1`, `s2`, then `uQuad₂`
where `a ≥ 3` runs a loop and a trio, then the V trio. No V loop, because at
`jpp = i` it is the identity on `V2`.

The two lineages run U before V, as at `a ≥ 3` and for the same reason: after
`uQuad₂` splits U in two, V is the first entry of three. Each collision
hypothesis is one letter — U's redex opens `σᵢ₋₁` against the parked `V2`'s
`σᵢ₋₂`, and V's `A = [σᵢ₋₂]` against both of U's outputs, which share U's
prefix. -/
theorem openingPhase₂ (hn : 0 < n) (hp : HeckeParams)
    {i i₁ i₂ j₁ j₂ jm : Fin n}
    (h₁ : i₁.val + 1 = i.val) (h₂ : i₂.val + 1 = i₁.val)
    (hjm : jm.val + 1 = j₁.val) (hj₂ : j₂.val ≤ j₁.val) (hj₁i₂ : j₁ = i₂) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T0 i i₁ j₁ j₂) (TOpen₂ i i₁ i₂ j₁ j₂ jm (hp.q - hp.q⁻¹)) := by
  have hj₁v : j₁.val = i₂.val := congrArg Fin.val hj₁i₂
  have hj₁i₂' : j₁.val ≤ i₂.val := by omega
  have hne21 : (⟨i₂⟩ : HeckeGen n) ≠ ⟨i₁⟩ := heckeGen_ne_of_val_ne (by omega)
  -- s1, s2, exactly as at `a ≥ 3`: `hj₁ : j₁ ≤ i₂` holds with equality
  have hsetup : MultiStepReduction (heckeOrder n)
      (heckeCompletedRewritingSystem n hn hp) (T0 i i₁ j₁ j₂)
      (T2 i i₁ i₂ j₁ j₂) :=
    ((MultiStepReduction.refl _).step (s1 hn hp h₁ h₂ hj₁i₂')).step
      (s2 hn hp h₁ h₂ hj₁i₂')
  -- U: `quadPair` straight onto `U0`, with `V2` parked
  have hU := uQuad₂ (jp := i₁) (jpp := i) hn hp h₁ h₂ hjm (by omega) h₁ hj₂
    hj₁i₂ (-1) (by norm_num) [(V2 i i₂ j₁ j₂, (1 : ℝ))] []
    (fun r hr => by
      simp only [List.append_nil, List.map_cons, List.map_nil,
        List.mem_singleton] at hr
      subst hr
      intro z
      simpa only [List.cons_append, List.nil_append] using
        V2_ne_cons (i := i) (i₂ := i₂) (j₁ := j₁) (j₂ := j₂) h₂
          ((⟨i⟩ : HeckeGen n) :: z))
  -- V: the trio, unchanged, against both of U's outputs
  have hV := trio (jp := i₁) (jpp := i) hn hp hjm (by omega) h₁ hj₂
    (1 : ℝ) (by norm_num) []
    [([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++
        ([(⟨j₁⟩ : HeckeGen n), ⟨i₁⟩] ++
          ((⟨j₁⟩ : HeckeGen n) ::
            (descWord jm j₂ ++ [(⟨i⟩ : HeckeGen n)]))), -(hp.q - hp.q⁻¹)),
     ([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++
        ([(⟨j₁⟩ : HeckeGen n), ⟨i₁⟩] ++
          (descWord jm j₂ ++ [(⟨i⟩ : HeckeGen n)])), -1)]
    [(⟨i₂⟩ : HeckeGen n)] []
    (fun r hr z => by
      simp only [List.nil_append, List.map_cons, List.map_nil,
        List.mem_cons, List.not_mem_nil, or_false] at hr
      rcases hr with hr | hr <;> subst hr <;>
        · simp only [List.cons_append, List.nil_append]
          intro hcon
          exact hne21 (List.cons.inj hcon).1.symm)
  rw [T0, TOpen₂]
  rw [T2] at hsetup
  rw [← V2_eq_trio_source₂ (i₂ := i₂) (j₁ := j₁) h₁ (by omega)] at hV
  simp only [List.cons_append, List.nil_append, List.append_nil,
    one_mul, neg_one_mul] at hU hV ⊢
  exact (hsetup.trans hU).trans hV

/-- **The `a = 2` U lineage's closing run**: `fRun_gen` over an empty run, then
`closingBs` unchanged — from `TOpen₂`'s `h`-weighted U word to `WStar`, the same
word `a ≥ 3` lands on.

`closingBs` transfers because its `hj₁ : j₁ ≤ i₂` holds with equality here. Its
second `bsStep` is the step the engine reports as `Y`: at `j₁ = i₂` the
Bokut–Shiao rule and Yang–Baxter share a leading word and differ by a sign, and
the Lean takes the monic one for the reason §4al gives.

The bystanders separate two ways, one fewer than at `a ≥ 3`: the two V words
open `σᵢ₋₂` against the run's `σᵢ₋₁`, and the plain U word shares that head but
is one letter shorter than every word the run touches. -/
theorem closingU₂ (hn : 0 < n) (hp : HeckeParams)
    {i i₁ i₂ j₁ j₂ jm : Fin n}
    (h₁ : i₁.val + 1 = i.val) (h₂ : i₂.val + 1 = i₁.val)
    (hjm : jm.val + 1 = j₁.val) (hj₂ : j₂.val ≤ j₁.val) (hj₁i₂ : j₁ = i₂) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (TOpen₂ i i₁ i₂ j₁ j₂ jm (hp.q - hp.q⁻¹))
      (AlgElement.ofTerms
        [([(⟨i₂⟩ : HeckeGen n)] ++ ([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++
            ([(⟨j₁⟩ : HeckeGen n), ⟨i₁⟩] ++
              ((⟨j₁⟩ : HeckeGen n) :: descWord jm j₂))), hp.q - hp.q⁻¹),
         ([(⟨i₂⟩ : HeckeGen n)] ++ ([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++
            ([(⟨j₁⟩ : HeckeGen n), ⟨i₁⟩] ++ descWord jm j₂)), 1),
         (WStar i i₁ i₂ j₁ j₂, -(hp.q - hp.q⁻¹)),
         ([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++ ([(⟨j₁⟩ : HeckeGen n), ⟨i₁⟩] ++
            (descWord jm j₂ ++ [(⟨i⟩ : HeckeGen n)])), -1)]) := by
  have hj₁v : j₁.val = i₂.val := congrArg Fin.val hj₁i₂
  have hne21 : (⟨i₂⟩ : HeckeGen n) ≠ ⟨i₁⟩ := heckeGen_ne_of_val_ne (by omega)
  -- the three descending runs, all three letters or fewer at `a = 2`
  have hd1 : descWord i₁ j₁ = [(⟨i₁⟩ : HeckeGen n), ⟨j₁⟩] := by
    rw [descWord_cons_le (i' := i₂) (i := i₁) (j := j₁) h₂ (by omega),
      ← hj₁i₂, descWord_self]
  have hii₁ : descWord i i₁ = [(⟨i⟩ : HeckeGen n), ⟨i₁⟩] := by
    rw [descWord_cons_le (i' := i₁) (i := i) (j := i₁) h₁ (by omega),
      descWord_self]
  have hd1j₂ : descWord i₁ j₂
      = (⟨i₁⟩ : HeckeGen n) :: ((⟨j₁⟩ : HeckeGen n) :: descWord jm j₂) := by
    rw [descWord_cons_le (i' := i₂) (i := i₁) (j := j₂) h₂ (by omega),
      ← hj₁i₂, descWord_cons_le (i' := jm) (i := j₁) (j := j₂) hjm (by omega)]
  have hd2 : descWord i j₂
      = [(⟨i⟩ : HeckeGen n), ⟨i₁⟩] ++ ((⟨j₁⟩ : HeckeGen n) :: descWord jm j₂) := by
    rw [descWord_cons_le (i' := i₁) (i := i) (j := j₂) h₁ (by omega), hd1j₂]
    simp only [List.cons_append, List.nil_append]
  exact
    (fRun_gen (i := i) (j₁ := j₁) (jp := i₁) (jpp := i) hn hp (by omega) h₁
      (-(hp.q - hp.q⁻¹)) (neg_ne_zero.mpr hp.h_ne_zero)
      [([(⟨i₂⟩ : HeckeGen n)] ++ ([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++
          ([(⟨j₁⟩ : HeckeGen n), ⟨i₁⟩] ++
            ((⟨j₁⟩ : HeckeGen n) :: descWord jm j₂))), hp.q - hp.q⁻¹),
       ([(⟨i₂⟩ : HeckeGen n)] ++ ([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++
          ([(⟨j₁⟩ : HeckeGen n), ⟨i₁⟩] ++ descWord jm j₂)), 1)]
      [([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++ ([(⟨j₁⟩ : HeckeGen n), ⟨i₁⟩] ++
          (descWord jm j₂ ++ [(⟨i⟩ : HeckeGen n)])), -1)]
      [] ((⟨j₁⟩ : HeckeGen n) :: (descWord jm j₂ ++ [(⟨i⟩ : HeckeGen n)])) []
      (by simp)
      (by rw [hii₁]; simp)
      (by
        intro r hr
        simp only [List.map_cons, List.map_nil, List.cons_append,
          List.nil_append, List.mem_cons, List.not_mem_nil, or_false] at hr
        rcases hr with hr | hr | hr <;> subst hr
        · intro hcon; exact hne21 (List.cons.inj hcon).1
        · intro hcon; exact hne21 (List.cons.inj hcon).1
        · intro hcon
          have hlen := congrArg List.length hcon
          simp only [List.length_append, List.length_cons,
            List.length_nil] at hlen
          omega)
      (by intro u v huv hu; cases u with
          | nil => exact absurd rfl hu
          | cons a t => simp at huv)
      (by intro u v huv hu; cases u with
          | nil => exact absurd rfl hu
          | cons a t => simp at huv)).trans
    (by
      have hB := closingBs (i := i) (i₁ := i₁) (i₂ := i₂) (j₁ := j₁) (j₂ := j₂)
        hn hp h₁ h₂ hj₂ (by omega)
        (-(hp.q - hp.q⁻¹)) (neg_ne_zero.mpr hp.h_ne_zero)
        [([(⟨i₂⟩ : HeckeGen n)] ++ ([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++
            ([(⟨j₁⟩ : HeckeGen n), ⟨i₁⟩] ++
              ((⟨j₁⟩ : HeckeGen n) :: descWord jm j₂))), hp.q - hp.q⁻¹),
         ([(⟨i₂⟩ : HeckeGen n)] ++ ([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++
            ([(⟨j₁⟩ : HeckeGen n), ⟨i₁⟩] ++ descWord jm j₂)), 1)]
        [([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++ ([(⟨j₁⟩ : HeckeGen n), ⟨i₁⟩] ++
            (descWord jm j₂ ++ [(⟨i⟩ : HeckeGen n)])), -1)]
        (by
          intro r hr
          simp only [List.map_cons, List.map_nil, List.cons_append,
            List.nil_append, List.mem_cons, List.not_mem_nil, or_false] at hr
          rcases hr with hr | hr | hr <;> subst hr <;> rw [hd1]
          · intro hcon; exact hne21 (List.cons.inj hcon).1
          · intro hcon; exact hne21 (List.cons.inj hcon).1
          · intro hcon
            have hlen := congrArg List.length hcon
            simp only [bsWord₁, hd2, List.length_append, List.length_cons,
              List.length_nil] at hlen
            omega)
        (by
          intro r hr
          simp only [List.map_cons, List.map_nil, List.cons_append,
            List.nil_append, List.mem_cons, List.not_mem_nil, or_false] at hr
          rcases hr with hr | hr | hr <;> subst hr <;> rw [bsWord₁, hd1]
          · intro hcon; exact hne21 (List.cons.inj hcon).1
          · intro hcon; exact hne21 (List.cons.inj hcon).1
          · intro hcon
            have hlen := congrArg List.length hcon
            simp only [hd1j₂, List.length_append, List.length_cons,
              List.length_nil] at hlen
            omega)
      -- the goal carries `descWord i i₁` (fRun_gen's target), `hB` carries
      -- `descWord i₁ j₁ ++ bsWord₁ i j₂`; expand each on its own side
      rw [WStar, hii₁]
      rw [hd1, bsWord₁, hd2] at hB
      simp only [List.cons_append, List.nil_append] at hB ⊢
      exact hB)

/-- The `a = 2` chain at its first cancellation: `WStar` twice, with `h` and
`−h`, separated by the plain V word. -/
noncomputable def TCancel₂ (i i₁ i₂ j₁ j₂ jm : Fin n) (h : ℝ) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [(WStar i i₁ i₂ j₁ j₂, h), ([(⟨i₂⟩ : HeckeGen n)] ++ ([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++
            ([(⟨j₁⟩ : HeckeGen n), ⟨i₁⟩] ++ descWord jm j₂)), 1),
     (WStar i i₁ i₂ j₁ j₂, -h), ([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++ ([(⟨j₁⟩ : HeckeGen n), ⟨i₁⟩] ++
            (descWord jm j₂ ++ [(⟨i⟩ : HeckeGen n)])), -1)]

/-- **The `a = 2` V lineage's closing run**: one `fRun_gen`, again over an empty
run, landing on the very word the U lineage just reached. No `closingBs` — the V
lineage's two `bsStep`s were spent in its trio.

`WStar` opens `σᵢ₋₂ σᵢ₋₁` exactly as this run's source does, so the bystander
argument here is the **third** letter: the source's is `σᵢ`, `WStar`'s is
`σ_j₁`, and `j₁ = i₂` is two below `i`. Length does not separate them — both are
`|descWord jm j₂| + 6`. -/
theorem closingV₂ (hn : 0 < n) (hp : HeckeParams)
    {i i₁ i₂ j₁ j₂ jm : Fin n}
    (h₁ : i₁.val + 1 = i.val) (h₂ : i₂.val + 1 = i₁.val)
    (hjm : jm.val + 1 = j₁.val) (hj₂ : j₂.val ≤ j₁.val) (hj₁i₂ : j₁ = i₂) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms
        [([(⟨i₂⟩ : HeckeGen n)] ++ ([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++
            ([(⟨j₁⟩ : HeckeGen n), ⟨i₁⟩] ++
              ((⟨j₁⟩ : HeckeGen n) :: descWord jm j₂))), hp.q - hp.q⁻¹), ([(⟨i₂⟩ : HeckeGen n)] ++ ([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++
            ([(⟨j₁⟩ : HeckeGen n), ⟨i₁⟩] ++ descWord jm j₂)), 1),
         (WStar i i₁ i₂ j₁ j₂, -(hp.q - hp.q⁻¹)), ([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++ ([(⟨j₁⟩ : HeckeGen n), ⟨i₁⟩] ++
            (descWord jm j₂ ++ [(⟨i⟩ : HeckeGen n)])), -1)])
      (TCancel₂ i i₁ i₂ j₁ j₂ jm (hp.q - hp.q⁻¹)) := by
  have hj₁v : j₁.val = i₂.val := congrArg Fin.val hj₁i₂
  have hne21 : (⟨i₂⟩ : HeckeGen n) ≠ ⟨i₁⟩ := heckeGen_ne_of_val_ne (by omega)
  have hneij₁ : (⟨i⟩ : HeckeGen n) ≠ ⟨j₁⟩ := heckeGen_ne_of_val_ne (by omega)
  have hii₁ : descWord i i₁ = [(⟨i⟩ : HeckeGen n), ⟨i₁⟩] := by
    rw [descWord_cons_le (i' := i₁) (i := i) (j := i₁) h₁ (by omega),
      descWord_self]
  have hd2j₁ : descWord i₂ j₁ = [(⟨j₁⟩ : HeckeGen n)] := by
    rw [← hj₁i₂, descWord_self]
  have hd1j₂ : descWord i₁ j₂
      = (⟨i₁⟩ : HeckeGen n) :: ((⟨j₁⟩ : HeckeGen n) :: descWord jm j₂) := by
    rw [descWord_cons_le (i' := i₂) (i := i₁) (j := j₂) h₂ (by omega),
      ← hj₁i₂, descWord_cons_le (i' := jm) (i := j₁) (j := j₂) hjm (by omega)]
  have hF := fRun_gen (i := i) (j₁ := j₁) (jp := i₁) (jpp := i) hn hp
    (by omega) h₁ (hp.q - hp.q⁻¹) hp.h_ne_zero
    ([] : List (Monomial (HeckeGen n) × ℝ))
    [([(⟨i₂⟩ : HeckeGen n)] ++ ([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++
            ([(⟨j₁⟩ : HeckeGen n), ⟨i₁⟩] ++ descWord jm j₂)), (1 : ℝ)), (WStar i i₁ i₂ j₁ j₂, -(hp.q - hp.q⁻¹)), ([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++ ([(⟨j₁⟩ : HeckeGen n), ⟨i₁⟩] ++
            (descWord jm j₂ ++ [(⟨i⟩ : HeckeGen n)])), -1)]
    [(⟨i₂⟩ : HeckeGen n)] ((⟨j₁⟩ : HeckeGen n) :: descWord jm j₂) []
    (by simp)
    (by rw [hii₁]; simp)
    (by
      intro r hr
      simp only [List.nil_append, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hr
      rcases hr with hr | hr | hr <;> subst hr
      -- the plain V word is one letter shorter
      · intro hcon
        have hlen := congrArg List.length hcon
        simp only [List.length_append, List.length_cons,
          List.length_nil] at hlen
        omega
      -- `WStar` shares `σᵢ₋₂ σᵢ₋₁`; it is the third letter that differs
      · rw [WStar, bsWord₂, hd2j₁]
        intro hcon
        simp only [List.cons_append, List.nil_append] at hcon
        have h3 := (List.cons.inj
          (List.cons.inj (List.cons.inj hcon).2).2).1
        exact hneij₁ h3.symm
      · intro hcon; exact hne21 (List.cons.inj hcon).1.symm)
    (by intro u v huv hu; cases u with
        | nil => exact absurd rfl hu
        | cons a t => simp at huv)
    (by intro u v huv hu; cases u with
        | nil => exact absurd rfl hu
        | cons a t => simp at huv)
  rw [TCancel₂, WStar, bsWord₂, hd2j₁, hd1j₂]
  rw [hii₁] at hF
  simp only [List.cons_append, List.nil_append,
    WStar, bsWord₂, hd2j₁, hd1j₂] at hF ⊢
  exact hF

/-- **The `a = 2` closing phase, whole** — `4(a − 1) = 4` steps, `TOpen₂` to the
cancellation. The same three calls as `a ≥ 3` (`fRun`, `closingBs`, `fRun`),
with both F-runs one step because the run is empty. -/
theorem closingPhase₂ (hn : 0 < n) (hp : HeckeParams)
    {i i₁ i₂ j₁ j₂ jm : Fin n}
    (h₁ : i₁.val + 1 = i.val) (h₂ : i₂.val + 1 = i₁.val)
    (hjm : jm.val + 1 = j₁.val) (hj₂ : j₂.val ≤ j₁.val) (hj₁i₂ : j₁ = i₂) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (TOpen₂ i i₁ i₂ j₁ j₂ jm (hp.q - hp.q⁻¹))
      (TCancel₂ i i₁ i₂ j₁ j₂ jm (hp.q - hp.q⁻¹)) :=
  (closingU₂ hn hp h₁ h₂ hjm hj₂ hj₁i₂).trans
    (closingV₂ hn hp h₁ h₂ hjm hj₂ hj₁i₂)

/-- **The whole `a = 2` prefix**, `a² + a + 5 = 11` steps — the same count
formula as `a ≥ 3`, and the same `WStar` cancellation. -/
theorem prefixChain₂ (hn : 0 < n) (hp : HeckeParams)
    {i i₁ i₂ j₁ j₂ jm : Fin n}
    (h₁ : i₁.val + 1 = i.val) (h₂ : i₂.val + 1 = i₁.val)
    (hjm : jm.val + 1 = j₁.val) (hj₂ : j₂.val ≤ j₁.val) (hj₁i₂ : j₁ = i₂) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T0 i i₁ j₁ j₂) (TCancel₂ i i₁ i₂ j₁ j₂ jm (hp.q - hp.q⁻¹)) :=
  (openingPhase₂ hn hp h₁ h₂ hjm hj₂ hj₁i₂).trans
    (closingPhase₂ hn hp h₁ h₂ hjm hj₂ hj₁i₂)

/-- **The `a = 2` cancellation.** Same shape as `TCancel_coeffEq`: the two
`WStar` entries carry `h` and `−h` and are not adjacent, so this is
`ofTerms_cancel_split`. -/
theorem TCancel₂_coeffEq {n : ℕ} (i i₁ i₂ j₁ j₂ jm : Fin n) (h : ℝ) :
    AlgElement.CoeffEq (TCancel₂ i i₁ i₂ j₁ j₂ jm h)
      (AlgElement.ofTerms [([(⟨i₂⟩ : HeckeGen n)] ++ ([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++
            ([(⟨j₁⟩ : HeckeGen n), ⟨i₁⟩] ++ descWord jm j₂)), (1 : ℝ)), ([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++ ([(⟨j₁⟩ : HeckeGen n), ⟨i₁⟩] ++
            (descWord jm j₂ ++ [(⟨i⟩ : HeckeGen n)])), -1)]) := by
  have := ofTerms_cancel_split (WStar i i₁ i₂ j₁ j₂) h
    ([] : List (Monomial (HeckeGen n) × ℝ))
    [([(⟨i₂⟩ : HeckeGen n)] ++ ([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++
            ([(⟨j₁⟩ : HeckeGen n), ⟨i₁⟩] ++ descWord jm j₂)), (1 : ℝ))] [([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++ ([(⟨j₁⟩ : HeckeGen n), ⟨i₁⟩] ++
            (descWord jm j₂ ++ [(⟨i⟩ : HeckeGen n)])), (-1 : ℝ))]
  rw [TCancel₂]
  simpa using this

/-! ##### `a = 1`: two bare quadratic steps, and nothing transfers

At `a = 1` the corner is `j₁ = i₁`, so `descWord i j₁` is two letters and
**both** `V0` and `U0` carry a bare `σᵢ₋₁σᵢ₋₁` from the start. The chain opens
with a quadratic step on each term, where `a ≥ 2` opens with a Bokut–Shiao or a
Yang–Baxter. Measured: six steps, not `a² + a + 5 = 7`, and the cancellation
word is `bsWord₂ i₁ i j₂`, not `WStar`. So unlike `a = 2` this case shares
neither the count formula nor the target; it is built, not transferred.

Every word is written over `D = descWord i₂ j₂`, which is **empty on the
diagonal** `b = 1` (there `j₂ = i₁ > i₂`). Writing them this way makes the
bystander arguments uniform in `b`: the words have lengths `|D| + 2 … |D| + 5`,
and at the three places where two collide they differ in their first letter.

**The order below is not deg-lex's,** which interleaves the lineages and at
`b = 1` takes a U step before the V one. `MultiStepReduction` fixes no order
beyond each step's redex being present, so this runs the U lineage to its end
first — and that is not cosmetic. Under the deg-lex order the U word after its
`bsStep` and the V word after its braid are both `|D| + 4` long *and* agree in
their first three letters, so separating them would need a case split on
whether `D` is empty. Running U first means the V words are only ever compared
against words of a different length. -/

/-- **`V0` at `a = 1`.** Two descending runs collapse: `descWord i j₁` is
`[σᵢ, σᵢ₋₁]`, and the `σᵢ₋₁` the S-polynomial inserts lands against the second
of them — that adjacency is the quadratic redex. -/
theorem V0_eq₁ {n : ℕ} {i i₁ i₂ j₁ j₂ : Fin n}
    (h₁ : i₁.val + 1 = i.val) (h₂ : i₂.val + 1 = i₁.val)
    (hj₂ : j₂.val ≤ j₁.val) (hj₁i₁ : j₁ = i₁) :
    V0 i i₁ j₁ j₂ = [(⟨i⟩ : HeckeGen n)] ++ ([(⟨i₁⟩ : HeckeGen n), ⟨i₁⟩] ++ ((⟨i⟩ : HeckeGen n) :: ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₂))) := by
  -- `subst` rewrites i₁ -> j₁ (that direction), uniformly on both sides;
  -- `rw [← hj₁i₁]` would hit the RHS's own `⟨i₁⟩`s and leave one behind
  subst hj₁i₁
  rw [V0,
    descWord_cons_le (i' := j₁) (i := i) (j := j₁) h₁ (by omega),
    descWord_self,
    descWord_cons_le (i' := j₁) (i := i) (j := j₂) h₁ (by omega),
    descWord_cons_le (i' := i₂) (i := j₁) (j := j₂) h₂ (by omega)]
  simp only [List.cons_append, List.nil_append]

/-- **`U0` at `a = 1`.** The same collapse on the other term: `descWord i₁ j₂`
opens `σᵢ₋₁`, and it meets the `σᵢ₋₁` ending `descWord i j₁`. -/
theorem U0_eq₁ {n : ℕ} {i i₁ i₂ j₁ j₂ : Fin n}
    (h₁ : i₁.val + 1 = i.val) (h₂ : i₂.val + 1 = i₁.val)
    (hj₂ : j₂.val ≤ j₁.val) (hj₁i₁ : j₁ = i₁) :
    U0 i i₁ j₁ j₂ = [(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++ ([(⟨i₁⟩ : HeckeGen n), ⟨i₁⟩] ++ (descWord i₂ j₂ ++ [(⟨i⟩ : HeckeGen n)])) := by
  subst hj₁i₁
  rw [U0,
    descWord_cons_le (i' := j₁) (i := i) (j := j₁) h₁ (by omega),
    descWord_self,
    descWord_cons_le (i' := i₂) (i := j₁) (j := j₂) h₂ (by omega)]
  simp only [List.cons_append, List.nil_append]

/-- The `a = 1` chain at its first cancellation: `bsWord₂ i₁ i j₂` twice, with
`h²` and `−h²`, separated by the two plain V words. -/
noncomputable def TCancel₁ (i i₁ i₂ j₂ : Fin n) (h : ℝ) :
    AlgElement (HeckeGen n) ℝ :=
  AlgElement.ofTerms
    [([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++ ([(⟨i₁⟩ : HeckeGen n)] ++ descWord i₂ j₂), h * h), ([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++ descWord i₂ j₂, h), ([(⟨i⟩ : HeckeGen n)] ++ ((⟨i⟩ : HeckeGen n) :: ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₂)), 1),
     ([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++ ([(⟨i₁⟩ : HeckeGen n)] ++ descWord i₂ j₂), -(h * h)), ((⟨i⟩ : HeckeGen n) :: ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₂), -h), ([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++ (descWord i₂ j₂ ++ [(⟨i⟩ : HeckeGen n)]), -1)]

/-- **The whole `a = 1` prefix**, six steps: a quadratic step on each term,
then the U lineage's `bsStep` and its second quadratic step, then the V
lineage's braid step and its second quadratic step. The two `h²`-weighted
copies of `bsWord₂ i₁ i j₂` are what cancel.

The V lineage's braid step is `bsStep` at `j = i₁` — the degenerate
Bokut–Shiao rule that shares a leading word with Yang–Baxter — and on the
diagonal `b = 1` so is the U lineage's. The engine's trace names both `Y`. -/
theorem prefixChain₁ (hn : 0 < n) (hp : HeckeParams)
    {i i₁ i₂ j₁ j₂ : Fin n}
    (h₁ : i₁.val + 1 = i.val) (h₂ : i₂.val + 1 = i₁.val)
    (hj₂ : j₂.val ≤ j₁.val) (hj₁i₁ : j₁ = i₁) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T0 i i₁ j₁ j₂) (TCancel₁ i i₁ i₂ j₂ (hp.q - hp.q⁻¹)) := by
  have hj₁v : j₁.val = i₁.val := congrArg Fin.val hj₁i₁
  have hne1i : (⟨i₁⟩ : HeckeGen n) ≠ ⟨i⟩ := heckeGen_ne_of_val_ne (by omega)
  have hlen : ∀ u v : Monomial (HeckeGen n), u.length ≠ v.length → u ≠ v :=
    fun _ _ hL hc => hL (congrArg List.length hc)
  -- the two runs the Bokut-Shiao steps ask for
  have hdij₂ : descWord i j₂ = (⟨i⟩ : HeckeGen n) :: ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₂) := by
    rw [descWord_cons_le (i' := i₁) (i := i) (j := j₂) h₁ (by omega),
      descWord_cons_le (i' := i₂) (i := i₁) (j := j₂) h₂ (by omega)]
  have hdii₁ : descWord i i₁ = [(⟨i⟩ : HeckeGen n), ⟨i₁⟩] := by
    rw [descWord_cons_le (i' := i₁) (i := i) (j := i₁) h₁ (by omega),
      descWord_self]
  have hd1j₂ : descWord i₁ j₂ = (⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₂ :=
    descWord_cons_le (i' := i₂) (i := i₁) (j := j₂) h₂ (by omega)
  -- 1. the quadratic redex inside `V0`
  have s1 := quadStep hn hp i₁ [] [([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++ ([(⟨i₁⟩ : HeckeGen n), ⟨i₁⟩] ++ (descWord i₂ j₂ ++ [(⟨i⟩ : HeckeGen n)])), (-1 : ℝ))]
    [(⟨i⟩ : HeckeGen n)] ((⟨i⟩ : HeckeGen n) :: ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₂)) ([(⟨i⟩ : HeckeGen n)] ++ ([(⟨i₁⟩ : HeckeGen n), ⟨i₁⟩] ++ ((⟨i⟩ : HeckeGen n) :: ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₂)))) 1 one_ne_zero rfl
    (fun w hw => by
      simp only [List.nil_append, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hw
      subst hw
      simp only [List.cons_append, List.nil_append]
      intro hcon
      exact hne1i (List.cons.inj hcon).1)
  -- 2. the same redex inside `U0`
  have s2 := quadStep hn hp i₁
    [([(⟨i⟩ : HeckeGen n)] ++ ([(⟨i₁⟩ : HeckeGen n)] ++ ((⟨i⟩ : HeckeGen n) :: ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₂))), 1 * (hp.q - hp.q⁻¹)), ([(⟨i⟩ : HeckeGen n)] ++ ((⟨i⟩ : HeckeGen n) :: ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₂)), 1)] []
    [(⟨i₁⟩ : HeckeGen n), ⟨i⟩] (descWord i₂ j₂ ++ [(⟨i⟩ : HeckeGen n)]) ([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++ ([(⟨i₁⟩ : HeckeGen n), ⟨i₁⟩] ++ (descWord i₂ j₂ ++ [(⟨i⟩ : HeckeGen n)]))) (-1) (by norm_num) rfl
    (fun w hw => by
      simp only [List.append_nil, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hw
      rcases hw with hw | hw <;> subst hw <;>
        exact hlen _ _ (by simp only [List.length_append, List.length_cons, List.length_nil]; omega))
  -- 3. the U lineage's Bokut-Shiao step, at the general bottom `j₂`
  have s3 := bsStep (i' := i₁) (i := i) (j := j₂) hn hp h₁ (by omega)
    [([(⟨i⟩ : HeckeGen n)] ++ ([(⟨i₁⟩ : HeckeGen n)] ++ ((⟨i⟩ : HeckeGen n) :: ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₂))), 1 * (hp.q - hp.q⁻¹)), ([(⟨i⟩ : HeckeGen n)] ++ ((⟨i⟩ : HeckeGen n) :: ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₂)), 1)] [([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++ (descWord i₂ j₂ ++ [(⟨i⟩ : HeckeGen n)]), (-1 : ℝ))]
    [(⟨i₁⟩ : HeckeGen n)] [] ([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++ ([(⟨i₁⟩ : HeckeGen n)] ++ (descWord i₂ j₂ ++ [(⟨i⟩ : HeckeGen n)]))) ([(⟨i₁⟩ : HeckeGen n)] ++ ([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++ ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₂))) (-1 * (hp.q - hp.q⁻¹)) (mul_ne_zero (by norm_num) hp.h_ne_zero)
    (by rw [bsWord₁, hdij₂]; simp only [List.cons_append, List.nil_append,
      List.append_nil])
    (by rw [bsWord₂, hd1j₂]; simp only [List.cons_append, List.nil_append,
      List.append_nil])
    (fun w hw => by
      simp only [List.map_cons, List.map_nil, List.cons_append,
        List.nil_append, List.mem_cons, List.not_mem_nil, or_false] at hw
      rcases hw with hw | hw | hw <;> subst hw
      · simp only [List.cons_append, List.nil_append]
        intro hcon
        exact hne1i (List.cons.inj hcon).1.symm
      · exact hlen _ _ (by simp only [List.length_append, List.length_cons, List.length_nil]; omega)
      · exact hlen _ _ (by simp only [List.length_append, List.length_cons, List.length_nil]; omega))
  -- 4. its second quadratic step, which lands on the cancellation word
  have s4 := quadStep hn hp i₁
    [([(⟨i⟩ : HeckeGen n)] ++ ([(⟨i₁⟩ : HeckeGen n)] ++ ((⟨i⟩ : HeckeGen n) :: ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₂))), 1 * (hp.q - hp.q⁻¹)), ([(⟨i⟩ : HeckeGen n)] ++ ((⟨i⟩ : HeckeGen n) :: ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₂)), 1)] [([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++ (descWord i₂ j₂ ++ [(⟨i⟩ : HeckeGen n)]), (-1 : ℝ))]
    [] ((⟨i⟩ : HeckeGen n) :: ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₂)) ([(⟨i₁⟩ : HeckeGen n)] ++ ([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++ ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₂))) (-1 * (hp.q - hp.q⁻¹)) (mul_ne_zero (by norm_num) hp.h_ne_zero)
    (by simp only [List.cons_append, List.nil_append])
    (fun w hw => by
      simp only [List.map_cons, List.map_nil, List.cons_append,
        List.nil_append, List.mem_cons, List.not_mem_nil, or_false] at hw
      rcases hw with hw | hw | hw <;> subst hw
      · simp only [List.cons_append, List.nil_append]
        intro hcon
        exact hne1i (List.cons.inj hcon).1.symm
      · exact hlen _ _ (by simp only [List.length_append, List.length_cons, List.length_nil]; omega)
      · exact hlen _ _ (by simp only [List.length_append, List.length_cons, List.length_nil]; omega))
  -- 5. the V lineage's braid step -- `bsStep` at the bottom `i₁`, where the
  --    Bokut-Shiao rule degenerates into Yang-Baxter
  have s5 := bsStep (i' := i₁) (i := i) (j := i₁) hn hp h₁ (le_refl _)
    [] [([(⟨i⟩ : HeckeGen n)] ++ ((⟨i⟩ : HeckeGen n) :: ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₂)), (1 : ℝ)), ([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++ ([(⟨i₁⟩ : HeckeGen n)] ++ descWord i₂ j₂), -1 * (hp.q - hp.q⁻¹) * (hp.q - hp.q⁻¹)),
        ((⟨i⟩ : HeckeGen n) :: ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₂), -1 * (hp.q - hp.q⁻¹)), ([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++ (descWord i₂ j₂ ++ [(⟨i⟩ : HeckeGen n)]), -1)]
    [] ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₂) ([(⟨i⟩ : HeckeGen n)] ++ ([(⟨i₁⟩ : HeckeGen n)] ++ ((⟨i⟩ : HeckeGen n) :: ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₂)))) ([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++ ([(⟨i₁⟩ : HeckeGen n), ⟨i₁⟩] ++ descWord i₂ j₂)) (1 * (hp.q - hp.q⁻¹)) (mul_ne_zero (by norm_num) hp.h_ne_zero)
    (by rw [bsWord₁, hdii₁]; simp only [List.cons_append, List.nil_append])
    (by rw [bsWord₂, descWord_self]; simp only [List.cons_append,
      List.nil_append])
    (fun w hw => by
      simp only [List.nil_append, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hw
      rcases hw with hw | hw | hw | hw <;> subst hw <;>
        exact hlen _ _ (by simp only [List.length_append, List.length_cons, List.length_nil]; omega))
  -- 6. its second quadratic step, landing on the same word as step 4
  have s6 := quadStep hn hp i₁
    [] [([(⟨i⟩ : HeckeGen n)] ++ ((⟨i⟩ : HeckeGen n) :: ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₂)), (1 : ℝ)), ([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++ ([(⟨i₁⟩ : HeckeGen n)] ++ descWord i₂ j₂), -1 * (hp.q - hp.q⁻¹) * (hp.q - hp.q⁻¹)),
        ((⟨i⟩ : HeckeGen n) :: ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₂), -1 * (hp.q - hp.q⁻¹)), ([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++ (descWord i₂ j₂ ++ [(⟨i⟩ : HeckeGen n)]), -1)]
    [(⟨i₁⟩ : HeckeGen n), ⟨i⟩] (descWord i₂ j₂) ([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++ ([(⟨i₁⟩ : HeckeGen n), ⟨i₁⟩] ++ descWord i₂ j₂)) (1 * (hp.q - hp.q⁻¹)) (mul_ne_zero (by norm_num) hp.h_ne_zero) rfl
    (fun w hw => by
      simp only [List.nil_append, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hw
      rcases hw with hw | hw | hw | hw <;> subst hw <;>
        exact hlen _ _ (by simp only [List.length_append, List.length_cons, List.length_nil]; omega))
  rw [T0, V0_eq₁ h₁ h₂ hj₂ hj₁i₁, U0_eq₁ h₁ h₂ hj₂ hj₁i₁, TCancel₁]
  simp only [List.cons_append, List.nil_append, one_mul,
    neg_mul] at s1 s2 s3 s4 s5 s6 ⊢
  exact ((((((MultiStepReduction.refl _).step s1).step s2).step s3).step
    s4).step s5).step s6

/-- **The `a = 1` cancellation.** Same shape as `TCancel_coeffEq` and
`TCancel₂_coeffEq`: the two `bsWord₂ i₁ i j₂` entries carry `h²` and `−h²` and
are not adjacent, so this is `ofTerms_cancel_split`. What survives is the two
plain V words and the two plain U words. -/
theorem TCancel₁_coeffEq {n : ℕ} (i i₁ i₂ j₂ : Fin n) (h : ℝ) :
    AlgElement.CoeffEq (TCancel₁ i i₁ i₂ j₂ h)
      (AlgElement.ofTerms
        [([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++ descWord i₂ j₂, h),
         ([(⟨i⟩ : HeckeGen n)] ++
            ((⟨i⟩ : HeckeGen n) :: ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₂)),
            (1 : ℝ)),
         ((⟨i⟩ : HeckeGen n) ::
            ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₂), -h),
         ([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++
            (descWord i₂ j₂ ++ [(⟨i⟩ : HeckeGen n)]), -1)]) := by
  have := ofTerms_cancel_split
    ([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++ ([(⟨i₁⟩ : HeckeGen n)] ++ descWord i₂ j₂))
    (h * h) ([] : List (Monomial (HeckeGen n) × ℝ))
    [([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++ descWord i₂ j₂, h),
     ([(⟨i⟩ : HeckeGen n)] ++
        ((⟨i⟩ : HeckeGen n) :: ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₂)),
        (1 : ℝ))]
    [((⟨i⟩ : HeckeGen n) ::
        ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₂), -h),
     ([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++
        (descWord i₂ j₂ ++ [(⟨i⟩ : HeckeGen n)]), -1)]
  rw [TCancel₁]
  simpa using this

theorem uHead (hn : 0 < n) (hp : HeckeParams) {i i₁ i₂ j₁ j₂ : Fin n}
    (h₁ : i₁.val + 1 = i.val) (h₂ : i₂.val + 1 = i₁.val)
    (hj₁ : j₁.val ≤ i₂.val) (hj₂ : j₂.val ≤ i₂.val) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms [(V2 i i₂ j₁ j₂, (1 : ℝ)), (U0 i i₁ j₁ j₂, -1)])
      (AlgElement.ofTerms [(V2 i i₂ j₁ j₂, (1 : ℝ)), (U0' i i₁ i₂ j₁ j₂, -1)]) := by
  have h := uLoop (i := i) (i₁ := i₁) (i₂ := i₂) (j₁ := j₁) (j₂ := j₂)
    (jpp := i₂) (jppp := i₁) hn hp h₁ h₂ h₂ (by omega) (by omega) (le_refl _)
  simpa [U0L, U0', descWord_self] using h

/-! ### Joining the prefix to the tail

`prefixChain` lands on `TCancel`; `tailChain` and `tailChainFromTwo` start from a
**two-term** element. What sits between is `TCancel_coeffEq` — a `CoeffEq`, not an
equality — because `TCancel` still carries the two cancelling `WStar` entries.

`MultiStepReduction.refl` is a syntactic constructor, so a coefficientwise-equal
source cannot simply be substituted; `MultiStepReduction.congr_source` is the way
through and its conclusion is a **disjunction**. Both disjuncts deliver the same
thing here, which is why the join costs nothing beyond naming them. -/

/-- The two words `TCancel_coeffEq` leaves — `TCancel` with its cancelling
`WStar` pair removed. -/
def tailPair (i i₁ i₂ j₁ j₂ jm jp jpp jppp : Fin n) (c : ℝ) :
    List (Monomial (HeckeGen n) × ℝ) :=
  [(trioLeft i i₂ i₁ jpp jppp ++ ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩] ++
      ([(⟨j₁⟩ : HeckeGen n), ⟨jp⟩] ++ descWord jm j₂)), c),
   (trioLeft i i₁ i₂ jpp jppp ++ ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩] ++
      ([(⟨j₁⟩ : HeckeGen n), ⟨jp⟩] ++
        (descWord jm j₂ ++ [(⟨i⟩ : HeckeGen n)]))), -c)]

/-- The word both tail lineages meet at. -/
def tailMeet (i i₁ i₂ j₂ jp jpp jppp : Fin n) : Monomial (HeckeGen n) :=
  (⟨i₂⟩ : HeckeGen n) :: (descWord i₁ jpp ++ (descWord jp j₂ ++
    (descWord i jppp ++ descWord jpp jp)))

/-- **`tailPair` is `tailChain`'s source**, off the diagonal.

One `descWord_cons_le` does it, and it is applied to **both** entries at once
rather than to the second alone: `trioLeft i i₁ i₂` opens `σᵢ₋₁` where
`tailChain`'s second term opens `descWord i₁ jpp`, and peeling that everywhere
puts the two in the same shape without disturbing the first entry. -/
theorem tailPair_eq_tailChain_source {i i₁ i₂ j₁ j₂ jm jp jpp jppp : Fin n}
    (h₂ : i₂.val + 1 = i₁.val) (hjppid : jpp.val ≤ i₁.val) (c : ℝ) :
    tailPair i i₁ i₂ j₁ j₂ jm jp jpp jppp c
      = [((⟨i₂⟩ : HeckeGen n) :: (descWord i₁ jpp ++ (descWord i jppp ++
            ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩, ⟨j₁⟩] ++
              ((⟨jp⟩ : HeckeGen n) :: descWord jm j₂)))), c),
         (descWord i₁ jpp ++ (descWord i jppp ++
            ([(⟨jp⟩ : HeckeGen n), ⟨jpp⟩, ⟨j₁⟩] ++
              ((⟨jp⟩ : HeckeGen n) ::
                (descWord jm j₂ ++ [(⟨i⟩ : HeckeGen n)])))), -c)] := by
  rw [tailPair, trioLeft, trioLeft,
    descWord_cons_le (i' := i₂) (i := i₁) (j := jpp) h₂ hjppid]
  simp only [List.cons_append, List.nil_append, List.append_assoc]

/-- **`tailPair` is `tailChainFromTwo`'s source on the diagonal.**

At `j₂ = j₁` the two sources coincide, and only there: `descWord jm j₂` is
**empty** (`jm < j₁ = j₂`) while `descWord j₁ j₂` is the single letter `σ_j₁`, so
`tailChainFromTwo`'s trailing `σ_jp` — which sits *after* its `descWord j₁ j₂`
rather than before — lands in the same place as `tailPair`'s. Off the diagonal
the two words genuinely differ, which is why neither tail statement subsumes the
other. -/
theorem tailPair_eq_fromTwo_source {i i₁ i₂ j₁ j₂ jm jp jpp jppp : Fin n}
    (h₂ : i₂.val + 1 = i₁.val) (hjppid : jpp.val ≤ i₁.val)
    (hjm : jm.val + 1 = j₁.val) (hdiag : j₂ = j₁) (c : ℝ) :
    tailPair i i₁ i₂ j₁ j₂ jm jp jpp jppp c
      = [((⟨i₂⟩ : HeckeGen n) :: (descWord i₁ jpp ++ (descWord i jppp ++
            ([(⟨jp⟩ : HeckeGen n)] ++ ((⟨jpp⟩ : HeckeGen n) ::
              (descWord j₁ j₂ ++ [(⟨jp⟩ : HeckeGen n)]))))), c),
         (descWord i₁ jpp ++ (descWord i jppp ++
            ([(⟨jp⟩ : HeckeGen n)] ++ ((⟨jpp⟩ : HeckeGen n) ::
              (descWord j₁ j₂ ++ ([(⟨jp⟩ : HeckeGen n)] ++
                [(⟨i⟩ : HeckeGen n)]))))), -c)] := by
  subst hdiag
  have hempty : descWord jm j₂ = [] := descWord_of_lt (by omega)
  have hself : descWord j₂ j₂ = [(⟨j₂⟩ : HeckeGen n)] := descWord_self j₂
  rw [tailPair, trioLeft, trioLeft, hempty, hself,
    descWord_cons_le (i' := i₂) (i := i₁) (j := jpp) h₂ hjppid]
  simp only [List.cons_append, List.nil_append, List.append_assoc,
    List.append_nil]

/-- **The tail, for every `b`** — `tailPair` to the sign-pair at `tailMeet`.

The case split is on the diagonal, not on `a`: `tailChain` runs off it and
`tailChainFromTwo` on it. Their **targets** are literally the same expression, so
only the sources need reconciling, and the two lemmas above do that. -/
theorem tailFromCancel (hn : 0 < n) (hp : HeckeParams)
    {i i₁ i₂ j₁ j₂ jm jp jpp jppp : Fin n}
    (h₁ : i₁.val + 1 = i.val) (h₂ : i₂.val + 1 = i₁.val)
    (hjm : jm.val + 1 = j₁.val) (hjp : j₁.val + 1 = jp.val)
    (hjpp : jp.val + 1 = jpp.val) (hjppp : jpp.val + 1 = jppp.val)
    (hj₂ : j₂.val ≤ j₁.val) (hjppid : jpp.val ≤ i₁.val)
    (c : ℝ) (hc : c ≠ 0) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms (tailPair i i₁ i₂ j₁ j₂ jm jp jpp jppp c))
      (AlgElement.ofTerms
        [(tailMeet i i₁ i₂ j₂ jp jpp jppp, c),
         (tailMeet i i₁ i₂ j₂ jp jpp jppp, -c)]) := by
  rw [tailMeet]
  rcases le_or_gt j₂.val jm.val with hoff | hon
  · rw [tailPair_eq_tailChain_source h₂ hjppid c]
    exact tailChain (id := i₁) (idd := i₂) hn hp h₁ h₂ hjm hjp hjpp hjppp
      hoff hjppid c hc
  · have hdiag : j₂ = j₁ := Fin.ext (by omega)
    rw [tailPair_eq_fromTwo_source h₂ hjppid hjm hdiag c]
    exact tailChainFromTwo (id := i₁) (idd := i₂) hn hp h₁ h₂ hjp hjpp hjppp
      hj₂ hjppid c hc

/-- **The `a ≤ b` S-polynomial resolves, for every `a ≥ 3`.**

`prefixChain` reaches `TCancel`, `TCancel_coeffEq` drops its cancelling `WStar`
pair, `tailFromCancel` runs the tail to a sign-pair, and that pair is zero.

The `CoeffEq` in the middle is why this needs `congr_source` rather than a
`trans`: `TCancel` and `tailPair` are the same element but not the same
*representation*, and `MultiStepReduction` is stated on representations. The
disjunction `congr_source` returns costs nothing — in the left branch the chain
runs on from `TCancel`, in the right branch `TCancel` was already the endpoint,
and either way the element is coefficientwise zero.

`a = 3` is included: `prefixChain₃` lands on the same `TCancel`, so
`sPolyResolves_le₃` differs only in which prefix it composes. -/
theorem sPoly_le_resolves (hn : 0 < n) (hp : HeckeParams)
    {i i₁ i₂ j₁ j₂ jm jp jpp jppp : Fin n}
    (h₁ : i₁.val + 1 = i.val) (h₂ : i₂.val + 1 = i₁.val)
    (hjm : jm.val + 1 = j₁.val) (hjp : j₁.val + 1 = jp.val)
    (hjpp : jp.val + 1 = jpp.val) (hjppp : jpp.val + 1 = jppp.val)
    (hj₂ : j₂.val ≤ j₁.val) (htop : jppp.val ≤ i₁.val) :
    ∃ E : AlgElement (HeckeGen n) ℝ,
      MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
        (T0 i i₁ j₁ j₂) E
      ∧ AlgElement.CoeffEq E
          (AlgElement.ofTerms ([] : List (Monomial (HeckeGen n) × ℝ))) := by
  have hpre := prefixChain hn hp h₁ h₂ hjm hjp hjpp hjppp hj₂ htop
  have hce := TCancel_coeffEq (n := n) i i₁ i₂ j₁ j₂ jm jp jpp jppp
    (hp.q - hp.q⁻¹)
  have htail := tailFromCancel hn hp h₁ h₂ hjm hjp hjpp hjppp hj₂ (by omega)
    (1 : ℝ) one_ne_zero
  have hzero : AlgElement.CoeffEq
      (AlgElement.ofTerms
        [(tailMeet i i₁ i₂ j₂ jp jpp jppp, (1 : ℝ)),
         (tailMeet i i₁ i₂ j₂ jp jpp jppp, -1)])
      (AlgElement.ofTerms ([] : List (Monomial (HeckeGen n) × ℝ))) := by
    have h := ofTerms_cancel_pair (tailMeet i i₁ i₂ j₂ jp jpp jppp) (1 : ℝ) [] []
    simpa using h
  -- `tailPair` at `c = 1` is exactly what `TCancel_coeffEq` leaves
  have hce' : AlgElement.CoeffEq
      (TCancel i i₁ i₂ j₁ j₂ jm jp jpp jppp (hp.q - hp.q⁻¹))
      (AlgElement.ofTerms (tailPair i i₁ i₂ j₁ j₂ jm jp jpp jppp 1)) := by
    rw [tailPair]
    simpa using hce
  rcases htail.congr_source hce' with hrun | hstop
  · exact ⟨_, hpre.trans hrun, hzero⟩
  · exact ⟨_, hpre, fun m => (hstop m).trans (hzero m)⟩

/-- **The same, at `a = 3`** — `prefixChain₃` lands on the same `TCancel`, so the
tail and the join are unchanged and only the prefix differs. -/
theorem sPoly_le_resolves₃ (hn : 0 < n) (hp : HeckeParams)
    {i i₁ i₂ j₁ j₂ jm jp jpp jppp : Fin n}
    (h₁ : i₁.val + 1 = i.val) (h₂ : i₂.val + 1 = i₁.val)
    (hjm : jm.val + 1 = j₁.val) (hjp : j₁.val + 1 = jp.val)
    (hjpp : jp.val + 1 = jpp.val) (hjppp : jpp.val + 1 = jppp.val)
    (hj₂ : j₂.val ≤ j₁.val) (hjppi : jpp = i₁) :
    ∃ E : AlgElement (HeckeGen n) ℝ,
      MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
        (T0 i i₁ j₁ j₂) E
      ∧ AlgElement.CoeffEq E
          (AlgElement.ofTerms ([] : List (Monomial (HeckeGen n) × ℝ))) := by
  have hpre := prefixChain₃ hn hp h₁ h₂ hjm hjp hjpp hjppp hj₂ hjppi
  have hce := TCancel_coeffEq (n := n) i i₁ i₂ j₁ j₂ jm jp jpp jppp
    (hp.q - hp.q⁻¹)
  have htail := tailFromCancel hn hp h₁ h₂ hjm hjp hjpp hjppp hj₂
    (le_of_eq (congrArg Fin.val hjppi)) (1 : ℝ) one_ne_zero
  have hzero : AlgElement.CoeffEq
      (AlgElement.ofTerms
        [(tailMeet i i₁ i₂ j₂ jp jpp jppp, (1 : ℝ)),
         (tailMeet i i₁ i₂ j₂ jp jpp jppp, -1)])
      (AlgElement.ofTerms ([] : List (Monomial (HeckeGen n) × ℝ))) := by
    have h := ofTerms_cancel_pair (tailMeet i i₁ i₂ j₂ jp jpp jppp) (1 : ℝ) [] []
    simpa using h
  have hce' : AlgElement.CoeffEq
      (TCancel i i₁ i₂ j₁ j₂ jm jp jpp jppp (hp.q - hp.q⁻¹))
      (AlgElement.ofTerms (tailPair i i₁ i₂ j₁ j₂ jm jp jpp jppp 1)) := by
    rw [tailPair]
    simpa using hce
  rcases htail.congr_source hce' with hrun | hstop
  · exact ⟨_, hpre.trans hrun, hzero⟩
  · exact ⟨_, hpre, fun m => (hstop m).trans (hzero m)⟩

/-! ### The `a = 2` tail

`TCancel₂_coeffEq` leaves a two-term pair, and it is **not** `tailPair`'s: its
first word matches, its second does not. `tailPair`'s second carries a leading
`σᵢ₋₁` coming from the peel `descWord i₁ jpp = σᵢ₋₁ :: descWord i₂ jpp`, which
needs `jpp ≤ i₁` — and at `a = 2`, `jpp = i`. The same bound is `hjppid` in both
general tail statements, so neither applies here and this case needs its own.

`hecke_a2_tail_schedule.py` measures it: `4m + 4` steps for
`m = |descWord jm j₂|`, split `2m + 1` on the first term and `2m + 3` on the
second. Both lineages are the *same* two rightward transports — `σᵢ₋₁` past the
run, then `σᵢ` past it — separated by one far-commutation `σᵢ σᵢ₋₂ → σᵢ₋₂ σᵢ`;
the second term then closes with two Bokut–Shiao steps.

**No new machinery.** The engine's trace names both closers `Y`, and both are
`B(x, x+1, x)` — the coincidence already measured 16/16 for the `a > b` corner,
where the Bokut–Shiao rule and Yang–Baxter share a leading word and differ by a
sign that `apply` divides out. So `bsStep` covers them. -/

/-- The word the two `a = 2` tail lineages meet at. -/
def tailMeet₂ (i i₁ i₂ j₂ : Fin n) : Monomial (HeckeGen n) :=
  bsWord₂ i₂ i₁ j₂ ++ [(⟨i⟩ : HeckeGen n), ⟨i₁⟩]

/-- The two words `TCancel₂_coeffEq` leaves. -/
def tailPair₂ (i i₁ i₂ j₁ j₂ jm : Fin n) : List (Monomial (HeckeGen n) × ℝ) :=
  [([(⟨i₂⟩ : HeckeGen n)] ++ ([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++
      ([(⟨j₁⟩ : HeckeGen n), ⟨i₁⟩] ++ descWord jm j₂)), (1 : ℝ)),
   ([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++ ([(⟨j₁⟩ : HeckeGen n), ⟨i₁⟩] ++
      (descWord jm j₂ ++ [(⟨i⟩ : HeckeGen n)])), -1)]

-- One uniform simp set discharges every word identity below; which of its
-- rewrites fire varies by call site, so the unused-argument linter is off for
-- the declaration rather than the set being split per call.
set_option linter.unusedSimpArgs false in
/-- **The `a = 2` tail** — `tailPair₂` to a sign-pair at `tailMeet₂`.

Every collision hypothesis is a **head**: the first lineage's words open `σᵢ₋₂`
throughout and the second's open `σᵢ₋₁`, and the word the first parks on opens
`σᵢ₋₂`. No length or letter-position argument is needed, unlike the `a ≥ 3`
prefix, whose three bystanders needed three different separation shapes. -/
theorem tailFromCancel₂ (hn : 0 < n) (hp : HeckeParams)
    {i i₁ i₂ j₁ j₂ jm : Fin n}
    (h₁ : i₁.val + 1 = i.val) (h₂ : i₂.val + 1 = i₁.val)
    (hjm : jm.val + 1 = j₁.val) (hj₂ : j₂.val ≤ j₁.val) (hj₁i₂ : j₁ = i₂) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms (tailPair₂ i i₁ i₂ j₁ j₂ jm))
      (AlgElement.ofTerms
        [(tailMeet₂ i i₁ i₂ j₂, (1 : ℝ)), (tailMeet₂ i i₁ i₂ j₂, -1)]) := by
  subst hj₁i₂
  have hne21 : (⟨j₁⟩ : HeckeGen n) ≠ ⟨i₁⟩ := heckeGen_ne_of_val_ne (by omega)
  have hne2i : (⟨j₁⟩ : HeckeGen n) ≠ ⟨i⟩ := heckeGen_ne_of_val_ne (by omega)
  have hne1i : (⟨i₁⟩ : HeckeGen n) ≠ ⟨i⟩ := heckeGen_ne_of_val_ne (by omega)
  -- every letter of the run sits at least two below `σᵢ₋₁`, hence below `σᵢ`
  have hrun : ∀ y ∈ descWord jm j₂, y.index.val + 1 < i₁.val := fun y hy => by
    have := descWord_index_le hy; omega
  have hrunI : ∀ y ∈ descWord jm j₂, y.index.val + 1 < i.val := fun y hy => by
    have := descWord_index_le hy; omega
  -- the two peels the meeting needs
  have hd2 : descWord j₁ j₂ = (⟨j₁⟩ : HeckeGen n) :: descWord jm j₂ :=
    descWord_cons_le (i' := jm) (i := j₁) (j := j₂) hjm hj₂
  have hd1 : descWord i₁ j₂
      = (⟨i₁⟩ : HeckeGen n) :: ((⟨j₁⟩ : HeckeGen n) :: descWord jm j₂) := by
    rw [descWord_cons_le (i' := j₁) (i := i₁) (j := j₂) h₂ (by omega), hd2]
  have hii1 : descWord i i₁ = [(⟨i⟩ : HeckeGen n), ⟨i₁⟩] := by
    rw [descWord_cons_le (i' := i₁) (i := i) (j := i₁) h₁ (by omega),
      descWord_self]
  -- ============ the first term: transport, far-commute, transport ============
  have hP2ne : ∀ q ∈ (([] : List (Monomial (HeckeGen n) × ℝ)) ++
      [([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++ ([(⟨j₁⟩ : HeckeGen n), ⟨i₁⟩] ++
        (descWord jm j₂ ++ [(⟨i⟩ : HeckeGen n)])), (-1 : ℝ))]).map Prod.fst,
      ∀ X : Monomial (HeckeGen n), q ≠ (⟨j₁⟩ : HeckeGen n) :: X := by
    intro q hq X
    simp only [List.nil_append, List.map_cons, List.map_nil, List.mem_cons,
      List.not_mem_nil, or_false] at hq
    subst hq
    simp only [List.cons_append, List.nil_append]
    intro hcon
    exact hne21 (List.cons.inj hcon).1.symm
  have t1 := farComm_transport_right_sources hn hp i₁ (1 : ℝ) one_ne_zero []
    [([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++ ([(⟨j₁⟩ : HeckeGen n), ⟨i₁⟩] ++
      (descWord jm j₂ ++ [(⟨i⟩ : HeckeGen n)])), (-1 : ℝ))]
    (descWord jm j₂)
    [(⟨j₁⟩ : HeckeGen n), ⟨i₁⟩, ⟨i⟩, ⟨j₁⟩] []
    hrun
    (fun _ _ _ _ q hq => by
      simp only [List.cons_append, List.nil_append]
      exact hP2ne q hq _)
  have t2 := monicStep hn hp (farCommRelation i j₁)
    (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel j₁ i)
    (farCommRelation_lm i j₁ (by omega))
    (by simp [hne2i]) []
    [([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++ ([(⟨j₁⟩ : HeckeGen n), ⟨i₁⟩] ++
      (descWord jm j₂ ++ [(⟨i⟩ : HeckeGen n)])), (-1 : ℝ))]
    [(⟨j₁⟩ : HeckeGen n), ⟨i₁⟩] (descWord jm j₂ ++ [(⟨i₁⟩ : HeckeGen n)])
    ([(⟨j₁⟩ : HeckeGen n), ⟨i₁⟩, ⟨i⟩, ⟨j₁⟩] ++
      (descWord jm j₂ ++ [(⟨i₁⟩ : HeckeGen n)]))
    ([(⟨j₁⟩ : HeckeGen n), ⟨i₁⟩, ⟨j₁⟩, ⟨i⟩] ++
      (descWord jm j₂ ++ [(⟨i₁⟩ : HeckeGen n)]))
    (1 : ℝ) one_ne_zero
    (by simp only [List.cons_append, List.nil_append, List.append_assoc])
    (by simp only [List.cons_append, List.nil_append, List.append_assoc])
    (fun q hq => by
      simp only [List.cons_append, List.nil_append]
      exact hP2ne q hq _)
  have t3 := farComm_transport_right_sources hn hp i (1 : ℝ) one_ne_zero []
    [([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++ ([(⟨j₁⟩ : HeckeGen n), ⟨i₁⟩] ++
      (descWord jm j₂ ++ [(⟨i⟩ : HeckeGen n)])), (-1 : ℝ))]
    (descWord jm j₂)
    [(⟨j₁⟩ : HeckeGen n), ⟨i₁⟩, ⟨j₁⟩] [(⟨i₁⟩ : HeckeGen n)]
    hrunI
    (fun _ _ _ _ q hq => by
      simp only [List.cons_append, List.nil_append]
      exact hP2ne q hq _)
  -- ============ the second term, against the word the first parked on =========
  have hW2ne : ∀ q ∈ ([(tailMeet₂ i i₁ j₁ j₂, (1 : ℝ))] ++
      ([] : List (Monomial (HeckeGen n) × ℝ))).map Prod.fst,
      ∀ X : Monomial (HeckeGen n), q ≠ (⟨i₁⟩ : HeckeGen n) :: X := by
    intro q hq X
    simp only [List.append_nil, List.map_cons, List.map_nil, List.mem_cons,
      List.not_mem_nil, or_false] at hq
    subst hq
    rw [tailMeet₂, bsWord₂]
    simp only [List.cons_append, List.nil_append]
    intro hcon
    exact hne21 (List.cons.inj hcon).1
  have u1 := farComm_transport_right_sources hn hp i₁ (-1 : ℝ) (by norm_num)
    [(tailMeet₂ i i₁ j₁ j₂, (1 : ℝ))] []
    (descWord jm j₂)
    [(⟨i₁⟩ : HeckeGen n), ⟨i⟩, ⟨j₁⟩] [(⟨i⟩ : HeckeGen n)]
    hrun
    (fun _ _ _ _ q hq => by
      simp only [List.cons_append, List.nil_append]
      exact hW2ne q hq _)
  have u2 := monicStep hn hp (farCommRelation i j₁)
    (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel j₁ i)
    (farCommRelation_lm i j₁ (by omega))
    (by simp [hne2i]) [(tailMeet₂ i i₁ j₁ j₂, (1 : ℝ))] []
    [(⟨i₁⟩ : HeckeGen n)]
    (descWord jm j₂ ++ [(⟨i₁⟩ : HeckeGen n), ⟨i⟩])
    ([(⟨i₁⟩ : HeckeGen n), ⟨i⟩, ⟨j₁⟩] ++
      (descWord jm j₂ ++ [(⟨i₁⟩ : HeckeGen n), ⟨i⟩]))
    ([(⟨i₁⟩ : HeckeGen n), ⟨j₁⟩, ⟨i⟩] ++
      (descWord jm j₂ ++ [(⟨i₁⟩ : HeckeGen n), ⟨i⟩]))
    (-1 : ℝ) (by norm_num)
    (by simp only [List.cons_append, List.nil_append, List.append_assoc])
    (by simp only [List.cons_append, List.nil_append, List.append_assoc])
    (fun q hq => by
      simp only [List.cons_append, List.nil_append]
      exact hW2ne q hq _)
  have u3 := farComm_transport_right_sources hn hp i (-1 : ℝ) (by norm_num)
    [(tailMeet₂ i i₁ j₁ j₂, (1 : ℝ))] []
    (descWord jm j₂)
    [(⟨i₁⟩ : HeckeGen n), ⟨j₁⟩] [(⟨i₁⟩ : HeckeGen n), ⟨i⟩]
    hrunI
    (fun _ _ _ _ q hq => by
      simp only [List.cons_append, List.nil_append]
      exact hW2ne q hq _)
  -- the braid `σᵢ σᵢ₋₁ σᵢ → σᵢ₋₁ σᵢ σᵢ₋₁`, which is `B(i₁, i, i₁)` -- the
  -- engine names it `Y`, and the two agree for the reason §4al gives
  have u4 := bsStep (i' := i₁) (i := i) (j := i₁) hn hp h₁ (le_refl _)
    [(tailMeet₂ i i₁ j₁ j₂, (1 : ℝ))] []
    ([(⟨i₁⟩ : HeckeGen n), ⟨j₁⟩] ++ descWord jm j₂) []
    ([(⟨i₁⟩ : HeckeGen n), ⟨j₁⟩] ++ (descWord jm j₂ ++
      [(⟨i⟩ : HeckeGen n), ⟨i₁⟩, ⟨i⟩]))
    ([(⟨i₁⟩ : HeckeGen n), ⟨j₁⟩] ++ (descWord jm j₂ ++
      [(⟨i₁⟩ : HeckeGen n), ⟨i⟩, ⟨i₁⟩]))
    (-1 : ℝ) (by norm_num)
    (by simp only [bsWord₁, bsWord₂, hii1, descWord_self, List.cons_append, List.nil_append, List.append_assoc, List.append_nil])
    (by simp only [bsWord₁, bsWord₂, hii1, descWord_self, List.cons_append, List.nil_append, List.append_assoc, List.append_nil])
    (fun q hq => by
      simp only [List.cons_append, List.nil_append]
      exact hW2ne q hq _)
  have u5 := bsStep (i' := j₁) (i := i₁) (j := j₂) hn hp h₂ (by omega)
    [(tailMeet₂ i i₁ j₁ j₂, (1 : ℝ))] []
    [] [(⟨i⟩ : HeckeGen n), ⟨i₁⟩]
    ([(⟨i₁⟩ : HeckeGen n), ⟨j₁⟩] ++ (descWord jm j₂ ++
      [(⟨i₁⟩ : HeckeGen n), ⟨i⟩, ⟨i₁⟩]))
    (tailMeet₂ i i₁ j₁ j₂)
    (-1 : ℝ) (by norm_num)
    (by simp only [bsWord₁, bsWord₂, hd1, hd2, tailMeet₂, List.cons_append, List.nil_append, List.append_assoc, List.append_nil])
    (by simp only [bsWord₁, bsWord₂, hd1, hd2, tailMeet₂, List.cons_append, List.nil_append, List.append_assoc, List.append_nil])
    (fun q hq => by
      simp only [List.cons_append, List.nil_append]
      exact hW2ne q hq _)
  rw [tailPair₂]
  simp only [tailMeet₂, bsWord₂, bsWord₁, hd1, hd2, hii1, descWord_self,
    List.cons_append, List.nil_append, List.append_assoc,
    List.append_nil] at t1 t2 t3 u1 u2 u3 u4 u5 ⊢
  exact ((((((t1.step t2).trans t3).trans u1).step u2).trans u3).step u4).step u5

/-- **The `a = 2` S-polynomial resolves.** Same join as `sPoly_le_resolves`:
`prefixChain₂` to `TCancel₂`, `TCancel₂_coeffEq` to drop the cancelling `WStar`
pair, then the tail to a sign-pair, absorbed through
`MultiStepReduction.congr_source`. -/
theorem sPoly_le_resolves₂ (hn : 0 < n) (hp : HeckeParams)
    {i i₁ i₂ j₁ j₂ jm : Fin n}
    (h₁ : i₁.val + 1 = i.val) (h₂ : i₂.val + 1 = i₁.val)
    (hjm : jm.val + 1 = j₁.val) (hj₂ : j₂.val ≤ j₁.val) (hj₁i₂ : j₁ = i₂) :
    ∃ E : AlgElement (HeckeGen n) ℝ,
      MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
        (T0 i i₁ j₁ j₂) E
      ∧ AlgElement.CoeffEq E
          (AlgElement.ofTerms ([] : List (Monomial (HeckeGen n) × ℝ))) := by
  have hpre := prefixChain₂ hn hp h₁ h₂ hjm hj₂ hj₁i₂
  have htail := tailFromCancel₂ hn hp h₁ h₂ hjm hj₂ hj₁i₂
  have hzero : AlgElement.CoeffEq
      (AlgElement.ofTerms
        [(tailMeet₂ i i₁ i₂ j₂, (1 : ℝ)), (tailMeet₂ i i₁ i₂ j₂, -1)])
      (AlgElement.ofTerms ([] : List (Monomial (HeckeGen n) × ℝ))) := by
    have h := ofTerms_cancel_pair (tailMeet₂ i i₁ i₂ j₂) (1 : ℝ) [] []
    simpa using h
  have hce : AlgElement.CoeffEq
      (TCancel₂ i i₁ i₂ j₁ j₂ jm (hp.q - hp.q⁻¹))
      (AlgElement.ofTerms (tailPair₂ i i₁ i₂ j₁ j₂ jm)) := by
    rw [tailPair₂]
    exact TCancel₂_coeffEq i i₁ i₂ j₁ j₂ jm (hp.q - hp.q⁻¹)
  rcases htail.congr_source hce with hrun | hstop
  · exact ⟨_, hpre.trans hrun, hzero⟩
  · exact ⟨_, hpre, fun m => (hstop m).trans (hzero m)⟩

/-! ### The `a = 1` tail

The last case, and the one that shares least. `TCancel₁_coeffEq` leaves **four**
terms — `h, 1, −h, −1` — never a two-term pair, so nothing stated on a pair can
consume it; and one of the four carries a quadratic redex `σᵢσᵢ` from the start,
the only tail in this arc that does.

`hecke_a1_tail_schedule.py` measures it, 10/10 over `b = 1..7`: `2m + 2` steps
for `m = |descWord i₂ j₂|` — transport the first term's `σᵢ` right past the run,
transport the fourth's, then one `quadStep` on each word carrying `σᵢσᵢ`.

**The ending is not a sign-pair.** Every other tail here lands on `(W, c),
(W, −c)` and finishes with `ofTerms_cancel_pair`. The two quadratic steps emit
four words: three land on words already carried with the opposite coefficient,
and exactly one is *fresh* — `[σᵢ₋₁] ++ D`, created by the first quadratic step
and cancelled by the second's. So this finishes on an explicit six-entry list
whose entries annihilate in three pairs.

**It needs `q − q⁻¹ ≠ 0`, which `a ≥ 2` did not.** The first term carries
coefficient `h`, and a `SingleStepReduction` requires a nonzero coefficient to
transport it; in the `a ≥ 2` tails the transported terms carry `±1`. -/

/-- The four words `TCancel₁_coeffEq` leaves. -/
def tailPair₁ (i i₁ i₂ j₂ : Fin n) (h : ℝ) : List (Monomial (HeckeGen n) × ℝ) :=
  [([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++ descWord i₂ j₂, h),
   ([(⟨i⟩ : HeckeGen n)] ++ ((⟨i⟩ : HeckeGen n) ::
      ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₂)), (1 : ℝ)),
   ((⟨i⟩ : HeckeGen n) :: ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₂), -h),
   ([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++
      (descWord i₂ j₂ ++ [(⟨i⟩ : HeckeGen n)]), -1)]

set_option linter.unusedSimpArgs false in
/-- **The `a = 1` tail** — `tailPair₁` straight to zero.

Two separation arguments are needed, not one. The first and fourth terms both
open `σᵢ₋₁`, so a head does not tell them apart from the transports'
intermediates; **length** does, and that is what `hlen` is for. The second and
third terms open `σᵢ` and are separated by a head throughout. -/
theorem tailFromCancel₁ (hn : 0 < n) (hp : HeckeParams) {i i₁ i₂ j₂ : Fin n}
    (h₁ : i₁.val + 1 = i.val) (h₂ : i₂.val + 1 = i₁.val)
    (hq : hp.q - hp.q⁻¹ ≠ 0) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms (tailPair₁ i i₁ i₂ j₂ (hp.q - hp.q⁻¹)))
      (AlgElement.ofTerms
        [([(⟨i₁⟩ : HeckeGen n)] ++ (descWord i₂ j₂ ++ [(⟨i⟩ : HeckeGen n)]),
            hp.q - hp.q⁻¹),
         ((⟨i⟩ : HeckeGen n) :: ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₂),
            hp.q - hp.q⁻¹),
         ([(⟨i₁⟩ : HeckeGen n)] ++ descWord i₂ j₂, (1 : ℝ)),
         ((⟨i⟩ : HeckeGen n) :: ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₂),
            -(hp.q - hp.q⁻¹)),
         ([(⟨i₁⟩ : HeckeGen n)] ++ (descWord i₂ j₂ ++ [(⟨i⟩ : HeckeGen n)]),
            -(hp.q - hp.q⁻¹)),
         ([(⟨i₁⟩ : HeckeGen n)] ++ descWord i₂ j₂, -1)]) := by
  have hne1i : (⟨i₁⟩ : HeckeGen n) ≠ ⟨i⟩ := heckeGen_ne_of_val_ne (by omega)
  -- every letter of the run is at least two below `σᵢ`
  have hrun : ∀ y ∈ descWord i₂ j₂, y.index.val + 1 < i.val := fun y hy => by
    have := descWord_index_le hy; omega
  -- the length of a transport intermediate, for any split of the run
  have hlen : ∀ u v : Monomial (HeckeGen n), u ++ v = descWord i₂ j₂ →
      ∀ B : Monomial (HeckeGen n),
      ([(⟨i₁⟩ : HeckeGen n)] ++ (u ++ ((⟨i⟩ : HeckeGen n) :: (v ++ B)))).length
        = (descWord i₂ j₂).length + B.length + 2 := by
    intro u v huv B
    have hl := congrArg List.length huv
    simp only [List.length_append] at hl
    simp only [List.length_append, List.length_cons, List.length_nil,
      List.length_singleton]
    omega
  -- ============ step 1: the first term's σᵢ, rightwards past the run =========
  have t1 := farComm_transport_right_sources hn hp i (hp.q - hp.q⁻¹) hq []
    [([(⟨i⟩ : HeckeGen n)] ++ ((⟨i⟩ : HeckeGen n) ::
        ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₂)), (1 : ℝ)),
     ((⟨i⟩ : HeckeGen n) :: ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₂),
        -(hp.q - hp.q⁻¹)),
     ([(⟨i₁⟩ : HeckeGen n), ⟨i⟩] ++
        (descWord i₂ j₂ ++ [(⟨i⟩ : HeckeGen n)]), (-1 : ℝ))]
    (descWord i₂ j₂) [(⟨i₁⟩ : HeckeGen n)] []
    hrun
    (fun u v huv _ r hr => by
      simp only [List.nil_append, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hr
      rcases hr with rfl | rfl | rfl
      · -- opens σᵢ, the intermediate opens σᵢ₋₁
        simp only [List.cons_append, List.nil_append]
        intro hcon
        exact hne1i (List.cons.inj hcon).1.symm
      · simp only [List.cons_append, List.nil_append]
        intro hcon
        exact hne1i (List.cons.inj hcon).1.symm
      · -- both open σᵢ₋₁; LENGTH separates them
        intro hcon
        have := congrArg List.length hcon
        rw [hlen u v huv []] at this
        simp only [List.length_append, List.length_cons, List.length_nil,
          List.length_singleton] at this
        omega)
  -- ============ step 2: the fourth term's σᵢ, same transport ================
  have t2 := farComm_transport_right_sources hn hp i (-1 : ℝ) (by norm_num)
    [([(⟨i₁⟩ : HeckeGen n)] ++ (descWord i₂ j₂ ++ [(⟨i⟩ : HeckeGen n)]),
        hp.q - hp.q⁻¹),
     ([(⟨i⟩ : HeckeGen n)] ++ ((⟨i⟩ : HeckeGen n) ::
        ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₂)), (1 : ℝ)),
     ((⟨i⟩ : HeckeGen n) :: ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₂),
        -(hp.q - hp.q⁻¹))] []
    (descWord i₂ j₂) [(⟨i₁⟩ : HeckeGen n)] [(⟨i⟩ : HeckeGen n)]
    hrun
    (fun u v huv _ r hr => by
      simp only [List.append_nil, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hr
      rcases hr with rfl | rfl | rfl
      · -- the already-transported first term: same head, LENGTH separates
        intro hcon
        have := congrArg List.length hcon
        rw [hlen u v huv [(⟨i⟩ : HeckeGen n)]] at this
        simp only [List.length_append, List.length_cons, List.length_nil,
          List.length_singleton] at this
        omega
      · simp only [List.cons_append, List.nil_append]
        intro hcon
        exact hne1i (List.cons.inj hcon).1.symm
      · simp only [List.cons_append, List.nil_append]
        intro hcon
        exact hne1i (List.cons.inj hcon).1.symm)
  -- ============ step 3: the quadratic step on the transported fourth =========
  have q1 := quadStep hn hp i
    [([(⟨i₁⟩ : HeckeGen n)] ++ (descWord i₂ j₂ ++ [(⟨i⟩ : HeckeGen n)]),
        hp.q - hp.q⁻¹),
     ([(⟨i⟩ : HeckeGen n)] ++ ((⟨i⟩ : HeckeGen n) ::
        ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₂)), (1 : ℝ)),
     ((⟨i⟩ : HeckeGen n) :: ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₂),
        -(hp.q - hp.q⁻¹))] []
    ([(⟨i₁⟩ : HeckeGen n)] ++ descWord i₂ j₂) []
    ([(⟨i₁⟩ : HeckeGen n)] ++ (descWord i₂ j₂ ++
      [(⟨i⟩ : HeckeGen n), ⟨i⟩])) (-1 : ℝ) (by norm_num)
    (by simp only [List.append_assoc, List.append_nil, List.cons_append,
      List.nil_append])
    (fun w hw => by
      simp only [List.append_nil, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hw
      rcases hw with rfl | rfl | rfl
      · -- same head; LENGTH separates (one σᵢ against two)
        intro hcon
        have := congrArg List.length hcon
        simp only [List.length_append, List.length_cons, List.length_nil,
          List.length_singleton] at this
        omega
      · simp only [List.cons_append, List.nil_append, List.singleton_append]
        intro hcon
        exact hne1i (List.cons.inj hcon).1.symm
      · simp only [List.cons_append, List.nil_append, List.singleton_append]
        intro hcon
        exact hne1i (List.cons.inj hcon).1.symm)
  -- ============ step 4: the quadratic step the second term carried all along ==
  have q2 := quadStep hn hp i
    [([(⟨i₁⟩ : HeckeGen n)] ++ (descWord i₂ j₂ ++ [(⟨i⟩ : HeckeGen n)]),
        hp.q - hp.q⁻¹)]
    [((⟨i⟩ : HeckeGen n) :: ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₂),
        -(hp.q - hp.q⁻¹)),
     ([(⟨i₁⟩ : HeckeGen n)] ++ (descWord i₂ j₂ ++ [(⟨i⟩ : HeckeGen n)]),
        -1 * (hp.q - hp.q⁻¹)),
     ([(⟨i₁⟩ : HeckeGen n)] ++ descWord i₂ j₂, (-1 : ℝ))]
    [] ([(⟨i₁⟩ : HeckeGen n)] ++ descWord i₂ j₂)
    ([(⟨i⟩ : HeckeGen n)] ++ ((⟨i⟩ : HeckeGen n) ::
      ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₂))) (1 : ℝ) one_ne_zero
    (by simp only [List.nil_append, List.cons_append, List.singleton_append])
    (fun w hw => by
      simp only [List.cons_append, List.nil_append, List.map_cons,
        List.map_nil, List.mem_cons, List.not_mem_nil, or_false] at hw
      rcases hw with rfl | rfl | rfl | rfl
      · simp only [List.cons_append, List.nil_append, List.singleton_append]
        intro hcon
        exact hne1i (List.cons.inj hcon).1
      · -- both open σᵢ; the SECOND letter separates them
        simp only [List.cons_append, List.nil_append, List.singleton_append]
        intro hcon
        exact hne1i (List.cons.inj (List.cons.inj hcon).2).1
      · simp only [List.cons_append, List.nil_append, List.singleton_append]
        intro hcon
        exact hne1i (List.cons.inj hcon).1
      · simp only [List.cons_append, List.nil_append, List.singleton_append]
        intro hcon
        exact hne1i (List.cons.inj hcon).1)
  rw [tailPair₁]
  simp only [List.cons_append, List.nil_append, List.append_assoc,
    List.append_nil, List.singleton_append, neg_one_mul, one_mul]
    at t1 t2 q1 q2 ⊢
  exact (((t1.trans t2).step q1).step q2)

/-- **The `a = 1` S-polynomial resolves.** The six entries the tail lands on
annihilate in three pairs — two split, one adjacent — so the element is zero.

The join is the one #5586 built: `prefixChain₁` to `TCancel₁`,
`TCancel₁_coeffEq` to drop the cancelling pair it already carries, then the
tail, absorbed through `MultiStepReduction.congr_source`. -/
theorem sPoly_le_resolves₁ (hn : 0 < n) (hp : HeckeParams) {i i₁ i₂ j₁ j₂ : Fin n}
    (h₁ : i₁.val + 1 = i.val) (h₂ : i₂.val + 1 = i₁.val)
    (hj₂ : j₂.val ≤ j₁.val) (hj₁i₁ : j₁ = i₁) (hq : hp.q - hp.q⁻¹ ≠ 0) :
    ∃ E : AlgElement (HeckeGen n) ℝ,
      MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
        (T0 i i₁ j₁ j₂) E
      ∧ AlgElement.CoeffEq E
          (AlgElement.ofTerms ([] : List (Monomial (HeckeGen n) × ℝ))) := by
  have hj₁v : j₁.val = i₁.val := congrArg Fin.val hj₁i₁
  have hpre := prefixChain₁ hn hp h₁ h₂ hj₂ hj₁i₁
  have htail := tailFromCancel₁ (j₂ := j₂) hn hp h₁ h₂ hq
  have hce : AlgElement.CoeffEq
      (TCancel₁ i i₁ i₂ j₂ (hp.q - hp.q⁻¹))
      (AlgElement.ofTerms (tailPair₁ i i₁ i₂ j₂ (hp.q - hp.q⁻¹))) := by
    rw [tailPair₁]
    exact TCancel₁_coeffEq i i₁ i₂ j₂ (hp.q - hp.q⁻¹)
  -- the six entries cancel in three pairs: two split, one adjacent
  have hzero : AlgElement.CoeffEq
      (AlgElement.ofTerms
        [([(⟨i₁⟩ : HeckeGen n)] ++ (descWord i₂ j₂ ++ [(⟨i⟩ : HeckeGen n)]),
            hp.q - hp.q⁻¹),
         ((⟨i⟩ : HeckeGen n) :: ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₂),
            hp.q - hp.q⁻¹),
         ([(⟨i₁⟩ : HeckeGen n)] ++ descWord i₂ j₂, (1 : ℝ)),
         ((⟨i⟩ : HeckeGen n) :: ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₂),
            -(hp.q - hp.q⁻¹)),
         ([(⟨i₁⟩ : HeckeGen n)] ++ (descWord i₂ j₂ ++ [(⟨i⟩ : HeckeGen n)]),
            -(hp.q - hp.q⁻¹)),
         ([(⟨i₁⟩ : HeckeGen n)] ++ descWord i₂ j₂, -1)])
      (AlgElement.ofTerms ([] : List (Monomial (HeckeGen n) × ℝ))) := by
    have c1 := ofTerms_cancel_split
      ([(⟨i₁⟩ : HeckeGen n)] ++ (descWord i₂ j₂ ++ [(⟨i⟩ : HeckeGen n)]))
      (hp.q - hp.q⁻¹) ([] : List (Monomial (HeckeGen n) × ℝ))
      [((⟨i⟩ : HeckeGen n) :: ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₂),
          hp.q - hp.q⁻¹),
       ([(⟨i₁⟩ : HeckeGen n)] ++ descWord i₂ j₂, (1 : ℝ)),
       ((⟨i⟩ : HeckeGen n) :: ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₂),
          -(hp.q - hp.q⁻¹))]
      [([(⟨i₁⟩ : HeckeGen n)] ++ descWord i₂ j₂, (-1 : ℝ))]
    have c2 := ofTerms_cancel_split
      ((⟨i⟩ : HeckeGen n) :: ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₂))
      (hp.q - hp.q⁻¹) ([] : List (Monomial (HeckeGen n) × ℝ))
      [([(⟨i₁⟩ : HeckeGen n)] ++ descWord i₂ j₂, (1 : ℝ))]
      [([(⟨i₁⟩ : HeckeGen n)] ++ descWord i₂ j₂, (-1 : ℝ))]
    have c3 := ofTerms_cancel_pair
      ([(⟨i₁⟩ : HeckeGen n)] ++ descWord i₂ j₂) (1 : ℝ) [] []
    simp only [List.nil_append, List.cons_append, List.append_nil] at c1 c2 c3
    exact fun m => ((c1 m).trans (c2 m)).trans (c3 m)
  rcases htail.congr_source hce with hrun | hstop
  · exact ⟨_, hpre.trans hrun, hzero⟩
  · exact ⟨_, hpre, fun m => (hstop m).trans (hzero m)⟩

end CornerLe

/-! ## §4ao  The other corner: `a > b`

`CornerLe` proves the `a ≤ b` prefix for every `a`. This namespace is the
corner on the other side of the diagonal, `j₁ < j₂`.

It is **strictly easier**, which is not what "the other corner" suggests.
`hecke_agtb_corner_shape.py` and `hecke_agtb_lineage_schedule.py` measure it
across 15 cases:

  * the S-polynomial reduces **completely to zero** — `CornerLe`'s prefix ends
    at a *partial* cancellation with two terms surviving; here nothing is left;
  * the element **never exceeds two terms**, because the chain uses **no
    quadratic step**. `quadStep` is the only rule that splits one term in two,
    so `quadPair`, `trio`, `TOpen` and `ofTerms_cancel_split` — the whole
    four-term apparatus `CornerLe` needed — are unnecessary here;
  * the step count is `b² + 3b + 5`, with **no `a`-dependence at all**;
  * **every** step is a `bsStep` or a far-commutation. Measured 16/16: each
    step the engine's trace labels `Y` is `bokutShiaoRelation x (x+1) x`, which
    has the same leading word as Yang–Baxter and differs from it by a sign —
    the same coincidence §4al records for `quadPair`, one level down.

Both lineages therefore run without branching, and they meet on
`bsWord₂ i₂ i₁ (j₂−1) ++ descWord i j₁` — the same two-run shape as
`CornerLe.WStar` with the bottoms swapped. -/

namespace CornerGt
open CornerGeneral

variable {n : ℕ}

/-! ### The block

`hecke_agtb_lineage_schedule.py` measures both lineages as a sequence of
**blocks**, each one Bokut–Shiao step followed by a run of far-commutations —
and 69/77 of those runs move a *single* letter past contiguously-descending
obstacles, so each run is one `farComm_transport_left_sources` call. A block
therefore costs **two** lemma applications no matter how long its run is, which
is why the chain is `b² + 3b + 5` steps but only `O(b)` lemma calls.

The eight exceptions are exactly the `a = b + 1` cases, where the last block
interleaves two moved letters. That is where this general form stops and a
special case begins — the same shape as `CornerLe`'s `a = 3` and `a = 2`. -/

/-- **One block.** `bsStep` at `(x, x+1, j₁)`, then the `σₓ` it emits transports
left past `w`.

The two compose with nothing between them because `bsWord₂ x x' j₁` *opens*
with `σₓ`: the Bokut–Shiao step's output is the transport's input on the nose,
with the run `w` sitting in the step's own left context. -/
theorem gtBlock (hn : 0 < n) (hp : HeckeParams) {j₁ x x' : Fin n}
    (hx : x.val + 1 = x'.val) (hj : j₁.val ≤ x.val)
    (c : ℝ) (hc : c ≠ 0) (L₁ L₂ : List (Monomial (HeckeGen n) × ℝ))
    (A w B : Monomial (HeckeGen n))
    (hw : ∀ y ∈ w, x.val + 1 < y.index.val)
    (hne : ∀ q ∈ (L₁ ++ L₂).map Prod.fst,
      q ≠ (A ++ w) ++ bsWord₁ x' j₁ ++ B)
    (hcol : ∀ u v : Monomial (HeckeGen n), u ++ v = w → u ≠ [] →
      ∀ r ∈ (L₁ ++ L₂).map Prod.fst,
        r ≠ A ++ (u ++ ((⟨x⟩ : HeckeGen n) ::
          (v ++ ((⟨x'⟩ : HeckeGen n) :: (descWord x j₁ ++ B)))))) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms (L₁ ++
        ((A ++ w) ++ bsWord₁ x' j₁ ++ B, c) :: L₂))
      (AlgElement.ofTerms (L₁ ++
        (A ++ ((⟨x⟩ : HeckeGen n) ::
          (w ++ ((⟨x'⟩ : HeckeGen n) :: (descWord x j₁ ++ B)))), c) :: L₂)) := by
  have hbs := bsStep (i' := x) (i := x') (j := j₁) hn hp hx hj L₁ L₂
    (A ++ w) B
    ((A ++ w) ++ bsWord₁ x' j₁ ++ B)
    -- the target is written in the transport's SOURCE shape, so the two
    -- compose with no rewriting between them
    (A ++ (w ++ ((⟨x⟩ : HeckeGen n) ::
      ((⟨x'⟩ : HeckeGen n) :: (descWord x j₁ ++ B)))))
    c hc rfl
    (by rw [bsWord₂]; simp only [List.append_assoc, List.cons_append])
    hne
  have htr := farComm_transport_left_sources hn hp x c hc L₁ L₂
    w A ((⟨x'⟩ : HeckeGen n) :: (descWord x j₁ ++ B)) hw hcol
  exact (MultiStepReduction.refl _).step hbs |>.trans htr

/-- **The whole run, at any length** — `gtBlock` iterated.

Each block pulls the **leading letter** of the trailing descending run across
`descWord i j₁`, demotes it by one, and deposits it on the left. So the run
`descWord y j₂` slides down by one — to `descWord z j₂'` — and jumps to the
left of `descWord i j₁`. `k` is the number of blocks minus one: the run has
`k + 1` letters.

`z` and `j₂'` are the predecessors of `y` and `j₂`, passed as parameters with
`+ 1 =` hypotheses rather than constructed. That is this file's idiom for a
`Fin n` predecessor (`descWord_cons_le` takes its `i'` the same way), and it is
what keeps the induction free of `Fin n` arithmetic: the one place a
predecessor must be *built* is the recursive call's `z − 1`.

`hsplit : w ++ descWord y j₁ = descWord i j₁` is what makes the block
applicable — the redex `bsWord₁ y j₁` is the tail of `descWord i j₁` from `y`
down, plus the run's leading letter. Carrying it as a hypothesis means no `Fin
n` **successor** is ever needed for `w`, which is what a direct
`w = descWord i (y+1)` would have forced.

`hj₁ : j₁ ≤ j₂'` is the corner's own hypothesis `a > b` — the last block, which
consumes `σⱼ₂`, needs floor room one below `j₂`.

**Both lineages are this one lemma.** The first at `a₀ = σᵢ₋₂`,
`A₀ = [σᵢ₋₁, σᵢ₋₂]`, `w = descWord i i₁`, `y = i₂`, `B = []`; the second at
`a₀ = σᵢ₋₁`, `A₀ = []`, `w = [σᵢ]`, `y = i₁`, `B = [σᵢ]`. -/
theorem gtRun (hn : 0 < n) (hp : HeckeParams) {i j₁ j₂ j₂' : Fin n}
    (hj₂' : j₂'.val + 1 = j₂.val) (hj₁ : j₁.val ≤ j₂'.val)
    (c : ℝ) (hc : c ≠ 0) (L₁ L₂ : List (Monomial (HeckeGen n) × ℝ))
    (a₀ : HeckeGen n)
    (hhead : ∀ q ∈ (L₁ ++ L₂).map Prod.fst, ∀ X : Monomial (HeckeGen n),
      q ≠ a₀ :: X) :
    ∀ (k : ℕ) (y z : Fin n) (A₀ w B : Monomial (HeckeGen n)),
      y.val = j₂.val + k → z.val + 1 = y.val →
      w ++ descWord y j₁ = descWord i j₁ →
      (∀ u ∈ w, y.val < u.index.val) →
      MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
        (AlgElement.ofTerms (L₁ ++
          (a₀ :: (A₀ ++ (descWord i j₁ ++ (descWord y j₂ ++ B))), c) :: L₂))
        (AlgElement.ofTerms (L₁ ++
          (a₀ :: (A₀ ++ (descWord z j₂' ++ (descWord i j₁ ++ B))), c) :: L₂)) := by
  intro k
  induction k with
  | zero =>
    intro y z A₀ w B hy hz hsplit hw
    have hyj₂ : y = j₂ := Fin.ext (by omega)
    have hzj₂' : z = j₂' := Fin.ext (by omega)
    have hrun : descWord y j₂ = [(⟨y⟩ : HeckeGen n)] := by
      rw [← hyj₂, descWord_self]
    have hdep : descWord z j₂' = [(⟨z⟩ : HeckeGen n)] := by
      rw [← hzj₂', descWord_self]
    have hyd : descWord y j₁ = (⟨y⟩ : HeckeGen n) :: descWord z j₁ :=
      descWord_cons_le (i' := z) (i := y) (j := j₁) hz (by omega)
    have hb := gtBlock (j₁ := j₁) (x := z) (x' := y) hn hp hz (by omega) c hc
      L₁ L₂ (a₀ :: A₀) w B
      (fun u hu => by have := hw u hu; omega)
      (fun q hq => by
        simp only [List.cons_append]
        exact hhead q hq _)
      (fun _ _ _ _ q hq => by
        simp only [List.cons_append]
        exact hhead q hq _)
    have e1 : a₀ :: (A₀ ++ (descWord i j₁ ++ (descWord y j₂ ++ B)))
        = ((a₀ :: A₀) ++ w) ++ bsWord₁ y j₁ ++ B := by
      rw [hrun, ← hsplit]
      simp only [bsWord₁, List.cons_append, List.nil_append, List.append_assoc]
    have e2 : (a₀ :: A₀) ++ ((⟨z⟩ : HeckeGen n) ::
          (w ++ ((⟨y⟩ : HeckeGen n) :: (descWord z j₁ ++ B))))
        = a₀ :: (A₀ ++ (descWord z j₂' ++ (descWord i j₁ ++ B))) := by
      rw [hdep, ← hsplit, hyd]
      simp only [List.cons_append, List.nil_append, List.append_assoc]
    rw [e1, ← e2]
    exact hb
  | succ k ih =>
    intro y z A₀ w B hy hz hsplit hw
    have hzn : z.val < n := z.isLt
    have hzk : z.val = j₂.val + k := by omega
    obtain ⟨z', hz'⟩ : ∃ z' : Fin n, z'.val + 1 = z.val :=
      ⟨⟨z.val - 1, by omega⟩, by show z.val - 1 + 1 = z.val; omega⟩
    have hrun : descWord y j₂ = (⟨y⟩ : HeckeGen n) :: descWord z j₂ :=
      descWord_cons_le (i' := z) (i := y) (j := j₂) hz (by omega)
    have hyd : descWord y j₁ = (⟨y⟩ : HeckeGen n) :: descWord z j₁ :=
      descWord_cons_le (i' := z) (i := y) (j := j₁) hz (by omega)
    have hdep : descWord z j₂' = (⟨z⟩ : HeckeGen n) :: descWord z' j₂' :=
      descWord_cons_le (i' := z') (i := z) (j := j₂') hz' (by omega)
    have hb := gtBlock (j₁ := j₁) (x := z) (x' := y) hn hp hz (by omega) c hc
      L₁ L₂ (a₀ :: A₀) w (descWord z j₂ ++ B)
      (fun u hu => by have := hw u hu; omega)
      (fun q hq => by
        simp only [List.cons_append]
        exact hhead q hq _)
      (fun _ _ _ _ q hq => by
        simp only [List.cons_append]
        exact hhead q hq _)
    have hih := ih z z' (A₀ ++ [(⟨z⟩ : HeckeGen n)])
      (w ++ [(⟨y⟩ : HeckeGen n)]) B hzk hz'
      (by rw [List.append_assoc, List.singleton_append, ← hyd]; exact hsplit)
      (fun u hu => by
        rcases List.mem_append.mp hu with h | h
        · have := hw u h; omega
        · simp only [List.mem_singleton] at h
          subst h
          -- `omega` treats `(⟨y⟩ : HeckeGen n).index` as an opaque atom, so
          -- reduce the projection first
          show z.val < y.val
          omega)
    have e1 : a₀ :: (A₀ ++ (descWord i j₁ ++ (descWord y j₂ ++ B)))
        = ((a₀ :: A₀) ++ w) ++ bsWord₁ y j₁ ++ (descWord z j₂ ++ B) := by
      rw [hrun, ← hsplit]
      simp only [bsWord₁, List.cons_append, List.nil_append, List.append_assoc]
    have e2 : (a₀ :: A₀) ++ ((⟨z⟩ : HeckeGen n) ::
          (w ++ ((⟨y⟩ : HeckeGen n) ::
            (descWord z j₁ ++ (descWord z j₂ ++ B)))))
        = a₀ :: ((A₀ ++ [(⟨z⟩ : HeckeGen n)]) ++
            (descWord i j₁ ++ (descWord z j₂ ++ B))) := by
      rw [← hsplit, hyd]
      simp only [List.cons_append, List.nil_append, List.append_assoc]
    have e3 : a₀ :: ((A₀ ++ [(⟨z⟩ : HeckeGen n)]) ++
          (descWord z' j₂' ++ (descWord i j₁ ++ B)))
        = a₀ :: (A₀ ++ (descWord z j₂' ++ (descWord i j₁ ++ B))) := by
      rw [hdep]
      simp only [List.cons_append, List.nil_append, List.append_assoc]
    rw [e1, ← e3]
    rw [e2] at hb
    exact hb.trans hih

/-! ### `b = 1`: the base case, uniform in `a`

`b = 1` means `j₂ = i₁`, which collapses `descWord i₁ j₂` to the single letter
`σᵢ₋₁` in both S-polynomial terms. Nine steps — five on the first term, four on
the second — and the count is independent of `a`, as it is for every `b`. -/

/-- **`V0` at `b = 1`.** `descWord i j₂` is `[σᵢ, σᵢ₋₁]`, so the term ends in
three letters rather than a run. -/
theorem V0_eq_gt₁ {i i₁ j₁ j₂ : Fin n} (h₁ : i₁.val + 1 = i.val)
    (hj₂i₁ : j₂ = i₁) :
    V0 i i₁ j₁ j₂
      = descWord i j₁ ++ [(⟨i₁⟩ : HeckeGen n), ⟨i⟩, ⟨i₁⟩] := by
  subst hj₂i₁
  rw [V0, descWord_cons_le (i' := j₂) (i := i) (j := j₂) h₁ (by omega),
    descWord_self]

/-- **`U0` at `b = 1`.** Same collapse on the other term: `descWord i₁ j₂` is
the single letter `σᵢ₋₁`. -/
theorem U0_eq_gt₁ {i i₁ j₁ j₂ : Fin n} (hj₂i₁ : j₂ = i₁) :
    U0 i i₁ j₁ j₂
      = [(⟨i₁⟩ : HeckeGen n)] ++ (descWord i j₁ ++ [(⟨i₁⟩ : HeckeGen n), ⟨i⟩]) := by
  subst hj₂i₁
  rw [U0, descWord_self]
  simp only [List.cons_append, List.nil_append]

set_option linter.unusedSimpArgs false in
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
/-- **The first lineage's opening, for any `b`.** Five steps, from
`descWord i j₁ ++ ([σᵢ₋₁, σᵢ, σᵢ₋₁] ++ S)` to
`[σᵢ₋₂, σᵢ₋₁, σᵢ₋₂] ++ (descWord i j₁ ++ S)`, with `S` an arbitrary trailing
context carried inert throughout.

`S` is what makes this `b`-independent. The S-polynomial's first term is
`descWord i j₁ ++ (σᵢ₋₁ :: descWord i j₂)`, and `descWord i j₂` splits as
`[σᵢ, σᵢ₋₁] ++ descWord i₂ j₂`; the second factor never participates, so
`S = descWord i₂ j₂` and `b = 1` is the case `S = []`.
`hecke_agtb_lineage_schedule.py` measures that 10/10 — the words at every
`b ≥ 2` are the `b = 1` words with exactly that suffix appended. (Its one
exception, `a = 3, b = 2`, is a genuine index coincidence at the *fifth* step,
recorded there; this lemma is stated for the general case and simply does not
apply to it.)

**Two hypotheses cover all five collisions**, because the words this run
touches open only two letters: `σᵢ` for the first two and `σᵢ₋₂` for the last
three. Neither mentions `S`, which is why the generalisation costs nothing. -/
theorem vOpen (hn : 0 < n) (hp : HeckeParams) {i i₁ i₂ j₁ : Fin n}
    (h₁ : i₁.val + 1 = i.val) (h₂ : i₂.val + 1 = i₁.val)
    (hj₁ : j₁.val ≤ i₂.val)
    (c : ℝ) (hc : c ≠ 0) (L₁ L₂ : List (Monomial (HeckeGen n) × ℝ))
    (S : Monomial (HeckeGen n))
    (hneI : ∀ q ∈ (L₁ ++ L₂).map Prod.fst,
      ∀ X : Monomial (HeckeGen n), q ≠ (⟨i⟩ : HeckeGen n) :: X)
    (hne2 : ∀ q ∈ (L₁ ++ L₂).map Prod.fst,
      ∀ X : Monomial (HeckeGen n), q ≠ (⟨i₂⟩ : HeckeGen n) :: X) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms (L₁ ++
        (descWord i j₁ ++ ([(⟨i₁⟩ : HeckeGen n), ⟨i⟩, ⟨i₁⟩] ++ S), c) :: L₂))
      (AlgElement.ofTerms (L₁ ++
        ([(⟨i₂⟩ : HeckeGen n), ⟨i₁⟩, ⟨i₂⟩] ++ (descWord i j₁ ++ S), c)
          :: L₂)) := by
  have hne2i : (⟨i₂⟩ : HeckeGen n) ≠ ⟨i⟩ := heckeGen_ne_of_val_ne (by omega)
  have hd1 : descWord i₁ j₁ = (⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₁ :=
    descWord_cons_le (i' := i₂) (i := i₁) (j := j₁) h₂ (by omega)
  have hd : descWord i j₁
      = (⟨i⟩ : HeckeGen n) :: ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₁) := by
    rw [descWord_cons_le (i' := i₁) (i := i) (j := j₁) h₁ (by omega), hd1]
  have v1 := bsStep (i' := i₂) (i := i₁) (j := j₁) hn hp h₂ hj₁ L₁ L₂
    [(⟨i⟩ : HeckeGen n)] ([(⟨i⟩ : HeckeGen n), ⟨i₁⟩] ++ S)
    (descWord i j₁ ++ ([(⟨i₁⟩ : HeckeGen n), ⟨i⟩, ⟨i₁⟩] ++ S))
    ([(⟨i⟩ : HeckeGen n)] ++ ((⟨i₂⟩ : HeckeGen n) ::
      ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₁)) ++
      ([(⟨i⟩ : HeckeGen n), ⟨i₁⟩] ++ S))
    c hc (by first
      | simp only [bsWord₁, bsWord₂, hd, hd1, descWord_self, List.cons_append,
          List.nil_append, List.append_assoc, List.append_nil]
      | rfl) (by first
      | simp only [bsWord₁, bsWord₂, hd, hd1, descWord_self, List.cons_append,
          List.nil_append, List.append_assoc, List.append_nil]
      | rfl)
    -- v1 is the one source still written as `descWord i j₁ ++ …`; peel it
    -- before the head hypothesis applies
    (fun q hq => by
      rw [hd]
      simp only [List.cons_append]
      exact hneI q hq _)
  have v2 := monicStep hn hp (farCommRelation i i₂)
    (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i₂ i)
    (farCommRelation_lm i i₂ (by omega))
    (by simp [hne2i]) L₁ L₂
    [] ((⟨i₁⟩ : HeckeGen n) :: (descWord i₂ j₁ ++ ([(⟨i⟩ : HeckeGen n), ⟨i₁⟩] ++ S)))
    ([(⟨i⟩ : HeckeGen n)] ++ ((⟨i₂⟩ : HeckeGen n) ::
      ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₁)) ++
      ([(⟨i⟩ : HeckeGen n), ⟨i₁⟩] ++ S))
    ([(⟨i₂⟩ : HeckeGen n)] ++ ((⟨i⟩ : HeckeGen n) ::
      ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₁)) ++
      ([(⟨i⟩ : HeckeGen n), ⟨i₁⟩] ++ S))
    c hc (by first
      | simp only [bsWord₁, bsWord₂, hd, hd1, descWord_self, List.cons_append,
          List.nil_append, List.append_assoc, List.append_nil]
      | rfl) (by first
      | simp only [bsWord₁, bsWord₂, hd, hd1, descWord_self, List.cons_append,
          List.nil_append, List.append_assoc, List.append_nil]
      | rfl) (fun q hq => hneI q hq _)
  have v3 := bsStep (i' := i₁) (i := i) (j := j₁) hn hp h₁ (by omega) L₁ L₂
    [(⟨i₂⟩ : HeckeGen n)] ([(⟨i₁⟩ : HeckeGen n)] ++ S)
    ([(⟨i₂⟩ : HeckeGen n)] ++ ((⟨i⟩ : HeckeGen n) ::
      ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₁)) ++
      ([(⟨i⟩ : HeckeGen n), ⟨i₁⟩] ++ S))
    ([(⟨i₂⟩ : HeckeGen n)] ++ ((⟨i₁⟩ : HeckeGen n) :: ((⟨i⟩ : HeckeGen n) ::
      ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₁))) ++
      ([(⟨i₁⟩ : HeckeGen n)] ++ S))
    c hc (by first
      | simp only [bsWord₁, bsWord₂, hd, hd1, descWord_self, List.cons_append,
          List.nil_append, List.append_assoc, List.append_nil]
      | rfl) (by first
      | simp only [bsWord₁, bsWord₂, hd, hd1, descWord_self, List.cons_append,
          List.nil_append, List.append_assoc, List.append_nil]
      | rfl) (fun q hq => hne2 q hq _)
  have v4 := bsStep (i' := i₂) (i := i₁) (j := j₁) hn hp h₂ hj₁ L₁ L₂
    [(⟨i₂⟩ : HeckeGen n), ⟨i₁⟩, ⟨i⟩] S
    ([(⟨i₂⟩ : HeckeGen n)] ++ ((⟨i₁⟩ : HeckeGen n) :: ((⟨i⟩ : HeckeGen n) ::
      ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₁))) ++
      ([(⟨i₁⟩ : HeckeGen n)] ++ S))
    ([(⟨i₂⟩ : HeckeGen n), ⟨i₁⟩, ⟨i⟩] ++ ((⟨i₂⟩ : HeckeGen n) ::
      ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₁)) ++ S)
    c hc (by first
      | simp only [bsWord₁, bsWord₂, hd, hd1, descWord_self, List.cons_append,
          List.nil_append, List.append_assoc, List.append_nil]
      | rfl) (by first
      | simp only [bsWord₁, bsWord₂, hd, hd1, descWord_self, List.cons_append,
          List.nil_append, List.append_assoc, List.append_nil]
      | rfl) (fun q hq => hne2 q hq _)
  have v5 := monicStep hn hp (farCommRelation i i₂)
    (farCommRelation_mem hn hp (by omega))
    (BokutShiaoBraid.far_hrel i₂ i)
    (farCommRelation_lm i i₂ (by omega))
    (by simp [hne2i]) L₁ L₂
    [(⟨i₂⟩ : HeckeGen n), ⟨i₁⟩]
    ((⟨i₁⟩ : HeckeGen n) :: (descWord i₂ j₁ ++ S))
    ([(⟨i₂⟩ : HeckeGen n), ⟨i₁⟩, ⟨i⟩] ++ ((⟨i₂⟩ : HeckeGen n) ::
      ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₁)) ++ S)
    ([(⟨i₂⟩ : HeckeGen n), ⟨i₁⟩, ⟨i₂⟩] ++ ((⟨i⟩ : HeckeGen n) ::
      ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₁)) ++ S)
    c hc (by first
      | simp only [bsWord₁, bsWord₂, hd, hd1, descWord_self, List.cons_append,
          List.nil_append, List.append_assoc, List.append_nil]
      | rfl) (by first
      | simp only [bsWord₁, bsWord₂, hd, hd1, descWord_self, List.cons_append,
          List.nil_append, List.append_assoc, List.append_nil]
      | rfl) (fun q hq => hne2 q hq _)
  have hend : ([(⟨i₂⟩ : HeckeGen n), ⟨i₁⟩, ⟨i₂⟩] ++ ((⟨i⟩ : HeckeGen n) ::
      ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₁)) ++ S)
      = [(⟨i₂⟩ : HeckeGen n), ⟨i₁⟩, ⟨i₂⟩] ++ (descWord i j₁ ++ S) := by
    rw [hd]; simp only [List.cons_append, List.nil_append, List.append_assoc]
  rw [← hend]
  exact ((((((MultiStepReduction.refl _).step v1).step v2).step v3).step
    v4).step v5)

/-- The word both lineages reach, where the element vanishes. This is
`bsWord₂ i₂ i₁ (j₂ − 1) ++ descWord i j₁` at `j₂ = i₁`, where `j₂ − 1` is `i₂`
and `descWord i₂ i₂` is a single letter. -/
def WGt₁ (i i₁ i₂ j₁ : Fin n) : Monomial (HeckeGen n) :=
  [(⟨i₂⟩ : HeckeGen n), ⟨i₁⟩, ⟨i₂⟩] ++ descWord i j₁

-- One uniform tactic discharges all eighteen word identities below. Which of
-- its rewrites fire varies by call site -- `bsWord₂`, `hd12` and `descWord_self`
-- are each needed at some and idle at others -- so the unused-argument linter
-- is off for this declaration rather than the tactic being split eighteen ways.
-- The `| rfl` fallback is likewise reachable only at some of them.
set_option linter.unusedSimpArgs false in
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
/-- **The whole `a > b` chain at `b = 1`**, nine steps, `T0` to a two-term
element whose entries are equal and oppositely signed.

Five steps on the first term, four on the second. Every step is a `bsStep` or a
one-letter far-commutation `σᵢ σᵢ₋₂ → σᵢ₋₂ σᵢ`; there is **no quadratic step**,
so neither term ever splits and no coefficient moves — the two terms keep the
`1` and `−1` they start with, which is what makes the meeting a cancellation.

The fourth step of the second lineage is `bokutShiaoRelation i₂ i₁ i₂`, whose
bottom equals the pair's lower index. That is the rule the engine's trace names
`Y`: it shares a leading word with Yang–Baxter and differs by a sign, so the
monic Bokut–Shiao form is the one that applies — §4al makes the same move one
level down for `quadPair`.

Every collision hypothesis is a **head**. The first lineage's words open `σᵢ`
or `σᵢ₋₂` and the second's open `σᵢ₋₁`; once the first has finished, the word
it parks on opens `σᵢ₋₂`, still against `σᵢ₋₁`. -/
theorem sPolyChain_gt₁ (hn : 0 < n) (hp : HeckeParams) {i i₁ i₂ j₁ j₂ : Fin n}
    (h₁ : i₁.val + 1 = i.val) (h₂ : i₂.val + 1 = i₁.val)
    (hj₁ : j₁.val ≤ i₂.val) (hj₂i₁ : j₂ = i₁) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T0 i i₁ j₁ j₂)
      (AlgElement.ofTerms
        [(WGt₁ i i₁ i₂ j₁, (1 : ℝ)), (WGt₁ i i₁ i₂ j₁, -1)]) := by
  have hne21 : (⟨i₂⟩ : HeckeGen n) ≠ ⟨i₁⟩ := heckeGen_ne_of_val_ne (by omega)
  have hne2i : (⟨i₂⟩ : HeckeGen n) ≠ ⟨i⟩ := heckeGen_ne_of_val_ne (by omega)
  have hne1i : (⟨i₁⟩ : HeckeGen n) ≠ ⟨i⟩ := heckeGen_ne_of_val_ne (by omega)
  -- `descWord i j₁` peeled twice: every word below is built from these
  have hd1 : descWord i₁ j₁ = (⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₁ :=
    descWord_cons_le (i' := i₂) (i := i₁) (j := j₁) h₂ (by omega)
  have hd : descWord i j₁
      = (⟨i⟩ : HeckeGen n) :: ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₁) := by
    rw [descWord_cons_le (i' := i₁) (i := i) (j := j₁) h₁ (by omega), hd1]
  have hd12 : descWord i₁ i₂ = [(⟨i₁⟩ : HeckeGen n), ⟨i₂⟩] := by
    rw [descWord_cons_le (i' := i₂) (i := i₁) (j := i₂) h₂ (by omega),
      descWord_self]
  -- the first lineage's whole opening, at `S = []` -- this is `vOpen`'s real
  -- call site, and `b = 1` is exactly its empty-trailing-context case
  have vall := vOpen hn hp h₁ h₂ hj₁ 1 one_ne_zero []
    [(U0 i i₁ j₁ j₂, (-1 : ℝ))] []
    (fun q hq X => by
      simp only [List.nil_append, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hq
      subst hq
      rw [U0_eq_gt₁ hj₂i₁]
      simp only [List.cons_append, List.nil_append]
      intro hcon
      exact hne1i (List.cons.inj hcon).1)
    (fun q hq X => by
      simp only [List.nil_append, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hq
      subst hq
      rw [U0_eq_gt₁ hj₂i₁]
      simp only [List.cons_append, List.nil_append]
      intro hcon
      exact hne21 (List.cons.inj hcon).1.symm)
  simp only [List.append_nil] at vall
  -- the second lineage's first block: `bsStep` at (i₂, i₁, j₁), then the σᵢ₋₂
  -- it emits transports left past the one-letter run [σᵢ].  `gtBlock`'s real
  -- call site; at b = 1 the run is a single letter, and for b ≥ 2 the later
  -- blocks are the same lemma with longer runs.
  have ublk := gtBlock hn hp h₂ hj₁ (-1) (by norm_num)
    [(WGt₁ i i₁ i₂ j₁, (1 : ℝ))] []
    [(⟨i₁⟩ : HeckeGen n)] [(⟨i⟩ : HeckeGen n)] [(⟨i⟩ : HeckeGen n)]
    (fun y hy => by
      simp only [List.mem_singleton] at hy
      subst hy
      show i₂.val + 1 < i.val
      omega)
    (fun q hq => by
      simp only [List.append_nil, List.map_cons, List.map_nil,
        List.mem_cons, List.not_mem_nil, or_false] at hq
      subst hq
      rw [WGt₁]
      simp only [List.cons_append, List.nil_append]
      intro hcon
      exact hne21 (List.cons.inj hcon).1)
    -- `A = [σᵢ₋₁]` is non-empty, so the transported word opens `σᵢ₋₁` for
    -- EVERY split of the run -- no case analysis on `u`, `v` is needed
    (fun _ _ _ _ q hq => by
      simp only [List.append_nil, List.map_cons, List.map_nil,
        List.mem_cons, List.not_mem_nil, or_false] at hq
      subst hq
      rw [WGt₁]
      simp only [List.cons_append, List.nil_append]
      intro hcon
      exact hne21 (List.cons.inj hcon).1)
  have u3 := bsStep (i' := i₁) (i := i) (j := j₁) hn hp h₁ (by omega)
    [([(⟨i₂⟩ : HeckeGen n), ⟨i₁⟩, ⟨i₂⟩] ++ descWord i j₁, (1 : ℝ))] []
    ([(⟨i₁⟩ : HeckeGen n), ⟨i₂⟩]) ([])
    ([(⟨i₁⟩ : HeckeGen n)] ++ ((⟨i₂⟩ : HeckeGen n) :: ((⟨i⟩ : HeckeGen n) :: ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₁))) ++ [(⟨i⟩ : HeckeGen n)])
    ([(⟨i₁⟩ : HeckeGen n), ⟨i₂⟩] ++ ((⟨i₁⟩ : HeckeGen n) :: ((⟨i⟩ : HeckeGen n) :: ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₁))))
    (-1) (by norm_num)
    (by first
      | simp only [bsWord₁, bsWord₂, hd, hd1, hd12, descWord_self,
          List.cons_append, List.nil_append, List.append_assoc,
          List.append_nil]
      | rfl)
    (by first
      | simp only [bsWord₁, bsWord₂, hd, hd1, hd12, descWord_self,
          List.cons_append, List.nil_append, List.append_assoc,
          List.append_nil]
      | rfl)
    (fun q hq => by
      simp only [List.nil_append, List.append_nil, List.map_cons,
        List.map_nil, List.mem_cons, List.not_mem_nil, or_false] at hq
      subst hq
      try simp only [hd, List.cons_append, List.nil_append,
        List.append_assoc]
      intro hcon
      exact hne21 (List.cons.inj hcon).1)
  have u4 := bsStep (i' := i₂) (i := i₁) (j := i₂) hn hp h₂ (le_refl _)
    [([(⟨i₂⟩ : HeckeGen n), ⟨i₁⟩, ⟨i₂⟩] ++ descWord i j₁, (1 : ℝ))] []
    ([]) ((⟨i⟩ : HeckeGen n) :: ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₁))
    ([(⟨i₁⟩ : HeckeGen n), ⟨i₂⟩] ++ ((⟨i₁⟩ : HeckeGen n) :: ((⟨i⟩ : HeckeGen n) :: ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₁))))
    ([(⟨i₂⟩ : HeckeGen n), ⟨i₁⟩, ⟨i₂⟩] ++ descWord i j₁)
    (-1) (by norm_num)
    (by first
      | simp only [bsWord₁, bsWord₂, hd, hd1, hd12, descWord_self,
          List.cons_append, List.nil_append, List.append_assoc,
          List.append_nil]
      | rfl)
    (by first
      | simp only [bsWord₁, bsWord₂, hd, hd1, hd12, descWord_self,
          List.cons_append, List.nil_append, List.append_assoc,
          List.append_nil]
      | rfl)
    (fun q hq => by
      simp only [List.nil_append, List.append_nil, List.map_cons,
        List.map_nil, List.mem_cons, List.not_mem_nil, or_false] at hq
      subst hq
      try simp only [hd, List.cons_append, List.nil_append,
        List.append_assoc]
      intro hcon
      exact hne21 (List.cons.inj hcon).1)
  rw [T0, V0_eq_gt₁ h₁ hj₂i₁, U0_eq_gt₁ hj₂i₁, WGt₁]
  rw [U0_eq_gt₁ hj₂i₁] at vall
  simp only [hd, hd1, bsWord₁, WGt₁, List.cons_append, List.nil_append,
    List.append_assoc] at vall ublk u3 u4 ⊢
  exact ((vall.trans ublk).step u3).step u4

/-- **The `a > b` S-polynomial resolves to zero at `b = 1`.** The two entries
`sPolyChain_gt₁` lands on are the same word with opposite signs, so they
contribute nothing and the element is zero.

They are **adjacent**, which is why this is `ofTerms_cancel_pair` and not
`CornerLe`'s `ofTerms_cancel_split`: there, `trio`'s quadratic step emits each
lineage's `h`-weighted word immediately before its plain one, so the two
cancelling entries are separated by two survivors. Here nothing splits, so
nothing sits between them — and nothing survives. -/
theorem sPoly_zero_gt₁ {n : ℕ} (i i₁ i₂ j₁ : Fin n) :
    AlgElement.CoeffEq
      (AlgElement.ofTerms
        [(WGt₁ i i₁ i₂ j₁, (1 : ℝ)), (WGt₁ i i₁ i₂ j₁, -1)])
      (AlgElement.ofTerms ([] : List (Monomial (HeckeGen n) × ℝ))) := by
  have h := ofTerms_cancel_pair (WGt₁ i i₁ i₂ j₁) (1 : ℝ) [] []
  simpa using h

/-! ### `b = 2`: one block on the first lineage, two on the second

`b = 2` means `j₂ = i₂`, which makes `descWord i j₂` three letters and
`descWord i₁ j₂` two. Fifteen steps — eight on the first term, seven on the
second — which is `b² + 3b + 5` at `b = 2`, and again independent of `a`.

The first lineage is `vOpen` at `S = [σᵢ₋₂]` followed by **one** `gtBlock`; the
second is **two** `gtBlock`s followed by two bare `bsStep`s. That is the general
shape `hecke_agtb_lineage_schedule.py` measures — `b` blocks per lineage plus
two trailing B-only steps on the second — with the first lineage's opening block
absorbed into `vOpen`, which is why only `b − 1` of them appear there.

The order below is **not** deg-lex's. At `a = 3` — the `a = b + 1` case, where
`descWord i₃ j₁` is a single letter — the engine's first-redex rule interleaves
the last block's two moved letters differently, which is the exception the probe
records. `MultiStepReduction` does not require deg-lex order, only that every
step is applicable, so the schedule below covers `a = 3` too: its hypothesis is
`j₁ ≤ i₃`, i.e. `a ≥ 3`, with equality allowed. -/

/-- The word both lineages reach at `b = 2`. This is
`bsWord₂ i₂ i₁ (j₂ − 1) ++ descWord i j₁` at `j₂ = i₂`, where `j₂ − 1` is `i₃`
and `descWord i₂ i₃` is the two letters `σᵢ₋₂ σᵢ₋₃`. -/
def WGt₂ (i i₁ i₂ i₃ j₁ : Fin n) : Monomial (HeckeGen n) :=
  [(⟨i₂⟩ : HeckeGen n), ⟨i₁⟩, ⟨i₂⟩, ⟨i₃⟩] ++ descWord i j₁

/-- **`V0` at `b = 2`.** `descWord i j₂` is `[σᵢ, σᵢ₋₁, σᵢ₋₂]`, so the term is
`vOpen`'s source with the one-letter trailing context `S = [σᵢ₋₂]`. -/
theorem V0_eq_gt₂ {i i₁ i₂ j₁ j₂ : Fin n} (h₁ : i₁.val + 1 = i.val)
    (h₂ : i₂.val + 1 = i₁.val) (hj₂i₂ : j₂ = i₂) :
    V0 i i₁ j₁ j₂
      = descWord i j₁ ++ ([(⟨i₁⟩ : HeckeGen n), ⟨i⟩, ⟨i₁⟩]
          ++ [(⟨i₂⟩ : HeckeGen n)]) := by
  subst hj₂i₂
  rw [V0, descWord_cons_le (i' := i₁) (i := i) (j := j₂) h₁ (by omega),
    descWord_cons_le (i' := j₂) (i := i₁) (j := j₂) h₂ (by omega),
    descWord_self]
  simp only [List.cons_append, List.nil_append]

/-- **`U0` at `b = 2`.** `descWord i₁ j₂` is the two letters `σᵢ₋₁ σᵢ₋₂`. -/
theorem U0_eq_gt₂ {i i₁ i₂ j₁ j₂ : Fin n} (h₂ : i₂.val + 1 = i₁.val)
    (hj₂i₂ : j₂ = i₂) :
    U0 i i₁ j₁ j₂
      = [(⟨i₁⟩ : HeckeGen n)] ++ (descWord i j₁
          ++ ([(⟨i₁⟩ : HeckeGen n), ⟨i₂⟩] ++ [(⟨i⟩ : HeckeGen n)])) := by
  subst hj₂i₂
  rw [U0, descWord_cons_le (i' := j₂) (i := i₁) (j := j₂) h₂ (by omega),
    descWord_self]

-- As for `sPolyChain_gt₁`: one uniform tactic discharges every word identity
-- below, and which of its rewrites fire varies by call site, so the
-- unused-argument linters are off for the declaration rather than the tactic
-- being split per call.
set_option linter.unusedSimpArgs false in
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
/-- **The whole `a > b` chain at `b = 2`**, fifteen steps, `T0` to a two-term
element whose entries are equal and oppositely signed.

Eight steps on the first term (`vOpen`'s five, then one block's three), seven on
the second (two blocks of two and three, then the two closing Bokut–Shiao
steps). As at `b = 1` there is **no quadratic step**, so neither term splits and
the `1` / `−1` they start with survive to the meeting.

Every collision hypothesis is a **head**: the first lineage's words open `σᵢ` or
`σᵢ₋₂`, the second's open `σᵢ₋₁`, and the word the first parks on opens
`σᵢ₋₂`. -/
theorem sPolyChain_gt₂ (hn : 0 < n) (hp : HeckeParams)
    {i i₁ i₂ i₃ j₁ j₂ : Fin n}
    (h₁ : i₁.val + 1 = i.val) (h₂ : i₂.val + 1 = i₁.val)
    (h₃ : i₃.val + 1 = i₂.val)
    (hj₁ : j₁.val ≤ i₃.val) (hj₂i₂ : j₂ = i₂) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T0 i i₁ j₁ j₂)
      (AlgElement.ofTerms
        [(WGt₂ i i₁ i₂ i₃ j₁, (1 : ℝ)), (WGt₂ i i₁ i₂ i₃ j₁, -1)]) := by
  have hne21 : (⟨i₂⟩ : HeckeGen n) ≠ ⟨i₁⟩ := heckeGen_ne_of_val_ne (by omega)
  have hne1i : (⟨i₁⟩ : HeckeGen n) ≠ ⟨i⟩ := heckeGen_ne_of_val_ne (by omega)
  -- `descWord i j₁` peeled three times: every word below is built from these
  have hd2 : descWord i₂ j₁ = (⟨i₂⟩ : HeckeGen n) :: descWord i₃ j₁ :=
    descWord_cons_le (i' := i₃) (i := i₂) (j := j₁) h₃ (by omega)
  have hd1 : descWord i₁ j₁
      = (⟨i₁⟩ : HeckeGen n) :: ((⟨i₂⟩ : HeckeGen n) :: descWord i₃ j₁) := by
    rw [descWord_cons_le (i' := i₂) (i := i₁) (j := j₁) h₂ (by omega), hd2]
  have hd : descWord i j₁
      = (⟨i⟩ : HeckeGen n) :: ((⟨i₁⟩ : HeckeGen n) ::
          ((⟨i₂⟩ : HeckeGen n) :: descWord i₃ j₁)) := by
    rw [descWord_cons_le (i' := i₁) (i := i) (j := j₁) h₁ (by omega), hd1]
  have hd23 : descWord i₂ i₃ = [(⟨i₂⟩ : HeckeGen n), ⟨i₃⟩] := by
    rw [descWord_cons_le (i' := i₃) (i := i₂) (j := i₃) h₃ (by omega),
      descWord_self]
  have hd13 : descWord i₁ i₃
      = [(⟨i₁⟩ : HeckeGen n), ⟨i₂⟩, ⟨i₃⟩] := by
    rw [descWord_cons_le (i' := i₂) (i := i₁) (j := i₃) h₂ (by omega), hd23]
  -- the first lineage's opening, at `S = [σᵢ₋₂]` -- the one-letter trailing
  -- context is exactly what `vOpen`'s generality was stated for
  have vall := vOpen (j₁ := j₁) hn hp h₁ h₂ (by omega) 1 one_ne_zero []
    [(U0 i i₁ j₁ j₂, (-1 : ℝ))] [(⟨i₂⟩ : HeckeGen n)]
    (fun q hq X => by
      simp only [List.nil_append, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hq
      subst hq
      rw [U0_eq_gt₂ h₂ hj₂i₂]
      simp only [List.cons_append, List.nil_append, List.singleton_append]
      intro hcon
      exact hne1i (List.cons.inj hcon).1)
    (fun q hq X => by
      simp only [List.nil_append, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hq
      subst hq
      rw [U0_eq_gt₂ h₂ hj₂i₂]
      simp only [List.cons_append, List.nil_append, List.singleton_append]
      intro hcon
      exact hne21 (List.cons.inj hcon).1.symm)
  -- the first lineage's ONE block: `bsStep` at (i₃, i₂, j₁), then the σᵢ₋₃ it
  -- emits transports left past the two-letter run [σᵢ, σᵢ₋₁]
  have vblk := gtBlock hn hp h₃ hj₁ 1 one_ne_zero []
    [(U0 i i₁ j₁ j₂, (-1 : ℝ))]
    [(⟨i₂⟩ : HeckeGen n), ⟨i₁⟩, ⟨i₂⟩] [(⟨i⟩ : HeckeGen n), ⟨i₁⟩] []
    (fun y hy => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hy
      rcases hy with rfl | rfl
      · show i₃.val + 1 < i.val
        omega
      · show i₃.val + 1 < i₁.val
        omega)
    (fun q hq => by
      simp only [List.nil_append, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hq
      subst hq
      rw [U0_eq_gt₂ h₂ hj₂i₂]
      simp only [List.cons_append, List.nil_append, List.singleton_append]
      intro hcon
      exact hne21 (List.cons.inj hcon).1.symm)
    -- `A = [σᵢ₋₂, σᵢ₋₁, σᵢ₋₂]` is non-empty, so every split of the run leaves
    -- a word opening `σᵢ₋₂` -- no case analysis on `u`, `v` is needed
    (fun _ _ _ _ q hq => by
      simp only [List.nil_append, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hq
      subst hq
      rw [U0_eq_gt₂ h₂ hj₂i₂]
      simp only [List.cons_append, List.nil_append, List.singleton_append]
      intro hcon
      exact hne21 (List.cons.inj hcon).1.symm)
  -- the second lineage's two blocks, run against the word the first parked on
  have ublk1 := gtBlock (j₁ := j₁) hn hp h₂ (by omega) (-1) (by norm_num)
    [(WGt₂ i i₁ i₂ i₃ j₁, (1 : ℝ))] []
    [(⟨i₁⟩ : HeckeGen n)] [(⟨i⟩ : HeckeGen n)]
    [(⟨i₂⟩ : HeckeGen n), ⟨i⟩]
    (fun y hy => by
      simp only [List.mem_singleton] at hy
      subst hy
      show i₂.val + 1 < i.val
      omega)
    (fun q hq => by
      simp only [List.append_nil, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hq
      subst hq
      rw [WGt₂]
      simp only [List.cons_append, List.nil_append]
      intro hcon
      exact hne21 (List.cons.inj hcon).1)
    (fun _ _ _ _ q hq => by
      simp only [List.append_nil, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hq
      subst hq
      rw [WGt₂]
      simp only [List.cons_append, List.nil_append]
      intro hcon
      exact hne21 (List.cons.inj hcon).1)
  have ublk2 := gtBlock hn hp h₃ hj₁ (-1) (by norm_num)
    [(WGt₂ i i₁ i₂ i₃ j₁, (1 : ℝ))] []
    [(⟨i₁⟩ : HeckeGen n), ⟨i₂⟩] [(⟨i⟩ : HeckeGen n), ⟨i₁⟩]
    [(⟨i⟩ : HeckeGen n)]
    (fun y hy => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hy
      rcases hy with rfl | rfl
      · show i₃.val + 1 < i.val
        omega
      · show i₃.val + 1 < i₁.val
        omega)
    (fun q hq => by
      simp only [List.append_nil, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hq
      subst hq
      rw [WGt₂]
      simp only [List.cons_append, List.nil_append]
      intro hcon
      exact hne21 (List.cons.inj hcon).1)
    (fun _ _ _ _ q hq => by
      simp only [List.append_nil, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hq
      subst hq
      rw [WGt₂]
      simp only [List.cons_append, List.nil_append]
      intro hcon
      exact hne21 (List.cons.inj hcon).1)
  -- the two closing Bokut-Shiao steps, neither of which emits a transport
  have u5 := bsStep (i' := i₁) (i := i) (j := j₁) hn hp h₁ (by omega)
    [(WGt₂ i i₁ i₂ i₃ j₁, (1 : ℝ))] []
    [(⟨i₁⟩ : HeckeGen n), ⟨i₂⟩, ⟨i₃⟩] []
    ([(⟨i₁⟩ : HeckeGen n), ⟨i₂⟩] ++ ((⟨i₃⟩ : HeckeGen n) ::
      ([(⟨i⟩ : HeckeGen n), ⟨i₁⟩] ++ ((⟨i₂⟩ : HeckeGen n) ::
        (descWord i₃ j₁ ++ [(⟨i⟩ : HeckeGen n)])))))
    ([(⟨i₁⟩ : HeckeGen n), ⟨i₂⟩, ⟨i₃⟩, ⟨i₁⟩] ++ ((⟨i⟩ : HeckeGen n) ::
      ((⟨i₁⟩ : HeckeGen n) :: ((⟨i₂⟩ : HeckeGen n) :: descWord i₃ j₁))))
    (-1) (by norm_num)
    (by first
      | simp only [bsWord₁, bsWord₂, hd, hd1, hd2, hd13, hd23, descWord_self,
          List.cons_append, List.nil_append, List.append_assoc, List.append_nil]
      | rfl)
    (by first
      | simp only [bsWord₁, bsWord₂, hd, hd1, hd2, hd13, hd23, descWord_self,
          List.cons_append, List.nil_append, List.append_assoc, List.append_nil]
      | rfl)
    (fun q hq => by
      simp only [List.append_nil, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hq
      subst hq
      rw [WGt₂]
      simp only [List.cons_append, List.nil_append]
      intro hcon
      exact hne21 (List.cons.inj hcon).1)
  have u6 := bsStep (i' := i₂) (i := i₁) (j := i₃) hn hp h₂ (by omega)
    [(WGt₂ i i₁ i₂ i₃ j₁, (1 : ℝ))] []
    [] ((⟨i⟩ : HeckeGen n) :: ((⟨i₁⟩ : HeckeGen n) ::
      ((⟨i₂⟩ : HeckeGen n) :: descWord i₃ j₁)))
    ([(⟨i₁⟩ : HeckeGen n), ⟨i₂⟩, ⟨i₃⟩, ⟨i₁⟩] ++ ((⟨i⟩ : HeckeGen n) ::
      ((⟨i₁⟩ : HeckeGen n) :: ((⟨i₂⟩ : HeckeGen n) :: descWord i₃ j₁))))
    ([(⟨i₂⟩ : HeckeGen n), ⟨i₁⟩, ⟨i₂⟩, ⟨i₃⟩] ++ ((⟨i⟩ : HeckeGen n) ::
      ((⟨i₁⟩ : HeckeGen n) :: ((⟨i₂⟩ : HeckeGen n) :: descWord i₃ j₁))))
    (-1) (by norm_num)
    (by first
      | simp only [bsWord₁, bsWord₂, hd, hd1, hd2, hd13, hd23, descWord_self,
          List.cons_append, List.nil_append, List.append_assoc, List.append_nil]
      | rfl)
    (by first
      | simp only [bsWord₁, bsWord₂, hd, hd1, hd2, hd13, hd23, descWord_self,
          List.cons_append, List.nil_append, List.append_assoc, List.append_nil]
      | rfl)
    (fun q hq => by
      simp only [List.append_nil, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hq
      subst hq
      rw [WGt₂]
      simp only [List.cons_append, List.nil_append]
      intro hcon
      exact hne21 (List.cons.inj hcon).1)
  rw [T0, V0_eq_gt₂ h₁ h₂ hj₂i₂, U0_eq_gt₂ h₂ hj₂i₂, WGt₂]
  rw [U0_eq_gt₂ h₂ hj₂i₂] at vall vblk
  simp only [hd, hd1, hd2, hd13, hd23, bsWord₁, WGt₂, List.cons_append,
    List.nil_append, List.append_assoc,
    List.append_nil] at vall vblk ublk1 ublk2 u5 u6 ⊢
  exact ((((vall.trans vblk).trans ublk1).trans ublk2).step u5).step u6

/-- **The `a > b` S-polynomial resolves to zero at `b = 2`.** Same cancellation
as at `b = 1`: the two entries are the same word with opposite signs and are
adjacent, so nothing survives. -/
theorem sPoly_zero_gt₂ {n : ℕ} (i i₁ i₂ i₃ j₁ : Fin n) :
    AlgElement.CoeffEq
      (AlgElement.ofTerms
        [(WGt₂ i i₁ i₂ i₃ j₁, (1 : ℝ)), (WGt₂ i i₁ i₂ i₃ j₁, -1)])
      (AlgElement.ofTerms ([] : List (Monomial (HeckeGen n) × ℝ))) := by
  have h := ofTerms_cancel_pair (WGt₂ i i₁ i₂ i₃ j₁) (1 : ℝ) [] []
  simpa using h

/-! ### Every `b ≥ 2`, in one chain

`vOpen` + `gtRun` on the first lineage, `gtRun` + two `bsStep`s on the second.
No induction is written here — `gtRun` carries it — and no step count appears:
the chain is four lemma applications whatever `b` is, which is the point of the
block decomposition.

`b = 1` is **not** covered and cannot be: there the first lineage's run
`descWord i₂ j₂` is *empty* (`j₂ = i₁ > i₂`), so `vOpen` already lands on the
meeting word and `gtRun`, whose run has `k + 1 ≥ 1` letters, has nothing to do.
That case is `sPolyChain_gt₁`. -/

/-- The word both lineages reach, at any `b`: `bsWord₂ i₂ i₁ (j₂ − 1)` followed
by `descWord i j₁`, with `j₂'` standing for `j₂ − 1`. `WGt₁` and `WGt₂` are its
`b = 1` and `b = 2` shapes written out. -/
def WGt (i i₁ i₂ j₁ j₂' : Fin n) : Monomial (HeckeGen n) :=
  bsWord₂ i₂ i₁ j₂' ++ descWord i j₁

set_option linter.unusedSimpArgs false in
/-- **The `a > b` chain at every `b ≥ 2`**, `T0` to a two-term element whose
entries are equal and oppositely signed.

`hb : j₂ ≤ i₂` is `b ≥ 2`; `hj₁ : j₁ ≤ j₂ − 1` is `a > b`, the corner's own
hypothesis, and it is what gives the last block of each run its floor room.
Nothing constrains `a` beyond that, which is the measured `a`-independence of
this corner.

At `b = 2` this is `sPolyChain_gt₂`, proved separately first: `gtRun` was
written *after* that concrete case, so that the induction step was designed
against words that had already been checked against the engine. -/
theorem sPolyChain_gt (hn : 0 < n) (hp : HeckeParams)
    {i i₁ i₂ j₁ j₂ j₂' : Fin n}
    (h₁ : i₁.val + 1 = i.val) (h₂ : i₂.val + 1 = i₁.val)
    (hj₂' : j₂'.val + 1 = j₂.val) (hb : j₂.val ≤ i₂.val)
    (hj₁ : j₁.val ≤ j₂'.val) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T0 i i₁ j₁ j₂)
      (AlgElement.ofTerms
        [(WGt i i₁ i₂ j₁ j₂', (1 : ℝ)), (WGt i i₁ i₂ j₁ j₂', -1)]) := by
  have hne21 : (⟨i₂⟩ : HeckeGen n) ≠ ⟨i₁⟩ := heckeGen_ne_of_val_ne (by omega)
  have hne1i : (⟨i₁⟩ : HeckeGen n) ≠ ⟨i⟩ := heckeGen_ne_of_val_ne (by omega)
  have hi₂1 : 1 ≤ i₂.val := by omega
  have hi₂n : i₂.val < n := i₂.isLt
  obtain ⟨i₃, h₃⟩ : ∃ i₃ : Fin n, i₃.val + 1 = i₂.val :=
    ⟨⟨i₂.val - 1, by omega⟩, by show i₂.val - 1 + 1 = i₂.val; omega⟩
  -- the six peels every word below is built from
  have hd1j1 : descWord i₁ j₁ = (⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₁ :=
    descWord_cons_le (i' := i₂) (i := i₁) (j := j₁) h₂ (by omega)
  have hdIj1 : descWord i j₁
      = (⟨i⟩ : HeckeGen n) :: ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₁) := by
    rw [descWord_cons_le (i' := i₁) (i := i) (j := j₁) h₁ (by omega), hd1j1]
  have hdIi1 : descWord i i₁ = [(⟨i⟩ : HeckeGen n), ⟨i₁⟩] := by
    rw [descWord_cons_le (i' := i₁) (i := i) (j := i₁) h₁ (by omega),
      descWord_self]
  have hdIj2 : descWord i j₂
      = (⟨i⟩ : HeckeGen n) :: ((⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₂) := by
    rw [descWord_cons_le (i' := i₁) (i := i) (j := j₂) h₁ (by omega),
      descWord_cons_le (i' := i₂) (i := i₁) (j := j₂) h₂ (by omega)]
  have hd1j2 : descWord i₁ j₂ = (⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₂ :=
    descWord_cons_le (i' := i₂) (i := i₁) (j := j₂) h₂ (by omega)
  have hd1j2' : descWord i₁ j₂' = (⟨i₁⟩ : HeckeGen n) :: descWord i₂ j₂' :=
    descWord_cons_le (i' := i₂) (i := i₁) (j := j₂') h₂ (by omega)
  have hd2j2' : descWord i₂ j₂' = (⟨i₂⟩ : HeckeGen n) :: descWord i₃ j₂' :=
    descWord_cons_le (i' := i₃) (i := i₂) (j := j₂') h₃ (by omega)
  -- the first lineage: `vOpen` at `S = descWord i₂ j₂`, then its run
  have vall := vOpen (j₁ := j₁) hn hp h₁ h₂ (by omega) 1 one_ne_zero []
    [(U0 i i₁ j₁ j₂, (-1 : ℝ))] (descWord i₂ j₂)
    (fun q hq X => by
      simp only [List.nil_append, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hq
      subst hq
      rw [U0]
      simp only [List.cons_append, List.nil_append, List.singleton_append]
      intro hcon
      exact hne1i (List.cons.inj hcon).1)
    (fun q hq X => by
      simp only [List.nil_append, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hq
      subst hq
      rw [U0]
      simp only [List.cons_append, List.nil_append, List.singleton_append]
      intro hcon
      exact hne21 (List.cons.inj hcon).1.symm)
  have vrun := gtRun hn hp hj₂' hj₁ 1 one_ne_zero []
    [(U0 i i₁ j₁ j₂, (-1 : ℝ))] (⟨i₂⟩ : HeckeGen n)
    (fun q hq X => by
      simp only [List.nil_append, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hq
      subst hq
      rw [U0]
      simp only [List.cons_append, List.nil_append, List.singleton_append]
      intro hcon
      exact hne21 (List.cons.inj hcon).1.symm)
    (i₂.val - j₂.val) i₂ i₃ [(⟨i₁⟩ : HeckeGen n), ⟨i₂⟩] (descWord i i₁) []
    (by omega) h₃
    (by rw [hdIi1, hdIj1]; simp only [List.cons_append, List.nil_append])
    (fun u hu => by have := descWord_index_ge hu; omega)
  -- the second lineage: its run, then the two closing Bokut-Shiao steps
  have urun := gtRun hn hp hj₂' hj₁ (-1) (by norm_num)
    [(WGt i i₁ i₂ j₁ j₂', (1 : ℝ))] [] (⟨i₁⟩ : HeckeGen n)
    (fun q hq X => by
      simp only [List.append_nil, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hq
      subst hq
      rw [WGt, bsWord₂]
      simp only [List.cons_append, List.nil_append]
      intro hcon
      exact hne21 (List.cons.inj hcon).1)
    (i₁.val - j₂.val) i₁ i₂ [] [(⟨i⟩ : HeckeGen n)] [(⟨i⟩ : HeckeGen n)]
    (by omega) h₂
    (by rw [hdIj1, hd1j1]; simp only [List.cons_append, List.nil_append,
      List.singleton_append])
    (fun u hu => by
      simp only [List.mem_singleton] at hu
      subst hu
      show i₁.val < i.val
      omega)
  have u1 := bsStep (i' := i₁) (i := i) (j := j₁) hn hp h₁ (by omega)
    [(WGt i i₁ i₂ j₁ j₂', (1 : ℝ))] []
    (descWord i₁ j₂') []
    ((⟨i₁⟩ : HeckeGen n) :: ([] ++ (descWord i₂ j₂' ++
      (descWord i j₁ ++ [(⟨i⟩ : HeckeGen n)]))))
    (descWord i₁ j₂' ++ ((⟨i₁⟩ : HeckeGen n) :: ((⟨i⟩ : HeckeGen n) ::
      descWord i₁ j₁)))
    (-1) (by norm_num)
    (by rw [hd1j2', bsWord₁]
        simp only [List.cons_append, List.nil_append, List.append_assoc,
          List.append_nil])
    (by rw [bsWord₂]
        simp only [List.cons_append, List.nil_append, List.append_assoc,
          List.append_nil])
    (fun q hq => by
      simp only [List.append_nil, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hq
      subst hq
      rw [WGt, bsWord₂]
      simp only [List.cons_append, List.nil_append]
      intro hcon
      exact hne21 (List.cons.inj hcon).1)
  have u2 := bsStep (i' := i₂) (i := i₁) (j := j₂') hn hp h₂ (by omega)
    [(WGt i i₁ i₂ j₁ j₂', (1 : ℝ))] []
    [] ((⟨i⟩ : HeckeGen n) :: descWord i₁ j₁)
    (descWord i₁ j₂' ++ ((⟨i₁⟩ : HeckeGen n) :: ((⟨i⟩ : HeckeGen n) ::
      descWord i₁ j₁)))
    (WGt i i₁ i₂ j₁ j₂')
    (-1) (by norm_num)
    (by rw [bsWord₁]
        simp only [List.cons_append, List.nil_append, List.append_assoc,
          List.append_nil])
    (by rw [WGt, hdIj1, hd1j1]
        simp only [bsWord₂, List.cons_append, List.nil_append,
          List.append_assoc, List.append_nil])
    (fun q hq => by
      simp only [List.append_nil, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hq
      subst hq
      rw [WGt, bsWord₂, hd1j2']
      simp only [List.cons_append, List.nil_append]
      intro hcon
      exact hne21 (List.cons.inj hcon).1)
  rw [T0, V0, U0, WGt]
  -- `urun` already carries its second term written out, so `U0` is not there
  rw [U0] at vall vrun
  simp only [hdIj1, hd1j1, hdIi1, hdIj2, hd1j2, hd1j2', hd2j2', bsWord₁,
    bsWord₂, WGt, List.cons_append, List.nil_append, List.append_assoc,
    List.append_nil, List.singleton_append] at vall vrun urun u1 u2 ⊢
  exact (((vall.trans vrun).trans urun).step u1).step u2

/-- **The `a > b` S-polynomial resolves to zero at every `b ≥ 2`.** -/
theorem sPoly_zero_gt {n : ℕ} (i i₁ i₂ j₁ j₂' : Fin n) :
    AlgElement.CoeffEq
      (AlgElement.ofTerms
        [(WGt i i₁ i₂ j₁ j₂', (1 : ℝ)), (WGt i i₁ i₂ j₁ j₂', -1)])
      (AlgElement.ofTerms ([] : List (Monomial (HeckeGen n) × ℝ))) := by
  have h := ofTerms_cancel_pair (WGt i i₁ i₂ j₁ j₂') (1 : ℝ) [] []
  simpa using h

/-! ### The corner, in one statement -/

/-- **`WGt₁` is `WGt` at `b = 1`.** At `j₂ = i₁` the predecessor `j₂'` is `i₂`,
and `descWord i₂ i₂` is a single letter, so `bsWord₂ i₂ i₁ i₂` is exactly the
three letters `WGt₁` writes out. The two lineages meet at the same word in
both regimes; only its shape differs. -/
theorem WGt₁_eq (i i₁ i₂ j₁ : Fin n) :
    WGt₁ i i₁ i₂ j₁ = WGt i i₁ i₂ j₁ i₂ := by
  rw [WGt₁, WGt, bsWord₂, descWord_self]

/-- **The `a > b` corner, for every `a > b ≥ 1`.**

`hb : j₂ ≤ i₁` is `b ≥ 1`; `hj₁ : j₁ ≤ j₂ − 1` is `a > b`. Nothing else is
assumed — in particular nothing about `a`, which is the measured
`a`-independence of this corner.

The case split is on `b`, not on `a`: `sPolyChain_gt` for `b ≥ 2`, and
`sPolyChain_gt₁` for `b = 1`, where `j₂ > i₂` forces `j₂ = i₁` and the first
lineage's run is empty. -/
theorem sPolyChain_gt_all (hn : 0 < n) (hp : HeckeParams)
    {i i₁ i₂ j₁ j₂ j₂' : Fin n}
    (h₁ : i₁.val + 1 = i.val) (h₂ : i₂.val + 1 = i₁.val)
    (hj₂' : j₂'.val + 1 = j₂.val)
    (hb : j₂.val ≤ i₁.val) (hj₁ : j₁.val ≤ j₂'.val) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (T0 i i₁ j₁ j₂)
      (AlgElement.ofTerms
        [(WGt i i₁ i₂ j₁ j₂', (1 : ℝ)), (WGt i i₁ i₂ j₁ j₂', -1)]) := by
  rcases le_or_gt j₂.val i₂.val with h | h
  · exact sPolyChain_gt hn hp h₁ h₂ hj₂' h hj₁
  · have hj₂i₁ : j₂ = i₁ := Fin.ext (by omega)
    have hj₂'i₂ : j₂' = i₂ := Fin.ext (by omega)
    rw [hj₂'i₂, ← WGt₁_eq]
    exact sPolyChain_gt₁ hn hp h₁ h₂ (by omega) hj₂i₁

/-- **The `a > b` corner is closed.** The S-polynomial of the two Bokut–Shiao
rules at top `i − 1` with bottoms `j₁ < j₂ ≤ i − 1` reduces to an element that
is zero. Both halves are needed and neither is decoration: the reduction says
the completion procedure *reaches* the element, and the coefficient equality
says nothing is left when it gets there. -/
theorem sPoly_gt_resolves (hn : 0 < n) (hp : HeckeParams)
    {i i₁ i₂ j₁ j₂ j₂' : Fin n}
    (h₁ : i₁.val + 1 = i.val) (h₂ : i₂.val + 1 = i₁.val)
    (hj₂' : j₂'.val + 1 = j₂.val)
    (hb : j₂.val ≤ i₁.val) (hj₁ : j₁.val ≤ j₂'.val) :
    ∃ E : AlgElement (HeckeGen n) ℝ,
      MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
        (T0 i i₁ j₁ j₂) E
      ∧ AlgElement.CoeffEq E
          (AlgElement.ofTerms ([] : List (Monomial (HeckeGen n) × ℝ))) :=
  ⟨AlgElement.ofTerms
      [(WGt i i₁ i₂ j₁ j₂', (1 : ℝ)), (WGt i i₁ i₂ j₁ j₂', -1)],
    sPolyChain_gt_all hn hp h₁ h₂ hj₂' hb hj₁,
    sPoly_zero_gt i i₁ i₂ j₁ j₂'⟩

end CornerGt


/-! ## §4as  The corner against the criterion

`IsGrobnerShirshovBasis.overlap_resolves` asks, for each composition, for
`∃ nf, ReducesToNF … oc.spoly nf ∧ nf.isZero`. The five corner theorems give
something one step short of that: a chain out of `T0` ending coefficientwise
zero. Three things close the gap, and all three were already in the file —

* `CornerGeneral.oc_spoly_coeff`, which identifies `oc.spoly` with `T0` and is
  **regime-independent**: it relates neither depth to the other, asking only
  `j₁ ≤ i₁` and `j₂ ≤ i₁`;
* `reducesToZero_congr`, which carries the obligation across that `CoeffEq`;
* `isNormalForm_of_isZero`, since a zero element is trivially a normal form.

So the only new content here is the **case analysis**: which of the five
theorems applies at which depth, and the `Fin n` witnesses each needs. -/

namespace CornerCriterion

open CornerGeneral CornerLe CornerGt

variable {n : ℕ}

/-- **From a `T0` chain to the criterion's obligation.** Every corner theorem
ends `∃ E, T0 →* E ∧ CoeffEq E 0`; this is that, restated for `oc.spoly`. -/
theorem resolves_of_T0 (hn : 0 < n) (hp : HeckeParams) {i i₁ j₁ j₂ : Fin n}
    (h₁ : i₁.val + 1 = i.val) (hj₁ : j₁.val ≤ i₁.val) (hj₂ : j₂.val ≤ i₁.val)
    (h : ∃ E : AlgElement (HeckeGen n) ℝ,
      MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
        (T0 i i₁ j₁ j₂) E
      ∧ AlgElement.CoeffEq E
          (AlgElement.ofTerms ([] : List (Monomial (HeckeGen n) × ℝ)))) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (oc i i₁ j₁ j₂ h₁ hj₁ hj₂).spoly nf ∧ nf.isZero := by
  obtain ⟨E, hchain, hce⟩ := h
  have hz : E.isZero := by
    intro m
    have hm := hce m
    simpa [AlgElement.ofTerms] using hm
  exact reducesToZero_congr
    ⟨E, ⟨hchain, isNormalForm_of_isZero hz⟩, hz⟩
    (fun m => oc_spoly_coeff h₁ hj₁ hj₂ m)

/-- **Every Bokut–Shiao × Bokut–Shiao overlap at top `i − 1` resolves.**

The case analysis is on the two depths, and it is the only new content:

| | |
|---|---|
| `j₁ < j₂` | `sPoly_gt_resolves` — the `a > b` corner, uniform in `a` |
| `j₂ ≤ j₁`, `j₁ = i₁` | `sPoly_le_resolves₁` |
| `j₂ ≤ j₁`, `j₁ + 1 = i₁` | `sPoly_le_resolves₂` |
| `j₂ ≤ j₁`, `j₁ + 2 = i₁` | `sPoly_le_resolves₃` |
| `j₂ ≤ j₁`, `j₁ + 3 ≤ i₁` | `sPoly_le_resolves` |

`jm` is `j₁ − 1`, and it does not always exist. Only the `a ≥ 2` branches need
it — the `a = 1` branch and the whole `a > b` regime never mention it — so it is
**derived inside the proof**, from `hcov`, rather than taken as a parameter. As a
parameter it blocked `j₁ = 0` outright, including the cases whose reduction
chains already exist.

`hcov : 1 ≤ j₁ ∨ 1 ≤ j₂ ∨ i₁ = 0` is exactly the complement of the gap: its
negation is `j₁ = 0 ∧ j₂ = 0 ∧ i₁ ≥ 1`. Each disjunct discharges the `a ≥ 2`
branch differently — the first directly; the second because `j₂ ≤ j₁` holds
there, so `1 ≤ j₂` gives `1 ≤ j₁`; the third **vacuously**, since that branch
also carries `j₁ + 1 ≤ i₁`, which `i₁ = 0` contradicts.

So what remains open is the deep diagonal `j₁ = j₂ = 0` **with `i₁ ≥ 1`** — not
all of `j₁ = 0`, as this section previously said. `j₁ = 0` with `j₂ ≥ 1` is the
`a > b` regime and was always covered; `j₁ = j₂ = i₁ = 0` is the `a = 1` branch
and was too. That is a real gap, not a stylistic one, and the hypothesis is now
stated so that its negation names the gap exactly.

`hq` is needed only by the `a = 1` branch, where the first term carries
coefficient `h` and a `SingleStepReduction` needs it nonzero to transport. -/
theorem bsbs_overlap_resolves (hn : 0 < n) (hp : HeckeParams)
    {i i₁ i₂ j₁ j₂ : Fin n}
    (h₁ : i₁.val + 1 = i.val) (h₂ : i₂.val + 1 = i₁.val)
    (hj₁ : j₁.val ≤ i₁.val) (hj₂ : j₂.val ≤ i₁.val)
    (hcov : 1 ≤ j₁.val ∨ 1 ≤ j₂.val ∨ i₁.val = 0)
    (hq : hp.q - hp.q⁻¹ ≠ 0) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (oc i i₁ j₁ j₂ h₁ hj₁ hj₂).spoly nf ∧ nf.isZero := by
  have hin : i.val < n := i.isLt
  refine resolves_of_T0 hn hp h₁ hj₁ hj₂ ?_
  rcases le_or_gt j₂.val j₁.val with hle | hgt
  · -- the `a ≤ b` regime, split on the depth `i₁ − j₁`
    rcases Nat.lt_or_ge (i₁.val) (j₁.val + 1) with hd1 | hd1
    · -- a = 1
      exact sPoly_le_resolves₁ (i₂ := i₂) hn hp h₁ h₂ hle
        (Fin.ext (by omega)) hq
    -- Every remaining `a ≤ b` branch needs `j₁ − 1`, and only here does it:
    -- `hcov` is exactly what makes it exist. Under the third disjunct
    -- (`i₁ = 0`) this branch is vacuous, since it also has `j₁ + 1 ≤ i₁`.
    obtain ⟨jm, hjm⟩ : ∃ jm : Fin n, jm.val + 1 = j₁.val := by
      have hj1pos : 1 ≤ j₁.val := by rcases hcov with h | h | h <;> omega
      exact ⟨⟨j₁.val - 1, by omega⟩, by show j₁.val - 1 + 1 = j₁.val; omega⟩
    rcases Nat.lt_or_ge (i₁.val) (j₁.val + 2) with hd2 | hd2
    · -- a = 2
      exact sPoly_le_resolves₂ hn hp h₁ h₂ hjm hle (Fin.ext (by omega))
    -- a ≥ 3 needs the three ascending witnesses
    obtain ⟨jp, hjp⟩ : ∃ jp : Fin n, j₁.val + 1 = jp.val :=
      ⟨⟨j₁.val + 1, by omega⟩, rfl⟩
    obtain ⟨jpp, hjpp⟩ : ∃ jpp : Fin n, jp.val + 1 = jpp.val :=
      ⟨⟨jp.val + 1, by omega⟩, rfl⟩
    obtain ⟨jppp, hjppp⟩ : ∃ jppp : Fin n, jpp.val + 1 = jppp.val :=
      ⟨⟨jpp.val + 1, by omega⟩, rfl⟩
    rcases Nat.lt_or_ge (i₁.val) (j₁.val + 3) with hd3 | hd3
    · -- a = 3
      exact sPoly_le_resolves₃ hn hp h₁ h₂ hjm hjp hjpp hjppp hle
        (Fin.ext (by omega))
    · -- a ≥ 4
      exact sPoly_le_resolves hn hp h₁ h₂ hjm hjp hjpp hjppp hle (by omega)
  · -- the `a > b` regime: `j₂ ≥ 1`, so its predecessor exists
    obtain ⟨j₂', hj₂'⟩ : ∃ j₂' : Fin n, j₂'.val + 1 = j₂.val :=
      ⟨⟨j₂.val - 1, by omega⟩, by show j₂.val - 1 + 1 = j₂.val; omega⟩
    exact sPoly_gt_resolves (i₂ := i₂) hn hp h₁ h₂ hj₂' hj₂ (by omega)

end CornerCriterion

-- `n` was bound by `variable {n : ℕ}` inside `namespace CornerCriterion`, whose
-- `end` above closes that scope.  Everything from §4au to the end of the file
-- uses `n` (as `HeckeGen n`, `0 < n`, `heckeOrder n`, …) and none of it rebound
-- it, so with the lakefile's `autoImplicit = false` those ~3700 lines do not
-- elaborate: 997 `Unknown identifier n` errors, all one cause.  Re-declared here
-- at the same implicitness as the three namespaces above (11420, 13951, 14981).
variable {n : ℕ}

/-! ## §4au  The overlap of a proper composition is one letter

Every composition namespace above is indexed by the **shape** of the composition
rather than by the kinds of its two rules — `CyclicQuad` wants
`r.lm = u' ++ [σₓ]`, `BraidSelfOverlap` wants both rules on the braid word,
`BokutShiaoBraid` wants `rule₂` on it — and every single one of them fixes
`overlap` to **one letter**. `IsGrobnerShirshovBasis.overlap_resolves`, by
contrast, quantifies over every `OverlapComposition`. So the gap between that
machinery and the criterion is exactly the multi-letter overlaps.

**§4m already answered this at `n = 4`**, and this section was first written as
though it had not — the correction is recorded here rather than quietly fixed.
`overlapTriples_four_proper_overlap_length_one` decides it by kernel evaluation,
and §4m's prose gives the reason in outline ("a suffix of length ≥ 2 ends
low-then-high while every prefix of length ≥ 2 starts high-then-low"). What is
new here is only that the fact holds for **every `n`**, by proof rather than by
`decide` at one `n`; the invariant below is a machine-checked form of §4m's
sketch. Read the two together, not as rivals.

(The outline is a sketch and not literally the statement: `σⱼσᵢσⱼ` with
`j = i + 1` is *not* descending after its first letter, and `σᵢσᵢ` is neither
strictly low-then-high nor strictly high-then-low — which is exactly why the
quadratic self-pairing is a legal two-letter overlap shape, saved only by having
an empty left context. The invariant used below, "the head is the maximum", has
no such edge cases.)

Measured at more than one `n` first, in
[`hecke_overlap_length_probe.py`](../../../../../computations/hecke_overlap_length_probe.py):
at `n = 2 … 8` there are 1351 compositions with both contexts non-empty and the
overlap-length histogram is `len1` only — zero exceptions. (The same probe
reproduces §4k's shape counts from an independent implementation: 16 rules → 13
distinct leading monomials → 58 shapes = 45 proper + 13 degenerate at `n = 4`.)

The reason is a single invariant. **Every rule's leading monomial begins with its
largest letter** — `[σᵢ, σᵢ]`, `[σⱼ, σᵢ, σⱼ]` at `j = i + 1`, `[σᵢ, σⱼ]` at
`j + 1 < i`, and `descWord i j ++ [σᵢ]`, which `descWord_cons` opens as
`σᵢ :: (descWord i' j ++ [σᵢ])`. That is `lm_head_is_max`. Apply it to `rule₂`
and the overlap's head dominates every letter of the overlap; but the overlap is
a *suffix* of `lm₁`, so for a Bokut–Shiao `rule₁` its head lies strictly inside
the descending run once the overlap is longer than one letter, where every index
is at most `i − 1`. The trailing `σᵢ` is in the overlap either way, and the two
bounds collide.

`overlap_length_one_of_bs_left` is that argument for a Bokut–Shiao `rule₁` — the
one shape whose leading monomial has unbounded length, and the one
`CornerGeneral` composes. The other three `rule₁` shapes have leading monomials
of length 2 or 3 and are **not** proved here. -/

theorem lm_head_is_max (hn : 0 < n) (hp : HeckeParams)
    {r : ReductionRule (HeckeGen n) ℝ}
    (hr : r ∈ (heckeCompletedRewritingSystem n hn hp).rules)
    {h : HeckeGen n} {t : Monomial (HeckeGen n)}
    (hlm : r.lm (heckeOrder n) = h :: t)
    {y : HeckeGen n} (hy : y ∈ h :: t) :
    y.index.val ≤ h.index.val := by
  rcases heckeCompletedRewritingSystem_lm_cases hn hp r hr with
    ⟨i, hw⟩ | ⟨i, j, hj, hw⟩ | ⟨i, j, hj, hw⟩ | ⟨i', i, j, h₁, h₂, hw⟩
  · rw [hlm] at hw
    obtain ⟨rfl, rfl⟩ : h = (⟨i⟩ : HeckeGen n) ∧ t = [(⟨i⟩ : HeckeGen n)] := by
      simpa using hw
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hy
    rcases hy with rfl | rfl
    · exact le_rfl
    · exact le_rfl
  · rw [hlm] at hw
    obtain ⟨rfl, rfl⟩ : h = (⟨j⟩ : HeckeGen n)
        ∧ t = [(⟨i⟩ : HeckeGen n), (⟨j⟩ : HeckeGen n)] := by simpa using hw
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hy
    rcases hy with rfl | rfl | rfl
    · exact le_rfl
    · show i.val ≤ j.val
      omega
    · exact le_rfl
  · rw [hlm] at hw
    obtain ⟨rfl, rfl⟩ : h = (⟨i⟩ : HeckeGen n) ∧ t = [(⟨j⟩ : HeckeGen n)] := by
      simpa using hw
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hy
    rcases hy with rfl | rfl
    · exact le_rfl
    · show j.val ≤ i.val
      omega
  · obtain ⟨u, hu⟩ := descWord_head (i := i) (j := j) (by omega)
    rw [hlm, bsWord₁, hu] at hw
    obtain ⟨rfl, rfl⟩ : h = (⟨i⟩ : HeckeGen n) ∧ t = u ++ [(⟨i⟩ : HeckeGen n)] := by
      simpa using hw
    have hyw : y ∈ descWord i j ++ [(⟨i⟩ : HeckeGen n)] := by rw [hu]; simpa using hy
    rcases List.mem_append.mp hyw with hmem | hmem
    · exact descWord_index_le hmem
    · simp at hmem; subst hmem; simp

theorem overlap_length_one_of_bs_left (hn : 0 < n) (hp : HeckeParams)
    {oc : OverlapComposition (HeckeGen n) ℝ (heckeOrder n)}
    (hr₂ : oc.rule₂ ∈ (heckeCompletedRewritingSystem n hn hp).rules)
    {i' i j : Fin n} (hi : i'.val + 1 = i.val) (hj : j.val ≤ i'.val)
    (hrule₁ : oc.rule₁ = bokutShiaoRelation i' i j)
    (hleft : oc.left ≠ []) :
    oc.overlap.length = 1 := by
  -- `lm₁` is the Bokut–Shiao word, and its head is `σᵢ` by `descWord_cons`.
  have hlm₁ : oc.left ++ oc.overlap
      = (⟨i⟩ : HeckeGen n) :: (descWord i' j ++ [(⟨i⟩ : HeckeGen n)]) := by
    rw [← oc.lm₁_decomp, hrule₁, bokutShiaoRelation_lm hi hj, bsWord₁,
      descWord_cons hi hj]
    rfl
  -- Peel that head off the left context, which is non-empty by hypothesis.
  obtain ⟨l, hl⟩ : ∃ l, oc.left = (⟨i⟩ : HeckeGen n) :: l := by
    cases hleftc : oc.left with
    | nil => exact absurd hleftc hleft
    | cons a l =>
      refine ⟨l, ?_⟩
      rw [hleftc] at hlm₁
      simpa [hleftc] using congrArg (List.take 1) hlm₁
  have hsplit : l ++ oc.overlap = descWord i' j ++ [(⟨i⟩ : HeckeGen n)] := by
    rw [hl] at hlm₁; simpa using hlm₁
  -- Suppose the overlap were longer than one letter.
  by_contra hne
  have hlen : 2 ≤ oc.overlap.length := by
    have h0 : oc.overlap.length ≠ 0 := fun h =>
      oc.overlap_nonempty (List.eq_nil_of_length_eq_zero h)
    omega
  -- Then its head sits strictly inside the descending run, so its index is < i.
  obtain ⟨a, ha, hov⟩ : ∃ a, descWord i' j = l ++ a
      ∧ oc.overlap = a ++ [(⟨i⟩ : HeckeGen n)] := by
    rcases List.append_eq_append_iff.mp hsplit with ⟨a, ha, hb⟩ | ⟨c, hc, hd⟩
    · exact ⟨a, ha, hb⟩
    · exfalso
      have : oc.overlap.length ≤ 1 := by
        have := congrArg List.length hd
        simp at this; omega
      omega
  have hane : a ≠ [] := by
    intro hnil; rw [hnil] at hov; simp [hov] at hlen
  obtain ⟨z, zs, hz⟩ : ∃ z zs, a = z :: zs := by
    cases a with
    | nil => exact absurd rfl hane
    | cons z zs => exact ⟨z, zs, rfl⟩
  have hzmem : z ∈ descWord i' j := by rw [ha, hz]; simp
  have hzlt : z.index.val ≤ i'.val := descWord_index_le hzmem
  -- But `σᵢ` is in the overlap, hence in `lm₂`, whose head is that same letter —
  -- and `lm_head_is_max` on rule₂ makes the head maximal.
  have hlm₂ : oc.rule₂.lm (heckeOrder n) = z :: (zs ++ [(⟨i⟩ : HeckeGen n)] ++ oc.right) := by
    rw [oc.lm₂_decomp, hov, hz]; simp
  have hymem : (⟨i⟩ : HeckeGen n)
      ∈ z :: (zs ++ [(⟨i⟩ : HeckeGen n)] ++ oc.right) := by simp
  have := lm_head_is_max hn hp hr₂ hlm₂ hymem
  simp only at this
  omega

/-- **Every composition with a non-empty left context overlaps in one letter.**
The general statement, over all four rule shapes, of what
`hecke_overlap_length_probe.py` measures at `n ≤ 8`.

Three of the four are a length bound rather than an argument: the quadratic and
far-commutation leading monomials have length 2, so one letter of left context
already leaves exactly one; Yang–Baxter has length 3, and its one escape — a
two-letter overlap `[σᵢ, σⱼ]` — puts `σⱼ` behind `σᵢ` at the head of `lm₂`,
which `lm_head_is_max` forbids since `j = i + 1`. Only the Bokut–Shiao case
needs `overlap_length_one_of_bs_left`.

Note the hypothesis is `oc.left ≠ []` **alone**. The probe measures the
*proper* compositions, where the right context is non-empty too; the Lean does
not need that, so this covers `left ≠ [] , right = []` as well. -/
theorem overlap_length_one (hn : 0 < n) (hp : HeckeParams)
    {oc : OverlapComposition (HeckeGen n) ℝ (heckeOrder n)}
    (hr₁ : oc.rule₁ ∈ (heckeCompletedRewritingSystem n hn hp).rules)
    (hr₂ : oc.rule₂ ∈ (heckeCompletedRewritingSystem n hn hp).rules)
    (hleft : oc.left ≠ []) :
    oc.overlap.length = 1 := by
  have hovne : oc.overlap ≠ [] := oc.overlap_nonempty
  have hov1 : 1 ≤ oc.overlap.length :=
    Nat.pos_of_ne_zero fun h => hovne (List.eq_nil_of_length_eq_zero h)
  have hl1 : 1 ≤ oc.left.length :=
    Nat.pos_of_ne_zero fun h => hleft (List.eq_nil_of_length_eq_zero h)
  have hdec := oc.lm₁_decomp
  rcases mem_heckeCompletedRewritingSystem_rules hn hp hr₁ with
    ⟨i, hr⟩ | ⟨i, j, hj, hr⟩ | ⟨i, j, hj, hr⟩ | ⟨i', i, j, h₁, h₂, hr⟩
  · -- quadratic: the leading monomial has length 2, so a non-empty left context
    -- leaves exactly one letter.
    rw [hr, heckeRelation_lm] at hdec
    have := congrArg List.length hdec
    simp at this; omega
  · -- Yang–Baxter: length 3, so the only escape is a two-letter overlap, and
    -- that one is killed by `lm_head_is_max` on rule₂.
    rw [hr, yangBaxterRelation_lm i j (by omega)] at hdec
    have hlen := congrArg List.length hdec
    simp at hlen
    rcases Nat.lt_or_ge oc.overlap.length 2 with hlt | hge
    · omega
    have hl : oc.left.length = 1 := by omega
    obtain ⟨a, ha⟩ : ∃ a, oc.left = [a] := by
      rcases hlc : oc.left with _ | ⟨a, as⟩
      · exact absurd hlc hleft
      · rw [hlc] at hl; simp at hl
        exact ⟨a, by rw [hl]⟩
    rw [ha] at hdec
    have hov : oc.overlap = [(⟨i⟩ : HeckeGen n), (⟨j⟩ : HeckeGen n)] := by
      exact (by simpa using hdec.symm : _ ∧ _).2
    have hlm₂ : oc.rule₂.lm (heckeOrder n)
        = (⟨i⟩ : HeckeGen n) :: ((⟨j⟩ : HeckeGen n) :: oc.right) := by
      rw [oc.lm₂_decomp, hov]; rfl
    have hy : (⟨j⟩ : HeckeGen n)
        ∈ (⟨i⟩ : HeckeGen n) :: ((⟨j⟩ : HeckeGen n) :: oc.right) := by simp
    have := lm_head_is_max hn hp hr₂ hlm₂ hy
    simp only at this
    omega
  · -- far commutation: length 2, same as the quadratic case.
    rw [hr, farCommRelation_lm i j (by omega)] at hdec
    have := congrArg List.length hdec
    simp at this; omega
  · -- Bokut–Shiao: the only shape whose leading monomial is not of length 2 or
    -- 3, and the only one needing an argument rather than a bound.
    exact overlap_length_one_of_bs_left hn hp hr₂ h₁ h₂ hr hleft

/-! ## §4av  From an arbitrary composition to the constructed one

`CornerCriterion.bsbs_overlap_resolves` (§4as) discharges the criterion's
obligation for `CornerGeneral.oc i i₁ j₁ j₂ …` — a composition this file
*builds*. `IsGrobnerShirshovBasis.overlap_resolves` quantifies over every
`OverlapComposition` whose two rules lie in the system, and says nothing about
how it was built. Between the two sits a gap that §4at framed as "the shape
bridge": recovering `left`, `overlap` and `right` from the two `lm_decomp`s.

§4au closes it, because with the overlap known to be a single letter the two
decompositions determine the rest outright. `lm₁ = descWord i j₁ ++ [σᵢ]` splits
against `left ++ [x]` with matching tails, so `left = descWord i j₁` and
`x = σᵢ`; then `lm₂ = [σᵢ] ++ right` against
`σᵢ :: (descWord i₁ j₂ ++ [σᵢ])` gives `right`.

`bsbs_top_eq` removes the last assumption a caller would otherwise have to
supply. The two rules are **not** assumed to share a top index: the overlap is
`σᵢ` from `rule₁`'s side and `σ_{i₂}` from `rule₂`'s, because a Bokut–Shiao word
begins with its top, so a one-letter overlap *forces* `i₂ = i` and hence
`i₂' = i₁`.

`bsbs_resolves_of_oc` is the three together — the §4as result restated in the
criterion's own form, for a composition the file did not build. It inherits
every scope limit of §4as, the deep diagonal included, and adds one of its own: the left
context must be non-empty, which is what §4au needs and what
`overlap_resolves` does not require. The degenerate `left = []` compositions are
not covered here.

All of this is the *overlap* half. The inclusion half is settled at `n = 4` by
§4m's `inclusion_contexts_empty` and is not part of what these sections leave
open. -/

theorem bsbs_oc_eq (hn : 0 < n) (hp : HeckeParams)
    {oc : OverlapComposition (HeckeGen n) ℝ (heckeOrder n)}
    {i i₁ j₁ j₂ : Fin n} (h₁ : i₁.val + 1 = i.val)
    (hj₁ : j₁.val ≤ i₁.val) (hj₂ : j₂.val ≤ i₁.val)
    (hr₁ : oc.rule₁ = bokutShiaoRelation i₁ i j₁)
    (hr₂ : oc.rule₂ = bokutShiaoRelation i₁ i j₂)
    (hleft : oc.left ≠ []) :
    oc = CornerGeneral.oc i i₁ j₁ j₂ h₁ hj₁ hj₂ := by
  have hone : oc.overlap.length = 1 :=
    overlap_length_one hn hp (hr₁ ▸ bokutShiaoRelation_mem hn hp h₁ hj₁)
      (hr₂ ▸ bokutShiaoRelation_mem hn hp h₁ hj₂) hleft
  obtain ⟨x, hx⟩ : ∃ x, oc.overlap = [x] := by
    rcases hoc : oc.overlap with _ | ⟨x, xs⟩
    · rw [hoc] at hone; simp at hone
    · refine ⟨x, ?_⟩
      rw [hoc] at hone; simp at hone
      rw [hone]
  -- rule₁ pins the left context and the overlap letter.
  have hd₁ : descWord i j₁ ++ [(⟨i⟩ : HeckeGen n)] = oc.left ++ [x] := by
    rw [← hx, ← oc.lm₁_decomp, hr₁, bokutShiaoRelation_lm h₁ hj₁, bsWord₁]
  obtain ⟨hleq, hxeq⟩ := List.append_inj' hd₁ (by simp)
  have hxi : x = (⟨i⟩ : HeckeGen n) := by
    injection hxeq with hh _
    exact hh.symm
  have hx' : oc.overlap = [(⟨i⟩ : HeckeGen n)] := by rw [hx, hxi]
  -- rule₂ then pins the right context: its leading monomial opens as
  -- `σᵢ :: (descWord i₁ j₂ ++ [σᵢ])`, and the head is the overlap.
  have hreq : oc.right = descWord i₁ j₂ ++ [(⟨i⟩ : HeckeGen n)] := by
    have hd := oc.lm₂_decomp
    rw [hr₂, bokutShiaoRelation_lm h₁ hj₂, bsWord₁, descWord_cons h₁ hj₂, hx'] at hd
    simp only [List.cons_append, List.nil_append] at hd
    exact (List.cons.inj hd).2.symm
  -- `l`, `ov`, `rt` occur in the `Prop` fields, so these have to be `subst`,
  -- not `rw`: a rewrite leaves the decomposition proofs ill-typed.
  cases oc with
  | mk r₁ r₂ l ov rt d₁ d₂ hne =>
    simp only at hr₁ hr₂ hleq hreq hx hxi
    subst hr₁; subst hr₂; subst hreq; subst hx'; subst hleq
    rfl

theorem bsbs_top_eq (hn : 0 < n) (hp : HeckeParams)
    {oc : OverlapComposition (HeckeGen n) ℝ (heckeOrder n)}
    {i i₁ j₁ i₂ i₂' j₂ : Fin n} (h₁ : i₁.val + 1 = i.val)
    (hj₁ : j₁.val ≤ i₁.val) (h₂ : i₂'.val + 1 = i₂.val) (hj₂ : j₂.val ≤ i₂'.val)
    (hr₁ : oc.rule₁ = bokutShiaoRelation i₁ i j₁)
    (hr₂ : oc.rule₂ = bokutShiaoRelation i₂' i₂ j₂)
    (hleft : oc.left ≠ []) :
    i₂ = i ∧ i₂' = i₁ := by
  have hone : oc.overlap.length = 1 :=
    overlap_length_one hn hp (hr₁ ▸ bokutShiaoRelation_mem hn hp h₁ hj₁)
      (hr₂ ▸ bokutShiaoRelation_mem hn hp h₂ hj₂) hleft
  obtain ⟨x, hx⟩ : ∃ x, oc.overlap = [x] := by
    rcases hoc : oc.overlap with _ | ⟨x, xs⟩
    · rw [hoc] at hone; simp at hone
    · refine ⟨x, ?_⟩
      rw [hoc] at hone; simp at hone
      rw [hone]
  -- rule₁ makes the single overlap letter `σᵢ` …
  have hd₁ : descWord i j₁ ++ [(⟨i⟩ : HeckeGen n)] = oc.left ++ [x] := by
    rw [← hx, ← oc.lm₁_decomp, hr₁, bokutShiaoRelation_lm h₁ hj₁, bsWord₁]
  have hxi : x = (⟨i⟩ : HeckeGen n) := by
    injection (List.append_inj' hd₁ (by simp)).2 with hh _
    exact hh.symm
  -- … and rule₂ makes it `σ_{i₂}`, because a Bokut–Shiao word begins with its top.
  obtain ⟨u, hu⟩ := descWord_head (i := i₂) (j := j₂) (by omega)
  have hd₂ : (⟨i₂⟩ : HeckeGen n) :: (u ++ [(⟨i₂⟩ : HeckeGen n)])
      = (⟨i⟩ : HeckeGen n) :: oc.right := by
    have hd := oc.lm₂_decomp
    rw [hr₂, bokutShiaoRelation_lm h₂ hj₂, bsWord₁, hu, hx, hxi] at hd
    simpa using hd
  have hii : i₂ = i := by
    injection hd₂ with hh _
    exact congrArg HeckeGen.index hh
  exact ⟨hii, Fin.ext (by omega)⟩

/-- **The criterion's obligation for an arbitrary Bokut–Shiao × Bokut–Shiao
composition.** `bsbs_overlap_resolves` speaks about the *constructed*
`CornerGeneral.oc`; `IsGrobnerShirshovBasis.overlap_resolves` quantifies over
every `OverlapComposition`. `bsbs_oc_eq` closes that gap, and `bsbs_top_eq`
means the two rules need not be assumed to share a top — a one-letter overlap
forces it. -/
theorem bsbs_resolves_of_oc (hn : 0 < n) (hp : HeckeParams)
    {oc : OverlapComposition (HeckeGen n) ℝ (heckeOrder n)}
    {i i₁ i₂ j₁ i' j₂ ip : Fin n}
    (h₁ : i₁.val + 1 = i.val) (h₂ : i₂.val + 1 = i₁.val)
    (hj₁ : j₁.val ≤ i₁.val) (hip : ip.val + 1 = i'.val) (hj₂ : j₂.val ≤ ip.val)
    (hcov : 1 ≤ j₁.val ∨ 1 ≤ j₂.val ∨ i₁.val = 0)
    (hq : hp.q - hp.q⁻¹ ≠ 0)
    (hr₁ : oc.rule₁ = bokutShiaoRelation i₁ i j₁)
    (hr₂ : oc.rule₂ = bokutShiaoRelation ip i' j₂)
    (hleft : oc.left ≠ []) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      oc.spoly nf ∧ nf.isZero := by
  obtain ⟨hii, hii'⟩ := bsbs_top_eq hn hp h₁ hj₁ hip hj₂ hr₁ hr₂ hleft
  -- `subst` here would eliminate `i₁` rather than `ip` and orphan `h₁`; rewrite
  -- the one hypothesis that mentions the second rule's indices instead.
  rw [hii, hii'] at hr₂
  have hj₂' : j₂.val ≤ i₁.val := by rw [← hii']; exact hj₂
  rw [bsbs_oc_eq hn hp h₁ hj₁ hj₂' hr₁ hr₂ hleft]
  exact CornerCriterion.bsbs_overlap_resolves hn hp h₁ h₂ hj₁ hj₂' hcov hq

/-! ## §4aw  The empty left context, and the cell closed

§4av needs `oc.left ≠ []`, because §4au does. `overlap_resolves` imposes no such
condition, so that hypothesis is a gap in the coverage rather than a property of
the compositions — this section closes it.

With no left context the first leading monomial **is** the overlap, so the second
contains the first as a prefix: `bsWord₁ i' j₂ = bsWord₁ i j₁ ++ right`. Both
words begin with their top letter, so `i' = i` and hence `ip = i₁`; and then the
trailing `σᵢ` of the shorter word has to land somewhere in the longer one. It
cannot land inside the descending run, where `descWord_index_le` caps every index
at `i − 1`, so it lands at the very end — `right = []` and the two descending
runs coincide. `descWord_bot_inj` turns that into `j₁ = j₂`, which makes the two
rules *the same rule* with both contexts empty, and
`OverlapComposition.spoly_isZero_of_self` finishes.

So the degenerate case is not a separate reduction argument at all: it is the
self-composition, which was already discharged. `bsbs_resolves` is the two
branches together — the Bokut–Shiao × Bokut–Shiao cell of `overlap_resolves`,
with no hypothesis on either context.

What it still inherits from §4as is the deep diagonal: `hcov` fails exactly when
`j₁ = j₂ = 0` and `i₁ ≥ 1`, because the `a ≥ 2` reduction chains are built on
`j₁ − 1`. Everything else is covered, `j₁ = 0` with `j₂ ≥ 1` and
`j₁ = j₂ = i₁ = 0` included. And this is one
cell — the criterion quantifies over every rule-kind pair. Its *inclusion* half
is a different matter: §4m settles it at `n = 4` structurally
(`inclusion_contexts_empty`, with no hypothesis about which rules are involved),
so what is open there is the general-`n` form, not the half itself. -/

theorem descWord_bot_mem {n : ℕ} {i j : Fin n} (hj : j.val ≤ i.val) :
    (⟨j⟩ : HeckeGen n) ∈ descWord i j := by
  simp only [descWord, List.mem_map, List.mem_reverse, List.mem_filter,
    List.mem_finRange, true_and, decide_eq_true_eq]
  exact ⟨j, ⟨le_rfl, hj⟩, rfl⟩

theorem descWord_bot_inj {n : ℕ} {i j₁ j₂ : Fin n}
    (h₁ : j₁.val ≤ i.val) (h₂ : j₂.val ≤ i.val)
    (h : descWord i j₁ = descWord i j₂) : j₁ = j₂ :=
  Fin.ext (le_antisymm
    (descWord_index_ge (h ▸ descWord_bot_mem h₂ : (⟨j₂⟩ : HeckeGen n) ∈ descWord i j₁))
    (descWord_index_ge (h ▸ descWord_bot_mem h₁ : (⟨j₁⟩ : HeckeGen n) ∈ descWord i j₂)))

theorem bsbs_resolves_of_nil_left (hn : 0 < n) (hp : HeckeParams)
    {oc : OverlapComposition (HeckeGen n) ℝ (heckeOrder n)}
    {i i₁ j₁ i' ip j₂ : Fin n}
    (h₁ : i₁.val + 1 = i.val) (hj₁ : j₁.val ≤ i₁.val)
    (hip : ip.val + 1 = i'.val) (hj₂ : j₂.val ≤ ip.val)
    (hr₁ : oc.rule₁ = bokutShiaoRelation i₁ i j₁)
    (hr₂ : oc.rule₂ = bokutShiaoRelation ip i' j₂)
    (hleft : oc.left = []) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      oc.spoly nf ∧ nf.isZero := by
  -- With no left context the first leading monomial IS the overlap, so the
  -- second contains the first as a prefix.
  have hpre : (⟨i'⟩ : HeckeGen n) :: (descWord ip j₂ ++ [(⟨i'⟩ : HeckeGen n)])
      = (⟨i⟩ : HeckeGen n) :: (descWord i₁ j₁ ++ [(⟨i⟩ : HeckeGen n)]) ++ oc.right := by
    have hd₁ := oc.lm₁_decomp
    have hd₂ := oc.lm₂_decomp
    rw [hr₁, bokutShiaoRelation_lm h₁ hj₁, bsWord₁, descWord_cons h₁ hj₁, hleft,
      List.nil_append] at hd₁
    rw [hr₂, bokutShiaoRelation_lm hip hj₂, bsWord₁, descWord_cons hip hj₂,
      ← hd₁] at hd₂
    simpa using hd₂
  -- Both words begin with their top letter, so the tops agree.
  have hii : i' = i := by
    injection hpre with hh _
    exact congrArg HeckeGen.index hh
  -- NOTE `subst` eliminates `i` and `i₁` here, not `i'` and `ip`; the rest of
  -- the proof therefore speaks in the surviving names.
  subst hii
  have hipi : ip = i₁ := Fin.ext (by omega)
  subst hipi
  have htail : descWord ip j₂ ++ [(⟨i'⟩ : HeckeGen n)]
      = descWord ip j₁ ++ ([(⟨i'⟩ : HeckeGen n)] ++ oc.right) := by
    injection hpre with _ hh
    simpa using hh
  -- `σᵢ` occurs in the second word only at the very end — every letter of the
  -- descending run is capped at `i − 1` — so the right context is empty too.
  have hright : oc.right = [] ∧ descWord ip j₂ = descWord ip j₁ := by
    rcases List.append_eq_append_iff.mp htail with ⟨a, ha, hb⟩ | ⟨c, hc, hd⟩
    · have hl := congrArg List.length hb
      simp at hl
      have ha0 : a = [] := List.eq_nil_of_length_eq_zero (by omega)
      refine ⟨List.eq_nil_of_length_eq_zero (by omega), ?_⟩
      rw [ha, ha0, List.append_nil]
    · rcases hcc : c with _ | ⟨z, zs⟩
      · rw [hcc] at hd hc
        simp at hd
        exact ⟨hd, by rw [hc, List.append_nil]⟩
      · exfalso
        rw [hcc] at hd hc
        have hz : z = (⟨i'⟩ : HeckeGen n) := by
          injection hd with hh _
          exact hh.symm
        have hmem : z ∈ descWord ip j₂ := by rw [hc]; simp
        have hle := descWord_index_le hmem
        rw [hz] at hle
        simp only at hle
        omega
  obtain ⟨hr0, hdw⟩ := hright
  have hjj : j₁ = j₂ := (descWord_bot_inj (by omega) (by omega) hdw).symm
  subst hjj
  -- The two rules are now literally the same rule, with both contexts empty.
  refine reducesToNF_self_of_isZero (oc.spoly_isZero_of_self ?_ hleft hr0)
  rw [hr₁, hr₂]

theorem bsbs_resolves (hn : 0 < n) (hp : HeckeParams)
    {oc : OverlapComposition (HeckeGen n) ℝ (heckeOrder n)}
    {i i₁ i₂ j₁ i' ip j₂ : Fin n}
    (h₁ : i₁.val + 1 = i.val) (h₂ : i₂.val + 1 = i₁.val)
    (hj₁ : j₁.val ≤ i₁.val) (hip : ip.val + 1 = i'.val) (hj₂ : j₂.val ≤ ip.val)
    (hcov : 1 ≤ j₁.val ∨ 1 ≤ j₂.val ∨ i₁.val = 0)
    (hq : hp.q - hp.q⁻¹ ≠ 0)
    (hr₁ : oc.rule₁ = bokutShiaoRelation i₁ i j₁)
    (hr₂ : oc.rule₂ = bokutShiaoRelation ip i' j₂) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      oc.spoly nf ∧ nf.isZero := by
  by_cases hl : oc.left = []
  · exact bsbs_resolves_of_nil_left hn hp h₁ hj₁ hip hj₂ hr₁ hr₂ hl
  · exact bsbs_resolves_of_oc hn hp h₁ h₂ hj₁ hip hj₂ hcov hq hr₁ hr₂ hl

/-! ## §4az  Towards §4m's antichain for every `n`

§4m settles the **inclusion** half of `IsGrobnerShirshovBasis` at `n = 4`:
`completedLMSet_four_infix_antichain` decides that no leading monomial is a
proper factor of another, and `inclusion_contexts_empty` turns that into "both
contexts empty" with no hypothesis about which rules are involved. Both are
`decide`, so both are `n = 4` only. Generalising them is the better next target
than another overlap cell, because it is half of the criterion rather than one
cell of the other half.

This section builds the structure that generalisation needs, and closes one of
its two directions.

`lm_split` is the engine: every leading monomial is `h :: (mid ++ [l])`, and the
four families read off uniformly through a single `List.append_inj'` — the
interior is `[]`, `[σᵢ]`, `[]`, `descWord i' j` respectively. From it:

* `lm_interior_lt_head` — the interior is **strictly** below the head. The two
  length-two families have no interior; Yang–Baxter's is `σᵢ` below `σᵢ₊₁`;
  Bokut–Shiao's is capped by `descWord_index_le`.
* `lm_last_eq_head_or_far` — the last letter **is** the head, except for
  far-commutation, where it drops by at least two *and* the interior is empty.
  That second conjunct is what lets a consumer discharge the exception rather
  than reason about it.
* `lm_cons_snoc` — every leading monomial has length at least two.

`lm_not_proper_suffix` is the direction that closes: **no leading monomial is a
proper suffix of another**, for every `n`. Its proof is three of the lemmas in
sequence and no case analysis of its own.

The other direction — proper *prefix*, and the strictly-interior case — does not
follow from these. It needs two facts about `descWord` that the file does not yet
have: that it has no repeated letter, and that adjacent letters in it drop by
exactly one. The first separates a Bokut–Shiao word sitting inside another's
descending run; the second is what rules out the far-commutation word sitting
there. Neither is stated here, so **the antichain is not generalised by this
section** — only half of it is. -/

/-- **A leading monomial, split into head, interior and last letter.**
Every branch has the shape `mid ++ [l] = <explicit interior> ++ [<explicit
last>]`, so one `List.append_inj'` reads off both at once. -/
theorem lm_split (hn : 0 < n) (hp : HeckeParams)
    {r : ReductionRule (HeckeGen n) ℝ}
    (hr : r ∈ (heckeCompletedRewritingSystem n hn hp).rules)
    {h l : HeckeGen n} {mid : Monomial (HeckeGen n)}
    (hlm : r.lm (heckeOrder n) = h :: (mid ++ [l])) :
    (mid = [] ∧ l = h)
      ∨ (∃ i j : Fin n, j.val = i.val + 1 ∧ h = ⟨j⟩ ∧ mid = [⟨i⟩] ∧ l = ⟨j⟩)
      ∨ (∃ i j : Fin n, j.val + 1 < i.val ∧ h = ⟨i⟩ ∧ mid = [] ∧ l = ⟨j⟩)
      ∨ (∃ i' i j : Fin n, i'.val + 1 = i.val ∧ j.val ≤ i'.val
          ∧ h = ⟨i⟩ ∧ mid = descWord i' j ∧ l = ⟨i⟩) := by
  rcases heckeCompletedRewritingSystem_lm_cases hn hp r hr with
    ⟨i, hw⟩ | ⟨i, j, hj, hw⟩ | ⟨i, j, hj, hw⟩ | ⟨i', i, j, h₁, h₂, hw⟩
  · rw [hlm] at hw
    obtain ⟨rfl, hm⟩ : h = (⟨i⟩ : HeckeGen n) ∧ mid ++ [l] = [(⟨i⟩ : HeckeGen n)] := by
      simpa using hw
    have hm' : mid ++ [l] = [] ++ [(⟨i⟩ : HeckeGen n)] := hm
    obtain ⟨hmid, hl⟩ := List.append_inj' hm' (by simp)
    exact Or.inl ⟨hmid, by simpa using hl⟩
  · rw [hlm] at hw
    obtain ⟨rfl, hm⟩ : h = (⟨j⟩ : HeckeGen n)
        ∧ mid ++ [l] = [(⟨i⟩ : HeckeGen n), (⟨j⟩ : HeckeGen n)] := by simpa using hw
    have hm' : mid ++ [l] = [(⟨i⟩ : HeckeGen n)] ++ [(⟨j⟩ : HeckeGen n)] := hm
    obtain ⟨hmid, hl⟩ := List.append_inj' hm' (by simp)
    exact Or.inr (Or.inl ⟨i, j, hj, rfl, hmid, by simpa using hl⟩)
  · rw [hlm] at hw
    obtain ⟨rfl, hm⟩ : h = (⟨i⟩ : HeckeGen n) ∧ mid ++ [l] = [(⟨j⟩ : HeckeGen n)] := by
      simpa using hw
    have hm' : mid ++ [l] = [] ++ [(⟨j⟩ : HeckeGen n)] := hm
    obtain ⟨hmid, hl⟩ := List.append_inj' hm' (by simp)
    exact Or.inr (Or.inr (Or.inl
      ⟨i, j, hj, rfl, hmid, by simpa using hl⟩))
  · rw [hlm, bsWord₁, descWord_cons h₁ h₂] at hw
    obtain ⟨rfl, hm⟩ : h = (⟨i⟩ : HeckeGen n)
        ∧ mid ++ [l] = descWord i' j ++ [(⟨i⟩ : HeckeGen n)] := by simpa using hw
    obtain ⟨hmid, hl⟩ := List.append_inj' hm (by simp)
    exact Or.inr (Or.inr (Or.inr
      ⟨i', i, j, h₁, h₂, rfl, hmid, by simpa using hl⟩))

/-- **The interior of a leading monomial is strictly below its head.** The
quadratic and far-commutation words have no interior at all; Yang–Baxter's is the
single letter `σᵢ` below its head `σᵢ₊₁`; and Bokut–Shiao's is the descending run
`descWord i' j`, capped at `i − 1` by `descWord_index_le`. -/
theorem lm_interior_lt_head (hn : 0 < n) (hp : HeckeParams)
    {r : ReductionRule (HeckeGen n) ℝ}
    (hr : r ∈ (heckeCompletedRewritingSystem n hn hp).rules)
    {h l : HeckeGen n} {mid : Monomial (HeckeGen n)}
    (hlm : r.lm (heckeOrder n) = h :: (mid ++ [l]))
    {y : HeckeGen n} (hy : y ∈ mid) :
    y.index.val < h.index.val := by
  rcases lm_split hn hp hr hlm with
    ⟨hmid, _⟩ | ⟨i, j, hj, rfl, hmid, _⟩ | ⟨i, j, hj, rfl, hmid, _⟩
    | ⟨i', i, j, h₁, h₂, rfl, hmid, _⟩
  · rw [hmid] at hy; simp at hy
  · rw [hmid] at hy; simp at hy; subst hy
    show i.val < j.val
    omega
  · rw [hmid] at hy; simp at hy
  · rw [hmid] at hy
    have := descWord_index_le hy
    show y.index.val < i.val
    omega

/-- **A leading monomial's last letter either matches its head, or drops by more
than one.** Two–one split across the four families: quadratic, Yang–Baxter and
Bokut–Shiao all end on their own top letter; far-commutation is the exception,
and its drop is at least two by its own side condition. -/
theorem lm_last_eq_head_or_far (hn : 0 < n) (hp : HeckeParams)
    {r : ReductionRule (HeckeGen n) ℝ}
    (hr : r ∈ (heckeCompletedRewritingSystem n hn hp).rules)
    {h l : HeckeGen n} {mid : Monomial (HeckeGen n)}
    (hlm : r.lm (heckeOrder n) = h :: (mid ++ [l])) :
    l.index.val = h.index.val ∨ (l.index.val + 1 < h.index.val ∧ mid = []) := by
  rcases lm_split hn hp hr hlm with
    ⟨_, rfl⟩ | ⟨i, j, hj, rfl, _, rfl⟩ | ⟨i, j, hj, rfl, hmid, rfl⟩
    | ⟨i', i, j, h₁, h₂, rfl, _, rfl⟩
  · exact Or.inl rfl
  · exact Or.inl rfl
  · exact Or.inr ⟨by show j.val + 1 < i.val; omega, hmid⟩
  · exact Or.inl rfl

/-- **Every leading monomial has a head, an interior and a last letter** — i.e.
has length at least two. Bokut–Shiao is the only family where that needs an
argument, and `descWord_cons` supplies it. -/
theorem lm_cons_snoc (hn : 0 < n) (hp : HeckeParams)
    {r : ReductionRule (HeckeGen n) ℝ}
    (hr : r ∈ (heckeCompletedRewritingSystem n hn hp).rules) :
    ∃ (h l : HeckeGen n) (mid : Monomial (HeckeGen n)),
      r.lm (heckeOrder n) = h :: (mid ++ [l]) := by
  rcases heckeCompletedRewritingSystem_lm_cases hn hp r hr with
    ⟨i, hw⟩ | ⟨i, j, hj, hw⟩ | ⟨i, j, hj, hw⟩ | ⟨i', i, j, h₁, h₂, hw⟩
  · exact ⟨⟨i⟩, ⟨i⟩, [], by rw [hw]; rfl⟩
  · exact ⟨⟨j⟩, ⟨j⟩, [⟨i⟩], by rw [hw]; rfl⟩
  · exact ⟨⟨i⟩, ⟨j⟩, [], by rw [hw]; rfl⟩
  · exact ⟨⟨i⟩, ⟨i⟩, descWord i' j, by rw [hw, bsWord₁, descWord_cons h₁ h₂]; rfl⟩

/-- **No leading monomial of the completed system is a proper suffix of
another.** Half of §4m's `n = 4` antichain, for every `n`.

If `lm₂ = left ++ lm₁` with `left` non-empty, then `lm₁`'s head lands in `lm₂`'s
*interior*, so it is strictly below `lm₂`'s head. But `lm₁`'s last letter is
`lm₂`'s last letter, and — unless `lm₂` is the two-letter far-commutation word,
whose interior is empty and so cannot contain anything — that equals `lm₂`'s
head. Since a head dominates its own word, `lm₂`'s head is at most `lm₁`'s head,
which is strictly below it. -/
theorem lm_not_proper_suffix (hn : 0 < n) (hp : HeckeParams)
    {r₁ r₂ : ReductionRule (HeckeGen n) ℝ}
    (hr₁ : r₁ ∈ (heckeCompletedRewritingSystem n hn hp).rules)
    (hr₂ : r₂ ∈ (heckeCompletedRewritingSystem n hn hp).rules)
    {left : Monomial (HeckeGen n)}
    (hdec : r₂.lm (heckeOrder n) = left ++ r₁.lm (heckeOrder n)) :
    left = [] := by
  obtain ⟨h₁, l₁, mid₁, hlm₁⟩ := lm_cons_snoc hn hp hr₁
  obtain ⟨h₂, l₂, mid₂, hlm₂⟩ := lm_cons_snoc hn hp hr₂
  by_contra hne
  obtain ⟨a, left', hl⟩ : ∃ a left', left = a :: left' := by
    cases hlc : left with
    | nil => exact absurd hlc hne
    | cons a left' => exact ⟨a, left', rfl⟩
  rw [hlm₁, hlm₂, hl] at hdec
  -- Peel the two heads apart, then match the two words on their last letter.
  have htail : mid₂ ++ [l₂] = (left' ++ (h₁ :: mid₁)) ++ [l₁] := by
    injection hdec with _ hh
    simpa using hh
  obtain ⟨hmid₂, hlast⟩ := List.append_inj' htail (by simp)
  have hl₂₁ : l₂ = l₁ := by simpa using hlast
  -- `h₁` sits in `lm₂`'s interior …
  have hh₁mem : h₁ ∈ mid₂ := by rw [hmid₂]; simp
  have hlt : h₁.index.val < h₂.index.val := lm_interior_lt_head hn hp hr₂ hlm₂ hh₁mem
  -- … and `l₁ = l₂` is `lm₂`'s last letter, which is its head unless `lm₂` is
  -- the far-commutation word — whose interior is empty, so it has no room.
  rcases lm_last_eq_head_or_far hn hp hr₂ hlm₂ with heq | ⟨_, hmidnil⟩
  · have hle : l₁.index.val ≤ h₁.index.val :=
      lm_head_is_max hn hp hr₁ hlm₁ (by simp)
    rw [← hl₂₁] at hle
    omega
  · rw [hmidnil] at hh₁mem; simp at hh₁mem

/-! ## §4ba  The second of the antichain's three cases

`lm₂ = left ++ lm₁ ++ right` splits three ways, and §4az closed one of them.

| case | status |
|---|---|
| `right = []` — `lm₁` a proper suffix | §4az `lm_not_proper_suffix` |
| `left = []` — `lm₁` a proper prefix | **here** |
| both non-empty — `lm₁` strictly interior | open |

The two are not the same argument run backwards. §4az reads `lm₁`'s **head** out
of `lm₂`'s interior; this one reads `lm₁`'s **last letter** out of it, and the
far-commutation exception is discharged differently — there by its empty
interior, here by looking at what `lm₂`'s interior *begins* with. In both
Yang–Baxter and Bokut–Shiao that first interior letter is exactly one step below
the head (`σᵢ` under `σᵢ₊₁`; `σᵢ₋₁` under `σᵢ`, by `descWord_head`), while
far-commutation demands a drop of at least two.

The third case does **not** follow from these two: there is no way to re-associate
`left ++ lm₁ ++ right` so that either applies, because `lm₁ ++ right` is not
itself a leading monomial. It needs the two `descWord` facts §4az names —
no repeated letter, and adjacent letters dropping by exactly one. The first has
been checked to prove in two lines off `List.nodup_finRange`; it is not stated
here because nothing here would consume it. -/

theorem lm_not_proper_prefix (hn : 0 < n) (hp : HeckeParams)
    {r₁ r₂ : ReductionRule (HeckeGen n) ℝ}
    (hr₁ : r₁ ∈ (heckeCompletedRewritingSystem n hn hp).rules)
    (hr₂ : r₂ ∈ (heckeCompletedRewritingSystem n hn hp).rules)
    {right : Monomial (HeckeGen n)}
    (hdec : r₂.lm (heckeOrder n) = r₁.lm (heckeOrder n) ++ right) :
    right = [] := by
  obtain ⟨h₁, l₁, mid₁, hlm₁⟩ := lm_cons_snoc hn hp hr₁
  obtain ⟨h₂, l₂, mid₂, hlm₂⟩ := lm_cons_snoc hn hp hr₂
  by_contra hne
  rw [hlm₁, hlm₂] at hdec
  have hcons : h₂ :: (mid₂ ++ [l₂]) = h₁ :: ((mid₁ ++ [l₁]) ++ right) := hdec
  obtain ⟨hheads, htail'⟩ := List.cons.inj hcons
  have htail : mid₁ ++ ([l₁] ++ right) = mid₂ ++ [l₂] := by
    simpa using htail'.symm
  -- `right` non-empty pushes `l₁` off the end, so it lands in `lm₂`'s interior.
  obtain ⟨a, hmid₂, ha⟩ : ∃ a, mid₂ = mid₁ ++ a ∧ [l₁] ++ right = a ++ [l₂] := by
    rcases List.append_eq_append_iff.mp htail with ⟨a, ha, hb⟩ | ⟨c, hc, hd⟩
    · exact ⟨a, ha, hb⟩
    · exfalso
      have := congrArg List.length hd
      simp at this
      have hr : right.length = 0 := by omega
      exact hne (List.eq_nil_of_length_eq_zero hr)
  obtain ⟨a', ha'⟩ : ∃ a', a = l₁ :: a' := by
    rcases haa : a with _ | ⟨b, bs⟩
    · exfalso
      rw [haa] at ha; simp at ha
      exact hne (by simpa using ha.2)
    · refine ⟨bs, ?_⟩
      rw [haa] at ha
      injection ha with hh _
      rw [hh]
  have hl₁mem : l₁ ∈ mid₂ := by rw [hmid₂, ha']; simp
  have hlt : l₁.index.val < h₂.index.val := lm_interior_lt_head hn hp hr₂ hlm₂ hl₁mem
  rw [hheads] at hlt
  -- Either `lm₁` ends on its own head — impossible, we just bounded it below it —
  -- or `lm₁` is far-commutation, and then `lm₂`'s interior begins one step down.
  rcases lm_last_eq_head_or_far hn hp hr₁ hlm₁ with heq | ⟨hfar, hmid₁nil⟩
  · omega
  · rw [hmid₁nil, List.nil_append] at hmid₂
    rcases lm_split hn hp hr₂ hlm₂ with
      ⟨hm, _⟩ | ⟨i, j, hj, hh, hm, _⟩ | ⟨i, j, hj, hh, hm, _⟩
      | ⟨i', i, j, hb₁, hb₂, hh, hm, _⟩
    · rw [hm] at hl₁mem; simp at hl₁mem
    · rw [hm] at hl₁mem; simp at hl₁mem; subst hl₁mem
      rw [hheads] at hh; subst hh
      have hcontra : i.val + 1 < j.val := hfar
      omega
    · rw [hm] at hl₁mem; simp at hl₁mem
    · obtain ⟨u, hu⟩ := descWord_head (i := i') (j := j) hb₂
      rw [hm, ha', hu] at hmid₂
      have hll : l₁ = (⟨i'⟩ : HeckeGen n) :=
        (by simpa using hmid₂.symm : _ ∧ _).1
      subst hll
      rw [hheads] at hh; subst hh
      have hcontra : i'.val + 1 < i.val := hfar
      omega

/-! ## §4bb  §4m's antichain, for every `n`

§4az and §4ba closed two of the three cases of `lm₂ = left ++ lm₁ ++ right` and
named what the third needed: that a descending run has no repeated letter, and
that adjacent letters in it drop by exactly one. Both are proved here, and the
third case with them.

`descWord_nodup` is the two-line fact §4ba recorded as tested. `descWord_adjacent`
is the one that needed work, and the route is `descWord_split` plus uniqueness:
splitting the run just above a letter exhibits its successor as the head of the
second piece (`descWord_last`, `descWord_head`), and `nodup_split_unique` — a
letter pins its own position in a duplicate-free list — matches that against the
decomposition in hand. `descWord_adjacent` needs the letter not to be the run's
bottom, which is where `descWord_last` earns its second use.

With those, `lm_not_proper_interior` is a case analysis with two outcomes and no
arithmetic: three of the four families repeat their head as their last letter, so
they would put the same letter twice in a duplicate-free run
(`repeat_of_head_eq_last`); the fourth is far-commutation, whose two letters are
adjacent but drop by at least two, which `descWord_adjacent` forbids.

`lm_infix_antichain` assembles the three cases, and
`inclusion_contexts_empty_general` is §4m's `inclusion_contexts_empty` with the
`n = 4` hypothesis removed — same argument, general antichain underneath.

**This is not yet the inclusion half of the criterion.** It says every inclusion
composition has empty contexts and a shared leading monomial; turning that into
`inclusion_resolves` still needs the classification of *rule pairs* on a shared
leading monomial — either the same rule (`InclusionComposition.spoly_isZero_of_self`)
or §4j's Yang–Baxter/Bokut–Shiao pair (`DegenerateYbBs`) — and that those are the
only two. `mem_heckeCompletedRewritingSystem_rules` (§4at) is the tool for it. -/

theorem descWord_nodup {n : ℕ} (i j : Fin n) : (descWord i j).Nodup := by
  unfold descWord
  refine List.Nodup.map ?_ ?_
  · intro a b hab
    injection hab
  · exact List.nodup_reverse.mpr ((List.nodup_finRange n).filter _)

/-- **The descending run ends on its bottom letter.** -/
theorem descWord_last {n : ℕ} {i j : Fin n} (hj : j.val ≤ i.val) :
    ∃ C, descWord i j = C ++ [(⟨j⟩ : HeckeGen n)] := by
  rcases Nat.eq_or_lt_of_le hj with heq | hlt
  · have : j = i := Fin.ext heq
    subst this
    exact ⟨[], by rw [descWord_self]; rfl⟩
  · have hlt' : j.val + 1 < n := by omega
    refine ⟨descWord i ⟨j.val + 1, hlt'⟩, ?_⟩
    exact descWord_snoc (j := ⟨j.val + 1, hlt'⟩) rfl (by exact hlt)

/-- **In a duplicate-free list, a letter pins its own position.** -/
theorem nodup_split_unique {α : Type*} {L A C T S : List α} {z : α}
    (hnd : L.Nodup) (h₁ : L = A ++ (z :: T)) (h₂ : L = C ++ (z :: S)) :
    A = C ∧ T = S := by
  have hzT : z ∉ T :=
    (List.nodup_cons.mp ((h₁ ▸ hnd : (A ++ (z :: T)).Nodup).of_append_right)).1
  have hzS : z ∉ S :=
    (List.nodup_cons.mp ((h₂ ▸ hnd : (C ++ (z :: S)).Nodup).of_append_right)).1
  have heq : A ++ (z :: T) = C ++ (z :: S) := h₁ ▸ h₂
  rcases List.append_eq_append_iff.mp heq with ⟨a, ha, hb⟩ | ⟨c, hc, hd⟩
  · rcases haa : a with _ | ⟨w, ws⟩
    · rw [haa] at ha hb
      simp at ha hb
      exact ⟨ha.symm, hb⟩
    · exfalso
      rw [haa] at hb
      injection hb with hw hws
      exact hzT (by rw [hws]; simp)
  · rcases hcc : c with _ | ⟨w, ws⟩
    · rw [hcc] at hc hd
      simp at hc hd
      exact ⟨hc, hd.symm⟩
    · exfalso
      rw [hcc] at hd
      injection hd with hw hws
      exact hzS (by rw [hws]; simp)

/-- **Adjacent letters of a descending run drop by exactly one.** -/
theorem descWord_adjacent {n : ℕ} {i j : Fin n} {A B : Monomial (HeckeGen n)}
    {a b : HeckeGen n} (hdec : descWord i j = A ++ (a :: b :: B)) :
    b.index.val + 1 = a.index.val := by
  have hamem : a ∈ descWord i j := by rw [hdec]; simp
  have hale : a.index.val ≤ i.val := descWord_index_le hamem
  have hage : j.val ≤ a.index.val := descWord_index_ge hamem
  -- `a` cannot be the bottom letter: the bottom letter is last, and `a` is not.
  have hgt : j.val < a.index.val := by
    rcases Nat.eq_or_lt_of_le hage with heq | hlt
    · exfalso
      have haj : a = (⟨j⟩ : HeckeGen n) := by
        cases a with | mk idx => exact congrArg HeckeGen.mk (Fin.ext heq.symm)
      obtain ⟨C, hC⟩ := descWord_last (i := i) (j := j) (le_trans hage hale)
      have hC' : descWord i j = C ++ ((⟨j⟩ : HeckeGen n) :: []) := by simpa using hC
      have hd' : descWord i j = A ++ ((⟨j⟩ : HeckeGen n) :: (b :: B)) := by
        rw [hdec, haj]
      obtain ⟨_, hTS⟩ := nodup_split_unique (descWord_nodup i j) hd' hC'
      simp at hTS
    · exact hlt
  -- Split the run just above `a`; the piece below begins one step down.
  have hlt : a.index.val - 1 < n := by omega
  set x' : Fin n := ⟨a.index.val - 1, hlt⟩ with hx'
  have hxk : x'.val + 1 = a.index.val := by simp [hx']; omega
  have hjx' : j.val ≤ x'.val := by simp [hx']; omega
  have hsplit : descWord i j = descWord i a.index ++ descWord x' j :=
    descWord_split (k := a.index) hxk hjx' hale
  obtain ⟨C, hC⟩ := descWord_last (i := i) (j := a.index) hale
  obtain ⟨u, hu⟩ := descWord_head (i := x') (j := j) hjx'
  have hC2 : descWord i j = C ++ (a :: ((⟨x'⟩ : HeckeGen n) :: u)) := by
    rw [hsplit, hC, hu]
    have : a = (⟨a.index⟩ : HeckeGen n) := by cases a with | mk idx => rfl
    rw [← this]
    simp
  obtain ⟨_, hTS⟩ := nodup_split_unique (descWord_nodup i j) hdec hC2
  injection hTS with hb _
  rw [hb]
  exact hxk

/-- Inside a duplicate-free run, a word cannot repeat its own head as its last
letter: `nodup_split_unique` reads the head's position two ways. -/
theorem repeat_of_head_eq_last {n : ℕ} {i j : Fin n}
    {left' mid₁ right' : Monomial (HeckeGen n)} {h₁ l₁ : HeckeGen n}
    (hmid : descWord i j = left' ++ (h₁ :: (mid₁ ++ [l₁])) ++ right')
    (heq : l₁ = h₁) : left' = left' ++ (h₁ :: mid₁) := by
  have h1 : descWord i j
      = left' ++ (h₁ :: ((mid₁ ++ [l₁]) ++ right')) := by rw [hmid]; simp
  have h2 : descWord i j
      = (left' ++ (h₁ :: mid₁)) ++ (h₁ :: right') := by
    rw [hmid, heq]; simp
  exact (nodup_split_unique (descWord_nodup i j) h1 h2).1


/-- **A leading monomial is not strictly interior to another.** -/
theorem lm_not_proper_interior (hn : 0 < n) (hp : HeckeParams)
    {r₁ r₂ : ReductionRule (HeckeGen n) ℝ}
    (hr₁ : r₁ ∈ (heckeCompletedRewritingSystem n hn hp).rules)
    (hr₂ : r₂ ∈ (heckeCompletedRewritingSystem n hn hp).rules)
    {left right : Monomial (HeckeGen n)}
    (hdec : r₂.lm (heckeOrder n) = left ++ r₁.lm (heckeOrder n) ++ right)
    (hlne : left ≠ []) (hrne : right ≠ []) : False := by
  obtain ⟨h₁, l₁, mid₁, hlm₁⟩ := lm_cons_snoc hn hp hr₁
  obtain ⟨h₂, l₂, mid₂, hlm₂⟩ := lm_cons_snoc hn hp hr₂
  obtain ⟨a, left', hL⟩ : ∃ a left', left = a :: left' := by
    cases hlc : left with
    | nil => exact absurd hlc hlne
    | cons a left' => exact ⟨a, left', rfl⟩
  obtain ⟨right', rl, hR⟩ : ∃ right' rl, right = right' ++ [rl] := by
    rcases hrr : right.reverse with _ | ⟨z, zs⟩
    · exact absurd (by simpa using congrArg List.reverse hrr) hrne
    · exact ⟨zs.reverse, z, by simpa using congrArg List.reverse hrr⟩
  rw [hlm₁, hlm₂, hL, hR] at hdec
  -- Peel the heads, then match on the last letter to put all of `lm₁` inside
  -- `lm₂`'s interior.
  have hcons : h₂ :: (mid₂ ++ [l₂])
      = a :: (left' ++ (h₁ :: (mid₁ ++ [l₁])) ++ (right' ++ [rl])) := by
    simpa using hdec
  obtain ⟨-, htail⟩ := List.cons.inj hcons
  have htail' : mid₂ ++ [l₂]
      = (left' ++ (h₁ :: (mid₁ ++ [l₁])) ++ right') ++ [rl] := by
    rw [htail]; simp
  obtain ⟨hmid₂, -⟩ := List.append_inj' htail' (by simp)
  -- `lm₂`'s interior is non-empty and at least two long, so it is the
  -- Bokut–Shiao descending run.
  rcases lm_split hn hp hr₂ hlm₂ with
    ⟨hm, -⟩ | ⟨i, j, hj, -, hm, -⟩ | ⟨i, j, hj, -, hm, -⟩
    | ⟨i', i, j, hb₁, hb₂, -, hm, -⟩
  · rw [hm] at hmid₂; have := congrArg List.length hmid₂; simp at this <;> omega
  · rw [hm] at hmid₂; have := congrArg List.length hmid₂; simp at this <;> omega
  · rw [hm] at hmid₂; have := congrArg List.length hmid₂; simp at this <;> omega
  rw [hm] at hmid₂
  -- Inside a duplicate-free strictly-descending run, `lm₁` has nowhere to sit:
  -- three of its four shapes repeat their head as their last letter, and the
  -- fourth is far-commutation, whose two letters are adjacent but drop by two.
  rcases lm_split hn hp hr₁ hlm₁ with
    ⟨hm₁, hlh⟩ | ⟨p, q, hq, hph, hm₁, hlh⟩ | ⟨p, q, hq, hph, hm₁, hlh⟩
    | ⟨p', p, q, hc₁, hc₂, hph, hm₁, hlh⟩
  · exact absurd (repeat_of_head_eq_last hmid₂ hlh) (by simp)
  · exact absurd (repeat_of_head_eq_last hmid₂ (by rw [hph, hlh])) (by simp)
  · -- far-commutation: adjacent, but a drop of at least two
    rw [hm₁] at hmid₂
    have hadj : l₁.index.val + 1 = h₁.index.val :=
      descWord_adjacent (A := left') (B := right') (by simpa using hmid₂)
    rw [hph, hlh] at hadj
    have : q.val + 1 = p.val := hadj
    omega
  · exact absurd (repeat_of_head_eq_last hmid₂ (by rw [hph, hlh])) (by simp)

/-- **The leading monomials of the completed system form an infix antichain, for
every `n`.** §4m's `completedLMSet_four_infix_antichain` decides this at `n = 4`;
this is the same statement proved, and it is the three cases above assembled. -/
theorem lm_infix_antichain (hn : 0 < n) (hp : HeckeParams)
    {r₁ r₂ : ReductionRule (HeckeGen n) ℝ}
    (hr₁ : r₁ ∈ (heckeCompletedRewritingSystem n hn hp).rules)
    (hr₂ : r₂ ∈ (heckeCompletedRewritingSystem n hn hp).rules)
    {left right : Monomial (HeckeGen n)}
    (hdec : r₂.lm (heckeOrder n) = left ++ r₁.lm (heckeOrder n) ++ right) :
    left = [] ∧ right = [] := by
  by_cases hl : left = []
  · subst hl
    exact ⟨rfl, lm_not_proper_prefix hn hp hr₁ hr₂ (by simpa using hdec)⟩
  · by_cases hrr : right = []
    · subst hrr
      exact absurd (lm_not_proper_suffix hn hp hr₁ hr₂ (by simpa using hdec)) hl
    · exact (lm_not_proper_interior hn hp hr₁ hr₂ hdec hl hrr).elim

/-- **Every inclusion composition of the completed system has empty contexts, for
every `n`.** §4m proves this at `n = 4` off a `decide`d antichain; with
`lm_infix_antichain` the same argument runs at every `n`, and needs no hypothesis
about which rules are involved. -/
theorem inclusion_contexts_empty_general (hn : 0 < n) (hp : HeckeParams)
    (ic : InclusionComposition (HeckeGen n) ℝ (heckeOrder n))
    (hin : ic.inner ∈ (heckeCompletedRewritingSystem n hn hp).rules)
    (hout : ic.outer ∈ (heckeCompletedRewritingSystem n hn hp).rules) :
    ic.left = [] ∧ ic.right = [] ∧
      ic.inner.lm (heckeOrder n) = ic.outer.lm (heckeOrder n) := by
  obtain ⟨hl, hr⟩ := lm_infix_antichain hn hp hin hout ic.decomposition
  refine ⟨hl, hr, ?_⟩
  rw [ic.decomposition, hl, hr]
  simp

/-! ## §4bc  The inclusion half of the criterion, for every `n`

§4bb says every inclusion composition has empty contexts and a shared leading
monomial. One thing stands between that and `IsGrobnerShirshovBasis`'s
`inclusion_resolves`: **which pairs of rules can share a leading monomial**.

`shared_lm_classify` answers it — the same rule, or §4j's Yang–Baxter /
Bokut–Shiao pair, and nothing else. Sixteen cases off
`mem_heckeCompletedRewritingSystem_rules` (§4at), which is finally doing the job
it was written for: this is its first consumer outside `lm_cases`, and the
leading-monomial inversion could not have served, since the conclusion is about
*rules*.

Eleven of the sixteen are impossible and most die on length —
`bsWord₁_length_ge_three` kills every pairing of a Bokut–Shiao word with a
two-letter one, with no arithmetic. The two live off-diagonal cases are
Yang–Baxter against Bokut–Shiao, where matching lengths force the descending run
to be a singleton (`descWord_eq_singleton`) and pin `j = i − 1` — exactly §4j.

`inclusion_resolves_general` then needs **no structure bridge**, unlike the
overlap side's §4av. `InclusionComposition.spoly_isZero_of_scaled` already takes
an arbitrary `ic` and asks only for empty contexts plus a coefficient identity,
so the arbitrary composition is discharged where it stands:
`spoly_isZero_of_self` on the diagonal, and `relations_add_eq_zero` with the two
`lc` lemmas on §4j's pair — the same three lines `ybBsInclusion_spoly_isZero`
uses on the constructed one.

**Half the criterion, and only half.** `IsGrobnerShirshovBasis` also asks
`overlap_resolves` for every `OverlapComposition`; there the Bokut–Shiao × 
Bokut–Shiao cell is closed (§4aw, modulo the deep diagonal) and the rest is not.
This section says nothing about it. -/

/-- A Bokut–Shiao word has length at least three: `bsWord₁_cons` exposes two
letters, and the descending run between them is itself non-empty. -/
theorem bsWord₁_length_ge_three {n : ℕ} {i' i j : Fin n} (hi : i'.val + 1 = i.val)
    (hj : j.val ≤ i'.val) : 3 ≤ (bsWord₁ i j).length := by
  obtain ⟨u, hu⟩ := descWord_head (i := i') (j := j) hj
  rw [bsWord₁_cons hi hj, hu]
  simp

/-- A descending run of length one is the singleton at its own top. -/
theorem descWord_eq_singleton {n : ℕ} {i' j : Fin n} (hj : j.val ≤ i'.val)
    {z : HeckeGen n} (h : descWord i' j = [z]) : j = i' ∧ z = ⟨i'⟩ := by
  obtain ⟨u, hu⟩ := descWord_head (i := i') (j := j) hj
  -- rewrite a COPY: `h` itself is needed unmutated below.
  have hz : z = (⟨i'⟩ : HeckeGen n) := by
    have h' := h
    rw [hu] at h'
    exact (by simpa using h'.symm : _ ∧ _).1
  refine ⟨?_, hz⟩
  have hsing : descWord i' j = descWord i' i' := by
    rw [h, hz, descWord_self]
  exact descWord_bot_inj hj le_rfl hsing

/-- **Two rules sharing a leading monomial are the same rule, or §4j's pair.** -/
theorem shared_lm_classify (hn : 0 < n) (hp : HeckeParams)
    {r₁ r₂ : ReductionRule (HeckeGen n) ℝ}
    (hr₁ : r₁ ∈ (heckeCompletedRewritingSystem n hn hp).rules)
    (hr₂ : r₂ ∈ (heckeCompletedRewritingSystem n hn hp).rules)
    (hlm : r₁.lm (heckeOrder n) = r₂.lm (heckeOrder n)) :
    r₁ = r₂
    ∨ (∃ i' i : Fin n, i'.val + 1 = i.val
        ∧ ((r₁ = yangBaxterRelation i' i ∧ r₂ = bokutShiaoRelation i' i i')
           ∨ (r₁ = bokutShiaoRelation i' i i' ∧ r₂ = yangBaxterRelation i' i))) := by
  rcases mem_heckeCompletedRewritingSystem_rules hn hp hr₁ with
    ⟨a, ha⟩ | ⟨a, b, hab, ha⟩ | ⟨a, b, hab, ha⟩ | ⟨a', a, b, ha₁, ha₂, ha⟩
  -- ── r₁ quadratic ──────────────────────────────────────────────────────────
  · rcases mem_heckeCompletedRewritingSystem_rules hn hp hr₂ with
      ⟨c, hc⟩ | ⟨c, d, hcd, hc⟩ | ⟨c, d, hcd, hc⟩ | ⟨c', c, d, hc₁, hc₂, hc⟩
    · rw [ha, hc, heckeRelation_lm, heckeRelation_lm] at hlm
      have : a = c := by simpa using hlm
      exact Or.inl (by rw [ha, hc, this])
    · rw [ha, hc, heckeRelation_lm, yangBaxterRelation_lm c d (by omega)] at hlm
      simp at hlm
    · rw [ha, hc, heckeRelation_lm, farCommRelation_lm c d (by omega)] at hlm
      obtain ⟨h1, h2⟩ : a = c ∧ a = d := by simpa using hlm
      omega
    · rw [ha, hc, heckeRelation_lm, bokutShiaoRelation_lm hc₁ hc₂] at hlm
      have h3 := bsWord₁_length_ge_three hc₁ hc₂
      rw [← hlm] at h3; simp at h3
  -- ── r₁ Yang–Baxter ────────────────────────────────────────────────────────
  · rcases mem_heckeCompletedRewritingSystem_rules hn hp hr₂ with
      ⟨c, hc⟩ | ⟨c, d, hcd, hc⟩ | ⟨c, d, hcd, hc⟩ | ⟨c', c, d, hc₁, hc₂, hc⟩
    · rw [ha, hc, yangBaxterRelation_lm a b (by omega), heckeRelation_lm] at hlm
      simp at hlm
    · rw [ha, hc, yangBaxterRelation_lm a b (by omega),
        yangBaxterRelation_lm c d (by omega)] at hlm
      obtain ⟨h1, h2, -⟩ : b = d ∧ a = c ∧ b = d := by simpa using hlm
      exact Or.inl (by rw [ha, hc, h1, h2])
    · rw [ha, hc, yangBaxterRelation_lm a b (by omega),
        farCommRelation_lm c d (by omega)] at hlm
      simp at hlm
    · rw [ha, hc, yangBaxterRelation_lm a b (by omega),
        bokutShiaoRelation_lm hc₁ hc₂, bsWord₁_cons hc₁ hc₂] at hlm
      obtain ⟨hbc, htail⟩ := List.cons.inj hlm
      have htail' : [(⟨a⟩ : HeckeGen n)] ++ [(⟨b⟩ : HeckeGen n)]
          = descWord c' d ++ [(⟨c⟩ : HeckeGen n)] := htail
      obtain ⟨hrun, -⟩ := List.append_inj' htail' (by simp)
      obtain ⟨hdc, hac⟩ := descWord_eq_singleton hc₂ hrun.symm
      have hbc' : b = c := congrArg HeckeGen.index hbc
      have hac' : a = c' := congrArg HeckeGen.index hac
      have hda : d = a := hdc.trans hac'.symm
      have hc2 : r₂ = bokutShiaoRelation a b a := by
        rw [hc, ← hac', ← hbc', hda]
      exact Or.inr ⟨a, b, hab.symm, Or.inl ⟨ha, hc2⟩⟩
  -- ── r₁ far commutation ────────────────────────────────────────────────────
  · rcases mem_heckeCompletedRewritingSystem_rules hn hp hr₂ with
      ⟨c, hc⟩ | ⟨c, d, hcd, hc⟩ | ⟨c, d, hcd, hc⟩ | ⟨c', c, d, hc₁, hc₂, hc⟩
    · rw [ha, hc, farCommRelation_lm a b (by omega), heckeRelation_lm] at hlm
      obtain ⟨h1, h2⟩ : a = c ∧ b = c := by simpa using hlm
      omega
    · rw [ha, hc, farCommRelation_lm a b (by omega),
        yangBaxterRelation_lm c d (by omega)] at hlm
      simp at hlm
    · rw [ha, hc, farCommRelation_lm a b (by omega),
        farCommRelation_lm c d (by omega)] at hlm
      obtain ⟨h1, h2⟩ : a = c ∧ b = d := by simpa using hlm
      exact Or.inl (by rw [ha, hc, h1, h2])
    · rw [ha, hc, farCommRelation_lm a b (by omega),
        bokutShiaoRelation_lm hc₁ hc₂] at hlm
      have h3 := bsWord₁_length_ge_three hc₁ hc₂
      rw [← hlm] at h3; simp at h3
  -- ── r₁ Bokut–Shiao ────────────────────────────────────────────────────────
  · rcases mem_heckeCompletedRewritingSystem_rules hn hp hr₂ with
      ⟨c, hc⟩ | ⟨c, d, hcd, hc⟩ | ⟨c, d, hcd, hc⟩ | ⟨c', c, d, hc₁, hc₂, hc⟩
    · rw [ha, hc, bokutShiaoRelation_lm ha₁ ha₂, heckeRelation_lm] at hlm
      have h3 := bsWord₁_length_ge_three ha₁ ha₂
      rw [hlm] at h3; simp at h3
    · rw [ha, hc, bokutShiaoRelation_lm ha₁ ha₂, bsWord₁_cons ha₁ ha₂,
        yangBaxterRelation_lm c d (by omega)] at hlm
      obtain ⟨hac, htail⟩ := List.cons.inj hlm
      have htail' : descWord a' b ++ [(⟨a⟩ : HeckeGen n)]
          = [(⟨c⟩ : HeckeGen n)] ++ [(⟨d⟩ : HeckeGen n)] := htail
      obtain ⟨hrun, -⟩ := List.append_inj' htail' (by simp)
      obtain ⟨hba, hca⟩ := descWord_eq_singleton ha₂ hrun
      have had : a = d := congrArg HeckeGen.index hac
      have hca' : c = a' := congrArg HeckeGen.index hca
      have hba' : b = a' := hba.trans (by rfl)
      have ha2 : r₁ = bokutShiaoRelation a' a a' := by rw [ha, hba']
      have hc2 : r₂ = yangBaxterRelation a' a := by rw [hc, ← hca', ← had]
      exact Or.inr ⟨a', a, ha₁, Or.inr ⟨ha2, hc2⟩⟩
    · rw [ha, hc, bokutShiaoRelation_lm ha₁ ha₂,
        farCommRelation_lm c d (by omega)] at hlm
      have h3 := bsWord₁_length_ge_three ha₁ ha₂
      rw [hlm] at h3; simp at h3
    · rw [ha, hc, bokutShiaoRelation_lm ha₁ ha₂, bokutShiaoRelation_lm hc₁ hc₂,
        bsWord₁_cons ha₁ ha₂, bsWord₁_cons hc₁ hc₂] at hlm
      obtain ⟨hac, htail⟩ := List.cons.inj hlm
      have hac' : a = c := congrArg HeckeGen.index hac
      subst hac'
      have ha'c' : a' = c' := Fin.ext (by omega)
      subst ha'c'
      obtain ⟨hrun, -⟩ := List.append_inj' htail (by simp)
      have hbd : b = d := descWord_bot_inj ha₂ hc₂ hrun
      exact Or.inl (by rw [ha, hc, hbd])

/-- **The inclusion half of the Gröbner–Shirshov condition, for every `n`.** -/
theorem inclusion_resolves_general (hn : 0 < n) (hp : HeckeParams)
    (ic : InclusionComposition (HeckeGen n) ℝ (heckeOrder n))
    (hin : ic.inner ∈ (heckeCompletedRewritingSystem n hn hp).rules)
    (hout : ic.outer ∈ (heckeCompletedRewritingSystem n hn hp).rules) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      ic.spoly nf ∧ nf.isZero := by
  obtain ⟨hl, hr, hlmeq⟩ := inclusion_contexts_empty_general hn hp ic hin hout
  rcases shared_lm_classify hn hp hin hout hlmeq with hsame | ⟨i', i, hi, hpair⟩
  · exact reducesToNF_self_of_isZero (ic.spoly_isZero_of_self hsame)
  · refine reducesToNF_self_of_isZero (ic.spoly_isZero_of_scaled hl hr ?_)
    intro m
    rcases hpair with ⟨hinn, hout'⟩ | ⟨hinn, hout'⟩
    · rw [hinn, hout', DegenerateYbBs.yangBaxter_lc hi, DegenerateYbBs.bokutShiao_lc hi]
      have := DegenerateYbBs.relations_add_eq_zero hi m
      linarith
    · rw [hinn, hout', DegenerateYbBs.yangBaxter_lc hi, DegenerateYbBs.bokutShiao_lc hi]
      have := DegenerateYbBs.relations_add_eq_zero hi m
      linarith

/-! ## §4bd  One bridge for every family, and the first column crossed

§4av built a bridge from an arbitrary `OverlapComposition` to the constructed
`CornerGeneral.oc`, and it was written for that one family. Reading the file's
composition namespaces afterwards: the *reduction chains* for the other cells
mostly already exist — `farComm_quad_resolves`, `yangBaxter_quad_resolves`,
`bokutShiao_quad_resolves`, `quad_farComm_resolves`, the four
`BraidSelfOverlap` theorems, `FarCommCyclic.bokutShiao_resolves`, and so on.
What is missing for each is only its bridge.

`oc_ext_of_left_ne_nil` supplies all of them at once: **two overlap compositions
with the same two rules and non-empty left contexts are equal.** §4au is what
makes it true — with the overlap a single letter `x`, `lm₁ = left ++ [x]` fixes
`left` and `x`, and `lm₂ = [x] ++ right` then fixes `right`, so nothing is left
to differ. It needs no hypothesis about which rules are involved, and no case
analysis.

`quad_right_resolves` is the first column crossed with it: the criterion's
obligation for an arbitrary composition whose *second* rule is quadratic,
whatever the first one is. Each of the four branches reads `x` off `lm₁`'s last
letter, names the constructed composition, and hands it to the chain that was
already there — `quadSelfOverlap_resolves` on the diagonal and the three
`CyclicQuad` theorems elsewhere.

`oc.left ≠ []` carries over from §4au, as on the corner side. The degenerate
`left = []` compositions are not covered here. -/

/-- **An overlap composition with a non-empty left context is determined by its
two rules.** -/
theorem oc_ext_of_left_ne_nil (hn : 0 < n) (hp : HeckeParams)
    {oc₁ oc₂ : OverlapComposition (HeckeGen n) ℝ (heckeOrder n)}
    (hm₁ : oc₁.rule₁ ∈ (heckeCompletedRewritingSystem n hn hp).rules)
    (hm₂ : oc₁.rule₂ ∈ (heckeCompletedRewritingSystem n hn hp).rules)
    (hr₁ : oc₁.rule₁ = oc₂.rule₁) (hr₂ : oc₁.rule₂ = oc₂.rule₂)
    (hl₁ : oc₁.left ≠ []) (hl₂ : oc₂.left ≠ []) :
    oc₁ = oc₂ := by
  -- Both overlaps are single letters …
  have ho₁ : oc₁.overlap.length = 1 := overlap_length_one hn hp hm₁ hm₂ hl₁
  have ho₂ : oc₂.overlap.length = 1 :=
    overlap_length_one hn hp (hr₁ ▸ hm₁) (hr₂ ▸ hm₂) hl₂
  obtain ⟨x, hx⟩ : ∃ x, oc₁.overlap = [x] := by
    rcases hoc : oc₁.overlap with _ | ⟨x, xs⟩
    · rw [hoc] at ho₁; simp at ho₁
    · refine ⟨x, ?_⟩
      rw [hoc] at ho₁; simp at ho₁
      rw [ho₁]
  obtain ⟨y, hy⟩ : ∃ y, oc₂.overlap = [y] := by
    rcases hoc : oc₂.overlap with _ | ⟨y, ys⟩
    · rw [hoc] at ho₂; simp at ho₂
    · refine ⟨y, ?_⟩
      rw [hoc] at ho₂; simp at ho₂
      rw [ho₂]
  -- … so `lm₁` splits the same way for both, and likewise `lm₂`.
  have hd₁ : oc₁.left ++ [x] = oc₂.left ++ [y] := by
    rw [← hx, ← hy, ← oc₁.lm₁_decomp, ← oc₂.lm₁_decomp, hr₁]
  obtain ⟨hleft, hxy'⟩ := List.append_inj' hd₁ (by simp)
  have hxy : x = y := by simpa using hxy'
  have hd₂ : [x] ++ oc₁.right = [y] ++ oc₂.right := by
    rw [← hx, ← hy, ← oc₁.lm₂_decomp, ← oc₂.lm₂_decomp, hr₂]
  have hright : oc₁.right = oc₂.right := by
    rw [hxy] at hd₂
    simpa using hd₂
  have hover : oc₁.overlap = oc₂.overlap := by rw [hx, hy, hxy]
  -- Every data field agrees; the three `Prop` fields are irrelevant.  These must
  -- be `subst`, not `rw`: the overlap occurs in the decomposition proofs.
  cases oc₁ with
  | mk a₁ a₂ al ao ar ad₁ ad₂ ane =>
    cases oc₂ with
    | mk b₁ b₂ bl bo br bd₁ bd₂ bne =>
      simp only at hr₁ hr₂ hleft hright hover
      subst hr₁; subst hr₂; subst hleft; subst hright; subst hover
      rfl

/-- **The `? × quadratic` column of `overlap_resolves`, for an arbitrary
composition.** -/
theorem quad_right_resolves (hn : 0 < n) (hp : HeckeParams)
    {oc : OverlapComposition (HeckeGen n) ℝ (heckeOrder n)} {x : Fin n}
    (hm₁ : oc.rule₁ ∈ (heckeCompletedRewritingSystem n hn hp).rules)
    (hqr : oc.rule₂ = heckeRelation x hp)
    (hl : oc.left ≠ []) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      oc.spoly nf ∧ nf.isZero := by
  have hm₂ : oc.rule₂ ∈ (heckeCompletedRewritingSystem n hn hp).rules := by
    rw [hqr]; exact heckeRelation_mem hn hp x
  -- The overlap is the single letter `σₓ`, so `lm₁` ends in it.
  have hone := overlap_length_one hn hp hm₁ hm₂ hl
  obtain ⟨z, hz⟩ : ∃ z, oc.overlap = [z] := by
    rcases hoc : oc.overlap with _ | ⟨z, zs⟩
    · rw [hoc] at hone; simp at hone
    · refine ⟨z, ?_⟩
      rw [hoc] at hone; simp at hone
      rw [hone]
  have hzx : z = (⟨x⟩ : HeckeGen n) := by
    have hd := oc.lm₂_decomp
    rw [hqr, heckeRelation_lm, hz] at hd
    exact (List.cons.inj hd).1.symm
  have hlm₁ : oc.rule₁.lm (heckeOrder n) = oc.left ++ [(⟨x⟩ : HeckeGen n)] := by
    rw [oc.lm₁_decomp, hz, hzx]
  rcases mem_heckeCompletedRewritingSystem_rules hn hp hm₁ with
    ⟨i, ha⟩ | ⟨i, j, hij, ha⟩ | ⟨i, j, hij, ha⟩ | ⟨i', i, j, hb₁, hb₂, ha⟩
  · -- quadratic × quadratic: the target is `quadSelfOverlap`
    rw [ha, heckeRelation_lm] at hlm₁
    have hlm₁' : [(⟨i⟩ : HeckeGen n)] ++ [(⟨i⟩ : HeckeGen n)]
        = oc.left ++ [(⟨x⟩ : HeckeGen n)] := hlm₁
    obtain ⟨hle, hxe⟩ := List.append_inj' hlm₁' (by simp)
    have hxi : x = i := by simpa using hxe.symm
    have hbr : oc = quadSelfOverlap i hp := by
      refine oc_ext_of_left_ne_nil hn hp hm₁ hm₂ ?_ ?_ hl (by simp [quadSelfOverlap])
      · rw [ha]; rfl
      · rw [hqr]; exact congrArg (fun t => heckeRelation t hp) hxi
    rw [hbr]
    exact quadSelfOverlap_resolves hn i hp
  · -- Yang–Baxter × quadratic
    rw [ha, yangBaxterRelation_lm i j (by omega)] at hlm₁
    have hlm₁' : [(⟨j⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] ++ [(⟨j⟩ : HeckeGen n)]
        = oc.left ++ [(⟨x⟩ : HeckeGen n)] := hlm₁
    obtain ⟨hle, hxe⟩ := List.append_inj' hlm₁' (by simp)
    have hxj : x = j := by simpa using hxe.symm
    have hbr : oc = CyclicQuad.oc hp (yangBaxterRelation i j)
        [(⟨j⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] j
        (yangBaxterRelation_lm i j (by omega)) := by
      refine oc_ext_of_left_ne_nil hn hp hm₁ hm₂ ?_ ?_ hl (by simp [CyclicQuad.oc])
      · rw [ha]; rfl
      · rw [hqr]; exact congrArg (fun t => heckeRelation t hp) hxj
    rw [hbr]
    exact CyclicQuad.yangBaxter_quad_resolves hn hp (by omega)
  · -- far commutation × quadratic
    rw [ha, farCommRelation_lm i j (by omega)] at hlm₁
    have hlm₁' : [(⟨i⟩ : HeckeGen n)] ++ [(⟨j⟩ : HeckeGen n)]
        = oc.left ++ [(⟨x⟩ : HeckeGen n)] := hlm₁
    obtain ⟨hle, hxe⟩ := List.append_inj' hlm₁' (by simp)
    have hxj : x = j := by simpa using hxe.symm
    have hbr : oc = CyclicQuad.oc hp (farCommRelation i j) [(⟨i⟩ : HeckeGen n)] j
        (farCommRelation_lm i j (by omega)) := by
      refine oc_ext_of_left_ne_nil hn hp hm₁ hm₂ ?_ ?_ hl (by simp [CyclicQuad.oc])
      · rw [ha]; rfl
      · rw [hqr]; exact congrArg (fun t => heckeRelation t hp) hxj
    rw [hbr]
    exact CyclicQuad.farComm_quad_resolves hn hp hij
  · -- Bokut–Shiao × quadratic
    rw [ha, bokutShiaoRelation_lm hb₁ hb₂, bsWord₁] at hlm₁
    obtain ⟨hle, hxe⟩ := List.append_inj' hlm₁ (by simp)
    have hxi : x = i := by simpa using hxe.symm
    have hbr : oc = CyclicQuad.oc hp (bokutShiaoRelation i' i j) (descWord i j) i
        (bokutShiaoRelation_lm hb₁ hb₂) := by
      refine oc_ext_of_left_ne_nil hn hp hm₁ hm₂ ?_ ?_ hl ?_
      · rw [ha]; rfl
      · rw [hqr]; exact congrArg (fun t => heckeRelation t hp) hxi
      · obtain ⟨u, hu⟩ := descWord_head (i := i) (j := j) (by omega)
        show descWord i j ≠ []
        rw [hu]; simp
    rw [hbr]
    exact CyclicQuad.bokutShiao_quad_resolves hn hp hb₁ hb₂

/-! ## §4be  The mirror column, and the one place two chains are needed

`quad_left_resolves` is §4bd's column reflected: the criterion's obligation for an
arbitrary composition whose **first** rule is quadratic. Same shape — the overlap
letter is read off `lm₁`, the constructed composition is named, and
`oc_ext_of_left_ne_nil` does the rest.

One branch is not a mirror image, and the file's own docstring is what flags it.
`CyclicQuadLeft.quad_bokutShiao_resolves` covers Bokut–Shiao **at `j = i − 1`
only**: `bsWord₂ i' i j` puts its extra letter on the left, so for `j < i − 1`
the second word is not of the form its chain needs. The rest is `QuadBokutShiao`,
a whole namespace written for exactly that gap — *"this covers precisely what §4q
leaves open"*. So this branch splits on `Nat.eq_or_lt_of_le` and calls a different
chain on each side. Nothing about the composition changes across the split; only
which reduction reaches zero does.

That is worth noticing before crossing the remaining columns: an existing
`_resolves` may cover less of its cell than its name suggests, and the boundary
is in the docstring rather than the statement. -/

theorem quad_left_resolves (hn : 0 < n) (hp : HeckeParams)
    {oc : OverlapComposition (HeckeGen n) ℝ (heckeOrder n)} {x : Fin n}
    (hql : oc.rule₁ = heckeRelation x hp)
    (hm₂ : oc.rule₂ ∈ (heckeCompletedRewritingSystem n hn hp).rules)
    (hl : oc.left ≠ []) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      oc.spoly nf ∧ nf.isZero := by
  have hm₁ : oc.rule₁ ∈ (heckeCompletedRewritingSystem n hn hp).rules := by
    rw [hql]; exact heckeRelation_mem hn hp x
  have hone := overlap_length_one hn hp hm₁ hm₂ hl
  obtain ⟨z, hz⟩ : ∃ z, oc.overlap = [z] := by
    rcases hoc : oc.overlap with _ | ⟨z, zs⟩
    · rw [hoc] at hone; simp at hone
    · refine ⟨z, ?_⟩
      rw [hoc] at hone; simp at hone
      rw [hone]
  -- `lm₁ = σₓσₓ` with a non-empty left context forces both halves to be `σₓ`.
  have hd₁ : [(⟨x⟩ : HeckeGen n)] ++ [(⟨x⟩ : HeckeGen n)] = oc.left ++ [z] := by
    rw [← hz, ← oc.lm₁_decomp, hql, heckeRelation_lm]; rfl
  obtain ⟨hle, hze⟩ := List.append_inj' hd₁ (by simp)
  have hzx : z = (⟨x⟩ : HeckeGen n) := by simpa using hze.symm
  have hlm₂ : oc.rule₂.lm (heckeOrder n) = (⟨x⟩ : HeckeGen n) :: oc.right := by
    rw [oc.lm₂_decomp, hz, hzx]; rfl
  have hlne : oc.left ≠ [] := hl
  rcases mem_heckeCompletedRewritingSystem_rules hn hp hm₂ with
    ⟨c, hc⟩ | ⟨c, d, hcd, hc⟩ | ⟨c, d, hcd, hc⟩ | ⟨c', c, d, hc₁, hc₂, hc⟩
  · -- quadratic × quadratic
    rw [hc, heckeRelation_lm] at hlm₂
    have hcx : c = x := congrArg HeckeGen.index (List.cons.inj hlm₂).1
    have hbr : oc = quadSelfOverlap x hp := by
      refine oc_ext_of_left_ne_nil hn hp hm₁ hm₂ ?_ ?_ hl (by simp [quadSelfOverlap])
      · rw [hql]; rfl
      · rw [hc, hcx]; rfl
    rw [hbr]; exact quadSelfOverlap_resolves hn x hp
  · -- quadratic × Yang–Baxter
    rw [hc, yangBaxterRelation_lm c d (by omega)] at hlm₂
    have hxd : x = d := (congrArg HeckeGen.index (List.cons.inj hlm₂).1).symm
    have hbr : oc = CyclicQuadLeft.oc hp (yangBaxterRelation c d)
        [(⟨c⟩ : HeckeGen n), (⟨d⟩ : HeckeGen n)] d
        (yangBaxterRelation_lm c d (by omega)) := by
      refine oc_ext_of_left_ne_nil hn hp hm₁ hm₂ ?_ ?_ hl (by simp [CyclicQuadLeft.oc])
      · rw [hql]; exact congrArg (fun t => heckeRelation t hp) hxd
      · rw [hc]; rfl
    rw [hbr]; exact CyclicQuadLeft.quad_yangBaxter_resolves hn hp (by omega)
  · -- quadratic × far commutation
    rw [hc, farCommRelation_lm c d (by omega)] at hlm₂
    have hxc : x = c := (congrArg HeckeGen.index (List.cons.inj hlm₂).1).symm
    have hbr : oc = CyclicQuadLeft.oc hp (farCommRelation c d) [(⟨d⟩ : HeckeGen n)] c
        (farCommRelation_lm c d (by omega)) := by
      refine oc_ext_of_left_ne_nil hn hp hm₁ hm₂ ?_ ?_ hl (by simp [CyclicQuadLeft.oc])
      · rw [hql]; exact congrArg (fun t => heckeRelation t hp) hxc
      · rw [hc]; rfl
    rw [hbr]; exact CyclicQuadLeft.quad_farComm_resolves hn hp hcd
  · -- quadratic × Bokut–Shiao: two chains, split on whether `d` is `c − 1`
    have hxc : x = c := by
      have := hlm₂
      rw [hc, bokutShiaoRelation_lm hc₁ hc₂, bsWord₁_cons hc₁ hc₂] at this
      exact (congrArg HeckeGen.index (List.cons.inj this).1).symm
    rcases Nat.eq_or_lt_of_le hc₂ with heq | hlt
    · -- `d = c − 1`: §4q's own chain reaches it
      have hdc : d = c' := Fin.ext heq
      have hbr : oc = CyclicQuadLeft.oc hp (bokutShiaoRelation c' c c')
          [(⟨c'⟩ : HeckeGen n), (⟨c⟩ : HeckeGen n)] c
          (by rw [bokutShiaoRelation_lm hc₁ (le_refl _), bsWord₁_at_pred hc₁]) := by
        refine oc_ext_of_left_ne_nil hn hp hm₁ hm₂ ?_ ?_ hl
          (by simp [CyclicQuadLeft.oc])
        · rw [hql]; exact congrArg (fun t => heckeRelation t hp) hxc
        · rw [hc, hdc]; rfl
      rw [hbr]; exact CyclicQuadLeft.quad_bokutShiao_resolves hn hp hc₁
    · -- `d < c − 1`: the `QuadBokutShiao` chain, which exists for exactly this
      have hlt' : c'.val - 1 < n := by omega
      obtain ⟨c'', hc''⟩ : ∃ c'' : Fin n, c''.val + 1 = c'.val ∧ d.val ≤ c''.val := by
        exact ⟨⟨c'.val - 1, hlt'⟩, by simp; omega, by simp; omega⟩
      have hbr : oc = CyclicQuadLeft.oc hp (bokutShiaoRelation c' c d)
          ((⟨c'⟩ : HeckeGen n) :: (descWord c'' d ++ [(⟨c⟩ : HeckeGen n)])) c
          (QuadBokutShiao.bs_lm hc₁ (by omega) (descWord_cons hc''.1 hc''.2)) := by
        refine oc_ext_of_left_ne_nil hn hp hm₁ hm₂ ?_ ?_ hl
          (by simp [CyclicQuadLeft.oc])
        · rw [hql]; exact congrArg (fun t => heckeRelation t hp) hxc
        · rw [hc]; rfl
      rw [hbr]
      exact QuadBokutShiao.resolves hp hn hc₁ hc''.1 hc''.2

/-! ## §4bf  The `BS × FC` cell is a four-way split — a map, not a result

§4be's lesson applied to the next cell, before writing any of it: **read what
each chain covers, not what it is called.** Doing that for Bokut–Shiao against
far-commutation turns up four namespaces, not one, partitioned by where the
far-commutation rule's bottom index `j₀` sits relative to the Bokut–Shiao
bottom `j`. Both rules lead through `σᵢ`, so the composition is the same shape
throughout; only the reduction differs.

| `j₀` vs `j` | chain | target |
|---|---|---|
| `j₀ + 1 < j` | `CyclicFarCommLow.bokutShiao_resolves` | `CyclicFarCommLow.oc` |
| `j₀ + 1 = j` | `BokutShiaoFarComm.oc_reduces_to_zero` (§4o) | `BokutShiaoFarComm.oc` |
| `j₀ = j` | `BokutShiaoFarCommSame.oc_reduces_to_zero` | `BokutShiaoFarCommSame.oc` |
| `j < j₀` | `CyclicFarCommInner.oc_reduces_to_zero` | `CyclicFarCommLow.oc` |

The partition is complete: `farCommRelation i j₀` exists only for `j₀ + 1 < i`
and the Bokut–Shiao side has `j ≤ i − 1`, so every legal pair falls in exactly
one row. Note the last row shares its *target* with the first while needing a
different chain — `σ_{j₀}` lands **inside** the descending run there rather than
below it, and `CyclicFarCommInner` is the namespace for that.

**Why this is a map and not a theorem.** The three upper rows would go the way
§4bd and §4be do: name the constructed composition, apply
`oc_ext_of_left_ne_nil`. The fourth will not. `CyclicFarCommInner.oc_reduces_to_zero`
asks for four structural hypotheses — `hsplit`, `hsplit'`, `hB`, `hfarA` —
exhibiting how `descWord i j` breaks at `σ_{j₀}`, which a caller has to build
with `descWord_split` rather than read off a leading monomial.

So this cell is **not** the one-application-per-column shape the two quadratic
columns had, and saying so is the point of this section. `oc_ext_of_left_ne_nil`
still does the bridging; what it does not do is choose the chain. -/

/-! ## §4bg  The braid-word cell — the clean case, measured as such

§4bf read the `BS × FC` cell before writing it and found a four-way split. The
same reading applied to the braid-word families finds the opposite, and the
reason is in their own docstrings: `wHi i' i` carries **exactly two** rules
(§4j), and on the other side *"`rule₁` cannot double: `j₁ ≤ i − 2` puts its
leading monomial strictly longer than the braid word"*. So `BraidSelfOverlap`'s
four theorems are not a sample of a larger family — they are all of it.

`lm_eq_wHi_cases` turns that into something a caller can use: a rule of the
completed system leading on `wHi i' i` **is** `yangBaxterRelation i' i` or
`bokutShiaoRelation i' i i'`. The quadratic and far-commutation words are the
wrong length, and a Bokut–Shiao word reaches length three only when its
descending run is a singleton (`descWord_eq_singleton`), which forces `j = i − 1`.

`braid_self_resolves` is then two applications of `lm_eq_wHi_cases` and one of
`oc_ext_of_left_ne_nil` per branch. Note the bridge is unusually direct here:
`BraidSelfOverlap.oc` takes its two rules as *parameters*, so the constructed
composition already has the arbitrary one's rules and the rule-equality side
conditions are the classification's own output.

Cells crossed so far, all under `oc.left ≠ []`: `BS × BS` (§4aw, modulo the deep
diagonal), `? × quadratic` (§4bd), `quadratic × ?` (§4be), and the braid word
here. `BS × FC` is mapped but not crossed (§4bf). -/

/-- **Only two rules lead on the braid word.** No hypothesis relating `i'` to
`i` is needed: matching a leading monomial against `[σᵢ, σᵢ', σᵢ]` *forces*
`i' + 1 = i` in both surviving families, so the side condition is an output
rather than an input. -/
theorem lm_eq_wHi_cases (hn : 0 < n) (hp : HeckeParams) {i' i : Fin n}
    {r : ReductionRule (HeckeGen n) ℝ}
    (hm : r ∈ (heckeCompletedRewritingSystem n hn hp).rules)
    (hlm : r.lm (heckeOrder n) = BraidSelfOverlap.wHi i' i) :
    r = yangBaxterRelation i' i ∨ r = bokutShiaoRelation i' i i' := by
  rcases mem_heckeCompletedRewritingSystem_rules hn hp hm with
    ⟨a, ha⟩ | ⟨a, b, hab, ha⟩ | ⟨a, b, hab, ha⟩ | ⟨a', a, b, hb₁, hb₂, ha⟩
  · rw [ha, heckeRelation_lm] at hlm
    simp [BraidSelfOverlap.wHi] at hlm
  · rw [ha, yangBaxterRelation_lm a b (by omega), BraidSelfOverlap.wHi] at hlm
    obtain ⟨hbi, hai', -⟩ : b = i ∧ a = i' ∧ b = i := by simpa using hlm
    exact Or.inl (by rw [ha, hbi, hai'])
  · rw [ha, farCommRelation_lm a b (by omega)] at hlm
    simp [BraidSelfOverlap.wHi] at hlm
  · rw [ha, bokutShiaoRelation_lm hb₁ hb₂, bsWord₁_cons hb₁ hb₂,
      BraidSelfOverlap.wHi] at hlm
    obtain ⟨hai, htail⟩ := List.cons.inj hlm
    have hai' : a = i := congrArg HeckeGen.index hai
    have hrun : descWord a' b = [(⟨i'⟩ : HeckeGen n)] := by
      have h2 : descWord a' b ++ [(⟨a⟩ : HeckeGen n)]
          = [(⟨i'⟩ : HeckeGen n)] ++ [(⟨i⟩ : HeckeGen n)] := htail
      exact (List.append_inj' h2 (by simp)).1
    obtain ⟨hba', hz⟩ := descWord_eq_singleton hb₂ hrun
    have ha'i' : a' = i' := (congrArg HeckeGen.index hz).symm
    exact Or.inr (by rw [ha, hai', ha'i', hba', ha'i'])

/-- **The braid-word cell of `overlap_resolves`, for an arbitrary composition.** -/
theorem braid_self_resolves (hn : 0 < n) (hp : HeckeParams)
    {oc : OverlapComposition (HeckeGen n) ℝ (heckeOrder n)} {i' i : Fin n}
    (hi : i'.val + 1 = i.val)
    (hm₁ : oc.rule₁ ∈ (heckeCompletedRewritingSystem n hn hp).rules)
    (hm₂ : oc.rule₂ ∈ (heckeCompletedRewritingSystem n hn hp).rules)
    (h₁ : oc.rule₁.lm (heckeOrder n) = BraidSelfOverlap.wHi i' i)
    (h₂ : oc.rule₂.lm (heckeOrder n) = BraidSelfOverlap.wHi i' i)
    (hl : oc.left ≠ []) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      oc.spoly nf ∧ nf.isZero := by
  rcases lm_eq_wHi_cases hn hp hm₁ h₁ with e₁ | e₁ <;>
    rcases lm_eq_wHi_cases hn hp hm₂ h₂ with e₂ | e₂
  · have hbr : oc = BraidSelfOverlap.oc (i' := i') (i := i)
        (yangBaxterRelation i' i) (yangBaxterRelation i' i)
        (BraidSelfOverlap.yb_hlm i' i hi) (BraidSelfOverlap.yb_hlm i' i hi) :=
      oc_ext_of_left_ne_nil hn hp hm₁ hm₂ e₁ e₂ hl (by simp [BraidSelfOverlap.oc])
    rw [hbr]; exact BraidSelfOverlap.yb_yb_resolves (hp := hp) (i' := i') (i := i) (hn := hn) (hi := hi)
  · have hbr : oc = BraidSelfOverlap.oc (i' := i') (i := i)
        (yangBaxterRelation i' i) (bokutShiaoRelation i' i i')
        (BraidSelfOverlap.yb_hlm i' i hi) (BraidSelfOverlap.bs_hlm i' i hi) :=
      oc_ext_of_left_ne_nil hn hp hm₁ hm₂ e₁ e₂ hl (by simp [BraidSelfOverlap.oc])
    rw [hbr]; exact BraidSelfOverlap.yb_bs_resolves (hp := hp) (i' := i') (i := i) (hn := hn) (hi := hi)
  · have hbr : oc = BraidSelfOverlap.oc (i' := i') (i := i)
        (bokutShiaoRelation i' i i') (yangBaxterRelation i' i)
        (BraidSelfOverlap.bs_hlm i' i hi) (BraidSelfOverlap.yb_hlm i' i hi) :=
      oc_ext_of_left_ne_nil hn hp hm₁ hm₂ e₁ e₂ hl (by simp [BraidSelfOverlap.oc])
    rw [hbr]; exact BraidSelfOverlap.bs_yb_resolves (hp := hp) (i' := i') (i := i) (hn := hn) (hi := hi)
  · have hbr : oc = BraidSelfOverlap.oc (i' := i') (i := i)
        (bokutShiaoRelation i' i i') (bokutShiaoRelation i' i i')
        (BraidSelfOverlap.bs_hlm i' i hi) (BraidSelfOverlap.bs_hlm i' i hi) :=
      oc_ext_of_left_ne_nil hn hp hm₁ hm₂ e₁ e₂ hl (by simp [BraidSelfOverlap.oc])
    rw [hbr]; exact BraidSelfOverlap.bs_bs_resolves (hp := hp) (i' := i') (i := i) (hn := hn) (hi := hi)

/-! ## §4bh  Bokut–Shiao against the braid word, both ways

Measured before writing, as §4bf and §4bg were. `BokutShiaoBraid.oc` admits any
`j₁ ≤ i − 1`, but its two chains require `j₁ ≤ i''` with `i'' + 1 = i − 1` — that
is, `j₁ < i − 1` strictly. The excluded endpoint is not a gap: at `j₁ = i − 1`
the Bokut–Shiao rule leads on the braid word itself (`bs_hlm`), so **both** rules
do, and that is §4bg. The two sections compose to cover the cell, and §4bg is a
prerequisite of this one rather than a parallel result.

So each direction splits on `Nat.eq_or_lt_of_le` at the same place, and the two
branches go to different sections. `BraidBokutShiao` mirrors it exactly.

This is the shape §4bd predicted for the generic-namespace cells, and it holds
here — with the caveat §4be added and §4bf illustrated: the split point came from
reading the chains' side conditions, not from the family's name. Three cells have
now been read this way and two were clean; the odd one out (`BS × FC`, §4bf) is
still the only four-way split found. -/

/-- **Bokut–Shiao against a rule on the braid word, for an arbitrary
composition.** -/
theorem bs_braid_resolves (hn : 0 < n) (hp : HeckeParams)
    {oc : OverlapComposition (HeckeGen n) ℝ (heckeOrder n)} {i' i j₁ : Fin n}
    (hi : i'.val + 1 = i.val) (hj : j₁.val ≤ i'.val)
    (hr₁ : oc.rule₁ = bokutShiaoRelation i' i j₁)
    (hm₂ : oc.rule₂ ∈ (heckeCompletedRewritingSystem n hn hp).rules)
    (h₂ : oc.rule₂.lm (heckeOrder n) = BraidSelfOverlap.wHi i' i)
    (hl : oc.left ≠ []) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      oc.spoly nf ∧ nf.isZero := by
  have hm₁ : oc.rule₁ ∈ (heckeCompletedRewritingSystem n hn hp).rules := by
    rw [hr₁]; exact bokutShiaoRelation_mem hn hp hi hj
  have hleft : descWord i j₁ ≠ [] := by
    obtain ⟨u, hu⟩ := descWord_head (i := i) (j := j₁) (by omega)
    rw [hu]; simp
  rcases Nat.eq_or_lt_of_le hj with heq | hlt
  · -- `j₁ = i − 1`: `rule₁` leads on the braid word too, so this is §4bg
    have hj₁i' : j₁ = i' := Fin.ext heq
    have h₁ : oc.rule₁.lm (heckeOrder n) = BraidSelfOverlap.wHi i' i := by
      rw [hr₁, hj₁i']
      exact BraidSelfOverlap.bs_hlm i' i hi
    exact braid_self_resolves hn hp hi hm₁ hm₂ h₁ h₂ hl
  · -- `j₁ < i − 1`: the `BokutShiaoBraid` chains, which need exactly that
    have hlt' : i'.val - 1 < n := by omega
    obtain ⟨i'', hi''⟩ : ∃ i'' : Fin n, i''.val + 1 = i'.val ∧ j₁.val ≤ i''.val :=
      ⟨⟨i'.val - 1, hlt'⟩, by simp; omega, by simp; omega⟩
    rcases lm_eq_wHi_cases hn hp hm₂ h₂ with e₂ | e₂
    · have hbr : oc = BokutShiaoBraid.oc (yangBaxterRelation i' i) (j₁ := j₁) hi hj
          (BraidSelfOverlap.yb_hlm i' i hi) :=
        oc_ext_of_left_ne_nil hn hp hm₁ hm₂ hr₁ e₂ hl
          (by simpa [BokutShiaoBraid.oc] using hleft)
      rw [hbr]
      exact BokutShiaoBraid.yangBaxter_resolves (hp := hp) (i'' := i'') (i' := i')
        (i := i) (j₁ := j₁) hn hi hi''.1 hi''.2
    · have hbr : oc = BokutShiaoBraid.oc (bokutShiaoRelation i' i i') (j₁ := j₁) hi hj
          (BraidSelfOverlap.bs_hlm i' i hi) :=
        oc_ext_of_left_ne_nil hn hp hm₁ hm₂ hr₁ e₂ hl
          (by simpa [BokutShiaoBraid.oc] using hleft)
      rw [hbr]
      exact BokutShiaoBraid.bokutShiao_resolves (hp := hp) (i'' := i'') (i' := i')
        (i := i) (j₁ := j₁) hn hi hi''.1 hi''.2

/-- **A rule on the braid word against Bokut–Shiao** — the mirror. -/
theorem braid_bs_resolves (hn : 0 < n) (hp : HeckeParams)
    {oc : OverlapComposition (HeckeGen n) ℝ (heckeOrder n)} {i' i j₂ : Fin n}
    (hi : i'.val + 1 = i.val) (hj : j₂.val ≤ i'.val)
    (hm₁ : oc.rule₁ ∈ (heckeCompletedRewritingSystem n hn hp).rules)
    (h₁ : oc.rule₁.lm (heckeOrder n) = BraidSelfOverlap.wHi i' i)
    (hr₂ : oc.rule₂ = bokutShiaoRelation i' i j₂)
    (hl : oc.left ≠ []) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      oc.spoly nf ∧ nf.isZero := by
  have hm₂ : oc.rule₂ ∈ (heckeCompletedRewritingSystem n hn hp).rules := by
    rw [hr₂]; exact bokutShiaoRelation_mem hn hp hi hj
  rcases Nat.eq_or_lt_of_le hj with heq | hlt
  · -- `j₂ = i − 1`: `rule₂` leads on the braid word too, so this is §4bg
    have hj₂i' : j₂ = i' := Fin.ext heq
    have h₂ : oc.rule₂.lm (heckeOrder n) = BraidSelfOverlap.wHi i' i := by
      rw [hr₂, hj₂i']
      exact BraidSelfOverlap.bs_hlm i' i hi
    exact braid_self_resolves hn hp hi hm₁ hm₂ h₁ h₂ hl
  · -- `j₂ < i − 1`: the `BraidBokutShiao` chains
    have hlt' : i'.val - 1 < n := by omega
    obtain ⟨i'', hi''⟩ : ∃ i'' : Fin n, i''.val + 1 = i'.val ∧ j₂.val ≤ i''.val :=
      ⟨⟨i'.val - 1, hlt'⟩, by simp; omega, by simp; omega⟩
    rcases lm_eq_wHi_cases hn hp hm₁ h₁ with e₁ | e₁
    · have hbr : oc = BraidBokutShiao.oc (yangBaxterRelation i' i) (j₂ := j₂)
          (BraidSelfOverlap.yb_hlm i' i hi) hi hj
          (descWord_cons hi''.1 hi''.2) :=
        oc_ext_of_left_ne_nil hn hp hm₁ hm₂ e₁ hr₂ hl (by simp [BraidBokutShiao.oc])
      rw [hbr]
      exact BraidBokutShiao.yangBaxter_resolves (hp := hp) (i'' := i'') (i' := i')
        (i := i) (j₂ := j₂) hn hi hi''.1 hi''.2
    · have hbr : oc = BraidBokutShiao.oc (bokutShiaoRelation i' i i') (j₂ := j₂)
          (BraidSelfOverlap.bs_hlm i' i hi) hi hj
          (descWord_cons hi''.1 hi''.2) :=
        oc_ext_of_left_ne_nil hn hp hm₁ hm₂ e₁ hr₂ hl (by simp [BraidBokutShiao.oc])
      rw [hbr]
      exact BraidBokutShiao.bokutShiao_resolves (hp := hp) (i'' := i'') (i' := i')
        (i := i) (j₂ := j₂) hn hi hi''.1 hi''.2

/-! ## §4bi  The four-way cell, crossed

§4bf mapped this cell and stopped there. This crosses it. The map held — four
rows, on `j₀` against `j` — and row 4 needed what §4bf said it would.

| `j₀` vs `j` | chain |
|---|---|
| `j₀ + 1 = j` | `BokutShiaoFarComm.oc_reduces_to_zero` (§4o) |
| `j₀ + 1 < j` | `CyclicFarCommLow.bokutShiao_resolves` |
| `j₀ = j` | `BokutShiaoFarCommSame.oc_reduces_to_zero` |
| `j < j₀` | `CyclicFarCommInner.oc_reduces_to_zero` |

**One side condition the map missed.** `BokutShiaoFarCommSame.oc_reduces_to_zero`
also wants a `jp` with `j + 1 = jp ≤ i − 1`, which §4bf did not record. It is
vacuous here — that row has `j₀ = j`, and `farCommRelation i j` exists only for
`j + 1 < i`, so `j < i − 1` already — but it still has to be *supplied*. Reading
a chain's hypotheses is not the same as reading its docstring, and §4bf had only
done the latter.

**Row 4 is the one that is not a bridge application.** `CyclicFarCommInner`
asks for four structural facts about how `descWord i j` breaks at `σ_{j₀}`, and
they are built rather than read off: `descWord_split` cuts the run at `j₀`,
`descWord_last` peels `σ_{j₀}` off the upper piece to expose `A`, and
`descWord_nodup` is what makes every letter of `A` **strictly** above `j₀` —
membership alone gives only `≥`, and the chain needs `>`. All three come from
§4bb, which was written for the antichain and is reused here unchanged. -/

/-- **Bokut–Shiao against far commutation, for an arbitrary composition.** -/
theorem bs_farComm_resolves (hn : 0 < n) (hp : HeckeParams)
    {oc : OverlapComposition (HeckeGen n) ℝ (heckeOrder n)} {i' i j j₀ : Fin n}
    (hi : i'.val + 1 = i.val) (hj : j.val ≤ i'.val) (hj₀ : j₀.val + 1 < i.val)
    (hr₁ : oc.rule₁ = bokutShiaoRelation i' i j)
    (hr₂ : oc.rule₂ = farCommRelation i j₀)
    (hl : oc.left ≠ []) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      oc.spoly nf ∧ nf.isZero := by
  have hm₁ : oc.rule₁ ∈ (heckeCompletedRewritingSystem n hn hp).rules := by
    rw [hr₁]; exact bokutShiaoRelation_mem hn hp hi hj
  have hm₂ : oc.rule₂ ∈ (heckeCompletedRewritingSystem n hn hp).rules := by
    rw [hr₂]; exact farCommRelation_mem hn hp (by omega)
  have hdne : descWord i j ≠ [] := by
    obtain ⟨u, hu⟩ := descWord_head (i := i) (j := j) (by omega)
    rw [hu]; simp
  rcases lt_trichotomy j₀.val j.val with hlt | heq | hgt
  · rcases Nat.eq_or_lt_of_le (Nat.succ_le_of_lt hlt) with he | hl2
    · -- `j₀ + 1 = j` — §4o's own family
      have hbr : oc = BokutShiaoFarComm.oc (i' := i') (i := i) (j := j) (j₀ := j₀)
          hi hj he :=
        oc_ext_of_left_ne_nil hn hp hm₁ hm₂ hr₁ hr₂ hl
          (by simpa [BokutShiaoFarComm.oc] using hdne)
      rw [hbr]
      exact BokutShiaoFarComm.oc_reduces_to_zero hn hp hi hj he
    · -- `j₀ + 1 < j`
      have hbr : oc = CyclicFarCommLow.oc (bokutShiaoRelation i' i j) i j₀
          (descWord i' j)
          (by rw [bokutShiaoRelation_lm hi hj, bsWord₁, descWord_cons hi hj])
          (by omega) :=
        oc_ext_of_left_ne_nil hn hp hm₁ hm₂ hr₁ hr₂ hl
          (by simp [CyclicFarCommLow.oc])
      rw [hbr]
      exact CyclicFarCommLow.bokutShiao_resolves hp hn hi hj (by omega)
  · -- `j₀ = j`
    have hjj : j₀ = j := Fin.ext heq
    have hjp : j.val + 1 < n := by omega
    have hbr : oc = BokutShiaoFarCommSame.oc (i' := i') (i := i) (j := j) hi hj :=
      oc_ext_of_left_ne_nil hn hp hm₁ hm₂ hr₁ (by rw [hr₂, hjj]; rfl) hl
        (by simpa [BokutShiaoFarCommSame.oc] using hdne)
    rw [hbr]
    exact BokutShiaoFarCommSame.oc_reduces_to_zero hp hn hi hj
      (jp := ⟨j.val + 1, hjp⟩) (by simp) (by simp; omega)
  · -- `j < j₀` — the far-commutation partner lands inside the descending run
    have hj₀i' : j₀.val + 1 ≤ i'.val := by omega
    have hlt' : j₀.val - 1 < n := by omega
    obtain ⟨j₀', hj₀'⟩ : ∃ j₀' : Fin n, j₀'.val + 1 = j₀.val ∧ j.val ≤ j₀'.val :=
      ⟨⟨j₀.val - 1, hlt'⟩, by simp; omega, by simp; omega⟩
    -- Split the run at `σ_{j₀}` and peel its bottom letter off the upper piece.
    have hsp : descWord i' j = descWord i' j₀ ++ descWord j₀' j :=
      descWord_split hj₀'.1 hj₀'.2 (by omega)
    obtain ⟨A, hA⟩ := descWord_last (i := i') (j := j₀) (by omega)
    have hsplit' : descWord i' j = A ++ ((⟨j₀⟩ : HeckeGen n) :: descWord j₀' j) := by
      rw [hsp, hA]; simp
    have hsplit : descWord i j
        = ((⟨i⟩ : HeckeGen n) :: A) ++ ((⟨j₀⟩ : HeckeGen n) :: descWord j₀' j) := by
      rw [descWord_cons hi hj, hsplit']; rfl
    have hfarA : ∀ y ∈ A, j₀'.val + 1 < y.index.val := by
      intro y hy
      have hmem : y ∈ descWord i' j₀ := by rw [hA]; simp [hy]
      have hge := descWord_index_ge hmem
      have hne : y ≠ (⟨j₀⟩ : HeckeGen n) := by
        intro hcon
        have hnd : (descWord i' j₀).Nodup := descWord_nodup i' j₀
        rw [hA] at hnd
        exact (List.disjoint_of_nodup_append hnd) (hcon ▸ hy) (by simp)
      have : y.index ≠ j₀ := fun hcon => hne (by cases y; simp_all)
      have : y.index.val ≠ j₀.val := fun hcon => this (Fin.ext hcon)
      omega
    have hbr : oc = CyclicFarCommLow.oc (bokutShiaoRelation i' i j) i j₀
        (A ++ ((⟨j₀⟩ : HeckeGen n) :: descWord j₀' j))
        (by rw [bokutShiaoRelation_lm hi hj, bsWord₁, hsplit]; rfl)
        (by omega) :=
      oc_ext_of_left_ne_nil hn hp hm₁ hm₂ hr₁ hr₂ hl (by simp [CyclicFarCommLow.oc])
    rw [hbr]
    exact CyclicFarCommInner.oc_reduces_to_zero hp hn hi hj₀'.1 hj₀i' hj₀'.2
      hsplit hsplit' rfl hfarA

/-! ## §4bj  The `FC × ?` row, and the instantiation §4q never made

Reading `FarCommCyclic`'s hypotheses rather than its docstrings — the §4bi
lesson — turns up something the earlier cells did not have: a **missing
instantiation**, not a missing bridge. The namespace exposes a generic
`oc_reduces_to_zero` and two uses of it, `bokutShiao_resolves` and
`yangBaxter_resolves`. There is no third, and `FC × FC` needs one.

`farComm_farComm_resolves` supplies it, and the fit is exact:
`farCommRelation m d` is `ofTerms [([σ_m, σ_d], 1), ([σ_d, σ_m], −1)]`, which is
the family's normal form `ofTerms [(σ_m :: u'', c), (q :: t, −c)]` at
`u'' = [σ_d]`, `c = 1`, `q = σ_d`, `t = [σ_m]` — so `hrel` is `fun _ => rfl`, as
it is for `farComm_quad_resolves`. The two blanket far-commutation conditions
follow from `d < m` and `m + 1 < x` by `omega`.

This is the first cell whose gap was a chain rather than a bridge, and it is
worth separating the two: `oc_ext_of_left_ne_nil` (§4bd) still did all the
bridging here. What it cannot do is notice that a family has an uninstantiated
member.

`farComm_left_resolves` then closes the row. The quadratic branch defers to
§4bd's column rather than repeating it — `quad_right_resolves` already carries
its own bridge, so no second one is built. -/

/-- **Far commutation against far commutation** — the member §4q never
instantiated. -/
theorem farComm_farComm_resolves (hp : HeckeParams) {x m d : Fin n} (hn : 0 < n)
    (hmx : m.val + 1 < x.val) (hdm : d.val + 1 < m.val) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (FarCommCyclic.oc (farCommRelation m d) x m [(⟨d⟩ : HeckeGen n)]
        (farCommRelation_lm m d (by omega)) hmx).spoly nf ∧ nf.isZero :=
  FarCommCyclic.oc_reduces_to_zero hp (farCommRelation m d) x m
    (q := (⟨d⟩ : HeckeGen n)) (t := [(⟨m⟩ : HeckeGen n)])
    (u'' := [(⟨d⟩ : HeckeGen n)]) (c := 1) hn
    (fun _ => rfl) (farCommRelation_lm m d (by omega))
    (farCommRelation_lc m d (by omega)) one_ne_zero hmx
    (by
      intro hcon
      have := congrArg HeckeGen.rank hcon
      simp only [HeckeGen.rank] at this
      omega)
    (by
      intro y hy
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hy
      rcases hy with rfl | rfl
      · show d.val + 1 < x.val
        omega
      · show m.val + 1 < x.val
        omega)
    (by
      intro y hy
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hy
      subst hy
      show d.val + 1 < x.val
      omega)
    (farCommRelation_mem hn hp (by omega))

/-- **The `FC × ?` row of `overlap_resolves`, for an arbitrary composition.** -/
theorem farComm_left_resolves (hn : 0 < n) (hp : HeckeParams)
    {oc : OverlapComposition (HeckeGen n) ℝ (heckeOrder n)} {x m : Fin n}
    (hmx : m.val + 1 < x.val)
    (hr₁ : oc.rule₁ = farCommRelation x m)
    (hm₂ : oc.rule₂ ∈ (heckeCompletedRewritingSystem n hn hp).rules)
    (hl : oc.left ≠ []) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      oc.spoly nf ∧ nf.isZero := by
  have hm₁ : oc.rule₁ ∈ (heckeCompletedRewritingSystem n hn hp).rules := by
    rw [hr₁]; exact farCommRelation_mem hn hp (by omega)
  have hone := overlap_length_one hn hp hm₁ hm₂ hl
  obtain ⟨z, hz⟩ : ∃ z, oc.overlap = [z] := by
    rcases hoc : oc.overlap with _ | ⟨z, zs⟩
    · rw [hoc] at hone; simp at hone
    · refine ⟨z, ?_⟩
      rw [hoc] at hone; simp at hone
      rw [hone]
  -- `lm₁ = σₓσ_m`, so the overlap letter is `σ_m` and `lm₂` begins with it.
  have hd₁ : [(⟨x⟩ : HeckeGen n)] ++ [(⟨m⟩ : HeckeGen n)] = oc.left ++ [z] := by
    rw [← hz, ← oc.lm₁_decomp, hr₁, farCommRelation_lm x m (by omega)]; rfl
  obtain ⟨-, hze⟩ := List.append_inj' hd₁ (by simp)
  have hzm : z = (⟨m⟩ : HeckeGen n) := by simpa using hze.symm
  have hlm₂ : oc.rule₂.lm (heckeOrder n) = (⟨m⟩ : HeckeGen n) :: oc.right := by
    rw [oc.lm₂_decomp, hz, hzm]; rfl
  rcases mem_heckeCompletedRewritingSystem_rules hn hp hm₂ with
    ⟨c, hc⟩ | ⟨c, d, hcd, hc⟩ | ⟨c, d, hcd, hc⟩ | ⟨c', c, d, hc₁, hc₂, hc⟩
  · -- `FC × quadratic` — already the `? × quadratic` column
    exact quad_right_resolves hn hp hm₁ hc hl
  · -- `FC × Yang–Baxter`
    rw [hc, yangBaxterRelation_lm c d (by omega)] at hlm₂
    have hdm : d = m := congrArg HeckeGen.index (List.cons.inj hlm₂).1
    have hbr : oc = FarCommCyclic.oc (yangBaxterRelation c d) x m
        [(⟨c⟩ : HeckeGen n), (⟨m⟩ : HeckeGen n)]
        (by rw [yangBaxterRelation_lm c d (by omega), hdm]) hmx :=
      oc_ext_of_left_ne_nil hn hp hm₁ hm₂ hr₁ hc hl (by simp [FarCommCyclic.oc])
    rw [hbr]
    subst hdm
    exact FarCommCyclic.yangBaxter_resolves hp hn (by omega) hmx
  · -- `FC × far commutation` — the instantiation above
    rw [hc, farCommRelation_lm c d (by omega)] at hlm₂
    have hcm : c = m := congrArg HeckeGen.index (List.cons.inj hlm₂).1
    have hbr : oc = FarCommCyclic.oc (farCommRelation c d) x m [(⟨d⟩ : HeckeGen n)]
        (by rw [farCommRelation_lm c d (by omega), hcm]) hmx :=
      oc_ext_of_left_ne_nil hn hp hm₁ hm₂ hr₁ hc hl (by simp [FarCommCyclic.oc])
    rw [hbr]
    subst hcm
    exact farComm_farComm_resolves hp hn hmx (by omega)
  · -- `FC × Bokut–Shiao`
    rw [hc, bokutShiaoRelation_lm hc₁ hc₂, bsWord₁_cons hc₁ hc₂] at hlm₂
    have hcm : c = m := congrArg HeckeGen.index (List.cons.inj hlm₂).1
    have hbr : oc = FarCommCyclic.oc (bokutShiaoRelation c' c d) x m
        (descWord c' d ++ [(⟨m⟩ : HeckeGen n)])
        (by rw [bokutShiaoRelation_lm hc₁ hc₂, bsWord₁_cons hc₁ hc₂, hcm]) hmx :=
      oc_ext_of_left_ne_nil hn hp hm₁ hm₂ hr₁ hc hl (by simp [FarCommCyclic.oc])
    rw [hbr]
    subst hcm
    exact FarCommCyclic.bokutShiao_resolves hp hn hc₁ hc₂ hmx

/-! ## §4bk  `YB × FC`, and the `? × FC` row closed

The split point here was measured in advance: §4bj recorded it rather than
leaving it to be re-derived, so this section spent nothing finding it.
`CyclicFarCommLow.yangBaxter_resolves` wants `j₀ + 1 < i'`, strictly stronger
than the far-commutation rule's own `j₀ + 1 < i = i' + 1`; the single endpoint
it excludes, `j₀ + 1 = i'`, is exactly §4p's `YangBaxterFarComm`. Together the
two are the rule's own condition, with nothing left over and no overlap.

With that cell crossed the whole `? × FC` row closes by dispatch on `rule₁`'s
family — quadratic to §4be, Yang–Baxter to here, far commutation to §4bj,
Bokut–Shiao to §4bi. The dispatch reads the overlap letter off `lm₂`'s head and
then matches each family's *last* letter against it, which is what makes the
four branches uniform.

As throughout §4bd–§4bj this assumes `oc.left ≠ []`. The nil-left compositions
are a separate question and are still open.
-/

/-- **Yang–Baxter against far commutation**, for an arbitrary composition. -/
theorem yb_farComm_resolves (hn : 0 < n) (hp : HeckeParams)
    {oc : OverlapComposition (HeckeGen n) ℝ (heckeOrder n)} {i' i j₀ : Fin n}
    (hi : i'.val + 1 = i.val) (hj₀ : j₀.val + 1 < i.val)
    (hr₁ : oc.rule₁ = yangBaxterRelation i' i)
    (hr₂ : oc.rule₂ = farCommRelation i j₀)
    (hl : oc.left ≠ []) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      oc.spoly nf ∧ nf.isZero := by
  have hm₁ : oc.rule₁ ∈ (heckeCompletedRewritingSystem n hn hp).rules := by
    rw [hr₁]; exact yangBaxterRelation_mem hn hp hi
  have hm₂ : oc.rule₂ ∈ (heckeCompletedRewritingSystem n hn hp).rules := by
    rw [hr₂]; exact farCommRelation_mem hn hp (by omega)
  rcases Nat.eq_or_lt_of_le (show j₀.val + 1 ≤ i'.val by omega) with he | hlt
  · -- `j₀ + 1 = i − 1`: §4p's own family
    have hbr : oc = YangBaxterFarComm.oc (i' := i') (i := i) (j₀ := j₀) hi he :=
      oc_ext_of_left_ne_nil hn hp hm₁ hm₂ hr₁ hr₂ hl (by
        obtain ⟨u, hu⟩ := descWord_head (i := i) (j := i') (by omega)
        show descWord i i' ≠ []
        rw [hu]; simp)
    rw [hbr]
    exact YangBaxterFarComm.oc_reduces_to_zero hn hp hi he
  · -- `j₀ + 1 < i − 1`
    have hbr : oc = CyclicFarCommLow.oc (yangBaxterRelation i' i) i j₀
        [(⟨i'⟩ : HeckeGen n)]
        (by rw [yangBaxterRelation_lm i' i (by omega)]; rfl)
        (by omega) :=
      oc_ext_of_left_ne_nil hn hp hm₁ hm₂ hr₁ hr₂ hl (by simp [CyclicFarCommLow.oc])
    rw [hbr]
    exact CyclicFarCommLow.yangBaxter_resolves hp hn hi hlt

/-- **The `? × FC` row of `overlap_resolves`, for an arbitrary composition.** -/
theorem farComm_right_resolves (hn : 0 < n) (hp : HeckeParams)
    {oc : OverlapComposition (HeckeGen n) ℝ (heckeOrder n)} {i j₀ : Fin n}
    (hj₀ : j₀.val + 1 < i.val)
    (hm₁ : oc.rule₁ ∈ (heckeCompletedRewritingSystem n hn hp).rules)
    (hr₂ : oc.rule₂ = farCommRelation i j₀)
    (hl : oc.left ≠ []) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      oc.spoly nf ∧ nf.isZero := by
  have hm₂ : oc.rule₂ ∈ (heckeCompletedRewritingSystem n hn hp).rules := by
    rw [hr₂]; exact farCommRelation_mem hn hp (by omega)
  have hone := overlap_length_one hn hp hm₁ hm₂ hl
  obtain ⟨z, hz⟩ : ∃ z, oc.overlap = [z] := by
    rcases hoc : oc.overlap with _ | ⟨z, zs⟩
    · rw [hoc] at hone; simp at hone
    · refine ⟨z, ?_⟩
      rw [hoc] at hone; simp at hone
      rw [hone]
  -- `lm₂ = σᵢσ_{j₀}` begins with the overlap letter, so that letter is `σᵢ`.
  have hzi : z = (⟨i⟩ : HeckeGen n) := by
    have hd := oc.lm₂_decomp
    rw [hr₂, farCommRelation_lm i j₀ (by omega), hz] at hd
    exact (List.cons.inj hd).1.symm
  have hlast : oc.rule₁.lm (heckeOrder n) = oc.left ++ [(⟨i⟩ : HeckeGen n)] := by
    rw [oc.lm₁_decomp, hz, hzi]
  rcases mem_heckeCompletedRewritingSystem_rules hn hp hm₁ with
    ⟨c, hc⟩ | ⟨c, d, hcd, hc⟩ | ⟨c, d, hcd, hc⟩ | ⟨c', c, d, hc₁, hc₂, hc⟩
  · -- `quadratic × FC` — already the `quadratic × ?` column
    exact quad_left_resolves hn hp hc hm₂ hl
  · -- `Yang–Baxter × FC`
    rw [hc, yangBaxterRelation_lm c d (by omega)] at hlast
    have hl' : [(⟨d⟩ : HeckeGen n), (⟨c⟩ : HeckeGen n)] ++ [(⟨d⟩ : HeckeGen n)]
        = oc.left ++ [(⟨i⟩ : HeckeGen n)] := hlast
    have hdi : d = i := by
      have := (List.append_inj' hl' (by simp)).2
      simpa using this
    rw [hdi] at hc
    exact yb_farComm_resolves hn hp (by omega) hj₀ hc hr₂ hl
  · -- `FC × FC` — the far-commutation row
    rw [hc, farCommRelation_lm c d (by omega)] at hlast
    have hl' : [(⟨c⟩ : HeckeGen n)] ++ [(⟨d⟩ : HeckeGen n)]
        = oc.left ++ [(⟨i⟩ : HeckeGen n)] := hlast
    have hdi : d = i := by
      have := (List.append_inj' hl' (by simp)).2
      simpa using this
    rw [hdi] at hc hcd
    exact farComm_left_resolves hn hp (by omega) hc hm₂ hl
  · -- `Bokut–Shiao × FC`
    rw [hc, bokutShiaoRelation_lm hc₁ hc₂, bsWord₁] at hlast
    have hci : c = i := by
      have := (List.append_inj' hlast (by simp)).2
      simpa using this
    rw [hci] at hc hc₁
    exact bs_farComm_resolves hn hp hc₁ hc₂ hj₀ hc hr₂ hl

/-! ## §4bl  The nil-left compositions — the standing caveat, discharged

Every cell from §4bd to §4bk carried `oc.left ≠ []`. The excluded case turns out
not to need a cell at all.

`OverlapComposition` places no condition on `left` or `right`, so `left = []` is
legal, and it says `lm₁` *is* the overlap — hence `lm₂ = lm₁ ++ right`. §4ba's
`lm_not_proper_prefix` then forces `right = []`, so the two rules lead on the
same word, which is §4bc's `shared_lm_classify`: they are the same rule, or §4j's
Yang–Baxter/Bokut–Shiao pair. The first is `spoly_isZero_of_self`; the second has
both relations summing to zero coefficient by coefficient
(`DegenerateYbBs.relations_add_eq_zero`) against leading coefficients `−1` and
`+1`, so the S-polynomial vanishes outright.

So the nil-left case needs no family analysis and no reduction: the S-polynomial
is *zero*, not merely reducible to zero. This is strictly more general than
§4aw's `bsbs_resolves_of_nil_left`, which proved the same for two Bokut–Shiao
rules only.
-/

/-- **A nil-left overlap composition has zero S-polynomial** — no reduction
needed, for any two rules of the completed system. -/
theorem overlap_spoly_isZero_of_nil_left (hn : 0 < n) (hp : HeckeParams)
    {oc : OverlapComposition (HeckeGen n) ℝ (heckeOrder n)}
    (hm₁ : oc.rule₁ ∈ (heckeCompletedRewritingSystem n hn hp).rules)
    (hm₂ : oc.rule₂ ∈ (heckeCompletedRewritingSystem n hn hp).rules)
    (hl : oc.left = []) : oc.spoly.isZero := by
  have hlm₁ : oc.rule₁.lm (heckeOrder n) = oc.overlap := by
    rw [oc.lm₁_decomp, hl, List.nil_append]
  have hdec : oc.rule₂.lm (heckeOrder n) = oc.rule₁.lm (heckeOrder n) ++ oc.right := by
    rw [oc.lm₂_decomp, hlm₁]
  have hr : oc.right = [] := lm_not_proper_prefix hn hp hm₁ hm₂ hdec
  have hlm : oc.rule₁.lm (heckeOrder n) = oc.rule₂.lm (heckeOrder n) := by
    rw [hdec, hr, List.append_nil]
  rcases shared_lm_classify hn hp hm₁ hm₂ hlm with hsame | ⟨i', i, hi, hpair⟩
  · exact oc.spoly_isZero_of_self hsame hl hr
  · intro m
    simp only [OverlapComposition.spoly, hl, hr, AlgElement.sub_coeff,
      AlgElement.smul_coeff, AlgElement.contextMul_nil_nil_coeff]
    have hadd := DegenerateYbBs.relations_add_eq_zero hi m
    rcases hpair with ⟨ha, hb⟩ | ⟨ha, hb⟩ <;>
      rw [ha, hb, DegenerateYbBs.yangBaxter_lc hi, DegenerateYbBs.bokutShiao_lc hi] <;>
      linarith

/-- …so it resolves, in no reduction steps. -/
theorem overlap_resolves_of_nil_left (hn : 0 < n) (hp : HeckeParams)
    {oc : OverlapComposition (HeckeGen n) ℝ (heckeOrder n)}
    (hm₁ : oc.rule₁ ∈ (heckeCompletedRewritingSystem n hn hp).rules)
    (hm₂ : oc.rule₂ ∈ (heckeCompletedRewritingSystem n hn hp).rules)
    (hl : oc.left = []) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      oc.spoly nf ∧ nf.isZero :=
  reducesToNF_self_of_isZero (overlap_spoly_isZero_of_nil_left hn hp hm₁ hm₂ hl)

/-! ## §4bm  The overlap matrix, assembled

With §4bl the `oc.left ≠ []` hypothesis can be discharged by cases, so the
sixteen family pairs assemble into one theorem. Two of the four columns are
already whole rows in disguise — `quad_right_resolves` (§4bd) and
`farComm_right_resolves` (§4bk) each take an arbitrary `rule₁` — so the assembly
dispatches on `rule₂` first, and only the Yang–Baxter and Bokut–Shiao columns
need a second dispatch.

`overlap_letter` is the shared step: the overlap is a single letter (§4au), so
`lm₁ = left ++ [z]` and `lm₂ = z :: right` hold simultaneously. Each column reads
`z` off its own `lm₂` and then matches each `rule₁` family's *last* letter
against it. Every index identification in both columns is that one argument.

Two facts fell out of reading hypotheses rather than names:

- **`hq : q − q⁻¹ ≠ 0` was never a hypothesis.** `HeckeParams.h_ne_zero` proves
  it from `HeckeParams` alone, so §4aw's `bsbs_resolves_of_oc` carries it
  redundantly; the assembly discharges it instead of propagating it.
- **`i₁ = 0` is not a Bokut–Shiao case at all.** `bsbs_resolves_of_oc` needs an
  `i₂` with `i₂ + 1 = i₁`, i.e. `i₁ ≥ 1`. At `i₁ = 0` both `j`s are forced to
  `0 = i₁`, so both leading monomials are `bsWord₁ i i' = σᵢσᵢ₋₁σᵢ` — the braid
  word — and §4bg's `braid_self_resolves` takes it.

What is left is one hypothesis, `hdeep`, and it is sharper than the "deep
diagonal" of §4aw. Forcing `i' = i` from the overlap letter forces `ip = i₁` too,
so at `j₁ = j₂ = 0` the two rules are *the same rule*: `hdeep` is the longest
Bokut–Shiao word `σᵢσᵢ₋₁⋯σ₀σᵢ` overlapping **itself** in its shared `σᵢ`. One
self-overlap, not a family.
-/

/-- The overlap letter, read off both leading monomials at once. -/
theorem overlap_letter (hn : 0 < n) (hp : HeckeParams)
    {oc : OverlapComposition (HeckeGen n) ℝ (heckeOrder n)}
    (hm₁ : oc.rule₁ ∈ (heckeCompletedRewritingSystem n hn hp).rules)
    (hm₂ : oc.rule₂ ∈ (heckeCompletedRewritingSystem n hn hp).rules)
    (hl : oc.left ≠ []) :
    ∃ z : HeckeGen n, oc.rule₁.lm (heckeOrder n) = oc.left ++ [z]
      ∧ oc.rule₂.lm (heckeOrder n) = z :: oc.right := by
  have hone := overlap_length_one hn hp hm₁ hm₂ hl
  obtain ⟨z, hz⟩ : ∃ z, oc.overlap = [z] := by
    rcases hoc : oc.overlap with _ | ⟨z, zs⟩
    · rw [hoc] at hone; simp at hone
    · refine ⟨z, ?_⟩
      rw [hoc] at hone; simp at hone
      rw [hone]
  refine ⟨z, ?_, ?_⟩
  · rw [oc.lm₁_decomp, hz]
  · rw [oc.lm₂_decomp, hz]; rfl

/-- **The `? × YB` column of `overlap_resolves`.** -/
theorem yangBaxter_right_resolves (hn : 0 < n) (hp : HeckeParams)
    {oc : OverlapComposition (HeckeGen n) ℝ (heckeOrder n)} {c d : Fin n}
    (hcd : c.val + 1 = d.val)
    (hm₁ : oc.rule₁ ∈ (heckeCompletedRewritingSystem n hn hp).rules)
    (hr₂ : oc.rule₂ = yangBaxterRelation c d)
    (hl : oc.left ≠ []) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      oc.spoly nf ∧ nf.isZero := by
  have hm₂ : oc.rule₂ ∈ (heckeCompletedRewritingSystem n hn hp).rules := by
    rw [hr₂]; exact yangBaxterRelation_mem hn hp hcd
  have h₂ : oc.rule₂.lm (heckeOrder n) = BraidSelfOverlap.wHi c d := by
    rw [hr₂, yangBaxterRelation_lm c d (by omega)]; rfl
  obtain ⟨z, hlast, hhead⟩ := overlap_letter hn hp hm₁ hm₂ hl
  have hzd : z = (⟨d⟩ : HeckeGen n) := by
    rw [h₂, BraidSelfOverlap.wHi] at hhead
    exact (List.cons.inj hhead).1.symm
  rw [hzd] at hlast
  rcases mem_heckeCompletedRewritingSystem_rules hn hp hm₁ with
    ⟨x, hx⟩ | ⟨a, b, hab, ha⟩ | ⟨a, b, hab, ha⟩ | ⟨b', b, j₁, hb₁, hb₂, hb⟩
  · exact quad_left_resolves hn hp hx hm₂ hl
  · rw [ha, yangBaxterRelation_lm a b (by omega)] at hlast
    have hbd : b = d := by
      have hh : ([(⟨b⟩ : HeckeGen n), ⟨a⟩] ++ [(⟨b⟩ : HeckeGen n)])
          = oc.left ++ [(⟨d⟩ : HeckeGen n)] := hlast
      exact congrArg HeckeGen.index (by simpa using (List.append_inj' hh (by simp)).2)
    have hac : a = c := Fin.ext (by omega)
    have h₁ : oc.rule₁.lm (heckeOrder n) = BraidSelfOverlap.wHi c d := by
      rw [ha, yangBaxterRelation_lm a b (by omega), hbd, hac]; rfl
    exact braid_self_resolves hn hp hcd hm₁ hm₂ h₁ h₂ hl
  · exact farComm_left_resolves hn hp hab ha hm₂ hl
  · rw [hb, bokutShiaoRelation_lm hb₁ hb₂, bsWord₁] at hlast
    have hbd : b = d :=
      congrArg HeckeGen.index (by simpa using (List.append_inj' hlast (by simp)).2)
    have hb'c : b' = c := Fin.ext (by omega)
    have hr₁ : oc.rule₁ = bokutShiaoRelation c d j₁ := by rw [hb, hb'c, hbd]
    exact bs_braid_resolves hn hp hcd (by omega) hr₁ hm₂ h₂ hl

/-- **The `? × BS` column of `overlap_resolves`**, modulo the deep diagonal. -/
theorem bokutShiao_right_resolves (hn : 0 < n) (hp : HeckeParams)
    (hdeep : ∀ (oc' : OverlapComposition (HeckeGen n) ℝ (heckeOrder n)) (a' a e : Fin n),
      a'.val + 1 = a.val → 1 ≤ a'.val → e.val = 0 →
      oc'.rule₁ = bokutShiaoRelation a' a e → oc'.rule₂ = bokutShiaoRelation a' a e →
      oc'.left ≠ [] →
      ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
        oc'.spoly nf ∧ nf.isZero)
    {oc : OverlapComposition (HeckeGen n) ℝ (heckeOrder n)} {c' c j₂ : Fin n}
    (hc₁ : c'.val + 1 = c.val) (hc₂ : j₂.val ≤ c'.val)
    (hm₁ : oc.rule₁ ∈ (heckeCompletedRewritingSystem n hn hp).rules)
    (hr₂ : oc.rule₂ = bokutShiaoRelation c' c j₂)
    (hl : oc.left ≠ []) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      oc.spoly nf ∧ nf.isZero := by
  have hm₂ : oc.rule₂ ∈ (heckeCompletedRewritingSystem n hn hp).rules := by
    rw [hr₂]; exact bokutShiaoRelation_mem hn hp hc₁ hc₂
  obtain ⟨z, hlast, hhead⟩ := overlap_letter hn hp hm₁ hm₂ hl
  have hzc : z = (⟨c⟩ : HeckeGen n) := by
    obtain ⟨t, ht⟩ := descWord_head (i := c) (j := j₂) (by omega)
    rw [hr₂, bokutShiaoRelation_lm hc₁ hc₂, bsWord₁, ht] at hhead
    exact (List.cons.inj hhead).1.symm
  rw [hzc] at hlast
  rcases mem_heckeCompletedRewritingSystem_rules hn hp hm₁ with
    ⟨x, hx⟩ | ⟨a, b, hab, ha⟩ | ⟨a, b, hab, ha⟩ | ⟨b', b, j₁, hb₁, hb₂, hb⟩
  · exact quad_left_resolves hn hp hx hm₂ hl
  · rw [ha, yangBaxterRelation_lm a b (by omega)] at hlast
    have hbc : b = c := by
      have hh : ([(⟨b⟩ : HeckeGen n), ⟨a⟩] ++ [(⟨b⟩ : HeckeGen n)])
          = oc.left ++ [(⟨c⟩ : HeckeGen n)] := hlast
      exact congrArg HeckeGen.index (by simpa using (List.append_inj' hh (by simp)).2)
    have hac : a = c' := Fin.ext (by omega)
    have h₁ : oc.rule₁.lm (heckeOrder n) = BraidSelfOverlap.wHi c' c := by
      rw [ha, yangBaxterRelation_lm a b (by omega), hbc, hac]; rfl
    exact braid_bs_resolves hn hp hc₁ hc₂ hm₁ h₁ hr₂ hl
  · exact farComm_left_resolves hn hp hab ha hm₂ hl
  · rw [hb, bokutShiaoRelation_lm hb₁ hb₂, bsWord₁] at hlast
    have hbc : b = c :=
      congrArg HeckeGen.index (by simpa using (List.append_inj' hlast (by simp)).2)
    have hb'c : b' = c' := Fin.ext (by omega)
    have hr₁ : oc.rule₁ = bokutShiaoRelation c' c j₁ := by rw [hb, hb'c, hbc]
    have hj₁ : j₁.val ≤ c'.val := by omega
    by_cases hc0 : c'.val = 0
    · have hj₁0 : j₁ = c' := Fin.ext (by omega)
      have hj₂0 : j₂ = c' := Fin.ext (by omega)
      have h₁ : oc.rule₁.lm (heckeOrder n) = BraidSelfOverlap.wHi c' c := by
        rw [hr₁, hj₁0, bokutShiaoRelation_lm hc₁ (le_refl _), bsWord₁_at_pred hc₁]; rfl
      have h₂ : oc.rule₂.lm (heckeOrder n) = BraidSelfOverlap.wHi c' c := by
        rw [hr₂, hj₂0, bokutShiaoRelation_lm hc₁ (le_refl _), bsWord₁_at_pred hc₁]; rfl
      exact braid_self_resolves hn hp hc₁ hm₁ hm₂ h₁ h₂ hl
    · by_cases hcov : 1 ≤ j₁.val ∨ 1 ≤ j₂.val
      · exact bsbs_resolves_of_oc hn hp (i₂ := ⟨c'.val - 1, by omega⟩) hc₁
          (by show c'.val - 1 + 1 = c'.val; omega) hj₁ hc₁ hc₂ (by tauto) hp.h_ne_zero hr₁ hr₂ hl
      · have hjj : j₁ = j₂ := Fin.ext (by omega)
        exact hdeep oc c' c j₂ hc₁ (by omega) (by omega) (by rw [hr₁, hjj]) hr₂ hl

/-- **Every overlap composition of the completed Hecke system resolves**, modulo
the one deep-diagonal self-overlap. -/
theorem overlap_resolves_general (hn : 0 < n) (hp : HeckeParams)
    (hdeep : ∀ (oc' : OverlapComposition (HeckeGen n) ℝ (heckeOrder n)) (a' a e : Fin n),
      a'.val + 1 = a.val → 1 ≤ a'.val → e.val = 0 →
      oc'.rule₁ = bokutShiaoRelation a' a e → oc'.rule₂ = bokutShiaoRelation a' a e →
      oc'.left ≠ [] →
      ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
        oc'.spoly nf ∧ nf.isZero)
    (oc : OverlapComposition (HeckeGen n) ℝ (heckeOrder n))
    (hm₁ : oc.rule₁ ∈ (heckeCompletedRewritingSystem n hn hp).rules)
    (hm₂ : oc.rule₂ ∈ (heckeCompletedRewritingSystem n hn hp).rules) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      oc.spoly nf ∧ nf.isZero := by
  by_cases hl : oc.left = []
  · exact overlap_resolves_of_nil_left hn hp hm₁ hm₂ hl
  · rcases mem_heckeCompletedRewritingSystem_rules hn hp hm₂ with
      ⟨y, hy⟩ | ⟨c, d, hcd, h₂⟩ | ⟨c, d, hcd, h₂⟩ | ⟨c', c, e, ha, hb, h₂⟩
    · exact quad_right_resolves hn hp hm₁ hy hl
    · exact yangBaxter_right_resolves hn hp (by omega) hm₁ h₂ hl
    · exact farComm_right_resolves hn hp (by omega) hm₁ h₂ hl
    · exact bokutShiao_right_resolves hn hp hdeep ha hb hm₁ h₂ hl

/-! ## §4bn  `IsGrobnerShirshovBasis`, modulo one self-overlap

§4bc closed the inclusion half for every `n`; §4bm closes the overlap half
modulo `hdeep`. The predicate is the conjunction of the two, so it follows.

The remaining hypothesis is neither a `sorry` nor an axiom: it is an explicit
argument naming the one composition whose reduction has not been written.
Everything else in the criterion — both halves, all four rule families, both
context shapes, every `n` — is discharged.

`hdeep` is **not proved, and is not in doubt either**:
[`hecke_deep_selfoverlap_probe.py`](../../../../../computations/hecke_deep_selfoverlap_probe.py)
reduces both sides under the completed system and finds they meet for every
`i = 1 … 9`, and that the answer does not depend on the rule order. So the
completion is not missing a rule; what is missing is the induction. For `i ≥ 2`
both sides land on the same **two-term** normal form, and an induction has to
hit it:

`bsWord₂ (i−1) 0 · descWord i 1  +  (q − q⁻¹) · bsWord₂ (i−1) 0 · descWord i 0`

(the second word is the first with a trailing `σ₀`, since
`descWord i 1 ++ [σ₀] = descWord i 0`). `i = 1` is degenerate — `descWord (i−1) …`
collapses and the normal form has four terms.

The shape of that induction is also measured. For `i ≥ 2` **exactly one
quadratic step fires, always on `σ₀`**: it is the only coefficient-producing
rule, which is why the normal form has two terms — the split's `1` branch drops
two letters and its `(q − q⁻¹)σ₀` branch drops one, so the two words differ by a
trailing `σ₀`. Every other step is a length-preserving monomial rewrite. So the
coefficient bookkeeping is a single `heckeRelation` split and the rest is word
combinatorics. The chain grows: measured under that strategy it is `i(i+5)/2`
steps on the left and one more on the right — a size estimate for the induction,
not a fact about the algebra, and reason to want a general step lemma rather
than an enumeration.
-/

/-- **The completed Hecke rewriting system is a Gröbner–Shirshov basis**, modulo
the single deep-diagonal self-overlap.

`hdeep` is discharged in §4bw by `deep_selfOverlap_resolves`, and
`heckeCompleted_isGrobnerShirshovBasis` at the end of this file is the
unconditional statement. This form is kept because the two halves are proved
far apart: everything above depends only on the conditional one. -/
theorem heckeCompleted_isGrobnerShirshovBasis_of_deep (hn : 0 < n) (hp : HeckeParams)
    (hdeep : ∀ (oc' : OverlapComposition (HeckeGen n) ℝ (heckeOrder n)) (a' a e : Fin n),
      a'.val + 1 = a.val → 1 ≤ a'.val → e.val = 0 →
      oc'.rule₁ = bokutShiaoRelation a' a e → oc'.rule₂ = bokutShiaoRelation a' a e →
      oc'.left ≠ [] →
      ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
        oc'.spoly nf ∧ nf.isZero) :
    IsGrobnerShirshovBasis (HeckeGen n) ℝ (heckeOrder n)
      (heckeCompletedRewritingSystem n hn hp) where
  overlap_resolves := fun oc h₁ h₂ => overlap_resolves_general hn hp hdeep oc h₁ h₂
  inclusion_resolves := fun ic h₁ h₂ => inclusion_resolves_general hn hp ic h₁ h₂

/-! ## §4bo  The doubled-descending-run sweep — side B's half of `hdeep`

§4bn left one obligation, `hdeep`. Its two sides need different chains, and this
is side B's, in full generality.

The reframing that made it tractable is that the normal form **factors**:

`NF = bsWord₂ (i−1) 0 · descWord i 1 · (1 + (q − q⁻¹)σ₀)`

and `1 + (q − q⁻¹)σ₀` is exactly what `σ₀σ₀` rewrites to. So the whole
S-polynomial is one word with a `σ₀σ₀` on the end, and the single quadratic step
of the entire reduction is the last one. Side B's job is to reach that word.

It does so by a **uniform peel**. The second copy's head `σ_m` closes the first
copy into `bsWord₁ m z`; the Bokut–Shiao rule replaces it by
`bsWord₂ (m−1) m z = σ_{m−1}σ_m ++ descWord (m−1) z`; and what is left is the
same shape one level down. The bottom needs no step at all —
`descWord z z ++ descWord z z` *is* `σ_z σ_z`. One rule, one step per level,
`i − 1` steps in all, and the induction is on the gap, exactly as
`descWord_split_aux` is.

`pairSweep` is the target word, `σ_{m−1}σ_m σ_{m−2}σ_{m−1} ⋯ σ_zσ_{z+1} σ_z σ_z`.
It is defined by zipping the descending run against its own tail rather than by
recursion, so no arithmetic on `Fin n` appears in it and `pairSweep_cons` is a
`descWord_cons` rewrite.

Both statements are on a **one-term** element, which makes `monicStep`'s side
condition on the surrounding terms vacuous. The `hdeep` application will carry
the other spoly term alongside, and re-establishing that condition against every
intermediate is work this section does not do.

**Side A is not this.** Its route is doubly nested — a `BS` per level each
followed by an `FC` sweep — and `(i²+i+4)/2` steps rather than `i − 1`. It is
still to be written, and so `hdeep` is still open.
-/

/-- `σ_{m−1}σ_m σ_{m−2}σ_{m−1} ⋯ σ_{z}σ_{z+1} σ_z σ_z` — the word a doubled
descending run sweeps to. Defined by zipping the run against its own tail so
that no arithmetic on `Fin n` is needed. -/
def pairSweep {n : ℕ} (m z : Fin n) : Monomial (HeckeGen n) :=
  (List.zip (descWord m z) ((descWord m z).tail ++ [(⟨z⟩ : HeckeGen n)])).flatMap
    (fun p => [p.2, p.1])

/-- The recursion the sweep runs on: one pair peels off the front. -/
theorem pairSweep_cons {m' m z : Fin n} (hm : m'.val + 1 = m.val)
    (hz : z.val ≤ m'.val) :
    pairSweep m z = [(⟨m'⟩ : HeckeGen n), ⟨m⟩] ++ pairSweep m' z := by
  simp only [pairSweep, descWord_cons hm hz, List.tail_cons]
  obtain ⟨t, ht⟩ := descWord_head (i := m') (j := z) hz
  rw [ht]
  simp

/-- At the bottom the sweep is already done. -/
theorem pairSweep_self (z : Fin n) :
    pairSweep z z = [(⟨z⟩ : HeckeGen n), ⟨z⟩] := by
  simp [pairSweep, descWord_self]

/-! ## §4bt  `CtxAvoids` — the joining's context condition, threaded once

`hdeep`'s two halves are proved (§4br, §4bs), but each on a **one-term**
element, which is exactly what made every step lemma's side condition vacuous.
The joining runs those chains inside the S-polynomial, where the other side's
term sits alongside — so that condition now has to be discharged at every step
of every chain.

Threading a bespoke condition through all of them would be miserable. One
definition avoids it:

`CtxAvoids L a b` — every word in `L` differs from **every** word of the shape
`a ++ _ ++ b`.

Every intermediate of a chain that rewrites strictly inside `a … b` *has* that
shape, so the single hypothesis discharges all of them structurally, with no
proof obligation arising inside the chain. `.extend` grows `a` on the right and
`.extendRight` grows `b` on the left — which is what a recursive call needs when
it moves letters from the middle out into a context — and `.ne` turns it into
the `q ≠ W` a step lemma asks for.

`ctxAvoids_nil` says the empty context avoids everything, so the one-term forms
below are **corollaries** of the general ones rather than duplicates of them.

The head-letter separation §4bs measured is what will discharge `CtxAvoids` at
top level, once the joining is written. It is deliberately *not* what is
threaded through the interior: each lemma would then owe a proof about its own
intermediates' heads, a second invariant to carry. `∀ Z, w ≠ a ++ Z ++ b` owes
nothing.
-/

/-- The context condition the whole joining threads: every surrounding term
differs from **every** word of the shape `a ++ _ ++ b`. Every intermediate of a
chain that rewrites strictly inside `a … b` has that shape, so this one
hypothesis discharges all of their side conditions. -/
def CtxAvoids (L : List (Monomial (HeckeGen n) × ℝ)) (a b : Monomial (HeckeGen n)) : Prop :=
  ∀ w ∈ L.map Prod.fst, ∀ Z : Monomial (HeckeGen n), w ≠ a ++ Z ++ b

theorem CtxAvoids.extend {L : List (Monomial (HeckeGen n) × ℝ)}
    {a b : Monomial (HeckeGen n)} (h : CtxAvoids L a b) (u : Monomial (HeckeGen n)) :
    CtxAvoids L (a ++ u) b := by
  intro w hw Z hcon
  exact h w hw (u ++ Z) (by simpa using hcon)

theorem CtxAvoids.extendRight {L : List (Monomial (HeckeGen n) × ℝ)}
    {a b : Monomial (HeckeGen n)} (h : CtxAvoids L a b) (u : Monomial (HeckeGen n)) :
    CtxAvoids L a (u ++ b) := by
  intro w hw Z hcon
  exact h w hw (Z ++ u) (by simpa using hcon)

theorem CtxAvoids.narrow {L : List (Monomial (HeckeGen n) × ℝ)}
    {a : Monomial (HeckeGen n)} (h : CtxAvoids L a []) (b : Monomial (HeckeGen n)) :
    CtxAvoids L a b := by
  intro w hw Z hcon
  exact h w hw (Z ++ b) (by simpa using hcon)

theorem CtxAvoids.ne {L : List (Monomial (HeckeGen n) × ℝ)}
    {a b : Monomial (HeckeGen n)} (h : CtxAvoids L a b) (Z : Monomial (HeckeGen n))
    {W : Monomial (HeckeGen n)} (hW : W = a ++ Z ++ b) :
    ∀ w ∈ L.map Prod.fst, w ≠ W := by
  intro w hw
  rw [hW]
  exact h w hw Z

theorem ctxAvoids_nil (a b : Monomial (HeckeGen n)) :
    CtxAvoids ([] : List (Monomial (HeckeGen n) × ℝ)) a b := by
  intro w hw
  simp at hw

/-- A word that *opens* with a descending run is avoided by a context that
avoids that run's head letter. This is the workhorse turning a head condition
into the plain `≠` a step lemma asks for. -/
theorem CtxAvoids.ne_descWord {L : List (Monomial (HeckeGen n) × ℝ)} {i j : Fin n}
    (hj : j.val ≤ i.val) (h : CtxAvoids L [(⟨i⟩ : HeckeGen n)] [])
    (u : Monomial (HeckeGen n)) {W : Monomial (HeckeGen n)}
    (hW : W = descWord i j ++ u) :
    ∀ w ∈ L.map Prod.fst, w ≠ W := by
  obtain ⟨t, ht⟩ := descWord_head (i := i) (j := j) hj
  refine h.ne (t ++ u) ?_
  rw [hW, ht]; simp

/-- Membership in a context with one distinguished extra term. -/
theorem mem_ctx_or_eq (L₁ L₂ : List (Monomial (HeckeGen n) × ℝ))
    (w : Monomial (HeckeGen n)) (d : ℝ) :
    ∀ q ∈ (L₁ ++ (w, d) :: L₂).map Prod.fst,
      q ∈ (L₁ ++ L₂).map Prod.fst ∨ q = w := by
  intro q hq
  simp only [List.map_append, List.map_cons, List.mem_append,
    List.mem_cons] at hq ⊢
  tauto

/-- `doubleDesc_sweep`, carrying arbitrary surrounding terms. -/
theorem doubleDesc_sweep' (hn : 0 < n) (hp : HeckeParams) (z : Fin n) :
    ∀ (d : ℕ) (m : Fin n), m.val = z.val + d →
      ∀ (L₁ L₂ : List (Monomial (HeckeGen n) × ℝ))
        (a b : Monomial (HeckeGen n)) (c : ℝ), c ≠ 0 →
        CtxAvoids (L₁ ++ L₂) a b →
        MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
          (AlgElement.ofTerms
            (L₁ ++ (a ++ descWord m z ++ descWord m z ++ b, c) :: L₂))
          (AlgElement.ofTerms (L₁ ++ (a ++ pairSweep m z ++ b, c) :: L₂)) := by
  intro d
  induction d with
  | zero =>
    intro m hm L₁ L₂ a b c _ _
    have hmz : m = z := Fin.ext (by omega)
    subst hmz
    rw [descWord_self, pairSweep_self]
    simp only [List.cons_append, List.append_assoc, List.nil_append]
    exact MultiStepReduction.refl _
  | succ d ih =>
    intro m hm L₁ L₂ a b c hc hctx
    have hzm : z.val ≤ m.val := by omega
    have hlt : m.val - 1 < n := by have := m.isLt; omega
    have hval : (⟨m.val - 1, hlt⟩ : Fin n).val = m.val - 1 := rfl
    have hmm : (⟨m.val - 1, hlt⟩ : Fin n).val + 1 = m.val := by rw [hval]; omega
    have hzm' : z.val ≤ (⟨m.val - 1, hlt⟩ : Fin n).val := by rw [hval]; omega
    have hsplit : a ++ descWord m z ++ descWord m z ++ b
        = a ++ bsWord₁ m z ++ (descWord ⟨m.val - 1, hlt⟩ z ++ b) := by
      rw [show descWord m z = (⟨m⟩ : HeckeGen n) :: descWord ⟨m.val - 1, hlt⟩ z from
        descWord_cons hmm hzm']
      simp [bsWord₁, descWord_cons hmm hzm']
    have hafter : a ++ bsWord₂ ⟨m.val - 1, hlt⟩ m z
          ++ (descWord ⟨m.val - 1, hlt⟩ z ++ b)
        = (a ++ [(⟨(⟨m.val - 1, hlt⟩ : Fin n)⟩ : HeckeGen n), (⟨m⟩ : HeckeGen n)])
            ++ descWord ⟨m.val - 1, hlt⟩ z ++ descWord ⟨m.val - 1, hlt⟩ z ++ b := by
      simp [bsWord₂]
    refine MultiStepReduction.head
      (bsStep hn hp hmm hzm' L₁ L₂ a (descWord ⟨m.val - 1, hlt⟩ z ++ b) _ _ c hc
        hsplit rfl
        ((hctx.extendRight (descWord ⟨m.val - 1, hlt⟩ z)).ne (bsWord₁ m z) hsplit)) ?_
    rw [hafter]
    have key := ih ⟨m.val - 1, hlt⟩ (by rw [hval]; omega) L₁ L₂
      (a ++ [(⟨(⟨m.val - 1, hlt⟩ : Fin n)⟩ : HeckeGen n), (⟨m⟩ : HeckeGen n)]) b c hc
      (hctx.extend [(⟨(⟨m.val - 1, hlt⟩ : Fin n)⟩ : HeckeGen n), (⟨m⟩ : HeckeGen n)])
    rw [pairSweep_cons hmm hzm']
    simpa using key

/-- **A doubled descending run sweeps to interleaved pairs.**

`descWord m z ++ descWord m z ⟶* pairSweep m z`, by exactly one Bokut–Shiao
step per level: the second copy's head `σ_m` closes the first copy into
`bsWord₁ m z`, the rule replaces it by `bsWord₂ (m−1) m z = σ_{m−1}σ_m ++
descWord (m−1) z`, and what is left is the same shape one level down. The
bottom level needs no step at all — `descWord z z ++ descWord z z` *is*
`σ_z σ_z`.

Stated on a one-term element, so `monicStep`'s side condition on the
surrounding terms is vacuous. -/
theorem doubleDesc_sweep (hn : 0 < n) (hp : HeckeParams) (z : Fin n) :
    ∀ (d : ℕ) (m : Fin n), m.val = z.val + d →
      ∀ (a b : Monomial (HeckeGen n)) (c : ℝ), c ≠ 0 →
        MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
          (AlgElement.ofTerms [(a ++ descWord m z ++ descWord m z ++ b, c)])
          (AlgElement.ofTerms [(a ++ pairSweep m z ++ b, c)]) :=
  fun d m hm a b c hc =>
    doubleDesc_sweep' hn hp z d m hm [] [] a b c hc (ctxAvoids_nil a b)

/-- `bside_to_splitWord`, carrying arbitrary surrounding terms.

Every word of the sweep sits behind the fixed prefix `σ_{i−1}σ_i`, so the
single head condition "no surrounding word begins with `σ_{i−1}`" covers the
whole run. -/
theorem bside_to_splitWord' (hn : 0 < n) (hp : HeckeParams) {i' i : Fin n}
    (hi : i'.val + 1 = i.val)
    (L₁ L₂ : List (Monomial (HeckeGen n) × ℝ)) (c : ℝ) (hc : c ≠ 0)
    (hCh : CtxAvoids (L₁ ++ L₂) [(⟨i'⟩ : HeckeGen n)] []) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms
        (L₁ ++ (bsWord₂ i' i ⟨0, hn⟩ ++ descWord i' ⟨0, hn⟩
          ++ [(⟨i⟩ : HeckeGen n)], c) :: L₂))
      (AlgElement.ofTerms
        (L₁ ++ (pairSweep i ⟨0, hn⟩ ++ [(⟨i⟩ : HeckeGen n)], c) :: L₂)) := by
  have hz : (⟨0, hn⟩ : Fin n).val ≤ i'.val := by simp
  have hctx : CtxAvoids (L₁ ++ L₂) [(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
      [(⟨i⟩ : HeckeGen n)] := by
    have h := (hCh.extend [(⟨i⟩ : HeckeGen n)]).narrow [(⟨i⟩ : HeckeGen n)]
    simpa using h
  have key := doubleDesc_sweep' hn hp ⟨0, hn⟩ i'.val i' (by simp)
    L₁ L₂ [(⟨i'⟩ : HeckeGen n), ⟨i⟩] [(⟨i⟩ : HeckeGen n)] c hc hctx
  rw [pairSweep_cons hi hz]
  have hb : bsWord₂ i' i ⟨0, hn⟩ ++ descWord i' ⟨0, hn⟩ ++ [(⟨i⟩ : HeckeGen n)]
      = [(⟨i'⟩ : HeckeGen n), ⟨i⟩] ++ descWord i' ⟨0, hn⟩ ++ descWord i' ⟨0, hn⟩
        ++ [(⟨i⟩ : HeckeGen n)] := by
    simp [bsWord₂]
  rw [hb]
  simpa using key

/-- **Side B of the deep self-overlap reaches its split word.**

`B = bsWord₂ i' i 0 ++ descWord i' 0 ++ [σᵢ]` is `σ_{i−1}σ_i` in front of a
doubled descending run, so the sweep applies verbatim in that context and lands
on `pairSweep i 0 ++ [σᵢ]` — the word `σ_{i−1}σ_i σ_{i−2}σ_{i−1} ⋯ σ₀σ₁ σ₀σ₀ σᵢ`
whose single `σ₀σ₀` is where the one quadratic step of the whole reduction
happens. `i − 1` steps, one per level.

This is the `hdeep` obligation's B-half up to the split; the A-half is a
different and doubly-nested chain, and is not this. -/
theorem bside_to_splitWord (hn : 0 < n) (hp : HeckeParams) {i' i : Fin n}
    (hi : i'.val + 1 = i.val) (c : ℝ) (hc : c ≠ 0) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms
        [(bsWord₂ i' i ⟨0, hn⟩ ++ descWord i' ⟨0, hn⟩ ++ [(⟨i⟩ : HeckeGen n)], c)])
      (AlgElement.ofTerms
        [(pairSweep i ⟨0, hn⟩ ++ [(⟨i⟩ : HeckeGen n)], c)]) :=
  bside_to_splitWord' hn hp hi [] [] c hc (ctxAvoids_nil _ _)

/-! ## §4bp  Side A, swept — and a correction to what §4bo's measurement said

§4bo did side B. Side A opens with **three fixed steps** that land it on a
doubled descending run, after which §4bo's sweep applies unchanged:

1. the second copy of the run is preceded by `σ_{i−1}`, so the *first* copy plus
   that letter is `bsWord₁ (i−1) 0` — the inner Bokut–Shiao rule fires;
2. far commutation pulls the freed `σ_{i−2}` out to the front;
3. what is left behind it is `descWord i 0 ++ [σᵢ] = bsWord₁ i 0` — the outer
   Bokut–Shiao rule fires, and its `bsWord₂` puts a second `descWord (i−1) 0`
   against the first.

So side A reaches `σ_{i−2}σ_{i−1}σᵢ · pairSweep (i−1) 0` in `3 + (i − 1)` steps.

**This corrects a figure recorded earlier.** The `(i²+i+4)/2` reported as "side
A's BFS-minimal route" is the distance to **one particular** split word,
`bsWord₂ (i−1) 0 · descWord i 1 · σ₀σ₀`. Side A can split far earlier than that,
at the `σ₀σ₀` that `pairSweep` ends with, and getting there is linear. The
quadratic figure describes a *choice of split point*, not the cost of side A.

What remains for `hdeep` is one quadratic tail per side — measured
`i(i−1)/2` per branch on A and `(i²−i+4)/2` per branch on B — plus the two-term
bookkeeping. The two tails differ by exactly 2 at every `i` tested, which looks
like B's branches reducing onto A's; **they do not** — checked to `i = 6`, no
B-branch reaches its A-counterpart at all. The two tails are separate work.
-/

/-- `aside_head`, carrying arbitrary surrounding terms.

Its three steps sit in three different contexts, but each word begins with
`σ_i` or `σ_{i−2}` — so two head conditions, `CtxAvoids L [σ_x] []` saying no
surrounding word begins with `σ_x`, cover all of them. -/
theorem aside_head' (hn : 0 < n) (hp : HeckeParams) {i'' i' i : Fin n}
    (h₂ : i''.val + 1 = i'.val) (h₁ : i'.val + 1 = i.val)
    (L₁ L₂ : List (Monomial (HeckeGen n) × ℝ)) (c : ℝ) (hc : c ≠ 0)
    (hCi : CtxAvoids (L₁ ++ L₂) [(⟨i⟩ : HeckeGen n)] [])
    (hCi'' : CtxAvoids (L₁ ++ L₂) [(⟨i''⟩ : HeckeGen n)] []) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms (L₁ ++ (descWord i ⟨0, hn⟩ ++ bsWord₂ i' i ⟨0, hn⟩, c) :: L₂))
      (AlgElement.ofTerms
        (L₁ ++ ([(⟨i''⟩ : HeckeGen n), ⟨i'⟩, ⟨i⟩] ++ descWord i' ⟨0, hn⟩
            ++ descWord i' ⟨0, hn⟩, c) :: L₂)) := by
  have hz'' : (⟨0, hn⟩ : Fin n).val ≤ i''.val := by simp
  have hz' : (⟨0, hn⟩ : Fin n).val ≤ i'.val := by simp
  have hne_ii : (⟨i''⟩ : HeckeGen n) ≠ ⟨i⟩ := heckeGen_ne_of_val_ne (by omega)
  have hdi : descWord i ⟨0, hn⟩ = (⟨i⟩ : HeckeGen n) :: descWord i' ⟨0, hn⟩ :=
    descWord_cons h₁ hz'
  have hdi' : descWord i' ⟨0, hn⟩ = (⟨i'⟩ : HeckeGen n) :: descWord i'' ⟨0, hn⟩ :=
    descWord_cons h₂ hz''
  have e0 : descWord i ⟨0, hn⟩ ++ bsWord₂ i' i ⟨0, hn⟩
      = [(⟨i⟩ : HeckeGen n)] ++ bsWord₁ i' ⟨0, hn⟩
        ++ ([(⟨i⟩ : HeckeGen n)] ++ descWord i' ⟨0, hn⟩) := by
    rw [hdi]; simp [bsWord₁, bsWord₂]
  have n0 : ∀ w ∈ (L₁ ++ L₂).map Prod.fst,
      w ≠ descWord i ⟨0, hn⟩ ++ bsWord₂ i' i ⟨0, hn⟩ := by
    intro w hw
    rw [e0]
    have h := hCi w hw (bsWord₁ i' ⟨0, hn⟩
      ++ ([(⟨i⟩ : HeckeGen n)] ++ descWord i' ⟨0, hn⟩))
    simpa using h
  refine MultiStepReduction.head
    (bsStep hn hp h₂ hz'' L₁ L₂ [(⟨i⟩ : HeckeGen n)]
      ([(⟨i⟩ : HeckeGen n)] ++ descWord i' ⟨0, hn⟩) _ _ c hc e0 rfl n0) ?_
  have e1 : [(⟨i⟩ : HeckeGen n)] ++ bsWord₂ i'' i' ⟨0, hn⟩
        ++ ([(⟨i⟩ : HeckeGen n)] ++ descWord i' ⟨0, hn⟩)
      = [] ++ [(⟨i⟩ : HeckeGen n), (⟨i''⟩ : HeckeGen n)]
        ++ ([(⟨i'⟩ : HeckeGen n)] ++ descWord i'' ⟨0, hn⟩
            ++ [(⟨i⟩ : HeckeGen n)] ++ descWord i' ⟨0, hn⟩) := by
    simp [bsWord₂]
  have n1 : ∀ w ∈ (L₁ ++ L₂).map Prod.fst,
      w ≠ [(⟨i⟩ : HeckeGen n)] ++ bsWord₂ i'' i' ⟨0, hn⟩
        ++ ([(⟨i⟩ : HeckeGen n)] ++ descWord i' ⟨0, hn⟩) := by
    intro w hw
    have h := hCi w hw (bsWord₂ i'' i' ⟨0, hn⟩
      ++ ([(⟨i⟩ : HeckeGen n)] ++ descWord i' ⟨0, hn⟩))
    simpa using h
  refine MultiStepReduction.head
    (monicStep hn hp (farCommRelation i i'') (farCommRelation_mem hn hp (by omega))
      (fun _ => rfl) (farCommRelation_lm i i'' (by omega)) (by simp [hne_ii])
      L₁ L₂ [] ([(⟨i'⟩ : HeckeGen n)] ++ descWord i'' ⟨0, hn⟩
        ++ [(⟨i⟩ : HeckeGen n)] ++ descWord i' ⟨0, hn⟩) _ _ c hc e1 rfl
      n1) ?_
  have e2 : [] ++ [(⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
        ++ ([(⟨i'⟩ : HeckeGen n)] ++ descWord i'' ⟨0, hn⟩
            ++ [(⟨i⟩ : HeckeGen n)] ++ descWord i' ⟨0, hn⟩)
      = [(⟨i''⟩ : HeckeGen n)] ++ bsWord₁ i ⟨0, hn⟩ ++ descWord i' ⟨0, hn⟩ := by
    rw [bsWord₁, hdi, hdi']; simp
  have n2 : ∀ w ∈ (L₁ ++ L₂).map Prod.fst,
      w ≠ [] ++ [(⟨i''⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
        ++ ([(⟨i'⟩ : HeckeGen n)] ++ descWord i'' ⟨0, hn⟩
            ++ [(⟨i⟩ : HeckeGen n)] ++ descWord i' ⟨0, hn⟩) := by
    intro w hw
    have h := hCi'' w hw ([(⟨i⟩ : HeckeGen n)]
      ++ ([(⟨i'⟩ : HeckeGen n)] ++ descWord i'' ⟨0, hn⟩
        ++ [(⟨i⟩ : HeckeGen n)] ++ descWord i' ⟨0, hn⟩))
    simpa using h
  refine MultiStepReduction.head
    (bsStep hn hp h₁ hz' L₁ L₂ [(⟨i''⟩ : HeckeGen n)] (descWord i' ⟨0, hn⟩)
      _ _ c hc e2 rfl n2) ?_
  have e3 : [(⟨i''⟩ : HeckeGen n)] ++ bsWord₂ i' i ⟨0, hn⟩ ++ descWord i' ⟨0, hn⟩
      = [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
        ++ descWord i' ⟨0, hn⟩ ++ descWord i' ⟨0, hn⟩ := by
    simp [bsWord₂]
  rw [e3]
  exact MultiStepReduction.refl _

/-- **Side A's opening: three steps to a doubled descending run.** -/
theorem aside_head (hn : 0 < n) (hp : HeckeParams) {i'' i' i : Fin n}
    (h₂ : i''.val + 1 = i'.val) (h₁ : i'.val + 1 = i.val) (c : ℝ) (hc : c ≠ 0) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms [(descWord i ⟨0, hn⟩ ++ bsWord₂ i' i ⟨0, hn⟩, c)])
      (AlgElement.ofTerms
        [([(⟨i''⟩ : HeckeGen n), ⟨i'⟩, ⟨i⟩] ++ descWord i' ⟨0, hn⟩
            ++ descWord i' ⟨0, hn⟩, c)]) :=
  aside_head' hn hp h₂ h₁ [] [] c hc (ctxAvoids_nil _ _) (ctxAvoids_nil _ _)

/-- `aside_to_sweptWord`, carrying arbitrary surrounding terms. -/
theorem aside_to_sweptWord' (hn : 0 < n) (hp : HeckeParams) {i'' i' i : Fin n}
    (h₂ : i''.val + 1 = i'.val) (h₁ : i'.val + 1 = i.val)
    (L₁ L₂ : List (Monomial (HeckeGen n) × ℝ)) (c : ℝ) (hc : c ≠ 0)
    (hCi : CtxAvoids (L₁ ++ L₂) [(⟨i⟩ : HeckeGen n)] [])
    (hCi'' : CtxAvoids (L₁ ++ L₂) [(⟨i''⟩ : HeckeGen n)] []) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms (L₁ ++ (descWord i ⟨0, hn⟩ ++ bsWord₂ i' i ⟨0, hn⟩, c) :: L₂))
      (AlgElement.ofTerms
        (L₁ ++ ([(⟨i''⟩ : HeckeGen n), ⟨i'⟩, ⟨i⟩] ++ pairSweep i' ⟨0, hn⟩, c) :: L₂)) := by
  refine MultiStepReduction.trans
    (aside_head' hn hp h₂ h₁ L₁ L₂ c hc hCi hCi'') ?_
  have hA : CtxAvoids (L₁ ++ L₂)
      [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] [] := by
    intro w hw Z hcon
    exact hCi'' w hw ([(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] ++ Z)
      (by simpa using hcon)
  have key := doubleDesc_sweep' hn hp ⟨0, hn⟩ i'.val i' (by simp) L₁ L₂
    [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] [] c hc hA
  simpa using key

/-- **Side A of the deep self-overlap, swept.** The three-step head lands on a
doubled descending run, and §4bo's sweep takes it from there — so side A costs
`3 + (i − 1)` steps to here, not the `(i²+i+4)/2` the greedy reduction spends
reaching its own split word. -/
theorem aside_to_sweptWord (hn : 0 < n) (hp : HeckeParams) {i'' i' i : Fin n}
    (h₂ : i''.val + 1 = i'.val) (h₁ : i'.val + 1 = i.val) (c : ℝ) (hc : c ≠ 0) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms [(descWord i ⟨0, hn⟩ ++ bsWord₂ i' i ⟨0, hn⟩, c)])
      (AlgElement.ofTerms
        [([(⟨i''⟩ : HeckeGen n), ⟨i'⟩, ⟨i⟩] ++ pairSweep i' ⟨0, hn⟩, c)]) :=
  aside_to_sweptWord' hn hp h₂ h₁ [] [] c hc (ctxAvoids_nil _ _) (ctxAvoids_nil _ _)

/-! ## §4bq  The far-commutation carry — side A's tail, inner loop

What remains of side A after §4bp is a tail of **pure far commutation**, and its
shape was measured rather than guessed. Grouped by top index, the rules are

`(2,0)`, then `(3,1) (3,0)`, then `(4,2) (4,1) (4,0)`, … , then
`(i, i−2) … (i, 0)`

— at consecutive positions, `m − 1` steps for each `m` from `2` to `i`, which is
the measured `i(i−1)/2`. Each group is one generator carried rightward past a
descending run, so the inner loop is a single lemma and the outer loop is a
second induction over `m`.

`gen_past_descWord` is that inner loop: `σ_m · descWord k z ⟶* descWord k z · σ_m`
whenever `k + 1 < m`, one step per letter, induction on the gap `k − z`.

Two things about the tail are measured and worth keeping:

- **The two branches of the split run the *same chain*** — not merely the same
  shape. Compared as full rule-and-position sequences (not as labels, which hide
  a rule's lower index and have misled this bean twice), they are identical at
  `i = 3, 4, 5, 6`. The branches differ only by a trailing `σ₀`, which no rule in
  the tail touches. So the tail is one lemma with the trailing context as a
  parameter, which the step lemmas already carry as `b`.
- **Side B's tail is NOT side A's.** Its per-branch length is `(i²−i+4)/2`,
  exactly two more than A's `i(i−1)/2` at every `i` tested, which reads like B's
  branches reducing onto A's in two steps. They do not: checked to `i = 6`, no
  B-branch reaches its A-counterpart at all. Two separate tails.
-/

/-- `gen_past_descWord`, carrying arbitrary surrounding terms. -/
theorem gen_past_descWord' (hn : 0 < n) (hp : HeckeParams) (m : Fin n) :
    ∀ (d : ℕ) (k z : Fin n), k.val = z.val + d → k.val + 1 < m.val →
      ∀ (L₁ L₂ : List (Monomial (HeckeGen n) × ℝ))
        (a b : Monomial (HeckeGen n)) (c : ℝ), c ≠ 0 →
        CtxAvoids (L₁ ++ L₂) a b →
        MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
          (AlgElement.ofTerms
            (L₁ ++ (a ++ [(⟨m⟩ : HeckeGen n)] ++ descWord k z ++ b, c) :: L₂))
          (AlgElement.ofTerms
            (L₁ ++ (a ++ descWord k z ++ [(⟨m⟩ : HeckeGen n)] ++ b, c) :: L₂)) := by
  intro d
  induction d with
  | zero =>
    intro k z hk hkm L₁ L₂ a b c hc hctx
    have hkz : k = z := Fin.ext (by omega)
    subst hkz
    have hne : (⟨k⟩ : HeckeGen n) ≠ ⟨m⟩ := heckeGen_ne_of_val_ne (by omega)
    rw [descWord_self]
    have hW : a ++ [(⟨m⟩ : HeckeGen n)] ++ [(⟨k⟩ : HeckeGen n)] ++ b
        = a ++ [(⟨m⟩ : HeckeGen n), (⟨k⟩ : HeckeGen n)] ++ b := by simp
    refine MultiStepReduction.head
      (monicStep hn hp (farCommRelation m k) (farCommRelation_mem hn hp (by omega))
        (fun _ => rfl) (farCommRelation_lm m k (by omega)) (by simp [hne])
        L₁ L₂ a b _ _ c hc hW rfl
        (hctx.ne [(⟨m⟩ : HeckeGen n), (⟨k⟩ : HeckeGen n)] hW)) ?_
    simp only [List.append_assoc, List.cons_append, List.nil_append]
    exact MultiStepReduction.refl _
  | succ d ih =>
    intro k z hk hkm L₁ L₂ a b c hc hctx
    have hlt : k.val - 1 < n := by have := k.isLt; omega
    have hkz : z.val ≤ (⟨k.val - 1, hlt⟩ : Fin n).val := by simp; omega
    have hkk : (⟨k.val - 1, hlt⟩ : Fin n).val + 1 = k.val := by simp; omega
    have hne : (⟨k⟩ : HeckeGen n) ≠ ⟨m⟩ := heckeGen_ne_of_val_ne (by omega)
    have hdk : descWord k z
        = (⟨k⟩ : HeckeGen n) :: descWord ⟨k.val - 1, hlt⟩ z := descWord_cons hkk hkz
    rw [hdk]
    have hW : a ++ [(⟨m⟩ : HeckeGen n)]
          ++ ((⟨k⟩ : HeckeGen n) :: descWord ⟨k.val - 1, hlt⟩ z) ++ b
        = a ++ [(⟨m⟩ : HeckeGen n), (⟨k⟩ : HeckeGen n)]
          ++ (descWord ⟨k.val - 1, hlt⟩ z ++ b) := by simp
    have hctx' : CtxAvoids (L₁ ++ L₂) a (descWord ⟨k.val - 1, hlt⟩ z ++ b) := by
      intro w hw Z hcon
      exact hctx w hw (Z ++ descWord ⟨k.val - 1, hlt⟩ z) (by simpa using hcon)
    refine MultiStepReduction.head
      (monicStep hn hp (farCommRelation m k) (farCommRelation_mem hn hp (by omega))
        (fun _ => rfl) (farCommRelation_lm m k (by omega)) (by simp [hne])
        L₁ L₂ a (descWord ⟨k.val - 1, hlt⟩ z ++ b) _ _ c hc hW rfl
        (hctx'.ne [(⟨m⟩ : HeckeGen n), (⟨k⟩ : HeckeGen n)] hW)) ?_
    have key := ih ⟨k.val - 1, hlt⟩ z (by simp; omega) (by simp; omega)
      L₁ L₂ (a ++ [(⟨k⟩ : HeckeGen n)]) b c hc (hctx.extend [(⟨k⟩ : HeckeGen n)])
    simpa using key

/-- **A far generator commutes rightward past a whole descending run.**

`σ_m · descWord k z ⟶* descWord k z · σ_m` whenever `k + 1 < m`, by one
far-commutation step per letter of the run. The induction is on the gap
`k − z`, as `descWord_split_aux`'s is. -/
theorem gen_past_descWord (hn : 0 < n) (hp : HeckeParams) (m : Fin n) :
    ∀ (d : ℕ) (k z : Fin n), k.val = z.val + d → k.val + 1 < m.val →
      ∀ (a b : Monomial (HeckeGen n)) (c : ℝ), c ≠ 0 →
        MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
          (AlgElement.ofTerms [(a ++ [(⟨m⟩ : HeckeGen n)] ++ descWord k z ++ b, c)])
          (AlgElement.ofTerms [(a ++ descWord k z ++ [(⟨m⟩ : HeckeGen n)] ++ b, c)]) :=
  fun d k z hk hkm a b c hc =>
    gen_past_descWord' hn hp m d k z hk hkm [] [] a b c hc (ctxAvoids_nil a b)

/-! ## §4br  The unshuffle — and side A of `hdeep`, complete

§4bq gave the carry; this is the loop that uses it, and with it side A closes
end to end.

**The unshuffle.** `pairList m z` — the interleaved pairs
`σ_{m−1}σ_m σ_{m−2}σ_{m−1} ⋯ σ_zσ_{z+1}`, i.e. `pairSweep` without its trailing
`σ_zσ_z` — separates into **two descending runs**:

`pairList m z ⟶* descWord (m−1) z ++ (descWord m z).dropLast`

one `gen_past_descWord` per level. The induction hypothesis separates the pairs
below, and then the top pair's upper letter `σ_m` is carried rightward across
the lower run it now sits in front of. The base case is `m = z + 1`, where a
single pair `σ_zσ_m` is already `descWord z z ++ (descWord m z).dropLast` and no
step is needed.

Writing the upper run as `(descWord m z).dropLast` — the run with its bottom
letter removed — is what keeps `z + 1` from ever having to be named as a `Fin n`.

**Side A, complete.** §4bp's head, then the unshuffle, then one last carry:
`σ_i` leaves the leading block and crosses the lower run, which turns
`σ_{i−2}σ_{i−1} ++ descWord (i−2) 0` into `bsWord₂ (i−2) (i−1) 0` and
`σ_i ++ (descWord (i−1) 0).dropLast` into `(descWord i 0).dropLast`. What is left
is **one word ending in `σ₀σ₀`**, and the single quadratic step of the whole
reduction fires there, giving

`NF + (q − q⁻¹)·(NF · σ₀)`,  `NF = bsWord₂ (i−2) (i−1) 0 · (descWord i 0).dropLast`

which is the two-term normal form the probe measured. Every step before that one
is monomial, exactly as the rule census said.

So `aside_resolves` discharges side A of `hdeep` in full, general in `i`. Side B
is done to its split word (§4bo) and still needs its tail — the same carry
sequence shifted by one, plus two Bokut–Shiao steps — and then the two-term
bookkeeping joins the halves.
-/

/-- `σ_{m−1}σ_m σ_{m−2}σ_{m−1} ⋯ σ_zσ_{z+1}` — `pairSweep` without its trailing
`σ_zσ_z`, i.e. the interleaved pairs alone. Zipped against the run's own tail,
so again no arithmetic on `Fin n`. -/
def pairList {n : ℕ} (m z : Fin n) : Monomial (HeckeGen n) :=
  (List.zip (descWord m z) (descWord m z).tail).flatMap (fun p => [p.2, p.1])

theorem pairList_self (z : Fin n) : pairList z z = [] := by
  simp [pairList, descWord_self]

theorem pairList_cons {m' m z : Fin n} (hm : m'.val + 1 = m.val)
    (hz : z.val ≤ m'.val) :
    pairList m z = [(⟨m'⟩ : HeckeGen n), ⟨m⟩] ++ pairList m' z := by
  simp only [pairList, descWord_cons hm hz, List.tail_cons]
  obtain ⟨t, ht⟩ := descWord_head (i := m') (j := z) hz
  rw [ht]
  simp

/-- `pairList_unshuffle`, carrying arbitrary surrounding terms. -/
theorem pairList_unshuffle' (hn : 0 < n) (hp : HeckeParams) (z : Fin n) :
    ∀ (d : ℕ) (m' m : Fin n), m'.val = z.val + d → m'.val + 1 = m.val →
      ∀ (L₁ L₂ : List (Monomial (HeckeGen n) × ℝ))
        (a b : Monomial (HeckeGen n)) (c : ℝ), c ≠ 0 →
        CtxAvoids (L₁ ++ L₂) a b →
        MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
          (AlgElement.ofTerms (L₁ ++ (a ++ pairList m z ++ b, c) :: L₂))
          (AlgElement.ofTerms
            (L₁ ++ (a ++ descWord m' z ++ (descWord m z).dropLast ++ b, c) :: L₂)) := by
  intro d
  induction d with
  | zero =>
    intro m' m hm' hm L₁ L₂ a b c _ _
    have hz : z.val ≤ m'.val := by omega
    have hm'z : m' = z := Fin.ext (by omega)
    rw [pairList_cons hm hz, descWord_cons hm hz, hm'z, pairList_self,
      descWord_self]
    simp only [List.append_nil, List.dropLast_cons₂, List.dropLast_singleton,
      List.append_assoc, List.cons_append, List.nil_append]
    exact MultiStepReduction.refl _
  | succ d ih =>
    intro m' m hm' hm L₁ L₂ a b c hc hctx
    have hlt : m'.val - 1 < n := by have := m'.isLt; omega
    have hzm' : z.val ≤ m'.val := by omega
    have hval : (⟨m'.val - 1, hlt⟩ : Fin n).val = m'.val - 1 := rfl
    have hz'' : z.val ≤ (⟨m'.val - 1, hlt⟩ : Fin n).val := by rw [hval]; omega
    have hmm : (⟨m'.val - 1, hlt⟩ : Fin n).val + 1 = m'.val := by rw [hval]; omega
    have hgap : (⟨m'.val - 1, hlt⟩ : Fin n).val = z.val + d := by rw [hval]; omega
    have hgap2 : (⟨m'.val - 1, hlt⟩ : Fin n).val
        = z.val + (m'.val - 1 - z.val) := by rw [hval]; omega
    have hfar : (⟨m'.val - 1, hlt⟩ : Fin n).val + 1 < m.val := by rw [hval]; omega
    rw [pairList_cons hm hzm']
    have step1 := ih ⟨m'.val - 1, hlt⟩ m' hgap hmm L₁ L₂
      (a ++ [(⟨m'⟩ : HeckeGen n), (⟨m⟩ : HeckeGen n)]) b c hc
      (hctx.extend [(⟨m'⟩ : HeckeGen n), (⟨m⟩ : HeckeGen n)])
    have step2 := gen_past_descWord' hn hp m (m'.val - 1 - z.val)
      ⟨m'.val - 1, hlt⟩ z hgap2 hfar L₁ L₂ (a ++ [(⟨m'⟩ : HeckeGen n)])
      ((descWord m' z).dropLast ++ b) c hc
      ((hctx.extend [(⟨m'⟩ : HeckeGen n)]).extendRight (descWord m' z).dropLast)
    have h1 : (⟨m'⟩ : HeckeGen n) :: descWord ⟨m'.val - 1, hlt⟩ z = descWord m' z :=
      (descWord_cons hmm hz'').symm
    have h2 : (⟨m⟩ : HeckeGen n) :: (descWord m' z).dropLast
        = (descWord m z).dropLast := by
      obtain ⟨t, ht⟩ := descWord_head (i := m') (j := z) hzm'
      rw [descWord_cons hm hzm', ht]
      simp
    refine MultiStepReduction.trans (by simpa using step1) ?_
    refine MultiStepReduction.trans (by simpa using step2) ?_
    have hgoal : a ++ [(⟨m'⟩ : HeckeGen n)] ++ descWord ⟨m'.val - 1, hlt⟩ z
          ++ [(⟨m⟩ : HeckeGen n)] ++ ((descWord m' z).dropLast ++ b)
        = a ++ descWord m' z ++ (descWord m z).dropLast ++ b := by
      have e : a ++ [(⟨m'⟩ : HeckeGen n)] ++ descWord ⟨m'.val - 1, hlt⟩ z
            ++ [(⟨m⟩ : HeckeGen n)] ++ ((descWord m' z).dropLast ++ b)
          = a ++ ((⟨m'⟩ : HeckeGen n) :: descWord ⟨m'.val - 1, hlt⟩ z)
            ++ ((⟨m⟩ : HeckeGen n) :: (descWord m' z).dropLast) ++ b := by simp
      rw [e, h1, h2]
    rw [← hgoal]
    simp only [List.append_assoc]
    exact MultiStepReduction.refl _

/-- **The interleaved pairs unshuffle into two descending runs.**

`pairList m z ⟶* descWord (m−1) z ++ (descWord m z).dropLast`, by one
`gen_past_descWord` carry per level: the induction hypothesis separates the
pairs below, and then `σ_m` — the upper letter of the top pair — is carried
rightward past the whole lower run it now sits in front of.

`(descWord m z).dropLast` is the run with its bottom letter removed, which is
the upper run; writing it that way avoids naming `z + 1`. -/
theorem pairList_unshuffle (hn : 0 < n) (hp : HeckeParams) (z : Fin n) :
    ∀ (d : ℕ) (m' m : Fin n), m'.val = z.val + d → m'.val + 1 = m.val →
      ∀ (a b : Monomial (HeckeGen n)) (c : ℝ), c ≠ 0 →
        MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
          (AlgElement.ofTerms [(a ++ pairList m z ++ b, c)])
          (AlgElement.ofTerms
            [(a ++ descWord m' z ++ (descWord m z).dropLast ++ b, c)]) :=
  fun d m' m hm' hm a b c hc =>
    pairList_unshuffle' hn hp z d m' m hm' hm [] [] a b c hc (ctxAvoids_nil a b)

/-- `pairSweep` is `pairList` with the trailing `σ_zσ_z` — the pairs, then the
one place the quadratic rule can fire. -/
theorem pairSweep_eq (z : Fin n) : ∀ (d : ℕ) (m : Fin n), m.val = z.val + d →
    pairSweep m z = pairList m z ++ [(⟨z⟩ : HeckeGen n), ⟨z⟩] := by
  intro d
  induction d with
  | zero =>
    intro m hm
    have hmz : m = z := Fin.ext (by omega)
    rw [hmz, pairSweep_self, pairList_self]
    simp
  | succ d ih =>
    intro m hm
    have hlt : m.val - 1 < n := by have := m.isLt; omega
    have hval : (⟨m.val - 1, hlt⟩ : Fin n).val = m.val - 1 := rfl
    have hz : z.val ≤ (⟨m.val - 1, hlt⟩ : Fin n).val := by rw [hval]; omega
    have hmm : (⟨m.val - 1, hlt⟩ : Fin n).val + 1 = m.val := by rw [hval]; omega
    have hgap : (⟨m.val - 1, hlt⟩ : Fin n).val = z.val + d := by rw [hval]; omega
    rw [pairSweep_cons hmm hz, pairList_cons hmm hz, ih ⟨m.val - 1, hlt⟩ hgap]
    simp

/-- `aside_to_normalWord`, carrying arbitrary surrounding terms. -/
theorem aside_to_normalWord' (hn : 0 < n) (hp : HeckeParams) {i'' i' i : Fin n}
    (h₂ : i''.val + 1 = i'.val) (h₁ : i'.val + 1 = i.val)
    (L₁ L₂ : List (Monomial (HeckeGen n) × ℝ)) (c : ℝ) (hc : c ≠ 0)
    (hCi : CtxAvoids (L₁ ++ L₂) [(⟨i⟩ : HeckeGen n)] [])
    (hCi'' : CtxAvoids (L₁ ++ L₂) [(⟨i''⟩ : HeckeGen n)] []) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms (L₁ ++ (descWord i ⟨0, hn⟩ ++ bsWord₂ i' i ⟨0, hn⟩, c) :: L₂))
      (AlgElement.ofTerms
        (L₁ ++ (bsWord₂ i'' i' ⟨0, hn⟩ ++ (descWord i ⟨0, hn⟩).dropLast
            ++ [(⟨(⟨0, hn⟩ : Fin n)⟩ : HeckeGen n), ⟨(⟨0, hn⟩ : Fin n)⟩], c) :: L₂)) := by
  have hz'' : (⟨0, hn⟩ : Fin n).val ≤ i''.val := by simp
  have hz' : (⟨0, hn⟩ : Fin n).val ≤ i'.val := by simp
  refine MultiStepReduction.trans
    (aside_to_sweptWord' hn hp h₂ h₁ L₁ L₂ c hc hCi hCi'') ?_
  rw [pairSweep_eq ⟨0, hn⟩ i'.val i' (by simp)]
  have hgap : i''.val = (⟨0, hn⟩ : Fin n).val + i''.val := by simp
  have hfar : i''.val + 1 < i.val := by omega
  have hA : CtxAvoids (L₁ ++ L₂)
      [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
      [(⟨(⟨0, hn⟩ : Fin n)⟩ : HeckeGen n), ⟨(⟨0, hn⟩ : Fin n)⟩] := by
    intro w hw Z hcon
    exact hCi'' w hw ([(⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)] ++ Z
      ++ [(⟨(⟨0, hn⟩ : Fin n)⟩ : HeckeGen n), ⟨(⟨0, hn⟩ : Fin n)⟩])
      (by simpa using hcon)
  have hB : CtxAvoids (L₁ ++ L₂) [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)]
      ((descWord i' ⟨0, hn⟩).dropLast
        ++ [(⟨(⟨0, hn⟩ : Fin n)⟩ : HeckeGen n), ⟨(⟨0, hn⟩ : Fin n)⟩]) := by
    intro w hw Z hcon
    exact hCi'' w hw ([(⟨i'⟩ : HeckeGen n)] ++ Z ++ ((descWord i' ⟨0, hn⟩).dropLast
      ++ [(⟨(⟨0, hn⟩ : Fin n)⟩ : HeckeGen n), ⟨(⟨0, hn⟩ : Fin n)⟩]))
      (by simpa using hcon)
  have stepU := pairList_unshuffle' hn hp ⟨0, hn⟩ i''.val i'' i' hgap h₂ L₁ L₂
    [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n), (⟨i⟩ : HeckeGen n)]
    [(⟨(⟨0, hn⟩ : Fin n)⟩ : HeckeGen n), ⟨(⟨0, hn⟩ : Fin n)⟩] c hc hA
  have stepC := gen_past_descWord' hn hp i i''.val i'' ⟨0, hn⟩ hgap hfar L₁ L₂
    [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)]
    ((descWord i' ⟨0, hn⟩).dropLast
      ++ [(⟨(⟨0, hn⟩ : Fin n)⟩ : HeckeGen n), ⟨(⟨0, hn⟩ : Fin n)⟩]) c hc hB
  refine MultiStepReduction.trans (by simpa using stepU) ?_
  refine MultiStepReduction.trans (by simpa using stepC) ?_
  have hb : (⟨i''⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n) :: descWord i'' ⟨0, hn⟩
      = bsWord₂ i'' i' ⟨0, hn⟩ := rfl
  have hd : (⟨i⟩ : HeckeGen n) :: (descWord i' ⟨0, hn⟩).dropLast
      = (descWord i ⟨0, hn⟩).dropLast := by
    obtain ⟨t, ht⟩ := descWord_head (i := i') (j := ⟨0, hn⟩) hz'
    rw [descWord_cons h₁ hz', ht]
    simp
  have hgoal : [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)] ++ descWord i'' ⟨0, hn⟩
        ++ [(⟨i⟩ : HeckeGen n)] ++ ((descWord i' ⟨0, hn⟩).dropLast
          ++ [(⟨(⟨0, hn⟩ : Fin n)⟩ : HeckeGen n), ⟨(⟨0, hn⟩ : Fin n)⟩])
      = bsWord₂ i'' i' ⟨0, hn⟩ ++ (descWord i ⟨0, hn⟩).dropLast
        ++ [(⟨(⟨0, hn⟩ : Fin n)⟩ : HeckeGen n), ⟨(⟨0, hn⟩ : Fin n)⟩] := by
    have e : [(⟨i''⟩ : HeckeGen n), (⟨i'⟩ : HeckeGen n)] ++ descWord i'' ⟨0, hn⟩
          ++ [(⟨i⟩ : HeckeGen n)] ++ ((descWord i' ⟨0, hn⟩).dropLast
            ++ [(⟨(⟨0, hn⟩ : Fin n)⟩ : HeckeGen n), ⟨(⟨0, hn⟩ : Fin n)⟩])
        = ((⟨i''⟩ : HeckeGen n) :: (⟨i'⟩ : HeckeGen n) :: descWord i'' ⟨0, hn⟩)
          ++ ((⟨i⟩ : HeckeGen n) :: (descWord i' ⟨0, hn⟩).dropLast)
          ++ [(⟨(⟨0, hn⟩ : Fin n)⟩ : HeckeGen n), ⟨(⟨0, hn⟩ : Fin n)⟩] := by simp
    rw [e, hb, hd]
  rw [← hgoal]
  simp only [List.append_assoc]
  exact MultiStepReduction.refl _

/-- **Side A of the deep self-overlap, reduced to one word.**

Head (§4bp) → unshuffle → one last carry: `σ_i` leaves the leading block and
crosses the lower run, which turns `σ_{i−2}σ_{i−1} ++ descWord (i−2) 0` into
`bsWord₂ (i−2) (i−1) 0` and `σ_i ++ (descWord (i−1) 0).dropLast` into
`(descWord i 0).dropLast`. What is left is a single word ending in `σ₀σ₀`. -/
theorem aside_to_normalWord (hn : 0 < n) (hp : HeckeParams) {i'' i' i : Fin n}
    (h₂ : i''.val + 1 = i'.val) (h₁ : i'.val + 1 = i.val) (c : ℝ) (hc : c ≠ 0) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms [(descWord i ⟨0, hn⟩ ++ bsWord₂ i' i ⟨0, hn⟩, c)])
      (AlgElement.ofTerms
        [(bsWord₂ i'' i' ⟨0, hn⟩ ++ (descWord i ⟨0, hn⟩).dropLast
            ++ [(⟨(⟨0, hn⟩ : Fin n)⟩ : HeckeGen n), ⟨(⟨0, hn⟩ : Fin n)⟩], c)]) :=
  aside_to_normalWord' hn hp h₂ h₁ [] [] c hc (ctxAvoids_nil _ _) (ctxAvoids_nil _ _)

/-- `aside_resolves`, carrying arbitrary surrounding terms — **side A of `hdeep`
inside an arbitrary S-polynomial**. -/
theorem aside_resolves' (hn : 0 < n) (hp : HeckeParams) {i'' i' i : Fin n}
    (h₂ : i''.val + 1 = i'.val) (h₁ : i'.val + 1 = i.val)
    (L₁ L₂ : List (Monomial (HeckeGen n) × ℝ)) (c : ℝ) (hc : c ≠ 0)
    (hCi : CtxAvoids (L₁ ++ L₂) [(⟨i⟩ : HeckeGen n)] [])
    (hCi'' : CtxAvoids (L₁ ++ L₂) [(⟨i''⟩ : HeckeGen n)] []) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms (L₁ ++ (descWord i ⟨0, hn⟩ ++ bsWord₂ i' i ⟨0, hn⟩, c) :: L₂))
      (AlgElement.ofTerms
        (L₁ ++ (bsWord₂ i'' i' ⟨0, hn⟩ ++ (descWord i ⟨0, hn⟩).dropLast
            ++ [(⟨(⟨0, hn⟩ : Fin n)⟩ : HeckeGen n)], c * (hp.q - hp.q⁻¹))
          :: (bsWord₂ i'' i' ⟨0, hn⟩ ++ (descWord i ⟨0, hn⟩).dropLast, c) :: L₂)) := by
  refine MultiStepReduction.trans
    (aside_to_normalWord' hn hp h₂ h₁ L₁ L₂ c hc hCi hCi'') ?_
  have hne : ∀ w ∈ (L₁ ++ L₂).map Prod.fst,
      w ≠ bsWord₂ i'' i' ⟨0, hn⟩ ++ (descWord i ⟨0, hn⟩).dropLast
        ++ [(⟨(⟨0, hn⟩ : Fin n)⟩ : HeckeGen n), ⟨(⟨0, hn⟩ : Fin n)⟩] := by
    intro w hw
    have h := hCi'' w hw ([(⟨i'⟩ : HeckeGen n)] ++ descWord i'' ⟨0, hn⟩
      ++ (descWord i ⟨0, hn⟩).dropLast
      ++ [(⟨(⟨0, hn⟩ : Fin n)⟩ : HeckeGen n), ⟨(⟨0, hn⟩ : Fin n)⟩])
    simpa [bsWord₂] using h
  have hq := quadStep hn hp ⟨0, hn⟩ L₁ L₂
    (bsWord₂ i'' i' ⟨0, hn⟩ ++ (descWord i ⟨0, hn⟩).dropLast) []
    (bsWord₂ i'' i' ⟨0, hn⟩ ++ (descWord i ⟨0, hn⟩).dropLast
      ++ [(⟨(⟨0, hn⟩ : Fin n)⟩ : HeckeGen n), ⟨(⟨0, hn⟩ : Fin n)⟩]) c hc
    (by simp) hne
  simp only [List.append_nil] at hq
  exact MultiStepReduction.step (MultiStepReduction.refl _) hq

/-- **Side A of the deep self-overlap resolves, in full.** One word, then the
single quadratic step, landing on the two-term element
`NF + (q − q⁻¹)·(NF · σ₀)` with `NF = bsWord₂ (i−2) (i−1) 0 · (descWord i 0).dropLast`.
Everything before that step is monomial. -/
theorem aside_resolves (hn : 0 < n) (hp : HeckeParams) {i'' i' i : Fin n}
    (h₂ : i''.val + 1 = i'.val) (h₁ : i'.val + 1 = i.val) (c : ℝ) (hc : c ≠ 0) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms [(descWord i ⟨0, hn⟩ ++ bsWord₂ i' i ⟨0, hn⟩, c)])
      (AlgElement.ofTerms
        [(bsWord₂ i'' i' ⟨0, hn⟩ ++ (descWord i ⟨0, hn⟩).dropLast
            ++ [(⟨(⟨0, hn⟩ : Fin n)⟩ : HeckeGen n)], c * (hp.q - hp.q⁻¹)),
         (bsWord₂ i'' i' ⟨0, hn⟩ ++ (descWord i ⟨0, hn⟩).dropLast, c)]) :=
  aside_resolves' hn hp h₂ h₁ [] [] c hc (ctxAvoids_nil _ _) (ctxAvoids_nil _ _)

/-! ## §4bs  Side B, complete — and both halves of `hdeep` land on one element

§4br closed side A. This closes side B, on **exactly the element side A reaches**.

`bside_to_split` runs §4bo's route to the split word, rewrites it through
`pairSweep_eq` into pairs-plus-`σ₀σ₀`, unshuffles the pairs with §4br's
`pairList_unshuffle`, and fires the one quadratic step. So both sides use the
same unshuffle; only the *context* it runs in differs, which is what the earlier
measurement meant by "the same carry sequence shifted by one".

`bside_branch` is the tail, and it is **one lemma parameterised by `j`**: the
trailing `σ_i` closes `descWord i j` into `bsWord₁ i j`, and after that rule
fires, the `σ_{i'}` its `bsWord₂` puts down closes `descWord i' 0` into
`bsWord₁ i' 0` for a second. `j = 0` on the `H`-branch and `j = 1` on the
`1`-branch — that single index is the whole difference between them, and it is
the extra `σ₀` the split leaves behind. Predicted from the measurement in §4bq
and confirmed here.

**The two-term bookkeeping, handled by length.** After the split there are two
terms, so `monicStep`'s side condition is no longer vacuous. Rather than compare
words, `bside_branch` takes a single hypothesis — every surrounding term has a
length other than this word's — and discharges both of its steps from it, since
Bokut–Shiao is monic and all three words of the chain have the same length. The
two branch words differ in length by exactly one (that same `σ₀`), so each
serves as the other's witness. `descWord_length` is what makes this arithmetic;
it is proved on the gap like everything else about `descWord`.

**Both targets are the same element**, via `[σ_i] ++ descWord i' 0 = descWord i 0`
and `(descWord i 0).dropLast ++ [σ₀] = descWord i 0`. What is left of `hdeep` is
the joining: running the two chains inside the S-polynomial's two terms, where
each side's chain carries the *other* side's term as context.
-/

/-- **The length of a descending run.** `|descWord i j| = i − j + 1`. Proved on
the gap, like everything else about `descWord`. -/
theorem descWord_length : ∀ (d : ℕ) {i j : Fin n}, i.val = j.val + d →
    (descWord i j).length = i.val - j.val + 1 := by
  intro d
  induction d with
  | zero =>
    intro i j hij
    have hji : i = j := Fin.ext (by omega)
    rw [hji, descWord_self]
    simp
  | succ d ih =>
    intro i j hij
    have hlt : i.val - 1 < n := by have := i.isLt; omega
    have hval : (⟨i.val - 1, hlt⟩ : Fin n).val = i.val - 1 := rfl
    have hz : j.val ≤ (⟨i.val - 1, hlt⟩ : Fin n).val := by rw [hval]; omega
    have hmm : (⟨i.val - 1, hlt⟩ : Fin n).val + 1 = i.val := by rw [hval]; omega
    have hgap : (⟨i.val - 1, hlt⟩ : Fin n).val = j.val + d := by rw [hval]; omega
    rw [descWord_cons hmm hz, List.length_cons, ih hgap, hval]
    omega

/-- `bside_to_split`, carrying arbitrary surrounding terms.

**Two hypotheses, of two different shapes, and the second is not optional.**
The sweep and the quadratic step both act with a fixed prefix in front, so a
head condition covers them. The *unshuffle* acts at the left end of the word —
`a = []` — so nothing sits in front of it to separate on, and what protects it
is the word's right end instead: no surrounding word may end in `σ₀σ₀σ_i`. -/
theorem bside_to_split' (hn : 0 < n) (hp : HeckeParams) {i' i : Fin n}
    (h₁ : i'.val + 1 = i.val)
    (L₁ L₂ : List (Monomial (HeckeGen n) × ℝ)) (c : ℝ) (hc : c ≠ 0)
    (hCh : CtxAvoids (L₁ ++ L₂) [(⟨i'⟩ : HeckeGen n)] [])
    (hCt : CtxAvoids (L₁ ++ L₂) []
      [(⟨(⟨0, hn⟩ : Fin n)⟩ : HeckeGen n), ⟨(⟨0, hn⟩ : Fin n)⟩,
        (⟨i⟩ : HeckeGen n)]) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms
        (L₁ ++ (bsWord₂ i' i ⟨0, hn⟩ ++ descWord i' ⟨0, hn⟩
          ++ [(⟨i⟩ : HeckeGen n)], c) :: L₂))
      (AlgElement.ofTerms
        (L₁ ++ (descWord i' ⟨0, hn⟩ ++ (descWord i ⟨0, hn⟩).dropLast
            ++ [(⟨(⟨0, hn⟩ : Fin n)⟩ : HeckeGen n)] ++ [(⟨i⟩ : HeckeGen n)],
          c * (hp.q - hp.q⁻¹))
         :: (descWord i' ⟨0, hn⟩ ++ (descWord i ⟨0, hn⟩).dropLast
            ++ [(⟨i⟩ : HeckeGen n)], c) :: L₂)) := by
  have hz' : (⟨0, hn⟩ : Fin n).val ≤ i'.val := by simp
  refine MultiStepReduction.trans
    (bside_to_splitWord' hn hp h₁ L₁ L₂ c hc hCh) ?_
  rw [pairSweep_eq ⟨0, hn⟩ i.val i (by simp)]
  have hgap : i'.val = (⟨0, hn⟩ : Fin n).val + i'.val := by simp
  have stepU := pairList_unshuffle' hn hp ⟨0, hn⟩ i'.val i' i hgap h₁ L₁ L₂ []
    [(⟨(⟨0, hn⟩ : Fin n)⟩ : HeckeGen n), ⟨(⟨0, hn⟩ : Fin n)⟩, (⟨i⟩ : HeckeGen n)]
    c hc hCt
  refine MultiStepReduction.trans (by simpa using stepU) ?_
  have hne : ∀ w ∈ (L₁ ++ L₂).map Prod.fst,
      w ≠ descWord i' ⟨0, hn⟩ ++ (descWord i ⟨0, hn⟩).dropLast
        ++ [(⟨(⟨0, hn⟩ : Fin n)⟩ : HeckeGen n), ⟨(⟨0, hn⟩ : Fin n)⟩]
        ++ [(⟨i⟩ : HeckeGen n)] :=
    CtxAvoids.ne_descWord hz' hCh
      ((descWord i ⟨0, hn⟩).dropLast
        ++ [(⟨(⟨0, hn⟩ : Fin n)⟩ : HeckeGen n), ⟨(⟨0, hn⟩ : Fin n)⟩]
        ++ [(⟨i⟩ : HeckeGen n)]) (by simp)
  have hq := quadStep hn hp ⟨0, hn⟩ L₁ L₂
    (descWord i' ⟨0, hn⟩ ++ (descWord i ⟨0, hn⟩).dropLast)
    [(⟨i⟩ : HeckeGen n)]
    (descWord i' ⟨0, hn⟩ ++ (descWord i ⟨0, hn⟩).dropLast
      ++ [(⟨(⟨0, hn⟩ : Fin n)⟩ : HeckeGen n), ⟨(⟨0, hn⟩ : Fin n)⟩]
      ++ [(⟨i⟩ : HeckeGen n)]) c hc (by simp) hne
  simp only [List.nil_append, List.append_assoc, List.cons_append] at hq ⊢
  exact MultiStepReduction.step (MultiStepReduction.refl _) hq

/-- Side B, up to and including the split. -/
theorem bside_to_split (hn : 0 < n) (hp : HeckeParams) {i' i : Fin n}
    (h₁ : i'.val + 1 = i.val) (c : ℝ) (hc : c ≠ 0) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms
        [(bsWord₂ i' i ⟨0, hn⟩ ++ descWord i' ⟨0, hn⟩ ++ [(⟨i⟩ : HeckeGen n)], c)])
      (AlgElement.ofTerms
        [(descWord i' ⟨0, hn⟩ ++ (descWord i ⟨0, hn⟩).dropLast
            ++ [(⟨(⟨0, hn⟩ : Fin n)⟩ : HeckeGen n)] ++ [(⟨i⟩ : HeckeGen n)],
          c * (hp.q - hp.q⁻¹)),
         (descWord i' ⟨0, hn⟩ ++ (descWord i ⟨0, hn⟩).dropLast
            ++ [(⟨i⟩ : HeckeGen n)], c)]) :=
  bside_to_split' hn hp h₁ [] [] c hc (ctxAvoids_nil _ _) (ctxAvoids_nil _ _)

/-- Convenience form of `descWord_length`. -/
theorem descWord_length' {i j : Fin n} (hj : j.val ≤ i.val) :
    (descWord i j).length = i.val - j.val + 1 :=
  descWord_length (i.val - j.val) (by omega)

/-- The Bokut–Shiao right-hand side is three letters longer than its
descending tail is deep. -/
theorem bsWord₂_length {i' i j : Fin n} (hj : j.val ≤ i'.val) :
    (bsWord₂ i' i j).length = i'.val - j.val + 3 := by
  simp only [bsWord₂, List.length_cons, descWord_length' hj]

/-- **One branch of side B's tail, with its two side conditions raw.**

`bside_branch` derives both from a length hypothesis. That is the right
discharge inside side B, where every word of the chain has the same length,
but it is the wrong one at the joining: side A's normal form has exactly the
lengths side B's post-split words do. Both words entering a step here open with
`descWord i' 0`, so a *head* condition discharges them too — and a caller that
needs one shape for the ambient terms and the other for side B's own supplies
whichever it has. -/
theorem bside_branch_core (hn : 0 < n) (hp : HeckeParams) {i'' i' i j : Fin n}
    (h₂ : i''.val + 1 = i'.val) (h₁ : i'.val + 1 = i.val)
    (hj : j.val ≤ i'.val)
    (L₁ L₂ : List (Monomial (HeckeGen n) × ℝ)) (c : ℝ) (hc : c ≠ 0)
    (hne0 : ∀ q ∈ (L₁ ++ L₂).map Prod.fst,
      q ≠ descWord i' ⟨0, hn⟩ ++ descWord i j ++ [(⟨i⟩ : HeckeGen n)])
    (hne1 : ∀ q ∈ (L₁ ++ L₂).map Prod.fst,
      q ≠ descWord i' ⟨0, hn⟩ ++ bsWord₂ i' i j) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms (L₁ ++ (descWord i' ⟨0, hn⟩ ++ descWord i j
        ++ [(⟨i⟩ : HeckeGen n)], c) :: L₂))
      (AlgElement.ofTerms (L₁ ++ (bsWord₂ i'' i' ⟨0, hn⟩ ++ [(⟨i⟩ : HeckeGen n)]
        ++ descWord i' j, c) :: L₂)) := by
  have hz'' : (⟨0, hn⟩ : Fin n).val ≤ i''.val := by simp
  have e0 : descWord i' ⟨0, hn⟩ ++ descWord i j ++ [(⟨i⟩ : HeckeGen n)]
      = descWord i' ⟨0, hn⟩ ++ bsWord₁ i j ++ [] := by simp [bsWord₁]
  refine MultiStepReduction.head
    (bsStep hn hp h₁ hj L₁ L₂ (descWord i' ⟨0, hn⟩) [] _ _ c hc e0 rfl hne0) ?_
  have e1 : descWord i' ⟨0, hn⟩ ++ bsWord₂ i' i j ++ []
      = [] ++ bsWord₁ i' ⟨0, hn⟩ ++ ([(⟨i⟩ : HeckeGen n)] ++ descWord i' j) := by
    simp [bsWord₁, bsWord₂]
  refine MultiStepReduction.head
    (bsStep hn hp h₂ hz'' L₁ L₂ [] ([(⟨i⟩ : HeckeGen n)] ++ descWord i' j)
      _ _ c hc e1 rfl (by simpa using hne1)) ?_
  simp only [List.nil_append, List.append_assoc]
  exact MultiStepReduction.refl _

/-- **One branch of side B's tail: two Bokut–Shiao steps.**

`descWord i' 0 · descWord i j · σ_i ⟶* bsWord₂ i'' i' 0 · σ_i · descWord i' j`,
for either `j` — `j = 0` on the `H`-branch and `j = 1` on the `1`-branch, which
is the only way the two differ. The trailing `σ_i` closes `descWord i j` into
`bsWord₁ i j`; after that rule fires, `descWord i' 0` is closed by the
`σ_{i'}` its `bsWord₂` put down, and the second rule fires on that.

The surrounding terms are arbitrary, subject only to a **length** condition:
every one of them must have a length other than this word's. All three words in
the chain have the same length — Bokut–Shiao is monic and length-preserving —
so that single hypothesis discharges both steps' side conditions. -/
theorem bside_branch (hn : 0 < n) (hp : HeckeParams)
    {i'' i' i j : Fin n}
    (h₂ : i''.val + 1 = i'.val) (h₁ : i'.val + 1 = i.val)
    (hj : j.val ≤ i'.val)
    (L₁ L₂ : List (Monomial (HeckeGen n) × ℝ)) (c : ℝ) (hc : c ≠ 0)
    (hlen : ∀ w ∈ (L₁ ++ L₂).map Prod.fst,
      w.length ≠ i'.val + 1 + (i.val - j.val + 1) + 1) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms (L₁ ++ (descWord i' ⟨0, hn⟩ ++ descWord i j
        ++ [(⟨i⟩ : HeckeGen n)], c) :: L₂))
      (AlgElement.ofTerms (L₁ ++ (bsWord₂ i'' i' ⟨0, hn⟩ ++ [(⟨i⟩ : HeckeGen n)]
        ++ descWord i' j, c) :: L₂)) := by
  have hz' : (⟨0, hn⟩ : Fin n).val ≤ i'.val := by simp
  have hji : j.val ≤ i.val := by omega
  have hL' : (descWord i' ⟨0, hn⟩).length = i'.val + 1 := by
    rw [descWord_length' hz']; simp
  have hLij : (descWord i j).length = i.val - j.val + 1 := descWord_length' hji
  refine bside_branch_core hn hp h₂ h₁ hj L₁ L₂ c hc ?_ ?_
  · intro q hq hcon
    refine hlen q hq ?_
    rw [hcon]
    simp only [List.length_append, List.length_singleton, hL', hLij]
  · intro q hq hcon
    refine hlen q hq ?_
    rw [hcon]
    simp only [List.length_append, bsWord₂_length hj, hL']
    omega

/-- `bside_resolves`, carrying arbitrary surrounding terms.

The two hypotheses are exactly `bside_to_split'`'s. The branch steps need
nothing further from the caller: their side conditions against the ambient
terms follow from the head condition, and their side conditions against side
B's *own* other term follow from a length count internal to this proof. -/
theorem bside_resolves' (hn : 0 < n) (hp : HeckeParams) {i'' i' i : Fin n}
    (h₂ : i''.val + 1 = i'.val) (h₁ : i'.val + 1 = i.val)
    (L₁ L₂ : List (Monomial (HeckeGen n) × ℝ)) (c : ℝ) (hc : c ≠ 0)
    (hCh : CtxAvoids (L₁ ++ L₂) [(⟨i'⟩ : HeckeGen n)] [])
    (hCt : CtxAvoids (L₁ ++ L₂) []
      [(⟨(⟨0, hn⟩ : Fin n)⟩ : HeckeGen n), ⟨(⟨0, hn⟩ : Fin n)⟩,
        (⟨i⟩ : HeckeGen n)]) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms
        (L₁ ++ (bsWord₂ i' i ⟨0, hn⟩ ++ descWord i' ⟨0, hn⟩
          ++ [(⟨i⟩ : HeckeGen n)], c) :: L₂))
      (AlgElement.ofTerms
        (L₁ ++ (bsWord₂ i'' i' ⟨0, hn⟩ ++ [(⟨i⟩ : HeckeGen n)]
            ++ descWord i' ⟨0, hn⟩, c * (hp.q - hp.q⁻¹))
         :: (bsWord₂ i'' i' ⟨0, hn⟩ ++ [(⟨i⟩ : HeckeGen n)]
            ++ (descWord i' ⟨0, hn⟩).dropLast, c) :: L₂)) := by
  have hnn : (1 : ℕ) < n := by have := i'.isLt; omega
  have hz' : (⟨0, hn⟩ : Fin n).val ≤ i'.val := by simp
  have hz'' : (⟨0, hn⟩ : Fin n).val ≤ i''.val := by simp
  have honei' : (⟨1, hnn⟩ : Fin n).val ≤ i'.val := by simp; omega
  have honei : (⟨1, hnn⟩ : Fin n).val ≤ i.val := by simp; omega
  have hcH : c * (hp.q - hp.q⁻¹) ≠ 0 := mul_ne_zero hc hp.h_ne_zero
  have hsnocI : descWord i ⟨0, hn⟩
      = descWord i ⟨1, hnn⟩ ++ [(⟨(⟨0, hn⟩ : Fin n)⟩ : HeckeGen n)] :=
    descWord_snoc (by simp) honei
  have hsnocI' : descWord i' ⟨0, hn⟩
      = descWord i' ⟨1, hnn⟩ ++ [(⟨(⟨0, hn⟩ : Fin n)⟩ : HeckeGen n)] :=
    descWord_snoc (by simp) honei'
  have hdropI : (descWord i ⟨0, hn⟩).dropLast = descWord i ⟨1, hnn⟩ := by
    rw [hsnocI]; simp
  have hdropI' : (descWord i' ⟨0, hn⟩).dropLast = descWord i' ⟨1, hnn⟩ := by
    rw [hsnocI']; simp
  -- every length this proof compares, reduced once
  have hL' : (descWord i' ⟨0, hn⟩).length = i'.val + 1 := by
    rw [descWord_length' hz']; simp
  have hLzero : (descWord i ⟨0, hn⟩).length = i.val + 1 := by
    rw [descWord_length' (by omega : (⟨0, hn⟩ : Fin n).val ≤ i.val)]; simp
  have hLone : (descWord i ⟨1, hnn⟩).length = i.val - 1 + 1 := by
    rw [descWord_length' honei]
  have hBs0 : (bsWord₂ i' i ⟨0, hn⟩).length = i'.val + 3 := by
    rw [bsWord₂_length hz']; simp
  have hBs1 : (bsWord₂ i' i ⟨1, hnn⟩).length = i'.val - 1 + 3 := by
    rw [bsWord₂_length honei']
  have hBs'' : (bsWord₂ i'' i' ⟨0, hn⟩).length = i''.val + 3 := by
    rw [bsWord₂_length hz'']; simp
  refine MultiStepReduction.trans
    (bside_to_split' hn hp h₁ L₁ L₂ c hc hCh hCt) ?_
  have eH : descWord i' ⟨0, hn⟩ ++ (descWord i ⟨0, hn⟩).dropLast
        ++ [(⟨(⟨0, hn⟩ : Fin n)⟩ : HeckeGen n)] ++ [(⟨i⟩ : HeckeGen n)]
      = descWord i' ⟨0, hn⟩ ++ descWord i ⟨0, hn⟩ ++ [(⟨i⟩ : HeckeGen n)] := by
    rw [hdropI, hsnocI]; simp
  have eO : descWord i' ⟨0, hn⟩ ++ (descWord i ⟨0, hn⟩).dropLast
        ++ [(⟨i⟩ : HeckeGen n)]
      = descWord i' ⟨0, hn⟩ ++ descWord i ⟨1, hnn⟩ ++ [(⟨i⟩ : HeckeGen n)] := by
    rw [hdropI]
  rw [eH, eO, hdropI']
  -- first branch: the `H` side, at `j = 0`; the ambient terms are separated by
  -- the head condition, side B's own `1`-branch term by its length
  have hne0H : ∀ q ∈ (L₁ ++ (descWord i' ⟨0, hn⟩ ++ descWord i ⟨1, hnn⟩
        ++ [(⟨i⟩ : HeckeGen n)], c) :: L₂).map Prod.fst,
      q ≠ descWord i' ⟨0, hn⟩ ++ descWord i ⟨0, hn⟩ ++ [(⟨i⟩ : HeckeGen n)] := by
    intro q hq
    rcases mem_ctx_or_eq L₁ L₂ _ c q hq with h | h
    · exact CtxAvoids.ne_descWord hz' hCh
        (descWord i ⟨0, hn⟩ ++ [(⟨i⟩ : HeckeGen n)]) (by simp) q h
    · subst h
      intro hcon
      have hl := congrArg List.length hcon
      simp only [List.length_append, List.length_singleton, hL', hLone,
        hLzero] at hl
      omega
  have hne1H : ∀ q ∈ (L₁ ++ (descWord i' ⟨0, hn⟩ ++ descWord i ⟨1, hnn⟩
        ++ [(⟨i⟩ : HeckeGen n)], c) :: L₂).map Prod.fst,
      q ≠ descWord i' ⟨0, hn⟩ ++ bsWord₂ i' i ⟨0, hn⟩ := by
    intro q hq
    rcases mem_ctx_or_eq L₁ L₂ _ c q hq with h | h
    · exact CtxAvoids.ne_descWord hz' hCh (bsWord₂ i' i ⟨0, hn⟩) (by simp) q h
    · subst h
      intro hcon
      have hl := congrArg List.length hcon
      simp only [List.length_append, List.length_singleton, hL', hLone,
        hBs0] at hl
      omega
  refine MultiStepReduction.trans
    (bside_branch_core hn hp h₂ h₁ hz' L₁ _ (c * (hp.q - hp.q⁻¹)) hcH
      (by simpa using hne0H) (by simpa using hne1H)) ?_
  -- second branch: the `1` side, at `j = 1`; now the extra ambient term is the
  -- `H` branch's result, again separated by length
  have hne0O : ∀ q ∈ ((L₁ ++ [(bsWord₂ i'' i' ⟨0, hn⟩ ++ [(⟨i⟩ : HeckeGen n)]
        ++ descWord i' ⟨0, hn⟩, c * (hp.q - hp.q⁻¹))]) ++ L₂).map Prod.fst,
      q ≠ descWord i' ⟨0, hn⟩ ++ descWord i ⟨1, hnn⟩
        ++ [(⟨i⟩ : HeckeGen n)] := by
    intro q hq
    have hq' : q ∈ (L₁ ++ (bsWord₂ i'' i' ⟨0, hn⟩ ++ [(⟨i⟩ : HeckeGen n)]
        ++ descWord i' ⟨0, hn⟩, c * (hp.q - hp.q⁻¹)) :: L₂).map Prod.fst := by
      simpa using hq
    rcases mem_ctx_or_eq L₁ L₂ _ (c * (hp.q - hp.q⁻¹)) q hq' with h | h
    · exact CtxAvoids.ne_descWord hz' hCh
        (descWord i ⟨1, hnn⟩ ++ [(⟨i⟩ : HeckeGen n)]) (by simp) q h
    · subst h
      intro hcon
      have hl := congrArg List.length hcon
      simp only [List.length_append, List.length_singleton, hL', hLone,
        hBs''] at hl
      omega
  have hne1O : ∀ q ∈ ((L₁ ++ [(bsWord₂ i'' i' ⟨0, hn⟩ ++ [(⟨i⟩ : HeckeGen n)]
        ++ descWord i' ⟨0, hn⟩, c * (hp.q - hp.q⁻¹))]) ++ L₂).map Prod.fst,
      q ≠ descWord i' ⟨0, hn⟩ ++ bsWord₂ i' i ⟨1, hnn⟩ := by
    intro q hq
    have hq' : q ∈ (L₁ ++ (bsWord₂ i'' i' ⟨0, hn⟩ ++ [(⟨i⟩ : HeckeGen n)]
        ++ descWord i' ⟨0, hn⟩, c * (hp.q - hp.q⁻¹)) :: L₂).map Prod.fst := by
      simpa using hq
    rcases mem_ctx_or_eq L₁ L₂ _ (c * (hp.q - hp.q⁻¹)) q hq' with h | h
    · exact CtxAvoids.ne_descWord hz' hCh (bsWord₂ i' i ⟨1, hnn⟩) (by simp) q h
    · subst h
      intro hcon
      have hl := congrArg List.length hcon
      simp only [List.length_append, List.length_singleton, hL', hBs1,
        hBs''] at hl
      omega
  have main := bside_branch_core hn hp h₂ h₁ honei'
    (L₁ ++ [(bsWord₂ i'' i' ⟨0, hn⟩ ++ [(⟨i⟩ : HeckeGen n)]
      ++ descWord i' ⟨0, hn⟩, c * (hp.q - hp.q⁻¹))]) L₂ c hc hne0O hne1O
  simpa only [List.append_assoc, List.singleton_append, List.cons_append,
    List.nil_append] using main
/-- **Side B of the deep self-overlap resolves, in full** — and on exactly the
element side A reaches. The split's `H`-branch runs `bside_branch` at `j = 0`
and its `1`-branch at `j = 1`; that one index is the only difference between
them, and it is the extra `σ₀` the split leaves behind. -/
theorem bside_resolves (hn : 0 < n) (hp : HeckeParams) {i'' i' i : Fin n}
    (h₂ : i''.val + 1 = i'.val) (h₁ : i'.val + 1 = i.val) (c : ℝ) (hc : c ≠ 0) :
    MultiStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      (AlgElement.ofTerms
        [(bsWord₂ i' i ⟨0, hn⟩ ++ descWord i' ⟨0, hn⟩ ++ [(⟨i⟩ : HeckeGen n)], c)])
      (AlgElement.ofTerms
        [(bsWord₂ i'' i' ⟨0, hn⟩ ++ [(⟨i⟩ : HeckeGen n)] ++ descWord i' ⟨0, hn⟩,
          c * (hp.q - hp.q⁻¹)),
         (bsWord₂ i'' i' ⟨0, hn⟩ ++ [(⟨i⟩ : HeckeGen n)]
            ++ (descWord i' ⟨0, hn⟩).dropLast, c)]) :=
  bside_resolves' hn hp h₂ h₁ [] [] c hc (ctxAvoids_nil _ _) (ctxAvoids_nil _ _)


/-! ## §4bw  The joining — `hdeep` discharged, and the criterion unconditional

Both sides of the deep self-overlap now run inside an arbitrary S-polynomial
(§4bu, §4bv). What remains is to identify that S-polynomial and run the two
chains against each other.

**The collision this section was expected to have to avoid does not exist.**
Side A and side B reach the *same two monomials*, so running one chain with the
other's normal form already in the context looks like it must eventually ask a
step to fire on a word that is already present. It does not, for two independent
reasons:

* `AlgElement.isZero` is coefficientwise — `∀ m, f.coeff m = 0` — and `ofTerms`
  *sums* the coefficients of terms sharing a word. Two terms with the same word
  and opposite coefficients are not an obstacle to be avoided; they are exactly
  the cancellation the S-polynomial needs.
* A step's side condition constrains the word it **consumes**, never the word it
  produces: `monicStep`'s `hne` is used only to show the coefficient at
  `a ++ lm ++ b` is the `c` the step subtracts.

So the two chains run **sequentially**: side A first, with side B's word as its
only ambient term; then side B, with side A's two normal-form terms as its
ambient. The last B step needs its *penultimate* word absent from the context,
and that word is one step short of side A's normal form.

The contexts are forced. `σ_a σ_{a−1} ⋯ σ₀ σ_a` has exactly one border once
`a ≥ 1` — the single letter `σ_a` — so `left = descWord a 0` and
`right = descWord (a−1) 0 ++ [σ_a]`, and the two `bsWord₁` placements of the
S-polynomial are the same word and cancel. What is left is
`left · bsWord₂ − bsWord₂ · right`, which is side A's opening word against side
B's.
-/

/-- **The S-polynomial of a self-overlap by a monic two-word rule.**

`spoly = lc₂ • (rule₁ · right) − lc₁ • (left · rule₂)`, and when both rules are
the same monic `L − R` the two `L`-terms are the *same word*: `L ++ right =
left ++ overlap ++ right = left ++ L`. What is left is the difference of the two
`R`-placements. -/
theorem selfOverlap_spoly_coeff
    {oc : OverlapComposition (HeckeGen n) ℝ (heckeOrder n)}
    {L R : Monomial (HeckeGen n)}
    (hrel₁ : ∀ w, oc.rule₁.relation.coeff w
      = (AlgElement.ofTerms [(L, (1 : ℝ)), (R, -1)]).coeff w)
    (hrel₂ : ∀ w, oc.rule₂.relation.coeff w
      = (AlgElement.ofTerms [(L, (1 : ℝ)), (R, -1)]).coeff w)
    (hlc₁ : oc.rule₁.lc (heckeOrder n) = 1) (hlc₂ : oc.rule₂.lc (heckeOrder n) = 1)
    (hlm₁ : oc.rule₁.lm (heckeOrder n) = L) (hlm₂ : oc.rule₂.lm (heckeOrder n) = L)
    (m : Monomial (HeckeGen n)) :
    oc.spoly.coeff m
      = (AlgElement.ofTerms
          [(oc.left ++ R, (1 : ℝ)), (R ++ oc.right, -1)]).coeff m := by
  have hd₁ : L = oc.left ++ oc.overlap := by rw [← hlm₁]; exact oc.lm₁_decomp
  have hd₂ : L = oc.overlap ++ oc.right := by rw [← hlm₂]; exact oc.lm₂_decomp
  have hword : L ++ oc.right = oc.left ++ L := by
    conv_lhs => rw [hd₁]
    conv_rhs => rw [hd₂]
    simp
  show oc.rule₂.lc (heckeOrder n)
      * (AlgElement.contextMul [] oc.rule₁.relation oc.right).coeff m
    - oc.rule₁.lc (heckeOrder n)
      * (AlgElement.contextMul oc.left oc.rule₂.relation []).coeff m = _
  rw [hlc₁, hlc₂,
    AlgElement.contextMul_coeff_congr [] oc.right hrel₁ m,
    AlgElement.contextMul_coeff_congr oc.left [] hrel₂ m,
    AlgElement.contextMul_ofTerms_coeff, AlgElement.contextMul_ofTerms_coeff]
  simp only [List.map_cons, List.map_nil, List.nil_append, List.append_nil,
    AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil,
    decide_eq_true_eq, hword]
  split_ifs <;>
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring

/-- A context whose words never begin with `x` avoids `x` as a head. -/
theorem ctxAvoids_head_of_ne {L : List (Monomial (HeckeGen n) × ℝ)}
    {x : HeckeGen n} (h : ∀ w ∈ L.map Prod.fst, ∀ t, w ≠ x :: t) :
    CtxAvoids L [x] [] := by
  intro w hw Z hcon
  exact h w hw Z (by simpa using hcon)

/-- A context whose words all end in `x` avoids every pattern ending in a
different letter `y`. This is the *tail* condition side B's unshuffle needs,
and a last-letter comparison is all it takes. -/
theorem ctxAvoids_tail_of_last_ne {L : List (Monomial (HeckeGen n) × ℝ)}
    {b b' : Monomial (HeckeGen n)} {y : HeckeGen n}
    (hb : b = b' ++ [y])
    (h : ∀ w ∈ L.map Prod.fst, ∃ u x, w = u ++ [x] ∧ x ≠ y) :
    CtxAvoids L [] b := by
  intro w hw Z hcon
  obtain ⟨u, x, hu, hxy⟩ := h w hw
  rw [hu, hb] at hcon
  have heq : u ++ [x] = (Z ++ b') ++ [y] := by
    rw [List.append_assoc]; simpa using hcon
  have : ([x] : Monomial (HeckeGen n)) = [y] :=
    (List.append_inj' heq (by simp)).2
  exact hxy (by simpa using this)

/-- **The deep self-overlap's contexts are forced.**

`σ_a σ_{a−1} ⋯ σ₀ σ_a` has exactly one border once `a ≥ 1`: the single letter
`σ_a`. Any longer border of length `k` would need its first letter `σ_a` to
equal the suffix's first letter `σ_{k−2}`, which happens only at the full word —
and `left ≠ []` excludes that. `overlap_letter` already does the length-one
work; what is left is reading `left` and `right` off the two decompositions. -/
theorem deep_left_right (hn : 0 < n) (hp : HeckeParams)
    {oc : OverlapComposition (HeckeGen n) ℝ (heckeOrder n)} {a' a : Fin n}
    (h₁ : a'.val + 1 = a.val)
    (hr₁ : oc.rule₁ = bokutShiaoRelation a' a ⟨0, hn⟩)
    (hr₂ : oc.rule₂ = bokutShiaoRelation a' a ⟨0, hn⟩)
    (hl : oc.left ≠ []) :
    oc.left = descWord a ⟨0, hn⟩
      ∧ oc.right = descWord a' ⟨0, hn⟩ ++ [(⟨a⟩ : HeckeGen n)] := by
  have hja : (⟨0, hn⟩ : Fin n).val ≤ a'.val := by simp
  have hlm : (bokutShiaoRelation a' a ⟨0, hn⟩).lm (heckeOrder n)
      = descWord a ⟨0, hn⟩ ++ [(⟨a⟩ : HeckeGen n)] :=
    bokutShiaoRelation_lm h₁ hja
  have hm₁ : oc.rule₁ ∈ (heckeCompletedRewritingSystem n hn hp).rules := by
    rw [hr₁]; exact bokutShiaoRelation_mem hn hp h₁ hja
  have hm₂ : oc.rule₂ ∈ (heckeCompletedRewritingSystem n hn hp).rules := by
    rw [hr₂]; exact bokutShiaoRelation_mem hn hp h₁ hja
  obtain ⟨z, hlast, hhead⟩ := overlap_letter hn hp hm₁ hm₂ hl
  rw [hr₁, hlm] at hlast
  rw [hr₂, hlm] at hhead
  obtain ⟨hleft, hzz⟩ := List.append_inj' hlast (by simp)
  have hza : z = (⟨a⟩ : HeckeGen n) := by
    have := hzz.symm
    simpa using this
  refine ⟨hleft.symm, ?_⟩
  rw [hza, descWord_cons h₁ hja] at hhead
  simpa using hhead.symm

/-- **The deep self-overlap resolves** — the last obligation of
`heckeCompleted_isGrobnerShirshovBasis`.

The S-polynomial is two terms, `left · bsWord₂` and `bsWord₂ · right`, the
`bsWord₁` placements having cancelled. Side A runs on the first with the second
as context, side B then on the second with side A's normal form as context, and
the two normal forms coincide — so the four terms cancel in pairs.

Nothing here needs the two sides not to collide. `isZero` is coefficientwise and
`ofTerms` sums, so terms sharing a word simply add; and a step's side condition
constrains the word it *consumes*, never the word it produces. -/
theorem deep_selfOverlap_resolves (hn : 0 < n) (hp : HeckeParams)
    {oc : OverlapComposition (HeckeGen n) ℝ (heckeOrder n)} {a' a e : Fin n}
    (h₁ : a'.val + 1 = a.val) (ha' : 1 ≤ a'.val) (he : e.val = 0)
    (hr₁ : oc.rule₁ = bokutShiaoRelation a' a e)
    (hr₂ : oc.rule₂ = bokutShiaoRelation a' a e)
    (hl : oc.left ≠ []) :
    ∃ nf, ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
      oc.spoly nf ∧ nf.isZero := by
  have hez : e = ⟨0, hn⟩ := Fin.ext (by simpa using he)
  subst hez
  have hnn : (1 : ℕ) < n := by have := a'.isLt; omega
  obtain ⟨a'', h₂⟩ : ∃ a'' : Fin n, a''.val + 1 = a'.val :=
    ⟨⟨a'.val - 1, by have := a'.isLt; omega⟩, by show a'.val - 1 + 1 = a'.val; omega⟩
  have hja : (⟨0, hn⟩ : Fin n).val ≤ a'.val := by simp
  have hone' : (⟨1, hnn⟩ : Fin n).val ≤ a'.val := by simpa using ha'
  have honea : (⟨1, hnn⟩ : Fin n).val ≤ a.val := by simp; omega
  obtain ⟨hleft, hright⟩ := deep_left_right hn hp h₁ hr₁ hr₂ hl
  -- letters
  have hne_a'a : (⟨a'⟩ : HeckeGen n) ≠ ⟨a⟩ := heckeGen_ne_of_val_ne (by omega)
  have hne_a'a'' : (⟨a'⟩ : HeckeGen n) ≠ ⟨a''⟩ := heckeGen_ne_of_val_ne (by omega)
  have hne_a''a' : (⟨a''⟩ : HeckeGen n) ≠ ⟨a'⟩ := heckeGen_ne_of_val_ne (by omega)
  have hne_0a : (⟨(⟨0, hn⟩ : Fin n)⟩ : HeckeGen n) ≠ ⟨a⟩ :=
    heckeGen_ne_of_val_ne (by simp; omega)
  have hne_1a : (⟨(⟨1, hnn⟩ : Fin n)⟩ : HeckeGen n) ≠ ⟨a⟩ :=
    heckeGen_ne_of_val_ne (by simp; omega)
  -- descending-run shapes
  have hdropA : (descWord a ⟨0, hn⟩).dropLast = descWord a ⟨1, hnn⟩ := by
    rw [descWord_snoc (by simp) honea]; simp
  have hdropA' : (descWord a' ⟨0, hn⟩).dropLast = descWord a' ⟨1, hnn⟩ := by
    rw [descWord_snoc (by simp) hone']; simp
  have hcons1 : descWord a ⟨1, hnn⟩ = (⟨a⟩ : HeckeGen n) :: descWord a' ⟨1, hnn⟩ :=
    descWord_cons h₁ hone'
  have hsnocA' : descWord a' ⟨0, hn⟩
      = descWord a' ⟨1, hnn⟩ ++ [(⟨(⟨0, hn⟩ : Fin n)⟩ : HeckeGen n)] :=
    descWord_snoc (by simp) hone'
  -- the two normal forms coincide
  have hE1 : bsWord₂ a'' a' ⟨0, hn⟩ ++ (descWord a ⟨0, hn⟩).dropLast
        ++ [(⟨(⟨0, hn⟩ : Fin n)⟩ : HeckeGen n)]
      = bsWord₂ a'' a' ⟨0, hn⟩ ++ [(⟨a⟩ : HeckeGen n)] ++ descWord a' ⟨0, hn⟩ := by
    rw [hdropA, hcons1]
    conv_rhs => rw [hsnocA']
    simp
  have hE2 : bsWord₂ a'' a' ⟨0, hn⟩ ++ (descWord a ⟨0, hn⟩).dropLast
      = bsWord₂ a'' a' ⟨0, hn⟩ ++ [(⟨a⟩ : HeckeGen n)]
        ++ (descWord a' ⟨0, hn⟩).dropLast := by
    rw [hdropA, hcons1, hdropA']; simp
  -- the two S-polynomial terms
  have hBcons : bsWord₂ a' a ⟨0, hn⟩ ++ descWord a' ⟨0, hn⟩ ++ [(⟨a⟩ : HeckeGen n)]
      = (⟨a'⟩ : HeckeGen n) :: ((⟨a⟩ : HeckeGen n) :: descWord a' ⟨0, hn⟩
          ++ descWord a' ⟨0, hn⟩ ++ [(⟨a⟩ : HeckeGen n)]) := by
    simp [bsWord₂]
  have hNcons : ∀ u : Monomial (HeckeGen n), bsWord₂ a'' a' ⟨0, hn⟩ ++ u
      = (⟨a''⟩ : HeckeGen n) :: ((⟨a'⟩ : HeckeGen n) :: descWord a'' ⟨0, hn⟩ ++ u) := by
    intro u; simp [bsWord₂]
  -- side A's context conditions: the only ambient word is side B's, which
  -- begins with σ_{a−1}
  have hheadB : ∀ (x : HeckeGen n), x ≠ (⟨a'⟩ : HeckeGen n) →
      CtxAvoids ([] ++ [(bsWord₂ a' a ⟨0, hn⟩ ++ descWord a' ⟨0, hn⟩
        ++ [(⟨a⟩ : HeckeGen n)], (-1 : ℝ))]) [x] [] := by
    intro x hx
    refine ctxAvoids_head_of_ne ?_
    intro w hw t hcon
    simp only [List.nil_append, List.map_cons, List.map_nil,
      List.mem_singleton] at hw
    rw [hw, hBcons] at hcon
    injection hcon with hh _
    exact hx hh.symm
  -- side B's head condition: side A's normal form begins with σ_{a−2}
  have hheadN : CtxAvoids
      ([(bsWord₂ a'' a' ⟨0, hn⟩ ++ (descWord a ⟨0, hn⟩).dropLast
          ++ [(⟨(⟨0, hn⟩ : Fin n)⟩ : HeckeGen n)], (1 : ℝ) * (hp.q - hp.q⁻¹)),
        (bsWord₂ a'' a' ⟨0, hn⟩ ++ (descWord a ⟨0, hn⟩).dropLast, (1 : ℝ))] ++ [])
      [(⟨a'⟩ : HeckeGen n)] [] := by
    refine ctxAvoids_head_of_ne ?_
    intro w hw t hcon
    simp only [List.append_nil, List.map_cons, List.map_nil, List.mem_cons,
      List.not_mem_nil, or_false] at hw
    rcases hw with rfl | rfl
    · rw [List.append_assoc, hNcons] at hcon
      injection hcon with hh _
      exact hne_a''a' hh
    · rw [hNcons] at hcon
      injection hcon with hh _
      exact hne_a''a' hh
  -- side B's tail condition: side A's normal-form terms end in σ₀ and σ₁,
  -- and the split's pattern ends in σ_a
  have htailN : CtxAvoids
      ([(bsWord₂ a'' a' ⟨0, hn⟩ ++ (descWord a ⟨0, hn⟩).dropLast
          ++ [(⟨(⟨0, hn⟩ : Fin n)⟩ : HeckeGen n)], (1 : ℝ) * (hp.q - hp.q⁻¹)),
        (bsWord₂ a'' a' ⟨0, hn⟩ ++ (descWord a ⟨0, hn⟩).dropLast, (1 : ℝ))] ++ [])
      [] [(⟨(⟨0, hn⟩ : Fin n)⟩ : HeckeGen n), ⟨(⟨0, hn⟩ : Fin n)⟩,
          (⟨a⟩ : HeckeGen n)] := by
    obtain ⟨C, hC⟩ := descWord_last (i := a) (j := (⟨1, hnn⟩ : Fin n)) honea
    refine ctxAvoids_tail_of_last_ne
      (b' := [(⟨(⟨0, hn⟩ : Fin n)⟩ : HeckeGen n), ⟨(⟨0, hn⟩ : Fin n)⟩]) rfl ?_
    intro w hw
    simp only [List.append_nil, List.map_cons, List.map_nil, List.mem_cons,
      List.not_mem_nil, or_false] at hw
    rcases hw with rfl | rfl
    · exact ⟨_, _, rfl, hne_0a⟩
    · exact ⟨bsWord₂ a'' a' ⟨0, hn⟩ ++ C, (⟨(⟨1, hnn⟩ : Fin n)⟩ : HeckeGen n),
        by rw [hdropA, hC]; simp, hne_1a⟩
  -- the two chains
  have chainA := aside_resolves' hn hp h₂ h₁ []
    [(bsWord₂ a' a ⟨0, hn⟩ ++ descWord a' ⟨0, hn⟩ ++ [(⟨a⟩ : HeckeGen n)],
      (-1 : ℝ))] 1 one_ne_zero (hheadB _ hne_a'a.symm) (hheadB _ hne_a'a''.symm)
  have chainB := bside_resolves' hn hp h₂ h₁
    [(bsWord₂ a'' a' ⟨0, hn⟩ ++ (descWord a ⟨0, hn⟩).dropLast
        ++ [(⟨(⟨0, hn⟩ : Fin n)⟩ : HeckeGen n)], (1 : ℝ) * (hp.q - hp.q⁻¹)),
      (bsWord₂ a'' a' ⟨0, hn⟩ ++ (descWord a ⟨0, hn⟩).dropLast, (1 : ℝ))] []
    (-1) (by norm_num) hheadN htailN
  simp only [List.nil_append, List.cons_append] at chainA chainB
  -- the four terms cancel in pairs
  have hzero : (AlgElement.ofTerms
      [(bsWord₂ a'' a' ⟨0, hn⟩ ++ (descWord a ⟨0, hn⟩).dropLast
          ++ [(⟨(⟨0, hn⟩ : Fin n)⟩ : HeckeGen n)], (1 : ℝ) * (hp.q - hp.q⁻¹)),
       (bsWord₂ a'' a' ⟨0, hn⟩ ++ (descWord a ⟨0, hn⟩).dropLast, (1 : ℝ)),
       (bsWord₂ a'' a' ⟨0, hn⟩ ++ [(⟨a⟩ : HeckeGen n)] ++ descWord a' ⟨0, hn⟩,
         (-1 : ℝ) * (hp.q - hp.q⁻¹)),
       (bsWord₂ a'' a' ⟨0, hn⟩ ++ [(⟨a⟩ : HeckeGen n)]
          ++ (descWord a' ⟨0, hn⟩).dropLast, (-1 : ℝ))]).isZero := by
    intro m
    rw [← hE1, ← hE2]
    simp only [AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil,
      decide_eq_true_eq]
    split_ifs <;>
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;> ring
  refine reducesToZero_congr ⟨_, ⟨chainA.trans chainB,
    isNormalForm_of_isZero hzero⟩, hzero⟩ ?_
  intro m
  have hrel : ∀ w, (bokutShiaoRelation a' a ⟨0, hn⟩).relation.coeff w
      = (AlgElement.ofTerms
          [(descWord a ⟨0, hn⟩ ++ [(⟨a⟩ : HeckeGen n)], (1 : ℝ)),
           (bsWord₂ a' a ⟨0, hn⟩, -1)]).coeff w := fun _ => rfl
  have hsp := selfOverlap_spoly_coeff
    (L := descWord a ⟨0, hn⟩ ++ [(⟨a⟩ : HeckeGen n)]) (R := bsWord₂ a' a ⟨0, hn⟩)
    (by rw [hr₁]; exact hrel) (by rw [hr₂]; exact hrel)
    (by rw [hr₁]; exact bokutShiaoRelation_lc h₁ hja)
    (by rw [hr₂]; exact bokutShiaoRelation_lc h₁ hja)
    (by rw [hr₁]; exact bokutShiaoRelation_lm h₁ hja)
    (by rw [hr₂]; exact bokutShiaoRelation_lm h₁ hja) m
  rw [hsp, hleft, hright]
  simp only [List.append_assoc]

/-- **The completed Hecke rewriting system is a Gröbner–Shirshov basis** — with
no hypothesis left. `deep_selfOverlap_resolves` discharges the `hdeep` the
conditional form carried. -/
theorem heckeCompleted_isGrobnerShirshovBasis (hn : 0 < n) (hp : HeckeParams) :
    IsGrobnerShirshovBasis (HeckeGen n) ℝ (heckeOrder n)
      (heckeCompletedRewritingSystem n hn hp) :=
  heckeCompleted_isGrobnerShirshovBasis_of_deep hn hp
    (fun _ _ _ _ hh ha he hr₁ hr₂ hl =>
      deep_selfOverlap_resolves hn hp hh ha he hr₁ hr₂ hl)


/-! ## §4bx  What the unconditional criterion discharges

`HeckeGS.lean` §7 states normal-form uniqueness and threading-cost uniqueness
with the Gröbner–Shirshov property as an explicit hypothesis, and its own
docstring records why: *"`NotAGSBasis.hecke_not_gs_basis_four` shows the
hypothesis is unsatisfiable at `n = 4` for `heckeRewritingSystem` as it stands;
it becomes usable once the Bokut–Shiao completion is added."*

Unsatisfiable is the operative word — those two theorems are **vacuous** as they
stand, because `hecke_is_gs_basis_false` refutes the very hypothesis they take.
They are not wrong; they are unusable, and deliberately so, pending this.

Against the completed system the hypothesis is now discharged, so the same two
statements hold outright.

**Since 2026-11-20 they depend on `[propext, Classical.choice, Quot.sound]`
alone**, like the criterion. Until then they inherited two library axioms
through `normal_form_unique`:

* ~~`UGB.GrobnerShirshov.local_confluence`~~ — false as stated (it asked for a
  structurally equal common reduct; `LocalConfluenceSupportRefutation`), and
  replaced by a theorem up to `CoeffEq` from the Diamond Lemma proved in
  `DiamondLemma.lean` (bean qou-lc7q);
* ~~`UGB.GrobnerShirshov.reduction_well_founded`~~ — Bergman 1978 §2 Thm 1.1,
  termination, proved in `Basic.lean` (bean qou-2q7r).

So the completed Hecke system has unique normal forms at every `n`, up to
`CoeffEq` (the `support` field of an `AlgElement` is not determined), with no
assumption.
-/

/-- **Every rule of the completed Hecke system has a unit leading
coefficient** (`±1`). This is the hypothesis `local_confluence` carries since
2026-11-15. -/
theorem heckeCompleted_rules_lc_isUnit (hn : 0 < n) (hp : HeckeParams) :
    ∀ r ∈ (heckeCompletedRewritingSystem n hn hp).rules,
      IsUnit (r.lc (heckeOrder n)) := by
  intro r hr
  rcases mem_heckeCompletedRewritingSystem_rules hn hp hr with
    ⟨i, rfl⟩ | ⟨i, j, hij, rfl⟩ | ⟨i, j, hij, rfl⟩ | ⟨i', i, j, hi, hj, rfl⟩
  · rw [heckeRelation_lc]; exact isUnit_one
  · rw [DegenerateYbBs.yangBaxter_lc hij.symm]; exact isUnit_one.neg
  · rw [farCommRelation_lc i j (by omega)]; exact isUnit_one
  · rw [bokutShiaoRelation_lc hi hj]; exact isUnit_one

/-- **Normal forms in the completed Hecke system are unique**, up to `CoeffEq`
(coefficientwise; the `support` field is not determined) — with no hypothesis.
Restated from `nf₁ = nf₂` on 2026-11-20, bean `qou-lc7q`. -/
theorem heckeCompleted_normalForm_unique (hn : 0 < n) (hp : HeckeParams)
    (f nf₁ nf₂ : AlgElement (HeckeGen n) ℝ)
    (hred₁ : ReducesToNF (heckeOrder n)
      (heckeCompletedRewritingSystem n hn hp) f nf₁)
    (hred₂ : ReducesToNF (heckeOrder n)
      (heckeCompletedRewritingSystem n hn hp) f nf₂) :
    AlgElement.CoeffEq nf₁ nf₂ :=
  normal_form_unique (heckeOrder n) (heckeCompletedRewritingSystem n hn hp)
    (heckeCompleted_isGrobnerShirshovBasis hn hp)
    (noQuasiZerosFree_of_generator ⟨0, hn⟩) (heckeCompleted_rules_lc_isUnit hn hp)
    f nf₁ nf₂ hred₁ hred₂

/-- **Threading cost is well-defined** — with no hypothesis. -/
theorem heckeCompleted_threading_cost_unique (hp : HeckeParams) (hadron : List ℤ)
    (nf₁ nf₂ : AlgElement (HeckeGen (n + 1)) ℝ)
    (h₁ : ReducesToNF (heckeOrder (n + 1))
      (heckeCompletedRewritingSystem (n + 1) (Nat.succ_pos n) hp)
      (augmentedBraidElement hp hadron) nf₁)
    (h₂ : ReducesToNF (heckeOrder (n + 1))
      (heckeCompletedRewritingSystem (n + 1) (Nat.succ_pos n) hp)
      (augmentedBraidElement hp hadron) nf₂) :
    AlgElement.CoeffEq nf₁ nf₂ :=
  heckeCompleted_normalForm_unique (Nat.succ_pos n) hp _ nf₁ nf₂ h₁ h₂

end QOU.GrobnerShirshov.Hecke
