/-
  The electron `σ₀σ₁σ₀` IS a two-photon product in the Temperley–Lieb quotient of
  `H₃(q)` (the two-dimensional block plus the trivial character; the sign character
  dropped). Companion to `ElectronNotTwoPhoton`, which proves the negative when the sign
  character is kept.

  Photon (owner ruling 2026-11-20): `γ(a, b, c) = 1 + a·σ₀ + b·σ₁ + c·σ₀σ₁⁻¹`.

  Explicit family (any commutative ring `R` in which `q`, `q - 1`, `q + 1`, `q⁴ + 1` and
  `q⁴ - q² + 1` are units):
  * `γ₁ = γ(0, -q³/(q⁴-q²+1), -1)`,
  * `γ₂ = γ(-q³(q⁴-q²+2)/D, -q(q⁴-q²+1)/((q-1)(q+1)(q⁴+1)), q²(q³-q²+1)(q³+q²-1)/D)`,
    `D = (q-1)(q+1)(q⁴+1)(q⁴-q²+1)`,
  * `λ = q/((q-1)(q+1)(q⁴-q²+1)²)`.

  Results.
  * `electron_two_photon_block`: `photonMat γ₁ * photonMat γ₂ = λ • electronMat`.
  * `electron_two_photon_triv`: `trivPhoton γ₁ * trivPhoton γ₂ = λ * q³`.
  * `isUnit_lam`: `λ` is a unit.
  * `electron_two_photon_sign_defect`: under the sign character the product misses
    `-λ/q³` by exactly `(q²+1)(q²-q+1)(q²+q+1)/(q²(q-1)(q+1)(q⁴+1))`. This is the defect
    `ElectronNotTwoPhoton.electron_not_two_photon` shows cannot be removed.

  The Wedderburn bridge (block identities ⇔ identity in the TL quotient of `H₃(q)`) is not
  formalised here; the statements are the block identities themselves.

  Data: `computations/probes/proton_q3_photon_factorisation/electron_two_photon_tl_probe.py`.

  -- Ref: [leitner2026] def:photon; audit 2026-11-21-proton-q3-kl-coordinate
-/
import QOU.MassTheory.ElectronNotTwoPhoton

namespace QOU.MassTheory.ElectronTwoPhotonTL

open Matrix QOU.MassTheory.ElectronNotTwoPhoton

variable {R : Type*} [CommRing R]

/-- `1/D`, with `D = (q-1)(q+1)(q⁴+1)(q⁴-q²+1)`. -/
noncomputable def denInv (q : R) : R :=
  Ring.inverse (q - 1) * Ring.inverse (q + 1) * Ring.inverse (q ^ 4 + 1) *
    Ring.inverse (q ^ 4 - q ^ 2 + 1)

/-- Coefficients of `γ₁ = γ(0, -q³/(q⁴-q²+1), -1)`. -/
def a₁ (_q : R) : R := 0
/-- Coefficients of `γ₁ = γ(0, -q³/(q⁴-q²+1), -1)`. -/
noncomputable def b₁ (q : R) : R := -q ^ 3 * Ring.inverse (q ^ 4 - q ^ 2 + 1)
/-- Coefficients of `γ₁ = γ(0, -q³/(q⁴-q²+1), -1)`. -/
def c₁ (_q : R) : R := -1
/-- Coefficients of `γ₂`. -/
noncomputable def a₂ (q : R) : R := -q ^ 3 * (q ^ 4 - q ^ 2 + 2) * denInv q
/-- Coefficients of `γ₂`. -/
noncomputable def b₂ (q : R) : R :=
  -q * (q ^ 4 - q ^ 2 + 1) *
    (Ring.inverse (q - 1) * Ring.inverse (q + 1) * Ring.inverse (q ^ 4 + 1))
