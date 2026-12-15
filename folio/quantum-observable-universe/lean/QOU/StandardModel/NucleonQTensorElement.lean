import Mathlib.Tactic
import Mathlib.LinearAlgebra.Matrix.Trace

/-!
# The rank-(1,1) q-tensor element on the nucleon block is one number

The braid side of `conj:shared-spin-isospin-element`. `U_q(sl₂)` acts on `V = R²` by
`K = diag(q, q⁻¹)`, `E = e₁₂`, `F = e₂₁`, with the coproduct
`Δ K = K ⊗ K`, `Δ E = E ⊗ K + 1 ⊗ E`, `Δ F = F ⊗ 1 + K⁻¹ ⊗ F` (the one of
`QOU.BraidsAndKnots.QuantumSchurWeylSl2`) and antipode `S E = −E K⁻¹`, `S F = −K F`.
The adjoint action on `End V` is then

* `ad_E A = (E A − A E) K⁻¹`, `ad_F A = F A − K⁻¹ A K F`, `ad_K A = K A K⁻¹`.

Everything is ring-first: `q` and `qi` are elements of a commutative ring with
`q * qi = 1`; no division and no field is used.

Results:

* `qtr_adE`, `qtr_adF`, `qtr_adK`: the quantum trace `A ↦ tr (K A)` is `ad`-invariant, so its
  kernel is an `ad`-submodule. Its complement is spanned by `1`, since `qtr 1 = [2]_q`.
* `Z_eq_adE_F`: `ad_E F = Z := diag(qi, −q)`, the weight-zero vector of the adjoint (spin-1)
  copy. `qtr_Z`: `qtr Z = 0`.
* `two_mul_diag`: every weight-zero (diagonal) `A = diag(a, b)` splits as
  `[2]_q · A = qtr A · 1 + (a − b) · Z` (the `[2]_q`-scaled projection, no fraction).
* `diag_of_qtr_zero`: a diagonal `A` with `qtr A = 0` is `(q a) · Z`: the weight-zero part of
  the adjoint copy is one line.
* `nucleon_block_rank_one`: on `V ⊠ V` (spin ⊠ isospin), a weight-`(0,0)` operator killed by
  both partial quantum traces (the `(adjoint, adjoint)` part) is `β · (Z ⊗ Z)` with
  `β = q² a₀₀`. Its four nucleon elements are `β · (qi², −1, −1, q²)` (spin-up proton,
  spin-up neutron, spin-down proton, spin-down neutron).
* `nucleon_elements_proportional`: two such operators (a magnetic and an axial one) have
  proportional elements on every nucleon state: `B₀₀ · A_st = A₀₀ · B_st`.
* `neutron_up_eq`: the spin-up neutron element is `−q²` times the spin-up proton element.
* `undeformed_rank_one_iff`: the undeformed `σ_z τ₃` pattern `(1, −1, −1, 1)` lies in the
  `(adjoint, adjoint)` part iff `q² = 1`.

No measured value enters.
-/

namespace QOU.StandardModel.NucleonQTensorElement

open Matrix

variable {R : Type*} [CommRing R]

/-- `K = diag(q, q⁻¹)` on `V = R²`, written with `qi` for `q⁻¹`. -/
def Kq (q qi : R) : Matrix (Fin 2) (Fin 2) R := !![q, 0; 0, qi]

/-- `E = e₁₂`. -/
def Eq : Matrix (Fin 2) (Fin 2) R := !![0, 1; 0, 0]

/-- `F = e₂₁`. -/
def Fq : Matrix (Fin 2) (Fin 2) R := !![0, 0; 1, 0]

/-- `ad_E A = (E A − A E) K⁻¹`. -/
def adE (q qi : R) (A : Matrix (Fin 2) (Fin 2) R) : Matrix (Fin 2) (Fin 2) R :=
  (Eq * A - A * Eq) * Kq qi q

/-- `ad_F A = F A − K⁻¹ A K F`. -/
def adF (q qi : R) (A : Matrix (Fin 2) (Fin 2) R) : Matrix (Fin 2) (Fin 2) R :=
  Fq * A - Kq qi q * A * Kq q qi * Fq

/-- `ad_K A = K A K⁻¹`. -/
def adK (q qi : R) (A : Matrix (Fin 2) (Fin 2) R) : Matrix (Fin 2) (Fin 2) R :=
  Kq q qi * A * Kq qi q

/-- The quantum trace `qtr A = tr (K A)`. -/
def qtr (q qi : R) (A : Matrix (Fin 2) (Fin 2) R) : R := (Kq q qi * A).trace

