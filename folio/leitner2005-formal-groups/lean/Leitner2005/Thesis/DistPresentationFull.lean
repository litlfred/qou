import Leitner2005.Thesis.DistMultBasis
import Leitner2005.Thesis.DistPresentation
import Mathlib.Data.Nat.Digits.Lemmas

/-!
# Proposition 5.2.2, unconditional: the presentation of `Dist(G)`

`Leitner2005.DistPresentation.DistConvAlg.dist_formalGroup_gs_presentation` derives the
Gröbner–Shirshov presentation of `Dist(G)` from three inputs: the `p`-th power relations, the
commutator relations, and a basis of `Dist(G)` indexed by the normal-form words. This file
supplies all three from Proposition 5.1.3 (`DistMultBasis.multiplicativeBasis`), so the
presentation holds for every formal group law over a commutative ring of prime
characteristic `p` (`dist_presentation`).

* Generators `X = ι × ℕ`, `(i, r) ↦ η_{i,r} = δ_{p^r e_i}`, of weight `p^r`, ordered
  lexicographically.
* A multi-index `J` is the word `word p J`: for each coordinate `i` in increasing order, its
  base-`p` digits `J_i = Σ_r a_r p^r` give `η_{i,0}^{a_0} η_{i,1}^{a_1} ⋯`. The normal-form
  words are exactly these (`wordEquiv`), and `word p J` evaluates to `δ^J_<` (`prod_word`).
* `η^p` has leading coefficient `p! = 0`, so it lies in lower filtration (`pow_mem_filtLt`); the
  commutator `η ζ − ζ η` has leading coefficient `C(d+e,d) − C(e+d,e) = 0`
  (`commutator_mem_filtLt`). Expanding these in the basis gives `F(η)` and `π̃(η, ζ)` of
  strictly smaller weight (`toMA`, `support_toMA`).

-- Ref: [leitner2005] F. C. Leitner, PhD thesis, U. Arizona 2005, Prop. 5.1.3, Prop. 5.2.2.
-- Ref: [leitner2006] F. Leitner, arXiv:math/0602138, Lemma 2.2, Remark 2.3, Proposition 2.4.
-/

namespace Leitner2005.Thesis.DistPresentationFull

open FormalGroups Leitner2005.Thesis.DistFiltration Leitner2005.Thesis.DistMultBasis
  Leitner2005.DistPresentation UGB.GrobnerShirshov UGB.GrobnerShirshov.Diamond
  QOU.GrobnerShirshov QOU.GrobnerShirshov.BlockSplay

set_option linter.unusedSectionVars false

noncomputable section

/-! ### Sorted lists -/

section Sorted

variable {α : Type*} [BEq α] [LawfulBEq α] {r : α → α → Prop}

