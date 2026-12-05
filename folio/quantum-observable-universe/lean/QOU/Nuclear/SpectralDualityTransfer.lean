/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.RingTheory.Polynomial.Chebyshev
import Mathlib.Data.Matrix.Mul
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import QOU.Nuclear.TwoRowSpinDuality

/-!
# Transferring spectral relations across Hecke ↔ `U_q(sl₂)` duality

Owner, Dec 5 2026: "Can we transfer spectral relations across duality? Can we take a relation on one
side and put it on the dual side?" Bean `qou-brng`. Stacked on PR #11644 (`TwoRowSpinDuality`).

Mathlib only, any commutative ring `R`, `q : Rˣ`. No `ℝ`, no measured value, no `sorry`, no axiom.

## Human-readable statement

`TwoRowSpinDuality.jm_spectral` is one relation across the duality: the first Jucys–Murphy (JM)
power sum `Σ_{cells} q^{2c}` of a two-row diagram `(a, b)` is an affine function of the Casimir
eigenvalue `cas(a − b) = q^{a−b+1} + q^{−(a−b+1)}` of the dual spin block. This file moves four more
relations across, two in each direction.

**Hecke → spin.**

1. **Every JM power sum is a Chebyshev polynomial of the Casimir** (`jmPow_spectral`). With
   `p_k(a, b) = Σ_{cells} q^{2kc}` and `D_k` the Dickson (normalised Chebyshev) polynomial
   `D₀ = 2, D₁ = x, D_{k+2} = x D_{k+1} − D_k`,
   `(q^{2k} − 1)·p_k(a,b) + 1 + q^{−2k} = q^{k(a+b−1)} · D_k(cas(a − b))`.
   So the whole JM spectrum of a two-row block (all central symmetric functions of the JM
   elements) is read off the one Casimir eigenvalue. `D_k(x)` is the trace of the `k`-th power of a
   `2 × 2` matrix of trace `x` and determinant `1`, i.e. `chebP x 1 k` in `NucleonSpectralVariety`.
   Operator form under the Jimbo data: `jmPow_casimir_operator`.
2. **A JM eigenvalue is a difference of Casimirs** (`addBox_right`, `addBox_down`). Adding a box of
   content `c` to `(a, b)` multiplies nothing and adds `q^{2c}` to `p₁`; on the spin side it moves
   `cas(a − b)` to `cas(a − b ± 1)`. Hence
   `(q² − 1)·q^{2c} = q^{a+b}·cas(new) − q^{a+b−1}·cas(old)`,
   the quantum form of "`L_{n+1}` = Casimir on `n + 1` factors minus Casimir on `n` factors".

**Spin → Hecke.**

3. **Clebsch–Gordan becomes a Hecke branching relation** (`cas_clebschGordan`,
   `jm_branching`). Tensoring with spin `1/2` is `[2]·cas(m) = cas(m+1) + cas(m−1)`; transported
   through `jm_spectral` it says that for every two-row `(a, b)` with `b < a`
   `(q² − 1)·(p₁(a+1, b) + p₁(a, b+1)) + 2(1 + q⁻²) = q·[2]·((q² − 1)·p₁(a, b) + 1 + q⁻²)`,
   a relation among JM sums of a shape and its two two-row children that is not visible on the
   Hecke side without the Casimir.
4. **Casimir separation gives JM separation of every power sum** (`jmPow_injective`): for `q` of
   infinite order in a domain with `q^{2k} ≠ 1`, `p_k` separates the two-row shapes of a fixed `n`
   whenever `D_k` does on the Casimir values; at `k = 1` this is `jm_injective`.

**Categorical form** (`jmProd_twist`). The product of the JM eigenvalues (the full twist `Δ²`) on
the block `(a, b)` satisfies `(∏ q^{2c})² · q^{3n} · q^{−n(n−1)} = q^{m(m+2)}`, `m = a − b`: the
identity `θ_{V^{⊗n}} = θ_V^{⊗n} ∘ Δ²` with `θ_{L(m)} = q^{m(m+2)/2}`, squared to stay in `ℤ[q^{±1}]`.
The JM product goes to the ribbon twist as the JM sum goes to the Casimir.

**Markov compatibility forces the dual dimensions** (`markov_weights_eq_qdim`, mass-tower M5). A
tower trace on the two-row quotients with Markov scaling has block weights `w 0 · [m+1]`: tower
consistency is Clebsch–Gordan, whose stationary solutions are `U_m([2]) = [m+1]`. Hecke dimensions
`f^λ` obey the recursion in the opposite direction, so an `f^λ`-normalised centre chart is not
Markov-compatible, and a Markov-compatible one is the Markov trace.

**Reading 3 on the spin side** (`reading3_iff_increasing`). A Hecke block character is a difference
of consecutive weight-space traces, `χ_k(x) = t_k(x) − t_{k−1}(x)`, so Frobenius positivity of every
two-row block is strict increase of the weight-space traces from the highest weight to the middle.

