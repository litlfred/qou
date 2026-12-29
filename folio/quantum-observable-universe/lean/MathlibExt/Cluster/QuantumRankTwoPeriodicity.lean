import Mathlib.Algebra.Algebra.Subalgebra.Basic
import Mathlib.Tactic

/-!
# Periodicity of the quantum rank-two recursion (Fock–Goncharov, Lemma 3.9)

Let `q` be a scalar and `X : ℤ → Aˣ` a sequence of units of a ring `A` with

* `X (m-1) * X (m+1) = 1 + q^c X m` for `m` even,
* `X (m-1) * X (m+1) = (1 + q X m)(1 + q^3 X m) ⋯ (1 + q^(2c-1) X m)` for `m` odd,
* `X 1 * X 2 = q^(2c) X 2 * X 1`.

For the finite types `A₁ × A₁`, `A₂`, `B₂`, `G₂` (`c = 0, 1, 2, 3`, Coxeter number
`h = 2, 3, 4, 6`) the sequence has period `h + 2` (`periodic`).

`A` is any ring that is an algebra over a commutative ring: no field, no specialisation of `q` and
no hypothesis that `q` is a unit are used. The skew field of the source is the case in which every
nonzero element is a unit.

## Two corrections to the printed text

* The source prints the commutation relation as `q^(-2c) Xᵢ Xᵢ₊₁ = q^(2c) Xᵢ₊₁ Xᵢ`, that is, with
  exponent `4c`. The formulas in its own proof (`X₁ X₂ X₅ = q²(…)` for `B₂`) hold with exponent `2c`
  and not with `4c`; `2c` is used here.
* For `c = 0` the printed recursion (60) has the factor `1 + X m` for `m` even, but the proof
  takes both exponents to be `0` ("then `b = c = 0`"). With the printed factor the sequence is not
  periodic (`printed_c_zero_not_periodic`). `evenFactor` is therefore `1` for `c = 0`.

## Method

The commutation relation passes to all neighbours (`IsYSystem.comm_all`). For `c = 2, 3` the terms
of odd index are compared by running the recursion forwards and backwards from one pair `(a, b)`
until the two meet, which keeps every expression a Laurent polynomial in `a, b`; the terms of even
index follow because they are determined by their two neighbours.

## References

* V. V. Fock, A. B. Goncharov, *Cluster ensembles, quantization and the dilogarithm*,
  Ann. Sci. ÉNS 42 (2009), eq. (60) and Lemma 3.9. [fock-goncharov2009]
-/

namespace MathlibExt.Cluster.QuantumRankTwo

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- The factor at an even index: `1 + q^c x`, and `1` in type `A₁ × A₁` (`c = 0`). -/
def evenFactor (q : R) : ℕ → A → A
  | 0, _ => 1
  | c + 1, x => 1 + q ^ (c + 1) • x

/-- The factor at an odd index: `(1 + q x)(1 + q³ x) ⋯ (1 + q^(2c-1) x)`. -/
def oddFactor (q : R) : ℕ → A → A
  | 0, _ => 1
  | c + 1, x => oddFactor q c x * (1 + q ^ (2 * c + 1) • x)

/-- The Coxeter number of the Cartan matrix `(2, -1; -c, 2)` of finite type
(`A₁ × A₁`, `A₂`, `B₂`, `G₂`); `0` outside finite type. -/
def coxeterNumber : ℕ → ℕ
  | 0 => 2
  | 1 => 3
  | 2 => 4
  | 3 => 6
  | _ => 0

/-- The quantum recursion (60) of Fock and Goncharov, with its commutation relation. -/
structure IsYSystem (q : R) (c : ℕ) (X : ℤ → Aˣ) : Prop where
  even : ∀ m : ℤ, Even m → (X (m - 1) : A) * X (m + 1) = evenFactor q c (X m : A)
  odd : ∀ m : ℤ, Odd m → (X (m - 1) : A) * X (m + 1) = oddFactor q c (X m : A)
  comm : (X 1 : A) * X 2 = q ^ (2 * c) • ((X 2 : A) * X 1)

theorem evenFactor_commute (q : R) (c : ℕ) (x : A) : Commute x (evenFactor q c x) := by
  cases c with
  | zero => exact Commute.one_right x
  | succ c => exact (Commute.one_right x).add_right ((Commute.refl x).smul_right _)

