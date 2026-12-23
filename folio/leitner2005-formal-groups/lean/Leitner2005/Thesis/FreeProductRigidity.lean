import Leitner2005.Thesis.BiderivationRigidity
import QOU.LiftingDescent.PBWFilteredData

/-!
# A strongly filtered bracket on a free product vanishes

Let `T = ∐ Aᵢ` be the free product of commutative algebras over a commutative ring `R`. Each `Aᵢ`
has a basis that contains `1`, with positive weights on the other basis elements, and products are
filtered by weight. Theorem 3.7 of [leitner2006] takes a Poisson structure `π` on `T`, a
bi-derivation, that is strongly filtered: `π(T(m), T(n)) ⊆ T(m + n - 1)`.

`eq_zero_of_stronglyFiltered`: then `π = 0`, if two of the `Aᵢ` are non-trivial and one of them has
basis elements of two different weights.

Proof. A bi-derivation satisfies `[a, c] u π(b, d) = π(a, c) u [b, d]`
(`BiderivationRigidity.commutator_mul_mul_bracket`). The words whose neighbouring letters lie in
different factors are a basis of `T` (`exists_altBasis`), and the heaviest words that occur in a
product are read off from the runs of the word (`repr_ofW`). For `z = π(a, c)`, lighter than `a c`,
and `u` that starts with a letter `s` of the factor of `a`, heavier than `a`, the coefficient of
`a c u w` in `[a, c] u z` is that of `w` in `z`, for a heaviest word `w` of `z`, and in
`z u [a, c]` it is `0`. So `z = 0`. Then `[a, c] u π(f, g) = 0` for all `u`, `f`, `g`, and the same
comparison gives `π(f, g) = 0`.

-- Ref: [leitner2006] F. Leitner, arXiv:math/0602138, §1, Thm. 3.7.
-/

namespace Leitner2005.Thesis.FreeProductRigidity

open UGB.GrobnerShirshov QOU.GrobnerShirshov UGB.GrobnerShirshov.Diamond
  QOU.GrobnerShirshov.Diamond QOU.GrobnerShirshov.Quadratic QOU.GrobnerShirshov.BlockSplay
  FormalGroups

noncomputable section

universe u v w

section Core

variable {G : Type u} [DecidableEq G] {k : Type v} [CommRing k]
  {ord : AdmissibleOrder G} {ι : Type w} [LinearOrder ι]
  (F : FilteredData G k ord ι)

/-- A word is alternating if neighbouring letters lie in different blocks. -/
def Alt (w : List G) : Prop := w.IsChain fun a b => F.blk a ≠ F.blk b

/-- Blocks and weights of the letters of a word. -/
def prof (w : List G) : List (ι × ℕ) := w.map fun g => (F.blk g, F.wt g)

/-- Put a letter in front, adding weights if the block agrees with the first one. -/
def push (g : G) : List (ι × ℕ) → List (ι × ℕ)
  | [] => [(F.blk g, F.wt g)]
  | (j, n) :: r => if j = F.blk g then (j, F.wt g + n) :: r else (F.blk g, F.wt g) :: (j, n) :: r

/-- Blocks and total weights of the runs of a word. -/
def mrg (w : List G) : List (ι × ℕ) := w.foldr (push F) []

@[simp] lemma mrg_nil : mrg F [] = [] := rfl
@[simp] lemma mrg_cons (g : G) (w : List G) : mrg F (g :: w) = push F g (mrg F w) := rfl

lemma push_same {g : G} {j : ι} {n : ℕ} {r : List (ι × ℕ)} (h : j = F.blk g) :
    push F g ((j, n) :: r) = (j, F.wt g + n) :: r := if_pos h

lemma push_ne {g : G} {j : ι} {n : ℕ} {r : List (ι × ℕ)} (h : j ≠ F.blk g) :
    push F g ((j, n) :: r) = (F.blk g, F.wt g) :: (j, n) :: r := if_neg h

lemma exists_mrg_cons (g : G) (w : List G) :
    ∃ n r, mrg F (g :: w) = (F.blk g, n) :: r ∧ F.wt g ≤ n := by
  rw [mrg_cons]
  rcases h : mrg F w with _ | ⟨⟨j, n⟩, r⟩
  · exact ⟨_, _, rfl, le_rfl⟩
  · by_cases hj : j = F.blk g
    · exact ⟨_, _, by rw [push_same F hj, hj], Nat.le_add_right _ _⟩
    · exact ⟨_, _, push_ne F hj, le_rfl⟩

lemma mrg_cons_of_ne {g h : G} {w : List G} (hne : F.blk g ≠ F.blk h) :
    mrg F (g :: h :: w) = (F.blk g, F.wt g) :: mrg F (h :: w) := by
  obtain ⟨n, r, e, -⟩ := exists_mrg_cons F h w
  rw [mrg_cons, e, push_ne F (Ne.symm hne)]

