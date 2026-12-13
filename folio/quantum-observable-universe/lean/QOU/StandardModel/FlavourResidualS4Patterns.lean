import Mathlib.Tactic

/-!
# Residual-symmetry mixing patterns in `S₄` (test T2)

The generation `S₄` (named choice N55) acts on its 3-dimensional representation as the
rotation group of the cube. A charged-lepton residual group `G_e` (cyclic, three distinct
eigenvalues) and a neutrino residual group `G_ν` (a Klein four-group with three distinct
characters) fix the moduli `|U_ij|²` of the lepton mixing matrix.

Moduli are computed without complex conjugation: for a rank-one eigenprojector `P` of the
`G_e` generator and a real common eigenvector `v` of `G_ν`, `|⟨u, v⟩|² = vᵀ P v / vᵀ v`.
Everything is stated over a field `K` of characteristic zero containing the needed root of
unity (§7c base-ring rule); nothing is evaluated at measured values.

Four tables appear: tri-bimaximal and democratic for `G_e = Z₃`, bimaximal and one-angle-zero
for `G_e = Z₄`. So residual symmetry alone does not select tri-bimaximal mixing
(`residual_patterns_not_unique`), which is why the choice of residual pair is the named
choice N56. Audit: `docs/audits/2026-12-13-flavour-texture-derivation-results.md` §T2.
References: Lam; de Adelhart Toorop, Feruglio, Hagedorn; `harrison2002`.
-/

open Matrix

namespace QOU.StandardModel.FlavourResidualS4

variable {K : Type*} [Field K]

/-- Order-3 rotation of the cube about `(1,1,1)`: cyclic permutation of the axes. -/
def T : Matrix (Fin 3) (Fin 3) K := !![0, 0, 1; 1, 0, 0; 0, 1, 0]

/-- Order-4 rotation of the cube about the `z` axis. -/
def F : Matrix (Fin 3) (Fin 3) K := !![0, -1, 0; 1, 0, 0; 0, 0, 1]

/-- Half-turns about the coordinate axes (the normal Klein four-group of `S₄`). -/
def Dx : Matrix (Fin 3) (Fin 3) K := !![1, 0, 0; 0, -1, 0; 0, 0, -1]
def Dz : Matrix (Fin 3) (Fin 3) K := !![-1, 0, 0; 0, -1, 0; 0, 0, 1]

/-- Half-turn about `(1,1,0)`. -/
def Rz : Matrix (Fin 3) (Fin 3) K := !![0, 1, 0; 1, 0, 0; 0, 0, -1]

/-- Half-turn about `(0,1,1)`. -/
def Rx : Matrix (Fin 3) (Fin 3) K := !![-1, 0, 0; 0, 0, 1; 0, 1, 0]

/-- Eigenprojector of `T` for an eigenvalue `ω` with `ω ^ 3 = 1`: `(1 + ω² T + ω T²)/3`. -/
noncomputable def projT (ω : K) : Matrix (Fin 3) (Fin 3) K :=
  (3 : K)⁻¹ • (1 + ω ^ 2 • T + ω • (T * T))

/-- Eigenprojector of `F` for an eigenvalue `l` with `l ^ 4 = 1`:
`(1 + l³ F + l² F² + l F³)/4`. -/
noncomputable def projF (l : K) : Matrix (Fin 3) (Fin 3) K :=
  (4 : K)⁻¹ • (1 + l ^ 3 • F + l ^ 2 • (F * F) + l • (F * F * F))

/-- Squared modulus `|⟨u, v⟩|²` of a unit eigenvector `u` (rank-one projector `P`) against a
real vector `v`, written without conjugation as `vᵀ P v / vᵀ v`. -/
noncomputable def modulus (P : Matrix (Fin 3) (Fin 3) K) (v : Fin 3 → K) : K :=
  (v ⬝ᵥ (P *ᵥ v)) / (v ⬝ᵥ v)

/-- The table `|U_ij|²` for charged-lepton projectors `P i` and neutrino vectors `v j`. -/
noncomputable def table (P : Fin 3 → Matrix (Fin 3) (Fin 3) K) (v : Fin 3 → Fin 3 → K) :
    Matrix (Fin 3) (Fin 3) K :=
  fun i j => modulus (P i) (v j)

/-- Common eigenvectors of the normal Klein group `{1, Dx, Dy, Dz}`: the axes. -/
def kleinNormal : Fin 3 → Fin 3 → K := ![![1, 0, 0], ![0, 1, 0], ![0, 0, 1]]

