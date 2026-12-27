/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.NatAntidiagonal
import Mathlib.RingTheory.DividedPowers.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Selberg and Ruelle zeta functions, before the archimedean place

The Selberg zeta function of a compact hyperbolic surface and the Ruelle zeta function of its
geodesic flow are Euler products over the primitive closed geodesics `γ`:

  `Z(s) = ∏_γ ∏_{k ≥ 0} (1 − N(γ)^{−s−k})`,   `R(s) = ∏_γ (1 − N(γ)^{−s})`,

with `N(γ) = e^{ℓ(γ)}`. Write `x_γ = N(γ)^{−s}` and `q_γ = N(γ)^{−1}`. Then each Euler factor of
`Z` is the q-Pochhammer symbol `(x_γ; q_γ)_∞`, and the relation between `Z` and `R`, the
geometric side of the Selberg trace formula, and Müller's reduction of twisted Ruelle zetas
on hyperbolic 3-manifolds to Selberg zetas are all identities between finite products and sums
over a commutative ring. This file proves them at every finite truncation, with no `ℝ`, no
limit and no ordering, except the last section, which needs an order and no limit.

* **Ruelle = Selberg ratio (surfaces).** `selberg_succ_eq_ruelle_mul`:
  `Z_{K+1}(x) = R(x) · Z_K(x q)`, the truncated form of `R(s) = Z(s)/Z(s+1)`.
* **Ruelle = Selberg ratio (3-manifolds).** For a loxodromic `γ` with eigenvalue `λ_γ` of its
  holonomy in `SL₂(ℂ)`, the Selberg factor runs over two indices, `∏_{p,r} (1 − x u^p v^r)`
  with `u = λ_γ^{−2}`, `v = \bar λ_γ^{−2}`. `ruelle_three_dim`:
  `(1 − x) · D(xu) · D(xv) = D(x) · D(xuv)` on rectangles of the right sizes, the truncated
  form of `R(s) = Z(s) Z(s+2) / (Z(s+1, σ₊) Z(s+1, σ₋))`.
* **Symmetric powers (Müller).** For the `(N+1)`-dimensional representation `Sym^N`, the
  twisted Ruelle factor is `det(1 − Sym^N(diag(λ, μ)) x) = ∏_{a+b=N} (1 − λ^a μ^b x)`.
  With `λ μ = 1`, `symFactor_add_two`: going from `N` to `N + 2` multiplies by exactly two new
  factors, `(1 − μ^{N+2} x)(1 − λ^{N+2} x)`; `symFactor_add_two_mul` iterates it. This is the
  algebra behind Müller's expression of `R_{τ_N}` as a product of character-twisted Ruelle
  zetas, each of which is a Selberg ratio by the previous item.
* **Logarithm, with divided powers.** `logTerm m y = (m−1)! · y^{[m]}` is the coefficient
  `y^m/m` of `−log(1 − y)` without dividing by `m`. `sum_logTerm_selbergFactor`: the `m`-th
  log coefficient of a truncated Selberg factor is `[K]_{q^m} · logTerm m x`.
* **The hyperbolic term of the trace formula.** For the test function `g(u) = e^{−(s−1/2)|u|}`
  the contribution of `γ^m` to the geometric side is `ℓ(γ) g(mℓ)/(2 sinh(mℓ/2))`. With
  `ε = e^{ℓ/2}` a unit, `2 sinh(mℓ/2) = ε^m − ε^{−m}`. `hyperbolic_weight`:
  `(ε^m − ε^{−m}) · [K]_{ε^{−2m}} = ε^m (1 − ε^{−2mK})`, and `trace_term_eq_log_coeff`
  combines it with the divided-power log: `(ε^m − ε^{−m}) · m · Σ_{k<K} logTerm m (x q^k)
  = x^m ε^m (1 − q^{mK})`, `q = ε^{−2}`. So the hyperbolic orbital term of `γ^m` equals `m`
  times the `m`-th log coefficient of the Selberg factor, up to the tail `q^{mK}`. This is the
  identity that makes the trace formula with this test function the logarithmic derivative of
  `Z`.
