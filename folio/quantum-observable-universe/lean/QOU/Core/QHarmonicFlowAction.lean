import Mathlib.RingTheory.Derivation.Basic
import Mathlib.Algebra.MvPolynomial.CommRing
import Mathlib.Algebra.MvPolynomial.PDeriv
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# QOU.Core.QHarmonicFlowAction

Is the heat flow of the deformation parameter,
`∂ₜ q = -Δ_q q` with `Δ_q = q⁻²Δ + q⁻¹(1 - q⁻¹)𝔠 + (1 - q⁻¹)²Δ_ξ`,
the gradient flow of an action?

The field `q` is sampled at finitely many points `x : V`. Functions of the
field form a commutative ring `S` with one derivation `D x` for each value
`Q x`, the derivations commute, and `D x (Q y)` is `1` if `x = y` and `0`
otherwise (`FieldCoordinates`). Polynomials in the values are one such ring
(`polynomialCoordinates`); smooth or rational functions are others. The three
Laplacians are arbitrary kernels `a`, `b`, `c` with entries in the base ring.

A flow `∂ₜ Q x = -G x` is the gradient flow of an action `E : S` for the
pointwise field metric with weights `ρ x` when `ρ x * G x = D x E`, where
`ρ x` depends on `Q x` only.

* `gradient_quadratic`, `symmetric_of_gradient`: with the `q` in the
  coefficients frozen, the flow is a gradient flow exactly when the kernel is
  symmetric.
* `base_part_is_gradient`: the base Laplacian alone, with weight `q⁻²` read at the
  field, is a gradient flow for the field metric of weight `q²`.
* `not_gradient_pointwise`: with the coefficients read at the field itself, one
  base bond and one fibre bond at a common point exclude every action and
  every pointwise metric.
* `not_gradient_divergence`: the same for the divergence form.
* `pointwise_action_no_bond`: an action without differences of `q` at
  distinct points generates no Laplacian of `q`.
* `log_second_derivative`: the second derivative of `log q` differs from
  `q⁻¹ q''` by the square of the first.

No fraction, order or limit is used. Everything holds over a commutative ring;
the two exclusions ask that `S` have no zero divisors and that `2 ≠ 0`.

Ref: [leitner2026] conj:q-harmonic-flow; bean qou-d5fo.
-/

namespace QOU.Core.QHarmonicFlowAction

open Finset

variable {R S V : Type*} [CommRing R] [CommRing S] [Algebra R S]
  [Fintype V] [DecidableEq V]

/-- Functions of a field sampled at the points of `V`: the values `Q x`, and
the partial derivatives `D x` in them, which commute. -/
structure FieldCoordinates (R S V : Type*) [CommRing R] [CommRing S] [Algebra R S]
    [DecidableEq V] where
  /-- The value of the field at a point. -/
  Q : V → S
  /-- The partial derivative in the value at a point. -/
  D : V → Derivation R S S
  D_Q : ∀ x y, D x (Q y) = if x = y then 1 else 0
  D_comm : ∀ x y s, D x (D y s) = D y (D x s)

/-- Polynomials in the values of the field are such a ring of functions. -/
noncomputable def polynomialCoordinates (R V : Type*) [CommRing R] [DecidableEq V] :
    FieldCoordinates R (MvPolynomial V R) V where
  Q := MvPolynomial.X
  D := MvPolynomial.pderiv
  D_Q x y := by
    rw [MvPolynomial.pderiv_X, Pi.single_apply]
    simp [eq_comm]
  D_comm x y s := by
    induction s using MvPolynomial.induction_on with
    | C r => simp
    | add f g hf hg => simp only [map_add, hf, hg]
    | mul_X f i hf =>
      have hc : ∀ u v : V, MvPolynomial.pderiv (R := R) u
          (Pi.single (M := fun _ => MvPolynomial V R) v 1 i) = 0 := by
        intro u v
        rw [Pi.single_apply]
        split_ifs <;> simp
      simp only [Derivation.leibniz, map_add, smul_eq_mul, MvPolynomial.pderiv_X, hc, hf]
      ring

variable (F : FieldCoordinates R S V)

namespace FieldCoordinates

