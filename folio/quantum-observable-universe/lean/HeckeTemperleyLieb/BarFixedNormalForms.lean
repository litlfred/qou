import HeckeTemperleyLieb.HeckeCarrierInstancesAndFormalDischarge

/-!
# Which braid words the bar involution fixes

`H = Hecke K q qi n` is the Iwahori–Hecke algebra on the generators `σ₀, …, σ_{n-1}` over a
commutative ring `K`, with `q · qi = 1` and `σ_i² = (q - qi) σ_i + 1`. The bar involution is
semilinear over an involution `τ` of `K` exchanging `q` and `qi`, and sends `σ_i` to `σ_i⁻¹`.

A braid word is a list of letters `(i, b)`: `σ_i` when `b` is true, `σ_i⁻¹` when `b` is false.

* `bar_word`: the bar involution replaces every letter by its inverse; so
  `bar_word_mul_reverse`: `bar T_w · T_{w reversed} = 1`, that is, `bar T_w = (T_{w⁻¹})⁻¹`.
* `bar_word_fixed`: if the bar involution fixes the image of a braid word of exponent sum `e`,
  then `q ^ (2 e) = 1`. The proof applies the character `σ_i ↦ q`.
* `bar_positive_word_fixed_iff`: when no positive power of `q` is `1`, a positive word (a reduced
  word of `T_w`, for instance) is fixed exactly when it is empty.
* `bar_add_bar`, `bar_kl_generator`: `x + bar x` and `σ_i + qi` are fixed.

Ref: [kazhdan-lusztig1979] §1, the involution of the Hecke algebra.
-/

namespace HeckeTemperleyLieb.BarFixedNormalForms

open QOU.SchurWeyl HeckeCarrierInstancesAndFormalDischarge

variable {K : Type*} [CommRing K] {q qi : K} {n : ℕ}

/-- The image of one letter. -/
def letter (K : Type*) [CommRing K] (q qi : K) (n : ℕ) (l : Fin n × Bool) : Hecke K q qi n :=
  if l.2 then Hecke.σ K q qi n l.1 else Hecke.σInv K q qi n l.1

/-- The image of a braid word. -/
def word (K : Type*) [CommRing K] (q qi : K) (n : ℕ) (w : List (Fin n × Bool)) : Hecke K q qi n :=
  (w.map (letter K q qi n)).prod

/-- The word with every crossing reversed. -/
def flip (w : List (Fin n × Bool)) : List (Fin n × Bool) := w.map fun l => (l.1, !l.2)

/-- The exponent sum (writhe) of a word. -/
def exponentSum (w : List (Fin n × Bool)) : ℤ := (w.map fun l => if l.2 then 1 else -1).sum

/-- The character `σ_i ↦ q` of the Hecke algebra. -/
def character (K : Type*) [CommRing K] (q qi : K) (n : ℕ) : Hecke K q qi n →ₐ[K] K :=
  Hecke.lift K q qi n (fun _ => q)
    (fun _ => by simp only [smul_eq_mul]; ring) (fun _ _ => rfl) (fun _ _ _ => rfl)

theorem character_letter (hqi : q * qi = 1) (l : Fin n × Bool) :
    character K q qi n (letter K q qi n l) =
      ((Units.mk q qi hqi (by rw [mul_comm, hqi]) ^ (if l.2 then (1 : ℤ) else -1) : Kˣ) : K) := by
  obtain ⟨i, b⟩ := l
  have h : character K q qi n (Hecke.σ K q qi n i) = q := Hecke.lift_σ K q qi n _ _ _ _ i
  cases b
  · simp [letter, Hecke.σInv, h]
  · simp [letter, h]

/-- On a braid word the character is `q` to the exponent sum. -/
theorem character_word (hqi : q * qi = 1) (w : List (Fin n × Bool)) :
    character K q qi n (word K q qi n w) =
      ((Units.mk q qi hqi (by rw [mul_comm, hqi]) ^ exponentSum w : Kˣ) : K) := by
  induction w with
  | nil => simp [word, exponentSum]
  | cons l w ih =>
      have hw : word K q qi n (l :: w) = letter K q qi n l * word K q qi n w := by simp [word]
      have he : exponentSum (l :: w) = (if l.2 then 1 else -1) + exponentSum w := by
        simp [exponentSum]
      rw [hw, map_mul, ih, character_letter, he, zpow_add, Units.val_mul]