* **Tail bound (ordered ring).** `geomTail_le`: for `0 ≤ ρ ≤ r`,
  `ρ^{2n+1} [K]_{ρ²} ≤ ρ · r^{2n} [K]_{r²}`. It dominates the Zograf tail
  `∏_{m ≥ n} (1 − q_γ^{m+1/2})` (`ρ = |q_γ|^{1/2}`) that appears in Park's torsion theorem.

**Archimedean step (not here).** Letting `K → ∞` and summing over all geodesics is the one
analytic step: `QOU/Transcendental/SelbergRuelle/ZografTail.lean` (T2, a tower summed at a
point with a rate). The trace formula itself (Selberg 1956; Hejhal, LNM 548) and the
continuation of `Z` and `R` to `ℂ` (Fried 1986; Müller arXiv:1003.5168; Pfaff
arXiv:1206.0228 for finite volume) are cited, not formalised.

Sorry-free, axiom-free; no measured value.
-/

namespace SelbergRuelle

open Finset

section Ring

variable {R : Type*} [CommRing R]

/-- The q-integer `[K]_q = Σ_{k<K} q^k`. -/
def qInt (q : R) (K : ℕ) : R := ∑ k ∈ range K, q ^ k

/-- The `K`-truncated Selberg Euler factor of one geodesic, `∏_{k<K} (1 − x q^k)`:
`x = N(γ)^{−s}`, `q = N(γ)^{−1}`. -/
def selbergFactor (q x : R) (K : ℕ) : R := ∏ k ∈ range K, (1 - x * q ^ k)

theorem selbergFactor_succ (q x : R) (K : ℕ) :
    selbergFactor q x (K + 1) = selbergFactor q x K * (1 - x * q ^ K) := by
  simp [selbergFactor, prod_range_succ]

