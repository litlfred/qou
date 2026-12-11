import Mathlib.Tactic

/-!
# QOU.MassTheory.CentreAveragingRing

The centre projection `E_Z` of the mass tower over a commutative ring (bean qou-nt06, M5 averaging
check; owner ruling 2026-12-04 1:08 PM ET: the averaging must be divided-power friendly).

On one channel block `M_J` (dimension `d`) the centre projection is `E(A) = (tr A / d) · 1`
(`QOU/MassTheory/CentreAveraging.lean`, over a field). This file asks what survives over a
commutative ring `R`, the setting of divided powers, where `d` need not be invertible.

* `tracial_eq_smul_trace`: every `R`-linear functional `φ` on `n × n` matrices with
  `φ (A * B) = φ (B * A)` is `φ (E₁₁) · trace`. So conjugation averaging has no freedom: it is the
  trace, up to one scalar.
* `isUnit_card_of_tracial_state`: if such a `φ` also has `φ 1 = 1`, then `d = card n` is a unit
  of `R`. So a normalised conjugation average (an expectation onto the scalars) exists on a block
  **exactly when** `d` is invertible in `R`; `avgR` below is that average.
* The average itself, over `R` with `d` a unit, is `CentreAveraging.avg`: conjugation invariant,
  unital, trace preserving; central elements, hence divided powers of the twist, pass through.
* `chart_cleared`: multiplying by `Π d` turns the chart's only division, `Σ w t² d⁻¹`, into a ring
  expression, so the chart is `N / D` over `R[1/D]` for one element `D`, without inverting the
  block dimensions one by one.
* `boson_slot_factor_pos`: in `p = q⁻¹ ∈ [0,1)`, the bosonic slot factor is positive for `x ≤ 1`.

Human statement (lean-semantic-equivalent ruling): *a block average that is invariant under
conjugation and fixes the identity exists on a block of dimension d over R if and only if d is a
unit in R; when it exists it is the normalised trace. Divided powers of the twist always pass
through it. The fidelity chart itself needs only one denominator, D.*

Ref: [ghj1989] F. Goodman, P. de la Harpe, V. F. R. Jones, Coxeter graphs and towers of
algebras, MSRI Publ. 14, Springer (1989), Ch. 2 (conditional expectations onto centres).
-/

namespace QOU.MassTheory.CentreAveragingRing

open Matrix

variable {R : Type*} [CommRing R] {n : Type*} [Fintype n] [DecidableEq n]

/-- A tracial linear functional vanishes on off-diagonal matrix units. -/
theorem tracial_single_offdiag (φ : Matrix n n R →ₗ[R] R)
    (hφ : ∀ A B : Matrix n n R, φ (A * B) = φ (B * A)) {i j : n} (hij : i ≠ j) :
    φ (single i j 1) = 0 := by
  have h := hφ (single i j (1 : R)) (single j j 1)
  rw [single_mul_single_same, mul_one] at h
  rw [h, single_mul_single_of_ne (1 : R) j j i (Ne.symm hij) 1, map_zero]

/-- A tracial linear functional takes the same value on every diagonal matrix unit. -/
theorem tracial_single_diag (φ : Matrix n n R →ₗ[R] R)
    (hφ : ∀ A B : Matrix n n R, φ (A * B) = φ (B * A)) (i j : n) :
    φ (single i i 1) = φ (single j j 1) := by
  have h := hφ (single i j (1 : R)) (single j i 1)
  rwa [single_mul_single_same, single_mul_single_same, mul_one] at h