/-- In a list sorted for an antisymmetric relation, the copies of any `η` are contiguous. -/
lemma exists_split (hanti : ∀ a b, r a b → r b a → a = b) (η : α) :
    ∀ {m : List α}, m.Pairwise r → ∃ a b, m = a ++ List.replicate (m.count η) η ++ b
  | [], _ => ⟨[], [], by simp⟩
  | x :: t, h => by
    rw [List.pairwise_cons] at h
    obtain ⟨a, b, ht⟩ := exists_split hanti η h.2
    generalize hc : t.count η = c at ht
    subst ht
    have hab : a.count η = 0 ∧ b.count η = 0 := by
      simp only [List.count_append, List.count_replicate_self] at hc; omega
    by_cases hx : x = η
    · subst hx
      rcases a with _ | ⟨y, a'⟩
      · refine ⟨[], b, ?_⟩
        rw [List.count_cons_self, List.count_append, List.count_append, hab.1, hab.2,
          List.count_replicate_self]
        simp [List.replicate_succ]
      · by_cases hc0 : c = 0
        · subst hc0
          refine ⟨[], (y :: a') ++ b, ?_⟩
          rw [List.count_cons_self, List.count_append, List.count_append, hab.1, hab.2]
          simp
        · exfalso
          have hxy := h.1 y (by simp)
          have hp := h.2
          rw [List.cons_append, List.cons_append, List.pairwise_cons] at hp
          have hyx := hp.1 x (by simp [List.mem_replicate, hc0])
          have := hanti _ _ hxy hyx
          subst this
          have h1 := hab.1
          rw [List.count_cons_self] at h1
          omega
    · refine ⟨x :: a, b, ?_⟩
      have : (x :: (a ++ List.replicate c η ++ b)).count η = c := by
        rw [List.count_cons, if_neg (by simpa using hx), add_zero, hc]
      rw [this]; rfl

end Sorted

/-! ### Words in the generators `ι × ℕ` -/

section Words

variable {ι : Type*} [LinearOrder ι] (p : ℕ)

/-- `η_{i,r}^{a_r} η_{i,r+1}^{a_{r+1}} ⋯` for the digit list `a_r, a_{r+1}, …`. -/
def digitWord (i : ι) : ℕ → List ℕ → List (ι × ℕ)
  | _, [] => []
  | r, a :: as => List.replicate a (i, r) ++ digitWord i (r + 1) as

/-- The multi-index `Σ p^r e_i` of a word in the generators `η_{i,r}`. -/
def idx (m : List (ι × ℕ)) : ι →₀ ℕ :=
  (m.map fun x => Finsupp.single x.1 (p ^ x.2)).sum

/-- The lexicographic order on generators. -/
abbrev lexLe (a b : ι × ℕ) : Prop := toLex a ≤ toLex b

lemma lexLe_antisymm (a b : ι × ℕ) (h1 : lexLe a b) (h2 : lexLe b a) : a = b :=
  toLex.injective (le_antisymm h1 h2)

variable {p}

@[simp] lemma idx_nil : idx p ([] : List (ι × ℕ)) = 0 := rfl

lemma idx_cons (x : ι × ℕ) (m : List (ι × ℕ)) :
    idx p (x :: m) = Finsupp.single x.1 (p ^ x.2) + idx p m := by
  simp [idx]

lemma idx_append (m m' : List (ι × ℕ)) : idx p (m ++ m') = idx p m + idx p m' := by
  simp [idx]

lemma idx_replicate (a : ℕ) (x : ι × ℕ) :
    idx p (List.replicate a x) = Finsupp.single x.1 (a * p ^ x.2) := by
  induction a with
  | zero => simp
  | succ a ih =>
    rw [List.replicate_succ, idx_cons, ih, ← Finsupp.single_add]
    congr 1; ring

lemma mem_digitWord {i : ι} {l : List ℕ} {r : ℕ} {x : ι × ℕ} (h : x ∈ digitWord i r l) :
    x.1 = i ∧ r ≤ x.2 := by
  induction l generalizing r with
  | nil => simp [digitWord] at h
  | cons a as ih =>
    rw [digitWord, List.mem_append, List.mem_replicate] at h
    rcases h with ⟨-, rfl⟩ | h
    · exact ⟨rfl, le_rfl⟩
    · have := ih h; exact ⟨this.1, by omega⟩

lemma idx_digitWord (i : ι) (l : List ℕ) (r : ℕ) :
    idx p (digitWord i r l) = Finsupp.single i (p ^ r * Nat.ofDigits p l) := by
  induction l generalizing r with
  | nil => simp [digitWord]
  | cons a as ih =>
    rw [digitWord, idx_append, idx_replicate, ih, ← Finsupp.single_add, Nat.ofDigits_cons]
    congr 1; rw [pow_succ]; ring

lemma count_digitWord_lt (hp : 0 < p) {i : ι} {l : List ℕ} (hl : ∀ a ∈ l, a < p) (r : ℕ)
    (η : ι × ℕ) : (digitWord i r l).count η < p := by
  induction l generalizing r with
  | nil => simpa [digitWord] using hp
  | cons a as ih =>
    rw [digitWord, List.count_append, List.count_replicate]
    by_cases h : (i, r) = η
    · subst h
      rw [List.count_eq_zero_of_not_mem fun hm => by have := mem_digitWord hm; omega]
      simpa using hl a (by simp)
    · simpa [h] using ih (fun b hb => hl b (by simp [hb])) (r + 1)

lemma pairwise_digitWord (i : ι) (l : List ℕ) (r : ℕ) : (digitWord i r l).Pairwise lexLe := by
  induction l generalizing r with
  | nil => simp [digitWord]
  | cons a as ih =>
    rw [digitWord, List.pairwise_append]
    refine ⟨List.pairwise_replicate.mpr (Or.inr le_rfl), ih _, ?_⟩
    intro x hx y hy
    rw [List.mem_replicate] at hx
    obtain ⟨h1, h2⟩ := mem_digitWord hy
    rw [hx.2, lexLe, Prod.Lex.toLex_le_toLex]
    exact Or.inr ⟨h1.symm, by omega⟩

end Words

/-! ### The word of a multi-index -/

section WordOf

variable {ι : Type*} [LinearOrder ι] [Fintype ι] (p : ℕ)

/-- The coordinates in increasing order. -/
def coords : List ι := (Finset.univ : Finset ι).sort (· ≤ ·)

lemma coords_nodup : (coords : List ι).Nodup := Finset.sort_nodup _ _

lemma mem_coords (i : ι) : i ∈ (coords : List ι) := by simp [coords]

/-- The normal-form word of a multi-index: the base-`p` digits of each coordinate. -/
def word (J : ι →₀ ℕ) : List (ι × ℕ) :=
  coords.flatMap fun i => digitWord i 0 (Nat.digits p (J i))

variable {p}

lemma idx_flatMap (f : ι → List (ι × ℕ)) (l : List ι) :
    idx p (l.flatMap f) = (l.map fun i => idx p (f i)).sum := by
  induction l with
  | nil => simp
  | cons i is ih => rw [List.flatMap_cons, idx_append, ih, List.map_cons, List.sum_cons]

lemma idx_word (J : ι →₀ ℕ) : idx p (word p J) = J := by
  rw [word, idx_flatMap]
  have : (coords.map fun i => idx p (digitWord i 0 (Nat.digits p (J i)))) =
      coords.map fun i => Finsupp.single i (J i) := by
    refine List.map_congr_left fun i _ => ?_
    rw [idx_digitWord, pow_zero, one_mul, Nat.ofDigits_digits]
  rw [this, ← leadIdx]
  ext j; rw [leadIdx_apply J coords_nodup, if_pos (mem_coords j)]

lemma count_word (J : ι →₀ ℕ) (η : ι × ℕ) :
    (word p J).count η = (digitWord η.1 0 (Nat.digits p (J η.1))).count η := by
  classical
  rw [word, List.count_flatMap, ← List.sum_toFinset _ coords_nodup]
  rw [Finset.sum_eq_single η.1]
  · rfl
  · intro i _ hi
    exact List.count_eq_zero_of_not_mem fun hm => hi (mem_digitWord hm).1.symm
  · intro h; exact absurd (List.mem_toFinset.mpr (mem_coords η.1)) h

lemma count_word_lt (hp : 1 < p) (J : ι →₀ ℕ) (η : ι × ℕ) : (word p J).count η < p := by
  rw [count_word]
  exact count_digitWord_lt (by omega) (fun a ha => Nat.digits_lt_base hp ha) 0 η

lemma pairwise_word (J : ι →₀ ℕ) : (word p J).Pairwise lexLe := by
  rw [word, List.pairwise_flatMap]
  refine ⟨fun i _ => pairwise_digitWord i _ 0, ?_⟩
  have hs : (coords : List ι).Pairwise (· < ·) := List.sortedLT_iff_pairwise.mp (Finset.sortedLT_sort _)
  refine hs.imp fun {i i'} hii' x hx y hy => ?_
  rw [lexLe, Prod.Lex.toLex_le_toLex, (mem_digitWord hx).1, (mem_digitWord hy).1]
  exact Or.inl hii'


lemma ofDigits_range_map (b : ℕ) (f : ℕ → ℕ) (N : ℕ) :
    Nat.ofDigits b ((List.range N).map f) = ∑ s ∈ Finset.range N, f s * b ^ s := by
  induction N with
  | zero => simp
  | succ N ih =>
    rw [List.range_succ, List.map_append, Nat.ofDigits_append, ih, List.length_map,
      List.length_range, Finset.sum_range_succ, List.map_singleton, Nat.ofDigits_singleton,
      mul_comm (f N)]

lemma idx_apply_eq_sum (m : List (ι × ℕ)) (N : ℕ) (hN : ∀ x ∈ m, x.2 < N) (j : ι) :
    idx p m j = ∑ s ∈ Finset.range N, m.count (j, s) * p ^ s := by
  induction m with
  | nil => simp
  | cons x m ih =>
    obtain ⟨i, r⟩ := x
    have hr : r < N := hN _ List.mem_cons_self
    rw [idx_cons, Finsupp.add_apply, ih fun y hy => hN y (List.mem_cons_of_mem _ hy)]
    have : ∀ s, (List.count (j, s) ((i, r) :: m)) * p ^ s =
        m.count (j, s) * p ^ s + if i = j ∧ r = s then p ^ s else 0 := by
      intro s
      rw [List.count_cons]
      by_cases h : i = j ∧ r = s
      · obtain ⟨rfl, rfl⟩ := h; simp [add_mul]
      · rw [if_neg h, if_neg (by simpa [Prod.ext_iff] using h)]; simp
    rw [Finset.sum_congr rfl fun s _ => this s, Finset.sum_add_distrib, add_comm]
    congr 1
    by_cases hij : i = j
    · subst hij
      rw [Finsupp.single_eq_same, Finset.sum_eq_single r]
      · simp
      · intro s _ hs; rw [if_neg (fun h => hs h.2.symm)]
      · intro h; exact absurd (Finset.mem_range.mpr hr) h
    · rw [Finsupp.single_eq_of_ne (Ne.symm hij)]
      exact (Finset.sum_eq_zero fun s _ => if_neg fun h => hij h.1).symm

lemma count_lt_of_infix_free {m : List (ι × ℕ)} (hs : m.Pairwise lexLe)
    (hf : ∀ η, ¬ List.replicate p η <:+: m) (η : ι × ℕ) : m.count η < p := by
  by_contra h
  push_neg at h
  obtain ⟨a, b, hab⟩ := exists_split lexLe_antisymm η hs
  refine hf η ⟨a, List.replicate (m.count η - p) η ++ b, ?_⟩
  simp only [List.append_assoc] at hab ⊢
  rw [← List.append_assoc (List.replicate p η), ← List.replicate_add, Nat.add_sub_cancel' h]
  exact hab.symm

/-- A sorted word with fewer than `p` copies of each letter is the word of its multi-index. -/
lemma word_idx (hp : 1 < p) {m : List (ι × ℕ)} (hs : m.Pairwise lexLe)
    (hc : ∀ η, m.count η < p) : word p (idx p m) = m := by
  set m' := word p (idx p m) with hm'
  set N := (m.map Prod.snd).sum + (m'.map Prod.snd).sum + 1
  have hN : ∀ x ∈ m, x.2 < N := fun x hx => by
    have := List.le_sum_of_mem (List.mem_map_of_mem (f := Prod.snd) hx); omega
  have hN' : ∀ x ∈ m', x.2 < N := fun x hx => by
    have := List.le_sum_of_mem (List.mem_map_of_mem (f := Prod.snd) hx); omega
  have key : ∀ j, ∀ s < N, m'.count (j, s) = m.count (j, s) := by
    intro j
    have e1 := idx_apply_eq_sum (p := p) m' N hN' j
    have e2 := idx_apply_eq_sum (p := p) m N hN j
    rw [← ofDigits_range_map] at e1 e2
    have heq := Nat.ofDigits_inj_of_len_eq hp (by simp)
      (by simp only [List.mem_map]; rintro _ ⟨s, -, rfl⟩; exact count_word_lt hp _ _)
      (by simp only [List.mem_map]; rintro _ ⟨s, -, rfl⟩; exact hc _)
      (e1.symm.trans ((congrArg (· j) (idx_word (idx p m))).trans e2))
    rw [List.map_inj_left] at heq
    exact fun s hs => heq s (List.mem_range.mpr hs)
  have hperm : m'.Perm m := by
    rw [List.perm_iff_count]
    rintro ⟨j, s⟩
    by_cases hs : s < N
    · exact key j s hs
    · rw [List.count_eq_zero_of_not_mem fun h => hs (hN' _ h),
        List.count_eq_zero_of_not_mem fun h => hs (hN _ h)]
  haveI : Std.Antisymm (lexLe (ι := ι)) := ⟨lexLe_antisymm⟩
  exact hperm.eq_of_pairwise' (pairwise_word _) hs

end WordOf

/-! ### Words evaluate to the ordered products `δ^J_<` -/

section Eval

variable {R : Type*} [CommRing R] {ι : Type*} [LinearOrder ι] [Fintype ι]
  (G : FormalGroupLaw R ι) (p : ℕ)

/-- A distribution, as an element of the convolution algebra. -/
def ofDist (μ : Dist R ι) : DistConvAlg G := μ

/-- The generator `η_{i,r} = δ_{p^r e_i}` of `Dist(G)`. -/
def gen (x : ι × ℕ) : DistConvAlg G :=
  ofDist G (Finsupp.single (Finsupp.single x.1 (p ^ x.2)) (1 : R))

lemma evalMA_ofW (w : List (ι × ℕ)) :
    DistPresentationData.evalMA R (gen G p) (ofW w) = (w.map (gen G p)).prod := by
  rw [DistPresentationData.evalMA, ofW, MonoidAlgebra.lift_single, one_smul,
    FreeMonoid.lift_ofList]

lemma powDelta_eq_pow (d : ι →₀ ℕ) (k : ℕ) :
    ofDist G (powDelta G d k) = ofDist G (Finsupp.single d (1 : R)) ^ k := by
  induction k with
  | zero => rfl
  | succ k ih => rw [pow_succ, ← ih]; rfl

lemma prod_digitWord (i : ι) (l : List ℕ) (r : ℕ) :
    ((digitWord i r l).map (gen G p)).prod = ofDist G (digitProd G p i r l) := by
  induction l generalizing r with
  | nil => rfl
  | cons a as ih =>
    rw [digitWord, List.map_append, List.prod_append, List.map_replicate, List.prod_replicate,
      ih]
    change ofDist G (Finsupp.single (Finsupp.single i (p ^ r)) (1 : R)) ^ a *
      ofDist G (digitProd G p i (r + 1) as) = _
    rw [← powDelta_eq_pow]
    rfl

lemma prod_flatMap (J : ι →₀ ℕ) (l : List ι) :
    ((l.flatMap fun i => digitWord i 0 (Nat.digits p (J i))).map (gen G p)).prod =
      ofDist G (mulBasis G p J l) := by
  induction l with
  | nil => rfl
  | cons i is ih =>
    rw [List.flatMap_cons, List.map_append, List.prod_append, prod_digitWord, ih]
    rfl

lemma evalMA_word (J : ι →₀ ℕ) :
    DistPresentationData.evalMA R (gen G p) (ofW (word p J)) =
      ofDist G (mulBasis G p J coords) := by
  rw [evalMA_ofW, word, prod_flatMap]

lemma wsum_eq_degree (m : List (ι × ℕ)) :
    wsum (fun x : ι × ℕ => p ^ x.2) m = (idx p m).degree := by
  induction m with
  | nil => simp [wsum]
  | cons x m ih =>
    rw [wsum, List.map_cons, List.sum_cons, ← wsum, ih, idx_cons, map_add,
      Finsupp.degree_single]

end Eval

/-! ### The relations of Remark 2.3.2 -/

section Relations

variable {R : Type*} [CommRing R] {ι : Type*} [LinearOrder ι] [Fintype ι]
  (G : FormalGroupLaw R ι) (p : ℕ) [hp : Fact p.Prime] [CharP R p]

/-- The multiplicative basis of Proposition 5.1.3 for the increasing coordinate order. -/
def mbasis : Module.Basis (ι →₀ ℕ) R (Dist R ι) :=
  multiplicativeBasis G p coords_nodup mem_coords

lemma mbasis_apply (J : ι →₀ ℕ) : mbasis G p J = mulBasis G p J coords :=
  multiplicativeBasis_apply G p _ _ J

/-- A lift of `μ ∈ Dist(G)` to the free algebra: its expansion in the multiplicative basis, with
`δ^J_<` replaced by the word of `J`. -/
def toMA (μ : Dist R ι) : MA (ι × ℕ) R :=
  ((mbasis G p).repr μ).sum fun J c => c • ofW (word p J)

lemma evalMA_toMA (μ : Dist R ι) :
    DistPresentationData.evalMA R (gen G p) (toMA G p μ) = ofDist G μ := by
  rw [toMA, map_finsuppSum]
  simp only [map_smul, evalMA_word]
  conv_rhs => rw [← (mbasis G p).linearCombination_repr μ]
  rw [Finsupp.linearCombination_apply]
  simp only [mbasis_apply]
  rfl

lemma support_toMA {μ : Dist R ι} {w : FreeMonoid (ι × ℕ)} (hw : w ∈ (toMA G p μ).coeff.support) :
    ∃ J ∈ ((mbasis G p).repr μ).support, w = FreeMonoid.ofList (word p J) := by
  classical
  rw [toMA, Finsupp.sum, MonoidAlgebra.coeff_sum] at hw
  have h := Finsupp.support_finset_sum hw
  rw [Finset.mem_biUnion] at h
  obtain ⟨J, hJ, hw⟩ := h
  rw [MonoidAlgebra.coeff_smul] at hw
  have := Finsupp.support_single_subset (Finsupp.support_smul hw)
  exact ⟨J, hJ, Finset.mem_singleton.mp this⟩

/-- `filtLt n` is spanned by the basis elements of degree `< n`. -/
lemma filtLt_le_span (n : ℕ) :
    filtLt (R := R) (ι := ι) n ≤ Submodule.span R (mbasis G p '' {J | J.degree < n}) := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    rw [filtLt, Finsupp.supported_eq_span_single, Submodule.span_le]
    rintro _ ⟨K, hK, rfl⟩
    have hK : K.degree < n := hK
    set S := Submodule.span R (mbasis G p '' {J | J.degree < n})
    have hb := mulBasis_hasLead G (p := p) coords_nodup mem_coords K
    rw [← mbasis_apply] at hb
    have hsub : {J : ι →₀ ℕ | J.degree < K.degree} ⊆ {J | J.degree < n} :=
      fun J hJ => lt_trans hJ hK
    have hlow : mbasis G p K - ((pFactorialMulti p K : ℕ) : R) • Finsupp.single K 1 ∈ S :=
      Submodule.span_mono (Set.image_mono hsub) (ih K.degree hK hb)
    have hu' : ((pFactorialMulti p K : ℕ) : R) • Finsupp.single K (1 : R) ∈ S := by
      have : ((pFactorialMulti p K : ℕ) : R) • Finsupp.single K (1 : R) =
          mbasis G p K - (mbasis G p K - ((pFactorialMulti p K : ℕ) : R) • Finsupp.single K 1) := by
        abel
      rw [this]
      exact sub_mem (Submodule.subset_span ⟨K, hK, rfl⟩) hlow
    obtain ⟨v, hv⟩ := isUnit_pFactorialMulti (p := p) (R := R) K
    rw [← hv] at hu'
    have := Submodule.smul_mem S (↑v⁻¹ : R) hu'
    rwa [smul_smul, Units.inv_mul, one_smul] at this

lemma toMA_wt {μ : Dist R ι} {n : ℕ} (h : μ ∈ filtLt n) :
    ∀ w ∈ (toMA G p μ).coeff.support, wsum (fun x : ι × ℕ => p ^ x.2) (FreeMonoid.toList w) < n := by
  intro w hw
  obtain ⟨J, hJ, rfl⟩ := support_toMA G p hw
  rw [FreeMonoid.toList_ofList, wsum_eq_degree, idx_word]
  exact (mbasis G p).repr_support_subset_of_mem_span _ (filtLt_le_span G p n h) hJ

/-- `η_{i,r}^p` lies in filtration `< p · p^r`: its would-be leading coefficient is `p! = 0`. -/
lemma pow_mem_filtLt (η : ι × ℕ) :
    ((gen G p η ^ p : DistConvAlg G) : Dist R ι) ∈ filtLt (p * p ^ η.2) := by
  have h := hasLead_powDelta G (Finsupp.single η.1 (p ^ η.2)) p
  have hz : (((∏ j ∈ Finset.range p,
      binomC (j • Finsupp.single η.1 (p ^ η.2)) (Finsupp.single η.1 (p ^ η.2)) : ℕ) : ℕ) : R) =
      0 := by
    rw [natCast_eq_of_zmod (p := p) (n := p.factorial)]
    · exact (CharP.cast_eq_zero_iff R p _).mpr (Nat.dvd_factorial hp.out.pos le_rfl)
    rw [Nat.cast_prod, ← Finset.prod_range_add_one_eq_factorial, Nat.cast_prod]
    refine Finset.prod_congr rfl fun j _ => ?_
    rw [Finsupp.smul_single, smul_eq_mul, binomC_single_single,
      show j * p ^ η.2 + p ^ η.2 = p ^ η.2 * (j + 1) by ring,
      show j * p ^ η.2 = p ^ η.2 * j by ring, choose_pow_mul_cast, Nat.choose_succ_self_right]
  rw [HasLead, hz, zero_smul, sub_zero, Finsupp.smul_single, smul_eq_mul,
    Finsupp.degree_single] at h
  show ofDist G (Finsupp.single (Finsupp.single η.1 (p ^ η.2)) (1 : R)) ^ p ∈ _
  rw [← powDelta_eq_pow]
  exact h

omit [Fact p.Prime] [CharP R p] in
lemma binomC_comm (d e : ι →₀ ℕ) : binomC d e = binomC e d := by
  rw [binomC, binomC]
  refine Finset.prod_congr rfl fun j _ => ?_
  rw [add_comm (e j), Nat.choose_symm_add]

/-- The commutator `η ζ − ζ η` lies in filtration `< wt η + wt ζ`. -/
lemma commutator_mem_filtLt (η ζ : ι × ℕ) :
    ((gen G p η * gen G p ζ - gen G p ζ * gen G p η : DistConvAlg G) : Dist R ι) ∈
      filtLt (p ^ η.2 + p ^ ζ.2) := by
  set d := Finsupp.single η.1 (p ^ η.2)
  set e := Finsupp.single ζ.1 (p ^ ζ.2)
  have h1 := hasLead_conv_single_single G d e
  have h2 := hasLead_conv_single_single G e d
  rw [add_comm e d, binomC_comm e d] at h2
  have := sub_mem h1 h2
  rw [sub_sub_sub_cancel_right, map_add, Finsupp.degree_single,
    Finsupp.degree_single] at this
  exact this

end Relations

/-! ### Proposition 5.2.2 -/

section Presentation

variable {R : Type*} [CommRing R] {ι : Type*} [LinearOrder ι] [Fintype ι] [Nonempty ι]
  (G : FormalGroupLaw R ι) (p : ℕ) [hp : Fact p.Prime] [CharP R p] [Nontrivial R]

/-- The presentation data of Remark 2.3.2: generators `η_{i,r}` of weight `p^r`, ordered
lexicographically, with `F(η)` and `π̃(η, ζ)` the basis expansions of `η^p` and `η ζ − ζ η`. -/
def presData : DistPresentationData (ι × ℕ) R (Lex (ι × ℕ)) where
  inhabited := inferInstance
  p := p
  hp := hp.out.two_le
  wt x := p ^ x.2
  wt_pos _ := pow_pos hp.out.pos _
  rank := toLex
  rank_inj := toLex.injective
  Fpow η := toMA G p (gen G p η ^ p)
  Fpow_wt η := toMA_wt G p (pow_mem_filtLt G p η)
  πtilde η ζ := toMA G p (gen G p η * gen G p ζ - gen G p ζ * gen G p η)
  πtilde_wt η ζ _ := toMA_wt G p (commutator_mem_filtLt G p η ζ)

lemma presData_hpow (η : ι × ℕ) :
    DistPresentationData.evalMA R (gen G p) (ofW (List.replicate (presData G p).p η)) =
      DistPresentationData.evalMA R (gen G p) ((presData G p).Fpow η) := by
  rw [evalMA_ofW, List.map_replicate, List.prod_replicate]
  exact (evalMA_toMA G p _).symm

lemma presData_hcomm (η ζ : ι × ℕ) :
    DistPresentationData.evalMA R (gen G p) (ofW [η, ζ]) =
      DistPresentationData.evalMA R (gen G p) (ofW [ζ, η] + (presData G p).πtilde η ζ) := by
  rw [map_add, evalMA_ofW, evalMA_ofW]
  change _ = _ + DistPresentationData.evalMA R (gen G p) (toMA G p _)
  erw [evalMA_toMA]
  simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]
  exact (add_sub_cancel _ _).symm

/-- The words of multi-indices are exactly the normal-form words. -/
lemma nf_word (J : ι →₀ ℕ) :
    NormalFormMonomial (presData G p).ord (presData G p).sys (word p J) := by
  rw [(presData G p).normalFormMonomial_iff]
  refine ⟨(pairwise_word J).isChain, fun η h => ?_⟩
  have h1 := h.sublist.count_le η
  rw [List.count_replicate_self] at h1
  have h2 := count_word_lt hp.out.one_lt J η
  exact absurd h1 (not_le.mpr h2)

lemma word_idx_of_nf {m : List (ι × ℕ)}
    (hm : NormalFormMonomial (presData G p).ord (presData G p).sys m) : word p (idx p m) = m := by
  rw [(presData G p).normalFormMonomial_iff] at hm
  haveI : Trans (lexLe (ι := ι)) lexLe lexLe := ⟨fun h1 h2 => le_trans h1 h2⟩
  have hs : m.Pairwise lexLe := List.isChain_iff_pairwise.mp hm.1
  exact word_idx hp.out.one_lt hs (count_lt_of_infix_free hs hm.2)

/-- Multi-indices and normal-form words correspond. -/
def wordEquiv :
    (ι →₀ ℕ) ≃ {m : Monomial (ι × ℕ) // NormalFormMonomial (presData G p).ord (presData G p).sys m} where
  toFun J := ⟨word p J, nf_word G p J⟩
  invFun m := idx p m.1
  left_inv J := idx_word J
  right_inv m := Subtype.ext (word_idx_of_nf G p m.2)

/-- The multiplicative basis, indexed by normal-form words. -/
def nfBasis :
    Module.Basis {m : Monomial (ι × ℕ) // NormalFormMonomial (presData G p).ord (presData G p).sys m}
      R (DistConvAlg G) :=
  (mbasis G p).reindex (wordEquiv G p)

lemma nfBasis_apply
    (m : {m : Monomial (ι × ℕ) // NormalFormMonomial (presData G p).ord (presData G p).sys m}) :
    nfBasis G p m = DistPresentationData.evalMA R (gen G p) (ofW m.val) := by
  refine (Module.Basis.reindex_apply (mbasis G p) (wordEquiv G p) m).trans ?_
  conv_rhs => rw [← congrArg Subtype.val ((wordEquiv G p).apply_symm_apply m)]
  change _ = DistPresentationData.evalMA R (gen G p) (ofW (word p ((wordEquiv G p).symm m)))
  rw [evalMA_word, mbasis_apply]
  rfl

/-- **Proposition 5.2.2.** Let `G` be a formal group law over a commutative ring `R` of prime
characteristic `p`. Then `Dist(G)` is presented by the generators `η_{i,r} = δ_{p^r e_i}` and the
relations `η^p = F(η)`, `η ζ − ζ η = π̃(η, ζ)` (`η > ζ`); these relations form a Gröbner–Shirshov
basis for the weighted lexicographic order, and the `p`-restricted ordered words form a basis of
the presented algebra.

Cited result: leitner2005-thesis#proposition:5.2.2 -/
theorem dist_presentation [DecidableEq R] :
    NormalFormBasis (presData G p).ord (presData G p).sys ∧
      IsGrobnerShirshovBasis (ι × ℕ) R (presData G p).ord (presData G p).sys ∧
      Nonempty ((presData G p).PresentedAlg ≃ₐ[R] DistConvAlg G) :=
  DistConvAlg.dist_formalGroup_gs_presentation G (presData G p) (gen G p) (presData_hpow G p)
    (fun η ζ _ => presData_hcomm G p η ζ) (nfBasis G p) (nfBasis_apply G p)

end Presentation

end

end Leitner2005.Thesis.DistPresentationFull
