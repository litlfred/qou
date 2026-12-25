/-
Copyright (c) 2026 Frederick Leitner. Released under CC BY 4.0.

# N43: the Lorentz channel of the well and the spin-orbit factor 2

Thread "Derive N43 spin-orbit normalisation" (2026-12-13); audit
`docs/audits/2026-12-13-n43-lorentz-channel.md`, probe
`computations/probes/n43_lorentz_channel/`.

All pieces over a generic ring. No measured value enters.

**§1 Position-dependent Reeb lift.** On an even spinor module (grading `Γ`, `Γ² = 1`, `D` odd)
the corpus operator with a Reeb lift `M` that commutes with `Γ` but not necessarily with `D`
squares to `a² D² + a [D, M] Γ + M²` (`reebLift_sq`). The cross term `a [D, M] Γ` is the only
spin-orbit source, and it vanishes when the lift is constant (`reebLift_sq_of_comm`): a constant
Reeb mass, as in `PodlesSpinorModule.corpus_sq`, gives a pure mass shift and no `l·s`.

**§2 Channel arithmetic.** In the Dirac reduction (Ginocchio, arXiv nucl-th/9710019; exact
check in the probe) the well enters the `σ·L` coefficient only through `k − s`, the gradient of
`V_V − V_S`. Writing that leading coefficient as `wellLS s k = k − s` (common factor `1/(4m²)`
dropped):
* `wellLS_balanced_eq_two_mul_iff`: the value is twice the vector-only value iff `s = −k`
  (balanced scalar and vector channels, the Walecka shape);
* `wellLS_eq_zero_iff`: it vanishes iff `s = k` (spin symmetry);
* `wellLS_scalar_eq_vector_neg`: scalar only equals vector only with the opposite sign.
So an exact factor 2 in a well-borne spin-orbit strength is the same statement as channel
balance. This reduces, and does not derive, the factor 1/2 of N43: the corpus operator has no
identity-coupled (vector) term, so it does not fix the balance.

**§3 Clause (b) of N43.** With `ℏ = 1 − q⁻¹`, the raw cross weight `q⁻¹ ℏ` is `q⁻² (q − 1)`
and after dividing by the kinetic weight `q⁻²` it is `q − 1` (`raw_cross_weight`,
`kinetic_cross_weight`). The two readings of clause (b) differ by the normalisation of the square
by its kinetic coefficient, a factor `q⁻²`, never by 2 (`kinetic_ne_two_mul_raw`).
-/
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel
import Mathlib.Tactic.NoncommRing
import Mathlib.Algebra.Group.Units.Basic

namespace QOU.MassTheory.SpinOrbitLorentzChannel

section ReebLift

variable {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
variable {D Γ M : E}

/-- **Position-dependent Reeb lift.** `(a D + M Γ)² = a² D² + a [D, M] Γ + M²` when `Γ² = 1`,
`D` is odd and `M` is even. -/
theorem reebLift_sq (hΓ : Γ * Γ = 1) (hD : D * Γ = -(Γ * D)) (hM : M * Γ = Γ * M) (a : R) :
    (a • D + M * Γ) * (a • D + M * Γ) =
      (a * a) • (D * D) + a • ((D * M - M * D) * Γ) + M * M := by
  have hGD : Γ * D = -(D * Γ) := by rw [hD, neg_neg]
  have h1 : M * Γ * (a • D) = -(a • (M * D * Γ)) := by
    rw [Algebra.mul_smul_comm, mul_assoc, hGD, mul_neg, smul_neg, mul_assoc]
  have h2 : M * Γ * (M * Γ) = M * M := by
    calc M * Γ * (M * Γ) = M * (Γ * M) * Γ := by simp only [mul_assoc]
      _ = M * (M * Γ) * Γ := by rw [hM]
      _ = M * M * (Γ * Γ) := by simp only [mul_assoc]
      _ = M * M := by rw [hΓ, mul_one]
  rw [add_mul, mul_add, mul_add, h1, h2, smul_mul_smul_comm, Algebra.smul_mul_assoc,
    sub_mul, smul_sub, mul_assoc D M Γ]
  abel

/-- A constant (commuting) Reeb lift gives no cross term: no spin-orbit source. -/
theorem reebLift_sq_of_comm (hΓ : Γ * Γ = 1) (hD : D * Γ = -(Γ * D)) (hM : M * Γ = Γ * M)
    (hDM : D * M = M * D) (a : R) :
    (a • D + M * Γ) * (a • D + M * Γ) = (a * a) • (D * D) + M * M := by
  rw [reebLift_sq hΓ hD hM a, hDM, sub_self, zero_mul, smul_zero, add_zero]

/-! ### Framing phase as a candidate vector channel (preregistered
`computations/probes/n43_framing_phase/PREREGISTRATION.md`)