/-- **Uniqueness**: every tracial linear functional is a scalar multiple of the trace. -/
theorem tracial_eq_smul_trace (φ : Matrix n n R →ₗ[R] R)
    (hφ : ∀ A B : Matrix n n R, φ (A * B) = φ (B * A)) (i₀ : n) (A : Matrix n n R) :
    φ A = φ (single i₀ i₀ 1) * A.trace := by
  conv_lhs => rw [matrix_eq_sum_single A]
  rw [map_sum, Matrix.trace, Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [map_sum, Finset.sum_eq_single i]
  · rw [show single i i (A i i) = A i i • single i i (1 : R) by
        rw [smul_single, smul_eq_mul, mul_one], map_smul, smul_eq_mul,
      tracial_single_diag φ hφ i i₀, mul_comm, Matrix.diag_apply]
  · intro j _ hji
    rw [show single i j (A i j) = A i j • single i j (1 : R) by
        rw [smul_single, smul_eq_mul, mul_one], map_smul,
      tracial_single_offdiag φ hφ (Ne.symm hji), smul_zero]
  · intro h; exact absurd (Finset.mem_univ i) h

/-- **The normaliser is forced.** A tracial linear functional with `φ 1 = 1` on a block of dimension
`d` is `tr · d⁻¹`: for any `dinv` with `d · dinv = 1`, `φ A = tr A · dinv`. So a unital,
conjugation-invariant average divides by the integer `d`, and any other normaliser `d'` breaks
unitality, `φ 1 = d / d' ≠ 1`. -/
theorem tracial_state_eq [Nonempty n] (φ : Matrix n n R →ₗ[R] R)
    (hφ : ∀ A B : Matrix n n R, φ (A * B) = φ (B * A)) (h1 : φ 1 = 1)
    (dinv : R) (hd : (Fintype.card n : R) * dinv = 1) (A : Matrix n n R) :
    φ A = A.trace * dinv := by
  obtain ⟨i₀⟩ := ‹Nonempty n›
  have hA := tracial_eq_smul_trace φ hφ i₀ A
  have h1' := tracial_eq_smul_trace φ hφ i₀ 1
  rw [h1, trace_one] at h1'
  have : φ (single i₀ i₀ 1) = dinv := by
    calc φ (single i₀ i₀ 1) = φ (single i₀ i₀ 1) * ((Fintype.card n : R) * dinv) := by rw [hd, mul_one]
      _ = (φ (single i₀ i₀ 1) * (Fintype.card n : R)) * dinv := by ring
      _ = dinv := by rw [← h1', one_mul]
  rw [hA, this, mul_comm]

/-- **Existence forces invertibility**: a tracial state (`φ 1 = 1`) on `n × n` matrices over `R`
exists only if the block dimension `card n` is a unit of `R`. -/
theorem isUnit_card_of_tracial_state [Nonempty n] (φ : Matrix n n R →ₗ[R] R)
    (hφ : ∀ A B : Matrix n n R, φ (A * B) = φ (B * A)) (h1 : φ 1 = 1) :
    IsUnit (Fintype.card n : R) := by
  obtain ⟨i₀⟩ := ‹Nonempty n›
  have h := tracial_eq_smul_trace φ hφ i₀ 1
  rw [h1, trace_one] at h
  exact isUnit_of_mul_eq_one_right _ _ h.symm

/-! The average itself, over `R` with an inverse of `d` supplied, is
`QOU.MassTheory.CentreAveraging.avg` (conjugation invariant, unital, trace preserving, and central
elements, hence divided powers of the twist, pass through). -/

/-- **The chart needs no division by the block dimensions.** Over a commutative ring, with
`dinv i` an inverse of `d i` for each channel, the only place `1/d` enters the chart,
`Σ w t² d⁻¹`, becomes a ring expression after multiplying by `Π d`:
`(Σᵢ wᵢ tᵢ² dinvᵢ) · Π d = Σᵢ wᵢ tᵢ² Π_{j ≠ i} dⱼ`. So the chart
`x = (Σ w t)² / (Σ w d · Σ w t² d⁻¹)` is `N / D` with `N = (Σ w t)² Π d` and
`D = (Σ w d) · Σᵢ wᵢ tᵢ² Π_{j ≠ i} dⱼ`. -/
theorem chart_cleared {ι : Type*} [DecidableEq ι] (s : Finset ι) (w d t dinv : ι → R)
    (hd : ∀ i ∈ s, d i * dinv i = 1) :
    (∑ i ∈ s, w i * t i ^ 2 * dinv i) * ∏ j ∈ s, d j =
      ∑ i ∈ s, w i * t i ^ 2 * ∏ j ∈ s.erase i, d j := by
  rw [Finset.sum_mul]
  refine Finset.sum_congr rfl fun i hi => ?_
  rw [← Finset.mul_prod_erase s d hi]
  calc w i * t i ^ 2 * dinv i * (d i * ∏ j ∈ s.erase i, d j)
      = w i * t i ^ 2 * (d i * dinv i) * ∏ j ∈ s.erase i, d j := by ring
    _ = w i * t i ^ 2 * ∏ j ∈ s.erase i, d j := by rw [hd i hi, mul_one]

/-! ### What the bound `x ≤ 1` does to N20 and N25

On the centre chart the fidelity `x_k = 1/R̂_k` satisfies `0 < x_k ≤ 1`
(`CentreAveraging.channel_cauchy_schwarz`). The slot factors are `1 + x q^{-(2m+1)}` (exclusion)
and `(1 - x q^{-(2m+1)})⁻¹` (boson), with `q > 1`. The lemma below shows that on `0 ≤ x ≤ 1` the
bosonic factor is positive too, so positivity of the slot product on the fugacities the chart
actually produces does not single out exclusion: N20 bites only for fugacities `x ≥ q`. -/

/-- With `p = q⁻¹ ∈ [0, 1)` (so `q > 1`), `x ≤ 1` and every `m`, the bosonic slot factor
`1 - x p^{2m+1}` is positive. Stated in `p`, so no inverse is needed. -/
theorem boson_slot_factor_pos {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    (p x : S) (hp0 : 0 ≤ p) (hp1 : p < 1) (hx1 : x ≤ 1) (m : ℕ) :
    0 < 1 - x * p ^ (2 * m + 1) := by
  have hpow0 : 0 ≤ p ^ (2 * m + 1) := pow_nonneg hp0 _
  have hpow1 : p ^ (2 * m + 1) < 1 := pow_lt_one₀ hp0 hp1 (by omega)
  have : x * p ^ (2 * m + 1) ≤ p ^ (2 * m + 1) := mul_le_of_le_one_left hpow0 hx1
  linarith

/-- The exclusion slot factor `1 + x p^{2m+1}` is positive for `x ≥ 0`, `p ≥ 0`. -/
theorem exclusion_slot_factor_pos {S : Type*} [CommRing S] [LinearOrder S]
    [IsStrictOrderedRing S] (p x : S) (hp0 : 0 ≤ p) (hx0 : 0 ≤ x) (m : ℕ) :
    0 < 1 + x * p ^ (2 * m + 1) := by
  have : 0 ≤ x * p ^ (2 * m + 1) := mul_nonneg hx0 (pow_nonneg hp0 _)
  linarith

/-- **Boson with the inverse orientation is singular.** If the slot is evaluated at a fugacity
`x` with `x · p^{2m+1} = 1` (`p = q⁻¹ ∈ [0, 1]`), the bosonic factor `1 - x p^{2m+1}` vanishes, and
such an `x` is at least `1`. So the bosonic slot evaluated at `R̂_k ≥ 1` (the orientation N25
rejects) meets a pole on the chart's range, while at `x_k = 1/R̂_k ≤ 1` it never does
(`boson_slot_factor_pos`). Of the four (N20, N25) cells, boson with `R̂_k` is excluded. -/
theorem boson_pole_ge_one {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    (p x : S) (hp0 : 0 ≤ p) (hp1 : p ≤ 1) (m : ℕ) (hx : x * p ^ (2 * m + 1) = 1) :
    1 - x * p ^ (2 * m + 1) = 0 ∧ 1 ≤ x := by
  refine ⟨by rw [hx]; ring, ?_⟩
  have hP0 : 0 ≤ p ^ (2 * m + 1) := pow_nonneg hp0 _
  have hP1 : p ^ (2 * m + 1) ≤ 1 := pow_le_one₀ hp0 hp1
  have hxpos : 0 < x := by
    by_contra h
    push_neg at h
    have : x * p ^ (2 * m + 1) ≤ 0 := mul_nonpos_of_nonpos_of_nonneg h hP0
    rw [hx] at this; exact absurd this (by norm_num)
  calc (1 : S) = x * p ^ (2 * m + 1) := hx.symm
    _ ≤ x * 1 := mul_le_mul_of_nonneg_left hP1 hxpos.le
    _ = x := mul_one x

/-! ### The prime-local chart (owner ruling 2026-12-05)

A link is given by its canonical decomposition: a finite list of prime pieces (split components,
then prime pieces; unique by Schubert and Hashizume, cited, not formalised). The chart on a link is
the product of the per-piece charts. Connected sum and split union concatenate the lists, so the
chart is multiplicative by construction, and a piece with `x ≤ 1`, i.e. `1 ≤ R̂`, keeps the product
`≥ 1`. -/

/-- The prime-local chart: the product of the per-piece charts `r` over the piece list. -/
def primeLocalChart {S P : Type*} [CommMonoid S] (r : P → S) (pieces : List P) : S :=
  (pieces.map r).prod

/-- **Multiplicative by construction**: the chart of a sum (concatenated piece lists) is the
product of the charts. -/
theorem primeLocalChart_mul {S P : Type*} [CommMonoid S] (r : P → S) (l₁ l₂ : List P) :
    primeLocalChart r (l₁ ++ l₂) = primeLocalChart r l₁ * primeLocalChart r l₂ := by
  simp [primeLocalChart, List.map_append, List.prod_append]

/-- The unknot (empty piece list) has chart `1`. -/
theorem primeLocalChart_nil {S P : Type*} [CommMonoid S] (r : P → S) :
    primeLocalChart r [] = 1 := by
  simp [primeLocalChart]

/-- If every piece has `1 ≤ R̂` (fidelity `x ≤ 1`, Cauchy–Schwarz), so does the whole link. -/
theorem one_le_primeLocalChart {S P : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    (r : P → S) (l : List P) (h : ∀ p ∈ l, 1 ≤ r p) : 1 ≤ primeLocalChart r l := by
  induction l with
  | nil => simp [primeLocalChart]
  | cons a t ih =>
    simp only [primeLocalChart, List.map_cons, List.prod_cons] at ih ⊢
    have ha : 1 ≤ r a := h a (by simp)
    have ht : 1 ≤ (t.map r).prod := ih fun p hp => h p (by simp [hp])
    nlinarith

/-! ### The q-divided-power normaliser (owner card 2026-12-05 01:52Z)

The centre average divides block `J` by the integer `d_J`. Its q-analogue is the q-hook product
`d_J(q) = [n]_q! [J+1]_q / ([m]_q! [n−m+1]_q!)`, `J = n − 2m`, whose inverse has only
q-factorial and q-integer denominators. -/

section QNormaliser
open Finset


/-- Unbalanced q-integer `[a]_q = 1 + q + ⋯ + q^{a-1}` over a commutative ring. -/
def qint' {R : Type*} [CommRing R] (q : R) (a : ℕ) : R := ∑ i ∈ range a, q ^ i

/-- `[m + j]_q − [m]_q = q^m [j]_q`. With `m + j = n − m + 1`, `j = n − 2m + 1`, this turns the
q-hook product `[n]_q! [n−2m+1]_q / ([m]_q! [n−m+1]_q!)` into the Gaussian difference
`[n choose m]_q − [n choose m−1]_q` up to `q^m` (given the Gaussian factorial identity), i.e. the
Kostka–Foulkes polynomial `K_{(n−m,m),1ⁿ}`. -/
theorem qint_sub_eq {R : Type*} [CommRing R] (q : R) (m j : ℕ) :
    qint' q (m + j) - qint' q m = q ^ m * qint' q j := by
  unfold qint'
  rw [sum_range_add, mul_sum]
  simp only [pow_add]
  ring

/-- **The q-normaliser reduces to the block dimension at `q = 1`** (hook formula, cleared):
`(C(n,m) − C(n,m−1)) · m! · (n−m+1)! = n! · (n+1−2m)`, `m = m'+1`. So `d_J(q)` specialises to
`d_J = C(n,m) − C(n,m−1)`, the number of two-row paths. -/
theorem ballot_hook (n m' : ℕ) (h : 2 * (m' + 1) ≤ n + 1) :
    ((n.choose (m' + 1) : ℤ) - (n.choose m' : ℤ)) * ((m' + 1).factorial * (n - m').factorial) =
      n.factorial * ((n + 1 - 2 * (m' + 1) : ℕ) : ℤ) := by
  have hmn : m' + 1 ≤ n := by omega
  have F1 := Nat.choose_mul_factorial_mul_factorial hmn
  have F2 := Nat.choose_mul_factorial_mul_factorial (show m' ≤ n by omega)
  have e1 : (n - m').factorial = (n - m') * (n - (m' + 1)).factorial := by
    rw [show n - m' = (n - (m' + 1)) + 1 by omega, Nat.factorial_succ]
  have e2 : (m' + 1).factorial = (m' + 1) * m'.factorial := Nat.factorial_succ _
  have c1 : ((n - m' : ℕ) : ℤ) = (n : ℤ) - m' := by push_cast [show m' ≤ n by omega]; ring
  have c2 : ((n + 1 - 2 * (m' + 1) : ℕ) : ℤ) = (n : ℤ) + 1 - 2 * (m' + 1) := by
    push_cast [show 2 * (m' + 1) ≤ n + 1 from h]; ring
  have F1' : ((n.choose (m' + 1) : ℤ)) * (m' + 1).factorial * (n - (m' + 1)).factorial = n.factorial := by
    exact_mod_cast F1
  have F2' : ((n.choose m' : ℤ)) * m'.factorial * (n - m').factorial = n.factorial := by
    exact_mod_cast F2
  have e1' : ((n - m').factorial : ℤ) = ((n - m' : ℕ) : ℤ) * (n - (m' + 1)).factorial := by
    exact_mod_cast e1
  have e2' : ((m' + 1).factorial : ℤ) = ((m' : ℤ) + 1) * m'.factorial := by
    exact_mod_cast e2
  rw [c2]
  rw [e1', c1] at F2' ⊢
  rw [e2'] at F1' ⊢
  linear_combination ((n : ℤ) - m') * F1' - ((m' : ℤ) + 1) * F2'

end QNormaliser

end QOU.MassTheory.CentreAveragingRing