lemma mrg_of_alt : ∀ {w : List G}, Alt F w → mrg F w = prof F w
  | [], _ => rfl
  | [_], _ => rfl
  | g :: h :: w, H => by
    have H' := List.isChain_cons_cons.1 H
    rw [mrg_cons_of_ne F H'.1, mrg_of_alt (w := h :: w) H'.2]; rfl

lemma push_push {a b d : G} (hab : F.blk a = F.blk b) (hd : F.blk d = F.blk a)
    (hw : F.wt d = F.wt a + F.wt b) (m : List (ι × ℕ)) :
    push F a (push F b m) = push F d m := by
  rcases m with _ | ⟨⟨j, n⟩, r⟩
  · change push F a ((F.blk b, F.wt b) :: []) = _
    rw [push_same F hab.symm, ← hab, ← hd, ← hw]; rfl
  · by_cases hj : j = F.blk b
    · rw [push_same F hj, push_same F (hj.trans hab.symm), push_same F (by rw [hj, hd, hab]), hw,
        add_assoc]
    · rw [push_ne F hj, push_same F hab.symm, push_ne F (by rwa [hd, hab]), ← hab, ← hd, ← hw]

lemma mrg_merge {a b d : G} (hab : F.blk a = F.blk b) (hd : F.blk d = F.blk a)
    (hw : F.wt d = F.wt a + F.wt b) (x y : List G) :
    mrg F (x ++ [a, b] ++ y) = mrg F (x ++ [d] ++ y) := by
  simp only [mrg, List.append_assoc, List.foldr_append, List.foldr_cons, List.foldr_nil]
  rw [push_push F hab hd hw]

/-! ### The top part of a word -/

variable {T : Type*} [Ring T] [Algebra k T] (q : MA G k →ₐ[k] T)

/-- Span of the alternating words of weight below `n`, or of weight `n` and profile `m`. -/
def topSpan (n : ℕ) (m : List (ι × ℕ)) : Submodule k T :=
  Submodule.span k {x | ∃ v, Alt F v ∧
    (wsum F.wt v < n ∨ (wsum F.wt v = n ∧ prof F v = m)) ∧ x = q (ofW v)}