**An instance of the duality data** (`jimboTwo`). `TwoRowJimboData` (PR #11644) was a named
hypothesis with no instance. Here it has one at `n = 2`, on `End(V ⊗ V) = Matrix (Fin 4) (Fin 4) R`,
with `J = 1 + Ř²` (Ř the standard `U_q(sl₂)` R-matrix on `V ⊗ V`, eigenvalues `q`, `−q⁻¹`) and `C`
the coproduct cleared Casimir `(q−q⁻¹)² Δ(F)Δ(E) + qΔ(K) + q⁻¹Δ(K)⁻¹`, both written as explicit
matrices; the only hypothesis is that `[2] = q + q⁻¹` is a unit (the semisimple locus at `n = 2`).
`J` and `C` are not defined as spectral elements: `J_eq` and `C_eq` are proved.
`jimboTwo_operator` is then the operator identity `(q² − 1)(1 + Ř²) + (1 + q⁻²) = q·C` on `V ⊗ V`.

`SpectralDualityTransferThree` gives the instance at `n = 3` on `V ⊗ V ⊗ V`.
What stays a hypothesis: the decomposition for `n ≥ 4`.

-- Ref: [jimbo1986] M. Jimbo, A q-analogue of U(gl(N+1)), Hecke algebra, and the Yang–Baxter
--   equation, Lett. Math. Phys. 11 (1986) 247–252
-- Ref: [ram1997] A. Ram, Seminormal representations of Weyl groups and Iwahori–Hecke algebras,
--   Proc. LMS 75 (1997) 99–133 (JM eigenvalues are `q^{2·content}`)
-- Ref: [okounkov-vershik1996] A. Okounkov, A. Vershik, A new approach to representation theory of
--   symmetric groups, Selecta Math. 2 (1996) 581–605 (JM elements as Casimir differences, `q = 1`)
-- Ref: [lidl-mullen-turnwald1993] R. Lidl, G. L. Mullen, G. Turnwald, Dickson Polynomials,
--   Longman 1993
-- Ref: [leitner2026] docs/audits/2026-12-05-spectral-relations-across-duality.md
-/

set_option autoImplicit false

namespace QOU.Nuclear.SpectralDualityTransfer

open Finset QOU.Nuclear.TwoRowSpinDuality QOU.Nuclear.BlockSimilarityInvariants

variable {R : Type*} [CommRing R] (q : Rˣ)

/-! ### Dickson polynomials -/

/-- The Dickson polynomial `D_k(x)` (parameter `1`): `D₀ = 2, D₁ = x, D_{k+2} = x D_{k+1} − D_k`.
It is the trace of the `k`-th power of a `2 × 2` matrix of trace `x` and determinant `1`. -/
def dick (x : R) : ℕ → R
  | 0 => 2
  | 1 => x
  | (k + 2) => x * dick x (k + 1) - dick x k

/-- `D_k` as a polynomial, for evaluation at an operator. -/
noncomputable def dickPoly : ℕ → Polynomial R
  | 0 => 2
  | 1 => Polynomial.X
  | (k + 2) => Polynomial.X * dickPoly (k + 1) - dickPoly k

theorem eval_dickPoly (x : R) : ∀ k, (dickPoly k : Polynomial R).eval x = dick x k
  | 0 => by simp [dickPoly, dick]
  | 1 => by simp [dickPoly, dick]
  | (k + 2) => by
      simp only [dickPoly, dick, Polynomial.eval_sub, Polynomial.eval_mul, Polynomial.eval_X,
        eval_dickPoly x (k + 1), eval_dickPoly x k]

/-- `D_k` is Mathlib's normalised Chebyshev polynomial `C_k` (`C_k(2 cos θ) = 2 cos kθ`), the same
polynomial as `tr Mᵏ = C_k(tr M)` for `det M = 1` in the Čech/PL eigenphase work (`Core/Braid/Eigenpair`,
PR #11687). -/
theorem dick_eq_chebyshevC (x : R) :
    ∀ k : ℕ, dick x k = (Polynomial.Chebyshev.C R (k : ℤ)).eval x
  | 0 => by simp [dick]
  | 1 => by simp [dick]
  | (k + 2) => by
      have h := Polynomial.Chebyshev.C_add_two R (k : ℤ)
      rw [show ((k + 2 : ℕ) : ℤ) = (k : ℤ) + 2 by push_cast; ring, h, dick,
        dick_eq_chebyshevC x (k + 1), dick_eq_chebyshevC x k]
      simp only [Polynomial.eval_sub, Polynomial.eval_mul, Polynomial.eval_X]
      push_cast
      ring_nf

/-- **`y^k + y^{−k} = D_k(y + y⁻¹)`** for `y = q^x`. -/
theorem qp_add_qp_neg_eq_dick (x : ℤ) :
    ∀ k : ℕ, qp q ((k : ℤ) * x) + qp q (-((k : ℤ) * x)) = dick (qp q x + qp q (-x)) k
  | 0 => by simp [dick]; norm_num
  | 1 => by simp [dick]
  | (k + 2) => by
      rw [dick, ← qp_add_qp_neg_eq_dick x (k + 1), ← qp_add_qp_neg_eq_dick x k]
      have e1 : qp q (((k + 2 : ℕ) : ℤ) * x) = qp q x * qp q (((k + 1 : ℕ) : ℤ) * x) :=
        qp_split q _ _ _ (by push_cast; ring)
      have e2 : qp q (-(((k + 2 : ℕ) : ℤ) * x)) = qp q (-x) * qp q (-(((k + 1 : ℕ) : ℤ) * x)) :=
        qp_split q _ _ _ (by push_cast; ring)
      have e3 : qp q x * qp q (-(((k + 1 : ℕ) : ℤ) * x)) = (qp q (-((k : ℤ) * x)) : R) := by
        rw [← qp_add]; congr 1; push_cast; ring
      have e4 : qp q (-x) * qp q (((k + 1 : ℕ) : ℤ) * x) = (qp q ((k : ℤ) * x) : R) := by
        rw [← qp_add]; congr 1; push_cast; ring
      rw [e1, e2]
      linear_combination (-1 : R) * e3 - e4

/-- `cas m = D₁`-coordinate: `D_k(cas m) = q^{k(m+1)} + q^{−k(m+1)}`. -/
theorem dick_cas (m k : ℕ) :
    dick (cas q m) k = qp q ((k : ℤ) * ((m : ℤ) + 1)) + (qp q (-((k : ℤ) * ((m : ℤ) + 1))) : R) := by
  rw [qp_add_qp_neg_eq_dick, cas]

/-! ### 1. Every JM power sum is a Dickson polynomial of the Casimir -/

/-- Geometric sum with step `s`: `(q^s − 1) Σ_{t<n} q^{st+c} = q^{sn+c} − q^c`. -/
theorem geomStep (s c : ℤ) (n : ℕ) :
    (qp q s - 1) * ∑ t ∈ range n, qp q (s * t + c) = qp q (s * n + c) - (qp q c : R) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [sum_range_succ, mul_add, ih]
    have h : qp q s * qp q (s * (n : ℤ) + c) = (qp q (s * ((n + 1 : ℕ) : ℤ) + c) : R) := by
      rw [← qp_add]; congr 1; push_cast; ring
    linear_combination h

/-- **The `k`-th JM power sum of the two-row diagram `(a, b)`**: `Σ_{cells} q^{2k·content}`. -/
def jmPow (k a b : ℕ) : R :=
  ∑ t ∈ range a, qp q (2 * (k : ℤ) * t + 0) + ∑ t ∈ range b, qp q (2 * (k : ℤ) * t + (-2 * k))

theorem jmPow_one (a b : ℕ) : jmPow q 1 a b = (jm q a b : R) := by
  simp [jmPow, jm]

/-- **Spectral relation for every JM power sum.**
`(q^{2k} − 1)·p_k(a,b) + 1 + q^{−2k} = q^{k(a+b−1)} · D_k(cas(a − b))`. -/
theorem jmPow_spectral (k : ℕ) {a b : ℕ} (hab : b ≤ a) :
    (qp q (2 * k) - 1) * jmPow q k a b + 1 + qp q (-2 * k)
      = qp q ((k : ℤ) * ((a : ℤ) + b - 1)) * (dick (cas q (a - b)) k : R) := by
  rw [jmPow, mul_add, geomStep, geomStep, dick_cas, mul_add, ← qp_add, ← qp_add]
  have h1 : (k : ℤ) * ((a : ℤ) + b - 1) + (k : ℤ) * (((a - b : ℕ) : ℤ) + 1)
      = 2 * k * a + 0 := by push_cast [hab]; ring
  have h2 : (k : ℤ) * ((a : ℤ) + b - 1) + -((k : ℤ) * (((a - b : ℕ) : ℤ) + 1))
      = 2 * k * b + (-2 * k) := by push_cast [hab]; ring
  rw [h1, h2, qp_zero]
  ring

/-- **Operator form under the Jimbo data.** With `J_k` the `k`-th JM power-sum central element,
`(q^{2k} − 1) J_k + (1 + q^{−2k}) = q^{k(n−1)} D_k(C)`. -/
theorem jmPow_casimir_operator {A : Type*} [Ring A] [Algebra R A] {n : ℕ}
    (D : TwoRowJimboData q A n) (k : ℕ) :
    (qp q (2 * k) - 1) • spectralElement D.e (fun i => jmPow q k (n - i) i)
        + (1 + qp q (-2 * k) : R) • (1 : A)
      = qp q ((k : ℤ) * ((n : ℤ) - 1)) • Polynomial.aeval D.C (dickPoly k : Polynomial R) := by
  have hone : (1 : A) = ∑ i, D.e i := D.complete.complete.symm
  rw [D.C_eq, aeval_sum_smul D.complete, spectralElement, hone]
  simp only [smul_sum, smul_smul, ← sum_add_distrib, ← add_smul, eval_dickPoly]
  refine sum_congr rfl (fun i _ => ?_)
  congr 1
  have hi : (i : ℕ) ≤ n - i := by have := i.2; omega
  have s := jmPow_spectral q k hi
  rw [show n - i - i = n - 2 * i by omega,
    show ((n - i : ℕ) : ℤ) + (i : ℕ) - 1 = (n : ℤ) - 1 by
      have := i.2; push_cast [show (i : ℕ) ≤ n by omega]; ring] at s
  linear_combination s

/-! ### 2. A JM eigenvalue is a difference of Casimirs -/

/-- Adding a box to the first row of `(a, b)` (content `a`):
`(q² − 1)·q^{2a} = q^{a+b}·cas(a+1−b) − q^{a+b−1}·cas(a−b)`. -/
theorem addBox_right {a b : ℕ} (hab : b ≤ a) :
    (qp q 2 - 1) * qp q (2 * a)
      = qp q ((a : ℤ) + b) * cas q (a + 1 - b) - qp q ((a : ℤ) + b - 1) * (cas q (a - b) : R) := by
  have s0 := jm_spectral q hab
  have s1 := jm_spectral q (show b ≤ a + 1 by omega)
  have hj : jm q (a + 1) b = jm q a b + (qp q (2 * a) : R) := by
    simp only [jm, sum_range_succ]; rw [show (2 : ℤ) * (a : ℕ) + 0 = 2 * a by ring]; ring
  rw [hj, show (((a + 1 : ℕ) : ℤ) + b - 1) = (a : ℤ) + b by push_cast; ring] at s1
  linear_combination s1 - s0

/-- Adding a box to the second row of `(a, b)`, `b < a` (content `b − 1`):
`(q² − 1)·q^{2(b−1)} = q^{a+b}·cas(a−b−1) − q^{a+b−1}·cas(a−b)`. -/
theorem addBox_down {a b : ℕ} (hab : b < a) :
    (qp q 2 - 1) * qp q (2 * b + (-2))
      = qp q ((a : ℤ) + b) * cas q (a - (b + 1))
        - qp q ((a : ℤ) + b - 1) * (cas q (a - b) : R) := by
  have s0 := jm_spectral q hab.le
  have s1 := jm_spectral q (show b + 1 ≤ a by omega)
  have hj : jm q a (b + 1) = jm q a b + (qp q (2 * b + (-2)) : R) := by
    simp only [jm, sum_range_succ]; ring
  rw [hj, show ((a : ℤ) + ((b + 1 : ℕ) : ℤ) - 1) = (a : ℤ) + b by push_cast; ring] at s1
  linear_combination s1 - s0

/-! ### 3. Clebsch–Gordan on the spin side becomes Hecke branching -/

/-- **Clebsch–Gordan for the Casimir** (tensoring `L(m)` with `L(1)`):
`[2]·cas(m+1) = cas(m+2) + cas(m)`. -/
theorem cas_clebschGordan (m : ℕ) :
    (qp q 1 + qp q (-1)) * cas q (m + 1) = cas q (m + 2) + (cas q m : R) := by
  simp only [cas]
  have e1 : qp q 1 * qp q (((m + 1 : ℕ) : ℤ) + 1) = (qp q (((m + 2 : ℕ) : ℤ) + 1) : R) := by
    rw [← qp_add]; congr 1; push_cast; ring
  have e2 : qp q 1 * qp q (-(((m + 1 : ℕ) : ℤ) + 1)) = (qp q (-((m : ℤ) + 1)) : R) := by
    rw [← qp_add]; congr 1
  have e3 : qp q (-1) * qp q (((m + 1 : ℕ) : ℤ) + 1) = (qp q ((m : ℤ) + 1) : R) := by
    rw [← qp_add]; congr 1; push_cast; ring
  have e4 : qp q (-1) * qp q (-(((m + 1 : ℕ) : ℤ) + 1)) = (qp q (-(((m + 2 : ℕ) : ℤ) + 1)) : R) := by
    rw [← qp_add]; congr 1; push_cast; ring
  linear_combination e1 + e2 + e3 + e4

/-- **Hecke branching from Clebsch–Gordan.** For a two-row `(a, b)` with `b < a`, its two two-row
children `(a+1, b)`, `(a, b+1)` satisfy
`(q² − 1)(p₁(a+1,b) + p₁(a,b+1)) + 2(1 + q⁻²) = q·[2]·((q² − 1)p₁(a,b) + 1 + q⁻²)`. -/
theorem jm_branching {a b : ℕ} (hab : b < a) :
    (qp q 2 - 1) * (jm q (a + 1) b + jm q a (b + 1)) + 2 * (1 + qp q (-2))
      = qp q 1 * (qp q 1 + qp q (-1)) * ((qp q 2 - 1) * jm q a b + 1 + (qp q (-2) : R)) := by
  have s0 := jm_spectral q hab.le
  have s1 := jm_spectral q (show b ≤ a + 1 by omega)
  have s2 := jm_spectral q (show b + 1 ≤ a by omega)
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt hab
  have cg := cas_clebschGordan q d
  rw [show b + d + 1 + 1 - b = d + 2 by omega] at s1
  rw [show b + d + 1 - (b + 1) = d by omega] at s2
  rw [show b + d + 1 - b = d + 1 by omega] at s0
  have n1 : qp q (((b + d + 1 + 1 : ℕ) : ℤ) + b - 1) = qp q 1 * (qp q (((b + d + 1 : ℕ) : ℤ) + b - 1) : R) :=
    qp_split q _ _ _ (by push_cast; ring)
  have n2 : qp q (((b + d + 1 : ℕ) : ℤ) + ((b + 1 : ℕ) : ℤ) - 1)
      = qp q 1 * (qp q (((b + d + 1 : ℕ) : ℤ) + b - 1) : R) :=
    qp_split q _ _ _ (by push_cast; ring)
  rw [n1] at s1
  rw [n2] at s2
  linear_combination s1 + s2 - qp q 1 * (qp q 1 + qp q (-1)) * s0
    - qp q 1 * qp q (((b + d + 1 : ℕ) : ℤ) + b - 1) * cg

/-! ### 4. Separation transfers to every power sum -/

/-- If the Casimir values of two two-row shapes of the same size have equal `D_k`, so do their
`k`-th JM power sums, and conversely when `q^{2k} − 1` is a non-zero-divisor: `p_k` separates
exactly what `D_k ∘ cas` separates. -/
theorem jmPow_eq_iff [IsDomain R] (k : ℕ) (hk : qp q (2 * k) ≠ (1 : R)) {a b a' b' : ℕ}
    (hab : b ≤ a) (hab' : b' ≤ a') (hn : a + b = a' + b') :
    jmPow q k a b = (jmPow q k a' b' : R) ↔
      dick (cas q (a - b)) k = (dick (cas q (a' - b')) k : R) := by
  have s := jmPow_spectral q k hab
  have s' := jmPow_spectral q k hab'
  have hn' : ((a' : ℤ) + b' - 1) = ((a : ℤ) + b - 1) := by
    have : (a' : ℤ) + b' = a + b := by exact_mod_cast hn.symm
    rw [this]
  rw [hn'] at s'
  have hu : qp q ((k : ℤ) * ((a : ℤ) + b - 1)) ≠ (0 : R) := Units.ne_zero _
  have hk' : qp q (2 * k) - 1 ≠ (0 : R) := sub_ne_zero.mpr hk
  constructor
  · intro h
    rw [h, s'] at s
    exact (mul_left_cancel₀ hu s).symm
  · intro h
    rw [h, ← s'] at s
    have h2 : (qp q (2 * k) - 1) * jmPow q k a b = (qp q (2 * k) - 1) * (jmPow q k a' b' : R) := by
      linear_combination s
    exact mul_left_cancel₀ hk' h2


/-! ### 5. Categorical form: the JM product is the ribbon twist -/

/-- **The product of the JM eigenvalues of the two-row diagram `(a, b)`**, `∏_{cells} q^{2c}`: the
eigenvalue of the full twist `Δ² = L₁L₂⋯Lₙ` (Hecke normalisation) on the block. -/
def jmProd (a b : ℕ) : R :=
  (∏ t ∈ range a, qp q (2 * (t : ℤ))) * ∏ t ∈ range b, qp q (2 * (t : ℤ) - 2)

theorem prod_qp_range (f : ℕ → ℤ) (n : ℕ) :
    ∏ t ∈ range n, qp q (f t) = (qp q (∑ t ∈ range n, f t) : R) := by
  induction n with
  | zero => simp
  | succ n ih => rw [prod_range_succ, ih, sum_range_succ, qp_add]

theorem sum_range_two_mul (a : ℕ) : ∑ t ∈ range a, 2 * (t : ℤ) = (a : ℤ) * (a - 1) := by
  induction a with
  | zero => simp
  | succ a ih => rw [sum_range_succ, ih]; push_cast; ring

/-- `∏_{cells} q^{2c} = q^{a(a−1) + b(b−3)}`. -/
theorem jmProd_eq (a b : ℕ) :
    jmProd q a b = (qp q ((a : ℤ) * (a - 1) + (b : ℤ) * (b - 3)) : R) := by
  rw [jmProd, prod_qp_range, prod_qp_range, ← qp_add, sum_range_two_mul]
  congr 1
  have : ∑ t ∈ range b, (2 * (t : ℤ) - 2) = ∑ t ∈ range b, 2 * (t : ℤ) - 2 * b := by
    rw [sum_sub_distrib]; simp [mul_comm]
  rw [this, sum_range_two_mul]
  ring

/-- **Full twist = ribbon twist, block by block.** With `n = a + b`, `m = a − b`,
`(∏_{cells} q^{2c})² · q^{3n} · q^{−n(n−1)} = q^{m(m+2)}`.
Read with `q^{1/2}`: the full braid twist `q^{−n(n−1)/2}·∏ q^{2c}` times `θ_V^{n} = q^{3n/2}` is
`θ_{L(m)} = q^{m(m+2)/2}`, the categorical identity `θ_{V^{⊗n}} = θ_V^{⊗n} ∘ Δ²` on the spin-`m/2`
isotypic block. So the multiplicative JM invariant transfers to the twist exactly as the additive
one (`jm_spectral`) transfers to the Casimir. -/
theorem jmProd_twist {a b : ℕ} (hab : b ≤ a) :
    jmProd q a b ^ 2 * qp q (3 * ((a : ℤ) + b)) * qp q (-(((a : ℤ) + b) * ((a : ℤ) + b - 1)))
      = (qp q (((a - b : ℕ) : ℤ) * (((a - b : ℕ) : ℤ) + 2)) : R) := by
  rw [jmProd_eq, pow_two, ← qp_add, ← qp_add, ← qp_add]
  congr 1
  push_cast [hab]
  ring


/-! ### 6. Markov compatibility forces the dual dimensions (mass-tower M5)

A trace on the tower of two-row quotients assigns a weight `t n m` to (a minimal idempotent of) the
block of spin `m/2` at level `n`. **Tower consistency** (the trace on level `n+1` restricts to the trace
on level `n`; branching = Clebsch–Gordan with `V`) reads
`t n m = t (n+1) (m+1) + t (n+1) (m−1)` (`t n 0 = t (n+1) 1`). **Markov scaling** is
`t n m = sⁿ · w m`. Together they force `l · w m = w (m+1) + w (m−1)`, `l = s⁻¹`, so
`w m = w 0 · U_m(l)` (Chebyshev of the second kind), and at the Markov value `l = [2]`,
`w m = w 0 · [m+1]`: the quantum dimension of the **dual** spin block. Hecke dimensions `f^λ` satisfy
the Pascal recursion in the other direction (adding a box), which is the multiplicity swap of the
duality. So a centre chart normalised by `f^λ` (`E_Z`) cannot be Markov-compatible, and a
Markov-compatible one is the Markov trace. -/

/-- `U_m(l)`: `U₀ = 1, U₁ = l, U_{m+2} = l U_{m+1} − U_m` (character of spin `m/2` at trace `l`). -/
def chebU (l : R) : ℕ → R
  | 0 => 1
  | 1 => l
  | (k + 2) => l * chebU l (k + 1) - chebU l k

/-- Stationary harmonic weights for the two-row Bratteli diagram with parameter `l`. -/
def IsStationaryHarmonic (l : R) (w : ℕ → R) : Prop :=
  l * w 0 = w 1 ∧ ∀ m, l * w (m + 1) = w (m + 2) + w m

/-- **Uniqueness:** a stationary harmonic weight is `w 0 · U_m(l)`. -/
theorem harmonic_eq_chebU {l : R} {w : ℕ → R} (hw : IsStationaryHarmonic l w) :
    ∀ m, w m = w 0 * chebU l m
  | 0 => by simp [chebU]
  | 1 => by rw [← hw.1, chebU]; ring
  | (k + 2) => by
      have h := hw.2 k
      rw [chebU]
      have h' : w (k + 2) = l * w (k + 1) - w k := by linear_combination -h
      rw [h', harmonic_eq_chebU hw (k + 1), harmonic_eq_chebU hw k]
      ring

/-- **Markov scaling + tower consistency ⇒ stationary harmonic.** -/
theorem stationary_of_tower {t : ℕ → ℕ → R} {w : ℕ → R} {s l : R} (hsl : s * l = 1)
    (hscale : ∀ n m, t n m = s ^ n * w m)
    (h0 : ∀ n, t n 0 = t (n + 1) 1)
    (hcons : ∀ n m, t n (m + 1) = t (n + 1) (m + 2) + t (n + 1) m) :
    IsStationaryHarmonic l w := by
  have key : ∀ (a b : R), s * a = b → a = l * b := fun a b h => by
    rw [← h, ← mul_assoc, mul_comm l s, hsl, one_mul]
  refine ⟨?_, fun m => ?_⟩
  · have h := h0 0
    rw [hscale, hscale] at h
    simp only [pow_zero, one_mul, zero_add, pow_one] at h
    exact (key _ _ h.symm).symm
  · have h := hcons 0 m
    rw [hscale, hscale, hscale] at h
    simp only [pow_zero, one_mul, zero_add, pow_one] at h
    rw [key (w (m + 2) + w m) (w (m + 1)) (by rw [h]; ring)]

/-- The quantum integers obey the spin-`1/2` Clebsch–Gordan recursion
`[2]·[k+2] = [k+3] + [k+1]`. -/
theorem qnum_clebschGordan (k : ℕ) :
    qnum q 2 * qnum q (k + 2) = qnum q (k + 3) + (qnum q (k + 1) : R) := by
  have hxy : qp q 1 * qp q (-1) = (1 : R) := by rw [mul_comm]; exact qp_neg_mul q 1
  have h2 : qnum q 2 = qp q 1 + (qp q (-1) : R) := by
    simp [qnum, Finset.sum_range_succ]
  have a2 := qnum_succ q (k + 2)
  have a1 := qnum_succ q (k + 1)
  have e1 : qp q ((k + 2 : ℕ) : ℤ) = qp q 1 * (qp q ((k + 1 : ℕ) : ℤ) : R) :=
    qp_split q _ _ _ (by push_cast; ring)
  rw [show k + 3 = k + 2 + 1 from rfl, a2, a1, h2, e1]
  linear_combination (qnum q (k + 1)) * hxy

/-- `U_m([2]) = [m+1]`. -/
theorem chebU_qnum_two : ∀ m, chebU (qnum q 2) m = (qnum q (m + 1) : R)
  | 0 => by simp [chebU, qnum]
  | 1 => by simp [chebU]
  | (k + 2) => by
      rw [chebU, chebU_qnum_two (k + 1), chebU_qnum_two k, qnum_clebschGordan]
      ring

/-- **The quantum dimensions are stationary harmonic** at `l = [2]`. -/
theorem qnum_isStationaryHarmonic :
    IsStationaryHarmonic (qnum q 2) (fun m => (qnum q (m + 1) : R)) := by
  refine ⟨by simp [qnum], fun m => ?_⟩
  simpa using qnum_clebschGordan q m

/-- **M5: Markov-compatible block weights are the dual quantum dimensions.** Any tower trace on the
two-row quotients with Markov scaling `t n m = sⁿ w m`, `s·[2] = 1`, has `w m = w 0 · [m+1]`. -/
theorem markov_weights_eq_qdim {t : ℕ → ℕ → R} {w : ℕ → R} {s : R}
    (hs : s * qnum q 2 = 1) (hscale : ∀ n m, t n m = s ^ n * w m)
    (h0 : ∀ n, t n 0 = t (n + 1) 1)
    (hcons : ∀ n m, t n (m + 1) = t (n + 1) (m + 2) + t (n + 1) m) :
    ∀ m, w m = w 0 * qnum q (m + 1) := fun m => by
  rw [harmonic_eq_chebU (stationary_of_tower hs hscale h0 hcons) m, chebU_qnum_two]


/-! ### 7. Reading-3 (Frobenius) positivity on the spin side

On `V^{⊗n}` the weight space with `j` copies of `v₁` (weight `n − 2j`) meets `L(n−2k)` in one line
exactly when `k ≤ j ≤ n − k`. So for an operator `x` commuting with `U_q(sl₂)`, the trace of `x` on
that weight space is `t j = Σ_{k ≤ min(j, n−j)} χ_k(x)`, with `χ_k` the Hecke block character of
`(n−k, k)`. Inverting: **`χ_k(x) = t k − t (k−1)`**. Reading 3 (every two-row block character
positive) is therefore the spin-side statement that the weight-space traces of `x` **strictly
increase** from the highest weight to the middle. -/

/-- If `t j = Σ_{k ≤ j} χ k` (`j ≤ n/2`), the block characters are consecutive differences. -/
theorem blockChar_eq_sub {χ t : ℕ → R} (ht : ∀ j, t j = ∑ k ∈ range (j + 1), χ k) (k : ℕ) :
    χ (k + 1) = t (k + 1) - t k := by
  rw [ht, ht, sum_range_succ]; ring

/-- **Reading 3 on the spin side.** Over an ordered ring, every block character `χ 0, …, χ K` is
positive iff `t 0 > 0` and the weight-space traces strictly increase up to `K`. -/
theorem reading3_iff_increasing {S : Type*} [CommRing S] [PartialOrder S] [IsOrderedRing S]
    {χ t : ℕ → S} (ht : ∀ j, t j = ∑ k ∈ range (j + 1), χ k) (K : ℕ) :
    (∀ k ≤ K, 0 < χ k) ↔ (0 < t 0 ∧ ∀ k < K, t k < t (k + 1)) := by
  have h0 : t 0 = χ 0 := by rw [ht]; simp
  have hd : ∀ k, χ (k + 1) = t (k + 1) - t k := blockChar_eq_sub ht
  constructor
  · intro h
    refine ⟨h0 ▸ h 0 (Nat.zero_le _), fun k hk => ?_⟩
    have := h (k + 1) hk
    rw [hd] at this
    exact sub_pos.mp this
  · rintro ⟨h0', hinc⟩ k hk
    cases k with
    | zero => exact h0 ▸ h0'
    | succ k => rw [hd]; exact sub_pos.mpr (hinc k hk)


/-! ### 8. An instance of the two-row Jimbo data at `n = 2` -/

section Instance

open Polynomial

theorem qp_two : qp q 2 = (qp q 1 : R) ^ 2 := by
  rw [show (2 : ℤ) = 1 + 1 by norm_num, qp_add]; ring

theorem qp_neg_two : qp q (-2) = (qp q (-1) : R) ^ 2 := by
  rw [show (-2 : ℤ) = -1 + -1 by norm_num, qp_add]; ring

theorem qp_three : qp q 3 = (qp q 1 : R) ^ 3 := by
  rw [show (3 : ℤ) = 1 + 2 by norm_num, qp_add, qp_two]; ring

theorem qp_neg_three : qp q (-3) = (qp q (-1) : R) ^ 3 := by
  rw [show (-3 : ℤ) = -1 + -2 by norm_num, qp_add, qp_neg_two]; ring

theorem qp_one_mul_qp_neg_one : qp q 1 * qp q (-1) = (1 : R) := by
  rw [mul_comm]; exact qp_neg_mul q 1

variable {A : Type*} [Ring A] [Algebra R A]

/-- If `p − p' = Q·r` and `Q(T) = 0` then `p(T) = p'(T)`. -/
theorem aeval_eq_of_sub_eq_mul {T : A} {Q p p' r : R[X]} (hT : aeval T Q = 0)
    (h : p - p' = Q * r) : aeval T p = aeval T p' := by
  have := congrArg (aeval T) h
  rw [map_sub, map_mul, hT, zero_mul] at this
  exact sub_eq_zero.mp this

/-- The Hecke quadratic `(X − q)(X + q⁻¹) = X² − (q − q⁻¹)X − 1`. -/
noncomputable def heckeQuad : R[X] := X ^ 2 - C (qp q 1 - qp q (-1)) * X - 1

/-- The two isotypic idempotents `(T + q⁻¹)/[2]` (symmetric, `k = 0`) and `(q − T)/[2]`
(antisymmetric, `k = 1`), as polynomials, with `s = [2]⁻¹`. -/
noncomputable def idemPoly (s : R) : Fin 2 → R[X] :=
  ![C s * (X + C (qp q (-1))), C s * (C (qp q 1) - X)]

/-- **The two-row Jimbo data of any Hecke generator.** If `T ∈ A` satisfies the Hecke relation
`(T − q)(T + q⁻¹) = 0` and `[2] = q + q⁻¹` has inverse `s`, the polynomials `idemPoly` give
complete orthogonal idempotents, the JM sum `1 + T²` acts by the content sums of `(2)` and `(1,1)`,
and `(q − q⁻¹)² T + (2q − q⁻¹ + q⁻³)` acts by the Casimir values `cas 2`, `cas 0`. -/
noncomputable def jimboOfHecke (T : A) (hT : aeval T (heckeQuad q) = 0) (s : R)
    (hs : s * (qp q 1 + qp q (-1)) = 1) : TwoRowJimboData q A 2 where
  e i := aeval T (idemPoly q s i)
  complete := by
    have hxy := qp_one_mul_qp_neg_one q
    have hsC : C s * (C (qp q 1) + C (qp q (-1))) = (1 : R[X]) := by
      rw [← C_add, ← C_mul, hs, C_1]
    have hxyC : C (qp q 1) * C (qp q (-1)) = (1 : R[X]) := by rw [← C_mul, hxy, C_1]
    refine ⟨⟨fun i => ?_, fun i j hij => ?_⟩, ?_⟩
    · show aeval T _ * aeval T _ = aeval T _
      rw [← map_mul]
      refine aeval_eq_of_sub_eq_mul hT (r := C s ^ 2 * (if i = 0 then 1 else 1)) ?_
      fin_cases i <;> simp [idemPoly, heckeQuad] <;> grind
    · show aeval T _ * aeval T _ = 0
      rw [← map_mul, ← map_zero (aeval (R := R) T)]
      fin_cases i <;> fin_cases j
      · exact absurd rfl hij
      · refine aeval_eq_of_sub_eq_mul hT (r := -C s ^ 2) ?_
        simp [idemPoly, heckeQuad]
        grind
      · refine aeval_eq_of_sub_eq_mul hT (r := -C s ^ 2) ?_
        simp [idemPoly, heckeQuad]
        grind
      · exact absurd rfl hij
    · rw [Fin.sum_univ_two, ← map_add, ← map_one (aeval (R := R) T)]
      congr 1
      simp [idemPoly]
      linear_combination hsC
  J := aeval T (1 + X ^ 2)
  J_eq := by
    have hxy := qp_one_mul_qp_neg_one q
    have hsC : C s * (C (qp q 1) + C (qp q (-1))) = (1 : R[X]) := by
      rw [← C_add, ← C_mul, hs, C_1]
    have hxyC : C (qp q 1) * C (qp q (-1)) = (1 : R[X]) := by rw [← C_mul, hxy, C_1]
    rw [spectralElement, Fin.sum_univ_two]
    simp only [Fin.val_zero, Fin.val_one, ← map_smul, ← map_add]
    refine aeval_eq_of_sub_eq_mul hT (r := 1) ?_
    simp [idemPoly, heckeQuad, jm, Finset.sum_range_succ, Polynomial.smul_eq_C_mul]
    norm_num [qp_two, qp_neg_two]
    grind
  C := aeval T (C ((qp q 1 - qp q (-1)) ^ 2) * X + C (2 * qp q 1 - qp q (-1) + qp q (-1) ^ 3))
  C_eq := by
    have hxy := qp_one_mul_qp_neg_one q
    have hsC : C s * (C (qp q 1) + C (qp q (-1))) = (1 : R[X]) := by
      rw [← C_add, ← C_mul, hs, C_1]
    have hxyC : C (qp q 1) * C (qp q (-1)) = (1 : R[X]) := by rw [← C_mul, hxy, C_1]
    rw [spectralElement, Fin.sum_univ_two]
    simp only [Fin.val_zero, Fin.val_one, ← map_smul, ← map_add]
    congr 1
    simp [idemPoly, cas, Polynomial.smul_eq_C_mul, map_ofNat]
    norm_num [qp_three, qp_neg_three]
    linear_combination
      (-X * C (qp q 1) ^ 2 + X * C (qp q 1) * C (qp q (-1)) - X * C (qp q (-1)) ^ 2 + X
        - C (qp q 1) ^ 2 * C (qp q (-1)) + C (qp q 1) * C (qp q (-1)) ^ 2 - C (qp q 1)
        - C (qp q (-1)) ^ 3) * hsC + (-X - C (qp q 1) + C (qp q (-1))) * hxyC

/-! #### The concrete instance on `End(V ⊗ V)` -/

open Matrix
open scoped Kronecker

/-- `End(V)`, `V = R²` with weight basis `v₀, v₁` (spin `1/2`, `m = 1` in `TwoRowSpinDuality`). -/
abbrev M2 (R : Type*) [CommRing R] := Matrix (Fin 2) (Fin 2) R
/-- `End(V ⊗ V)`. -/
abbrev M4 (R : Type*) [CommRing R] := Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) R

/-- `E v₁ = v₀`. -/
def E1 : M2 R := !![0, 1; 0, 0]
/-- `F v₀ = v₁`. -/
def F1 : M2 R := !![0, 0; 1, 0]
/-- `K = diag(q, q⁻¹)`. -/
def K1 : M2 R := !![qp q 1, 0; 0, qp q (-1)]
/-- `K⁻¹ = diag(q⁻¹, q)`. -/
def Kinv1 : M2 R := !![qp q (-1), 0; 0, qp q 1]

/-- Coproduct `Δ(K) = K ⊗ K`. -/
def DK : M4 R := K1 q ⊗ₖ K1 q
/-- `Δ(K⁻¹) = K⁻¹ ⊗ K⁻¹`. -/
def DKinv : M4 R := Kinv1 q ⊗ₖ Kinv1 q
/-- Coproduct `Δ(E) = E ⊗ K + 1 ⊗ E`. -/
def DE : M4 R := E1 ⊗ₖ K1 q + (1 : M2 R) ⊗ₖ E1
/-- Coproduct `Δ(F) = F ⊗ 1 + K⁻¹ ⊗ F`. -/
def DF : M4 R := F1 ⊗ₖ (1 : M2 R) + Kinv1 q ⊗ₖ F1

/-- **The coproduct cleared Casimir on `V ⊗ V`**: `(q − q⁻¹)² Δ(F)Δ(E) + q Δ(K) + q⁻¹ Δ(K⁻¹)`. -/
def casimirVV : M4 R :=
  (qp q 1 - qp q (-1)) ^ 2 • (DF q * DE q) + qp q 1 • DK q + qp q (-1) • DKinv q

/-- The 2 × 2 matrix units used to write the R-matrix. -/
def e00 : M2 R := !![1, 0; 0, 0]
def e01 : M2 R := !![0, 1; 0, 0]
def e10 : M2 R := !![0, 0; 1, 0]
def e11 : M2 R := !![0, 0; 0, 1]

/-- **The standard `U_q(sl₂)` braiding on `V ⊗ V`** (flip composed with the R-matrix), in the basis
`v₀₀, v₀₁, v₁₀, v₁₁`: `[[q,0,0,0],[0,0,1,0],[0,1,q−q⁻¹,0],[0,0,0,q]]`. -/
def Rcheck : M4 R :=
  qp q 1 • (e00 ⊗ₖ e00 + e11 ⊗ₖ e11) + (e01 ⊗ₖ e10 + e10 ⊗ₖ e01)
    + (qp q 1 - qp q (-1)) • (e11 ⊗ₖ e00)

/-- Entrywise equality of `4 × 4` matrices indexed by `Fin 2 × Fin 2`. -/
theorem M4_ext_iff {X Y : M4 R} :
    X = Y ↔ ∀ i j k l : Fin 2, X (i, j) (k, l) = Y (i, j) (k, l) := by
  constructor
  · rintro rfl; simp
  · intro h; ext ⟨i, j⟩ ⟨k, l⟩; exact h i j k l

/-- **Hecke relation:** `Ř² = (q − q⁻¹) Ř + 1`, i.e. `(Ř − q)(Ř + q⁻¹) = 0`. -/
theorem Rcheck_sq : Rcheck q * Rcheck q = (qp q 1 - qp q (-1)) • Rcheck q + (1 : M4 R) := by
  have hxy := qp_one_mul_qp_neg_one q
  rw [M4_ext_iff]
  intro i j k l
  fin_cases i <;> fin_cases j <;> fin_cases k <;> fin_cases l <;>
    simp [Rcheck, e00, e01, e10, e11, Matrix.mul_apply, Fintype.sum_prod_type,
      Fin.sum_univ_two] <;> grind

theorem aeval_Rcheck_heckeQuad : aeval (Rcheck q) (heckeQuad q) = 0 := by
  have h : aeval (Rcheck q) (heckeQuad q)
      = Rcheck q * Rcheck q - (qp q 1 - qp q (-1)) • Rcheck q - 1 := by
    simp [heckeQuad, Algebra.algebraMap_eq_smul_one, pow_two, sub_mul, sub_smul]
  rw [h, Rcheck_sq]
  abel

/-- `Ř` is a `U_q(sl₂)`-module map: it commutes with `Δ(K)`. -/
theorem Rcheck_comm_DK : Rcheck q * DK q = DK q * Rcheck q := by
  rw [M4_ext_iff]
  intro i j k l
  fin_cases i <;> fin_cases j <;> fin_cases k <;> fin_cases l <;>
    simp [Rcheck, DK, K1, e00, e01, e10, e11, Matrix.mul_apply, Fintype.sum_prod_type,
      Fin.sum_univ_two] <;> ring

/-- `Ř` commutes with `Δ(E)`. -/
theorem Rcheck_comm_DE : Rcheck q * DE q = DE q * Rcheck q := by
  have hxy := qp_one_mul_qp_neg_one q
  rw [M4_ext_iff]
  intro i j k l
  fin_cases i <;> fin_cases j <;> fin_cases k <;> fin_cases l <;>
    simp [Rcheck, DE, K1, E1, e00, e01, e10, e11, Matrix.mul_apply, Fintype.sum_prod_type,
      Fin.sum_univ_two, Matrix.one_apply] <;> grind

/-- `Ř` commutes with `Δ(F)`. -/
theorem Rcheck_comm_DF : Rcheck q * DF q = DF q * Rcheck q := by
  have hxy := qp_one_mul_qp_neg_one q
  rw [M4_ext_iff]
  intro i j k l
  fin_cases i <;> fin_cases j <;> fin_cases k <;> fin_cases l <;>
    simp [Rcheck, DF, Kinv1, F1, e00, e01, e10, e11, Matrix.mul_apply, Fintype.sum_prod_type,
      Fin.sum_univ_two, Matrix.one_apply] <;> grind

/-- **The coproduct Casimir is a polynomial in `Ř`:**
`C_{V⊗V} = (q − q⁻¹)² Ř + (2q − q⁻¹ + q⁻³)·1`. -/
theorem casimirVV_eq : casimirVV q
    = (qp q 1 - qp q (-1)) ^ 2 • Rcheck q
      + (2 * qp q 1 - qp q (-1) + qp q (-1) ^ 3) • (1 : M4 R) := by
  have hxy := qp_one_mul_qp_neg_one q
  rw [M4_ext_iff]
  intro i j k l
  fin_cases i <;> fin_cases j <;> fin_cases k <;> fin_cases l <;>
    simp [casimirVV, Rcheck, DE, DF, DK, DKinv, K1, Kinv1, E1, F1, e00, e01, e10, e11,
      Matrix.mul_apply, Fintype.sum_prod_type, Fin.sum_univ_two, Matrix.one_apply] <;> grind

/-- **An instance of `TwoRowJimboData` at `n = 2`**, on `End(V ⊗ V)`, for any commutative ring in
which `[2] = q + q⁻¹` is a unit (inverse `s`). -/
noncomputable def jimboTwo (s : R) (hs : s * (qp q 1 + qp q (-1)) = 1) :
    TwoRowJimboData q (M4 R) 2 :=
  jimboOfHecke q (Rcheck q) (aeval_Rcheck_heckeQuad q) s hs

/-- In `jimboTwo` the JM element is `L₁ + L₂ = 1 + Ř²`. -/
theorem jimboTwo_J (s : R) (hs : s * (qp q 1 + qp q (-1)) = 1) :
    (jimboTwo q s hs).J = 1 + Rcheck q * Rcheck q := by
  simp [jimboTwo, jimboOfHecke, pow_two]

/-- In `jimboTwo` the Casimir is the coproduct Casimir of `U_q(sl₂)` on `V ⊗ V`. -/
theorem jimboTwo_C (s : R) (hs : s * (qp q 1 + qp q (-1)) = 1) :
    (jimboTwo q s hs).C = casimirVV q := by
  rw [casimirVV_eq]
  simp only [jimboTwo, jimboOfHecke, map_add, map_mul, aeval_C, aeval_X,
    Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul]
  rw [add_smul]

/-- **The spectral relation as an operator identity on `V ⊗ V`:**
`(q² − 1)(1 + Ř²) + (1 + q⁻²)·1 = q · C_{V⊗V}`. -/
theorem jimboTwo_operator (s : R) (hs : s * (qp q 1 + qp q (-1)) = 1) :
    (qp q 2 - 1) • (1 + Rcheck q * Rcheck q) + (1 + qp q (-2) : R) • (1 : M4 R)
      = qp q 1 • casimirVV q := by
  have h := jm_casimir_operator q (jimboTwo q s hs)
  rw [jimboTwo_J, jimboTwo_C] at h
  simpa using h


/-- **Worked check at `n = 2`.** For `x = α + β·Ř` (the commutant of `U_q(sl₂)` on `V ⊗ V`), the
weight-space traces are `t 0 = x(v₀₀) = α + βq` and `t 1 = α·2 + β(q − q⁻¹)`, and their difference
is the antisymmetric block character `α − βq⁻¹` (`Ř` acts by `−q⁻¹` there). -/
theorem weightTrace_two (α β : R) :
    let x : M4 R := α • (1 : M4 R) + β • Rcheck q
    x (0, 0) (0, 0) = α + β * qp q 1 ∧
      (x (0, 1) (0, 1) + x (1, 0) (1, 0)) - x (0, 0) (0, 0) = α - β * qp q (-1) := by
  simp [Rcheck, e00, e01, e10, e11]
  ring

end Instance

end QOU.Nuclear.SpectralDualityTransfer