theorem oddFactor_commute (q : R) (c : ℕ) (x : A) : Commute x (oddFactor q c x) := by
  induction c with
  | zero => exact Commute.one_right x
  | succ c ih =>
    exact ih.mul_right ((Commute.one_right x).add_right ((Commute.refl x).smul_right _))

/-- If `a b = s b a` and `a x` commutes with `b`, then `b x = s x b`. -/
theorem comm_forward (s : R) (a b x : Aˣ) (h : (a : A) * b = s • ((b : A) * a))
    (hc : Commute (b : A) ((a : A) * x)) : (b : A) * x = s • ((x : A) * b) := by
  apply a.isUnit.mul_left_cancel
  calc (a : A) * (b * x) = s • (b * (a * x)) := by
        rw [← mul_assoc, h, smul_mul_assoc, mul_assoc]
    _ = a * (s • ((x : A) * b)) := by rw [hc.eq, mul_smul_comm, mul_assoc]

/-- If `b x = s x b` and `a x` commutes with `b`, then `a b = s b a`. -/
theorem comm_backward (s : R) (a b x : Aˣ) (h : (b : A) * x = s • ((x : A) * b))
    (hc : Commute (b : A) ((a : A) * x)) : (a : A) * b = s • ((b : A) * a) := by
  apply x.isUnit.mul_right_cancel
  calc (a : A) * b * x = s • (a * x * b) := by
        rw [mul_assoc, h, mul_smul_comm, mul_assoc]
    _ = s • ((b : A) * a) * x := by rw [← hc.eq, smul_mul_assoc, mul_assoc]

variable {q : R} {c : ℕ} {X : ℤ → Aˣ}

theorem IsYSystem.commute_mid (h : IsYSystem q c X) (m : ℤ) :
    Commute (X m : A) ((X (m - 1) : A) * X (m + 1)) := by
  rcases Int.even_or_odd m with hm | hm
  · rw [h.even m hm]; exact evenFactor_commute q c _
  · rw [h.odd m hm]; exact oddFactor_commute q c _

/-- The commutation relation holds for every pair of neighbours. -/
theorem IsYSystem.comm_all (h : IsYSystem q c X) (m : ℤ) :
    (X m : A) * X (m + 1) = q ^ (2 * c) • ((X (m + 1) : A) * X m) := by
  induction m using Int.inductionOn' (b := 1) with
  | zero => exact h.comm
  | succ k _ ih =>
    have hc := h.commute_mid (k + 1)
    rw [add_sub_cancel_right] at hc
    exact comm_forward _ _ _ _ ih hc
  | pred k _ ih =>
    have hc := h.commute_mid k
    have := comm_backward _ _ _ _ ih hc
    rwa [sub_add_cancel]

/-! ## Rewriting in Laurent monomials `b^i a^j` -/

section Laurent

variable {p s t : R} {a a' b b' : A}

/-- `a b = s b a` and `s t = 1`, with two-sided inverses `a'`, `b'`. -/
structure LaurentPair (s t : R) (a a' b b' : A) : Prop where
  st : s * t = 1
  aa' : a * a' = 1
  a'a : a' * a = 1
  bb' : b * b' = 1
  b'b : b' * b = 1
  ab : a * b = s • (b * a)

namespace LaurentPair

