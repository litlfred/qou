import QOU.StandardModel.ElectronWordTrace

/-!
# The photon on the electron, and the electron cube

Two facts about the words that enter the `α_em` functional `τ = χ₃ − χ₁₁₁`.

* The photon `γ = 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹` has four terms. Its chiral vertex
  `σ₀σ₁⁻¹` has writhe 0, so `τ` vanishes on it; the two single letters carry
  `q + q⁻¹` each.
* `(σ₀σ₁)⁵` (the `T(3,5)` braid, writhe 10) equals the electron cubed times one
  photon letter, `(σ₀σ₁σ₀)³ σ₁`, on every irreducible block of `H₃(q)`. This is the
  braid identity `(σ₀σ₁)⁵ = Δ²·Δ·σ₁`, with `Δ = σ₀σ₁σ₀` the electron word and
  `Δ² = (σ₀σ₁)³` the full twist, which acts as `1` on the hook block.

These are statements about which words occur. They do not say why `α_em` should
read the writhe-10 word, and they fix no value.
-/

namespace QOU.AlphaEM.PhotonElectron

open QOU.AlphaEM.IotaOdd QOU.AlphaEM.ElectronWord

variable {K : Type*} [CommRing K]

/-- The photon's chiral vertex `σ₀σ₁⁻¹`. -/
def chiralVertex : List Letter := [(0, true), (1, false)]

/-- `(σ₀σ₁)⁵`, the `T(3,5)` braid. -/
def t35 : List Letter :=
  [(0, true), (1, true), (0, true), (1, true), (0, true), (1, true),
   (0, true), (1, true), (0, true), (1, true)]

/-- The electron cubed times the photon letter `σ₁`. -/
def electronCubeTimesS1 : List Letter := electron ++ electron ++ electron ++ [(1, true)]

/-- **`τ` vanishes on the chiral vertex** (writhe 0). -/
theorem chiralVertex_tau (q : K) (hq : IsUnit q) :
    symWord q chiralVertex - altWord q chiralVertex = 0 := by
  have e := Ring.mul_inverse_cancel q hq
  simp [symWord, altWord, chiralVertex, symLetter, altLetter]
  · ring

/-- **`τ` on a single photon letter is `q + q⁻¹`.** -/
theorem letter_tau (q : K) (i : Fin 2) :
    symWord q [(i, true)] - altWord q [(i, true)] = q + Ring.inverse q := by
  simp [symWord, altWord, symLetter, altLetter]

/-- **The full twist `Δ² = electron²` acts as `1` on the hook block.** -/
theorem electron_sq_hook (q : K) (hq : IsUnit q) :
    hookWord q (electron ++ electron) = 1 := by
  have e := Ring.mul_inverse_cancel q hq
  ext a b
  fin_cases a <;> fin_cases b <;>
    simp [hookWord, electron, hookLetter, hookGen, Matrix.mul_apply, Fin.sum_univ_two]
  · linear_combination (q^3*Ring.inverse q - q^2 + 2*q*Ring.inverse q + 1) * e
  · linear_combination ((q - Ring.inverse q)*(2*q*Ring.inverse q - 1)) * e
  · linear_combination (-q*Ring.inverse q*(q - Ring.inverse q)) * e
  · linear_combination (q*Ring.inverse q^3 + 2*q*Ring.inverse q - Ring.inverse q^2 + 1) * e

/-- **`T(3,5) = electron³ · σ₁` on the hook block.** -/
theorem t35_hook (q : K) (hq : IsUnit q) :
    hookWord q t35 = hookWord q electronCubeTimesS1 := by
  have e := Ring.mul_inverse_cancel q hq
  ext a b
  fin_cases a <;> fin_cases b <;>
    simp [hookWord, t35, electronCubeTimesS1, electron, hookLetter, hookGen,
      Matrix.mul_apply, Fin.sum_univ_two]
  · linear_combination (-q^5*Ring.inverse q^3 - q^4*Ring.inverse q^4 + 4*q^4*Ring.inverse q^2
      + 8*q^3*Ring.inverse q^3 - 4*q^3*Ring.inverse q
      + 4*q^2*Ring.inverse q^4 - 12*q^2*Ring.inverse q^2 + q^2 - 4*q*Ring.inverse q^3
      + 6*q*Ring.inverse q + Ring.inverse q^2 - 1) * e
  · linear_combination (q*(2*q^4*Ring.inverse q^2 + 3*q^3*Ring.inverse q^3 - 3*q^3*Ring.inverse q
      + 2*q^2*Ring.inverse q^4 - 8*q^2*Ring.inverse q^2 + q^2 - 3*q*Ring.inverse q^3
      + 5*q*Ring.inverse q + Ring.inverse q^2 - 1)) * e
  · linear_combination (Ring.inverse q*(q^4*Ring.inverse q^2
      + 4*q^3*Ring.inverse q^3 - 3*q^3*Ring.inverse q
      + 2*q^2*Ring.inverse q^4 - 8*q^2*Ring.inverse q^2 + q^2 - 3*q*Ring.inverse q^3
      + 5*q*Ring.inverse q + Ring.inverse q^2 - 1)) * e
  · linear_combination (q*Ring.inverse q*(q^3*Ring.inverse q^3 - 2*q^3*Ring.inverse q
      + q^2*Ring.inverse q^4 - 5*q^2*Ring.inverse q^2 + q^2 - 2*q*Ring.inverse q^3
      + 4*q*Ring.inverse q + Ring.inverse q^2 - 1)) * e

/-- **`T(3,5) = electron³ · σ₁` on the two one-dimensional blocks.** -/
theorem t35_sym_alt (q : K) :
    symWord q t35 = symWord q electronCubeTimesS1 ∧
      altWord q t35 = altWord q electronCubeTimesS1 := by
  constructor <;>
    simp [symWord, altWord, t35, electronCubeTimesS1, electron, symLetter, altLetter]

end QOU.AlphaEM.PhotonElectron
