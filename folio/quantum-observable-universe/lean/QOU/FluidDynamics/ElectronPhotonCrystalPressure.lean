import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel

/-!
# Relational quantum pressure of an electron, and of an electron with one photon

Ref: `ex:electron-crystal-pressure`, `ex:electron-photon-crystal-pressure`, `ex:two-photon-crystal-pressure`
(`brings-surface/electron-crystal-pressure.md`, `brings-surface/electron-photon-crystal-pressure.md`);
`prop:relational-quantum-pressure-gradient`, `prop:crystal-photon-collision-invariant`, `def:photon`.

Ring-first over a commutative ring `R` with `q * qi = 1` and `h = q - qi`; no division, no
measured value, no matrix. The ring-level half-twist conjugation of a photon is
`QOU.StandardModel.PhotonGaugeBlindReadout.delta_conj_photon`; here it is checked on

* **the three-site crystal** of `H₃(R, q)`, with operators written as maps on `Fin 3 → R`:
  `σᵢ eᵢ = e_{i+1}`, `σᵢ e_{i+1} = eᵢ + h e_{i+1}`, `σᵢ eⱼ = q eⱼ` otherwise; amplitude
  `v = (1, q, q²)`. For an operator with `M v = c v`, the relational (Bohm) pressure with
  conductances `κ` given by `M`'s own off-diagonal kernel is `Q(M) = M 𝟙 − c 𝟙`
  (`bohm_pressure_of_eigen`, division-free).

Results: `pressure_cocycle` (`Q(AB) = A·Q(B) + b·Q(A)`); `electron_eq` (`e⁻ = σ₀σ₁σ₀`),
`electron_eigen` (`e⁻ v = q³ v`), `electron_pressure` (`Q(e⁻) = (q² − 1)(−q, 1 − q, 1)`),
`electron_pressure_sum_bulk` (site sum `2q(q + 1)(2 − (q + qi))`); `photon_eigen`;
`electron_conj_photon`; `electron_photon_order` (`Q(γe⁻) − Q(e⁻γ) = (1 − qi)·X·(−1, (q+1)qi, −qi)`,
`X = qφ₁ − qφ₀ + (q² − q − 1)φ₀₁`) with `electron_photon_order_sum` (site sum `0`);
`electron_photon_commute` (`φ₀₁ = 0`, `φ₀ = φ₁`); `photon_pressure`, `photon_pressure_sum`
(`−ħ_q²(qφ₀ + qφ₁ + [3]φ₀₁)`), `two_photon_pressure` (the cocycle in the six colour weights).
-/

set_option autoImplicit false
set_option linter.unusedSimpArgs false

namespace QOU.FluidDynamics.ElectronPhotonCrystalPressure


variable {R : Type*} [CommRing R]

/-- A vector on the three sites. -/
abbrev Vec (R : Type*) := Fin 3 → R

/-- The all-ones vector. -/
def ones : Vec R := fun _ => 1

/-- Row sums minus the eigenvalue: `Q(M) = M 𝟙 − c 𝟙`. -/
def pressure (M : Vec R → Vec R) (c : R) : Vec R := M ones - c • ones

/-- The operator of a kernel `κ`: `(κ x)_X = Σ_Y κ_XY x_Y`. -/
def ofKernel (κ : Fin 3 → Fin 3 → R) (x : Vec R) : Vec R := fun X => ∑ Y, κ X Y * x Y

/-- Division-free Bohm pressure: if `κ v = c v`, then `v_X (Σ_Y κ_XY − c)` is minus the
`κ`-weighted Laplacian of `v` at `X`. The diagonal term `κ_XX (v_X − v_X)` is zero, so the sum
over all `Y` is the sum over `Y ≠ X`. -/
theorem bohm_pressure_of_eigen (κ : Fin 3 → Fin 3 → R) (v : Vec R) (c : R)
    (hv : ofKernel κ v = c • v) (X : Fin 3) :
    v X * pressure (ofKernel κ) c X = -∑ Y, κ X Y * (v Y - v X) := by
  have hX := congrFun hv X
  simp only [ofKernel, Pi.smul_apply, smul_eq_mul, Fin.sum_univ_three] at hX
  simp only [pressure, ofKernel, ones, Pi.sub_apply, Pi.smul_apply, smul_eq_mul, mul_one,
    Fin.sum_univ_three]
  linear_combination hX

