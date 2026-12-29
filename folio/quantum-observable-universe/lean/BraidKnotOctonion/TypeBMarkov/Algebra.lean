import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.FreeAlgebra
import Mathlib.Algebra.Algebra.Subalgebra.Lattice
import Mathlib.Tactic

/-!
# The Hecke algebras of type `B`

`H P S` is the algebra with the generators `gen i`, for `i` in the set `S` of natural numbers, and
the relations of the braid groups of type `B`. The generator `0` is `t`, and the generator `i ≥ 1`
is `g_i`. The quadratic relations are `t² = c t + d` and `g_i² = a g_i + b`, with `b` invertible. For
`a = q - 1`, `b = q`, `c = Q - 1`, `d = Q` these are the relations of Geck and Lambropoulou. The
set `{i | i < n}` gives their algebra `H_n`, and the set of all numbers gives the union `H` of all
`H_n`.

* `IsFamily P S s`: the elements `s i` satisfy the relations, as far as the indices lie in `S`.
* `lift`: the universal property.
* `word s n j`: the product of the first `j` factors of `… g₁ t g₁ … g_n`, read from the right:
  `1`, `g_n`, `g_{n-1} g_n`, …, `t g₁ … g_n`, …, `g_n … g₁ t g₁ … g_n`.
* `IsFamily.mul_word_…`: the product of a generator with such a word. The word `j` with
  `j ≤ 2 n + 1` run through representatives of the cosets of `H_n` in `H_{n+1}`.

-- Ref: [geck-lambropoulou-2004] arXiv:math/0405508, §§1–2.
-/

set_option autoImplicit false

namespace TypeBMarkov

/-- The parameters of the quadratic relations `t² = c t + d` and `g_i² = a g_i + b`. -/
structure Params (R : Type*) [CommRing R] where
  /-- The coefficient of `g_i` in `g_i²`. -/
  a : R
  /-- The constant term of `g_i²`. -/
  b : Rˣ
  /-- The coefficient of `t` in `t²`. -/
  c : R
  /-- The constant term of `t²`. -/
  d : R

variable {R : Type*} [CommRing R] (P : Params R)

/-- The coefficient of the generator `i` in its square. -/
def Params.lin (i : ℕ) : R := if i = 0 then P.c else P.a

/-- The constant term of the square of the generator `i`. -/
def Params.const (i : ℕ) : R := if i = 0 then P.d else P.b

variable {A : Type*} [Ring A] [Algebra R A]

/-- **The relations of the Hecke algebra of type `B`**, for the indices in `S`. -/
structure IsFamily (S : Set ℕ) (s : ℕ → A) : Prop where
  quad : ∀ i ∈ S, s i * s i = P.lin i • s i + P.const i • 1
  braid : ∀ i, i + 1 ∈ S → i + 2 ∈ S →
    s (i + 1) * s (i + 2) * s (i + 1) = s (i + 2) * s (i + 1) * s (i + 2)
  braid0 : 0 ∈ S → 1 ∈ S → s 0 * s 1 * s 0 * s 1 = s 1 * s 0 * s 1 * s 0
  comm : ∀ i j, i + 2 ≤ j → i ∈ S → j ∈ S → s i * s j = s j * s i

/-- The defining relations, on the free algebra. -/
inductive Rel (S : Set ℕ) : FreeAlgebra R ℕ → FreeAlgebra R ℕ → Prop
  | zero (i : ℕ) (hi : i ∉ S) : Rel S (FreeAlgebra.ι R i) 0
  | quad (i : ℕ) (hi : i ∈ S) : Rel S (FreeAlgebra.ι R i * FreeAlgebra.ι R i)
      (P.lin i • FreeAlgebra.ι R i + P.const i • 1)
  | braid (i : ℕ) (h1 : i + 1 ∈ S) (h2 : i + 2 ∈ S) :
      Rel S (FreeAlgebra.ι R (i + 1) * FreeAlgebra.ι R (i + 2) * FreeAlgebra.ι R (i + 1))
        (FreeAlgebra.ι R (i + 2) * FreeAlgebra.ι R (i + 1) * FreeAlgebra.ι R (i + 2))
  | braid0 (h0 : 0 ∈ S) (h1 : 1 ∈ S) :
      Rel S (FreeAlgebra.ι R 0 * FreeAlgebra.ι R 1 * FreeAlgebra.ι R 0 * FreeAlgebra.ι R 1)
        (FreeAlgebra.ι R 1 * FreeAlgebra.ι R 0 * FreeAlgebra.ι R 1 * FreeAlgebra.ι R 0)
  | comm (i j : ℕ) (h : i + 2 ≤ j) (hi : i ∈ S) (hj : j ∈ S) :
      Rel S (FreeAlgebra.ι R i * FreeAlgebra.ι R j) (FreeAlgebra.ι R j * FreeAlgebra.ι R i)