/-- Coefficients of `γ₂`. -/
noncomputable def c₂ (q : R) : R := q ^ 2 * (q ^ 3 - q ^ 2 + 1) * (q ^ 3 + q ^ 2 - 1) * denInv q
/-- The scalar `λ = q/((q-1)(q+1)(q⁴-q²+1)²)`. -/
noncomputable def lam (q : R) : R :=
  q * (Ring.inverse (q - 1) * Ring.inverse (q + 1) * Ring.inverse (q ^ 4 - q ^ 2 + 1) ^ 2)

section
variable (q : R) (hq : IsUnit q) (hm : IsUnit (q - 1)) (hp : IsUnit (q + 1))
  (h4 : IsUnit (q ^ 4 + 1)) (h6 : IsUnit (q ^ 4 - q ^ 2 + 1))
include hq hm hp h4 h6

omit h4 in
/-- The scalar `λ` is a unit. -/
theorem isUnit_lam : IsUnit (lam q) :=
  hq.mul ((hm.ringInverse.mul hp.ringInverse).mul (h6.ringInverse.pow 2))

set_option maxHeartbeats 1000000 in
/-- **Two-dimensional block.** `γ₁·γ₂ = λ·σ₀σ₁σ₀`. -/
theorem electron_two_photon_block :
    photonMat q (a₁ q) (b₁ q) (c₁ q) * photonMat q (a₂ q) (b₂ q) (c₂ q) =
      lam q • electronMat q := by
  have eq := Ring.mul_inverse_cancel _ hq
  have e6 := Ring.mul_inverse_cancel _ h6
  have e4 := Ring.mul_inverse_cancel _ h4
  have em := Ring.mul_inverse_cancel _ hm
  have ep := Ring.mul_inverse_cancel _ hp
  rw [photonMat_eq q _ _ _ hq, photonMat_eq q _ _ _ hq, electronMat_eq q hq,
    Matrix.mul_fin_two, Matrix.smul_of]
  simp only [a₁, b₁, c₁, a₂, b₂, c₂, lam, denInv]
  generalize Ring.inverse (q ^ 4 - q ^ 2 + 1) = u at *
  generalize Ring.inverse (q ^ 4 + 1) = v at *
  generalize Ring.inverse (q - 1) = s at *
  generalize Ring.inverse (q + 1) = t at *
  generalize Ring.inverse q = p at *
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp only [Fin.zero_eta, Fin.mk_one, Fin.isValue, Matrix.of_apply, Matrix.cons_val',
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.empty_val', Matrix.cons_val_fin_one,
      Pi.smul_apply, smul_eq_mul]
  · linear_combination (-p^2*q^8*s*t*u*v + p^2*q^6*s*t*u*v - p^2*q^4*s*t*u*v - p*q^11*s*t*u*v +
    p*q^9*s*t*u*v - p*q^7*s*t*u*v - p*q^7*s*t*v - p*q^5*s*t*u*v + p*q^3*s*t*u*v - p*q^3*u -
    p*q*s*t*u*v - p*q*s*t*v + q^12*s*t*u*v + q^8*s*t*u*v + q^6*s*t*u*v - q^6*u - q^2 - u - 1) *
    e6 + (-u^2*(q^4 - q^2 + 1)*(p*q^3 + q^6 + 1)) * e4 + (-u^2*v*(q^4 + 1)*(q^4 - q^2 +
    1)*(p*q^3 + q^6 + 1)) * em + (-s*u^2*v*(q - 1)*(q^4 + 1)*(q^4 - q^2 + 1)*(p*q^3 + q^6 + 1))
    * ep + (s*t*u^2*v*(p*q^11 - 2*p*q^9 + 3*p*q^7 - 2*p*q^5 + p*q^3 + q^14 - 2*q^12 + 2*q^10 -
    q^8 - 2*q^6 + 3*q^4 - 2*q^2 + 1)) * eq
  · linear_combination (-q*(p^2*q^8*s*t*u*v - p^2*q^6*s*t*u*v + 2*p^2*q^4*s*t*u*v -
    p^2*q^2*s*t*u*v - 2*p*q^7*s*t*u*v + 2*p*q^5*s*t*u*v - 3*p*q^3*s*t*u*v + q^10*s*t*u*v -
    q^8*s*t*u*v + 3*q^6*s*t*u*v - 3*q^4*s*t*u*v - q^4*s*t*v - q^4*u + 2*q^2*s*t*u*v + q^2*s*t*v
    - s*t*u*v - s*t*v - u - 1)) * e6 + (q*u^2*(q^8 - q^6 + 2*q^4 - q^2 - s*t + 1)) * e4 +
    (q*u^2*v*(q^4 + 1)^2*(q^4 - q^2 + 1)) * em + (q*s*u^2*v*(q - 1)*(q^4 + 1)^2*(q^4 - q^2 + 1))
    * ep + (q*s*t*u^2*v*(q^4 + 1)*(p*q^7 - p*q^5 + 2*p*q^3 - p*q + q^4 - q^2 - 1)) * eq
  · linear_combination (q*(p^2*q^8*s*t*u*v + p^2*q^4*s*t*u*v + p^2*q^2*s*t*u*v - p*q^9*s*t*u*v +
    2*p*q^7*s*t*u*v - 3*p*q^5*s*t*u*v - p*q^5*s*t*v + 2*p*q^3*s*t*u*v + p*q^3*s*t*v -
    p*q*s*t*u*v - p*q*s*t*v + q^10*s*t*u*v + q^6*s*t*u*v + q^4*s*t*u*v - q^4*u + q^2*u - u - 1))
    * e6 + (-q*u^2*(q^8 - 2*q^6 + 3*q^4 - 2*q^2 + s*t + 1)) * e4 + (-q*u^2*v*(q^4 + 1)*(q^4 -
    q^2 + 1)^2) * em + (-q*s*u^2*v*(q - 1)*(q^4 + 1)*(q^4 - q^2 + 1)^2) * ep +
    (-q^2*s*t*u^2*v*(q^4 - q^2 + 1)*(p*q^6 + p*q^2 + p - q^7 + 3*q^5 - 3*q^3 + 3*q)) * eq
  · linear_combination (p^4*q^8*s*t*u*v - p^4*q^6*s*t*u*v + 2*p^4*q^4*s*t*u*v - p^4*q^2*s*t*u*v
    - p^3*q^7*s*t*u*v + p^3*q^5*s*t*u*v - 2*p^3*q^3*s*t*u*v + p^2*q^10*s*t*u*v -
    3*p^2*q^8*s*t*u*v + 4*p^2*q^6*s*t*u*v + p^2*q^6*s*t*v - 4*p^2*q^4*s*t*u*v - p^2*q^4*s*t*v -
    p^2*q^4*u + 2*p^2*q^2*s*t*u*v + p^2*q^2*s*t*v + p^2*q^2*u - p^2*u - p^2 - q^10*s*t*u*v +
    q^6*s*t*v - q^4*s*t*u*v - q^4*s*t*v + q^4*u + q^2*s*t*u*v + q^2*s*t*v) * e6 + (-u^2*(q^4 -
    q^2 + 1)*(p^2*q^4 - p^2*q^2 + p^2 - q^4)) * e4 + (-u^2*v*(q^4 + 1)*(q^4 - q^2 + 1)*(p^2*q^4
    - p^2*q^2 + p^2 - q^4)) * em + (-s*u^2*v*(q - 1)*(q^4 + 1)*(q^4 - q^2 + 1)*(p^2*q^4 -
    p^2*q^2 + p^2 - q^4)) * ep + (-s*t*u^2*v*(p^3*q^11 - 2*p^3*q^9 + 4*p^3*q^7 - 4*p^3*q^5 +
    3*p^3*q^3 - p^3*q - p^2*q^4 + p^2*q^2 - p^2 - 2*p*q^11 + 3*p*q^9 - 5*p*q^7 + 3*p*q^5 - p*q^3
    - q^10 + 2*q^8 - 3*q^6 + 3*q^4 - q^2)) * eq