/-- The pressure cocycle: `Q(AB) = A·Q(B) + b·Q(A)` for any additive, `R`-homogeneous `A`. -/
theorem pressure_cocycle (A B : Vec R → Vec R) (a b : R)
    (hA : ∀ (u w : Vec R) (r : R), A (u - r • w) = A u - r • A w) :
    pressure (A ∘ B) (a * b) = A (pressure B b) + b • pressure A a := by
  simp only [pressure, Function.comp, hA]
  funext X
  simp only [Pi.sub_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
  ring

/-- `σ₀`: `σ₀ e₀ = e₁`, `σ₀ e₁ = e₀ + h e₁`, `σ₀ e₂ = q e₂`. -/
def s0 (q qi : R) (x : Vec R) : Vec R := ![x 1, x 0 + (q - qi) * x 1, q * x 2]

/-- `σ₁`: `σ₁ e₀ = q e₀`, `σ₁ e₁ = e₂`, `σ₁ e₂ = e₁ + h e₂`. -/
def s1 (q qi : R) (x : Vec R) : Vec R := ![q * x 0, x 2, x 1 + (q - qi) * x 2]

/-- `σ₀⁻¹ = σ₀ − h`. -/
def s0i (q qi : R) (x : Vec R) : Vec R := ![-(q - qi) * x 0 + x 1, x 0, qi * x 2]

/-- `σ₁⁻¹ = σ₁ − h`. -/
def s1i (q qi : R) (x : Vec R) : Vec R := ![qi * x 0, -(q - qi) * x 1 + x 2, x 1]

/-- The amplitude `v = (1, q, q²)`. -/
def amp (q : R) : Vec R := ![1, q, q ^ 2]

/-- The photon `γ = 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹`. -/
def photon (q qi p0 p1 p01 : R) (x : Vec R) : Vec R :=
  x + p0 • s0 q qi x + p1 • s1 q qi x + p01 • s0 q qi (s1i q qi x)

/-- The swapped photon `1 + φ₁σ₀ + φ₀σ₁ + φ₀₁σ₁σ₀⁻¹`. -/
def photonSwap (q qi p0 p1 p01 : R) (x : Vec R) : Vec R :=
  x + p1 • s0 q qi x + p0 • s1 q qi x + p01 • s1 q qi (s0i q qi x)

/-- The electron on the crystal, written out. -/
def electron (q : R) (x : Vec R) : Vec R :=
  ![q * x 2, q * x 1 + (q ^ 2 - 1) * x 2, q * x 0 + (q ^ 2 - 1) * x 1 + (q ^ 3 - q) * x 2]

theorem s0_s0i (q qi : R) (hq : q * qi = 1) (x : Vec R) : s0 q qi (s0i q qi x) = x := by
  funext i
  fin_cases i
  · simp [s0, s1, s0i, s1i, electron, photon, photonSwap, amp, ones, pressure] <;>
    ring
  · simp [s0, s1, s0i, s1i, electron, photon, photonSwap, amp, ones, pressure] <;>
    ring
  · simp [s0, s1, s0i, s1i, electron, photon, photonSwap, amp, ones, pressure] <;>
    linear_combination (x 2) * hq

theorem s0i_s0 (q qi : R) (hq : q * qi = 1) (x : Vec R) : s0i q qi (s0 q qi x) = x := by
  funext i
  fin_cases i
  · simp [s0, s1, s0i, s1i, electron, photon, photonSwap, amp, ones, pressure] <;>
    ring
  · simp [s0, s1, s0i, s1i, electron, photon, photonSwap, amp, ones, pressure] <;>
    ring
  · simp [s0, s1, s0i, s1i, electron, photon, photonSwap, amp, ones, pressure] <;>
    linear_combination (x 2) * hq

theorem s1_s1i (q qi : R) (hq : q * qi = 1) (x : Vec R) : s1 q qi (s1i q qi x) = x := by
  funext i
  fin_cases i
  · simp [s0, s1, s0i, s1i, electron, photon, photonSwap, amp, ones, pressure] <;>
    linear_combination (x 0) * hq
  · simp [s0, s1, s0i, s1i, electron, photon, photonSwap, amp, ones, pressure] <;>
    ring
  · simp [s0, s1, s0i, s1i, electron, photon, photonSwap, amp, ones, pressure] <;>
    ring

theorem s1i_s1 (q qi : R) (hq : q * qi = 1) (x : Vec R) : s1i q qi (s1 q qi x) = x := by
  funext i
  fin_cases i
  · simp [s0, s1, s0i, s1i, electron, photon, photonSwap, amp, ones, pressure] <;>
    linear_combination (x 0) * hq
  · simp [s0, s1, s0i, s1i, electron, photon, photonSwap, amp, ones, pressure] <;>
    ring
  · simp [s0, s1, s0i, s1i, electron, photon, photonSwap, amp, ones, pressure] <;>
    ring

/-- `e⁻ = σ₀σ₁σ₀` on the crystal. -/
theorem electron_eq (q qi : R) (hq : q * qi = 1) (x : Vec R) :
    s0 q qi (s1 q qi (s0 q qi x)) = electron q x := by
  funext i
  fin_cases i
  · simp [s0, s1, s0i, s1i, electron, photon, photonSwap, amp, ones, pressure] <;>
    ring
  · simp [s0, s1, s0i, s1i, electron, photon, photonSwap, amp, ones, pressure] <;>
    linear_combination (-x 2) * hq
  · simp [s0, s1, s0i, s1i, electron, photon, photonSwap, amp, ones, pressure] <;>
    linear_combination (-q*x 2 - x 1) * hq

/-- The electron is additive and `R`-homogeneous. -/
theorem electron_sub_smul (q : R) (u w : Vec R) (r : R) :
    electron q (u - r • w) = electron q u - r • electron q w := by
  funext i; fin_cases i <;> simp [electron] <;> ring

/-- `e⁻ v = q³ v`. -/
theorem electron_eigen (q : R) : electron q (amp q) = q ^ 3 • amp q := by
  funext i; fin_cases i <;> simp [electron, amp] <;> ring

/-- The electron is the operator of a symmetric kernel, so the Bohm lemma applies to it. -/
theorem electron_ofKernel (q : R) :
    electron q = ofKernel ![![0, 0, q], ![0, q, q ^ 2 - 1], ![q, q ^ 2 - 1, q ^ 3 - q]] := by
  funext x i; fin_cases i <;> simp [electron, ofKernel, Fin.sum_univ_three]

/-- `Q(e⁻) = (q² − 1)·(−q, 1 − q, 1)`. -/
theorem electron_pressure (q : R) :
    pressure (electron q) (q ^ 3) = (q ^ 2 - 1) • ![-q, 1 - q, 1] := by
  funext i; fin_cases i <;> simp [pressure, electron, ones] <;> ring

theorem electron_pressure_sum (q : R) :
    ∑ X, pressure (electron q) (q ^ 3) X = -2 * (q - 1) ^ 2 * (q + 1) := by
  rw [electron_pressure]; simp [Fin.sum_univ_three]; ring

/-- The electron's total pressure is `2q(q + 1)` times the bulk pressure `2 − (q + qi)`. -/
theorem electron_pressure_sum_bulk (q qi : R) (hq : q * qi = 1) :
    ∑ X, pressure (electron q) (q ^ 3) X = 2 * q * (q + 1) * (2 - (q + qi)) := by
  rw [electron_pressure_sum]
  linear_combination (2 * q + 2) * hq

/-- `γ v = c(γ) v` with `c(γ) = 1 + qφ₀ + qφ₁ + φ₀₁`. -/
theorem photon_eigen (q qi p0 p1 p01 : R) (hq : q * qi = 1) :
    photon q qi p0 p1 p01 (amp q) = (1 + q * p0 + q * p1 + p01) • amp q := by
  funext i
  fin_cases i
  · simp [s0, s1, s0i, s1i, electron, photon, photonSwap, amp, ones, pressure] <;>
    linear_combination (p01) * hq
  · simp [s0, s1, s0i, s1i, electron, photon, photonSwap, amp, ones, pressure] <;>
    linear_combination (-p0 + p01*q - p01*qi) * hq
  · simp [s0, s1, s0i, s1i, electron, photon, photonSwap, amp, ones, pressure] <;>
    linear_combination (-p1*q) * hq

/-- The electron swaps the two polarisations: `e⁻ γ(φ₀, φ₁, φ₀₁) = γ'(φ₁, φ₀, φ₀₁) e⁻`. -/
theorem electron_conj_photon (q qi p0 p1 p01 : R) (hq : q * qi = 1) (x : Vec R) :
    electron q (photon q qi p0 p1 p01 x) = photonSwap q qi p0 p1 p01 (electron q x) := by
  funext i
  fin_cases i
  · simp [s0, s1, s0i, s1i, electron, photon, photonSwap, amp, ones, pressure] <;>
    linear_combination (-p01*q*x 2 - p1*x 2) * hq
  · simp [s0, s1, s0i, s1i, electron, photon, photonSwap, amp, ones, pressure] <;>
    linear_combination (-p0*x 1 - p01*q^2*x 2 + p01*q*x 1 - p01*qi*x 1 + p1*x 1) * hq
  · simp [s0, s1, s0i, s1i, electron, photon, photonSwap, amp, ones, pressure] <;>
    linear_combination (p0*q^2*x 2 + p0*x 0 - p0*x 2 - p01*q^3*x 2 + p01*q^2*qi*x 2 + p01*q^2*x 1 + p01*q*x 2 + p01*qi*x 0 - p01*qi*x 2 - p1*q^2*x 2 + p1*x 2) * hq

/-- The order of an electron and a photon changes the pressure at each site by a multiple of
`X = qφ₁ − qφ₀ + (q² − q − 1)φ₀₁`. Both orders have eigenvalue `c(γ) q³`, so the eigenvalue
terms cancel and the difference is `γ(e⁻𝟙) − e⁻(γ𝟙)`. -/
theorem electron_photon_order (q qi p0 p1 p01 : R) (hq : q * qi = 1) :
    pressure (photon q qi p0 p1 p01 ∘ electron q) ((1 + q * p0 + q * p1 + p01) * q ^ 3)
      - pressure (electron q ∘ photon q qi p0 p1 p01) ((1 + q * p0 + q * p1 + p01) * q ^ 3)
      = ((1 - qi) * (q * p1 - q * p0 + (q ^ 2 - q - 1) * p01)) • ![-1, (q + 1) * qi, -qi] := by
  simp only [pressure, Function.comp]
  funext i
  fin_cases i
  · simp [s0, s1, s0i, s1i, electron, photon, photonSwap, amp, ones, pressure] <;>
    linear_combination (p0 + 2*p01) * hq
  · simp [s0, s1, s0i, s1i, electron, photon, photonSwap, amp, ones, pressure] <;>
    linear_combination (-p0*q*qi - p0*qi + p01*q^2*qi - p01*q*qi - 2*p01*qi + p1*q*qi + p1*qi) * hq
  · simp [s0, s1, s0i, s1i, electron, photon, photonSwap, amp, ones, pressure] <;>
    linear_combination (p0*q + p0*qi - p0 - 2*p01*q^2 + p01*q + p01*qi - p1*q - p1*qi) * hq

/-- The site sum of the order difference is `X (1 − qi)(q qi − 1) = 0`. -/
theorem electron_photon_order_sum (q qi p0 p1 p01 : R) (hq : q * qi = 1) :
    ∑ X, (((1 - qi) * (q * p1 - q * p0 + (q ^ 2 - q - 1) * p01)) • ![-1, (q + 1) * qi, -qi]) X
      = 0 := by
  simp [Fin.sum_univ_three]
  linear_combination ((1 - qi) * (q * p1 - q * p0 + (q ^ 2 - q - 1) * p01)) * hq

/-- A photon with no vertex weight and equal polarisations commutes with the electron. -/
theorem electron_photon_commute (q qi p0 : R) (hq : q * qi = 1) (x : Vec R) :
    photon q qi p0 p0 0 (electron q x) = electron q (photon q qi p0 p0 0 x) := by
  funext i
  fin_cases i
  · simp [s0, s1, s0i, s1i, electron, photon, photonSwap, amp, ones, pressure] <;>
    linear_combination (p0*x 2) * hq
  · simp [s0, s1, s0i, s1i, electron, photon, photonSwap, amp, ones, pressure] <;>
    ring
  · simp [s0, s1, s0i, s1i, electron, photon, photonSwap, amp, ones, pressure] <;>
    linear_combination (-p0*x 0) * hq

/-- The photon is additive and `R`-homogeneous. -/
theorem photon_sub_smul (q qi p0 p1 p01 : R) (u w : Vec R) (r : R) :
    photon q qi p0 p1 p01 (u - r • w) = photon q qi p0 p1 p01 u - r • photon q qi p0 p1 p01 w := by
  funext i; fin_cases i <;> simp [photon, s0, s1, s1i] <;> ring

/-- `Q(γ) = ħ_q·(−(qφ₀ + (q + 1)φ₀₁), −(qφ₁ − φ₀ + (q² − 1 − qi)φ₀₁), qφ₀₁ + φ₁)`, `ħ_q = 1 − qi`. -/
theorem photon_pressure (q qi p0 p1 p01 : R) (hq : q * qi = 1) :
    pressure (photon q qi p0 p1 p01) (1 + q * p0 + q * p1 + p01)
      = (1 - qi) • ![-(q * p0 + (q + 1) * p01), -(q * p1 - p0 + (q ^ 2 - 1 - qi) * p01),
          q * p01 + p1] := by
  funext i
  fin_cases i
  · simp [pressure, photon, s0, s1, s1i, ones] <;>
    linear_combination (-p0 - p01) * hq
  · simp [pressure, photon, s0, s1, s1i, ones] <;>
    linear_combination (-p01 * q + 2 * p01 - p1) * hq
  · simp [pressure, photon, s0, s1, s1i, ones] <;>
    linear_combination (p01) * hq

/-- The total pressure of a photon is `−ħ_q² (qφ₀ + qφ₁ + (q² + q + 1)φ₀₁)`. -/
theorem photon_pressure_sum (q qi p0 p1 p01 : R) (hq : q * qi = 1) :
    ∑ X, pressure (photon q qi p0 p1 p01) (1 + q * p0 + q * p1 + p01) X
      = -(1 - qi) ^ 2 * (q * p0 + q * p1 + (q ^ 2 + q + 1) * p01) := by
  rw [photon_pressure q qi p0 p1 p01 hq]
  simp [Fin.sum_univ_three]
  linear_combination (p0 * qi - p0 + p01 * q * qi - p01 * q + p01 * qi - p01 + p1 * qi - p1) * hq

/-- Two photons `A`, `B` at one point: the pressure of `γ_A γ_B` in the six colour weights is
`γ_A·Q(γ_B) + c(γ_B)·Q(γ_A)`. -/
theorem two_photon_pressure (q qi a0 a1 a01 b0 b1 b01 : R) :
    pressure (photon q qi a0 a1 a01 ∘ photon q qi b0 b1 b01)
        ((1 + q * a0 + q * a1 + a01) * (1 + q * b0 + q * b1 + b01))
      = photon q qi a0 a1 a01 (pressure (photon q qi b0 b1 b01) (1 + q * b0 + q * b1 + b01))
        + (1 + q * b0 + q * b1 + b01) • pressure (photon q qi a0 a1 a01) (1 + q * a0 + q * a1 + a01) :=
  pressure_cocycle _ _ _ _ (photon_sub_smul q qi a0 a1 a01)

/-- Two bare photons exert no pressure. -/
theorem bare_photon_pressure (q qi : R) :
    pressure (photon q qi 0 0 0) 1 = 0 := by
  funext i; fin_cases i <;> simp [pressure, photon, ones]

end QOU.FluidDynamics.ElectronPhotonCrystalPressure