/-- **The Hecke algebra of type `B`** with the generators in `S`. -/
abbrev H (S : Set ℕ) : Type _ := RingQuot (Rel P S)

/-- The projection from the free algebra. -/
def proj (S : Set ℕ) : FreeAlgebra R ℕ →ₐ[R] H P S := RingQuot.mkAlgHom R (Rel P S)

/-- The generators; the generator is `0` if its index is not in `S`. -/
def gen (S : Set ℕ) (i : ℕ) : H P S := proj P S (FreeAlgebra.ι R i)

theorem proj_surjective (S : Set ℕ) : Function.Surjective (proj P S) :=
  RingQuot.mkAlgHom_surjective R _

theorem gen_eq_zero {S : Set ℕ} {i : ℕ} (hi : i ∉ S) : gen P S i = 0 :=
  (RingQuot.mkAlgHom_rel R (Rel.zero i hi)).trans (map_zero _)

theorem gen_isFamily (S : Set ℕ) : IsFamily P S (gen P S) where
  quad i hi := by
    have := RingQuot.mkAlgHom_rel R (Rel.quad (P := P) i hi)
    simp only [map_mul, map_add, map_smul, map_one] at this
    exact this
  braid i h1 h2 := by
    have := RingQuot.mkAlgHom_rel R (Rel.braid (P := P) i h1 h2)
    simp only [map_mul] at this
    exact this
  braid0 h0 h1 := by
    have := RingQuot.mkAlgHom_rel R (Rel.braid0 (P := P) h0 h1)
    simp only [map_mul] at this
    exact this
  comm i j h hi hj := by
    have := RingQuot.mkAlgHom_rel R (Rel.comm (P := P) i j h hi hj)
    simp only [map_mul] at this
    exact this

variable {P}

/-- **The universal property.** -/
def lift {S : Set ℕ} {s : ℕ → A} (hs : IsFamily P S s) (h0 : ∀ i ∉ S, s i = 0) : H P S →ₐ[R] A :=
  RingQuot.liftAlgHom R ⟨FreeAlgebra.lift R s, by
    intro x y h
    induction h with
    | zero i hi => rw [FreeAlgebra.lift_ι_apply, map_zero, h0 i hi]
    | quad i hi =>
      simp only [map_mul, map_add, map_smul, map_one, FreeAlgebra.lift_ι_apply, hs.quad i hi]
    | braid i h1 h2 => simp only [map_mul, FreeAlgebra.lift_ι_apply, hs.braid i h1 h2]
    | braid0 h0 h1 => simp only [map_mul, FreeAlgebra.lift_ι_apply, hs.braid0 h0 h1]
    | comm i j h hi hj => simp only [map_mul, FreeAlgebra.lift_ι_apply, hs.comm i j h hi hj]⟩

theorem lift_proj {S : Set ℕ} {s : ℕ → A} (hs : IsFamily P S s) (h0 : ∀ i ∉ S, s i = 0)
    (w : FreeAlgebra R ℕ) : lift hs h0 (proj P S w) = FreeAlgebra.lift R s w :=
  RingQuot.liftAlgHom_mkAlgHom_apply R _ _ _

@[simp] theorem lift_gen {S : Set ℕ} {s : ℕ → A} (hs : IsFamily P S s) (h0 : ∀ i ∉ S, s i = 0)
    (i : ℕ) : lift hs h0 (gen P S i) = s i := by
  rw [gen, lift_proj, FreeAlgebra.lift_ι_apply]

/-- Induction on an element of `H P S`: it is enough to pass from `x` to `gen i * x`. -/
theorem induction_left {S : Set ℕ} {p : H P S → Prop} (h1 : p 1) (ha : ∀ x y, p x → p y → p (x + y))
    (hr : ∀ (r : R) x, p x → p (r • x)) (hg : ∀ i ∈ S, ∀ x, p x → p (gen P S i * x)) (x : H P S) :
    p x := by
  have key : ∀ w : FreeAlgebra R ℕ, ∀ x, p x → p (proj P S w * x) := by
    intro w
    induction w using FreeAlgebra.induction with
    | grade0 r =>
      intro x hx
      rw [AlgHom.commutes, ← Algebra.smul_def]
      exact hr r x hx
    | grade1 i =>
      intro x hx
      by_cases hi : i ∈ S
      · exact hg i hi x hx
      · change p (gen P S i * x)
        rw [gen_eq_zero P hi, zero_mul, ← zero_smul R (1 : H P S)]
        exact hr 0 1 h1
    | mul a b iha ihb =>
      intro x hx
      rw [map_mul, mul_assoc]
      exact iha _ (ihb x hx)
    | add a b iha ihb =>
      intro x hx
      rw [map_add, add_mul]
      exact ha _ _ (iha x hx) (ihb x hx)
  obtain ⟨w, rfl⟩ := proj_surjective P S x
  rw [← mul_one (proj P S w)]
  exact key w 1 h1

