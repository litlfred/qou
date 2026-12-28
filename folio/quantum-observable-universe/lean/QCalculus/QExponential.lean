import QCalculus.QuantumDilogarithmInfinite
import MathlibExt.CitedClusterDilog
import Mathlib.RingTheory.PowerSeries.Derivative

/-!
# The `q`-exponential: infinite product, difference relation, inverse, logarithm

Goncharov–Kenyon, *Dimers and cluster integrable systems*, eqs. (34)–(35), and Fock–Goncharov,
*Cluster ensembles, quantization and the dilogarithm*, eqs. (51)–(53), study the power series

  `Ψ_q(x) = Π_{a ≥ 1} (1 + q^{2a-1} x)⁻¹`.

Everything here is an identity of power series in `x` over a commutative ring `A` that contains `q`
and in which every `1 - q^{2k}` with `k ≥ 1` is a unit. No limit and no topology is used. Such rings
are `R⟦q⟧`, `R((q))`, and any field in which `q` is not a root of unity.

* `psi q` is the series `Σ_n (Π_{k=1}^n q/(q^{2k} - 1)) xⁿ`, and `psiInv q` is
  `Σ_n q^{n²}/((1-q²)(1-q⁴)⋯(1-q^{2n})) xⁿ`.
* `psi_mul_psiInv`: the two are inverse to each other.
* `rescale_psi`: the difference relation `Ψ_q(q²x) = (1 + qx) Ψ_q(x)`.
* `eq_const_mul_psi`: every power series that satisfies this relation is a constant times `Ψ_q`.
  `eq_of_rescale` gives the uniqueness when the `1 - q^{2k}` are only non-zero-divisors.
* `prod_mul_psi`: `Π_{a=1}^N (1 + q^{2a-1}x) · Ψ_q(x) = Ψ_q(q^{2N}x)`, the finite form of the
  product.
* `dvd_prod_sub_psiInv`: the partial products agree with `Ψ_q⁻¹` modulo `q^{2N}`, in every such
  ring. In `R⟦q⟧` this says that the infinite product converges `q`-adically to `Ψ_q⁻¹`:
  `coeff_prod_eq`.
* `psi_inv`: `Ψ_{q⁻¹}(x) = Ψ_q(x)⁻¹` (Fock–Goncharov (53)), for a unit `q`.
* `theta_psi`: the logarithmic derivative, `x Ψ_q'(x) = Ψ_q(x) Σ_{n≥1} (-q)ⁿ/(1 - q^{2n}) xⁿ`, and
  `eq_psi_of_logDeriv`: over a ring without additive torsion this equation and `Ψ_q(0) = 1`
  determine `Ψ_q`.

## A sign in the source

Fock–Goncharov, p. 34, print `log Ψ_q(x) = L₂(x; q)` with `L₂(x; q) = Σ_{n≥1} xⁿ/(n (qⁿ - q⁻ⁿ))`.
Since `(-q)ⁿ/(1 - q^{2n}) = -(-1)ⁿ/(qⁿ - q⁻ⁿ)`, `theta_psi` gives
`log Ψ_q(x) = -Σ_{n≥1} (-x)ⁿ/(n (qⁿ - q⁻ⁿ)) = -L₂(-x; q)`; the printed sign already fails at order
`x²`.

-- Ref: [goncharov-kenyon2013] eqs. (34)–(35), §4.1.3
-- Ref: [fock-goncharov2009] eqs. (51)–(53), §3
-/

set_option autoImplicit false

open PowerSeries Finset

namespace QCalculus.QExponential

section General

variable {A : Type*} [CommRing A]

/-- `1/((1-q²)(1-q⁴)⋯(1-q^{2n}))`. -/
noncomputable def invFac (q : A) (n : ℕ) : A :=
  ∏ k ∈ range n, Ring.inverse (1 - q ^ (2 * (k + 1)))

/-- `Ψ_q(x) = Σ_n (-q)ⁿ/((1-q²)⋯(1-q^{2n})) xⁿ`.
Cited result: arxiv-1107.5588v2#equation:34
Cited result: arxiv-math-0311245v7#equation:51 -/
noncomputable def psi (q : A) : A⟦X⟧ := mk fun n => (-q) ^ n * invFac q n