omit [Fintype V] in
theorem D_Q_self (x : V) : F.D x (F.Q x) = 1 := by simp [F.D_Q]

omit [Fintype V] in
theorem D_Q_ne {x y : V} (h : x ≠ y) : F.D x (F.Q y) = 0 := by simp [F.D_Q, h]

/-- The linear form `Σ_y k x y Q y` has partial derivatives `k x y`. -/
theorem D_linear (k : V → V → R) (x y : V) :
    F.D y (∑ z, algebraMap R S (k x z) * F.Q z) = algebraMap R S (k x y) := by
  simp [Derivation.leibniz, F.D_Q]

end FieldCoordinates

open FieldCoordinates

/-- **Symmetric kernel: the energy.** The gradient of `Σ k x y Q x Q y` is twice
the operator with kernel `k`. -/
theorem gradient_quadratic (k : V → V → R) (hk : ∀ x y, k x y = k y x) (x : V) :
    F.D x (∑ z, F.Q z * ∑ y, algebraMap R S (k z y) * F.Q y)
      = 2 * ∑ y, algebraMap R S (k x y) * F.Q y := by
  rw [map_sum]
  have h : ∀ z, F.D x (F.Q z * ∑ y, algebraMap R S (k z y) * F.Q y)
      = algebraMap R S (k x z) * F.Q z
        + if x = z then ∑ y, algebraMap R S (k z y) * F.Q y else 0 := by
    intro z
    rw [Derivation.leibniz, F.D_linear, F.D_Q, hk z x, smul_eq_mul, smul_eq_mul]
    split_ifs <;> ring
  simp only [h]
  rw [sum_add_distrib, sum_ite_eq, if_pos (mem_univ x)]
  ring

/-- **Only symmetric kernels.** If the operator with kernel `k` is the gradient
of any function `E` of the field, then `k` is symmetric. -/
theorem symmetric_of_gradient (k : V → V → R) (E : S)
    (hE : ∀ x, ∑ y, algebraMap R S (k x y) * F.Q y = F.D x E) (x y : V) :
    algebraMap R S (k x y) = algebraMap R S (k y x) := by
  rw [← F.D_linear k x y, ← F.D_linear k y x, hE x, hE y, F.D_comm]

/-- `q²` times the right side `Δ_q q` of the flow at the point `x`, with the
coefficients read at the field itself. The kernels `a`, `b`, `c` are those of
the base Laplacian, the drift term and the fibre Laplacian. -/
def clearedFlow (a b c : V → V → R) (x : V) : S :=
  ∑ y, (algebraMap R S (a x y) + (F.Q x - 1) * algebraMap R S (b x y)
    + (F.Q x - 1) ^ 2 * algebraMap R S (c x y)) * F.Q y

/-- `clearedFlow` is `q²` times the stated right side whenever `q` is
invertible at the point. -/
theorem clearedFlow_eq (a b c : V → V → R) (x : V) (p : S) (hp : p * F.Q x = 1) :
    F.Q x ^ 2 * ∑ y, (p ^ 2 * algebraMap R S (a x y)
        + p * (1 - p) * algebraMap R S (b x y)
        + (1 - p) ^ 2 * algebraMap R S (c x y)) * F.Q y
      = clearedFlow F a b c x := by
  unfold clearedFlow
  rw [mul_sum]
  refine sum_congr rfl fun y _ => ?_
  generalize algebraMap R S (a x y) = α
  generalize algebraMap R S (b x y) = β
  generalize algebraMap R S (c x y) = γ
  generalize F.Q y = v
  generalize F.Q x = u at hp ⊢
  linear_combination ((α - β + γ) * v * (p * u + 1) + (β - 2 * γ) * v * u) * hp

/-- **The base part alone is a gradient flow.** With only the base Laplacian, the
flow comes from the Dirichlet form `Σ a x y Q x Q y`, for the field metric with
weight `q²` at each point. -/
theorem base_part_is_gradient (a : V → V → R) (ha : ∀ x y, a x y = a y x) (x : V) :
    2 * clearedFlow F a 0 0 x
      = F.D x (∑ z, F.Q z * ∑ y, algebraMap R S (a z y) * F.Q y) := by
  rw [gradient_quadratic F a ha]
  simp [clearedFlow]