theorem algHom_ext {S : Set ℕ} {f g : H P S →ₐ[R] A} (h : ∀ i ∈ S, f (gen P S i) = g (gen P S i)) :
    f = g := by
  refine AlgHom.ext fun x => ?_
  induction x using induction_left with
  | h1 => rw [map_one, map_one]
  | ha x y hx hy => rw [map_add, map_add, hx, hy]
  | hr r x hx => rw [map_smul, map_smul, hx]
  | hg i hi x hx => rw [map_mul, map_mul, hx, h i hi]

theorem IsFamily.mono {S S' : Set ℕ} {s : ℕ → A} (hs : IsFamily P S s) (h : S' ⊆ S) :
    IsFamily P S' s :=
  ⟨fun i hi => hs.quad i (h hi), fun i h1 h2 => hs.braid i (h h1) (h h2),
    fun h0 h1 => hs.braid0 (h h0) (h h1), fun i j hij hi hj => hs.comm i j hij (h hi) (h hj)⟩

theorem IsFamily.congr {S : Set ℕ} {s s' : ℕ → A} (hs : IsFamily P S s) (h : ∀ i ∈ S, s' i = s i) :
    IsFamily P S s' where
  quad i hi := by rw [h i hi, hs.quad i hi]
  braid i h1 h2 := by rw [h _ h1, h _ h2, hs.braid i h1 h2]
  braid0 h0 h1 := by rw [h _ h0, h _ h1, hs.braid0 h0 h1]
  comm i j hij hi hj := by rw [h _ hi, h _ hj, hs.comm i j hij hi hj]

variable (P)

/-- The map from `H_n` to `H_m` for `n ≤ m`. -/
def incl {n m : ℕ} (h : n ≤ m) : H P {i | i < n} →ₐ[R] H P {i | i < m} :=
  lift (s := fun i => if i < n then gen P {i | i < m} i else 0)
    (((gen_isFamily P {i | i < m}).mono fun _ hi => lt_of_lt_of_le hi h).congr
      fun _ hi => if_pos hi) fun _ hi => if_neg hi

variable {P}

theorem incl_gen {n m : ℕ} (h : n ≤ m) {i : ℕ} (hi : i < n) :
    incl P h (gen P {i | i < n} i) = gen P {i | i < m} i := by
  rw [incl, lift_gen, if_pos hi]

/-! ### The words that represent the cosets -/

/-- The product of the first `j` factors of `… g₁ t g₁ … g_n`, from the right. -/
def word (s : ℕ → A) (n : ℕ) : ℕ → A
  | 0 => 1
  | j + 1 => s (n - j + (j - n)) * word s n j

theorem word_succ_low (s : ℕ → A) {n i j : ℕ} (h : j + i = n) :
    word s n (j + 1) = s i * word s n j := by
  rw [word]
  congr 2
  omega

theorem word_succ_high (s : ℕ → A) {n i j : ℕ} (h : j = n + i) :
    word s n (j + 1) = s i * word s n j := by
  rw [word]
  congr 2
  omega

/-- A word for `n + 1` is a word for `n` times the last generator. -/
theorem word_last (s : ℕ → A) (n : ℕ) {j : ℕ} (hj : j ≤ 2 * n + 1) :
    word s (n + 1) (j + 1) = word s n j * s (n + 1) := by
  induction j with
  | zero => simp [word]
  | succ j ih =>
    rw [word, ih (by omega), word, mul_assoc]
    congr 2
    omega

theorem map_word {B : Type*} [Ring B] [Algebra R B] (f : A →ₐ[R] B) (s : ℕ → A) (n j : ℕ) :
    f (word s n j) = word (fun i => f (s i)) n j := by
  induction j with
  | zero => exact map_one f
  | succ j ih => rw [word, word, map_mul, ih]

theorem word_congr {s s' : ℕ → A} {n j : ℕ} (hj : j ≤ 2 * n + 1) (h : ∀ i ≤ n, s i = s' i) :
    word s n j = word s' n j := by
  induction j with
  | zero => rfl
  | succ j ih => rw [word, word, ih (by omega), h _ (by omega)]

