import BraidKnotOctonion.TwInverseBruhat
import HeckeTemperleyLieb.BruhatSubword

/-!
# Mathas' Theorem 1.11 in support form, and the permutation core of Corollary 3.8

Bean `qou-4lft` (root-of-unity regime via cellular bases), on the Murphy-basis route of bean
`qou-phir`. The chain is recorded in
[`docs/audits/2026-09-06-tabloid-dominance-vs-the-column-word-measure.md`](../../../../../docs/audits/2026-09-06-tabloid-dominance-vs-the-column-word-measure.md):
Lemma 3.14 (spanning) needs Lemma 3.12's algebra half and **Corollary 3.8**. This file
supplies the part of 3.8 that is about the Hecke algebra alone, before `x_λ` enters.

## The support statement

Mathas' proof of 3.8 opens with Theorem 1.11:

> there exist `r_x ∈ R` such that `T_{d(r)} T_w = Σ r_x T_x`, where the sum is over elements
> `x ∈ S_n` which have a reduced expression which is a **subexpression** of `d(r)w`.

`spanSub ω` below is `span {T_x : x = π ω' for a sublist ω' ⊆ ω}`, and the statement proved is

    T_a · T_b  ∈  spanSub (ρ_b ++ ρ_a)                       (`Tw_mul_Tw_mem_spanSub`)

for the chosen reduced words `ρ_a`, `ρ_b`, with **no length hypothesis**. The order of the
concatenation is the flipped handedness of `TwMul.Tw_mul_Tw` (`T_v · T_w = T_{w v}`): the
right factor's word comes first.

The proof is one step iterated. `σ_i · T_x` is supported on `{x, x·s_i}` in both branches of
`σ_mul_Tw`, and if `x = π ω'` with `ω' ⊆ ω` then `x = π ω'` and `x·s_i = π (ω' ++ [i])` are
both subword products of `ω ++ [i]`. Unlike `TwInverseBruhat.σ_mul_mem_spanBruhatLe` this
needs **no** length hypothesis and no Bruhat lemma: it tracks subwords of an arbitrary word,
not an interval below a reduced one.

## The permutation core of 3.8

The rest of Mathas' proof:

> By assumption `d(r)` is a proper subexpression of `d(g)` and `ℓ(d(g)w) = ℓ(d(g)) + ℓ(w)`;
> so `d(r)w` is a proper subexpression of `d(t) = d(g)w`.

`subProd_lt_of_bruhatLe_ne` is that sentence in this corpus's handedness: if `a ≤ g` in the
Bruhat order, `a ≠ g`, and `ℓ(b g) = ℓ(b) + ℓ(g)`, then every subword product `x` of
`ρ_b ++ ρ_a` satisfies `x ≤ b g` **and** `ℓ(x) < ℓ(b g)` — strictly below. The subword
property (`BruhatSubword.subword_property`) is what moves the subword of `ρ_a` into a
subword of a reduced word for `g`. `Tw_mul_Tw_mem_spanStrictBelow` packages the two.

## Scope

This is the Hecke-algebra half of Corollary 3.8. Still to do for 3.8 itself: multiply on the
left by `x_λ`, reduce each `x_λ T_x` to `x_λ T_{d(s)}` by Corollary 3.4
(`CompositionCosetReduce.xComp_mul_Tw_reduce`), and read `d(s) < d(t)` as `s ▷ t` by
Proposition 3.7 (`DominanceIsBruhat.dominance_iff_bruhatLe`). That needs a bridge between the
tableau-side Young subgroup (`HeckeMurphyYoung.youngSubgroup … (refTab μ)`) and the
composition-side one (`CompositionYoung.youngOfComp`), which the corpus does not have yet.

Everything here is over an arbitrary commutative ring `K` and an arbitrary `q`: no
invertibility, no genericity, so it holds at roots of unity, which is where bean `qou-4lft`
needs it.

-- Ref: [mathas1999] Mathas (1999), Theorem 1.11 and Corollary 3.8, pp. 6, 31
-/

namespace QOU.BraidKnot.HeckeCellularSubwordSupport

