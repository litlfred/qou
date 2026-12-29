import QOU.Confinement.ChargedCurrentW

/-!
# The amplitude of neutron decay for the electron braid `(σ₂σ₃⁻¹)³`

Four strands: the nucleon on strands `1`–`3`, the lepton on strand `4`, read as `ν = u`, `e⁻ = d`
(an assumption, as in `ChargedCurrentW`, whose crossings `S1 S2 S3` and basis
`uudd, udud, uddu, duud, dudu, dduu` are used). With `h = q − q⁻¹`:

* `coupling_apply` : the coupling `X = (σ₂σ₃⁻¹)³` is `1 + h²·(…)` on neutron and neutrino, all
  entries written out. The part that lands on proton and electron has the factor `h²`.
* `nucleon_apply` : the nucleon word `V³ = (σ₁σ₂⁻¹)³` is `1 + h²·N` there.
* At `q = 1` and `ω² + ω + 1 = 0`, the neutron state `udd + ω·dud + ω²·ddu` is an eigenvector of `N`
  with value `−(ω − ω²)` (`nucleon_eigen`); `ω²` in place of `ω` gives the other eigenvector.
  The coupling sends it to the proton state `T⁻(…)` of the same `ω` with coefficient
  `2(ω² − ω)/3` (`same_state`) and has no component on the proton state of the other `ω`.
  The square of `2(ω² − ω)` is `−12` (`coefficient_sq`), so over `ℂ` the strength is `12/9 = 4/3`
  in units of `h⁴`. Under `ω ↦ ω²` the coefficient changes sign (`coefficient_neg`).

The coupling `X` is chosen, not derived. Not claimed: which of the two states is the nucleon, a rate,
or an energy. No measured value. Ring-first: `q` a unit in a commutative ring.
-/

namespace QOU.QuarkState.ChosenBraidBetaAmplitude

open QOU.QuarkState.ChargedCurrentW

variable {K : Type*} [CommRing K]

/-- One factor `σ₂σ₃⁻¹` of the coupling (`σ⁻¹ = σ − h`). -/
noncomputable def X1 (q : K) (x : Fin 6 → K) : Fin 6 → K := S2 q (S3 q x - hh q • x)

/-- One factor `σ₁σ₂⁻¹` of the nucleon word. -/
noncomputable def V1 (q : K) (x : Fin 6 → K) : Fin 6 → K := S1 q (S2 q x - hh q • x)

/-- The state `(a·udd + b·dud + c·ddu) ⊗ u`, neutron and neutrino. -/
def nNu (a b c : K) : Fin 6 → K := ![0, 0, a, 0, b, c]

theorem X1_apply (q : K) (x : Fin 6 → K) :
    X1 q x = ![x 2 - hh q * x 1, Ring.inverse q * x 0 + hh q * (x 2 - hh q * x 1), q * x 1,
      q * (x 4 - hh q * x 3), Ring.inverse q * x 5, x 3 + hh q * (Ring.inverse q * x 5)] := by
  funext i
  fin_cases i <;> simp [X1, S2, S3, hh, QStep.stepTwo, kop_apply, Fin.sum_univ_succ] <;> ring

theorem V1_apply (q : K) (x : Fin 6 → K) :
    V1 q x = ![q * (x 1 - hh q * x 0), Ring.inverse q * x 3, x 5 - hh q * x 4,
      x 0 + hh q * (Ring.inverse q * x 3), Ring.inverse q * x 2 + hh q * (x 5 - hh q * x 4),
      q * x 4] := by
  funext i
  fin_cases i <;> simp [V1, S1, S2, hh, QStep.stepTwo, kop_apply, Fin.sum_univ_succ] <;> ring

private theorem inverse_eq {q p : K} (e : q * p = 1) : Ring.inverse q = p := by
  have hu : IsUnit q := IsUnit.of_mul_eq_one (a := q) p e
  calc Ring.inverse q = Ring.inverse q * (q * p) := by rw [e, mul_one]
    _ = p := by rw [← mul_assoc, Ring.inverse_mul_cancel q hu, one_mul]

