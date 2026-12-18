import Mathlib.Tactic

/-!
# Residual-symmetry mixing patterns in `S₄` (test T2)

The generation `S₄` (an uncounted choice of point stabiliser) acts on its 3-dimensional representation as the
rotation group of the cube. A charged-lepton residual group `G_e` (cyclic, three distinct
eigenvalues) and a neutrino residual group `G_ν` (a Klein four-group with three distinct
characters) fix the moduli `|U_ij|²` of the lepton mixing matrix.

Moduli are computed without complex conjugation. For the eigenprojector `P` of the `G_e`
generator and a real common eigenvector `v` of `G_ν`, `|⟨u, v⟩|² = vᵀ P v / vᵀ v`. Here the
projector is kept division-free (`PT = 3 P`, `PF = 4 P`), the group elements are written as
coordinate maps on `Fin 3 → R`, and every statement is over a commutative ring `R` containing
the needed root of unity (§7c base-ring rule). Nothing is evaluated at measured values.

Four tables appear: tri-bimaximal and democratic for `G_e = Z₃`, bimaximal and one-angle-zero
for `G_e = Z₄`. So residual symmetry alone does not select tri-bimaximal mixing
(`residual_tables_differ`); the choice of pair is an uncounted premise (register row F10).
Audit: `docs/audits/2026-12-13-flavour-texture-derivation-results.md` §T2.
-/

namespace QOU.StandardModel.FlavourResidualS4

variable {R : Type*} [CommRing R]

/-- Coordinate dot product on `R³`. -/
def dot3 (u v : Fin 3 → R) : R := u 0 * v 0 + u 1 * v 1 + u 2 * v 2

/-- Order-3 rotation of the cube about `(1,1,1)`: `(x, y, z) ↦ (z, x, y)`. -/
def T (v : Fin 3 → R) : Fin 3 → R := ![v 2, v 0, v 1]

/-- Order-4 rotation about the `z` axis: `(x, y, z) ↦ (-y, x, z)`. -/
def F (v : Fin 3 → R) : Fin 3 → R := ![-v 1, v 0, v 2]

/-- Half-turns generating the three Klein groups used below. -/
def Dx (v : Fin 3 → R) : Fin 3 → R := ![v 0, -v 1, -v 2]
def Dz (v : Fin 3 → R) : Fin 3 → R := ![-v 0, -v 1, v 2]
/-- Half-turn about `(1,1,0)`. -/
def Rz (v : Fin 3 → R) : Fin 3 → R := ![v 1, v 0, -v 2]
/-- Half-turn about `(0,1,1)`. -/
def Rx (v : Fin 3 → R) : Fin 3 → R := ![-v 0, v 2, v 1]

/-- Three times the eigenprojector of `T` for the eigenvalue `ω`: `1 + ω² T + ω T²`. -/
def PT (ω : R) (v : Fin 3 → R) : Fin 3 → R := fun k => v k + ω ^ 2 * T v k + ω * T (T v) k

/-- Four times the eigenprojector of `F` for the eigenvalue `l`: `1 + l³ F + l² F² + l F³`. -/
def PF (l : R) (v : Fin 3 → R) : Fin 3 → R :=
  fun k => v k + l ^ 3 * F v k + l ^ 2 * F (F v) k + l * F (F (F v)) k

/-- Common eigenvectors of the normal Klein group `{1, Dx, Dy, Dz}`: the axes. -/
def kleinNormal : Fin 3 → Fin 3 → R := ![![1, 0, 0], ![0, 1, 0], ![0, 0, 1]]
/-- Common eigenvectors of `{1, Dz, Rz, Dz Rz}`. -/
def kleinZ : Fin 3 → Fin 3 → R := ![![0, 0, 1], ![1, 1, 0], ![1, -1, 0]]
/-- Common eigenvectors of `{1, Dx, Rx, Dx Rx}`. -/
def kleinX : Fin 3 → Fin 3 → R := ![![1, 0, 0], ![0, 1, 1], ![0, 1, -1]]

theorem T_cube (v : Fin 3 → R) : T (T (T v)) = v := by
  ext k; fin_cases k <;> rfl

theorem F_four (v : Fin 3 → R) : F (F (F (F v))) = v := by
  ext k; fin_cases k <;> simp [F]

