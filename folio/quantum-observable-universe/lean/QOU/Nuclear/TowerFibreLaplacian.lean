/-
# The fibre-side q-Laplacian has leading eigenvalue exactly `1`

Bean `qou-y3bm`. The E₀ tower factor `1/(1 - ℏ_q²)` used by
`qbeta_e0.tower_summed` is the `λ₁ = 1` member of the family
`1/(1 - ℏ_q² λ₁)` (`QOU.QBeta.towerSum_iterated_eq_simple_iff`). The note in
`TowerGeometricSum.lean` (2026-11-15, issue #8053) argued `λ₁ = 1` in prose: the
`q`-Laplacian `Δ_q = -(z D_q)²` satisfies `Δ_q zᵏ = -[k]_q² zᵏ` "exactly — no
length occurs". This file PROVES that sentence, from the difference quotient,
over any field.

## What is proved here (sorry-free, generic `[CommRing R]`, §7c)

* `qEuler_zpow` — `z · D_q(wᵏ)(z) = [k]_q · zᵏ` for every `k : ℤ`, where
  `D_q f (z) = (f(qz) - f(q⁻¹z)) / ((q - q⁻¹) z)` and `[k]_q` is the balanced
  `q`-integer. A computation from the difference quotient, not a definition.
* `qLaplacian_zpow` — `Δ_q(wᵏ)(z) = -[k]_q² · zᵏ`.
* `qInt_one` and `qLaplacian_leading` — on the leading mode `k = 1` the
  eigenvalue is `-1` for EVERY `q` with `q ≠ q⁻¹`: no further parameter occurs.
* `towerFactor_fibre` (over `ℝ`) — feeding that eigenvalue's magnitude into the
  iterated tower gives exactly the implemented factor `(1 - ℏ_q²)⁻¹`.

## What is NOT proved, and is still open in `qou-y3bm`

The decay proposition (`prop:brane-tower-q-laplacian-decay`, Step 1) uses the
ARCHIMEDEAN eigenvalue `[k]_q² ℏ_q / L_q²`, i.e. this fibre eigenvalue times the
unit-restoring factor `ℏ_q / L_q²`. So `λ₁ = 1` now reduces to ONE placement
statement:

  (P) the residual `Δ^{(n)}` in the E₀ tower `Σ ℏ_q^{2n} Δ^{(n)}` is the n-th
      iterate of the FIBRE operator proved here, not of its archimedean image.

(P) is not proved here, and nothing in this file should be cited as proving it.
Two further premises of the tower factor are untouched: that E₀'s residual is
this iterate at all (the corpus has a second definition of `Δ^{(n)}`, free minus
atom binding, `prop:jet-tower-convergence`), and the uniform bound, which
`DeltaMaxUniformBound.lean` carries as the structure field `per_level_bound`.

The `q`-derivative and `q`-integers are the standard ones of quantum calculus
(Kac and Cheung, *Quantum Calculus*, Ch. 1); nothing here depends on a citation,
since every statement is proved.
-/
import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import HeckeTemperleyLieb.QIntegerCanonical
import QOU.Nuclear.TowerGeometricSum

namespace QOU.QBeta.TowerFibre

section Generic

variable {R : Type*} [CommRing R]

/-- The balanced `q`-integer `[k]_q = (qᵏ - q⁻ᵏ) · (q - q⁻¹)⁻¹`, for `k : ℤ`. -/
noncomputable def qIntBal (q : R) (k : ℤ) : R := QOU.QInteger.qIntBalZ q k

/-- **Bridge to the canonical `ℤ`-indexed balanced bracket** (`qou-qint`). -/
theorem qInt_eq_canonical (q : R) (k : ℤ) :
    qIntBal q k = QOU.QInteger.qIntBalZ q k :=
  rfl

/-- The symmetric `q`-derivative `D_q f (z) = (f(qz) - f(q⁻¹z)) · ((q - q⁻¹) z)⁻¹`. -/
noncomputable def qDeriv (q : R) (f : R → R) (z : R) : R :=
  (f (q * z) - f (Ring.inverse q * z)) * Ring.inverse ((q - Ring.inverse q) * z)

/-- The fibre `q`-Laplacian `Δ_q f = -(z D_q)(z D_q) f`. -/
noncomputable def qLaplacian (q : R) (f : R → R) (z : R) : R :=
  -(z * qDeriv q (fun w => w * qDeriv q f w) z)

private theorem ringZpow_mul {a b : R} (k : ℤ) :
    QOU.QInteger.ringZpow (a * b) k = QOU.QInteger.ringZpow a k * QOU.QInteger.ringZpow b k := by
  unfold QOU.QInteger.ringZpow
  split_ifs
  · exact mul_pow a b _
  · rw [Ring.mul_inverse_rev, mul_comm (Ring.inverse b), mul_pow]

private theorem ringZpow_inverse {a : R} (ha : IsUnit a) (k : ℤ) :
    QOU.QInteger.ringZpow (Ring.inverse a) k = QOU.QInteger.ringZpow a (-k) := by
  have hinv : Ring.inverse (Ring.inverse a) = a := by
    have e1 := Ring.mul_inverse_cancel a ha
    have ha' : IsUnit (Ring.inverse a) := IsUnit.of_mul_eq_one_right a e1
    have e2 := Ring.mul_inverse_cancel (Ring.inverse a) ha'
    linear_combination (-Ring.inverse (Ring.inverse a)) * e1 + a * e2
  unfold QOU.QInteger.ringZpow
  by_cases h0 : k = 0
  · subst h0; simp
  · split_ifs with h1 h2
    · omega
    · simp only [neg_neg]
    · rw [hinv]
    · omega

/-- **The `q`-Euler operator on a monomial**, from the difference quotient:
`z · D_q(wᵏ)(z) = [k]_q · zᵏ`. -/
theorem qEuler_zpow (q z : R) (hqU : IsUnit q) (_hq : IsUnit (q - Ring.inverse q))
    (hz : IsUnit z) (k : ℤ) :
    z * qDeriv q (fun w => QOU.QInteger.ringZpow w k) z =
      qIntBal q k * QOU.QInteger.ringZpow z k := by
  have hinv_mul : Ring.inverse ((q - Ring.inverse q) * z) =
      Ring.inverse (q - Ring.inverse q) * Ring.inverse z := by
    rw [Ring.mul_inverse_rev, mul_comm]
  unfold qDeriv qIntBal QOU.QInteger.qIntBalZ
  dsimp only
  rw [ringZpow_mul, ringZpow_mul, ringZpow_inverse hqU, hinv_mul]
  linear_combination ((QOU.QInteger.ringZpow q k - QOU.QInteger.ringZpow q (-k)) *
    QOU.QInteger.ringZpow z k * Ring.inverse (q - Ring.inverse q)) * Ring.mul_inverse_cancel z hz

/-- **The fibre `q`-Laplacian on a monomial**: `Δ_q(wᵏ)(z) = -[k]_q² zᵏ`.
The only parameter in the eigenvalue is `q`. -/
theorem qLaplacian_zpow (q z : R) (hqU : IsUnit q) (hq : IsUnit (q - Ring.inverse q))
    (hz : IsUnit z) (k : ℤ) :
    qLaplacian q (fun w => QOU.QInteger.ringZpow w k) z =
      -(qIntBal q k ^ 2 * QOU.QInteger.ringZpow z k) := by
  have hqiU : IsUnit (Ring.inverse q) := IsUnit.of_mul_eq_one_right q (Ring.mul_inverse_cancel q hqU)
  have hqz : IsUnit (q * z) := hqU.mul hz
  have hqiz : IsUnit (Ring.inverse q * z) := hqiU.mul hz
  unfold qLaplacian
  have e1 := qEuler_zpow q (q * z) hqU hq hqz k
  have e2 := qEuler_zpow q (Ring.inverse q * z) hqU hq hqiz k
  have hin : qDeriv q (fun w => w * qDeriv q (fun w => QOU.QInteger.ringZpow w k) w) z
      = qIntBal q k * qDeriv q (fun w => QOU.QInteger.ringZpow w k) z := by
    unfold qDeriv at e1 e2 ⊢
    simp only at e1 e2 ⊢
    rw [e1, e2]
    ring
  rw [hin, ← mul_assoc, mul_comm z, mul_assoc, qEuler_zpow q z hqU hq hz k]
  ring

/-- `[1]_q = 1` whenever `q - q⁻¹` is a unit. -/
theorem qInt_one (q : R) (hq : IsUnit (q - Ring.inverse q)) : qIntBal q 1 = 1 := by
  unfold qIntBal QOU.QInteger.qIntBalZ QOU.QInteger.ringZpow
  simp only [show (0 : ℤ) ≤ 1 by decide, ↓reduceIte, Int.toNat_one, pow_one,
    show ¬((0 : ℤ) ≤ -1) by decide, neg_neg]
  exact Ring.mul_inverse_cancel (q - Ring.inverse q) hq

/-- **The leading mode has eigenvalue exactly `-1`, for every admissible `q`.**
`Δ_q(w)(z) = -z`: the magnitude `λ₁ = [1]_q² = 1` carries no free scale. -/
theorem qLaplacian_leading (q z : R) (hqU : IsUnit q) (hq : IsUnit (q - Ring.inverse q))
    (hz : IsUnit z) :
    qLaplacian q (fun w => QOU.QInteger.ringZpow w (1 : ℤ)) z = -(1 * z) := by
  rw [qLaplacian_zpow q z hqU hq hz 1, qInt_one q hq, one_pow]
  simp [QOU.QInteger.ringZpow]

end Generic

section Archimedean

/-- **The fibre eigenvalue reproduces the implemented tower factor exactly.**
If the tower's residual is the iterate of the fibre `q`-Laplacian (premise (P)
in the module docstring — NOT proved here), its leading-mode ratio is
`[1]_q² = 1` and the iterated tower factor `(1 - ℏ_q² λ₁)⁻¹` is
`(1 - ℏ_q²)⁻¹`, the value `qbeta_e0.tower_summed` uses. -/
theorem towerFactor_fibre {q : ℝ} (hq : q - q⁻¹ ≠ 0) :
    (1 - QOU.QBeta.hbarQ q ^ 2 * qIntBal q 1 ^ 2)⁻¹ = (1 - QOU.QBeta.hbarQ q ^ 2)⁻¹ := by
  have hqU : IsUnit (q - Ring.inverse q) := by
    rw [Ring.inverse_eq_inv']
    exact hq.isUnit
  rw [qInt_one q hqU, one_pow, mul_one]

end Archimedean

end QOU.QBeta.TowerFibre