/-- **The coupling on neutron and neutrino.** Places `0, 1, 3` are proton and electron. -/
theorem coupling_apply (q p a b c : K) (e : q * p = 1) :
    X1 q (X1 q (X1 q (nNu a b c))) = nNu a b c + (q - p) ^ 2 •
      ![(q ^ 2 - 1 + p ^ 2) * a, (q ^ 3 - 2 * q + p - p ^ 3) * a, (1 - q ^ 2) * a,
        q ^ 3 * b - c, p ^ 3 * c, -q * b + (p ^ 2 - p ^ 4) * c] := by
  have hp := inverse_eq e
  rw [X1_apply, X1_apply, X1_apply]
  funext i
  fin_cases i <;> simp [nNu, hh, QStep.stepTwo, hp]
  · linear_combination (-2 * a * p ^ 2 + 4 * a * p * q - 2 * a * q ^ 2) * e
  · linear_combination (3 * a * p ^ 3 - 9 * a * p ^ 2 * q + 9 * a * p * q ^ 2 - 3 * a * q ^ 3) * e
  · linear_combination (a * p ^ 2 - 2 * a * p * q + a * q ^ 2 + a) * e
  · linear_combination (-c * p ^ 2 + 2 * c * p * q - c * q ^ 2) * e
  · linear_combination b * e
  · linear_combination (c * p ^ 4 - 2 * c * p ^ 3 * q + c * p ^ 2 * q ^ 2 + c) * e

/-- **The nucleon word on neutron and neutrino.** It lands on neutron and neutrino only. -/
theorem nucleon_apply (q p a b c : K) (e : q * p = 1) :
    V1 q (V1 q (V1 q (nNu a b c))) = nNu a b c + (q - p) ^ 2 • nNu
      ((1 - p ^ 2) * a + (-q ^ 3 + q - 2 * p + p ^ 3) * b + (q ^ 2 - 1 + p ^ 2) * c)
      ((q - p + p ^ 3) * a + (-q ^ 4 + 2 * q ^ 2 - 2 + 2 * p ^ 2 - p ^ 4) * b
        + (q ^ 3 - 2 * q + p - p ^ 3) * c)
      (-a + (q ^ 3 - q + p) * b + (1 - q ^ 2) * c) := by
  have hp := inverse_eq e
  rw [V1_apply, V1_apply, V1_apply]
  funext i
  fin_cases i <;> simp [nNu, hh, QStep.stepTwo, hp]
  · linear_combination (a * p ^ 2 - 2 * a * p * q + a * q ^ 2 + a - 3 * b * p ^ 3 + 9 * b * p ^ 2
        * q - 9 * b * p
        * q ^ 2 + 3 * b * q ^ 3 - 2 * c * p ^ 2 + 4 * c * p * q - 2 * c * q ^ 2) * e
  · linear_combination (-2 * a * p ^ 3 + 5 * a * p ^ 2 * q - 4 * a * p * q ^ 2 + a * q ^ 3 + 4 *
        b * p ^ 4 - 14 *
        b * p ^ 3 * q + 20 * b * p ^ 2 * q ^ 2 - 2 * b * p ^ 2 - 14 * b * p * q ^ 3 + 4 * b * p
        * q + 4 * b * q ^ 4 - 2 * b * q ^ 2 + b + 3 * c * p ^ 3 - 9 * c * p ^ 2 * q + 9 * c * p
        * q ^ 2 - 3 * c * q ^ 3) * e
  · linear_combination (-a * p ^ 2 + 2 * a * p * q - a * q ^ 2 + b * p ^ 3 - 4 * b * p ^ 2 * q +
        5 * b * p * q ^ 2
        - 2 * b * q ^ 3 + c * p ^ 2 - 2 * c * p * q + c * q ^ 2 + c) * e

/-! ### The `h²` coefficients at `q = 1` -/

/-- The `h²` coefficient of the nucleon word at `q = 1`, on `(udd, dud, ddu)`. -/
def N0 (v : K × K × K) : K × K × K := (-v.2.1 + v.2.2, v.1 - v.2.2, -v.1 + v.2.1)