/-- Common eigenvectors of the Klein group `{1, Dz, Rz, Dz Rz}`. -/
def kleinZ : Fin 3 → Fin 3 → K := ![![0, 0, 1], ![1, 1, 0], ![1, -1, 0]]

/-- Common eigenvectors of the Klein group `{1, Dx, Rx, Dx Rx}`. -/
def kleinX : Fin 3 → Fin 3 → K := ![![1, 0, 0], ![0, 1, 1], ![0, 1, -1]]

section Checks

theorem T_cube : (T : Matrix (Fin 3) (Fin 3) K) * T * T = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [T, Matrix.mul_apply, Fin.sum_univ_three]

theorem F_four : (F : Matrix (Fin 3) (Fin 3) K) * F * F * F = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [F, Matrix.mul_apply, Fin.sum_univ_three]

/-- The two Klein generators commute, so each Klein group is a group of order four. -/
theorem Dz_Rz_comm : (Dz : Matrix (Fin 3) (Fin 3) K) * Rz = Rz * Dz := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [Dz, Rz, Matrix.mul_apply, Fin.sum_univ_three]

theorem Dx_Rx_comm : (Dx : Matrix (Fin 3) (Fin 3) K) * Rx = Rx * Dx := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [Dx, Rx, Matrix.mul_apply, Fin.sum_univ_three]

/-- The `kleinZ` vectors are common eigenvectors with sign pairs `(+,-)`, `(-,+)`, `(-,-)`
under `(Dz, Rz)`: three distinct characters. -/
theorem kleinZ_eigen :
    (Dz : Matrix (Fin 3) (Fin 3) K) *ᵥ kleinZ 0 = kleinZ 0 ∧ (Rz : Matrix (Fin 3) (Fin 3) K) *ᵥ kleinZ 0 = -(kleinZ 0 : Fin 3 → K) ∧
    (Dz : Matrix (Fin 3) (Fin 3) K) *ᵥ kleinZ 1 = -(kleinZ 1 : Fin 3 → K) ∧ (Rz : Matrix (Fin 3) (Fin 3) K) *ᵥ kleinZ 1 = kleinZ 1 ∧
    (Dz : Matrix (Fin 3) (Fin 3) K) *ᵥ kleinZ 2 = -(kleinZ 2 : Fin 3 → K) ∧ (Rz : Matrix (Fin 3) (Fin 3) K) *ᵥ kleinZ 2 = -(kleinZ 2 : Fin 3 → K) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> ext i <;> fin_cases i <;>
    simp [Dz, Rz, kleinZ, Matrix.mulVec, dotProduct, Fin.sum_univ_three]

/-- The `kleinX` vectors are common eigenvectors of `(Dx, Rx)` with three distinct characters. -/
theorem kleinX_eigen :
    (Dx : Matrix (Fin 3) (Fin 3) K) *ᵥ kleinX 0 = kleinX 0 ∧ (Rx : Matrix (Fin 3) (Fin 3) K) *ᵥ kleinX 0 = -(kleinX 0 : Fin 3 → K) ∧
    (Dx : Matrix (Fin 3) (Fin 3) K) *ᵥ kleinX 1 = -(kleinX 1 : Fin 3 → K) ∧ (Rx : Matrix (Fin 3) (Fin 3) K) *ᵥ kleinX 1 = kleinX 1 ∧
    (Dx : Matrix (Fin 3) (Fin 3) K) *ᵥ kleinX 2 = -(kleinX 2 : Fin 3 → K) ∧ (Rx : Matrix (Fin 3) (Fin 3) K) *ᵥ kleinX 2 = -(kleinX 2 : Fin 3 → K) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> ext i <;> fin_cases i <;>
    simp [Dx, Rx, kleinX, Matrix.mulVec, dotProduct, Fin.sum_univ_three]

end Checks