/-- Off the diagonal, the derivative of the flow at `x` in the value at `y` is
the coupling of the pair, with coefficients taken at `x`. -/
theorem D_clearedFlow (a b c : V → V → R) {x y : V} (h : y ≠ x) :
    F.D y (clearedFlow F a b c x)
      = algebraMap R S (a x y) + (F.Q x - 1) * algebraMap R S (b x y)
        + (F.Q x - 1) ^ 2 * algebraMap R S (c x y) := by
  have hq : F.D y (F.Q x) = 0 := F.D_Q_ne h
  unfold clearedFlow
  rw [map_sum]
  have key : ∀ z, F.D y ((algebraMap R S (a x z) + (F.Q x - 1) * algebraMap R S (b x z)
      + (F.Q x - 1) ^ 2 * algebraMap R S (c x z)) * F.Q z)
      = if y = z then (algebraMap R S (a x z) + (F.Q x - 1) * algebraMap R S (b x z)
      + (F.Q x - 1) ^ 2 * algebraMap R S (c x z)) else 0 := by
    intro z
    rw [Derivation.leibniz, F.D_Q]
    have : F.D y (algebraMap R S (a x z) + (F.Q x - 1) * algebraMap R S (b x z)
      + (F.Q x - 1) ^ 2 * algebraMap R S (c x z)) = 0 := by
      simp [Derivation.leibniz, pow_two, hq]
    rw [this]
    simp
  simp only [key]
  rw [sum_ite_eq, if_pos (mem_univ y)]

omit [Fintype V] in
/-- A gradient flow for a pointwise metric has symmetric weighted couplings. -/
theorem weighted_symmetry (μ G : V → S) (E : S)
    (hμ : ∀ x y, y ≠ x → F.D y (μ x) = 0) (hE : ∀ x, μ x * G x = F.D x E)
    {x y : V} (h : y ≠ x) :
    μ x * F.D y (G x) = μ y * F.D x (G y) := by
  have h1 : F.D y (μ x * G x) = μ x * F.D y (G x) := by
    rw [Derivation.leibniz, hμ x y h]; simp
  have h2 : F.D x (μ y * G y) = μ y * F.D x (G y) := by
    rw [Derivation.leibniz, hμ y x h.symm]; simp
  rw [← h1, ← h2, hE, hE, F.D_comm]

omit [Fintype V] in
/-- The value of the field at a point is not the constant `1`. -/
theorem Q_sub_one_ne [Nontrivial S] (x : V) : F.Q x - 1 ≠ 0 := by
  intro h
  have := congrArg (F.D x) h
  simp [F.D_Q] at this