/-- `Ψ_q(x)⁻¹ = Σ_n q^{n²}/((1-q²)⋯(1-q^{2n})) xⁿ`. -/
noncomputable def psiInv (q : A) : A⟦X⟧ := mk fun n => q ^ (n ^ 2) * invFac q n

/-- Every `1 - q^{2k}` with `k ≥ 1` is a unit. -/
def Generic (q : A) : Prop := ∀ k : ℕ, IsUnit (1 - q ^ (2 * (k + 1)))

theorem invFac_succ {q : A} (h : Generic q) (n : ℕ) :
    invFac q (n + 1) * (1 - q ^ (2 * (n + 1))) = invFac q n := by
  rw [invFac, prod_range_succ, mul_assoc, Ring.inverse_mul_cancel _ (h n), mul_one, invFac]

@[simp] theorem constantCoeff_psi (q : A) : constantCoeff (psi q) = 1 := by
  simp [psi, invFac, ← coeff_zero_eq_constantCoeff_apply]

@[simp] theorem constantCoeff_psiInv (q : A) : constantCoeff (psiInv q) = 1 := by
  simp [psiInv, invFac, ← coeff_zero_eq_constantCoeff_apply]

theorem coeff_succ_linear (c : A) (f : A⟦X⟧) (n : ℕ) :
    coeff (n + 1) ((1 + C c * X) * f) = coeff (n + 1) f + c * coeff n f := by
  rw [add_mul, one_mul, map_add, mul_assoc, coeff_C_mul, coeff_succ_X_mul]

theorem constantCoeff_rescale (c : A) (f : A⟦X⟧) :
    constantCoeff (rescale c f) = constantCoeff f := by
  rw [← coeff_zero_eq_constantCoeff_apply, coeff_rescale, pow_zero, one_mul,
    coeff_zero_eq_constantCoeff_apply]

/-- **The difference relation** `Ψ_q(q²x) = (1 + qx) Ψ_q(x)`.
Cited result: arxiv-1107.5588v2#equation:34
Cited result: arxiv-math-0311245v7#equation:51 -/
theorem rescale_psi {q : A} (h : Generic q) :
    rescale (q ^ 2) (psi q) = (1 + C q * X) * psi q := by
  ext n
  cases n with
  | zero => simp
  | succ n =>
    rw [coeff_succ_linear, coeff_rescale, psi, coeff_mk, coeff_mk, ← invFac_succ h n]
    ring

/-- `(1 + qx) Ψ_q(q²x)⁻¹ = Ψ_q(x)⁻¹`. -/
theorem rescale_psiInv {q : A} (h : Generic q) :
    (1 + C q * X) * rescale (q ^ 2) (psiInv q) = psiInv q := by
  ext n
  cases n with
  | zero => simp [constantCoeff_rescale]
  | succ n =>
    rw [coeff_succ_linear, coeff_rescale, coeff_rescale, psiInv, coeff_mk, coeff_mk,
      ← invFac_succ h n]
    ring

/-- **Uniqueness.** When no `1 - q^{2k}` with `k ≥ 1` is a zero divisor, two power series that
satisfy the difference relation and have the same constant term are equal. -/
theorem eq_of_rescale {q : A} (h : ∀ k : ℕ, IsLeftRegular (1 - q ^ (2 * (k + 1)))) {f g : A⟦X⟧}
    (hf : rescale (q ^ 2) f = (1 + C q * X) * f) (hg : rescale (q ^ 2) g = (1 + C q * X) * g)
    (h0 : constantCoeff f = constantCoeff g) : f = g := by
  ext n
  induction n with
  | zero => simpa using h0
  | succ n ih =>
    have e1 := congrArg (coeff (n + 1)) hf
    have e2 := congrArg (coeff (n + 1)) hg
    rw [coeff_succ_linear, coeff_rescale] at e1 e2
    refine h n ?_
    change (1 - q ^ (2 * (n + 1))) * coeff (n + 1) f = (1 - q ^ (2 * (n + 1))) * coeff (n + 1) g
    rw [pow_mul]
    linear_combination -e1 + e2 - q * ih