/-- Reduce an entry to a polynomial identity in the root `r`, then use the supplied power
relations. -/
macro "reduce_root" : tactic => `(tactic|
  (simp [modulus, table, projT, projF, T, F, kleinNormal, kleinZ, kleinX, Matrix.mulVec,
      dotProduct, Fin.sum_univ_three, Matrix.mul_apply, Matrix.add_apply, Matrix.smul_apply,
      Matrix.one_apply]
   try ring_nf
   try simp only [*]
   try ring_nf))

/-- `T` acts on `projT ω` by `ω`: it is the eigenprojector. -/
theorem T_mul_projT [CharZero K] (ω : K) (h3 : ω ^ 3 = 1) : T * projT ω = ω • projT ω := by
  have h4 : ω ^ 4 = ω := by rw [pow_succ, h3, one_mul]
  ext i j; fin_cases i <;> fin_cases j <;> reduce_root

/-- `F` acts on `projF l` by `l`. -/
theorem F_mul_projF [CharZero K] (l : K) (h4 : l ^ 4 = 1) : F * projF l = l • projF l := by
  ext i j; fin_cases i <;> fin_cases j <;> reduce_root

variable [CharZero K]

/-- **Tri-bimaximal.** `G_e = ⟨T⟩`, `G_ν = {1, Dz, Rz, Dz Rz}`. -/
theorem table_tbm (ω : K) (hω : ω ^ 2 + ω + 1 = 0) :
    table ![projT 1, projT ω, projT (ω ^ 2)] kleinZ
      = !![1/3, 2/3, 0; 1/3, 1/6, 1/2; 1/3, 1/6, 1/2] := by
  have h2 : ω ^ 2 = -1 - ω := by linear_combination hω
  have h3 : ω ^ 3 = 1 := by linear_combination (ω - 1) * hω
  have h4 : ω ^ 4 = ω := by rw [pow_succ, h3, one_mul]
  ext i j; fin_cases i <;> fin_cases j <;> reduce_root

/-- **Democratic.** `G_e = ⟨T⟩`, `G_ν` the normal Klein group: every `|U_ij|² = 1/3`. -/
theorem table_democratic (ω : K) (hω : ω ^ 2 + ω + 1 = 0) :
    table ![projT 1, projT ω, projT (ω ^ 2)] kleinNormal
      = !![1/3, 1/3, 1/3; 1/3, 1/3, 1/3; 1/3, 1/3, 1/3] := by
  have h2 : ω ^ 2 = -1 - ω := by linear_combination hω
  have h3 : ω ^ 3 = 1 := by linear_combination (ω - 1) * hω
  have h4 : ω ^ 4 = ω := by rw [pow_succ, h3, one_mul]
  ext i j; fin_cases i <;> fin_cases j <;> reduce_root

/-- **Bimaximal.** `G_e = ⟨F⟩` (eigenvalues `1, ι, -ι`, `ι² = -1`), `G_ν = {1, Dx, Rx, Dx Rx}`. -/
theorem table_bimaximal (ι : K) (hι : ι ^ 2 = -1) :
    table ![projF 1, projF ι, projF (-ι)] kleinX
      = !![0, 1/2, 1/2; 1/2, 1/4, 1/4; 1/2, 1/4, 1/4] := by
  have h3 : ι ^ 3 = -ι := by rw [pow_succ, hι]; ring
  have h4 : ι ^ 4 = 1 := by rw [show (4 : ℕ) = 2 * 2 from rfl, pow_mul, hι]; ring
  ext i j; fin_cases i <;> fin_cases j <;> reduce_root

/-- **One angle zero.** `G_e = ⟨F⟩`, `G_ν` the normal Klein group. -/
theorem table_one_zero (ι : K) (hι : ι ^ 2 = -1) :
    table ![projF 1, projF ι, projF (-ι)] kleinNormal
      = !![0, 0, 1; 1/2, 1/2, 0; 1/2, 1/2, 0] := by
  have h3 : ι ^ 3 = -ι := by rw [pow_succ, hι]; ring
  have h4 : ι ^ 4 = 1 := by rw [show (4 : ℕ) = 2 * 2 from rfl, pow_mul, hι]; ring
  ext i j; fin_cases i <;> fin_cases j <;> reduce_root

/-- **Residual symmetry does not single out tri-bimaximal mixing.** The `Z₃ × Klein` pairs of
`S₄` already give two different moduli tables (tri-bimaximal and democratic), and the
`Z₄ × Klein` pairs two more. So the choice of residual pair is extra data (named choice N56),
and every one of these tables has a zero or a `1/3` in the reactor slot, never a small nonzero
`θ₁₃` (named choice N57). -/
theorem residual_patterns_not_unique (ω : K) (hω : ω ^ 2 + ω + 1 = 0) :
    table ![projT 1, projT ω, projT (ω ^ 2)] kleinZ
      ≠ table ![projT 1, projT ω, projT (ω ^ 2)] kleinNormal := by
  rw [table_tbm ω hω, table_democratic ω hω]
  intro h
  have := congrFun (congrFun h 0) 2
  simp at this

end QOU.StandardModel.FlavourResidualS4
