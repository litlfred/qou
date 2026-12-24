import QOU.Nuclear.WeakCurrentInsertedTrace

/-!
# The weak current on the nucleon weight spaces, and `5/3` as a (2,1)-block eigenweight

Front G, Dec 5 2026. This file proves in Lean what PR 11688's probe only computed, and finds the
spin-flavour axial charge `5/3` inside the `(2,1)` block of the Hecke algebra `H₃` acting on `W_p`.

## §1 The current blocks come from the coproduct (Lean, not only the probe)

On `(C²)^{⊗3}` (index `Fin 2 × Fin 2 × Fin 2`, `0 = u`, `1 = d`) the iterated coproducts are
`Δ²E = E⊗K⊗K + 1⊗E⊗K + 1⊗1⊗E` and `Δ²F = F⊗1⊗1 + K⁻¹⊗F⊗1 + K⁻¹⊗K⁻¹⊗F`, `K = diag(q, q⁻¹)`.
* `E_block`, `F_block`: in the bases `W_p = (uud, udu, duu)` and `W_n = (udd, dud, ddu)` (the
  bases in which the braid acts by `Ap1, Ap2Inv` and `Bn1, Bn2Inv`), `Δ²E : W_n → W_p` and
  `Δ²F : W_p → W_n` are the same matrix `N = !![q⁻¹,1,0; 1,0,1; 0,1,q]`.
* `N_intertwines_*`: `N` intertwines both braid generators between the two weight spaces (in both
  directions), the block shadow of "the coproduct commutes with the braiding".
* `J_eq_N_sq`: the loop `J` of `WeakCurrentInsertedTrace` is `N·N`, i.e. `Δ²E Δ²F` on `W_p` and
  `Δ²F Δ²E` on `W_n`.
* `E_up_block`, `F_up_block`, `FE_on_Wp`: the other loop order on `W_p` goes through `uuu` and
  is `J − 1 = w wᵀ`, the rank-one `χ_(3)` part; on `W_n` it goes through `ddd` and has the
  same blocks (`E_dn_block`, `F_dn_block`). `otherOrder_eq`: that reading is exactly the extra term
  `(qi − q)[3]·d`; `otherOrder_classical`: classical ratio to C1 is `1`.

## §2 `5/3` as an eigenweight of the (2,1) block

The `χ_(3)` line of `W_p` is spanned by `w = (q⁻¹, 1, q)`, and `w ⬝ w = [3]`. So
`P' = [3]·1 − w wᵀ` is `[3]` times the projector onto the `(2,1)` block (`Pp_sq`). Compress the
one-strand spin `σ_z^{(i)}` (diagonal on `W_p`) to that block: `M'_i = P' σ_z^{(i)} P'`.
* `Mquad_i`: `M'_i² = [3]([3] + a_i) M'_i − a_i [3]² P'`. So on the `(2,1)` block `σ_z^{(i)}` has
  eigenvalues `1` and `μ_i = a_i/[3]`, with `a₃ = q² − 1 − q⁻²`, `a₂ = −(q² − 1 + q⁻²)`,
  `a₁ = −(q² + 1 − q⁻²)`. At `q = 1` all three `μ_i` are `−1/3`.
* `sum_trace_Msq`: `Σ_i tr(M'_i²) = [3]³(6[3] − 8)`, i.e. `½ Σ_i tr(M_i²) = 3 − 4/[3]`.
* `axial_eigenweight_one`: at `q = 1` that is `5/3`. The eigenweights are `(1, −1/3)` on each
  strand, and `½·3·(1² + (1/3)²) = 5/3`.
* `eq_spinFlavour_value`: this equals the corpus value `⟨p↑|A|p↑⟩/⟨p↑|p↑⟩ = 5/3`
  (`SpinFlavour.axial_charge`), as numbers.