/-- **`Ψ_q` is characterised up to a constant by the difference relation.** The solutions are
exactly the multiples `c Ψ_q`, and `c` is the constant term.
Cited result: arxiv-1107.5588v2#equation:34
Cited result: arxiv-math-0311245v7#equation:51 -/
theorem eq_const_mul_psi {q : A} (h : Generic q) (f : A⟦X⟧) :
    rescale (q ^ 2) f = (1 + C q * X) * f ↔ f = C (constantCoeff f) * psi q := by
  have hc : ∀ c : A, rescale (q ^ 2) (C c * psi q) = (1 + C q * X) * (C c * psi q) := by
    intro c
    have e : rescale (q ^ 2) (C c : A⟦X⟧) = C c := by
      ext n
      rw [coeff_rescale, coeff_C]
      split_ifs with hn
      · simp [hn]
      · simp
    rw [map_mul, e, rescale_psi h]
    ring
  constructor
  · intro hf
    exact eq_of_rescale (fun k => (h k).isRegular.left) hf (hc _) (by simp)
  · intro hf
    rw [hf]
    exact hc _

/-- **`Ψ_q(x) · Σ_n q^{n²}/((1-q²)⋯(1-q^{2n})) xⁿ = 1`.**
Cited result: arxiv-math-0311245v7#equation:51 -/
theorem psi_mul_psiInv {q : A} (h : Generic q) : psi q * psiInv q = 1 := by
  have hs : rescale (q ^ 2) (psi q * psiInv q) = psi q * psiInv q := by
    rw [map_mul, rescale_psi h]
    linear_combination psi q * rescale_psiInv h
  ext n
  cases n with
  | zero => simp
  | succ n =>
    have e := congrArg (coeff (n + 1)) hs
    rw [coeff_rescale] at e
    rw [coeff_one, if_neg (Nat.succ_ne_zero n)]
    refine (h n).isRegular.left ?_
    change (1 - q ^ (2 * (n + 1))) * coeff (n + 1) (psi q * psiInv q) =
      (1 - q ^ (2 * (n + 1))) * 0
    rw [pow_mul]
    linear_combination -e

/-! ### The product -/

/-- `Π_{a=1}^N (1 + q^{2a-1} x)`, as a power series in `x`. -/
noncomputable def partialProd (q : A) (N : ℕ) : A⟦X⟧ :=
  MathlibExt.CitedClusterDilog.psiTrunc (C q) X N

theorem partialProd_succ (q : A) (N : ℕ) :
    partialProd q (N + 1) = partialProd q N * (1 + C (q ^ (2 * N + 1)) * X) := by
  rw [partialProd, partialProd, MathlibExt.CitedClusterDilog.psiTrunc, prod_range_succ, map_pow]
  rfl

/-- **The product, finite form:** `Π_{a=1}^N (1 + q^{2a-1}x) · Ψ_q(x) = Ψ_q(q^{2N}x)`. -/
theorem prod_mul_psi {q : A} (h : Generic q) (N : ℕ) :
    partialProd q N * psi q = rescale (q ^ (2 * N)) (psi q) := by
  induction N with
  | zero => simp [partialProd, MathlibExt.CitedClusterDilog.psiTrunc]
  | succ N ih =>
    have e : rescale (q ^ (2 * (N + 1))) (psi q) =
        rescale (q ^ (2 * N)) (rescale (q ^ 2) (psi q)) := by
      rw [← RingHom.comp_apply, ← rescale_mul, ← pow_add]
      congr 3
      ring
    have e2 : rescale (q ^ (2 * N)) (1 + C q * X) = 1 + C (q ^ (2 * N + 1)) * X := by
      ext n
      rw [coeff_rescale, map_add, map_add, coeff_C_mul, coeff_C_mul, coeff_one, coeff_X]
      rcases n with _ | _ | n
      · simp
      · simp; ring
      · simp
    rw [e, rescale_psi h, map_mul, e2, ← ih, partialProd_succ]
    ring