/-- The `h²` coefficient of the coupling at `q = 1`, from `(udd, dud, ddu) ⊗ u` to
`(uud, udu, duu) ⊗ d`. -/
def A0 (v : K × K × K) : K × K × K := (v.1, -v.1, v.2.1 - v.2.2)

/-- The isospin map `d → u` on every quark, from `(udd, dud, ddu)` to `(uud, udu, duu)`. -/
def T0 (v : K × K × K) : K × K × K := (v.1 + v.2.1, v.1 + v.2.2, v.2.1 + v.2.2)

/-- `coupling_apply` at `q = p = 1` has the coefficient `A0` on proton and electron. -/
theorem A0_eq (a b c : K) :
    A0 (a, b, c) = (((1 : K) ^ 2 - 1 + 1 ^ 2) * a, ((1 : K) ^ 3 - 2 * 1 + 1 - 1 ^ 3) * a,
      (1 : K) ^ 3 * b - c) := by
  ext <;> simp [A0]
  ring

/-- `nucleon_apply` at `q = p = 1` has the coefficient `N0`. -/
theorem N0_eq (a b c : K) :
    N0 (a, b, c) = (((1 : K) - 1 ^ 2) * a + (-(1 : K) ^ 3 + 1 - 2 * 1 + 1 ^ 3) * b
        + ((1 : K) ^ 2 - 1 + 1 ^ 2) * c,
      ((1 : K) - 1 + 1 ^ 3) * a + (-(1 : K) ^ 4 + 2 * 1 ^ 2 - 2 + 2 * 1 ^ 2 - 1 ^ 4) * b
        + ((1 : K) ^ 3 - 2 * 1 + 1 - 1 ^ 3) * c,
      -a + ((1 : K) ^ 3 - 1 + 1) * b + ((1 : K) - 1 ^ 2) * c) := by
  ext <;> simp [N0] <;> ring

/-- The two nucleon states are eigenvectors of `N0`, with values `∓(ω − ω²)`. -/
theorem nucleon_eigen (w : K) (hw : w ^ 2 + w + 1 = 0) :
    N0 (1, w, w ^ 2) = -(w - w ^ 2) • (1, w, w ^ 2) := by
  ext <;> simp [N0]
  · ring
  · linear_combination (1 - w) * hw
  · linear_combination (-w ^ 2 + 2 * w - 1) * hw

/-- **The amplitude between equal nucleon states.** Three times the image of the neutron state is
`2(ω² − ω)` times the isospin image of that state, plus a multiple of `(1, 1, 1)`, the isospin-`3/2`
state, which is not a nucleon. There is no component on the proton state of the other `ω`. -/
theorem same_state (w : K) (hw : w ^ 2 + w + 1 = 0) :
    (3 : K) • A0 (1, w, w ^ 2)
      = (2 * (w ^ 2 - w)) • T0 (1, w, w ^ 2) + (w - w ^ 2) • ((1, 1, 1) : K × K × K) := by
  ext <;> simp [A0, T0]
  · linear_combination (-2 * w + 3) * hw
  · linear_combination (-2 * w ^ 2 + 4 * w - 3) * hw
  · linear_combination (-2 * w ^ 2 + 2 * w) * hw

/-- The square of the coefficient: the strength is `−(−12)/9 = 4/3` in units of `h⁴`. -/
theorem coefficient_sq (w : K) (hw : w ^ 2 + w + 1 = 0) : (2 * (w ^ 2 - w)) ^ 2 = -12 := by
  linear_combination (4 * w ^ 2 - 12 * w + 12) * hw

/-- The coefficient changes sign between the two nucleon states (`ω ↦ ω²`). -/
theorem coefficient_neg (w : K) (hw : w ^ 2 + w + 1 = 0) :
    2 * ((w ^ 2) ^ 2 - w ^ 2) = -(2 * (w ^ 2 - w)) := by
  linear_combination (2 * w ^ 2 - 2 * w) * hw

end QOU.QuarkState.ChosenBraidBetaAmplitude