Why `½ Σ_i tr(M_i²)` is `g_A` (the argument, not Lean): the SU(6) proton is the `S₃`-invariant in
(spin `(2,1)` multiplicity) ⊗ (isospin `(2,1)` multiplicity), `ψ = (1/√2)Σ_k e_k ⊗ e_k`, and
`σ_z^{(i)}`, `τ_3^{(i)}` compress to the same `M_i` on each factor. So
`⟨Σ_i σ_z^{(i)} τ_3^{(i)}⟩ = ½ Σ_i tr(M_i M_i)`. The Lean proves the block eigenweights and the value
`5/3`. That the value equals the brute-force `Sym³(ℚ⁴)` one is checked as a number equality.

The q-deformed `3 − 4/[3]` is a different deformation from the corpus `g_A⁽⁰⁾ = (5/3)(1 − [2]⁻²)`. It is
recorded and not adopted. No measured value enters.
-/

namespace QOU.QBeta.AxialBlockEigenweight

open Matrix
open QOU.QBeta.FlavourC1LabelledTrace
open QOU.QBeta.WeakCurrentInsertedTrace

variable {R : Type*} [CommRing R]

/-! ## §1 Coproduct blocks -/

abbrev T3 := Fin 2 × Fin 2 × Fin 2

def E2 : Matrix (Fin 2) (Fin 2) R := !![0, 1; 0, 0]
def F2 : Matrix (Fin 2) (Fin 2) R := !![0, 0; 1, 0]
def K2 (q qi : R) : Matrix (Fin 2) (Fin 2) R := !![q, 0; 0, qi]
def I2 : Matrix (Fin 2) (Fin 2) R := !![1, 0; 0, 1]

/-- `Δ²E = E⊗K⊗K + 1⊗E⊗K + 1⊗1⊗E`. -/
def E3 (q qi : R) : Matrix T3 T3 R := Matrix.of fun x y =>
  E2 x.1 y.1 * K2 q qi x.2.1 y.2.1 * K2 q qi x.2.2 y.2.2
  + I2 x.1 y.1 * E2 x.2.1 y.2.1 * K2 q qi x.2.2 y.2.2
  + I2 x.1 y.1 * I2 x.2.1 y.2.1 * E2 x.2.2 y.2.2

/-- `Δ²F = F⊗1⊗1 + K⁻¹⊗F⊗1 + K⁻¹⊗K⁻¹⊗F`. -/
def F3 (q qi : R) : Matrix T3 T3 R := Matrix.of fun x y =>
  F2 x.1 y.1 * I2 x.2.1 y.2.1 * I2 x.2.2 y.2.2
  + K2 qi q x.1 y.1 * F2 x.2.1 y.2.1 * I2 x.2.2 y.2.2
  + K2 qi q x.1 y.1 * K2 qi q x.2.1 y.2.1 * F2 x.2.2 y.2.2

/-- Bases: `W_p = (uud, udu, duu)`, `W_n = (udd, dud, ddu)`. -/
def pB : Fin 3 → T3 := ![(0, 0, 1), (0, 1, 0), (1, 0, 0)]
def nB : Fin 3 → T3 := ![(0, 1, 1), (1, 0, 1), (1, 1, 0)]

/-- `[3] = q² + 1 + q⁻²`. -/
def q3 (q qi : R) : R := q ^ 2 + 1 + qi ^ 2

/-- The current block. -/
def N (q qi : R) : Matrix (Fin 3) (Fin 3) R := !![qi, 1, 0; 1, 0, 1; 0, 1, q]

theorem E_block (q qi : R) (hq : q * qi = 1) :
    Matrix.of (fun i j => E3 q qi (pB i) (nB j)) = N q qi := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [E3, pB, nB, E2, K2, I2, N] <;>
    linear_combination (norm := ring1) hq

theorem F_block (q qi : R) (hq : q * qi = 1) :
    Matrix.of (fun i j => F3 q qi (nB i) (pB j)) = N q qi := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [F3, pB, nB, F2, K2, I2, N] <;>
    linear_combination (norm := ring1) hq

/-- `Δ²E : W_p → uuu` is the row `(1, q, q²)`. -/
theorem E_up_block (q qi : R) :
    (fun j => E3 q qi (0, 0, 0) (pB j)) = ![1, q, q ^ 2] := by
  ext j; fin_cases j <;> simp [E3, pB, E2, K2, I2] <;> ring