/-- **The product converges to `Ψ_q⁻¹`:** `Π_{a=1}^N (1 + q^{2a-1}x) ≡ Ψ_q(x)⁻¹` modulo `q^{2N}`.
Cited result: arxiv-1107.5588v2#equation:34
Cited result: arxiv-math-0311245v7#equation:51 -/
theorem dvd_prod_sub_psiInv {q : A} (h : Generic q) (N : ℕ) :
    C (q ^ (2 * N)) ∣ partialProd q N - psiInv q := by
  have h1 : C (q ^ (2 * N)) ∣ rescale (q ^ (2 * N)) (psi q) - 1 := by
    refine ⟨mk fun n => if n = 0 then 0 else (q ^ (2 * N)) ^ (n - 1) * coeff n (psi q), ?_⟩
    ext n
    rw [map_sub, coeff_rescale, coeff_C_mul, coeff_mk, coeff_one]
    cases n with
    | zero => simp
    | succ n => simp [pow_succ]; ring
  have h2 : partialProd q N - psiInv q =
      (rescale (q ^ (2 * N)) (psi q) - 1) * psiInv q := by
    rw [← prod_mul_psi h]
    linear_combination -partialProd q N * psi_mul_psiInv h
  rw [h2]
  exact h1.mul_right _

/-! ### The logarithm -/

/-- `Σ_{n≥1} (-q)ⁿ/(1 - q^{2n}) xⁿ`, which is `x` times the derivative of `log Ψ_q(x)`. -/
noncomputable def logDerivSeries (q : A) : A⟦X⟧ :=
  mk fun n => if n = 0 then 0 else (-q) ^ n * Ring.inverse (1 - q ^ (2 * n))

theorem coeff_X_mul_derivative (f : A⟦X⟧) (n : ℕ) :
    coeff n (X * (PowerSeries.derivative (R := A)) f) = n * coeff n f := by
  cases n with
  | zero => simp
  | succ n => rw [coeff_succ_X_mul, coeff_derivative]; push_cast; ring

theorem theta_mul (f g : A⟦X⟧) :
    X * (PowerSeries.derivative (R := A)) (f * g) = X * (PowerSeries.derivative (R := A)) f * g + f * (X * (PowerSeries.derivative (R := A)) g) := by
  rw [Derivation.leibniz, smul_eq_mul, smul_eq_mul]
  ring