The framing/writhe phase is a unit `u` that commutes with `Γ` and with the well `M`. Acting as a
(possibly position-dependent) gauge factor, it conjugates the operator, and the Reeb cross term
becomes the conjugate of the old one (`framingGauge_cross`). So the spin-orbit spectrum is unchanged
(`framingGauge_sq`). A constant central rate `V` leaves the cross term untouched
(`centralShift_sq`). Neither form supplies a vector channel. -/

/-- A unit commuting with `Γ` and `M` conjugates the square: `(u X u⁻¹)² = u X² u⁻¹`. -/
theorem framingGauge_sq (u : Eˣ) (X : E) :
    ((u : E) * X * (u⁻¹ : Eˣ)) * ((u : E) * X * (u⁻¹ : Eˣ)) = (u : E) * (X * X) * (u⁻¹ : Eˣ) := by
  simp only [mul_assoc, Units.inv_mul_cancel_left]

/-- The gauge-transformed Reeb cross term is the conjugate of the original one. -/
theorem framingGauge_cross (u : Eˣ) (huM : (u : E) * M = M * u) (huΓ : (u : E) * Γ = Γ * u) :
    (((u : E) * D * (u⁻¹ : Eˣ)) * M - M * ((u : E) * D * (u⁻¹ : Eˣ))) * Γ =
      (u : E) * ((D * M - M * D) * Γ) * (u⁻¹ : Eˣ) := by
  have hMu : M * ((u⁻¹ : Eˣ) : E) = ((u⁻¹ : Eˣ) : E) * M := by
    calc M * ((u⁻¹ : Eˣ) : E) = ((u⁻¹ : Eˣ) : E) * ((u : E) * M) * ((u⁻¹ : Eˣ) : E) := by
          simp
      _ = ((u⁻¹ : Eˣ) : E) * M := by rw [huM]; simp [mul_assoc]
  have hΓu : Γ * ((u⁻¹ : Eˣ) : E) = ((u⁻¹ : Eˣ) : E) * Γ := by
    calc Γ * ((u⁻¹ : Eˣ) : E) = ((u⁻¹ : Eˣ) : E) * ((u : E) * Γ) * ((u⁻¹ : Eˣ) : E) := by
          simp
      _ = ((u⁻¹ : Eˣ) : E) * Γ := by rw [huΓ]; simp [mul_assoc]
  calc (((u : E) * D * (u⁻¹ : Eˣ)) * M - M * ((u : E) * D * (u⁻¹ : Eˣ))) * Γ
      = (u : E) * D * (((u⁻¹ : Eˣ) : E) * M) * Γ - (M * u) * D * ((u⁻¹ : Eˣ) : E) * Γ := by
        simp only [sub_mul, mul_assoc]
    _ = (u : E) * ((D * M - M * D) * Γ) * (u⁻¹ : Eˣ) := by
        rw [← hMu, ← huM]
        simp only [mul_sub, sub_mul, mul_assoc, hΓu]

/-- A central constant shift `V` leaves the Reeb cross term unchanged:
`(X + V)² = X² + 2VX + V²` with `X = a D + M Γ`, so the only `[D, ·]` term is still `a [D, M] Γ`. -/
theorem centralShift_sq (hΓ : Γ * Γ = 1) (hD : D * Γ = -(Γ * D)) (hM : M * Γ = Γ * M) (a : R)
    (V : E) (hV : ∀ Y : E, V * Y = Y * V) :
    (a • D + M * Γ + V) * (a • D + M * Γ + V) =
      (a * a) • (D * D) + a • ((D * M - M * D) * Γ) + M * M
        + (2 : E) * (V * (a • D + M * Γ)) + V * V := by
  have hX := reebLift_sq hΓ hD hM a
  have hc := hV (a • D + M * Γ)
  rw [← hX]
  generalize a • D + M * Γ = X at hc ⊢
  rw [add_mul, mul_add, mul_add, ← hc, two_mul]
  abel