theorem Dz_Rz_comm (v : Fin 3 → R) : Dz (Rz v) = Rz (Dz v) := by
  ext k; fin_cases k <;> simp [Dz, Rz]

theorem Dx_Rx_comm (v : Fin 3 → R) : Dx (Rx v) = Rx (Dx v) := by
  ext k; fin_cases k <;> simp [Dx, Rx]

/-- `T` acts on the range of `PT ω` by `ω` when `ω³ = 1`. -/
theorem T_PT (ω : R) (h3 : ω ^ 3 = 1) (v : Fin 3 → R) : T (PT ω v) = fun k => ω * PT ω v k := by
  ext k; fin_cases k <;> simp [T, PT] <;> ring_nf <;> simp only [h3] <;> ring

/-- `F` acts on the range of `PF l` by `l` when `l⁴ = 1`. -/
theorem F_PF (l : R) (h4 : l ^ 4 = 1) (v : Fin 3 → R) : F (PF l v) = fun k => l * PF l v k := by
  ext k; fin_cases k <;> simp [F, PF] <;> ring_nf <;> simp only [h4] <;> ring

/-- The `kleinZ` vectors carry three distinct sign characters under `(Dz, Rz)`. -/
theorem kleinZ_eigen :
    Dz (kleinZ 0 : Fin 3 → R) = kleinZ 0 ∧ Rz (kleinZ 0 : Fin 3 → R) = -kleinZ 0 ∧
    Dz (kleinZ 1 : Fin 3 → R) = -kleinZ 1 ∧ Rz (kleinZ 1 : Fin 3 → R) = kleinZ 1 ∧
    Dz (kleinZ 2 : Fin 3 → R) = -kleinZ 2 ∧ Rz (kleinZ 2 : Fin 3 → R) = -kleinZ 2 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> ext k <;> fin_cases k <;> simp [Dz, Rz, kleinZ]

/-- The `kleinX` vectors carry three distinct sign characters under `(Dx, Rx)`. -/
theorem kleinX_eigen :
    Dx (kleinX 0 : Fin 3 → R) = kleinX 0 ∧ Rx (kleinX 0 : Fin 3 → R) = -kleinX 0 ∧
    Dx (kleinX 1 : Fin 3 → R) = -kleinX 1 ∧ Rx (kleinX 1 : Fin 3 → R) = kleinX 1 ∧
    Dx (kleinX 2 : Fin 3 → R) = -kleinX 2 ∧ Rx (kleinX 2 : Fin 3 → R) = -kleinX 2 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> ext k <;> fin_cases k <;> simp [Dx, Rx, kleinX]

/-- `18 |U_ij|²` for tri-bimaximal mixing, rows `|U|² = (1/3, 2/3, 0), (1/3, 1/6, 1/2), …`. -/
def tbm18 : Fin 3 → Fin 3 → ℤ := ![![6, 12, 0], ![6, 3, 9], ![6, 3, 9]]
/-- `18 |U_ij|²` for democratic mixing (every entry `1/3`). -/
def dem18 : Fin 3 → Fin 3 → ℤ := ![![6, 6, 6], ![6, 6, 6], ![6, 6, 6]]
/-- `16 |U_ij|²` for bimaximal mixing, rows `(0, 1/2, 1/2), (1/2, 1/4, 1/4), …`. -/
def bm16 : Fin 3 → Fin 3 → ℤ := ![![0, 8, 8], ![8, 4, 4], ![8, 4, 4]]
/-- `16 |U_ij|²` for the one-angle-zero table, rows `(0, 0, 1), (1/2, 1/2, 0), …`. -/
def oz16 : Fin 3 → Fin 3 → ℤ := ![![0, 0, 16], ![8, 8, 0], ![8, 8, 0]]

/-- The charged-lepton eigenvalues `1, ω, ω²` of `T`. -/
def rootsT (ω : R) : Fin 3 → R := ![1, ω, ω ^ 2]
/-- The charged-lepton eigenvalues `1, ι, -ι` of `F`. -/
def rootsF (ι : R) : Fin 3 → R := ![1, ι, -ι]

