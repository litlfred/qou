import Leitner2005.Algebra.Lie.SkewedPoisson
import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.Tactic.NoncommRing

/-!
# The ordered symbol and the first-order star product (Proposition 3.2.3)

Let `A` be a `k`-algebra with elements `x α` (`α` in a finite linearly ordered set) and an
element `ε` that is central, kills commutators (`ε (a b) = ε (b a)`), and satisfies

  `x α · x β = x β · x α + ε · φ(br α β)`.

Here `φ : S𝔤 = k[x_α] → A` is the *ordered symbol*: the `k`-linear map sending the monomial
`x^J` to the ordered product `∏_α x_α^{J_α}` taken in increasing `α` (`ordSym`).

`ordSym_mul` proves that for all `a b ∈ S𝔤`

  `φ(a) · φ(b) = φ(a b) + ε · φ(π_<(a, b))`,

with `π_<` the skewed bracket (2.2.2) of `PoissonAlgebra.skewedBracket`.

This is Proposition 3.2.3 of the thesis. Take `A = U𝔤_λ / λ²`, `ε = λ`, `x α` the basis of
`𝔤`, and `br α β` the image of `[x_α, x_β]` in `S𝔤`. Then `ε` is central. It kills commutators
because `U𝔤_λ / λ U𝔤_λ` is commutative, so `[a, b] ∈ λ U𝔤_λ` and `λ [a, b] ∈ λ² U𝔤_λ`.
Through the PBW identification `x^I ↦ φ(x^I)`, `φ(x^I) · φ(x^J)` is `x^I ⋆_λ x^J`, and the
identity reads `x^I ⋆_λ x^J ≡ x^I x^J + λ π_<(x^I, x^J) (mod λ²)`, which is (3.2.3.1). This
file proves the identity in `A`. It does not construct `U𝔤_λ` or prove the PBW theorem.

-- Ref: [leitner2005] F. C. Leitner, PhD thesis, U. Arizona 2005, (2.2.2), Prop. 3.2.3.
-/

namespace PoissonAlgebra

open MvPolynomial

noncomputable section

set_option linter.unusedSectionVars false

variable {σ : Type*} [Fintype σ] [LinearOrder σ] (k : Type*) [CommRing k]
  {A : Type*} [Ring A] [Algebra k A]

/-- The letters of the monomial `x^J`, in increasing order, with multiplicity. -/
def letters (J : σ →₀ ℕ) : List σ :=
  (Finset.univ.sort (· ≤ ·)).flatMap fun α => List.replicate (J α) α

/-- The ordered word `∏_α x_α^{J_α}` in `A`. -/
def word (x : σ → A) (J : σ →₀ ℕ) : A := ((letters J).map x).prod

/-- The ordered symbol `φ : S𝔤 → A`, `x^J ↦ ∏_α x_α^{J_α}` (increasing `α`). -/
def ordSym (x : σ → A) : MvPolynomial σ k →ₗ[k] A :=
  (Finsupp.linearCombination k (word x)).comp
    (AddMonoidAlgebra.coeffLinearEquiv k : MvPolynomial σ k ≃ₗ[k] _).toLinearMap

variable {k}

lemma ordSym_monomial (x : σ → A) (J : σ →₀ ℕ) (c : k) :
    ordSym k x (monomial J c) = c • word x J := by
  change Finsupp.linearCombination k (word x) (Finsupp.single J c) = _
  exact Finsupp.linearCombination_single k c J