/-- **The logarithmic derivative of `Ψ_q`:** `x Ψ_q'(x) = Ψ_q(x) Σ_{n≥1} (-q)ⁿ/(1 - q^{2n}) xⁿ`.
Cited result: arxiv-math-0311245v7#equation:51 -/
theorem theta_psi {q : A} (h : Generic q) :
    X * (PowerSeries.derivative (R := A)) (psi q) = psi q * logDerivSeries q := by
  -- `u = (x Ψ') Ψ⁻¹` satisfies `(1 + qx)(u(q²x) - u(x)) = qx`
  set u : A⟦X⟧ := X * (PowerSeries.derivative (R := A)) (psi q) * psiInv q with hu
  have hinv := psi_mul_psiInv h
  have hσθ : rescale (q ^ 2) (X * (PowerSeries.derivative (R := A)) (psi q)) = X * (PowerSeries.derivative (R := A)) (rescale (q ^ 2) (psi q)) := by
    ext n
    rw [coeff_rescale, coeff_X_mul_derivative, coeff_X_mul_derivative, coeff_rescale]
    ring
  have hθl : X * (PowerSeries.derivative (R := A)) (1 + C q * X : A⟦X⟧) = C q * X := by
    ext n
    rw [coeff_X_mul_derivative, map_add, coeff_C_mul, coeff_one, coeff_X]
    split_ifs with h1 h2 h2
    · omega
    · simp [h1]
    · simp [h2]
    · simp
  have key : (1 + C q * X) * (rescale (q ^ 2) u - u) = C q * X := by
    have e1 : rescale (q ^ 2) u = X * (PowerSeries.derivative (R := A)) (rescale (q ^ 2) (psi q)) *
        rescale (q ^ 2) (psiInv q) := by rw [hu, map_mul, hσθ]
    rw [e1, rescale_psi h, theta_mul, hθl, hu]
    have e2 := rescale_psiInv h
    linear_combination (C q * X * psi q + (1 + C q * X) * (X * (PowerSeries.derivative (R := A)) (psi q))) * e2 +
      C q * X * hinv
  have hcoef : ∀ n, coeff n u = coeff n (logDerivSeries q) := by
    -- `v = u(q²x) - u(x)` is `qx/(1 + qx)`
    have hv : ∀ n, coeff (n + 1) (rescale (q ^ 2) u - u) = -(-q) ^ (n + 1) := by
      intro n
      induction n with
      | zero =>
        have e := congrArg (coeff 1) key
        rw [show (1 : ℕ) = 0 + 1 from rfl, coeff_succ_linear, coeff_C_mul] at e
        simp only [map_sub, coeff_rescale] at e ⊢
        simp at e ⊢
        linear_combination e
      | succ n ih =>
        have e := congrArg (coeff (n + 1 + 1)) key
        rw [coeff_succ_linear, ih, coeff_C_mul, coeff_X, if_neg (by omega)] at e
        linear_combination e
    intro n
    cases n with
    | zero =>
      rw [hu, logDerivSeries, coeff_mk, if_pos rfl, mul_assoc, coeff_zero_X_mul]
    | succ n =>
      have e := hv n
      rw [map_sub, coeff_rescale] at e
      rw [logDerivSeries, coeff_mk, if_neg (Nat.succ_ne_zero n)]
      have hi := Ring.inverse_mul_cancel _ (h n)
      refine (h n).isRegular.left ?_
      change (1 - q ^ (2 * (n + 1))) * coeff (n + 1) u =
        (1 - q ^ (2 * (n + 1))) * ((-q) ^ (n + 1) * Ring.inverse (1 - q ^ (2 * (n + 1))))
      rw [← pow_mul] at e
      linear_combination -e - (-q) ^ (n + 1) * hi
  have hul : u = logDerivSeries q := PowerSeries.ext hcoef
  rw [← hul, hu]
  linear_combination -(X * (PowerSeries.derivative (R := A)) (psi q)) * hinv

/-- Over a ring without additive torsion, `Ψ_q` is the only power series with constant term `1` and
logarithmic derivative `Σ_{n≥1} (-q)ⁿ/(1 - q^{2n}) xⁿ⁻¹`. -/
theorem eq_psi_of_logDeriv {q : A} (h : Generic q)
    (ht : ∀ (n : ℕ) (a : A), ((n + 1 : ℕ) : A) * a = 0 → a = 0) {f : A⟦X⟧}
    (h0 : constantCoeff f = 1) (hf : X * (PowerSeries.derivative (R := A)) f = f * logDerivSeries q) : f = psi q := by
  have hd : X * (PowerSeries.derivative (R := A)) (f * psiInv q) = 0 := by
    have h1 := congrArg (fun g => X * (PowerSeries.derivative (R := A)) g) (psi_mul_psiInv h)
    simp only [theta_mul, theta_psi h] at h1
    have h2 : (PowerSeries.derivative (R := A)) (1 : A⟦X⟧) = 0 := by simp
    rw [h2, mul_zero] at h1
    have h3 : psi q * (X * (PowerSeries.derivative (R := A)) (psiInv q) + logDerivSeries q * psiInv q) = 0 := by
      linear_combination h1
    have h4 : X * (PowerSeries.derivative (R := A)) (psiInv q) + logDerivSeries q * psiInv q = 0 := by
      linear_combination psiInv q * h3 -
        (X * (PowerSeries.derivative (R := A)) (psiInv q) + logDerivSeries q * psiInv q) * psi_mul_psiInv h
    rw [theta_mul, hf]
    linear_combination f * h4
  have hone : f * psiInv q = 1 := by
    ext n
    cases n with
    | zero => simp [h0]
    | succ n =>
      have e := congrArg (coeff (n + 1)) hd
      rw [coeff_X_mul_derivative, map_zero] at e
      rw [ht n _ e, coeff_one, if_neg (Nat.succ_ne_zero n)]
  linear_combination psi q * hone - f * psi_mul_psiInv h

end General