theorem exponentSum_flip (w : List (Fin n × Bool)) : exponentSum (flip w) = -exponentSum w := by
  induction w with
  | nil => simp [flip, exponentSum]
  | cons l w ih =>
      obtain ⟨i, b⟩ := l
      simp only [flip, exponentSum, List.map_cons, List.sum_cons] at ih ⊢
      rw [ih]
      cases b <;> simp <;> ring

section Bar

variable (hqi : q * qi = 1) (τ : K →+* K) (hτq : τ q = qi) (hτqi : τ qi = q)

theorem bar_letter (l : Fin n × Bool) :
    heckeBarRingHom hqi τ hτq hτqi n (letter K q qi n l) = letter K q qi n (l.1, !l.2) := by
  obtain ⟨i, b⟩ := l
  cases b
  · have : heckeBarRingHom hqi τ hτq hτqi n (Hecke.σInv K q qi n i) = Hecke.σ K q qi n i := by
      rw [Hecke.σInv, map_sub, hecke_bar_ring_hom_sigma, hecke_bar_ring_hom_smul, map_one,
        map_sub, hτq, hτqi, Hecke.σInv, sub_sub, ← add_smul]
      simp
    simpa [letter] using this
  · simp [letter]

/-- The bar involution reverses every crossing of a braid word. -/
theorem bar_word (w : List (Fin n × Bool)) :
    heckeBarRingHom hqi τ hτq hτqi n (word K q qi n w) = word K q qi n (flip w) := by
  simp only [word, flip, map_list_prod, List.map_map]
  congr 1
  exact List.map_congr_left fun l _ => bar_letter hqi τ hτq hτqi l

/-- `bar T_w` is the inverse of the image of the reversed word: `bar T_w = (T_{w⁻¹})⁻¹`. -/
theorem bar_word_mul_reverse (w : List (Fin n × Bool)) :
    heckeBarRingHom hqi τ hτq hτqi n (word K q qi n w) * word K q qi n w.reverse = 1 := by
  rw [bar_word]
  induction w with
  | nil => simp [word, flip]
  | cons l w ih =>
      have hl : letter K q qi n (l.1, !l.2) * letter K q qi n l = 1 := by
        obtain ⟨i, b⟩ := l
        cases b
        · simpa [letter] using Hecke.σ_mul_σInv K q qi n hqi i
        · simpa [letter] using Hecke.σInv_mul_σ K q qi n hqi i
      have h1 : word K q qi n (flip (l :: w)) =
          letter K q qi n (l.1, !l.2) * word K q qi n (flip w) := by simp [word, flip]
      have h2 : word K q qi n (l :: w).reverse =
          word K q qi n w.reverse * letter K q qi n l := by simp [word]
      rw [h1, h2, mul_assoc, ← mul_assoc (word K q qi n (flip w)), ih, one_mul, hl]

/-- **A bar-fixed braid word has `q ^ (2 e) = 1`,** `e` its exponent sum. -/
theorem bar_word_fixed (w : List (Fin n × Bool))
    (h : heckeBarRingHom hqi τ hτq hτqi n (word K q qi n w) = word K q qi n w) :
    Units.mk q qi hqi (by rw [mul_comm, hqi]) ^ (2 * exponentSum w) = 1 := by
  have h1 := congrArg (character K q qi n) h
  rw [bar_word, character_word hqi, character_word hqi, exponentSum_flip] at h1
  have h2 := Units.ext h1
  rw [zpow_neg, inv_eq_iff_mul_eq_one] at h2
  rw [two_mul, zpow_add, h2]