/-- **Shift.** `Z_{K+1}(x) = (1 − x) · Z_K(x q)`: one geodesic's form of
`Z_γ(s) = (1 − N^{−s}) Z_γ(s+1)`. -/
theorem selbergFactor_succ' (q x : R) (K : ℕ) :
    selbergFactor q x (K + 1) = (1 - x) * selbergFactor q (x * q) K := by
  unfold selbergFactor
  rw [prod_range_succ', mul_comm]
  simp only [pow_zero, mul_one]
  congr 1
  refine prod_congr rfl fun k _ => ?_
  ring

/-- The Ruelle Euler product over a finite set `S` of geodesics: `∏_{γ∈S} (1 − x_γ)`. -/
def ruelle {ι : Type*} (S : Finset ι) (x : ι → R) : R := ∏ γ ∈ S, (1 - x γ)

/-- The truncated Selberg product over a finite set `S` of geodesics. -/
def selberg {ι : Type*} (S : Finset ι) (q x : ι → R) (K : ℕ) : R :=
  ∏ γ ∈ S, selbergFactor (q γ) (x γ) K

/-- **Ruelle is a ratio of Selberg zetas (surfaces).**
`Z_{K+1}(x) = R(x) · Z_K(x q)`, the truncation of `R(s) = Z(s) / Z(s+1)`. -/
theorem selberg_succ_eq_ruelle_mul {ι : Type*} (S : Finset ι) (q x : ι → R) (K : ℕ) :
    selberg S q x (K + 1) = ruelle S x * selberg S q (fun γ => x γ * q γ) K := by
  simp only [selberg, ruelle, selbergFactor_succ', prod_mul_distrib]

/-! ### Three-manifolds: two-index Selberg factors -/

/-- The truncated Selberg factor of a loxodromic geodesic on a hyperbolic 3-manifold,
`∏_{p<P} ∏_{r<Q} (1 − x u^p v^r)`, with `u = λ^{−2}`, `v = \bar λ^{−2}`. -/
def selberg3 (u v x : R) (P Q : ℕ) : R :=
  ∏ p ∈ range P, ∏ r ∈ range Q, (1 - x * u ^ p * v ^ r)

/-- Peeling the row `p = 0`. -/
theorem selberg3_row (u v x : R) (P Q : ℕ) :
    selberg3 u v x (P + 1) Q = selbergFactor v x Q * selberg3 u v (x * u) P Q := by
  unfold selberg3 selbergFactor
  rw [prod_range_succ', mul_comm]
  simp only [pow_zero, mul_one]
  congr 1
  refine prod_congr rfl fun p _ => prod_congr rfl fun r _ => ?_
  ring

/-- **Ruelle is a ratio of Selberg zetas (3-manifolds).** On rectangles of matching sizes,
`(1 − x) · D(xu; P, Q+1) · D(xv; P+1, Q) = D(x; P+1, Q+1) · D(xuv; P, Q)`: the truncation of
`R(s) Z(s+1, σ₊) Z(s+1, σ₋) = Z(s) Z(s+2)`. -/
theorem ruelle_three_dim (u v x : R) (P Q : ℕ) :
    (1 - x) * selberg3 u v (x * u) P (Q + 1) * selberg3 u v (x * v) (P + 1) Q =
      selberg3 u v x (P + 1) (Q + 1) * selberg3 u v (x * u * v) P Q := by
  rw [selberg3_row u v x P (Q + 1), selbergFactor_succ', selberg3_row u v (x * v) P Q,
    show x * v * u = x * u * v by ring]
  ring

/-! ### Symmetric powers: Müller's telescoping -/

/-- The twisted Ruelle factor for `Sym^N`: `det(1 − Sym^N(diag(λ, μ)) x) = ∏_{a+b=N} (1 − λ^a μ^b x)`. -/
def symFactor (lam mu x : R) (N : ℕ) : R :=
  ∏ ab ∈ Finset.antidiagonal N, (1 - lam ^ ab.1 * mu ^ ab.2 * x)

/-- **`Sym^{N+2}` from `Sym^N`.** If `λ μ = 1`, the twisted factor of `Sym^{N+2}` is that of
`Sym^N` times the two new extreme weights: `(1 − μ^{N+2} x)(1 − λ^{N+2} x)`. -/
theorem symFactor_add_two (lam mu x : R) (h : lam * mu = 1) (N : ℕ) :
    symFactor lam mu x (N + 2) =
      (1 - mu ^ (N + 2) * x) * (1 - lam ^ (N + 2) * x) * symFactor lam mu x N := by
  unfold symFactor
  rw [Finset.Nat.antidiagonal_succ_succ', prod_cons, prod_cons, prod_map]
  simp only [pow_zero, one_mul, mul_one, Function.Embedding.coe_prodMap,
    Function.Embedding.coeFn_mk, Prod.map_fst, Prod.map_snd]
  have hab : ∀ a b : ℕ, lam ^ (a + 1) * mu ^ (b + 1) = lam ^ a * mu ^ b := fun a b => by
    rw [pow_succ, pow_succ]
    linear_combination (lam ^ a * mu ^ b) * h
  simp only [Nat.succ_eq_add_one, hab]
  ring

/-- **Iterated.** `symFactor (N + 2n) = symFactor N · ∏_{k<n} (1 − μ^{N+2+2k} x)(1 − λ^{N+2+2k} x)`.
With `N = 0` (`symFactor 0 = 1 − x`) and `N = 1` this writes every twisted Ruelle factor as a
product of character-twisted factors `1 − λ^{±j} x`. -/
theorem symFactor_add_two_mul (lam mu x : R) (h : lam * mu = 1) (N n : ℕ) :
    symFactor lam mu x (N + 2 * n) = symFactor lam mu x N *
      ∏ k ∈ range n, ((1 - mu ^ (N + 2 + 2 * k) * x) * (1 - lam ^ (N + 2 + 2 * k) * x)) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [show N + 2 * (n + 1) = (N + 2 * n) + 2 by ring, symFactor_add_two lam mu x h, ih,
      prod_range_succ, show N + 2 * n + 2 = N + 2 + 2 * n by ring]
    ring

theorem symFactor_zero (lam mu x : R) : symFactor lam mu x 0 = 1 - x := by
  simp [symFactor]

/-! ### The hyperbolic term of the trace formula -/

/-- **Hyperbolic orbital weight as a q-integer tower.** If `ε ε' = 1` (`ε = e^{ℓ/2}`), then
`(ε^m − ε'^m) · [K]_{ε'^{2m}} = ε^m (1 − ε'^{2mK})`: the denominator `2 sinh(mℓ/2)` of the
trace formula's hyperbolic term is inverted by the geometric tower `Σ_k N^{−mk}` up to the tail
`N^{−mK}`. -/
theorem hyperbolic_weight (ε ε' : R) (h : ε * ε' = 1) (m K : ℕ) :
    (ε ^ m - ε' ^ m) * qInt (ε' ^ (2 * m)) K = ε ^ m * (1 - ε' ^ (2 * m * K)) := by
  have hab : ε ^ m * ε' ^ m = 1 := by rw [← mul_pow, h, one_pow]
  rw [show ε' ^ (2 * m * K) = ((ε' ^ m) ^ 2) ^ K by rw [← pow_mul, ← pow_mul]; ring_nf,
    show ε' ^ (2 * m) = (ε' ^ m) ^ 2 by rw [← pow_mul]; ring_nf]
  set a := ε ^ m
  set b := ε' ^ m
  induction K with
  | zero => simp [qInt]
  | succ K ih =>
    rw [qInt, sum_range_succ, ← qInt, mul_add, ih, pow_succ]
    linear_combination (b * (b ^ 2) ^ K) * hab

end Ring

section DividedPowers

variable {A : Type*} [CommRing A] {I : Ideal A} (hI : DividedPowers I)

/-- `(m−1)! · y^{[m]}`: the coefficient `y^m/m` of `−log(1 − y)`, without dividing by `m`. -/
def logTerm (m : ℕ) (y : A) : A := ((m - 1).factorial : A) * hI.dpow m y

/-- `m · logTerm m y = y^m` for `m ≥ 1`, `y ∈ I`. -/
theorem logTerm_spec {m : ℕ} (hm : 1 ≤ m) {y : A} (hy : y ∈ I) :
    (m : A) * logTerm hI m y = y ^ m := by
  unfold logTerm
  rw [← hI.factorial_mul_dpow_eq_pow hy, ← mul_assoc]
  congr 1
  obtain ⟨n, rfl⟩ : ∃ n, m = n + 1 := ⟨m - 1, by omega⟩
  simp [Nat.factorial_succ, mul_comm]

/-- `logTerm m (y · c) = c^m · logTerm m y`. -/
theorem logTerm_mul (m : ℕ) (c : A) {y : A} (hy : y ∈ I) :
    logTerm hI m (y * c) = c ^ m * logTerm hI m y := by
  unfold logTerm
  rw [mul_comm y c, hI.dpow_mul hy]
  ring

/-- **The `m`-th log coefficient of a Selberg factor.**
`Σ_{k<K} logTerm m (x q^k) = [K]_{q^m} · logTerm m x`. -/
theorem sum_logTerm_selbergFactor (m K : ℕ) (q : A) {x : A} (hx : x ∈ I) :
    ∑ k ∈ range K, logTerm hI m (x * q ^ k) = qInt (q ^ m) K * logTerm hI m x := by
  simp only [logTerm_mul hI m _ hx, qInt, sum_mul]
  refine sum_congr rfl fun k _ => ?_
  ring

/-- **Log of the Ruelle product.** `m · Σ_{γ∈S} logTerm m (x_γ) = Σ_{γ∈S} x_γ^m`: the
`m`-th coefficient of `−log R`, times `m`, is the power sum of the `x_γ`. -/
theorem ruelle_log_coeff {ι : Type*} (S : Finset ι) (x : ι → A) (hx : ∀ γ ∈ S, x γ ∈ I)
    {m : ℕ} (hm : 1 ≤ m) :
    (m : A) * ∑ γ ∈ S, logTerm hI m (x γ) = ∑ γ ∈ S, x γ ^ m := by
  rw [mul_sum]
  exact sum_congr rfl fun γ hγ => logTerm_spec hI hm (hx γ hγ)

/-- **Trace-formula term = log coefficient of `Z`.** With `ε ε' = 1`, `q = ε'^2` and
`x ∈ I`: `(ε^m − ε'^m) · (m · Σ_{k<K} logTerm m (x q^k)) = x^m ε^m (1 − q^{mK})`.
Read with `ε = e^{ℓ/2}`, `x = N^{−s}`: the hyperbolic term `ℓ g(mℓ)/(2 sinh(mℓ/2))` of `γ^m`
for `g(u) = e^{−(s−1/2)|u|}` is `ℓ · m` times the `m`-th log coefficient of the Selberg factor
of `γ`, up to the truncation tail `q^{mK}`. -/
theorem trace_term_eq_log_coeff (ε ε' : A) (h : ε * ε' = 1) {m : ℕ} (hm : 1 ≤ m) (K : ℕ)
    {x : A} (hx : x ∈ I) :
    (ε ^ m - ε' ^ m) * ((m : A) * ∑ k ∈ range K, logTerm hI m (x * (ε' ^ 2) ^ k)) =
      x ^ m * (ε ^ m * (1 - ε' ^ (2 * m * K))) := by
  rw [sum_logTerm_selbergFactor hI m K _ hx, ← pow_mul, show 2 * m = 2 * m from rfl]
  have hl := logTerm_spec hI hm hx
  have hw := hyperbolic_weight ε ε' h m K
  rw [show (ε' ^ (2 * m)) = ε' ^ (2 * m) from rfl] at hw
  calc (ε ^ m - ε' ^ m) * ((m : A) * (qInt (ε' ^ (2 * m)) K * logTerm hI m x))
      = ((ε ^ m - ε' ^ m) * qInt (ε' ^ (2 * m)) K) * ((m : A) * logTerm hI m x) := by ring
    _ = x ^ m * (ε ^ m * (1 - ε' ^ (2 * m * K))) := by rw [hw, hl]; ring

end DividedPowers

section Order

variable {R : Type*} [CommRing R] [PartialOrder R] [IsOrderedRing R]

/-- **Zograf tail, one geodesic, truncated.** For `0 ≤ ρ ≤ r`,
`ρ^{2n+1} [K]_{ρ²} ≤ ρ · r^{2n} [K]_{r²}`. With `ρ = |q_γ|^{1/2}` the left side is
`Σ_{n ≤ m < n+K} |q_γ|^{m+1/2}`, the dominating series of `log ∏_{m≥n} (1 − q_γ^{m+1/2})`. -/
theorem geomTail_le {ρ r : R} (h0 : 0 ≤ ρ) (hr : ρ ≤ r) (n K : ℕ) :
    ρ ^ (2 * n + 1) * qInt (ρ ^ 2) K ≤ ρ * r ^ (2 * n) * qInt (r ^ 2) K := by
  rw [pow_succ, mul_comm (ρ ^ (2 * n)) ρ, mul_assoc, mul_assoc]
  refine mul_le_mul_of_nonneg_left ?_ h0
  refine mul_le_mul (pow_le_pow_left₀ h0 hr _) ?_ ?_ (pow_nonneg (h0.trans hr) _)
  · exact sum_le_sum fun k _ => pow_le_pow_left₀ (pow_nonneg h0 _) (pow_le_pow_left₀ h0 hr 2) k
  · exact sum_nonneg fun k _ => pow_nonneg (pow_nonneg h0 _) _

end Order

end SelbergRuelle