/-- **No action, coefficients at the point.** Let `x y` be a base bond and `x z`
a fibre bond. Then for no action `E` and no pointwise metric `μ` that is nonzero
at `x` is the flow `∂ₜ q = -Δ_q q` a gradient flow. The drift term may be
anything on all other pairs. -/
theorem not_gradient_pointwise [IsDomain S] (h2 : (2 : S) ≠ 0)
    (a b c : V → V → R) {x y z : V} (hy : y ≠ x) (hz : z ≠ x)
    (ha : a x y = a y x) (ha0 : algebraMap R S (a x y) ≠ 0)
    (hc : c x z = c z x) (hc0 : algebraMap R S (c x z) ≠ 0)
    (hby : b x y = 0 ∧ b y x = 0) (hcy : c x y = 0 ∧ c y x = 0)
    (hbz : b x z = 0 ∧ b z x = 0) (haz : a x z = 0 ∧ a z x = 0)
    (μ : V → S) (hμ : ∀ x y, y ≠ x → F.D y (μ x) = 0) (hμ0 : μ x ≠ 0) (E : S)
    (hE : ∀ x, μ x * clearedFlow F a b c x = F.D x E) : False := by
  have base := weighted_symmetry F μ _ E hμ hE hy
  have fibre := weighted_symmetry F μ _ E hμ hE hz
  rw [D_clearedFlow F a b c hy, D_clearedFlow F a b c hy.symm, hby.1, hby.2, hcy.1, hcy.2,
    ← ha] at base
  rw [D_clearedFlow F a b c hz, D_clearedFlow F a b c hz.symm, hbz.1, hbz.2, haz.1, haz.2,
    ← hc] at fibre
  simp only [map_zero, mul_zero, add_zero, zero_add] at base fibre
  have base' : μ x = μ y := mul_right_cancel₀ ha0 base
  have dμ : F.D x (μ x) = 0 := by rw [base']; exact hμ y x hy.symm
  have fibre' : μ x * (F.Q x - 1) ^ 2 = μ z * (F.Q z - 1) ^ 2 := by
    apply mul_right_cancel₀ hc0
    linear_combination fibre
  have d := congrArg (F.D x) fibre'
  have hQz : F.D x (F.Q z) = 0 := F.D_Q_ne hz.symm
  simp only [Derivation.leibniz, pow_two, map_sub, Derivation.map_one_eq_zero, dμ, hμ z x hz.symm,
    hQz, F.D_Q_self, smul_eq_mul, mul_zero, sub_zero, mul_one, add_zero] at d
  have e : 2 * (F.Q x - 1) * μ x = 0 := by linear_combination d
  exact mul_ne_zero (mul_ne_zero h2 (Q_sub_one_ne F x)) hμ0 e

/-- The flow in divergence form. `φ` and `ψ` are functions of the field at each
point, with derivatives the coefficients of the base and the fibre part. -/
def divergenceFlow (a c : V → V → R) (φ ψ : V → S) (x : V) : S :=
  ∑ y, (algebraMap R S (a x y) * (φ x - φ y) + algebraMap R S (c x y) * (ψ x - ψ y))

theorem D_divergenceFlow (a c : V → V → R) (φ ψ : V → S)
    (hφ : ∀ x y, y ≠ x → F.D y (φ x) = 0) (hψ : ∀ x y, y ≠ x → F.D y (ψ x) = 0)
    {x y : V} (h : y ≠ x) :
    F.D y (divergenceFlow a c φ ψ x)
      = -(algebraMap R S (a x y) * F.D y (φ y) + algebraMap R S (c x y) * F.D y (ψ y)) := by
  unfold divergenceFlow
  rw [map_sum]
  have key : ∀ w, F.D y (algebraMap R S (a x w) * (φ x - φ w)
      + algebraMap R S (c x w) * (ψ x - ψ w))
      = if y = w then -(algebraMap R S (a x w) * F.D y (φ w)
        + algebraMap R S (c x w) * F.D y (ψ w)) else 0 := by
    intro w
    by_cases hw : y = w
    · subst hw
      simp [Derivation.leibniz, hφ x y h, hψ x y h]
      ring
    · simp [Derivation.leibniz, hφ x y h, hψ x y h, hφ w y hw, hψ w y hw, hw]
  simp only [key]
  rw [sum_ite_eq, if_pos (mem_univ y)]

/-- **No action, divergence form.** If the coefficient of the fibre part is
`(q - 1)²` times that of the base part, as in `Δ_q`, then the divergence form
is not a gradient flow either, for any action and any pointwise metric. -/
theorem not_gradient_divergence [IsDomain S] (h2 : (2 : S) ≠ 0)
    (a c : V → V → R) (φ ψ : V → S)
    (hφ : ∀ x y, y ≠ x → F.D y (φ x) = 0) (hψ : ∀ x y, y ≠ x → F.D y (ψ x) = 0)
    (hw : ∀ x, F.D x (ψ x) = (F.Q x - 1) ^ 2 * F.D x (φ x))
    {x y z : V} (hy : y ≠ x) (hz : z ≠ x)
    (ha : a x y = a y x) (ha0 : algebraMap R S (a x y) ≠ 0)
    (hc : c x z = c z x) (hc0 : algebraMap R S (c x z) ≠ 0)
    (hcy : c x y = 0 ∧ c y x = 0) (haz : a x z = 0 ∧ a z x = 0)
    (hφ0 : F.D x (φ x) ≠ 0)
    (ρ : V → S) (hρ : ∀ x y, y ≠ x → F.D y (ρ x) = 0) (hρ0 : ∀ x, ρ x ≠ 0) (E : S)
    (hE : ∀ x, ρ x * divergenceFlow a c φ ψ x = F.D x E) : False := by
  have base := weighted_symmetry F ρ _ E hρ hE hy
  have fibre := weighted_symmetry F ρ _ E hρ hE hz
  rw [D_divergenceFlow F a c φ ψ hφ hψ hy, D_divergenceFlow F a c φ ψ hφ hψ hy.symm,
    hcy.1, hcy.2, ← ha] at base
  rw [D_divergenceFlow F a c φ ψ hφ hψ hz, D_divergenceFlow F a c φ ψ hφ hψ hz.symm,
    haz.1, haz.2, ← hc, hw, hw] at fibre
  simp only [map_zero, zero_mul, add_zero, zero_add] at base fibre
  have base' : ρ x * F.D y (φ y) = ρ y * F.D x (φ x) := by
    apply mul_right_cancel₀ ha0
    linear_combination -base
  have fibre' : ρ x * ((F.Q z - 1) ^ 2 * F.D z (φ z))
      = ρ z * ((F.Q x - 1) ^ 2 * F.D x (φ x)) := by
    apply mul_right_cancel₀ hc0
    linear_combination -fibre
  have cross : ∀ w, w ≠ x → F.D x (F.D w (φ w)) = 0 := by
    intro w hwx
    rw [F.D_comm, hφ w x hwx.symm, map_zero]
  have hQz : F.D x (F.Q z) = 0 := F.D_Q_ne hz.symm
  have d1 := congrArg (F.D x) base'
  have d2 := congrArg (F.D x) fibre'
  simp only [Derivation.leibniz, pow_two, map_sub, Derivation.map_one_eq_zero,
    hρ y x hy.symm, hρ z x hz.symm, cross y hy, cross z hz, hQz, F.D_Q_self, smul_eq_mul,
    mul_zero, sub_zero, mul_one, add_zero, zero_add] at d1 d2
  have w1 : ρ x * F.D x (F.D x (φ x)) - F.D x (φ x) * F.D x (ρ x) = 0 := by
    apply mul_left_cancel₀ (hρ0 y)
    linear_combination -ρ x * d1 + F.D x (ρ x) * base'
  have w2 : 2 * (F.Q x - 1) * F.D x (φ x) * ρ x = 0 := by
    apply mul_left_cancel₀ (hρ0 z)
    linear_combination -ρ x * d2 + F.D x (ρ x) * fibre' - ρ z * (F.Q x - 1) ^ 2 * w1
  exact mul_ne_zero (mul_ne_zero (mul_ne_zero h2 (Q_sub_one_ne F x)) hφ0) (hρ0 x) w2

/-- **An action without differences of `q`.** If `E` is a sum of terms each
depending on the field at one point, then its gradient flow, for any pointwise
metric, does not couple two points. -/
theorem pointwise_action_no_bond (ℓ μ G : V → S)
    (hℓ : ∀ x y, y ≠ x → F.D y (ℓ x) = 0) (hμ : ∀ x y, y ≠ x → F.D y (μ x) = 0)
    (hE : ∀ x, μ x * G x = F.D x (∑ w, ℓ w)) {x y : V} (h : y ≠ x) :
    μ x * F.D y (G x) = 0 := by
  have h1 : F.D y (μ x * G x) = μ x * F.D y (G x) := by
    rw [Derivation.leibniz, hμ x y h]; simp
  rw [← h1, hE, map_sum, sum_eq_single x, F.D_comm, hℓ x y h, map_zero]
  · intro w _ hw
    exact hℓ w x hw.symm
  · intro hx
    exact absurd (mem_univ x) hx

/-- **The logarithm.** For a derivation `d` and an invertible `q`, the derivative
of `q⁻¹ dq` is `q⁻¹ d²q` minus the square of `q⁻¹ dq`. -/
theorem log_second_derivative (d : Derivation R S S) (q p : S) (hp : p * q = 1) :
    d (p * d q) = p * d (d q) - (p * d q) ^ 2 := by
  have h := congrArg d hp
  simp only [Derivation.leibniz, Derivation.map_one_eq_zero, smul_eq_mul] at h ⊢
  linear_combination (p * d q) * h - (d p * d q) * hp

end QOU.Core.QHarmonicFlowAction