open QOU.Hecke.TwBasis QOU.Hecke.IwahoriHecke QOU.Hecke.SymmetricCoxeter Equiv
open QOU.BraidKnot.HeckeMurphy
open QOU.Machinery.CoxeterBruhat

variable (K : Type*) [CommRing K] (q : K) {n : ℕ}

/-! ## 1. Subword products and their span -/

/-- `x` is the product of some subword of `ω`. -/
def SubProd (ω : List (Fin n)) (x : Perm (Fin (n + 1))) : Prop :=
  ∃ ω' : List (Fin n), ω'.Sublist ω ∧ (permCoxeterSystem n).wordProd ω' = x

theorem subProd_self (ω : List (Fin n)) :
    SubProd ω ((permCoxeterSystem n).wordProd ω) :=
  ⟨ω, List.Sublist.refl ω, rfl⟩

theorem SubProd.append_right {ω : List (Fin n)} {x : Perm (Fin (n + 1))}
    (h : SubProd ω x) (ρ : List (Fin n)) : SubProd (ω ++ ρ) x := by
  obtain ⟨ω', hsub, rfl⟩ := h
  exact ⟨ω', hsub.trans (List.sublist_append_left ω ρ), rfl⟩

theorem SubProd.mul_sw {ω : List (Fin n)} {x : Perm (Fin (n + 1))}
    (h : SubProd ω x) (i : Fin n) : SubProd (ω ++ [i]) (x * sw i) := by
  obtain ⟨ω', hsub, rfl⟩ := h
  refine ⟨ω' ++ [i], hsub.append (List.Sublist.refl [i]), ?_⟩
  rw [(permCoxeterSystem n).wordProd_append, (permCoxeterSystem n).wordProd_singleton,
    simple_eq_sw]

/-- **`span {T_x : x a subword product of ω}`.** -/
noncomputable def spanSub (ω : List (Fin n)) :
    Submodule K (QOU.Hecke.IwahoriHecke K q n) :=
  Submodule.span K {y | ∃ x : Perm (Fin (n + 1)), SubProd ω x ∧ y = Tw K q n x}

theorem Tw_mem_spanSub {ω : List (Fin n)} {x : Perm (Fin (n + 1))} (h : SubProd ω x) :
    Tw K q n x ∈ spanSub K q ω :=
  Submodule.subset_span ⟨x, h, rfl⟩

/-! ## 2. The one step, and its iterate -/

/-- **One generator.** `σ_i · spanSub ω ⊆ spanSub (ω ++ [i])`, with no hypothesis at all. -/
theorem σ_mul_mem_spanSub {ω : List (Fin n)} {y : QOU.Hecke.IwahoriHecke K q n} (i : Fin n)
    (hy : y ∈ spanSub K q ω) : σ K q n i * y ∈ spanSub K q (ω ++ [i]) := by
  induction hy using Submodule.span_induction with
  | mem z hz =>
      obtain ⟨x, hx, rfl⟩ := hz
      have hstay : Tw K q n x ∈ spanSub K q (ω ++ [i]) :=
        Tw_mem_spanSub K q (hx.append_right [i])
      have hmove : Tw K q n (x * sw i) ∈ spanSub K q (ω ++ [i]) :=
        Tw_mem_spanSub K q (hx.mul_sw i)
      rw [σ_mul_Tw]
      split_ifs
      · exact hmove
      · exact add_mem (Submodule.smul_mem _ _ hstay) (Submodule.smul_mem _ _ hmove)
  | zero => rw [mul_zero]; exact Submodule.zero_mem _
  | add a b _ _ ha hb => rw [mul_add]; exact add_mem ha hb
  | smul c a _ ha => rw [mul_smul_comm]; exact Submodule.smul_mem _ _ ha

/-- **A whole word, applied on the left** the way `TwOf` applies it. -/
theorem foldl_mem_spanSub (ρ : List (Fin n)) {ω : List (Fin n)}
    {y : QOU.Hecke.IwahoriHecke K q n} (hy : y ∈ spanSub K q ω) :
    ρ.foldl (fun h i => σ K q n i * h) y ∈ spanSub K q (ω ++ ρ) := by
  induction ρ generalizing ω y with
  | nil => simpa using hy
  | cons i ρ ih =>
      rw [List.foldl_cons]
      have := ih (σ_mul_mem_spanSub K q i hy)
      simpa [List.append_assoc] using this