/-- **Tri-bimaximal.** `G_e = ⟨T⟩`, `G_ν = {1, Dz, Rz, Dz Rz}`:
`6 · vᵀ(3P)v = 18 |U_ij|² · vᵀv`. -/
theorem table_tbm (ω : R) (hω : ω ^ 2 + ω + 1 = 0) (i j : Fin 3) :
    6 * dot3 (kleinZ j) (PT (rootsT ω i) (kleinZ j)) = (tbm18 i j : R) * dot3 (kleinZ j) (kleinZ j) := by
  have h3 : ω ^ 3 = 1 := by linear_combination (ω - 1) * hω
  have h4 : ω ^ 4 = ω := by linear_combination ω * h3
  have h2 : ω ^ 2 = -1 - ω := by linear_combination hω
  fin_cases i <;> fin_cases j <;> simp [dot3, PT, T, kleinZ, tbm18, rootsT] <;> ring_nf <;>
    simp only [h4, h3, h2] <;> ring

/-- **Democratic.** `G_e = ⟨T⟩`, `G_ν` the normal Klein group: every entry is `1/3`. -/
theorem table_democratic (ω : R) (hω : ω ^ 2 + ω + 1 = 0) (i j : Fin 3) :
    6 * dot3 (kleinNormal j) (PT (rootsT ω i) (kleinNormal j))
      = (dem18 i j : R) * dot3 (kleinNormal j) (kleinNormal j) := by
  have h3 : ω ^ 3 = 1 := by linear_combination (ω - 1) * hω
  have h4 : ω ^ 4 = ω := by linear_combination ω * h3
  have h2 : ω ^ 2 = -1 - ω := by linear_combination hω
  fin_cases i <;> fin_cases j <;> simp [dot3, PT, T, kleinNormal, dem18, rootsT] <;> ring_nf <;>
    simp only [h4, h3, h2] <;> ring

/-- **Bimaximal.** `G_e = ⟨F⟩` (`ι² = -1`), `G_ν = {1, Dx, Rx, Dx Rx}`:
`4 · vᵀ(4P)v = 16 |U_ij|² · vᵀv`. -/
theorem table_bimaximal (ι : R) (hι : ι ^ 2 = -1) (i j : Fin 3) :
    4 * dot3 (kleinX j) (PF (rootsF ι i) (kleinX j)) = (bm16 i j : R) * dot3 (kleinX j) (kleinX j) := by
  have h3 : ι ^ 3 = -ι := by linear_combination ι * hι
  have h4 : ι ^ 4 = 1 := by linear_combination (ι ^ 2 - 1) * hι
  fin_cases i <;> fin_cases j <;> simp [dot3, PF, F, kleinX, bm16, rootsF] <;> ring_nf <;>
    simp only [h4, h3, hι] <;> ring

/-- **One angle zero.** `G_e = ⟨F⟩`, `G_ν` the normal Klein group. -/
theorem table_one_zero (ι : R) (hι : ι ^ 2 = -1) (i j : Fin 3) :
    4 * dot3 (kleinNormal j) (PF (rootsF ι i) (kleinNormal j))
      = (oz16 i j : R) * dot3 (kleinNormal j) (kleinNormal j) := by
  have h3 : ι ^ 3 = -ι := by linear_combination ι * hι
  have h4 : ι ^ 4 = 1 := by linear_combination (ι ^ 2 - 1) * hι
  fin_cases i <;> fin_cases j <;> simp [dot3, PF, F, kleinNormal, oz16, rootsF] <;> ring_nf <;>
    simp only [h4, h3, hι] <;> ring

/-- **Residual symmetry does not single out tri-bimaximal mixing.** The two `Z₃` tables
differ (`2/3` against `1/3` in the first row), and the two `Z₄` tables differ as well. The
reactor entries of the four tables are `0`, `1/3`, `1/2` and `1`, never small and nonzero, so
`θ₁₃` needs a further input (the reactor generator, register row F10). -/
theorem residual_tables_differ : tbm18 ≠ dem18 ∧ bm16 ≠ oz16 := by
  refine ⟨fun h => ?_, fun h => ?_⟩
  · have := congrFun (congrFun h 0) 1; simp [tbm18, dem18] at this
  · have := congrFun (congrFun h 0) 1; simp [bm16, oz16] at this

end QOU.StandardModel.FlavourResidualS4