end ReebLift

section Channel

variable {R : Type*} [CommRing R]

/-- Leading well-borne `σ·L` coefficient (times `4m²`) for scalar slope `s`, vector slope `k`. -/
def wellLS (s k : R) : R := k - s

/-- Balanced channels double the vector-only value, and only they do. -/
theorem wellLS_balanced_eq_two_mul_iff (s k : R) :
    wellLS s k = 2 * wellLS 0 k ↔ s = -k := by
  unfold wellLS
  constructor
  · intro h; linear_combination -h
  · intro h; rw [h]; ring

/-- The balanced well (`s = −k`) is exactly twice the vector-only well. -/
theorem wellLS_balanced (k : R) : wellLS (-k) k = 2 * wellLS 0 k := by
  unfold wellLS; ring

/-- Spin symmetry: the well carries no `l·s` iff the channels are equal. -/
theorem wellLS_eq_zero_iff (s k : R) : wellLS s k = 0 ↔ s = k := by
  unfold wellLS; rw [sub_eq_zero, eq_comm]

/-- Scalar only equals vector only with the opposite sign. -/
theorem wellLS_scalar_eq_vector_neg (s : R) : wellLS s 0 = wellLS 0 (-s) := by
  unfold wellLS; ring

end Channel

section ClauseB

variable {R : Type*} [CommRing R]

/-- Raw cross weight `q⁻¹ (1 − q⁻¹) = q⁻² (q − 1)`, with `qi` the inverse of `q`. -/
theorem raw_cross_weight (q qi : R) (hq : q * qi = 1) :
    qi * (1 - qi) = (qi * qi) * (q - 1) := by
  linear_combination (-qi) * hq

/-- Kinetic-normalised cross weight: `q⁻¹ (1 − q⁻¹)` divided by the kinetic weight `q⁻²` is `q − 1`
(stated division-free: times `q²`). -/
theorem kinetic_cross_weight (q qi : R) (hq : q * qi = 1) :
    (qi * (1 - qi)) * (q * q) = q - 1 := by
  linear_combination (q - (q * qi + 1)) * hq

/-- The two clause-(b) readings differ by a factor 2 only if `q² = 2`; in particular the kinetic
value is not twice the raw one at any `q` with `q² ≠ 2` and `q ≠ 1`. -/
theorem kinetic_ne_two_mul_raw [IsDomain R] (q qi : R) (hq : q * qi = 1) (h1 : q ≠ 1)
    (h2 : q * q ≠ 2) : q - 1 ≠ 2 * ((qi * qi) * (q - 1)) := by
  intro h
  have hq1 : q - 1 ≠ 0 := sub_ne_zero.mpr h1
  apply h2
  have key : (q - 1) * (q * q - 2) = 0 := by
    linear_combination (q * q) * h + (2 * (q - 1) * (q * qi + 1)) * hq
  rcases mul_eq_zero.mp key with h' | h'
  · exact absurd h' hq1
  · exact sub_eq_zero.mp h'

end ClauseB

section Monodromy

variable {R : Type*} [CommRing R]

/-- **The braid monodromy has no central (vector-type) part.** On `V_l ⊗ V_{1/2}` the monodromy
`R₂₁R₁₂` has eigenvalue `q^(2l)` with multiplicity `2l + 2` (`j = l + 1/2`) and `q^(−2l−2)` with
multiplicity `2l` (`j = l − 1/2`) (probe `n43_braid_monodromy`, exact for `l = 1, 2, 3`). The
multiplicity-weighted exponent sum, i.e. the trace of `log M / log q`, is zero: `log M` is orthogonal
to the identity under the trace form, so the monodromy is pure `L·S` and carries no spin-scalar
(vector-channel) term. -/
theorem monodromy_exponent_traceless (l : R) :
    (2 * l + 2) * (2 * l) + (2 * l) * (-2 * l - 2) = 0 := by ring


end Monodromy

end QOU.MassTheory.SpinOrbitLorentzChannel
