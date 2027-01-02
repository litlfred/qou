import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.NatAntidiagonal
import Mathlib.LinearAlgebra.LinearIndependent.Lemmas
import Mathlib.LinearAlgebra.TensorProduct.Basic
import MathlibExt.TileIntegral.Crossing

/-!
# Why a crossing is a phase times five tiles

`MathlibExt.TileIntegral.braiding_entry` reads the five tiles off the formula for the braiding of `U_q(sl₂)`. Here they follow from
two properties that do not name a quantum group, one kind of quantum and a twisted Leibniz rule. Everything is over a commutative ring `R` with a unit `p`.

* **One kind of quantum.** In the crossing, `n` quanta pass from one strand to the other with a weight `c n`. If two strands lie
  side by side, a third one crosses them one after the other. When two quanta that go to different strands commute up to `p`, this
  says `c N (X + Y)^N = ∑ c i c j X^i Y^j` with `Y X = p X Y`. Then `(1 - p^(n+1)) c (n+1) = (1 - p) c 1 c n`
  (`coeff_step_of_hexagon`), so `c n` is a tile, up to `((1 - p) c 1)^n` (`num_mul_coeff`, `coeff_eq_tile`).
* **Twisted Leibniz rule.** A state is a product of quanta `y`, and taking a quantum out is a twisted derivation `D` with `D y = x`.
  Then `D` counts: `D (u y^(n+1) v) = w (1 + p + ⋯ + p^n) u x y^n v` (`leibniz_count`), for any other factors `u`, `v` that `D`
  kills, with `σ u = w u`. So the degree of the strand does not matter.

Together: `split_of_one_quantum`, every term of the crossing is `g ^ n`, with `c 1 = g (1 - p)`, times factors of the twist and the
five tiles. Such a `g` exists, since `1 - p` is a unit when `p` has a tile. It is a phase if it is a unit:

* **Two eigenvalues.** If the crossing of two single strands has the eigenvalues `a` and `b`, then the entry of one
  quantum is `a + b = a (1 - p)` with `p = -b / a` (`exchange_of_two_eigenvalues`).

If `c 1 = 0`, no quantum passes
(`phase_of_no_exchange`), and the crossing is a phase. So the split is not a consequence of the braid relation alone: the plain
exchange of two strands is a braiding, and it is not a phase times five tiles for any `p` (`flip_not_split`).
-/

set_option autoImplicit false

open Finset

namespace MathlibExt.TileIntegral

variable {R : Type*} [CommRing R]

/-! ## The binomial formula for `Y X = p X Y` -/

/-- The coefficient of `X ^ m * Y ^ n` in `(X + Y) ^ (m + n)`, when `Y X = p X Y`. -/
def gauss (p : R) : ℕ → ℕ → R
  | 0, _ => 1
  | _ + 1, 0 => 1
  | m + 1, n + 1 => p ^ (n + 1) * gauss p m (n + 1) + gauss p (m + 1) n

@[simp] theorem gauss_zero_right (p : R) (m : ℕ) : gauss p m 0 = 1 := by cases m <;> simp [gauss]

@[simp] theorem gauss_zero_left (p : R) (n : ℕ) : gauss p 0 n = 1 := by simp [gauss]

/-- `(1 - p) (1 + p + ⋯ + p ^ n) = 1 - p ^ (n + 1)`. -/
theorem one_sub_mul_gauss_one (p : R) (n : ℕ) : (1 - p) * gauss p n 1 = 1 - p ^ (n + 1) := by
  induction n with
  | zero => simp
  | succ n ih => rw [gauss, gauss_zero_right]; linear_combination p * ih

section Hexagon

variable {H : Type*} [Ring H] [Algebra R H] {X Y : H} {p : R}

theorem pow_mul_of_comm (h : Y * X = p • (X * Y)) (n : ℕ) : Y ^ n * X = p ^ n • (X * Y ^ n) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, mul_assoc, h, mul_smul_comm, ← mul_assoc, ih, smul_mul_assoc, smul_smul, mul_assoc, pow_succ' p]

