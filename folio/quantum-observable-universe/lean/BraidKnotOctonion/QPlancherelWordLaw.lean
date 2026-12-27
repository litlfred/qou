import BraidKnotOctonion.QPlancherelWordBound
import BraidKnotOctonion.RSKLetterCounts
import BraidKnotOctonion.WordMoments

/-!
# The shape of a random word and the q-Plancherel measure

Give a word `w` of length `n` over `0, …, m-1` the weight `∏ᵢ (1 - q) q^{wᵢ}`. The total weight is
`(1 - q^m)ⁿ`. For a diagram `μ` with `n` boxes let `wordMass q m μ` be the weight of the words of
insertion shape `μ`. Then `0 ≤ M_{n,q}(μ) - wordMass q m μ ≤ 1 - (1 - q^m)ⁿ`
(`wordMass_le`, `qPlancherel_sub_wordMass_le`): with `m → ∞` the shape of a word of independent
geometric letters has the law `M_{n,q}`.

Reference: V. Féray, P.-L. Méliot, *Asymptotics of q-Plancherel measures*, arXiv 1001.2180v2.
-/

set_option autoImplicit false

open Finset QOU.Mathlib Schensted

namespace QOU.QPlancherelProcess

/-- The weight of a letter. -/
def letterWeight {R : Type*} [CommRing R] (q : R) (a : ℕ) : R := (1 - q) * q ^ a

/-- The weight of a word. -/
def wordWeight {R : Type*} [CommRing R] (q : R) {n m : ℕ} (w : Fin n → Fin m) : R :=
  ∏ i, letterWeight q (w i)

theorem length_letters {n m : ℕ} (w : Fin n → Fin m) : (letters w).length = n := by
  simp [letters]

/-- The insertion shape of a word. -/
noncomputable def wordShape {n m : ℕ} (w : Fin n → Fin m) : Level n :=
  ⟨pShape (letters w), by rw [card_pShape, length_letters]⟩

/-- The weight of the words of a given insertion shape. -/
noncomputable def wordMass {R : Type*} [CommRing R] (q : R) (m : ℕ) {n : ℕ} (μ : Level n) : R :=
  ∑ w : Fin n → Fin m with wordShape w = μ, wordWeight q w

section Ring

variable {R : Type*} [CommRing R]

theorem sum_letterWeight (q : R) (m : ℕ) : ∑ a : Fin m, letterWeight q a = 1 - q ^ m := by
  rw [Fin.sum_univ_eq_sum_range (letterWeight q) m]
  simp only [letterWeight]
  rw [← mul_sum, mul_neg_geom_sum]

/-- The total weight of the words. -/
theorem sum_wordWeight (q : R) (n m : ℕ) :
    ∑ w : Fin n → Fin m, wordWeight q w = (1 - q ^ m) ^ n := by
  rw [← sum_letterWeight]
  exact WordMoments.sum_words_prod (fun a : Fin m => letterWeight q a) n

/-- A sum over words of a function of the shape. -/
theorem sum_words_shape {E : Type*} [AddCommGroup E] [Module R E] (q : R) (n m : ℕ)
    (f : Level n → E) :
    ∑ w : Fin n → Fin m, wordWeight q w • f (wordShape w) = ∑ μ, wordMass q m μ • f μ := by
  rw [← sum_fiberwise univ (wordShape (n := n) (m := m))]
  refine sum_congr rfl fun μ _ => ?_
  rw [wordMass, sum_smul]
  exact sum_congr rfl fun w hw => by rw [(mem_filter.mp hw).2]

theorem sum_wordMass (q : R) (n m : ℕ) :
    ∑ μ : Level n, wordMass q m μ = (1 - q ^ m) ^ n := by
  have h := sum_words_shape q n m fun _ => (1 : R)
  simp only [smul_eq_mul, mul_one] at h
  rw [← h, sum_wordWeight]

end Ring

section Order

variable {A : Type*} [CommRing A] [LinearOrder A] [IsStrictOrderedRing A] {q : A}

theorem letterWeight_nonneg (h0 : 0 < q) (h1 : q < 1) (a : ℕ) : 0 ≤ letterWeight q a :=
  mul_nonneg (sub_nonneg.mpr h1.le) (pow_nonneg h0.le _)

theorem wordWeight_nonneg (h0 : 0 < q) (h1 : q < 1) {n m : ℕ} (w : Fin n → Fin m) :
    0 ≤ wordWeight q w := prod_nonneg fun _ _ => letterWeight_nonneg h0 h1 _

theorem sum_letterWeight_le (h0 : 0 < q) (m : ℕ) : ∑ a : Fin m, letterWeight q a ≤ 1 := by
  rw [sum_letterWeight]
  exact sub_le_self _ (pow_nonneg h0.le _)

/-- Words of insertion shape `μ` weigh at most `M_{n,q}(μ)`. -/
theorem wordMass_le (h0 : 0 < q) (h1 : q < 1) (hq : ∀ k, 0 < k → IsUnit (qnum q k)) (m : ℕ)
    {n : ℕ} (μ : Level n) :
    wordMass q m μ ≤ qPlancherel q μ.1 := by
  refine le_trans (le_of_eq ?_) (sum_words_shape_le h0 h1 hq m μ)
  rw [wordMass]
  refine sum_subtype _ (fun w => ?_) _
  rw [mem_filter, and_iff_right (mem_univ _), wordShape, Subtype.ext_iff]

/-- **The words miss at most `1 - (1 - q^m)ⁿ` of the q-Plancherel weight of a diagram.** -/
-- Ref: [feray-meliot2012] Definition 1
theorem qPlancherel_sub_wordMass_le (h0 : 0 < q) (h1 : q < 1)
    (hq : ∀ k, 0 < k → IsUnit (qnum q k)) (m : ℕ) {n : ℕ} (μ : Level n) :
    qPlancherel q μ.1 - wordMass q m μ ≤ 1 - (1 - q ^ m) ^ n := by
  have ht : ∑ μ : Level n, qPlancherel q μ.1 = 1 := (feray_meliot_proposition_2_1 hq n).2.2
  rw [← sum_wordMass q n m, ← ht, ← sum_sub_distrib]
  exact single_le_sum (f := fun μ : Level n => qPlancherel q μ.1 - wordMass q m μ)
    (fun μ _ => sub_nonneg.mpr (wordMass_le h0 h1 hq m μ)) (mem_univ μ)

end Order

end QOU.QPlancherelProcess