omit hq in
/-- **Trivial character.** `triv(γ₁)·triv(γ₂) = λ·q³`. -/
theorem electron_two_photon_triv :
    trivPhoton q (a₁ q) (b₁ q) (c₁ q) * trivPhoton q (a₂ q) (b₂ q) (c₂ q) =
      lam q * q ^ 3 := by
  have e6 := Ring.mul_inverse_cancel _ h6
  have e4 := Ring.mul_inverse_cancel _ h4
  have em := Ring.mul_inverse_cancel _ hm
  have ep := Ring.mul_inverse_cancel _ hp
  simp only [trivPhoton, a₁, b₁, c₁, a₂, b₂, c₂, lam, denInv]
  generalize Ring.inverse (q ^ 4 - q ^ 2 + 1) = u at *
  generalize Ring.inverse (q ^ 4 + 1) = v at *
  generalize Ring.inverse (q - 1) = s at *
  generalize Ring.inverse (q + 1) = t at *
  linear_combination (-q^4*u*(q^6*s*t*v - q^4*s*t*v + q^2*s*t*v - 1)) * e6 + (q^4*u^2*(q^4 - q^2
    + s*t + 1)) * e4 + (q^4*u^2*v*(q^4 + 1)*(q^4 - q^2 + 1)) * em + (q^4*s*u^2*v*(q - 1)*(q^4 +
    1)*(q^4 - q^2 + 1)) * ep