/-- Right multiplication commutes with the left-acting fold. -/
theorem foldl_mul (ρ : List (Fin n)) (h y : QOU.Hecke.IwahoriHecke K q n) :
    ρ.foldl (fun a i => σ K q n i * a) h * y
      = ρ.foldl (fun a i => σ K q n i * a) (h * y) := by
  induction ρ generalizing h with
  | nil => rfl
  | cons i ρ ih => rw [List.foldl_cons, List.foldl_cons, ih, mul_assoc]

/-- **Mathas' Theorem 1.11, support form.** `T_a · T_b` is a combination of `T_x` with `x` a
subword product of `ρ_b ++ ρ_a` — the right factor's word first, per `Tw_mul_Tw`'s handedness.
No length hypothesis: when the lengths do not add, the down branches of `σ_mul_Tw` are what
produce the extra terms, and they are subword products too. -/
theorem Tw_mul_Tw_mem_spanSub (a b : Perm (Fin (n + 1))) :
    Tw K q n a * Tw K q n b ∈ spanSub K q (reducedWord n b ++ reducedWord n a) := by
  have hb : Tw K q n b ∈ spanSub K q (reducedWord n b) := by
    have := Tw_mem_spanSub K q (subProd_self (reducedWord n b))
    rwa [wordProd_reducedWord] at this
  have h := foldl_mem_spanSub K q (reducedWord n a) hb
  rw [← one_mul (Tw K q n b), ← foldl_mul] at h
  simpa [Tw, TwOf] using h

/-! ## 3. The permutation core of Corollary 3.8 -/

/-- The chosen reduced word has the length of its product. -/
theorem length_reducedWord (w : Perm (Fin (n + 1))) :
    (reducedWord n w).length = (permCoxeterSystem n).length w := by
  have h := reducedWord_isReduced n w
  rw [CoxeterSystem.IsReduced, wordProd_reducedWord] at h
  exact h.symm

/-- **Strictly below `w` in the Bruhat order.** -/
def StrictBelow (w x : Perm (Fin (n + 1))) : Prop :=
  BruhatLe (permCoxeterSystem n) x w ∧
    (permCoxeterSystem n).length x < (permCoxeterSystem n).length w