/-- **A positive word is bar-fixed only if it is empty,** when no positive power of `q` is `1`. -/
theorem bar_positive_word_fixed_iff (hq : ∀ k : ℕ, 0 < k → q ^ k ≠ 1) (w : List (Fin n)) :
    heckeBarRingHom hqi τ hτq hτqi n (w.map (Hecke.σ K q qi n)).prod =
      (w.map (Hecke.σ K q qi n)).prod ↔ w = [] := by
  constructor
  · intro h
    have hw : (w.map (Hecke.σ K q qi n)).prod = word K q qi n (w.map fun i => (i, true)) := by
      simp [word, letter, Function.comp_def]
    have he : exponentSum (w.map fun i => (i, true)) = w.length := by
      simp [exponentSum, Function.comp_def]
    rw [hw] at h
    have h1 := bar_word_fixed hqi τ hτq hτqi _ h
    rw [he] at h1
    by_contra hne
    have hpos : 0 < 2 * w.length := by
      have := List.length_pos_iff.mpr hne; omega
    refine hq _ hpos ?_
    have h2 := congrArg (Units.val) h1
    rw [show (2 * (w.length : ℤ)) = ((2 * w.length : ℕ) : ℤ) by push_cast; ring,
      zpow_natCast] at h2
    simpa using h2
  · rintro rfl
    simp

/-- The sum of an element and its bar image is fixed. -/
theorem bar_add_bar (hτ : Function.Involutive τ) (x : Hecke K q qi n) :
    heckeBarRingHom hqi τ hτq hτqi n (x + heckeBarRingHom hqi τ hτq hτqi n x) =
      x + heckeBarRingHom hqi τ hτq hτqi n x := by
  rw [map_add, hecke_bar_ring_hom_involutive hqi τ hτ hτq hτqi n x, add_comm]

/-- The Kazhdan–Lusztig element `σ_i + q⁻¹` is fixed. -/
theorem bar_kl_generator (i : Fin n) :
    heckeBarRingHom hqi τ hτq hτqi n (Hecke.σ K q qi n i + qi • 1) =
      Hecke.σ K q qi n i + qi • 1 := by
  rw [map_add, hecke_bar_ring_hom_sigma, hecke_bar_ring_hom_smul, map_one, hτqi, Hecke.σInv,
    sub_smul]
  abel

/-- **Bar-fixed normal forms.** Assume no positive power of `q` is `1`. Then (1) the bar
involution sends the image of a braid word to the inverse of the image of the reversed word;
(2) a braid word that it fixes has exponent sum `0`; (3) a positive word is fixed only if it is
empty; (4) `x + bar x` and `σ_i + q⁻¹` are fixed. -/
theorem bar_fixed_normal_forms (hτ : Function.Involutive τ)
    (hq : ∀ k : ℕ, 0 < k → q ^ k ≠ 1) :
    (∀ w : List (Fin n × Bool),
      heckeBarRingHom hqi τ hτq hτqi n (word K q qi n w) * word K q qi n w.reverse = 1) ∧
    (∀ w : List (Fin n × Bool),
      heckeBarRingHom hqi τ hτq hτqi n (word K q qi n w) = word K q qi n w →
        exponentSum w = 0) ∧
    (∀ w : List (Fin n),
      heckeBarRingHom hqi τ hτq hτqi n (w.map (Hecke.σ K q qi n)).prod =
        (w.map (Hecke.σ K q qi n)).prod ↔ w = []) ∧
    (∀ x : Hecke K q qi n,
      heckeBarRingHom hqi τ hτq hτqi n (x + heckeBarRingHom hqi τ hτq hτqi n x) =
        x + heckeBarRingHom hqi τ hτq hτqi n x) ∧
    (∀ i : Fin n, heckeBarRingHom hqi τ hτq hτqi n (Hecke.σ K q qi n i + qi • 1) =
      Hecke.σ K q qi n i + qi • 1) := by
  refine ⟨bar_word_mul_reverse hqi τ hτq hτqi, fun w h => ?_,
    bar_positive_word_fixed_iff hqi τ hτq hτqi hq, bar_add_bar hqi τ hτq hτqi hτ,
    bar_kl_generator hqi τ hτq hτqi⟩
  have h1 := bar_word_fixed hqi τ hτq hτqi w h
  by_contra hne
  have h2 := pow_natAbs_eq_one.mpr h1
  refine hq (2 * exponentSum w).natAbs (by omega) ?_
  simpa using congrArg Units.val h2

end Bar

end HeckeTemperleyLieb.BarFixedNormalForms