/-- `Z = diag(q⁻¹, −q)`, the weight-zero vector of the adjoint copy in `End V`. -/
def Z (q qi : R) : Matrix (Fin 2) (Fin 2) R := !![qi, 0; 0, -q]

theorem K_mul_Kinv {q qi : R} (h : q * qi = 1) : Kq q qi * Kq qi q = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [Kq, Matrix.mul_apply, Fin.sum_univ_two, h, mul_comm qi q]

/-- The generators satisfy `E F − F E = (K − K⁻¹)/(q − q⁻¹)`, written without division. -/
theorem EF_comm (q qi : R) :
    (q - qi) • (Eq * Fq - Fq * Eq) = Kq q qi - Kq qi q := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [Eq, Fq, Kq, Matrix.mul_apply, Fin.sum_univ_two] <;> ring

theorem qtr_adE (q qi : R) (A : Matrix (Fin 2) (Fin 2) R) :
    qtr q qi (adE q qi A) = 0 := by
  rw [Matrix.eta_fin_two A]
  simp [Matrix.trace_fin_two, qtr, adE, Eq, Kq]
  ring

theorem qtr_adF {q qi : R} (h : q * qi = 1) (A : Matrix (Fin 2) (Fin 2) R) :
    qtr q qi (adF q qi A) = 0 := by
  rw [Matrix.eta_fin_two A]
  simp [Matrix.trace_fin_two, qtr, adF, Fq, Kq]
  linear_combination (-qi * A 0 1) * h

theorem qtr_adK {q qi : R} (h : q * qi = 1) (A : Matrix (Fin 2) (Fin 2) R) :
    qtr q qi (adK q qi A) = qtr q qi A := by
  rw [Matrix.eta_fin_two A]
  simp [Matrix.trace_fin_two, qtr, adK, Kq]
  linear_combination (q * A 0 0 + qi * A 1 1) * h

/-- `qtr 1 = q + q⁻¹ = [2]_q`. -/
theorem qtr_one (q qi : R) : qtr q qi 1 = q + qi := by
  simp [qtr, Kq, Matrix.trace_fin_two]

/-- `ad_E F = Z`. -/
theorem Z_eq_adE_F (q qi : R) : adE q qi Fq = Z q qi := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [adE, Eq, Fq, Kq, Z, Matrix.mul_apply, Fin.sum_univ_two]

theorem qtr_Z (q qi : R) : qtr q qi (Z q qi) = 0 := by
  simp [qtr, Z, Kq, Matrix.trace_fin_two]
  ring

/-- An `ad_K`-fixed operator has off-diagonal entries killed by `q² − 1`: weight zero means
diagonal once `q² − 1` is a non-zero-divisor. -/
theorem adK_fixed_offdiag {q qi : R} (h : q * qi = 1) {A : Matrix (Fin 2) (Fin 2) R}
    (hA : adK q qi A = A) : (q * q - 1) * A 0 1 = 0 ∧ (q * q - 1) * A 1 0 = 0 := by
  rw [Matrix.eta_fin_two A] at hA
  simp only [adK, Kq, Matrix.mul_fin_two] at hA
  have h01 := congrFun (congrFun hA 0) 1
  have h10 := congrFun (congrFun hA 1) 0
  simp at h01 h10
  constructor
  · linear_combination h01
  · linear_combination (-(q * q)) * h10 + A 1 0 * (q * qi + 1) * h

/-- The weight-zero split of `End V`: `[2]_q · diag(a, b) = qtr · 1 + (a − b) · Z`. -/
theorem two_mul_diag (q qi : R) (a b : R) :
    (q + qi) • (!![a, 0; 0, b] : Matrix (Fin 2) (Fin 2) R)
      = qtr q qi !![a, 0; 0, b] • (1 : Matrix (Fin 2) (Fin 2) R) + (a - b) • Z q qi := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [qtr, Kq, Z, Matrix.trace_fin_two, Matrix.mul_apply, Fin.sum_univ_two] <;>
    ring

/-- The weight-zero part of the adjoint copy is one line: `qtr A = 0` forces `A = (q a) · Z`. -/
theorem diag_of_qtr_zero {q qi : R} (h : q * qi = 1) (a b : R)
    (h0 : qtr q qi (!![a, 0; 0, b] : Matrix (Fin 2) (Fin 2) R) = 0) :
    (!![a, 0; 0, b] : Matrix (Fin 2) (Fin 2) R) = (q * a) • Z q qi := by
  simp [qtr, Kq, Matrix.trace_fin_two] at h0
  ext i j; fin_cases i <;> fin_cases j <;> simp [Z]
  · linear_combination (-a) * h
  · linear_combination q * h0 - b * h