/-- `Δ²F : uuu → W_p` is the column `(q⁻², q⁻¹, 1)`. -/
theorem F_up_block (q qi : R) :
    (fun i => F3 q qi (pB i) (0, 0, 0)) = ![qi ^ 2, qi, 1] := by
  ext i; fin_cases i <;> simp [F3, pB, F2, K2, I2] <;> ring

theorem N_intertwines_s1 (q qi : R) (hq : q * qi = 1) : N q qi * Bn1 q qi = Ap1 q qi * N q qi := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [N, Bn1, Ap1, Matrix.mul_apply, Fin.sum_univ_three] <;>
    (first | ring1 | linear_combination (norm := ring1) hq | linear_combination (norm := ring1) -hq)

theorem N_intertwines_s2inv (q qi : R) (hq : q * qi = 1) :
    N q qi * Bn2Inv q qi = Ap2Inv q qi * N q qi := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [N, Bn2Inv, Ap2Inv, Matrix.mul_apply, Fin.sum_univ_three] <;>
    (first | ring1 | linear_combination (norm := ring1) hq | linear_combination (norm := ring1) -hq)

theorem N_intertwines_s1' (q qi : R) (hq : q * qi = 1) : N q qi * Ap1 q qi = Bn1 q qi * N q qi := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [N, Bn1, Ap1, Matrix.mul_apply, Fin.sum_univ_three] <;>
    (first | ring1 | linear_combination (norm := ring1) hq | linear_combination (norm := ring1) -hq)

theorem N_intertwines_s2inv' (q qi : R) (hq : q * qi = 1) :
    N q qi * Ap2Inv q qi = Bn2Inv q qi * N q qi := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [N, Bn2Inv, Ap2Inv, Matrix.mul_apply, Fin.sum_univ_three] <;>
    (first | ring1 | linear_combination (norm := ring1) hq | linear_combination (norm := ring1) -hq)

/-- The loop is the square of the current block: `J = N·N`. -/
theorem J_eq_N_sq (q qi : R) (hq : q * qi = 1) : J q qi = N q qi * N q qi := by
  rw [J_eq q qi hq]
  ext i j; fin_cases i <;> fin_cases j <;> simp [N, Matrix.mul_apply, Fin.sum_univ_three] <;> ring

/-- The other loop order on `W_p` (through `uuu`): `F_up E_up = w wᵀ = J − 1`. -/
theorem FE_on_Wp (q qi : R) (hq : q * qi = 1) :
    vecMulVec ![qi ^ 2, qi, 1] ![1, q, q ^ 2] = J q qi - 1 := by
  rw [J_eq q qi hq]
  ext i j; fin_cases i <;> fin_cases j <;> simp [vecMulVec, Matrix.one_apply] <;>
    (first | ring1 | linear_combination (norm := ring1) hq | linear_combination (norm := ring1) qi * hq | linear_combination (norm := ring1) q * hq | linear_combination (norm := ring1) (q * qi + 1) * hq)


/-- `Δ²E : ddd → W_n` is the column `(q⁻², q⁻¹, 1)`. -/
theorem E_dn_block (q qi : R) :
    (fun i => E3 q qi (nB i) (1, 1, 1)) = ![qi ^ 2, qi, 1] := by
  ext i; fin_cases i <;> simp [E3, nB, E2, K2, I2] <;> ring

/-- `Δ²F : W_n → ddd` is the row `(1, q, q²)`. -/
theorem F_dn_block (q qi : R) :
    (fun j => F3 q qi (1, 1, 1) (nB j)) = ![1, q, q ^ 2] := by
  ext j; fin_cases j <;> simp [F3, nB, F2, K2, I2] <;> ring