/-- **The binomial formula** for two elements that commute up to `p`. -/
theorem add_pow_of_comm (h : Y * X = p • (X * Y)) (N : ℕ) :
    (X + Y) ^ N = ∑ ij ∈ antidiagonal N, gauss p ij.1 ij.2 • (X ^ ij.1 * Y ^ ij.2) := by
  induction N with
  | zero => simp
  | succ N ih =>
    have hX : ∀ i j : ℕ, X ^ i * Y ^ j * X = p ^ j • (X ^ (i + 1) * Y ^ j) := fun i j => by
      rw [mul_assoc, pow_mul_of_comm h, mul_smul_comm, ← mul_assoc, ← pow_succ]
    have hY : ∀ i j : ℕ, X ^ i * Y ^ j * Y = X ^ i * Y ^ (j + 1) := fun i j => by rw [mul_assoc, ← pow_succ]
    rw [pow_succ, ih, mul_add, sum_mul, sum_mul]
    simp only [smul_mul_assoc, hX, hY, smul_smul]
    cases N with
    | zero => simp [Nat.antidiagonal_succ, add_comm]
    | succ N =>
      rw [Nat.sum_antidiagonal_succ' (n := N), Nat.sum_antidiagonal_succ (n := N) (f := fun ij => gauss p ij.1 ij.2 • (X ^ ij.1 * Y ^ (ij.2 + 1))),
        Nat.sum_antidiagonal_succ (n := N + 1), Nat.sum_antidiagonal_succ' (n := N)]
      simp only [gauss, gauss_zero_right, add_smul, sum_add_distrib, mul_comm]
      simp
      abel

/-- **The hexagon fixes the weights.** Let `c N` be the weight with which `N` quanta pass, and let `X` and `Y` be a quantum that goes
to the first and to the second of two strands. If crossing both strands together is crossing one after the other, then
`c i c j` is `c (i + j)` times the Gaussian coefficient. -/
theorem coeff_mul_of_hexagon {c : ℕ → R} (h : Y * X = p • (X * Y))
    (hi : LinearIndependent R fun ij : ℕ × ℕ => X ^ ij.1 * Y ^ ij.2)
    (hc : ∀ N, c N • (X + Y) ^ N = ∑ ij ∈ antidiagonal N, (c ij.1 * c ij.2) • (X ^ ij.1 * Y ^ ij.2)) (i j : ℕ) :
    c i * c j = c (i + j) * gauss p i j := by
  have e := hc (i + j)
  rw [add_pow_of_comm h, smul_sum] at e
  simp only [smul_smul] at e
  have z := linearIndependent_iff'.1 hi (antidiagonal (i + j)) (fun ij => c (i + j) * gauss p ij.1 ij.2 - c ij.1 * c ij.2)
    (by simp only [sub_smul, sum_sub_distrib]; rw [e, sub_self]) (i, j) (by simp)
  exact (sub_eq_zero.1 z).symm

/-- One more quantum: `(1 - p ^ (n + 1)) c (n + 1) = (1 - p) c 1 c n`. -/
theorem coeff_step_of_hexagon {c : ℕ → R} (h : Y * X = p • (X * Y))
    (hi : LinearIndependent R fun ij : ℕ × ℕ => X ^ ij.1 * Y ^ ij.2)
    (hc : ∀ N, c N • (X + Y) ^ N = ∑ ij ∈ antidiagonal N, (c ij.1 * c ij.2) • (X ^ ij.1 * Y ^ ij.2)) (n : ℕ) :
    (1 - p ^ (n + 1)) * c (n + 1) = (1 - p) * c 1 * c n := by
  linear_combination (-c (n + 1)) * one_sub_mul_gauss_one p n - (1 - p) * coeff_mul_of_hexagon h hi hc n 1

end Hexagon

/-- The weight of `n` quanta, with its denominator cleared. -/
theorem num_mul_coeff {p : Rˣ} {c : ℕ → R} (h0 : c 0 = 1)
    (hs : ∀ n, (1 - (p : R) ^ (n + 1)) * c (n + 1) = (1 - p) * c 1 * c n) (n : ℕ) :
    num p n * c n = ((1 - p) * c 1) ^ n := by
  induction n with
  | zero => simp [h0]
  | succ n ih =>
    have e : ((p ^ ((n : ℤ) + 1) : Rˣ) : R) = (p : R) ^ (n + 1) := by rw [← Nat.cast_succ, zpow_natCast, Units.val_pow_eq_pow_val]
    rw [Nat.cast_succ, num_natCast_succ, e]
    linear_combination num p n * hs n + (1 - (p : R)) * c 1 * ih

/-- **The weight of `n` quanta is a tile**, up to an `n`-th power. -/
theorem coeff_eq_tile {p : Rˣ} {f : ℤ → R} (hf : IsTile p f) (f0 : f 0 = 1) {c : ℕ → R} (h0 : c 0 = 1)
    (hs : ∀ n, (1 - (p : R) ^ (n + 1)) * c (n + 1) = (1 - p) * c 1 * c n) (n : ℕ) :
    c n = ((1 - p) * c 1) ^ n * f n := by
  linear_combination f n * num_mul_coeff h0 hs n - c n * num_mul_tile hf f0 n

/-- If one quantum never passes, no quantum passes, and the crossing is a phase. -/
theorem phase_of_no_exchange {p : Rˣ} {f : ℤ → R} (hf : IsTile p f) (f0 : f 0 = 1) {c : ℕ → R} (h0 : c 0 = 1)
    (hs : ∀ n, (1 - (p : R) ^ (n + 1)) * c (n + 1) = (1 - p) * c 1 * c n) (h1 : c 1 = 0) {n : ℕ} (hn : n ≠ 0) : c n = 0 := by
  rw [coeff_eq_tile hf f0 h0 hs, h1, mul_zero, zero_pow hn, zero_mul]

/-! ## Taking a quantum out of a state -/

section Leibniz

variable {A : Type*} [Ring A] [Algebra R A] (D σ : A →ₗ[R] A) {x y u v : A} {s t w : R}

/-- **A twisted derivation counts.** Let `D (a b) = D a b + σ a D b`, `D y = x`, `σ y = s y` and `y x = t x y`. Then
`D (y ^ (n + 1)) = (1 + p + ⋯ + p ^ n) x y ^ n` with `p = s t`. -/
theorem leibniz_pow (hD : ∀ a b, D (a * b) = D a * b + σ a * D b) (hy : D y = x) (hs : σ y = s • y)
    (ht : y * x = t • (x * y)) (n : ℕ) : D (y ^ (n + 1)) = gauss (s * t) n 1 • (x * y ^ n) := by
  induction n with
  | zero => simp [hy]
  | succ n ih =>
    rw [pow_succ', hD, ih, hy, hs, smul_mul_assoc, mul_smul_comm, ← mul_assoc, ht, smul_mul_assoc, mul_assoc, ← pow_succ',
      smul_smul, smul_smul, gauss, gauss_zero_right, add_smul, one_smul, add_comm]
    congr 2; ring

/-- **The count in a state with other factors.** If `D` does not see `u` and `v`, and `σ u = w u`, the coefficient is `w` times the
same count. So it depends only on the number of the quanta `y`, for strands of every degree. -/
theorem leibniz_count (hD : ∀ a b, D (a * b) = D a * b + σ a * D b) (hy : D y = x) (hs : σ y = s • y)
    (ht : y * x = t • (x * y)) (hu : D u = 0) (hw : σ u = w • u) (hv : D v = 0) (n : ℕ) :
    D (u * (y ^ (n + 1) * v)) = (w * gauss (s * t) n 1) • (u * (x * y ^ n * v)) := by
  rw [hD, hu, zero_mul, zero_add, hw, hD, hv, mul_zero, add_zero, leibniz_pow D σ hD hy hs ht, smul_mul_assoc, smul_mul_assoc,
    mul_smul_comm, smul_smul]

end Leibniz

/-- **A quantum that is made of two.** Let one step turn `y` into `z` and another turn `z` into `x`. In a state with `m + 1` quanta `z`
and `n + 1` quanta `y`, the two orders have the counts `[m + 2] [n + 1]` and `[m + 1] [n + 1]`. Their `p`-commutator has the count
`[n + 1]`: a composite quantum counts like a single one. Here `[m + 1] = gauss p m 1`. -/
theorem composite_count (p : R) (m n : ℕ) :
    gauss p (m + 1) 1 * gauss p n 1 - p * (gauss p m 1 * gauss p n 1) = gauss p n 1 := by
  rw [show gauss p (m + 1) 1 = p * gauss p m 1 + 1 by simp [gauss]]; ring

/-- The product of the counts `[j + 1] ⋯ [j + n]`. -/
def count (p : R) (j n : ℕ) : R := ∏ i ∈ range n, gauss p (j + i) 1

/-- The counts are a quotient of two tiles, up to `(1 - p) ^ n`. -/
theorem count_mul_num (p : Rˣ) (j n : ℕ) : (1 - (p : R)) ^ n * count (p : R) j n * num p j = num p ((j : ℤ) + n) := by
  induction n with
  | zero => simp [count]
  | succ n ih =>
    have e : ((p ^ (((j + n : ℕ) : ℤ) + 1) : Rˣ) : R) = (p : R) ^ (j + n + 1) := by
      rw [← Nat.cast_succ, zpow_natCast, Units.val_pow_eq_pow_val]
    have h := num_natCast_succ (R := R) p (j + n)
    rw [e, Nat.cast_add] at h
    rw [Nat.cast_succ, ← add_assoc, h, ← ih, count, count, prod_range_succ]
    linear_combination ((1 - (p : R)) ^ n * (∏ i ∈ range n, gauss (p : R) (j + i) 1) * num p j) * one_sub_mul_gauss_one (p : R) (j + n)

/-! ## The split -/

/-- **The crossing splits.** Let the weights `c n` satisfy the step rule of the hexagon, with `c 0 = 1` and `c 1 = g (1 - p)`. Let the
one strand lose `n` quanta of one kind, from `j + n` to `j`, and the other `n` of the other kind, from `r + n` to `r`, each with its count.
Then the coefficient is `g ^ n` times the five tiles. -/
theorem split_of_exchange {p : Rˣ} {f : ℤ → R} (hf : IsTile p f) (f0 : f 0 = 1) {c : ℕ → R} {g : R} (h0 : c 0 = 1)
    (h1 : c 1 = g * (1 - p)) (hs : ∀ n, (1 - (p : R) ^ (n + 1)) * c (n + 1) = (1 - p) * c 1 * c n) (j r n : ℕ) :
    c n * (count (p : R) j n * count (p : R) r n) = g ^ n * tiles p f (up j r n) (down j r n) := by
  have ht : tiles p f (up j r n) (down j r n) = num p ((j : ℤ) + n) * num p ((r : ℤ) + n) * (f j * f r * f n) := by
    simp [tiles, up, down, Fin.prod_univ_two, Fin.prod_univ_three]
  have hj := count_mul_num p j n
  have hr := count_mul_num p r n
  have tj := num_mul_tile hf f0 j
  have tr := num_mul_tile hf f0 r
  have hj' : (1 - (p : R)) ^ n * count (p : R) j n = num p ((j : ℤ) + n) * f j := by
    linear_combination f j * hj - (1 - (p : R)) ^ n * count (p : R) j n * tj
  have hr' : (1 - (p : R)) ^ n * count (p : R) r n = num p ((r : ℤ) + n) * f r := by
    linear_combination f r * hr - (1 - (p : R)) ^ n * count (p : R) r n * tr
  rw [ht, coeff_eq_tile hf f0 h0 hs, h1, show (1 - (p : R)) * (g * (1 - p)) = g * ((1 - p) * (1 - p)) by ring, mul_pow, mul_pow]
  linear_combination (g ^ n * f n * ((1 - (p : R)) ^ n * count (p : R) r n)) * hj' + (g ^ n * f n * num p ((j : ℤ) + n) * f j) * hr'

/-! ## From the structure to the split -/

/-- **An operator that takes out one kind of quantum.** `D` turns a quantum `y` into `x`, by a twisted Leibniz rule with the twist
`σ`. The parameter `p` is the product of the two factors that `y` gets when it passes `D` and when it passes `x`. -/
structure Lowering (p : R) (A : Type*) [Ring A] [Algebra R A] where
  /-- the operator -/
  D : A →ₗ[R] A
  /-- the twist -/
  σ : A →ₗ[R] A
  /-- the quantum that is taken out -/
  y : A
  /-- what is left of it -/
  x : A
  /-- the factors -/
  s : R
  t : R
  w : R
  leibniz : ∀ a b, D (a * b) = D a * b + σ a * D b
  twist_mul : ∀ a b, σ (a * b) = σ a * σ b
  apply_y : D y = x
  apply_x : D x = 0
  twist_y : σ y = s • y
  twist_x : σ x = w • x
  comm : y * x = t • (x * y)
  param : s * t = p

/-- **Taking out `n` quanta.** From `j + n` quanta `y` between any two factors `u`, `v`, the coefficient is a phase times
`[j + 1] ⋯ [j + n]`. The phase is `k ^ n w ^ (0 + 1 + ⋯ + (n - 1))`, with `σ u = k u` and `σ x = w x`. -/
theorem Lowering.iterate {p : R} {A : Type*} [Ring A] [Algebra R A] (L : Lowering p A) {v : A} (hv : L.D v = 0) (j n : ℕ) :
    ∀ {u : A} {k : R}, L.D u = 0 → L.σ u = k • u →
      (L.D ^ n) (u * (L.y ^ (j + n) * v)) = (k ^ n * L.w ^ (∑ i ∈ range n, i) * count p j n) • (u * (L.x ^ n * (L.y ^ j * v))) := by
  induction n with
  | zero => intro u k _ _; simp [count]
  | succ n ih =>
    intro u k hu hk
    have hu' : L.D (u * L.x) = 0 := by rw [L.leibniz, hu, L.apply_x, zero_mul, mul_zero, add_zero]
    have hk' : L.σ (u * L.x) = (k * L.w) • (u * L.x) := by
      rw [L.twist_mul, hk, L.twist_x, smul_mul_assoc, mul_smul_comm, smul_smul]
    rw [pow_succ, Module.End.mul_apply, ← add_assoc, leibniz_count L.D L.σ L.leibniz L.apply_y L.twist_y L.comm hu hk hv, map_smul,
      L.param, show u * (L.x * L.y ^ (j + n) * v) = u * L.x * (L.y ^ (j + n) * v) by simp only [mul_assoc], ih hu' hk', smul_smul,
      count, count, prod_range_succ, sum_range_succ, pow_add, pow_succ' L.x]
    simp only [mul_assoc]
    congr 1; ring

open TensorProduct in
/-- **One kind of quantum gives a split crossing.** Let two strands have operators `L` and `L'` with the same parameter `p`, and let the
crossing let `n` quanta pass with the weight `c n`, that is `∑ₙ c n • (D ^ n ⊗ D' ^ n)`. Let the weights obey the hexagon, for two quanta
`X`, `Y` with `Y X = p X Y` whose ordered monomials are independent, and let `c 0 = 1`. Put `g = c 1 f 1`, so that
`c 1 = g (1 - p)`. Then on the states with `j + n` and `r + n` quanta the term `n` is a product of powers of `g` and of the factors
of the twists, times the five tiles `f j`, `f r`, `f n`, `(p)_{j+n}`, `(p)_{r+n}`. -/
theorem split_of_one_quantum {p : Rˣ} {f : ℤ → R} (hf : IsTile p f) (f0 : f 0 = 1) {c : ℕ → R} (h0 : c 0 = 1)
    {H : Type*} [Ring H] [Algebra R H] {X Y : H} (h : Y * X = (p : R) • (X * Y))
    (hi : LinearIndependent R fun ij : ℕ × ℕ => X ^ ij.1 * Y ^ ij.2)
    (hc : ∀ N, c N • (X + Y) ^ N = ∑ ij ∈ antidiagonal N, (c ij.1 * c ij.2) • (X ^ ij.1 * Y ^ ij.2))
    {A B : Type*} [Ring A] [Algebra R A] [Ring B] [Algebra R B] (L : Lowering (p : R) A) (L' : Lowering (p : R) B)
    {u v : A} {u' v' : B} {k k' : R} (hu : L.D u = 0) (hk : L.σ u = k • u) (hv : L.D v = 0) (hu' : L'.D u' = 0)
    (hk' : L'.σ u' = k' • u') (hv' : L'.D v' = 0) (j r n : ℕ) :
    c n • ((L.D ^ n) (u * (L.y ^ (j + n) * v)) ⊗ₜ[R] (L'.D ^ n) (u' * (L'.y ^ (r + n) * v'))) =
      ((c 1 * f 1 * k * k') ^ n * (L.w * L'.w) ^ (∑ i ∈ range n, i) * tiles p f (up j r n) (down j r n)) •
        ((u * (L.x ^ n * (L.y ^ j * v))) ⊗ₜ[R] (u' * (L'.x ^ n * (L'.y ^ r * v')))) := by
  have h1 : c 1 = c 1 * f 1 * (1 - p) := by
    have := hf 1
    simp only [zpow_one, sub_self, f0] at this
    linear_combination -c 1 * this
  rw [L.iterate hv j n hu hk, L'.iterate hv' r n hu' hk', TensorProduct.smul_tmul_smul, smul_smul]
  congr 1
  have e := split_of_exchange hf f0 h0 h1 (coeff_step_of_hexagon h hi hc) j r n
  simp only [mul_pow]
  linear_combination (k ^ n * k' ^ n * L.w ^ (∑ i ∈ range n, i) * L'.w ^ (∑ i ∈ range n, i)) * e

/-- **The weight of one quantum.** On two different single quanta, let the crossing be `e₁ ↦ e e₁ + t e₂`, `e₂ ↦ s e₁`, with `t` a unit, and let
`(M - a) (M - b) = 0`. Then `e = a + b`, which is `a (1 - p)` for `p = - b / a`. -/
theorem exchange_of_two_eigenvalues {V : Type*} [AddCommGroup V] [Module R V] (M : V →ₗ[R] V) {e₁ e₂ : V} {e s t b : R} {a : Rˣ}
    (hi : LinearIndependent R ![e₁, e₂]) (ht : IsUnit t) (h₁ : M e₁ = e • e₁ + t • e₂) (h₂ : M e₂ = s • e₁)
    (hM : M (M e₁) - (a + b) • M e₁ + (a * b) • e₁ = 0) : e = a * (1 - -b * (↑a⁻¹ : R)) := by
  rw [h₁, map_add, map_smul, map_smul, h₁, h₂] at hM
  have z := LinearIndependent.pair_iff.1 hi (e * e + t * s - (a + b) * e + a * b) (t * (e - (a + b))) (by rw [← hM]; module)
  have := (ht.mul_right_eq_zero).1 z.2
  linear_combination this - b * a.mul_inv

/-- **The split does not follow from the braid relation.** The plain exchange of two strands is a braiding, and no quantum passes in
it. Over a nontrivial ring its entry with `j = r = 0` and `n = 1`, which is `0`, is not a unit times the five tiles, for any `p`
that has a tile. -/
theorem flip_not_split [Nontrivial R] {p : Rˣ} {f : ℤ → R} (hf : IsTile p f) (f0 : f 0 = 1) (g : Rˣ) :
    (0 : R) ≠ g * tiles p f (up 0 0 1) (down 0 0 1) := by
  have h := num_mul_tile hf f0 1
  have ht : tiles p f (up 0 0 1) (down 0 0 1) = num p 1 * num p 1 * f 1 := by
    simp [tiles, up, down, Fin.prod_univ_two, Fin.prod_univ_three, f0]
  rw [Nat.cast_one] at h
  rw [ht, mul_assoc, h, mul_one]
  exact ((g.isUnit.mul (IsUnit.of_mul_eq_one _ h)).ne_zero).symm

end MathlibExt.TileIntegral