/-! ## The nucleon block `V ⊠ V` (spin ⊠ isospin)

A weight-`(0,0)` operator on `V ⊠ V` is diagonal; write its entries `a s t`, `s` the spin
index and `t` the isospin index (`0` = up / proton, `1` = down / neutron). The
`(adjoint, adjoint)` part is the joint kernel of the two partial quantum traces. -/

/-- The spin partial quantum trace vanishes. -/
def SpinQtrZero (q qi : R) (a : Fin 2 → Fin 2 → R) : Prop := ∀ t, q * a 0 t + qi * a 1 t = 0

/-- The isospin partial quantum trace vanishes. -/
def IsoQtrZero (q qi : R) (a : Fin 2 → Fin 2 → R) : Prop := ∀ s, q * a s 0 + qi * a s 1 = 0

/-- The diagonal of `Z`: `z 0 = q⁻¹`, `z 1 = −q`. -/
def z (q qi : R) : Fin 2 → R := ![qi, -q]

/-- `Z ⊗ Z` lies in the `(adjoint, adjoint)` part. -/
theorem ZZ_adjoint_adjoint (q qi : R) :
    SpinQtrZero q qi (fun s t => z q qi s * z q qi t) ∧
      IsoQtrZero q qi (fun s t => z q qi s * z q qi t) := by
  constructor <;> intro i <;> fin_cases i <;> simp [z] <;> ring

/-- **The nucleon element is one number.** A weight-`(0,0)` operator in the
`(adjoint, adjoint)` part is `β · (Z ⊗ Z)` with `β = q² a₀₀`. -/
theorem nucleon_block_rank_one {q qi : R} (h : q * qi = 1) (a : Fin 2 → Fin 2 → R)
    (hs : SpinQtrZero q qi a) (hi : IsoQtrZero q qi a) :
    ∀ s t, a s t = (q * q * a 0 0) * (z q qi s * z q qi t) := by
  have s0 := hs 0; have s1 := hs 1; have i0 := hi 0
  intro s t; fin_cases s <;> fin_cases t <;> simp [z]
  · linear_combination (-(a 0 0) * (q * qi + 1)) * h
  · linear_combination q * i0 + (q * q * a 0 0 - a 0 1) * h
  · linear_combination q * s0 + (q * q * a 0 0 - a 1 0) * h
  · linear_combination q * s1 - q ^ 3 * i0 + (q * q * a 0 1 - a 1 1) * h

/-- The spin-up neutron element is `−q²` times the spin-up proton element. -/
theorem neutron_up_eq {q qi : R} (h : q * qi = 1) (a : Fin 2 → Fin 2 → R)
    (hs : SpinQtrZero q qi a) (hi : IsoQtrZero q qi a) : a 0 1 = -(q * q) * a 0 0 := by
  have := nucleon_block_rank_one h a hs hi 0 1
  rw [this]; simp [z]; linear_combination (q * q * a 0 0) * h

/-- **Two channels read proportional elements.** Two operators in the
`(adjoint, adjoint)` weight-`(0,0)` part (a magnetic and an axial one) satisfy
`B₀₀ · A_st = A₀₀ · B_st` on every nucleon state. -/
theorem nucleon_elements_proportional {q qi : R} (h : q * qi = 1)
    (a b : Fin 2 → Fin 2 → R) (has : SpinQtrZero q qi a) (hai : IsoQtrZero q qi a)
    (hbs : SpinQtrZero q qi b) (hbi : IsoQtrZero q qi b) :
    ∀ s t, b 0 0 * a s t = a 0 0 * b s t := by
  intro s t
  rw [nucleon_block_rank_one h a has hai s t, nucleon_block_rank_one h b hbs hbi s t]
  ring

/-- The undeformed pattern `σ_z τ₃ = (1, −1, −1, 1)`. -/
def undeformed : Fin 2 → Fin 2 → R := fun s t => (if s = 0 then 1 else -1) * (if t = 0 then 1 else -1)

/-- **The undeformed operator is in the `(adjoint, adjoint)` part iff `q² = 1`.** -/
theorem undeformed_rank_one_iff {q qi : R} (h : q * qi = 1) :
    (SpinQtrZero q qi undeformed ∧ IsoQtrZero q qi undeformed) ↔ q * q = 1 := by
  constructor
  · rintro ⟨hs, -⟩
    have := hs 0
    simp [undeformed] at this
    linear_combination q * this + h
  · intro hq
    have hqi : qi = q := by linear_combination -(qi * hq) + q * h
    constructor <;> intro i <;> fin_cases i <;> simp [undeformed, hqi]

end QOU.StandardModel.NucleonQTensorElement