/-- **The other loop order** (through `uuu` on `W_p`, through `ddd` on `W_n`; both loops are
`J − 1` by `FE_on_Wp` and `E_dn_block`, `F_dn_block`) gives exactly the extra term
`(qi − q)[3]·d` of `currentDecay_eq`; at `q = 1` its block sum `[3] = 3` equals C1's `1 + χ₍₂,₁₎ = 3`,
so its classical ratio to C1 is `1`. -/
theorem otherOrder_eq (q qi d : R) (hq : q * qi = 1) :
    qi * trace ((J q qi - 1) * V3B q qi) * d - q * trace ((J q qi - 1) * V3A q qi) * d
      = (qi - q) * q3 q qi * d := by
  simp only [Matrix.sub_mul, Matrix.one_mul, Matrix.trace_sub]
  rw [trace_J_V3A q qi hq, trace_J_V3B q qi hq, trace_V3B_eq_V3A q qi hq, q3]
  ring

theorem otherOrder_classical : q3 (1 : R) 1 = 1 + chi21 (1 : R) 1 := by
  unfold q3 chi21; rw [trace_V3A_eq]; ring

/-! ## §2 The (2,1)-block eigenweights of one-strand spin -/


/-- `P' = [3]·1 − w wᵀ`, `[3]` times the projector onto the `(2,1)` block of `W_p`. -/
def Pp (q qi : R) : Matrix (Fin 3) (Fin 3) R :=
  !![q3 q qi - qi * qi, -qi, -(qi * q); -qi, q3 q qi - 1, -q; -(q * qi), -q, q3 q qi - q * q]

theorem Pp_eq (q qi : R) : Pp q qi = q3 q qi • (1 : Matrix (Fin 3) (Fin 3) R)
    - vecMulVec (wvec q qi) (wvec q qi) := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [Pp, wvec, vecMulVec, Matrix.one_apply]

theorem Pp_sq (q qi : R) : Pp q qi * Pp q qi = q3 q qi • Pp q qi := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [Pp, q3, Matrix.mul_apply, Fin.sum_univ_three] <;> ring

/-- `P'` kills the `χ_(3)` line. -/
theorem Pp_w (q qi : R) : Pp q qi *ᵥ wvec q qi = 0 := by
  ext i; fin_cases i <;> simp [Pp, q3, wvec, mulVec, dotProduct, Fin.sum_univ_three] <;> ring

/-- One-strand `σ_z` on `W_p = (uud, udu, duu)`, strands `1, 2, 3`. -/
def sig1 : Matrix (Fin 3) (Fin 3) R := !![-1, 0, 0; 0, 1, 0; 0, 0, 1]
def sig2 : Matrix (Fin 3) (Fin 3) R := !![1, 0, 0; 0, -1, 0; 0, 0, 1]
def sig3 : Matrix (Fin 3) (Fin 3) R := !![1, 0, 0; 0, 1, 0; 0, 0, -1]

/-- Total spin on `W_p`: `Σ_i σ_z^{(i)} = 1`. -/
theorem sig_sum : (sig1 : Matrix (Fin 3) (Fin 3) R) + sig2 + sig3 = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [sig1, sig2, sig3, Matrix.one_apply]

/-- Compressed spin `M'_i = P' σ_z^{(i)} P'`. -/
def Mc (q qi : R) (s : Matrix (Fin 3) (Fin 3) R) : Matrix (Fin 3) (Fin 3) R := Pp q qi * s * Pp q qi

def a1 (q qi : R) : R := -(q ^ 2 + 1 - qi ^ 2)
def a2 (q qi : R) : R := -(q ^ 2 - 1 + qi ^ 2)
def a3 (q qi : R) : R := q ^ 2 - 1 - qi ^ 2

theorem Mquad1 (q qi : R) : Mc q qi sig1 * Mc q qi sig1
    = (q3 q qi * (q3 q qi + a1 q qi)) • Mc q qi sig1 - (a1 q qi * q3 q qi ^ 2) • Pp q qi := by
  simp only [Mc, Pp, sig1, Matrix.mul_fin_three]
  ext i j; fin_cases i <;> fin_cases j <;> simp [q3, a1] <;> ring

theorem Mquad2 (q qi : R) : Mc q qi sig2 * Mc q qi sig2
    = (q3 q qi * (q3 q qi + a2 q qi)) • Mc q qi sig2 - (a2 q qi * q3 q qi ^ 2) • Pp q qi := by
  simp only [Mc, Pp, sig2, Matrix.mul_fin_three]
  ext i j; fin_cases i <;> fin_cases j <;> simp [q3, a2] <;> ring