/-! ### `q ↦ q⁻¹` -/

section Inverse

variable {A : Type*} [CommRing A]

theorem generic_inv {q : Aˣ} (h : Generic (q : A)) : Generic ((q⁻¹ : Aˣ) : A) := by
  intro k
  have e : (1 - ((q⁻¹ : Aˣ) : A) ^ (2 * (k + 1))) =
      -((q⁻¹ ^ (2 * (k + 1)) : Aˣ) : A) * (1 - (q : A) ^ (2 * (k + 1))) := by
    have h1 : ((q⁻¹ : Aˣ) : A) ^ (2 * (k + 1)) * (q : A) ^ (2 * (k + 1)) = 1 := by
      rw [← mul_pow, Units.inv_mul, one_pow]
    push_cast
    linear_combination -h1
  rw [e]
  exact (Units.isUnit _).neg.mul (h k)

/-- **Fock–Goncharov (53):** `Ψ_{q⁻¹}(x) = Ψ_q(x)⁻¹`, for a unit `q`.
Cited result: arxiv-math-0311245v7#equation:51 -/
theorem psi_inv {q : Aˣ} (h : Generic (q : A)) : psi ((q⁻¹ : Aˣ) : A) = psiInv (q : A) := by
  ext n
  rw [psi, psiInv, coeff_mk, coeff_mk]
  induction n with
  | zero => simp [invFac]
  | succ n ih =>
    have h1 := invFac_succ (generic_inv h) n
    have h2 := invFac_succ h n
    have hq : ((q⁻¹ : Aˣ) : A) * (q : A) = 1 := Units.inv_mul q
    have hp : ((q⁻¹ : Aˣ) : A) ^ (2 * (n + 1)) * (q : A) ^ (2 * (n + 1)) = 1 := by
      rw [← mul_pow, hq, one_pow]
    have hp' : ((q⁻¹ : Aˣ) : A) * (q : A) ^ (2 * (n + 1)) = (q : A) ^ (2 * n + 1) := by
      rw [show 2 * (n + 1) = (2 * n + 1) + 1 by ring, pow_succ]
      linear_combination (q : A) ^ (2 * n + 1) * hq
    refine (h n).isRegular.left ?_
    change (1 - (q : A) ^ (2 * (n + 1))) * _ = (1 - (q : A) ^ (2 * (n + 1))) * _
    have e1 : (1 - (q : A) ^ (2 * (n + 1))) *
        ((-((q⁻¹ : Aˣ) : A)) ^ (n + 1) * invFac ((q⁻¹ : Aˣ) : A) (n + 1)) =
          (q : A) ^ (2 * n + 1) * ((-((q⁻¹ : Aˣ) : A)) ^ n * invFac ((q⁻¹ : Aˣ) : A) n) := by
      rw [← h1, ← hp', pow_succ (-((q⁻¹ : Aˣ) : A)) n]
      linear_combination ((-((q⁻¹ : Aˣ) : A)) ^ n * ((q⁻¹ : Aˣ) : A) *
        invFac ((q⁻¹ : Aˣ) : A) (n + 1)) * hp
    have e2 : (q : A) ^ ((n + 1) ^ 2) = (q : A) ^ (2 * n + 1) * (q : A) ^ (n ^ 2) := by
      rw [← pow_add]; congr 1; ring
    rw [e1, ih, e2]
    linear_combination -((q : A) ^ (2 * n + 1) * (q : A) ^ (n ^ 2)) * h2

/-- Fock–Goncharov's form of the coefficients: `(q - q⁻¹)(q² - q⁻²)⋯(qⁿ - q⁻ⁿ)` times the
coefficient of `xⁿ` in `Ψ_q(x)` is `q^{-n(n-1)/2}`. -/
theorem prod_mul_coeff_psi {q : Aˣ} (h : Generic (q : A)) (n : ℕ) :
    (∏ k ∈ range n, ((q : A) ^ (k + 1) - ((q⁻¹ : Aˣ) : A) ^ (k + 1))) * coeff n (psi (q : A)) =
      ((q⁻¹ : Aˣ) : A) ^ (n.choose 2) := by
  rw [psi, coeff_mk]
  induction n with
  | zero => simp [invFac]
  | succ n ih =>
    have hq : ((q⁻¹ : Aˣ) : A) * (q : A) = 1 := Units.inv_mul q
    have hp : ((q⁻¹ : Aˣ) : A) ^ (n + 1) * (q : A) ^ (n + 1) = 1 := by
      rw [← mul_pow, hq, one_pow]
    have hc : (n + 1).choose 2 = n.choose 2 + n := by
      rw [Nat.choose_succ_succ' n 1, Nat.choose_one_right]; ring
    have h2 := invFac_succ h n
    have e : ((q : A) ^ (n + 1) - ((q⁻¹ : Aˣ) : A) ^ (n + 1)) * (-(q : A)) *
        invFac (q : A) (n + 1) = ((q⁻¹ : Aˣ) : A) ^ n * invFac (q : A) n := by
      rw [← h2]
      rw [pow_succ ((q⁻¹ : Aˣ) : A) n] at hp ⊢
      have : (q : A) ^ (2 * (n + 1)) = (q : A) ^ (n + 1) * (q : A) ^ (n + 1) := by
        rw [← pow_add]; congr 1; ring
      rw [this]
      linear_combination (((q⁻¹ : Aˣ) : A) ^ n * invFac (q : A) (n + 1) *
        (1 - (q : A) ^ (n + 1) * (q : A) ^ (n + 1))) * hq +
        ((q : A) ^ (n + 1) * (q : A) * invFac (q : A) (n + 1)) * hp
    rw [prod_range_succ, hc, pow_add _ (n.choose 2) n, ← ih, pow_succ (-(q : A)) n]
    linear_combination ((∏ k ∈ range n, ((q : A) ^ (k + 1) - ((q⁻¹ : Aˣ) : A) ^ (k + 1))) *
      (-(q : A)) ^ n) * e

end Inverse

/-! ### A coefficient identity -/

/-- `qⁿ/(1 - q^{2n}) = -1/(qⁿ - q⁻ⁿ)`, in any commutative ring: `u` is `qⁿ`, `v` its inverse, `w` the
inverse of `1 - u²` and `z` the inverse of `u - v`. -/
theorem coeff_identity {A : Type*} [CommRing A] {u v w z : A} (hv : u * v = 1)
    (hw : (1 - u * u) * w = 1) (hz : (u - v) * z = 1) : w * u = -z := by
  linear_combination (-(w * u)) * hz - w * z * hv - z * hw

/-! ### The ring `R⟦q⟧` -/

section Formal

variable (R : Type*) [CommRing R]

theorem generic_X : Generic (X : R⟦X⟧) := fun k =>
  isUnit_iff_constantCoeff.mpr (by simp)

variable {R}

/-- **The infinite product `Ψ_q(x)⁻¹ = Π_{a≥1} (1 + q^{2a-1}x)` in `R⟦q⟧⟦x⟧`:** the coefficient of
`q^m xⁿ` is the same in the partial product with `N` factors and in `Ψ_q(x)⁻¹`, as soon as
`m < 2N`.
Cited result: arxiv-1107.5588v2#equation:34
Cited result: arxiv-math-0311245v7#equation:51 -/
theorem coeff_prod_eq (n m N : ℕ) (hm : m < 2 * N) :
    coeff m (coeff n (partialProd (X : R⟦X⟧) N)) = coeff m (coeff n (psiInv (X : R⟦X⟧))) := by
  obtain ⟨g, hg⟩ := dvd_prod_sub_psiInv (generic_X R) N
  have e := congrArg (coeff n) hg
  rw [map_sub, coeff_C_mul] at e
  have e2 := congrArg (coeff m) e
  rw [map_sub, coeff_X_pow_mul', if_neg (by omega)] at e2
  exact sub_eq_zero.mp e2

/-- The series `qDilogInv` of `QCalculus.QuantumDilogarithmInfinite` is `Ψ_q`, that is, the inverse
of the product `Π_{a≥1} (1 + q^{2a-1}x)`, and not the product itself. -/
theorem qDilogInv_eq_psi :
    (QOU.MathlibExt.QuantumDilogarithmInfinite.qDilogInv : R⟦X⟧⟦X⟧) = psi (X : R⟦X⟧) := by
  refine eq_of_rescale (fun k => (generic_X R k).isRegular.left)
    QOU.MathlibExt.QuantumDilogarithmInfinite.qDilogInv_functional (rescale_psi (generic_X R)) ?_
  rw [constantCoeff_psi, ← coeff_zero_eq_constantCoeff_apply,
    QOU.MathlibExt.QuantumDilogarithmInfinite.coeff_qDilogInv]
  rfl

end Formal

/-- **The series `Ψ_q`, all parts**: the difference equation and its uniqueness, the inverse, the
finite products, the inversion of `q`, the logarithmic derivative, and the case `q = X`. -/
theorem formal_q_exponential_psi (A : Type*) [CommRing A] :
    (∀ q : A, Generic q →
      (rescale (q ^ 2) (psi q) = (1 + C q * X) * psi q ∧
        ∀ f : A⟦X⟧, rescale (q ^ 2) f = (1 + C q * X) * f ↔ f = C (constantCoeff f) * psi q) ∧
      psi q * psiInv q = 1 ∧
      (∀ N : ℕ, (∏ a ∈ range N, (1 + C q ^ (2 * a + 1) * X)) * psi q =
          rescale (q ^ (2 * N)) (psi q) ∧
        C (q ^ (2 * N)) ∣ (∏ a ∈ range N, (1 + C q ^ (2 * a + 1) * X)) - psiInv q) ∧
      X * d⁄dX A (psi q) = psi q * logDerivSeries q ∧
      ((∀ m : ℕ, 1 ≤ m → ∀ a : A, (m : A) * a = 0 → a = 0) →
        ∀ f : A⟦X⟧, constantCoeff f = 1 → X * d⁄dX A f = f * logDerivSeries q → f = psi q)) ∧
    (∀ q : A, (∀ k : ℕ, IsLeftRegular (1 - q ^ (2 * (k + 1)))) → ∀ f g : A⟦X⟧,
      rescale (q ^ 2) f = (1 + C q * X) * f → rescale (q ^ 2) g = (1 + C q * X) * g →
        constantCoeff f = constantCoeff g → f = g) ∧
    (∀ q : Aˣ, Generic (q : A) →
      (Generic ((q⁻¹ : Aˣ) : A) ∧ psi ((q⁻¹ : Aˣ) : A) = psiInv (q : A) ∧
        psi (q : A) * psi ((q⁻¹ : Aˣ) : A) = 1) ∧
      ∀ n : ℕ, (∏ k ∈ range n, ((q : A) ^ (k + 1) - ((q⁻¹ : Aˣ) : A) ^ (k + 1))) *
        ((-(q : A)) ^ n * invFac (q : A) n) = ((q⁻¹ : Aˣ) : A) ^ (n.choose 2)) ∧
    (Generic (X : A⟦X⟧) ∧ ∀ n m N : ℕ, m < 2 * N →
      coeff m (coeff n (∏ a ∈ range N, (1 + C (X : A⟦X⟧) ^ (2 * a + 1) * X))) =
        coeff m (coeff n (psiInv (X : A⟦X⟧)))) := by
  refine ⟨fun q h => ⟨⟨rescale_psi h, eq_const_mul_psi h⟩, psi_mul_psiInv h, fun N =>
      ⟨prod_mul_psi h N, dvd_prod_sub_psiInv h N⟩, theta_psi h, fun ht f h0 hf =>
        eq_psi_of_logDeriv h (fun n a ha => ht (n + 1) (Nat.succ_pos n) a ha) h0 hf⟩,
    fun q h f g hf hg h0 => eq_of_rescale h hf hg h0,
    fun q h => ⟨⟨generic_inv h, psi_inv h, by rw [psi_inv h]; exact psi_mul_psiInv h⟩,
      fun n => ?_⟩,
    generic_X A, fun n m N hm => coeff_prod_eq n m N hm⟩
  have := prod_mul_coeff_psi h n
  rwa [psi, coeff_mk] at this

end QCalculus.QExponential