/-- **Sign character: the defect.** `sign(γ₁)·sign(γ₂) + λ/q³` is the explicit nonzero
rational function below, so this family does not lift to `H₃(q)`. -/
theorem electron_two_photon_sign_defect :
    signPhoton q (a₁ q) (b₁ q) (c₁ q) * signPhoton q (a₂ q) (b₂ q) (c₂ q) +
        lam q * Ring.inverse q ^ 3 =
      (q ^ 2 + 1) * (q ^ 2 - q + 1) * (q ^ 2 + q + 1) *
        (Ring.inverse q ^ 2 * Ring.inverse (q - 1) * Ring.inverse (q + 1) *
          Ring.inverse (q ^ 4 + 1)) := by
  have eq := Ring.mul_inverse_cancel _ hq
  have e6 := Ring.mul_inverse_cancel _ h6
  have e4 := Ring.mul_inverse_cancel _ h4
  have em := Ring.mul_inverse_cancel _ hm
  have ep := Ring.mul_inverse_cancel _ hp
  simp only [signPhoton, a₁, b₁, c₁, a₂, b₂, c₂, lam, denInv]
  generalize Ring.inverse (q ^ 4 - q ^ 2 + 1) = u at *
  generalize Ring.inverse (q ^ 4 + 1) = v at *
  generalize Ring.inverse (q - 1) = s at *
  generalize Ring.inverse (q + 1) = t at *
  generalize Ring.inverse q = p at *
  linear_combination (p*(p*q^10*s*t*u*v + 2*p*q^6*s*t*u*v + p*q^6*s*t*v + 2*p*q^4*s*t*v +
    p*q^2*s*t*u*v + 2*p*q^2*s*t*v + p*s*t*u*v + p*s*t*v - q^3*u)) * e6 + (-p*q*u^2*(p^2*s*t +
    q^6 - q^4 + q^2)) * e4 + (-p*q^3*u^2*v*(q^4 + 1)*(q^4 - q^2 + 1)) * em + (-p*q^3*s*u^2*v*(q
    - 1)*(q^4 + 1)*(q^4 - q^2 + 1)) * ep + (p*s*t*u^2*v*(p*q^4 + p - q^13 + q^11 - 2*q^9 + q^7 -
    q^5 + q^3)) * eq

end

end QOU.MassTheory.ElectronTwoPhotonTL