/-- **"`d(r)w` is a proper subexpression of `d(g)w`."** If `a ≤ g`, `a ≠ g`, and
`ℓ(b g) = ℓ(b) + ℓ(g)`, every subword product of `ρ_b ++ ρ_a` lies strictly below `b g`. -/
theorem subProd_lt_of_bruhatLe_ne {a g b : Perm (Fin (n + 1))}
    (hag : BruhatLe (permCoxeterSystem n) a g) (hne : a ≠ g)
    (hlen : (permCoxeterSystem n).length (b * g)
        = (permCoxeterSystem n).length b + (permCoxeterSystem n).length g)
    {x : Perm (Fin (n + 1))} (hx : SubProd (reducedWord n b ++ reducedWord n a) x) :
    StrictBelow (b * g) x := by
  obtain ⟨ω', hsub, rfl⟩ := hx
  obtain ⟨β', ρ', rfl, hβ, hρ⟩ := List.sublist_append_iff.mp hsub
  -- `π ρ' ≤ a ≤ g`
  have hρa : BruhatLe (permCoxeterSystem n) ((permCoxeterSystem n).wordProd ρ') a :=
    ⟨reducedWord n a, ρ', reducedWord_isReduced n a, wordProd_reducedWord n a, hρ, rfl⟩
  have hρg : BruhatLe (permCoxeterSystem n) ((permCoxeterSystem n).wordProd ρ') g :=
    QOU.IwahoriHecke.BruhatSubword.bruhatLe_trans (permCoxeterSystem n) hρa hag
  -- move `ρ'` into a subword of the chosen reduced word for `g`
  obtain ⟨γ', hγ, hγπ⟩ := QOU.IwahoriHecke.BruhatSubword.subword_property (permCoxeterSystem n) hρg
    (reducedWord_isReduced n g) (wordProd_reducedWord n g)
  -- `ρ_b ++ ρ_g` is a reduced word for `b g`
  have hbred := length_reducedWord (n := n) b
  have hgred := length_reducedWord (n := n) g
  have hred : (permCoxeterSystem n).IsReduced (reducedWord n b ++ reducedWord n g) := by
    show (permCoxeterSystem n).length ((permCoxeterSystem n).wordProd (reducedWord n b ++ reducedWord n g))
      = (reducedWord n b ++ reducedWord n g).length
    rw [(permCoxeterSystem n).wordProd_append, wordProd_reducedWord, wordProd_reducedWord, hlen,
      List.length_append]
    omega
  have hprod : (permCoxeterSystem n).wordProd (reducedWord n b ++ reducedWord n g) = b * g := by
    rw [(permCoxeterSystem n).wordProd_append, wordProd_reducedWord, wordProd_reducedWord]
  refine ⟨⟨reducedWord n b ++ reducedWord n g, β' ++ γ', hred, hprod, hβ.append hγ, ?_⟩, ?_⟩
  · rw [(permCoxeterSystem n).wordProd_append, (permCoxeterSystem n).wordProd_append, hγπ]
  · -- `ℓ(π ρ') ≤ ℓ(a) < ℓ(g)`, and `ℓ(π β') ≤ |β'| ≤ ℓ(b)`
    have hlt : (permCoxeterSystem n).length a < (permCoxeterSystem n).length g := by
      by_contra hge
      exact hne (QOU.Machinery.CoxeterBruhatOrder.eq_of_bruhatLe_of_length_le (permCoxeterSystem n) hag
        (by omega))
    have h1 : (permCoxeterSystem n).length ((permCoxeterSystem n).wordProd ρ') ≤ (permCoxeterSystem n).length a := length_le_of_bruhatLe (permCoxeterSystem n) hρa
    have h2 : (permCoxeterSystem n).length ((permCoxeterSystem n).wordProd β') ≤ β'.length := (permCoxeterSystem n).length_wordProd_le β'
    have h3 : β'.length ≤ (reducedWord n b).length := hβ.length_le
    have h4 : (reducedWord n b).length = (permCoxeterSystem n).length b := hbred
    have h5 := (permCoxeterSystem n).length_mul_le ((permCoxeterSystem n).wordProd β') ((permCoxeterSystem n).wordProd ρ')
    rw [(permCoxeterSystem n).wordProd_append, hlen]
    omega

/-- **`span {T_x : x strictly below w}`.** -/
noncomputable def spanStrictBelow (w : Perm (Fin (n + 1))) :
    Submodule K (QOU.Hecke.IwahoriHecke K q n) :=
  Submodule.span K {y | ∃ x : Perm (Fin (n + 1)), StrictBelow w x ∧ y = Tw K q n x}

/-- **The Hecke-algebra half of Mathas' Corollary 3.8.** If `a < g` in the Bruhat order and
`ℓ(b g) = ℓ(b) + ℓ(g)`, then `T_a · T_b` is a combination of `T_x` with `x` strictly below
`b g` — which is `T_g · T_b = T_{b g}`'s own index (`Tw_mul_Tw`). So replacing `g` by anything
strictly Bruhat-below it moves the whole product strictly down. -/
theorem Tw_mul_Tw_mem_spanStrictBelow {a g b : Perm (Fin (n + 1))}
    (hag : BruhatLe (permCoxeterSystem n) a g) (hne : a ≠ g)
    (hlen : (permCoxeterSystem n).length (b * g)
        = (permCoxeterSystem n).length b + (permCoxeterSystem n).length g) :
    Tw K q n a * Tw K q n b ∈ spanStrictBelow K q (b * g) := by
  have h := Tw_mul_Tw_mem_spanSub K q a b
  refine (Submodule.span_le.mpr ?_) h
  rintro y ⟨x, hx, rfl⟩
  exact Submodule.subset_span ⟨x, subProd_lt_of_bruhatLe_ne hag hne hlen hx, rfl⟩

end QOU.BraidKnot.HeckeCellularSubwordSupport