namespace IsFamily

variable {S : Set ℕ} {s : ℕ → A} {n : ℕ}

theorem mul_mul_self (hs : IsFamily P S s) {i : ℕ} (hi : i ∈ S) (x : A) :
    s i * (s i * x) = P.lin i • (s i * x) + P.const i • x := by
  rw [← mul_assoc, hs.quad i hi, add_mul, smul_mul_assoc, smul_mul_assoc, one_mul]

theorem commute (hs : IsFamily P S s) {i j : ℕ} (hij : i + 2 ≤ j ∨ j + 2 ≤ i) (hi : i ∈ S)
    (hj : j ∈ S) : Commute (s i) (s j) :=
  hij.elim (fun h => hs.comm i j h hi hj) fun h => (hs.comm j i h hj hi).symm

variable (hs : IsFamily P S s) (hS : ∀ i ≤ n, i ∈ S)
include hs hS

/-- A generator commutes with the words that only have generators of much larger index. -/
theorem mul_word_low {i j : ℕ} (h : j + i < n) : s i * word s n j = word s n j * s i := by
  induction j with
  | zero => rw [word, mul_one, one_mul]
  | succ j ih =>
    have := hs.commute (i := i) (j := n - j + (j - n)) (by omega) (hS _ (by omega))
      (hS _ (by omega))
    rw [word, ← mul_assoc, this.eq, mul_assoc, ih (by omega), mul_assoc]

/-- A generator passes a word that has its two neighbours, and its index goes down by one. -/
theorem mul_word_mid {i j : ℕ} (h1 : n + 1 < j + i) (h2 : j < n + i) (hi : i ≤ n) :
    s i * word s n j = word s n j * s (i - 1) := by
  induction j with
  | zero => omega
  | succ j ih =>
    by_cases h : j + i = n + 1
    · obtain ⟨j, rfl⟩ : ∃ k, j = k + 1 := ⟨j - 1, by omega⟩
      obtain ⟨i, rfl⟩ : ∃ k, i = k + 2 := ⟨i - 2, by omega⟩
      have hl := hs.mul_word_low hS (i := i + 1) (j := j) (by omega)
      rw [word_succ_low s (i := i + 1) (by omega), word_succ_low s (i := i + 2) (by omega),
        show i + 2 - 1 = i + 1 from rfl, mul_assoc, mul_assoc, ← hl]
      simp only [← mul_assoc]
      rw [hs.braid i (hS _ (by omega)) (hS _ (by omega))]
    · have := hs.commute (i := i) (j := n - j + (j - n)) (by omega) (hS _ (by omega))
        (hS _ (by omega))
      rw [word, ← mul_assoc, this.eq, mul_assoc, ih (by omega) (by omega), mul_assoc]

/-- A generator commutes with the long words. -/
theorem mul_word_high {i j : ℕ} (h : n + i + 1 < j) (hj : j ≤ 2 * n + 1) :
    s i * word s n j = word s n j * s i := by
  induction j with
  | zero => omega
  | succ j ih =>
    by_cases h' : j = n + i + 1
    · subst h'
      rw [word_succ_high s (i := i + 1) (by omega)]
      by_cases hi : i = 0
      · subst hi
        obtain ⟨n, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
        have hl := hs.mul_word_low hS (i := 0) (j := n) (by omega)
        rw [word_succ_high s (i := 0) (by omega), show n + 1 + 0 = n + 1 from rfl,
          word_succ_low s (i := 1) rfl]
        simp only [mul_assoc]
        rw [← hl]
        simp only [← mul_assoc]
        rw [hs.braid0 (hS _ (by omega)) (hS _ (by omega))]
      · obtain ⟨i, rfl⟩ : ∃ k, i = k + 1 := ⟨i - 1, by omega⟩
        have hl := hs.mul_word_mid hS (i := i + 2) (j := n + (i + 1)) (by omega) (by omega)
          (by omega)
        rw [word_succ_high s (i := i + 1) (by omega), mul_assoc, mul_assoc,
          show s (i + 1) = s (i + 2 - 1) from rfl, ← hl]
        simp only [← mul_assoc]
        rw [show i + 2 - 1 = i + 1 from rfl, show i + 1 + 1 = i + 2 from rfl,
          hs.braid i (hS _ (by omega)) (hS _ (by omega))]
    · have := hs.commute (i := i) (j := n - j + (j - n)) (by omega) (hS _ (by omega))
        (hS _ (by omega))
      rw [word, ← mul_assoc, this.eq, mul_assoc, ih (by omega) (by omega), mul_assoc]

end IsFamily

end TypeBMarkov