theorem Mquad3 (q qi : R) : Mc q qi sig3 * Mc q qi sig3
    = (q3 q qi * (q3 q qi + a3 q qi)) • Mc q qi sig3 - (a3 q qi * q3 q qi ^ 2) • Pp q qi := by
  simp only [Mc, Pp, sig3, Matrix.mul_fin_three]
  ext i j; fin_cases i <;> fin_cases j <;> simp [q3, a3] <;> ring

/-- The eigenweight numerators sum to `−[3]`, i.e. `Σ_i μ_i = −1`. -/
theorem a_sum (q qi : R) : a1 q qi + a2 q qi + a3 q qi = -q3 q qi := by
  simp only [a1, a2, a3, q3]; ring

/-- **`Σ_i tr(M'_i²) = [3]³(6[3] − 8)`**, i.e. `½Σ_i tr(M_i²) = 3 − 4/[3]`. -/
theorem sum_trace_Msq (q qi : R) (hq : q * qi = 1) :
    trace (Mc q qi sig1 * Mc q qi sig1) + trace (Mc q qi sig2 * Mc q qi sig2)
      + trace (Mc q qi sig3 * Mc q qi sig3) = q3 q qi ^ 3 * (6 * q3 q qi - 8) := by
  simp only [Mc, Pp, sig1, sig2, sig3, Matrix.mul_fin_three, Matrix.trace_fin_three, q3,
    Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
    Matrix.empty_val', Matrix.cons_val_fin_one, Matrix.head_cons, Matrix.tail_cons, Matrix.head_fin_const]
  linear_combination (norm := ring1) (-8*q^5*qi - 8*q^4 - 16*q^3*qi^3 - 16*q^3*qi - 16*q^2*qi^2
    - 16*q^2 - 8*q*qi^5 - 16*q*qi^3 - 8*q*qi - 8*qi^4 - 16*qi^2 - 8) * hq

/-- **At `q = 1`, the eigenweights are `1` and `−1/3` on every strand**:
`M_i² = (2/3) M_i + (1/3) P` with `M_i = M'_i/9`, `P = P'/3`. -/
theorem eigenweights_one :
    (a1 (1 : ℚ) 1) / q3 1 1 = -1 / 3 ∧ (a2 (1 : ℚ) 1) / q3 1 1 = -1 / 3
      ∧ (a3 (1 : ℚ) 1) / q3 1 1 = -1 / 3 := by
  norm_num [a1, a2, a3, q3]

/-- **`5/3` is the (2,1)-block eigenweight sum**: `½Σ_i tr(M_i²) = 5/3` at `q = 1`, where
`M_i = M'_i/[3]²`. -/
theorem axial_eigenweight_one :
    (trace (Mc (1 : ℚ) 1 sig1 * Mc 1 1 sig1) + trace (Mc (1 : ℚ) 1 sig2 * Mc 1 1 sig2)
      + trace (Mc (1 : ℚ) 1 sig3 * Mc 1 1 sig3)) / (2 * q3 (1 : ℚ) 1 ^ 4) = 5 / 3 := by
  rw [sum_trace_Msq (1 : ℚ) 1 (by norm_num)]
  norm_num [q3]

open QOU.StandardModel in
/-- The same number as the corpus spin-flavour axial charge
(`3⟨p↑|A|p↑⟩ = 5⟨p↑|p↑⟩`). -/
theorem eq_spinFlavour_value :
    (3 : ℚ) * ((trace (Mc (1 : ℚ) 1 sig1 * Mc 1 1 sig1) + trace (Mc (1 : ℚ) 1 sig2 * Mc 1 1 sig2)
      + trace (Mc (1 : ℚ) 1 sig3 * Mc 1 1 sig3)) / (2 * q3 (1 : ℚ) 1 ^ 4)) * spinFlavourNormSq
      = 3 * spinFlavourAxialSum := by
  rw [axial_eigenweight_one, three_mul_spinFlavourAxial_cast]
  ring

end QOU.QBeta.AxialBlockEigenweight