lemma count_letters (J : σ →₀ ℕ) (γ : σ) : (letters J).count γ = J γ := by
  rw [letters, List.count_flatMap]
  have : List.map (List.count γ ∘ fun α => List.replicate (J α) α)
      (Finset.univ.sort (· ≤ ·)) =
      List.map (fun α => if α = γ then J α else 0) (Finset.univ.sort (· ≤ ·)) := by
    refine List.map_congr_left fun α _ => ?_
    simp only [Function.comp_apply, List.count_replicate, beq_iff_eq]
  rw [this, (List.Perm.map _ (Finset.sort_perm_toList _ _)).sum_eq, Finset.sum_map_toList,
    Finset.sum_ite_eq']
  simp

lemma sorted_letters (J : σ →₀ ℕ) : List.Pairwise (· ≤ ·) (letters J) := by
  unfold letters
  rw [List.pairwise_flatMap]
  refine ⟨fun α _ => List.pairwise_replicate.mpr (Or.inr le_rfl), ?_⟩
  refine (Finset.pairwise_sort _ (· ≤ ·)).imp ?_
  intro a b hab u hu v hv
  rw [List.eq_of_mem_replicate hu, List.eq_of_mem_replicate hv]
  exact hab

/-- The exponent of a word: `wexp w γ` is the number of occurrences of `γ` in `w`. -/
def wexp (w : List σ) : σ →₀ ℕ := (w.map fun a => Finsupp.single a 1).sum

lemma wexp_apply (w : List σ) (γ : σ) : wexp w γ = w.count γ := by
  induction w with
  | nil => simp [wexp]
  | cons a w ih =>
    simp only [wexp, List.map_cons, List.sum_cons, Finsupp.add_apply] at ih ⊢
    rw [ih, List.count_cons, Finsupp.single_apply]
    by_cases h : a = γ <;> simp [h, add_comm]

lemma prod_map_X (w : List σ) :
    (w.map fun a => (X a : MvPolynomial σ k)).prod = monomial (wexp w) 1 := by
  induction w with
  | nil => simp [wexp]
  | cons a w ih =>
    rw [List.map_cons, List.prod_cons, ih]
    simp only [wexp, List.map_cons, List.sum_cons]
    rw [X, monomial_mul, one_mul]

lemma letters_wexp_perm (w : List σ) : (letters (wexp w)).Perm w := by
  rw [List.perm_iff_count]
  intro a
  rw [count_letters, wexp_apply]

lemma wexp_letters (J : σ →₀ ℕ) : wexp (letters J) = J := by
  ext γ
  rw [wexp_apply, count_letters]

lemma prod_letters_X (J : σ →₀ ℕ) :
    ((letters J).map fun a => (X a : MvPolynomial σ k)).prod = monomial J 1 := by
  rw [prod_map_X, wexp_letters]

/-- On a sorted word the ordered symbol is the product of its letters. -/
lemma ordSym_sorted (x : σ → A) {w : List σ} (hw : List.Pairwise (· ≤ ·) w) :
    ordSym k x ((w.map fun a => (X a : MvPolynomial σ k)).prod) = (w.map x).prod := by
  rw [prod_map_X, ordSym_monomial, one_smul, word,
    (letters_wexp_perm w).eq_of_pairwise' (sorted_letters _) hw]

lemma ordSym_X (x : σ → A) (a : σ) : ordSym k x (X a) = x a := by
  have := ordSym_sorted (k := k) x (w := [a]) (List.pairwise_singleton _ a)
  simpa using this

/-! ### Elements killed by commutators -/

section Eps

variable {ε : A} (hc : ∀ a : A, ε * a = a * ε) (hε : ∀ a b : A, ε * (a * b) = ε * (b * a))
include hc hε

lemma eps_perm {l₁ l₂ : List A} (h : l₁.Perm l₂) : ε * l₁.prod = ε * l₂.prod := by
  induction h with
  | nil => rfl
  | cons a _ ih =>
    simp only [List.prod_cons]
    rw [← mul_assoc, hc, mul_assoc, ih, ← mul_assoc, ← hc, mul_assoc]
  | swap a b l =>
    simp only [List.prod_cons, ← mul_assoc]
    rw [mul_assoc ε b a, hε, ← mul_assoc]
  | trans _ _ ih₁ ih₂ => exact ih₁.trans ih₂

lemma eps_word_list (x : σ → A) (w : List σ) :
    ε * (w.map x).prod = ε * ordSym k x ((w.map fun a => (X a : MvPolynomial σ k)).prod) := by
  rw [prod_map_X, ordSym_monomial, one_smul, word]
  exact eps_perm hc hε ((List.Perm.map x (letters_wexp_perm w)).symm)

/-- `ε φ` is multiplicative. -/
lemma eps_mul (x : σ → A) (p q : MvPolynomial σ k) :
    ε * (ordSym k x p * ordSym k x q) = ε * ordSym k x (p * q) := by
  induction p using MvPolynomial.induction_on' with
  | add p p' hp hp' => simp only [map_add, add_mul, mul_add, hp, hp']
  | monomial I a =>
    induction q using MvPolynomial.induction_on' with
    | add q q' hq hq' => simp only [map_add, mul_add, hq, hq']
    | monomial J b =>
      rw [ordSym_monomial, ordSym_monomial, monomial_mul, ordSym_monomial,
        smul_mul_smul_comm, mul_smul_comm, mul_smul_comm, word, word, ← List.prod_append,
        ← List.map_append, eps_word_list (k := k) hc hε, List.map_append, List.prod_append,
        prod_letters_X, prod_letters_X, monomial_mul, one_mul, ordSym_monomial, one_smul]

lemma eps_mul_word (x : σ → A) (u : A) (w : List σ) :
    ε * (u * (w.map x).prod) =
      u * (ε * ordSym k x ((w.map fun a => (X a : MvPolynomial σ k)).prod)) := by
  rw [← mul_assoc, hc, mul_assoc, eps_word_list (k := k) hc hε]

end Eps

/-! ### Partial derivatives of words -/

lemma pderiv_prod_eq_zero {α : σ} {w : List σ} (h : α ∉ w) :
    pderiv α ((w.map fun a => (X a : MvPolynomial σ k)).prod) = 0 := by
  induction w with
  | nil => simp
  | cons b w ih =>
    rw [List.mem_cons, not_or] at h
    rw [List.map_cons, List.prod_cons, Derivation.leibniz, ih h.2, pderiv_X,
      Pi.single_apply, if_neg (Ne.symm h.1)]
    simp

lemma skewedBracket_X (br : σ → σ → MvPolynomial σ k) (a : MvPolynomial σ k) (γ : σ) :
    skewedBracket br a (X γ) = ∑ α, if γ < α then pderiv α a * br α γ else 0 := by
  unfold skewedBracket
  refine Finset.sum_congr rfl fun α _ => ?_
  rw [Finset.sum_eq_single γ]
  · rw [pderiv_X, Pi.single_eq_same, mul_one]
  · intro β _ hβ
    simp [pderiv_X, Ne.symm hβ]
  · simp

lemma skewedBracket_one (br : σ → σ → MvPolynomial σ k) (a : MvPolynomial σ k) :
    skewedBracket br a 1 = 0 := by
  unfold skewedBracket
  simp [Derivation.map_one_eq_zero]

/-! ### The commutation relations -/

section Main

variable {ε : A} (hc : ∀ a : A, ε * a = a * ε) (hε : ∀ a b : A, ε * (a * b) = ε * (b * a))
  {x : σ → A} {br : σ → σ → MvPolynomial σ k}
  (hcomm : ∀ α β, x α * x β = x β * x α + ε * ordSym k x (br α β))
include hc hε hcomm

/-- Moving `x γ` from the right of a word to its left. -/
lemma word_mul_x (γ : σ) (M : List σ) :
    (M.map x).prod * x γ = x γ * (M.map x).prod +
      ε * ordSym k x (∑ α, pderiv α ((M.map fun a => (X a : MvPolynomial σ k)).prod) *
        br α γ) := by
  induction M with
  | nil => simp [Derivation.map_one_eq_zero]
  | cons β M ih =>
    have hD : (∑ α, pderiv α (((β :: M).map fun a => (X a : MvPolynomial σ k)).prod) * br α γ) =
        X β * ∑ α, pderiv α ((M.map fun a => (X a : MvPolynomial σ k)).prod) * br α γ +
          br β γ * (M.map fun a => (X a : MvPolynomial σ k)).prod := by
      simp only [List.map_cons, List.prod_cons, Derivation.leibniz, smul_eq_mul, pderiv_X,
        add_mul, Finset.sum_add_distrib, Finset.mul_sum, mul_assoc]
      congr 1
      rw [Finset.sum_eq_single β]
      · rw [Pi.single_eq_same, one_mul, mul_comm]
      · intro α _ hα
        rw [Pi.single_apply, if_neg (Ne.symm hα)]
        simp
      · simp
    have e1 : ε * ordSym k x (X β * ∑ α, pderiv α ((M.map fun a => (X a : MvPolynomial σ k)).prod) *
        br α γ) = x β * (ε * ordSym k x (∑ α, pderiv α ((M.map fun a =>
          (X a : MvPolynomial σ k)).prod) * br α γ)) := by
      rw [← eps_mul hc hε, ordSym_X, ← mul_assoc, hc, mul_assoc]
    have e2 : ε * ordSym k x (br β γ * (M.map fun a => (X a : MvPolynomial σ k)).prod) =
        ε * (ordSym k x (br β γ) * (M.map x).prod) := by
      rw [eps_mul_word (k := k) hc hε x, ← mul_assoc, ← hc, mul_assoc, eps_mul hc hε]
    rw [hD, map_add, mul_add, e1, e2, List.map_cons, List.prod_cons, mul_assoc, ih, mul_add,
      ← mul_assoc (x β) (x γ), hcomm]
    noncomm_ring

/-- Proposition 3.2.3 for a monomial times a generator. -/
lemma word_mul_x_insert (γ : σ) (J : σ →₀ ℕ) :
    word x J * x γ = word x (J + Finsupp.single γ 1) +
      ε * ordSym k x (∑ α, if γ < α then pderiv α (monomial J (1 : k)) * br α γ else 0) := by
  have hγ : γ ∈ Finset.univ.sort (α := σ) (· ≤ ·) := (Finset.mem_sort _).mpr (Finset.mem_univ _)
  obtain ⟨s, t, hst⟩ := List.append_of_mem hγ
  have hsort := Finset.pairwise_sort (α := σ) Finset.univ (· ≤ ·)
  have hnd := Finset.sort_nodup (α := σ) Finset.univ (· ≤ ·)
  rw [hst] at hsort hnd
  have hs : ∀ a ∈ s, a < γ := by
    intro a ha
    have h1 := (List.pairwise_append.mp hsort).2.2 a ha γ List.mem_cons_self
    refine lt_of_le_of_ne h1 ?_
    rintro rfl
    exact (List.nodup_append.mp hnd).2.2 a ha a List.mem_cons_self rfl
  have ht : ∀ a ∈ t, γ < a := by
    intro a ha
    have h1 := (List.pairwise_cons.mp (List.pairwise_append.mp hsort).2.1).1 a ha
    refine lt_of_le_of_ne h1 ?_
    rintro rfl
    exact (List.nodup_cons.mp (List.nodup_append.mp hnd).2.1).1 ha
  set f : σ → List σ := fun α => List.replicate (J α) α
  set f' : σ → List σ := fun α => List.replicate ((J + Finsupp.single γ 1 : σ →₀ ℕ) α) α
  have hfs : s.flatMap f' = s.flatMap f := by
    refine List.flatMap_congr fun a ha => ?_
    simp [f, f', Finsupp.single_apply, (hs a ha).ne']
  have hft : t.flatMap f' = t.flatMap f := by
    refine List.flatMap_congr fun a ha => ?_
    simp [f, f', Finsupp.single_apply, (ht a ha).ne]
  have hL : letters J = s.flatMap f ++ (List.replicate (J γ) γ ++ t.flatMap f) := by
    rw [letters, hst, List.flatMap_append, List.flatMap_cons]
  have hL' : letters (J + Finsupp.single γ 1) =
      s.flatMap f ++ (List.replicate (J γ) γ ++ γ :: t.flatMap f) := by
    rw [letters, hst, List.flatMap_append, List.flatMap_cons, hfs, hft]
    simp [List.replicate_succ']
  set T := t.flatMap f
  set pre := s.flatMap f ++ List.replicate (J γ) γ
  have hTnot : ∀ α, ¬ γ < α → α ∉ T := by
    intro α hα hT
    obtain ⟨b, hb, hαb⟩ := List.mem_flatMap.mp hT
    rw [List.eq_of_mem_replicate hαb] at hα
    exact hα (ht b hb)
  have hpnot : ∀ α, γ < α → α ∉ pre := by
    intro α hα hp
    rcases List.mem_append.mp hp with h | h
    · obtain ⟨b, hb, hαb⟩ := List.mem_flatMap.mp h
      rw [List.eq_of_mem_replicate hαb] at hα
      exact lt_asymm hα (hs b hb)
    · rw [List.eq_of_mem_replicate h] at hα
      exact lt_irrefl _ hα
  have hmono : (monomial J (1 : k)) = (pre.map fun a => (X a : MvPolynomial σ k)).prod *
      (T.map fun a => (X a : MvPolynomial σ k)).prod := by
    rw [← prod_letters_X, ← List.prod_append, ← List.map_append, hL, List.append_assoc]
  have hsum : (∑ α, if γ < α then pderiv α (monomial J (1 : k)) * br α γ else 0) =
      (pre.map fun a => (X a : MvPolynomial σ k)).prod *
        ∑ α, pderiv α ((T.map fun a => (X a : MvPolynomial σ k)).prod) * br α γ := by
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun α _ => ?_
    split_ifs with h
    · rw [hmono, Derivation.leibniz, pderiv_prod_eq_zero (hpnot α h), smul_zero, add_zero,
        smul_eq_mul, mul_assoc]
    · rw [pderiv_prod_eq_zero (hTnot α h), zero_mul, mul_zero]
  rw [hsum, word, word, hL, hL', ← List.append_assoc, ← List.append_assoc]
  have key : (pre.map x).prod * (ε * ordSym k x (∑ α, pderiv α ((T.map fun a =>
      (X a : MvPolynomial σ k)).prod) * br α γ)) =
      ε * ordSym k x ((pre.map fun a => (X a : MvPolynomial σ k)).prod *
        ∑ α, pderiv α ((T.map fun a => (X a : MvPolynomial σ k)).prod) * br α γ) := by
    rw [← mul_assoc, ← hc, eps_word_list (k := k) hc hε, mul_assoc, eps_mul hc hε]
  show ((pre ++ T).map x).prod * x γ = ((pre ++ γ :: T).map x).prod + _
  rw [List.map_append, List.prod_append, mul_assoc, word_mul_x hc hε hcomm γ T, mul_add, key]
  congr 1
  simp only [List.map_append, List.map_cons, List.prod_append, List.prod_cons]

/-- Proposition 3.2.3 for an arbitrary polynomial times a generator. -/
lemma ordSym_mul_x (γ : σ) (p : MvPolynomial σ k) :
    ordSym k x p * x γ = ordSym k x (p * X γ) +
      ε * ordSym k x (∑ α, if γ < α then pderiv α p * br α γ else 0) := by
  induction p using MvPolynomial.induction_on' with
  | add p q hp hq =>
    simp only [map_add, add_mul, hp, hq, Finset.sum_add_distrib, ite_add_zero, mul_add]
    abel
  | monomial J c =>
    have h1 : ordSym k x (monomial J 1) * x γ = ordSym k x (monomial J 1 * X γ) +
        ε * ordSym k x (∑ α, if γ < α then pderiv α (monomial J (1 : k)) * br α γ else 0) := by
      rw [ordSym_monomial, one_smul, word_mul_x_insert hc hε hcomm, X, monomial_mul, mul_one,
        ordSym_monomial, one_smul]
    have hJ : (monomial J c : MvPolynomial σ k) = c • monomial J 1 := by
      rw [smul_monomial, smul_eq_mul, mul_one]
    have hs : (∑ α, if γ < α then pderiv α (c • monomial J (1 : k)) * br α γ else 0) =
        c • ∑ α, if γ < α then pderiv α (monomial J (1 : k)) * br α γ else 0 := by
      rw [Finset.smul_sum]
      refine Finset.sum_congr rfl fun α _ => ?_
      split_ifs <;> simp
    rw [hJ, hs]
    simp only [map_smul, smul_mul_assoc, mul_smul_comm, h1, smul_add]

/-- Proposition 3.2.3 against a sorted word. -/
lemma ordSym_mul_sorted (a : MvPolynomial σ k) {w : List σ} (hw : List.Pairwise (· ≤ ·) w) :
    ordSym k x a * (w.map x).prod =
      ordSym k x (a * (w.map fun b => (X b : MvPolynomial σ k)).prod) +
        ε * ordSym k x (skewedBracket br a ((w.map fun b => (X b : MvPolynomial σ k)).prod)) := by
  induction w using List.reverseRecOn with
  | nil => simp [skewedBracket_one]
  | append_singleton w γ ih =>
    have hw' : List.Pairwise (· ≤ ·) w := (List.pairwise_append.mp hw).1
    have hle : ∀ b ∈ w, b ≤ γ := fun b hb =>
      (List.pairwise_append.mp hw).2.2 b hb γ (List.mem_singleton_self γ)
    set W := (w.map fun b => (X b : MvPolynomial σ k)).prod
    have hW : ((w ++ [γ]).map fun b => (X b : MvPolynomial σ k)).prod = W * X γ := by
      simp [W, List.prod_append]
    have hsk : (∑ α, if γ < α then pderiv α (a * W) * br α γ else 0) =
        W * skewedBracket br a (X γ) := by
      rw [skewedBracket_X, Finset.mul_sum]
      refine Finset.sum_congr rfl fun α _ => ?_
      split_ifs with h
      · rw [Derivation.leibniz, pderiv_prod_eq_zero (fun hα => not_le.mpr h (hle α hα)),
          smul_zero, zero_add, smul_eq_mul, mul_assoc]
      · rw [mul_zero]
    rw [hW, List.map_append, List.prod_append, List.map_singleton, List.prod_singleton,
      ← mul_assoc, ih hw', add_mul, ordSym_mul_x hc hε hcomm, hsk, mul_assoc ε,
      ← ordSym_X (k := k) x γ, eps_mul hc hε, skewedBracket_mul_right,
      map_add, mul_add, mul_assoc a, add_assoc]

/-- **Proposition 3.2.3.** The ordered symbol turns the product of `A` into the commutative
product plus `ε` times the skewed bracket: `φ(a) φ(b) = φ(a b) + ε φ(π_<(a, b))`. -/
theorem ordSym_mul (a b : MvPolynomial σ k) :
    ordSym k x a * ordSym k x b = ordSym k x (a * b) + ε * ordSym k x (skewedBracket br a b) := by
  induction b using MvPolynomial.induction_on' with
  | add b b' hb hb' =>
    have : skewedBracket br a (b + b') = skewedBracket br a b + skewedBracket br a b' := by
      rw [← skewedBracketBilin_apply, map_add, skewedBracketBilin_apply, skewedBracketBilin_apply]
    rw [map_add, mul_add, hb, hb', mul_add, map_add, this, map_add, mul_add]
    abel
  | monomial J c =>
    have hJ : (monomial J c : MvPolynomial σ k) =
        c • ((letters J).map fun b => (X b : MvPolynomial σ k)).prod := by
      rw [prod_letters_X, smul_monomial, smul_eq_mul, mul_one]
    have hsm : skewedBracket br a (c • ((letters J).map fun b => (X b : MvPolynomial σ k)).prod) =
        c • skewedBracket br a ((letters J).map fun b => (X b : MvPolynomial σ k)).prod := by
      rw [← skewedBracketBilin_apply, map_smul, skewedBracketBilin_apply]
    rw [ordSym_monomial, word, mul_smul_comm,
      ordSym_mul_sorted hc hε hcomm a (sorted_letters J), hJ, mul_smul_comm, hsm, map_smul,
      map_smul, mul_smul_comm, smul_add]

end Main

end

end PoissonAlgebra