lemma topSpan_mono {n n' : ℕ} {m m' : List (ι × ℕ)} (h : n < n') :
    topSpan F q n m ≤ topSpan F q n' m' :=
  Submodule.span_mono fun _ ⟨v, hv, hw, e⟩ => ⟨v, hv, Or.inl (by omega), e⟩

variable (hpos : ∀ g, 0 < F.wt g)
  (hμ : ∀ a b, F.blk a = F.blk b → q (F.μ a b) = q (ofW [a]) * q (ofW [b]))

include hpos hμ in
/-- Every word is a combination of alternating words that are lighter or have the same runs. -/
theorem ofW_mem_topSpan : ∀ (N : ℕ) (w : List G), w.length ≤ N →
    q (ofW w) ∈ topSpan F q (wsum F.wt w) (mrg F w) := by
  intro N
  induction N with
  | zero =>
    intro w hw
    obtain rfl := List.eq_nil_of_length_eq_zero (Nat.le_zero.1 hw)
    exact Submodule.subset_span ⟨[], List.isChain_nil, Or.inr ⟨rfl, rfl⟩, rfl⟩
  | succ N ih =>
    intro w hw
    by_cases h : Alt F w
    · exact Submodule.subset_span ⟨w, h, Or.inr ⟨rfl, (mrg_of_alt F h).symm⟩, rfl⟩
    · have h' : ¬ ∀ a b, F.blk a = F.blk b → ¬ [a, b] <:+: w := fun H =>
        h ((not_pair_infix_iff_chain (fun a b => F.blk a = F.blk b) w).1 H)
      push_neg at h'
      obtain ⟨a, b, hab, x, y, rfl⟩ := h'
      have e : q (ofW (x ++ [a, b] ++ y)) = q (ofW x * F.μ a b * ofW y) := by
        rw [ofW_append, ofW_append, map_mul, map_mul, map_mul, map_mul, hμ a b hab,
          ← map_mul q (ofW [a]), ← ofW_append]; rfl
      rw [e, ma_eq_sum (F.μ a b), Finset.mul_sum, Finset.sum_mul, map_sum]
      refine Submodule.sum_mem _ fun p hp => ?_
      rw [mul_smul_comm, smul_mul_assoc, map_smul, ← ofW_append, ← ofW_append]
      refine Submodule.smul_mem _ _ ?_
      have ha := hpos a
      simp only [List.length_append, List.length_cons, List.length_nil] at hw
      rcases F.μ_short a b hab p hp with h0 | ⟨d, h1, hd, hle⟩
      · rw [h0]
        refine topSpan_mono F q ?_ (ih _ ?_)
        · simp; omega
        · simp; omega
      · rw [h1]
        have hl : (x ++ [d] ++ y).length ≤ N := by simp; omega
        rcases lt_or_eq_of_le hle with hlt | heq
        · refine topSpan_mono F q ?_ (ih _ hl)
          simp; omega
        · have := ih _ hl
          rw [← mrg_merge F hab hd heq x y] at this
          convert this using 2
          simp; omega

/-! ### Coefficients -/

/-- Alternating words. -/
abbrev AltWord := {w : List G // Alt F w}

variable (B : Module.Basis (AltWord F) k T) (hB : ∀ v, B v = q (ofW v.1))

include hpos hμ hB in
/-- An alternating word `t` that occurs in the expansion of a word `w` is lighter than `w`, or
its letters are the runs of `w`. -/
theorem repr_ofW {w : List G} {t : AltWord F} (h : B.repr (q (ofW w)) t ≠ 0) :
    wsum F.wt t.1 < wsum F.wt w ∨ (wsum F.wt t.1 = wsum F.wt w ∧ prof F t.1 = mrg F w) := by
  by_contra H
  refine h ?_
  have hle : topSpan F q (wsum F.wt w) (mrg F w) ≤
      LinearMap.ker ((Finsupp.lapply t).comp B.repr.toLinearMap) := by
    refine Submodule.span_le.2 ?_
    rintro _ ⟨v, hv, hw, rfl⟩
    change B.repr (q (ofW v)) t = 0
    rw [← hB ⟨v, hv⟩, B.repr_self, Finsupp.single_apply, if_neg]
    rintro rfl
    exact H hw
  exact hle (ofW_mem_topSpan F q hpos hμ _ w le_rfl)

/-- A bound on the weights of an element of `T`. -/
def WtBound (n : ℕ) (y : T) : Prop := ∀ v, B.repr y v ≠ 0 → wsum F.wt v.1 < n

lemma exists_top {y : T} (hy : y ≠ 0) :
    ∃ w, B.repr y w ≠ 0 ∧ ∀ v, B.repr y v ≠ 0 → wsum F.wt v.1 ≤ wsum F.wt w.1 := by
  have hne : (B.repr y).support.Nonempty :=
    Finsupp.support_nonempty_iff.2 fun h => hy (B.repr.map_eq_zero_iff.1 h)
  obtain ⟨w, hw, hm⟩ := (B.repr y).support.exists_max_image (fun v => wsum F.wt v.1) hne
  exact ⟨w, Finsupp.mem_support_iff.1 hw, fun v hv => hm v (Finsupp.mem_support_iff.2 hv)⟩

include hB in
/-- The coefficient of `t` in `q(x) y`. -/
lemma repr_mul_left (x : List G) (y : T) (t : AltWord F) :
    B.repr (q (ofW x) * y) t =
      (B.repr y).sum fun v c => c * B.repr (q (ofW (x ++ v.1))) t := by
  conv_lhs => rw [← B.linearCombination_repr y, Finsupp.linearCombination_apply, Finsupp.sum,
    Finset.mul_sum, map_sum, Finsupp.finset_sum_apply]
  refine Finset.sum_congr rfl fun v _ => ?_
  rw [hB, mul_smul_comm, ← map_mul, ← ofW_append, map_smul, Finsupp.smul_apply, smul_eq_mul]

include hB in
/-- The coefficient of `t` in `y q(x)`. -/
lemma repr_mul_right (x : List G) (y : T) (t : AltWord F) :
    B.repr (y * q (ofW x)) t =
      (B.repr y).sum fun v c => c * B.repr (q (ofW (v.1 ++ x))) t := by
  conv_lhs => rw [← B.linearCombination_repr y, Finsupp.linearCombination_apply, Finsupp.sum,
    Finset.sum_mul, map_sum, Finsupp.finset_sum_apply]
  refine Finset.sum_congr rfl fun v _ => ?_
  rw [hB, smul_mul_assoc, ← map_mul, ← ofW_append, map_smul, Finsupp.smul_apply, smul_eq_mul]

include hpos in
/-- If the alternating word `x h w` is the list of runs of `x h v`, with `v` alternating, then
`v = w` in the sense that `x h v` is alternating. -/
lemma alt_of_mrg {h : G} {v w : List G} (hv : Alt F v) : ∀ x : List G, Alt F (x ++ [h]) →
    prof F (x ++ h :: w) = mrg F (x ++ h :: v) → Alt F (x ++ h :: v)
  | [], _, e => by
    rcases v with _ | ⟨g, r⟩
    · exact List.isChain_singleton _
    · refine List.isChain_cons_cons.2 ⟨fun hg => ?_, hv⟩
      change _ = push F h (mrg F (g :: r)) at e
      rw [mrg_of_alt F hv] at e
      change _ = push F h ((F.blk g, F.wt g) :: prof F r) at e
      rw [push_same F hg.symm] at e
      have := congrArg (fun l => (l.head?.map Prod.snd)) e
      simp [prof] at this
      have := hpos g
      omega
  | [a], hx, e => by
    have hx' := List.isChain_cons_cons.1 hx
    refine (show Alt F (a :: h :: v) from List.isChain_cons_cons.2 ⟨hx'.1, alt_of_mrg hv [] (List.isChain_singleton _) (w := w) ?_⟩)
    change _ = mrg F (a :: h :: v) at e
    rw [mrg_cons_of_ne F hx'.1] at e
    exact (List.cons.inj e).2
  | a :: b :: x, hx, e => by
    have hx' := List.isChain_cons_cons.1 hx
    refine (show Alt F (a :: b :: (x ++ h :: v)) from List.isChain_cons_cons.2 ⟨hx'.1, alt_of_mrg hv (b :: x) hx'.2 (w := w) ?_⟩)
    change _ = mrg F (a :: b :: (x ++ h :: v)) at e
    rw [mrg_cons_of_ne F hx'.1] at e
    exact (List.cons.inj e).2

include hpos hμ hB in
/-- **Left multiplication by `(a c − c a) x h` is injective.** More precisely, if `w` is a
heaviest word of `y` and `a c x h w` is alternating, then its coefficient in
`(a c − c a) x h y` is the coefficient of `w` in `y`. -/
theorem repr_commutator_mul {a c h : G} (hac : F.blk a ≠ F.blk c) {y : T} {w : AltWord F}
    (hw : ∀ v, B.repr y v ≠ 0 → wsum F.wt v.1 ≤ wsum F.wt w.1) (x : List G)
    (ht : Alt F (a :: c :: x ++ h :: w.1)) :
    B.repr ((q (ofW [a]) * q (ofW [c]) - q (ofW [c]) * q (ofW [a])) * q (ofW (x ++ [h])) * y)
      ⟨_, ht⟩ = B.repr y w := by
  have e1 : (q (ofW [a]) * q (ofW [c]) - q (ofW [c]) * q (ofW [a])) * q (ofW (x ++ [h])) * y =
      q (ofW (a :: c :: x ++ [h])) * y - q (ofW (c :: a :: x ++ [h])) * y := by
    rw [sub_mul, sub_mul]
    simp only [← map_mul, ← ofW_append]; rfl
  have hpre : Alt F (a :: c :: x ++ [h]) := by
    have : a :: c :: x ++ h :: w.1 = (a :: c :: x ++ [h]) ++ w.1 := by simp
    unfold Alt at ht ⊢
    rw [this] at ht
    exact ht.left_of_append
  rw [e1, map_sub, Finsupp.sub_apply, repr_mul_left F q B hB, repr_mul_left F q B hB]
  have h2 : ((B.repr y).sum fun v z => z * B.repr (q (ofW (c :: a :: x ++ [h] ++ v.1)))
      ⟨_, ht⟩) = 0 := by
    refine Finset.sum_eq_zero fun v hv => mul_eq_zero_of_right _ (by_contra fun hne => ?_)
    have hle := hw v (Finsupp.mem_support_iff.1 hv)
    rcases repr_ofW F q hpos hμ B hB hne with hlt | ⟨-, e⟩
    · simp at hlt; omega
    · obtain ⟨n, r, e', -⟩ := exists_mrg_cons F c (a :: x ++ [h] ++ v.1)
      rw [show c :: a :: x ++ [h] ++ v.1 = c :: (a :: x ++ [h] ++ v.1) from rfl, e'] at e
      exact hac (congrArg Prod.fst (List.cons.inj e).1)
  have h1 : ((B.repr y).sum fun v z => z * B.repr (q (ofW (a :: c :: x ++ [h] ++ v.1)))
      ⟨_, ht⟩) = B.repr y w := by
    rw [Finsupp.sum, Finset.sum_eq_single w]
    · have : a :: c :: x ++ [h] ++ w.1 = a :: c :: x ++ h :: w.1 := by simp
      rw [this, ← hB ⟨_, ht⟩, B.repr_self, Finsupp.single_eq_same, mul_one]
    · intro v hv hvw
      refine mul_eq_zero_of_right _ (by_contra fun hne => ?_)
      have hle := hw v (Finsupp.mem_support_iff.1 hv)
      have hl : a :: c :: x ++ [h] ++ v.1 = (a :: c :: x) ++ h :: v.1 := by simp
      rw [hl] at hne
      rcases repr_ofW F q hpos hμ B hB hne with hlt | ⟨-, e⟩
      · simp at hlt; omega
      · have hA := alt_of_mrg F hpos v.2 _ hpre e
        rw [← hB ⟨_, hA⟩, B.repr_self, Finsupp.single_apply, if_neg] at hne
        · exact hne rfl
        · intro he
          have := congrArg Subtype.val he
          simp only [List.append_cancel_left_eq, List.cons.injEq, true_and] at this
          exact hvw (Subtype.ext this)
    · intro h0
      rw [Finsupp.notMem_support_iff.1 h0, zero_mul]
  rw [h1, h2, sub_zero]

/-- A word that starts with a light alternating word followed by a heavy letter of the block of
`a` does not have runs starting with `a`, `c`. -/
lemma mrg_ne {a c s : G} (hac : F.blk a ≠ F.blk c) (hs : F.blk s = F.blk a)
    (hws : F.wt a < F.wt s) {v : List G} (hv : Alt F v) (hvw : wsum F.wt v < F.wt a + F.wt c)
    (r : List G) (m : List (ι × ℕ)) :
    mrg F (v ++ s :: r) ≠ (F.blk a, F.wt a) :: (F.blk c, F.wt c) :: m := by
  intro e
  obtain ⟨n, m', e', hn⟩ := exists_mrg_cons F s r
  rcases v with _ | ⟨g, _ | ⟨h, v⟩⟩
  · rw [List.nil_append, e'] at e
    have := congrArg Prod.snd (List.cons.inj e).1
    dsimp only at this
    omega
  · change push F g (mrg F (s :: r)) = _ at e
    rw [e'] at e
    by_cases hg : F.blk s = F.blk g
    · rw [push_same F hg] at e
      have := congrArg Prod.snd (List.cons.inj e).1
      dsimp only at this
      omega
    · rw [push_ne F hg] at e
      exact hg (hs.trans (congrArg Prod.fst (List.cons.inj e).1).symm)
  · have hv' := List.isChain_cons_cons.1 hv
    change mrg F (g :: h :: (v ++ s :: r)) = _ at e
    rw [mrg_cons_of_ne F hv'.1] at e
    have e1 := congrArg Prod.snd (List.cons.inj e).1
    have e2 := (List.cons.inj e).2
    have hh : F.blk h = F.blk c := by
      obtain ⟨n, l, e3, -⟩ := exists_mrg_cons F h (v ++ s :: r)
      rw [e3] at e2
      exact congrArg Prod.fst (List.cons.inj e2).1
    have : F.wt h = F.wt c := by
      rcases v with _ | ⟨h', v⟩
      · change mrg F (h :: s :: r) = _ at e2
        rw [mrg_cons_of_ne F (by rw [hh, hs]; exact Ne.symm hac)] at e2
        exact congrArg Prod.snd (List.cons.inj e2).1
      · change mrg F (h :: h' :: (v ++ s :: r)) = _ at e2
        rw [mrg_cons_of_ne F (List.isChain_cons_cons.1 hv'.2).1] at e2
        exact congrArg Prod.snd (List.cons.inj e2).1
    simp at hvw e1
    omega

include hpos hμ hB in
/-- **The first step.** If `z` is lighter than `a c` and `[a, c] u z = z u [a, c]` for every `u`,
then `z = 0`. Here `a`, `c` are letters of different blocks, and the block of `a` contains a
letter `s` heavier than `a`. -/
theorem eq_zero_of_commutator {a c s : G} (hac : F.blk a ≠ F.blk c) (hs : F.blk s = F.blk a)
    (hws : F.wt a < F.wt s) {z : T}
    (hz : ∀ v, B.repr z v ≠ 0 → wsum F.wt v.1 < F.wt a + F.wt c)
    (h : ∀ u, (q (ofW [a]) * q (ofW [c]) - q (ofW [c]) * q (ofW [a])) * u * z =
      z * u * (q (ofW [a]) * q (ofW [c]) - q (ofW [c]) * q (ofW [a]))) : z = 0 := by
  by_contra hne
  obtain ⟨w, hw0, hw⟩ := exists_top F B hne
  obtain ⟨x, l, ht, hx⟩ : ∃ (x : List G) (l : G), Alt F (a :: c :: x ++ l :: w.1) ∧
      ∃ x', x ++ [l] = s :: x' := by
    have hacs : ∀ r, Alt F (s :: r) → Alt F (a :: c :: s :: r) := fun r hr =>
      List.isChain_cons_cons.2 ⟨hac, List.isChain_cons_cons.2 ⟨by rw [hs]; exact Ne.symm hac, hr⟩⟩
    obtain ⟨w, hwa⟩ := w
    rcases w with _ | ⟨g, r⟩
    · exact ⟨[], s, hacs _ (List.isChain_singleton _), [], rfl⟩
    · by_cases hg : F.blk g = F.blk a
      · refine ⟨[s], c, hacs _ (List.isChain_cons_cons.2 ⟨by rwa [hs], ?_⟩), [c], rfl⟩
        exact List.isChain_cons_cons.2 ⟨by rw [hg]; exact Ne.symm hac, hwa⟩
      · exact ⟨[], s, hacs _ (List.isChain_cons_cons.2 ⟨by rw [hs]; exact Ne.symm hg, hwa⟩),
          [], rfl⟩
  obtain ⟨x', hx⟩ := hx
  have h1 := repr_commutator_mul F q hpos hμ B hB hac hw x ht
  rw [h] at h1
  have e1 : z * q (ofW (x ++ [l])) *
      (q (ofW [a]) * q (ofW [c]) - q (ofW [c]) * q (ofW [a])) =
      z * q (ofW (x ++ [l] ++ [a, c])) - z * q (ofW (x ++ [l] ++ [c, a])) := by
    rw [mul_assoc, mul_sub, mul_sub]
    simp only [← map_mul, ← ofW_append]; rfl
  have key : ∀ y : List G, wsum F.wt y = F.wt a + F.wt c →
      B.repr (z * q (ofW (x ++ [l] ++ y))) ⟨_, ht⟩ = 0 := by
    intro y hy
    rw [repr_mul_right F q B hB]
    refine Finset.sum_eq_zero fun v hv => mul_eq_zero_of_right _ (by_contra fun hne => ?_)
    have hv0 := Finsupp.mem_support_iff.1 hv
    have hle := hw v hv0
    rcases repr_ofW F q hpos hμ B hB hne with hlt | ⟨-, e⟩
    · simp at hlt; omega
    · have hx2 : v.1 ++ (x ++ [l] ++ y) = v.1 ++ s :: (x' ++ y) := by rw [hx, List.cons_append]
      exact mrg_ne F hac hs hws v.2 (hz v hv0) _ _ ((congrArg (mrg F) hx2).symm.trans e.symm)
  rw [e1, map_sub, Finsupp.sub_apply, key _ (by simp), key _ (by simp [add_comm]), sub_zero] at h1
  exact hw0 h1.symm

include hpos hμ hB in
/-- **The second step.** If `[a, c] u y = 0` for every `u`, then `y = 0`. -/
theorem eq_zero_of_commutator_mul {a c s : G} (hac : F.blk a ≠ F.blk c)
    (hs : F.blk s = F.blk a) {y : T}
    (h : ∀ u, (q (ofW [a]) * q (ofW [c]) - q (ofW [c]) * q (ofW [a])) * u * y = 0) : y = 0 := by
  by_contra hne
  obtain ⟨w, hw0, hw⟩ := exists_top F B hne
  obtain ⟨x, l, ht⟩ : ∃ (x : List G) (l : G), Alt F (a :: c :: x ++ l :: w.1) := by
    have hacs : ∀ r, Alt F (s :: r) → Alt F (a :: c :: s :: r) := fun r hr =>
      List.isChain_cons_cons.2 ⟨hac, List.isChain_cons_cons.2 ⟨by rw [hs]; exact Ne.symm hac, hr⟩⟩
    obtain ⟨w, hwa⟩ := w
    rcases w with _ | ⟨g, r⟩
    · exact ⟨[], s, hacs _ (List.isChain_singleton _)⟩
    · by_cases hg : F.blk g = F.blk a
      · refine ⟨[s], c, hacs _ (List.isChain_cons_cons.2 ⟨by rwa [hs], ?_⟩)⟩
        exact List.isChain_cons_cons.2 ⟨by rw [hg]; exact Ne.symm hac, hwa⟩
      · exact ⟨[], s, hacs _ (List.isChain_cons_cons.2 ⟨by rw [hs]; exact Ne.symm hg, hwa⟩)⟩
  have h1 := repr_commutator_mul F q hpos hμ B hB hac hw x ht
  rw [h, map_zero] at h1
  exact hw0 h1.symm

include hpos hμ hB in
/-- **A strongly filtered bi-derivation vanishes.** It is enough that `π(a, c)` is lighter than
`a c` for one pair of letters of different blocks. -/
theorem bracket_eq_zero (π : PoissonStructure k T) {a c s : G} (hac : F.blk a ≠ F.blk c)
    (hs : F.blk s = F.blk a) (hws : F.wt a < F.wt s)
    (hz : ∀ v, B.repr (π.bracket (q (ofW [a])) (q (ofW [c]))) v ≠ 0 →
      wsum F.wt v.1 < F.wt a + F.wt c) (f g : T) : π.bracket f g = 0 := by
  have h0 := eq_zero_of_commutator F q hpos hμ B hB hac hs hws hz fun u =>
    BiderivationRigidity.commutator_mul_mul_bracket π _ _ _ _ u
  refine eq_zero_of_commutator_mul F q hpos hμ B hB hac hs fun u => ?_
  rw [BiderivationRigidity.commutator_mul_mul_bracket π, h0, zero_mul, zero_mul]

/-! ### The basis of alternating words -/

section Basis

variable [Nontrivial k] [DecidableEq k]

include hμ in
/-- If the kernel of `q` lies in the ideal of the relations inside the blocks, the alternating
words are a basis. -/
theorem exists_altBasis (hker : ∀ X, q X = 0 → InId F.same.sys X)
    (hsurj : Function.Surjective q) :
    ∃ B : Module.Basis (AltWord F) k T, ∀ v, B v = q (ofW v.1) := by
  obtain ⟨B₀, hB₀⟩ : NormalFormBasis ord F.same.sys :=
    F.same.normalFormBasis (F.same.compositionsTrivial_iff.1 F.same_trivial)
  have hK : ctxSpan (sysRels F.same.sys) = LinearMap.ker q.toLinearMap := by
    ext X
    rw [LinearMap.mem_ker, AlgHom.toLinearMap_apply]
    constructor
    · intro h
      induction h using Submodule.span_induction with
      | mem y hy =>
        obtain ⟨x, ⟨r, ⟨p, rfl⟩, rfl⟩, a, b, rfl⟩ := hy
        have h0 : q (F.same.relMA p.1.1 p.1.2) = 0 := by
          rw [QuadData.relMA, map_sub, sub_eq_zero]
          refine Eq.trans ?_ (hμ _ _ p.2).symm
          rw [← map_mul, ← ofW_append]; rfl
        rw [F.same.toMA_rule, map_mul, map_mul, h0, mul_zero, zero_mul]
      | zero => exact map_zero _
      | add _ _ _ _ h₁ h₂ => rw [map_add, h₁, h₂, add_zero]
      | smul c _ _ h => rw [map_smul, h, smul_zero]
    · intro h
      have h' := hker X h
      clear h
      induction h' with
      | gen a b r hr => exact Submodule.subset_span ⟨_, ⟨r, hr, rfl⟩, a, b, rfl⟩
      | zero => exact zero_mem _
      | add _ _ h1 h2 => exact add_mem h1 h2
      | smul c _ h => exact Submodule.smul_mem _ c h
  let e₁ : QuotAlg F.same.sys ≃ₗ[k] MA G k ⧸ ctxSpan (sysRels F.same.sys) :=
    Submodule.Quotient.equiv _ _ freeAlgEquivMA (systemIdeal_map _)
  let e₂ : (MA G k ⧸ ctxSpan (sysRels F.same.sys)) ≃ₗ[k] T :=
    (Submodule.quotEquivOfEq _ _ hK).trans
      (LinearMap.quotKerEquivOfSurjective q.toLinearMap hsurj)
  have hiff : ∀ m, NormalFormMonomial ord F.same.sys m ↔ Alt F m :=
    normalFormMonomial_iff_isChain F.same
  refine ⟨(B₀.map (e₁.trans e₂)).reindex (Equiv.subtypeEquivRight hiff), fun m => ?_⟩
  rw [Module.Basis.reindex_apply, Module.Basis.map_apply, hB₀, LinearEquiv.trans_apply]
  simp only [e₁, e₂, toQuot, Submodule.mkQ_apply, Submodule.Quotient.equiv_apply,
    Submodule.mapQ_apply, LinearEquiv.trans_apply, Submodule.quotEquivOfEq_mk,
    LinearMap.quotKerEquivOfSurjective_apply_mk, AlgHom.toLinearMap_apply]
  rw [LinearEquiv.coe_coe, freeAlgEquivMA_mk, toMA_single]
  rfl

end Basis

end Core

/-! ### Free products of commutative algebras -/

section Splay

open FormalGroups.PBW

variable {R : Type*} [CommRing R] {I : Type*} [DecidableEq I]
  {A : I → Type*} [∀ i, CommRing (A i)] [∀ i, Algebra R (A i)] {L : I → Type*}
  (b : ∀ i, Module.Basis (Option (L i)) R (A i)) (wtL : ∀ i, L i → ℕ)

/-- The filtration of the free product `T = ∐ Aᵢ` by weight: `T(n)` is spanned by the products of
basis elements of the `Aᵢ` of total weight at most `n`. -/
def splayFilt (n : ℕ) : Submodule R (SplayAlgebra R A) :=
  Submodule.span R {x | ∃ w : List (Σ i, L i),
    (w.map fun g => wtL g.1 g.2).sum ≤ n ∧ x = (w.map (letter b)).prod}

lemma qT_ofW [∀ i, DecidableEq (L i)] (w : List (Σ i, L i)) :
    qT b (ofW w) = (w.map (letter b)).prod := by
  induction w with
  | nil => rw [ofW_nil, map_one]; rfl
  | cons g w ih =>
    rw [show g :: w = [g] ++ w from rfl, ofW_append, map_mul, qT_ofW_single, ih]; rfl

variable (hb1 : ∀ i, b i none = 1) (hpos : ∀ i x, 0 < wtL i x)
  (hshort : ∀ i (x y o : L i), (b i).repr (b i (some x) * b i (some y)) (some o) ≠ 0 →
    wtL i o ≤ wtL i x + wtL i y)

include hb1 hpos hshort in
/-- **Rigidity of brackets on a free product.** Let `T = ∐ Aᵢ` be the free product of commutative
algebras with bases that contain `1` and whose products are filtered by weight. A bi-derivation `π`
of `T` vanishes as soon as `π(x, y)` is lighter than `x y` for one pair of basis elements `x ∈ Aᵢ`,
`y ∈ Aⱼ`, `i ≠ j`, where `Aᵢ` has a basis element `s` heavier than `x`. -/
theorem splay_bracket_eq_zero {i j : I} (hij : i ≠ j) (x s : L i) (hxs : wtL i x < wtL i s)
    (y : L j) (π : PoissonStructure R (SplayAlgebra R A)) {n : ℕ} (hn : n < wtL i x + wtL j y)
    (hz : π.bracket (letter b ⟨i, x⟩) (letter b ⟨j, y⟩) ∈ splayFilt b wtL n)
    (f g : SplayAlgebra R A) : π.bracket f g = 0 := by
  rcases subsingleton_or_nontrivial R with hR | hR
  · have := Module.subsingleton R (SplayAlgebra R A)
    exact Subsingleton.elim _ _
  obtain ⟨_, _⟩ := exists_wellOrder I
  obtain ⟨_, _⟩ := exists_wellOrder (Σ i, L i)
  obtain ⟨_, _⟩ := exists_wellOrder R
  have hL : ∀ i, Nonempty (DecidableEq (L i)) := fun i => by
    obtain ⟨_, _⟩ := exists_wellOrder (L i)
    exact ⟨inferInstance⟩
  have hL' : ∀ i, DecidableEq (L i) := fun i => (hL i).some
  have : Nonempty (Σ i, L i) := ⟨⟨i, x⟩⟩
  let F := splayFD b wtL (fun g : Σ i, L i => toLex (g.1, g))
    (fun g h e => congrArg Prod.snd (toLex.injective e)) (fun _ _ => 0) hshort
    (fun a c h => Prod.Lex.toLex_lt_toLex.2 (Or.inl h)) (by simp) hb1
  have hμ' : ∀ (i : I) (x y : L i), F.μ ⟨i, x⟩ ⟨i, y⟩ =
      ((b i).repr (b i (some x) * b i (some y))).sum fun o c => c • wordOf i o := fun i x y => by
    change splayμ b _ _ = _
    rw [splayμ_same, wordLin, Module.Basis.constr_apply]
  obtain ⟨B, hB⟩ := exists_altBasis F (qT b) (qT_μ hb1 (fun _ => rfl) hμ')
    (qT_ker hb1 (fun _ => rfl) hμ') (qT_surjective hb1)
  refine bracket_eq_zero F (qT b) (fun g => hpos _ _) (qT_μ hb1 (fun _ => rfl) hμ') B hB π
    (a := ⟨i, x⟩) (c := ⟨j, y⟩) (s := ⟨i, s⟩) hij rfl hxs (fun v hv => ?_) f g
  rw [qT_ofW_single, qT_ofW_single] at hv
  by_contra hlt
  refine hv ?_
  have hle : splayFilt b wtL n ≤ LinearMap.ker ((Finsupp.lapply v).comp B.repr.toLinearMap) := by
    refine Submodule.span_le.2 ?_
    rintro _ ⟨w, hw, rfl⟩
    change B.repr _ v = 0
    rw [← qT_ofW]
    by_contra h0
    have h1 : wsum F.wt v.1 ≤ wsum F.wt w := by
      rcases repr_ofW F (qT b) (fun g => hpos _ _) (qT_μ hb1 (fun _ => rfl) hμ') B hB h0 with h | h
      · exact h.le
      · exact h.1.le
    exact hlt (lt_of_le_of_lt (h1.trans hw) hn)
  exact hle hz

include hb1 hpos hshort in
/-- **A strongly filtered Poisson structure on a free product vanishes** (Def. 1.1.6 of
[leitner2006]), if two of the factors are non-trivial and one of them has basis elements of two
different weights. -/
theorem eq_zero_of_stronglyFiltered {i j : I} (hij : i ≠ j) (x s : L i)
    (hxs : wtL i x < wtL i s) (y : L j) (π : PoissonStructure R (SplayAlgebra R A))
    (hπ : π.StronglyFiltered (splayFilt b wtL)) (f g : SplayAlgebra R A) : π.bracket f g = 0 := by
  have hmem : ∀ g : Σ i, L i, letter b g ∈ splayFilt b wtL (wtL g.1 g.2) := fun g =>
    Submodule.subset_span ⟨[g], by simp, by simp⟩
  have h := hπ _ _ _ (hmem ⟨i, x⟩) _ (hmem ⟨j, y⟩)
  have hx := hpos i x
  rw [PoissonStructure.filtrationZ, if_neg (by push_cast; omega)] at h
  exact splay_bracket_eq_zero b wtL hb1 hpos hshort hij x s hxs y π (by dsimp only; omega) h f g

end Splay

end

end Leitner2005.Thesis.FreeProductRigidity