theorem ab' (L : LaurentPair s t a a' b b') : a * b' = t • (b' * a) := by
  have : b' * (a * b) * b' = s • (a * b') := by
    rw [L.ab, mul_smul_comm, ← mul_assoc, L.b'b, one_mul, smul_mul_assoc]
  rw [mul_assoc, mul_assoc, L.bb', mul_one] at this
  rw [this, smul_smul, mul_comm t, L.st, one_smul]

theorem a'b (L : LaurentPair s t a a' b b') : a' * b = t • (b * a') := by
  have : a' * (a * b) * a' = s • (a' * b) := by
    rw [L.ab, mul_smul_comm, smul_mul_assoc, mul_assoc, mul_assoc, L.aa', mul_one]
  rw [← mul_assoc, L.a'a, one_mul] at this
  rw [this, smul_smul, mul_comm t, L.st, one_smul]

theorem a'b' (L : LaurentPair s t a a' b b') : a' * b' = s • (b' * a') := by
  have : a' * (a * b') * a' = t • (a' * b') := by
    rw [L.ab', mul_smul_comm, smul_mul_assoc, mul_assoc, mul_assoc, L.aa', mul_one]
  rw [← mul_assoc, L.a'a, one_mul] at this
  rw [this, smul_smul, L.st, one_smul]

theorem assoc_ab (L : LaurentPair s t a a' b b') (z : A) : a * (b * z) = s • (b * (a * z)) := by
  rw [← mul_assoc, L.ab, smul_mul_assoc, mul_assoc]
theorem assoc_ab' (L : LaurentPair s t a a' b b') (z : A) :
    a * (b' * z) = t • (b' * (a * z)) := by
  rw [← mul_assoc, L.ab', smul_mul_assoc, mul_assoc]
theorem assoc_a'b (L : LaurentPair s t a a' b b') (z : A) :
    a' * (b * z) = t • (b * (a' * z)) := by
  rw [← mul_assoc, L.a'b, smul_mul_assoc, mul_assoc]
theorem assoc_a'b' (L : LaurentPair s t a a' b b') (z : A) :
    a' * (b' * z) = s • (b' * (a' * z)) := by
  rw [← mul_assoc, L.a'b', smul_mul_assoc, mul_assoc]
theorem assoc_aa' (L : LaurentPair s t a a' b b') (z : A) : a * (a' * z) = z := by
  rw [← mul_assoc, L.aa', one_mul]
theorem assoc_a'a (L : LaurentPair s t a a' b b') (z : A) : a' * (a * z) = z := by
  rw [← mul_assoc, L.a'a, one_mul]
theorem assoc_bb' (L : LaurentPair s t a a' b b') (z : A) : b * (b' * z) = z := by
  rw [← mul_assoc, L.bb', one_mul]
theorem assoc_b'b (L : LaurentPair s t a a' b b') (z : A) : b' * (b * z) = z := by
  rw [← mul_assoc, L.b'b, one_mul]

end LaurentPair

/-- Expand in the monomials `b^i a^j`, then compare coefficients using `q p = 1`. -/
macro "laurent" L:term : tactic => `(tactic|
  (simp only [mul_add, add_mul, mul_one, one_mul, smul_add, smul_smul, smul_mul_assoc,
      mul_smul_comm, mul_assoc, ($L).ab, ($L).ab', ($L).a'b, ($L).a'b', ($L).aa', ($L).a'a,
      ($L).bb', ($L).b'b, ($L).assoc_ab, ($L).assoc_ab', ($L).assoc_a'b, ($L).assoc_a'b',
      ($L).assoc_aa', ($L).assoc_a'a, ($L).assoc_bb', ($L).assoc_b'b]
   match_scalars <;> grind))

/-- Type `A₂`: one step forwards twice and backwards twice from `(a, b)` give the same term. -/
theorem core_one (hqp : q * p = 1) (L : LaurentPair (q ^ 2) (p ^ 2) a a' b b') :
    b' * (1 + q • (a' * (1 + q • b))) = (1 + q • ((1 + q • a) * b')) * a' := by
  laurent L

/-- Type `B₂`: the forward term `x₃` times the backward term `y₁` is `1 + q² x₄`. -/
theorem core_two (hqp : q * p = 1) (L : LaurentPair (q ^ 4) (p ^ 4) a a' b b') {x₃ : A}
    (h₃ : x₃ = a' * (1 + q ^ 2 • b)) :
    x₃ * ((1 + q ^ 2 • ((1 + q • a) * (1 + q ^ 3 • a) * b')) * a')
      = 1 + q ^ 2 • (b' * ((1 + q • x₃) * (1 + q ^ 3 • x₃))) := by
  subst h₃
  laurent L

/-- Type `G₂`: the term `x₅` as a Laurent polynomial. -/
def g2Mid (q p : R) (a a' b b' : A) : A :=
  p ^ 3 • (b' * a) + (q ^ 2 + 1 + p ^ 2) • b' + (q ^ 5 + q ^ 3 + q) • (b' * a')
    + q ^ 6 • (b' * (a' * a')) + (q ^ 2 + 1 + p ^ 2) • a' + (p ^ 3 + q ^ 3) • (a' * a')
    + p ^ 6 • (b * (a' * a'))

theorem core_three_forward (hqp : q * p = 1) (L : LaurentPair (q ^ 6) (p ^ 6) a a' b b') {x₃ : A}
    (h₃ : x₃ = a' * (1 + q ^ 3 • b)) :
    x₃ * g2Mid q p a a' b b'
      = 1 + q ^ 3 • (b' * ((1 + q • x₃) * (1 + q ^ 3 • x₃) * (1 + q ^ 5 • x₃))) := by
  subst h₃
  unfold g2Mid
  laurent L

set_option maxHeartbeats 2000000 in
theorem core_three_backward (hqp : q * p = 1) (L : LaurentPair (q ^ 6) (p ^ 6) a a' b b')
    {x₀ y₁ : A} (h₀ : x₀ = (1 + q • a) * (1 + q ^ 3 • a) * (1 + q ^ 5 • a) * b')
    (h₁ : y₁ = (1 + q ^ 3 • x₀) * a') :
    g2Mid q p a a' b b' * y₁ * x₀
      = x₀ + q ^ 3 • ((1 + q • y₁) * (1 + q ^ 3 • y₁) * (1 + q ^ 5 • y₁)) := by
  subst h₁ h₀
  unfold g2Mid
  laurent L

end Laurent

/-! ## Periodicity -/

/-- Two neighbours of a solution form a Laurent pair. -/
theorem IsYSystem.laurentPair (h : IsYSystem q c X) {p : R} (hqp : q * p = 1) (m : ℤ) :
    LaurentPair (q ^ (2 * c)) (p ^ (2 * c)) (X m : A) ((X m)⁻¹ : Aˣ) (X (m + 1) : A)
      ((X (m + 1))⁻¹ : Aˣ) where
  st := by rw [← mul_pow, hqp, one_pow]
  aa' := Units.mul_inv _
  a'a := Units.inv_mul _
  bb' := Units.mul_inv _
  b'b := Units.inv_mul _
  ab := h.comm_all m

theorem next_eq {x z : Aˣ} {P : A} (h : (x : A) * z = P) : (z : A) = ((x⁻¹ : Aˣ) : A) * P := by
  rw [← h, Units.inv_mul_cancel_left]

theorem prev_eq {x z : Aˣ} {P : A} (h : (x : A) * z = P) : (x : A) = P * ((z⁻¹ : Aˣ) : A) := by
  rw [← h, Units.mul_inv_cancel_right]

/-- For `c ≥ 1`, periodicity at the odd indices gives it at the even ones (even period). -/
theorem IsYSystem.even_of_odd (h : IsYSystem q (c + 1) X) (hq : IsUnit q) {T : ℤ} (hT : Even T)
    (ho : ∀ m, Odd m → X (m + T) = X m) (m : ℤ) : X (m + T) = X m := by
  rcases Int.even_or_odd m with hm | hm
  · have e₁ := h.even m hm
    have e₂ := h.even (m + T) (hm.add hT)
    rw [show m + T - 1 = m - 1 + T by ring, show m + T + 1 = m + 1 + T by ring,
      ho _ (hm.sub_odd odd_one), ho _ (hm.add_odd odd_one), e₁] at e₂
    simp only [evenFactor, add_right_inj] at e₂
    exact Units.ext ((hq.pow (c + 1)).smul_left_cancel.mp e₂.symm)
  · exact ho m hm

/-- **Fock–Goncharov, Lemma 3.9**, when `q` is a unit. -/
theorem periodic_of_isUnit (hc : c ≤ 3) (hq : IsUnit q) (h : IsYSystem q c X) (m : ℤ) :
    X (m + (coxeterNumber c + 2 : ℕ)) = X m := by
  obtain ⟨p, hqp⟩ := hq.exists_right_inv
  interval_cases c
  · -- `A₁ × A₁`: every term is the inverse of the one two steps before
    have key : ∀ k : ℤ, X (k + 1 + 1) = (X k)⁻¹ := by
      intro k
      have : (X k : A) * X (k + 1 + 1) = 1 := by
        rcases Int.even_or_odd (k + 1) with hk | hk
        · simpa [evenFactor] using h.even _ hk
        · simpa [oddFactor] using h.odd _ hk
      exact (eq_inv_of_mul_eq_one_right (Units.ext this))
    have := key (m + 1 + 1)
    rw [key m, inv_inv] at this
    rw [← this]; congr 1; simp only [coxeterNumber]; push_cast; ring
  · -- `A₂`: both parities have the factor `1 + q x`
    have hrec : ∀ k : ℤ, (X (k - 1) : A) * X (k + 1) = 1 + q • (X k : A) := by
      intro k
      rcases Int.even_or_odd k with hk | hk
      · simpa [evenFactor] using h.even k hk
      · simpa [oddFactor] using h.odd k hk
    have L := h.laurentPair hqp (m + 2)
    have r₀ := hrec (m + 2)
    have r₁ := hrec (m + 1)
    have r₂ := hrec (m + 3)
    have r₃ := hrec (m + 4)
    rw [show m + 2 - 1 = m + 1 by ring, show m + 2 + 1 = m + 3 by ring] at r₀
    rw [show m + 1 - 1 = m by ring, show m + 1 + 1 = m + 2 by ring] at r₁
    rw [show m + 3 - 1 = m + 2 by ring, show m + 3 + 1 = m + 4 by ring] at r₂
    rw [show m + 4 - 1 = m + 3 by ring, show m + 4 + 1 = m + 5 by ring] at r₃
    rw [show m + 2 + 1 = m + 3 by ring] at L
    refine Units.ext ?_
    simp only [coxeterNumber]
    rw [show m + ((3 + 2 : ℕ) : ℤ) = m + 5 by push_cast; ring, next_eq r₃,
      next_eq r₂, prev_eq r₁, prev_eq r₀]
    exact core_one hqp L
  · -- `B₂`
    refine h.even_of_odd hq (T := ((coxeterNumber 2 + 2 : ℕ) : ℤ)) (by decide) ?_ m
    intro k hk
    have L := h.laurentPair hqp (k + 2)
    have r₀ := h.odd (k + 2) (hk.add_even even_two)
    have r₁ := h.even (k + 1) (hk.add_odd odd_one)
    have r₂ := h.even (k + 3) (hk.add_odd (by decide))
    have r₃ := h.odd (k + 4) (hk.add_even (by decide))
    have r₄ := h.even (k + 5) (hk.add_odd (by decide))
    rw [show k + 2 - 1 = k + 1 by ring, show k + 2 + 1 = k + 3 by ring] at r₀
    rw [show k + 1 - 1 = k by ring, show k + 1 + 1 = k + 2 by ring] at r₁
    rw [show k + 3 - 1 = k + 2 by ring, show k + 3 + 1 = k + 4 by ring] at r₂
    rw [show k + 4 - 1 = k + 3 by ring, show k + 4 + 1 = k + 5 by ring] at r₃
    rw [show k + 5 - 1 = k + 4 by ring, show k + 5 + 1 = k + 6 by ring] at r₄
    rw [show k + 2 + 1 = k + 3 by ring] at L
    simp only [oddFactor, evenFactor, one_mul] at r₀ r₁ r₂ r₃ r₄
    norm_num at r₀ r₁ r₂ r₃ r₄
    have hx := core_two hqp L (next_eq r₂)
    rw [← prev_eq r₀, ← prev_eq r₁, ← next_eq r₃, ← r₄] at hx
    simp only [coxeterNumber]
    rw [show k + ((4 + 2 : ℕ) : ℤ) = k + 6 by push_cast; ring]
    exact Units.ext ((X (k + 4)).isUnit.mul_left_cancel hx.symm)
  · -- `G₂`
    refine h.even_of_odd hq (T := ((coxeterNumber 3 + 2 : ℕ) : ℤ)) (by decide) ?_ m
    intro k hk
    have L := h.laurentPair hqp (k + 4)
    have r₀ := h.odd (k + 4) (hk.add_even (by decide))
    have r₁ := h.even (k + 3) (hk.add_odd (by decide))
    have r₂ := h.odd (k + 2) (hk.add_even (by decide))
    have r₃ := h.even (k + 1) (hk.add_odd odd_one)
    have s₀ := h.even (k + 5) (hk.add_odd (by decide))
    have s₁ := h.odd (k + 6) (hk.add_even (by decide))
    have s₂ := h.even (k + 7) (hk.add_odd (by decide))
    rw [show k + 4 - 1 = k + 3 by ring, show k + 4 + 1 = k + 5 by ring] at r₀
    rw [show k + 3 - 1 = k + 2 by ring, show k + 3 + 1 = k + 4 by ring] at r₁
    rw [show k + 2 - 1 = k + 1 by ring, show k + 2 + 1 = k + 3 by ring] at r₂
    rw [show k + 1 - 1 = k by ring, show k + 1 + 1 = k + 2 by ring] at r₃
    rw [show k + 5 - 1 = k + 4 by ring, show k + 5 + 1 = k + 6 by ring] at s₀
    rw [show k + 6 - 1 = k + 5 by ring, show k + 6 + 1 = k + 7 by ring] at s₁
    rw [show k + 7 - 1 = k + 6 by ring, show k + 7 + 1 = k + 8 by ring] at s₂
    rw [show k + 4 + 1 = k + 5 by ring] at L
    simp only [oddFactor, evenFactor, one_mul] at r₀ r₁ r₂ r₃ s₀ s₁ s₂
    norm_num at r₀ r₁ r₂ r₃ s₀ s₁ s₂
    have hf := core_three_forward hqp L (next_eq s₀)
    rw [← next_eq s₁, ← s₂] at hf
    have hz := (X (k + 6)).isUnit.mul_left_cancel hf
    have hb := core_three_backward hqp L (prev_eq r₀) (prev_eq r₁)
    rw [hz, ← r₂] at hb
    have h1 : (X (k + 8) : A) * X (k + 2) = 1 + q ^ 3 • (X (k + 1) : A) := by
      apply (X (k + 3)).isUnit.mul_right_cancel
      rw [hb, add_mul, one_mul, smul_mul_assoc]
    rw [← r₃] at h1
    simp only [coxeterNumber]
    rw [show k + ((6 + 2 : ℕ) : ℤ) = k + 8 by push_cast; ring]
    exact Units.ext ((X (k + 2)).isUnit.mul_right_cancel h1)

/-- The recursion only sees how the scalar acts on `A`. -/
theorem IsYSystem.of_smul_eq {S : Type*} [CommRing S] [Algebra S A] {s : S}
    (hs : ∀ (n : ℕ) (x : A), s ^ n • x = q ^ n • x) (h : IsYSystem q c X) : IsYSystem s c X := by
  have ev : ∀ x : A, evenFactor s c x = evenFactor q c x := by
    intro x; cases c <;> simp [evenFactor, hs]
  have od : ∀ (n : ℕ) (x : A), oddFactor s n x = oddFactor q n x := by
    intro n x
    induction n with
    | zero => rfl
    | succ n ih => rw [oddFactor, oddFactor, ih, hs]
  exact ⟨fun m hm => by rw [ev, h.even m hm], fun m hm => by rw [od, h.odd m hm],
    by rw [hs, h.comm]⟩

/-- For `c ≥ 1` the commutation relation of two units makes `q` act invertibly on `A`. -/
theorem IsYSystem.isUnit_algebraMap (h : IsYSystem q (c + 1) X) :
    IsUnit (algebraMap R A q) := by
  have e : algebraMap R A q ^ (2 * (c + 1)) = ((X 1 * X 2 * (X 2 * X 1)⁻¹ : Aˣ) : A) := by
    rw [Units.val_mul, Units.val_mul, h.comm, smul_mul_assoc, ← Units.val_mul, Units.mul_inv,
      Algebra.smul_def, mul_one, map_pow]
  exact (isUnit_pow_iff (by omega)).mp (e ▸ Units.isUnit _)

/-- **Fock–Goncharov, Lemma 3.9.** In finite type (`c = 0, 1, 2, 3`) the quantum recursion has
period `h + 2`, with `h` the Coxeter number.
Ref: [fock-goncharov2009] Lemma 3.9. Cited result: arxiv-math-0311245v7#lemma:3.9 -/
theorem periodic (hc : c ≤ 3) (h : IsYSystem q c X) (m : ℤ) :
    X (m + (coxeterNumber c + 2 : ℕ)) = X m := by
  cases c with
  | zero =>
    -- `q` does not occur in type `A₁ × A₁`, so it can be replaced by `1`
    have h1 : IsYSystem (1 : R) 0 X :=
      ⟨h.even, h.odd, by simpa using h.comm⟩
    exact periodic_of_isUnit hc isUnit_one h1 m
  | succ c =>
    -- replace the scalars by the centre of `A`, where `q` is invertible
    obtain ⟨u, hu⟩ := h.isUnit_algebraMap
    have hcen : ∀ x : A, (u : A) * x = x * u := fun x => by rw [hu]; exact Algebra.commutes q x
    have hinv : ((u⁻¹ : Aˣ) : A) ∈ Subring.center A := Subring.mem_center_iff.mpr fun x => by
      rw [← Units.inv_mul_cancel_left u (x * ((u⁻¹ : Aˣ) : A)), ← mul_assoc (u : A), hcen,
        Units.mul_inv_cancel_right]
    have hmem : (u : A) ∈ Subring.center A := Subring.mem_center_iff.mpr fun x => (hcen x).symm
    letI : Algebra (Subring.center A) A := (Subring.center A).subtype.toAlgebra' fun z x =>
      (Subring.mem_center_iff.mp z.2 x).symm
    have hsm : ∀ (n : ℕ) (x : A), (⟨u, hmem⟩ : Subring.center A) ^ n • x = q ^ n • x := by
      intro n x
      rw [Algebra.smul_def, Algebra.smul_def, map_pow, map_pow, ← hu]
      rfl
    refine periodic_of_isUnit hc ?_ (h.of_smul_eq hsm) m
    exact IsUnit.of_mul_eq_one (a := _) (⟨_, hinv⟩ : Subring.center A) (Subtype.ext u.mul_inv)

/-! ## The hypotheses can be met, and the `c = 0` correction -/

/-- A solution at `q = 1` in type `G₂`: `1, 1, 2, 27, 14, 125, 9, 8` repeated. -/
theorem exists_isYSystem_three : ∃ X : ℤ → ℚˣ, IsYSystem (1 : ℚ) 3 X ∧ X 1 ≠ X 3 := by
  let v : ZMod 8 → ℕ := ![8, 1, 1, 2, 27, 14, 125, 9]
  have hv : ∀ i : ZMod 8, v i ≠ 0 := by
    intro i; fin_cases i <;> simp [v]
  have he : ∀ i : ZMod 8, v (2 * i - 1) * v (2 * i + 1) = 1 + v (2 * i) := by decide
  have ho : ∀ i : ZMod 8, v (2 * i) * v (2 * i + 1 + 1) = (1 + v (2 * i + 1)) ^ 3 := by decide
  refine ⟨fun m => Units.mk0 (v m : ℚ) (Nat.cast_ne_zero.mpr (hv _)), ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro m ⟨k, rfl⟩
    have := congrArg (Nat.cast : ℕ → ℚ) (he k)
    simp only [Units.val_mk0, evenFactor, one_pow, one_smul]
    push_cast at this ⊢
    rw [← two_mul]; exact this
  · rintro m ⟨k, rfl⟩
    have := congrArg (Nat.cast : ℕ → ℚ) (ho k)
    simp only [Units.val_mk0, oddFactor, one_pow, one_smul, one_mul]
    push_cast at this ⊢
    rw [add_sub_cancel_right, this]; ring
  · simp [mul_comm]
  · intro h
    have h' : ((v 1 : ℕ) : ℚ) = (v 3 : ℕ) := by simpa using congrArg Units.val h
    exact absurd (Nat.cast_injective h') (by decide)

/-- With the printed factor `1 + X m` at even `m` and none at odd `m` (`b = 1`, `c = 0`), the
recursion does not have period `h + 2 = 4`: from `1, 2` it goes on `3, 1/2, 1/2`. -/
theorem printed_c_zero_not_periodic {X : ℤ → ℚˣ}
    (he : ∀ m : ℤ, Even m → (X (m - 1) : ℚ) * X (m + 1) = 1 + X m)
    (ho : ∀ m : ℤ, Odd m → (X (m - 1) : ℚ) * X (m + 1) = 1)
    (h1 : (X 1 : ℚ) = 1) (h2 : (X 2 : ℚ) = 2) : X 5 ≠ X 1 := by
  have e2 := he 2 (by decide)
  have e3 := ho 3 (by decide)
  have e4 := he 4 (by decide)
  norm_num [h1, h2] at e2 e3 e4
  intro h5
  rw [h5, h1, e2] at e4
  linarith

end MathlibExt.Cluster.QuantumRankTwo
