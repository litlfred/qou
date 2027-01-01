import QOU.MassTheory.LeptonBundleNahm
import QOU.MassTheory.RaLDeterminant
import QOU.MassTheory.TwistKnotNahm
import QOU.MassTheory.WhiteheadBlochClass

/-!
# Classification of Nahm Quadratic Forms for `RᵃL` Bundles (`a ≥ 3`)

Bean `qou-35a8`. `LeptonBundleNahm` exhibits explicit symmetric integer Nahm matrices
`N = -B⁻¹A` for `RL` (`4₁`, `a = 1`), `R²L` (`a = 2`, in a rank-`3` polarization), and
`R⁴L` (`a = 4`, in the standard Floyd–Hatcher `(cusp₀, edge₂..a)` polarization `raA 4`,
`raB 4`). `NeumannZagierBloch`, `RaLSymplectic`, and `RaLDeterminant` establish that for
every `a ≥ 3`, `(raA a * (raB a)ᵀ).IsSymm` and `|(raB a).det| = 2(a - 2) ≠ 0`, while
noting from numerical probes (`lepton_bundle_nahm_probe.py`) that `N_a = -(raB a)⁻¹(raA a)`
is integral in this polarization only for `a ≤ 4`.

This file supplies the missing pre-Archimedean `[CommRing R]` theory, the missing `R³L`
(`a = 3`) datum and exact quartic number-field solution, and the symbolic proof for all
`a ≥ 3` that `N_a` is integral in the standard polarization if and only if `a ∈ {3, 4}`:

1. **`[CommRing R]` Cleared Nahm Form & Row-Basis Invariance**:
   - `clearedNahmForm A B := -B.adjugate * A` over any commutative ring `R`.
   - `det_smul_clearedNahmForm_isSymm`: `(A * Bᵀ).IsSymm → (B.det • clearedNahmForm A B).IsSymm`
     over every commutative ring `R` (no domain or non-vanishing hypothesis needed).
   - `clearedNahmForm_isSymm`: over `[CommRing R] [NoZeroDivisors R]`, when `B.det ≠ 0` and
     `(A * Bᵀ).IsSymm`, `clearedNahmForm A B` is symmetric.
   - `det_smul_eq_clearedNahmForm` and `det_dvd_clearedNahmForm_of_rect`: if `A + B * N = 0`,
     then `B.det • N = clearedNahmForm A B`, so `B.det` divides every entry of
     `clearedNahmForm A B`.
   - `symm_of_rowChange` and `rect_iff_of_rowUnits`: left row-basis change `(P * A, P * B)`
     by `P ∈ GL_n(R)` preserves `(A * Bᵀ).IsSymm` and preserves the Nahm relation
     `A + B * N = 0` identically.
2. **Symbolic Right-Border Columns of `-(raB a)⁻¹(raA a)` (`a ≥ 3`)**:
   - `raB_mulVec_vLast`: `(raB a) *ᵥ vLast a = (a - 2) • col_a(raA a)` where
     `vLast a = (0, 2, 4, …, 2(a - 1), -a)`.
   - `raB_mulVec_vPrev`: `(raB a) *ᵥ vPrev a = (a - 2) • col_{a-1}(raA a)` where
     `vPrev a = (2(a - 2), 2(a - 3), …, 0, -a, 2a - 2)`.
   Both vectors are also reused in `QOU.Archimedean.NZVolumeInteriorMax` to exclude flat
   boundary tetrahedra on the `RᵃL` angle polytope for every `a ≥ 3`.
3. **Explicit `R³L` (`a = 3`) Datum & Exact Quartic Solution (`disc = 697`)**:
   - `r3lNahm`: symmetric `4 × 4` integer Nahm matrix satisfying `raA 3 + raB 3 * r3lNahm = 0`.
   - `r3lSolution`: exact solution `(x(s), x(s), s, s)` over any characteristic-zero field
     at a root `s` of `s⁴ - 4s³ + 9s² - 9s + 4 = 0`, with `x(s) = 1/2 + 3/2 s - s² + 1/2 s³`,
     giving `r3lClass_mem_blochGroup : nahmClass (r3lSolution hs) ∈ BlochGroup F`.
4. **Exact Integrality Classification (`ra_nahm_integral_iff`)**:
   For every `a ≥ 3`,
     `∃ N : Matrix (Fin (a + 1)) (Fin (a + 1)) ℤ, raA a + raB a * N = 0  ↔  a = 3 ∨ a = 4`.

Pre-Archimedean only: no `ℝ`, `ℂ`, limit or regulator.

-- Ref: [dimofte-garoufalidis-2013] Dimofte, Garoufalidis, Geom. Topol. 17 (2013) 1253-1315.
-- Ref: [gueritaud2006] Guéritaud, Geom. Topol. 10 (2006) 1239-1284.
-- Ref: [neumann-zagier1985] Neumann, Zagier, Topology 24 (1985) 307-332.
-/

set_option autoImplicit false

namespace QOU.Archimedean.TetraplecticNahmQuadraticClassification

open Matrix QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.NahmBlochBridge
open QOU.Archimedean.LeptonBundleNahm QOU.Archimedean.NeumannZagierBloch
open QOU.Archimedean.RaLSymplectic QOU.Archimedean.RaLDeterminant

/-! ## 1. `[CommRing R]` Cleared Nahm Quadratic Form & `GL_n(R)` Row Invariance -/

section CommRingGeneral

variable {R : Type*} [CommRing R] {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- The cleared Nahm matrix `-adj(B) · A` over any commutative ring `R`. When `B` is
invertible over a fraction field, `N = -B⁻¹ A = (det B)⁻¹ · clearedNahmForm A B`. -/
def clearedNahmForm (A B : Matrix ι ι R) : Matrix ι ι R :=
  -B.adjugate * A

/-- Key algebraic identity: `det B • clearedNahmForm A B = -adj(B) · (A Bᵀ) · adj(B)ᵀ`
over every commutative ring `R`. -/
theorem det_smul_clearedNahmForm_eq (A B : Matrix ι ι R) :
    B.det • clearedNahmForm A B = -(B.adjugate * (A * Bᵀ) * (B.adjugate)ᵀ) := by
  have hBt : Bᵀ * (B.adjugate)ᵀ = B.det • (1 : Matrix ι ι R) := by
    rw [← transpose_mul, adjugate_mul, transpose_smul, transpose_one]
  calc B.det • clearedNahmForm A B
      = -(B.adjugate * (A * (B.det • (1 : Matrix ι ι R)))) := by
        simp [clearedNahmForm]
    _ = -(B.adjugate * (A * (Bᵀ * (B.adjugate)ᵀ))) := by rw [hBt]
    _ = -(B.adjugate * (A * Bᵀ) * (B.adjugate)ᵀ) := by simp only [Matrix.mul_assoc]

/-- Over **every** commutative ring `R`, if `A Bᵀ` is symmetric then
`det B • clearedNahmForm A B` is symmetric. -/
theorem det_smul_clearedNahmForm_isSymm {A B : Matrix ι ι R} (hS : (A * Bᵀ).IsSymm) :
    (B.det • clearedNahmForm A B).IsSymm := by
  rw [det_smul_clearedNahmForm_eq]
  unfold Matrix.IsSymm at hS ⊢
  rw [transpose_neg, transpose_mul, transpose_mul, transpose_transpose, hS]
  simp only [Matrix.mul_assoc]

/-- Over a commutative ring without zero divisors, if `A Bᵀ` is symmetric and `det B ≠ 0`,
then `clearedNahmForm A B = -adj(B) · A` is symmetric. -/
theorem clearedNahmForm_isSymm [NoZeroDivisors R] {A B : Matrix ι ι R}
    (hS : (A * Bᵀ).IsSymm) (hd : B.det ≠ 0) :
    (clearedNahmForm A B).IsSymm := by
  have h := det_smul_clearedNahmForm_isSymm hS
  unfold Matrix.IsSymm at h ⊢
  rw [transpose_smul] at h
  ext i j
  have hij := congrArg (fun M => M i j) h
  simp only [smul_apply (m := _), smul_eq_mul] at hij
  exact mul_left_cancel₀ hd hij

/-- If `A + B * N = 0` over `[CommRing R]`, then `det B • N = clearedNahmForm A B`. -/
theorem det_smul_eq_clearedNahmForm {A B N : Matrix ι ι R} (hN : A + B * N = 0) :
    B.det • N = clearedNahmForm A B := by
  have hmul : B.adjugate * (A + B * N) = 0 := by rw [hN, Matrix.mul_zero]
  rw [Matrix.mul_add, ← Matrix.mul_assoc, adjugate_mul, Matrix.smul_mul, Matrix.one_mul] at hmul
  unfold clearedNahmForm
  rw [neg_mul]
  exact eq_neg_of_add_eq_zero_right hmul

/-- Necessary divisibility condition for an `R`-valued Nahm matrix: if `A + B * N = 0`,
every entry of `clearedNahmForm A B` is divisible by `det B`. -/
theorem det_dvd_clearedNahmForm_of_rect {A B N : Matrix ι ι R} (hN : A + B * N = 0)
    (i j : ι) : B.det ∣ clearedNahmForm A B i j :=
  ⟨N i j, by
    have h := congrArg (fun M => M i j) (det_smul_eq_clearedNahmForm hN)
    simpa [smul_apply (m := _), smul_eq_mul] using h.symm⟩

omit [DecidableEq ι] in
/-- Left row-basis change `(P * A, P * B)` preserves the Neumann–Zagier symplectic
symmetry `(A * Bᵀ).IsSymm` over any commutative ring `R`. -/
theorem symm_of_rowChange {A B : Matrix ι ι R} (P : Matrix ι ι R) (hS : (A * Bᵀ).IsSymm) :
    ((P * A) * (P * B)ᵀ).IsSymm := by
  have heq : (P * A) * (P * B)ᵀ = P * (A * Bᵀ) * Pᵀ := by
    rw [transpose_mul]
    simp only [Matrix.mul_assoc]
  rw [heq]
  unfold Matrix.IsSymm at hS ⊢
  rw [transpose_mul, transpose_mul, transpose_transpose, hS]
  simp only [Matrix.mul_assoc]

/-- Left row-basis change by `P ∈ GL_n(R)` leaves the Nahm relation `A + B * N = 0`
strictly invariant. -/
theorem rect_iff_of_rowUnits {A B N : Matrix ι ι R} (P : (Matrix ι ι R)ˣ) :
    (P : Matrix ι ι R) * A + ((P : Matrix ι ι R) * B) * N = 0 ↔ A + B * N = 0 := by
  rw [Matrix.mul_assoc, ← Matrix.mul_add]
  constructor
  · intro h
    have h' := congrArg (fun M => (↑P⁻¹ : Matrix ι ι R) * M) h
    simpa [← Matrix.mul_assoc] using h'
  · intro h
    rw [h, Matrix.mul_zero]

end CommRingGeneral

/-! ## 2. Symbolic Right-Border Columns of `-(raB a)⁻¹(raA a)` for All `a ≥ 3` -/

/-- Integer vector `vLast a = (0, 2, 4, …, 2(a - 1), -a)` representing `(a - 2)` times
column `a` of `-B_a⁻¹ A_a`. -/
def vLastFn (a : ℕ) (j : ℤ) : ℤ :=
  if j = (a : ℤ) then -(a : ℤ) else 2 * j

def vLast (a : ℕ) : Fin (a + 1) → ℤ := fun j => vLastFn a (j : ℕ)

/-- Integer vector `vPrev a = (2(a - 2), 2(a - 3), …, 0, -a, 2a - 2)` representing `(a - 2)`
times column `a - 1` of `-B_a⁻¹ A_a`. -/
def vPrevFn (a : ℕ) (j : ℤ) : ℤ :=
  if j = (a : ℤ) then 2 * (a : ℤ) - 2
  else if j = (a : ℤ) - 1 then -(a : ℤ)
  else 2 * ((a : ℤ) - 2 - j)

def vPrev (a : ℕ) : Fin (a + 1) → ℤ := fun j => vPrevFn a (j : ℕ)

theorem evB_vLast {a : ℕ} (h3 : 3 ≤ a) {k : ℕ} (hk : k ≤ a) :
    evB a k (vLastFn a) = ((a : ℤ) - 2) * rowA a k (a : ℤ) := by
  unfold evB vLastFn rowA
  split_ifs <;> iz_tac

theorem evB_vPrev {a : ℕ} (h3 : 3 ≤ a) {k : ℕ} (hk : k ≤ a) :
    evB a k (vPrevFn a) = ((a : ℤ) - 2) * rowA a k ((a : ℤ) - 1) := by
  unfold evB vPrevFn rowA
  split_ifs <;> iz_tac

/-- Exact symbolic column `a` identity:
`(raB a) *ᵥ vLast a = (a - 2) • col_a(raA a)` for every `a ≥ 3`. -/
theorem raB_mulVec_vLast {a : ℕ} (h3 : 3 ≤ a) :
    (raB a).mulVec (vLast a) =
      ((a : ℤ) - 2) • (fun k => raA a k ⟨a, Nat.lt_succ_self a⟩) := by
  have h2 : 2 ≤ a := by omega
  ext k
  have hk : (k : ℕ) ≤ a := Nat.lt_succ_iff.1 k.isLt
  simp only [mulVec, dotProduct, raB_apply h2, vLast, Pi.smul_apply, smul_eq_mul, raA_apply h2]
  rw [sum_rowB_mul h2 hk (vLastFn a), evB_vLast h3 hk]

/-- Exact symbolic column `a - 1` identity:
`(raB a) *ᵥ vPrev a = (a - 2) • col_{a-1}(raA a)` for every `a ≥ 3`. -/
theorem raB_mulVec_vPrev {a : ℕ} (h3 : 3 ≤ a) :
    (raB a).mulVec (vPrev a) =
      ((a : ℤ) - 2) • (fun k => raA a k ⟨a - 1, by omega⟩) := by
  have h2 : 2 ≤ a := by omega
  ext k
  have hk : (k : ℕ) ≤ a := Nat.lt_succ_iff.1 k.isLt
  simp only [mulVec, dotProduct, raB_apply h2, vPrev, Pi.smul_apply, smul_eq_mul, raA_apply h2]
  rw [sum_rowB_mul h2 hk (vPrevFn a), evB_vPrev h3 hk]
  have ha1 : (((a - 1 : ℕ) : ℤ)) = (a : ℤ) - 1 := by omega
  simp [ha1]

/-- Injectivity of `mulVec M` over `ℤ` whenever `M.det ≠ 0`. -/
theorem mulVec_injective_of_det_ne_zero {n : Type*} [Fintype n] [DecidableEq n]
    {M : Matrix n n ℤ} (hd : M.det ≠ 0) : Function.Injective M.mulVec := by
  intro u v huv
  have h : M.adjugate.mulVec (M.mulVec u) = M.adjugate.mulVec (M.mulVec v) :=
    congrArg M.adjugate.mulVec huv
  rw [mulVec_mulVec, mulVec_mulVec, adjugate_mul, smul_mulVec, one_mulVec, smul_mulVec,
    one_mulVec] at h
  ext j
  have hj := congrArg (fun w => w j) h
  simp only [Pi.smul_apply, smul_eq_mul] at hj
  exact mul_left_cancel₀ hd hj

/-! ## 3. Explicit `R³L` (`a = 3`) Nahm Datum & Exact Quartic Number-Field Solution -/

/-- The symmetric `4 × 4` integer Nahm datum of the `R³L` (`a = 3`, trace `5`) bundle in
the standard Floyd–Hatcher polarization `(raA 3, raB 3)`. -/
def r3lNahm : Matrix (Fin 4) (Fin 4) ℤ :=
  !![-1, -2, -2,  0;
     -2, -1,  0, -2;
     -2,  0,  3, -4;
      0, -2, -4,  3]

theorem r3l_rect_identity : raA 3 + raB 3 * r3lNahm = 0 := by decide

theorem r3lNahm_isSymm : r3lNahm.IsSymm := by decide

/-- At `a = 4`, `(raA 4, raB 4)` is a row-permuted polarization of `(muRectA, muRectB)`
(putting the cusp row at index `0` instead of index `4`), so the same symmetric `5 × 5`
integer Nahm datum `muNahm` solves `raA 4 + raB 4 * muNahm = 0`. -/
theorem ra4_rect_identity : raA 4 + raB 4 * muNahm = 0 := by decide

section R3LQuarticRing

variable {F : Type*} [CommRing F] [Nontrivial F] [DecidableEq F] [Invertible (2 : F)]

omit [Nontrivial F] [DecidableEq F] in
private theorem r3l_two_mul_invOf2 : (2 : F) * ⅟(2 : F) = 1 := mul_invOf_self 2
omit [Nontrivial F] [DecidableEq F] in
private theorem r3l_four_mul_invOf2_sq : (4 : F) * (⅟(2 : F)) ^ 2 = 1 := by
  rw [show (4 : F) * (⅟(2 : F)) ^ 2 = ((2 : F) * ⅟(2 : F)) ^ 2 by ring,
    r3l_two_mul_invOf2, one_pow]

/-- The companion shape `x(s) = 1/2 + 3/2 s - s² + 1/2 s³` of the `R³L` bundle over any
commutative ring with `2` invertible containing a root of `s⁴ - 4s³ + 9s² - 9s + 4 = 0`. -/
noncomputable def r3lX (s : F) : F :=
  ⅟(2 : F) + 3 * ⅟(2 : F) * s - s ^ 2 + ⅟(2 : F) * s ^ 3

omit [DecidableEq F] in
theorem r3lX_mul_inv {s : F} (hs : s ^ 4 - 4 * s ^ 3 + 9 * s ^ 2 - 9 * s + 4 = 0) :
    r3lX s * (2 - 2 * s + s ^ 2) = 1 := by
  apply (isUnit_of_invertible (2 : F)).mul_left_cancel
  have e2 := r3l_two_mul_invOf2 (F := F)
  have hX : (2 : F) * r3lX s = 1 + 3 * s - 2 * s ^ 2 + s ^ 3 := by
    unfold r3lX; linear_combination (1 + 3 * s + s ^ 3) * e2
  calc (2 : F) * (r3lX s * (2 - 2 * s + s ^ 2)) = (2 * r3lX s) * (2 - 2 * s + s ^ 2) := by ring
    _ = (1 + 3 * s - 2 * s ^ 2 + s ^ 3) * (2 - 2 * s + s ^ 2) := by rw [hX]
    _ = 2 := by linear_combination s * hs
    _ = (2 : F) * 1 := by ring

omit [DecidableEq F] in
theorem r3lS_mul_inv {s : F} (hs : s ^ 4 - 4 * s ^ 3 + 9 * s ^ 2 - 9 * s + 4 = 0) :
    s * (9 * (⅟(2 : F)) ^ 2 - 9 * (⅟(2 : F)) ^ 2 * s + s ^ 2 - (⅟(2 : F)) ^ 2 * s ^ 3) = 1 := by
  apply ((isUnit_of_invertible (2 : F)).pow 2).mul_left_cancel
  have e4 := r3l_four_mul_invOf2_sq (F := F)
  have hSi : (4 : F) * (9 * (⅟(2 : F)) ^ 2 - 9 * (⅟(2 : F)) ^ 2 * s + s ^ 2 - (⅟(2 : F)) ^ 2 * s ^ 3)
      = 9 - 9 * s + 4 * s ^ 2 - s ^ 3 := by
    linear_combination (9 - 9 * s - s ^ 3) * e4
  calc (2 : F) ^ 2 * (s * (9 * (⅟(2 : F)) ^ 2 - 9 * (⅟(2 : F)) ^ 2 * s + s ^ 2 - (⅟(2 : F)) ^ 2 * s ^ 3))
      = s * (4 * (9 * (⅟(2 : F)) ^ 2 - 9 * (⅟(2 : F)) ^ 2 * s + s ^ 2 - (⅟(2 : F)) ^ 2 * s ^ 3)) := by ring
    _ = s * (9 - 9 * s + 4 * s ^ 2 - s ^ 3) := by rw [hSi]
    _ = 4 := by linear_combination -hs
    _ = (2 : F) ^ 2 * 1 := by ring

/-- Exact solution `(r3lX s, r3lX s, s, s)` of the `R³L` Nahm equations over any commutative ring
with `2` invertible containing a root `s` of `s⁴ - 4s³ + 9s² - 9s + 4 = 0`. -/
noncomputable def r3lSolution {s : F}
    (hs : s ^ 4 - 4 * s ^ 3 + 9 * s ^ 2 - 9 * s + 4 = 0) :
    NahmSolution F (Fin 4) r3lNahm where
  w := ![mkU (r3lX s) (2 - 2 * s + s ^ 2) (r3lX_mul_inv hs),
         mkU (r3lX s) (2 - 2 * s + s ^ 2) (r3lX_mul_inv hs),
         mkU s (9 * (⅟(2 : F)) ^ 2 - 9 * (⅟(2 : F)) ^ 2 * s + s ^ 2 - (⅟(2 : F)) ^ 2 * s ^ 3)
           (r3lS_mul_inv hs),
         mkU s (9 * (⅟(2 : F)) ^ 2 - 9 * (⅟(2 : F)) ^ 2 * s + s ^ 2 - (⅟(2 : F)) ^ 2 * s ^ 3)
           (r3lS_mul_inv hs)]
  nahm i := by
    have e2 := r3l_two_mul_invOf2 (F := F)
    have e4 := r3l_four_mul_invOf2_sq (F := F)
    have hX : (2 : F) * r3lX s = 1 + 3 * s - 2 * s ^ 2 + s ^ 3 := by
      unfold r3lX; linear_combination (1 + 3 * s + s ^ 3) * e2
    have hSi : (4 : F) * (9 * (⅟(2 : F)) ^ 2 - 9 * (⅟(2 : F)) ^ 2 * s + s ^ 2 - (⅟(2 : F)) ^ 2 * s ^ 3)
        = 9 - 9 * s + 4 * s ^ 2 - s ^ 3 := by
      linear_combination (9 - 9 * s - s ^ 3) * e4
    have hXi_neg : ∀ n : ℕ, (((mkU (r3lX s) (2 - 2 * s + s ^ 2) (r3lX_mul_inv hs)) ^ (-(n : ℤ)) : Fˣ) : F) =
        (2 - 2 * s + s ^ 2) ^ n := fun n => mkU_zpow_neg _ _ _ n
    have hSi_neg : ∀ n : ℕ, (((mkU s (9 * (⅟(2 : F)) ^ 2 - 9 * (⅟(2 : F)) ^ 2 * s + s ^ 2 - (⅟(2 : F)) ^ 2 * s ^ 3)
        (r3lS_mul_inv hs)) ^ (-(n : ℤ)) : Fˣ) : F) =
        (9 * (⅟(2 : F)) ^ 2 - 9 * (⅟(2 : F)) ^ 2 * s + s ^ 2 - (⅟(2 : F)) ^ 2 * s ^ 3) ^ n :=
      fun n => mkU_zpow_neg _ _ _ n
    fin_cases i
    · simp [Fin.prod_univ_four, r3lNahm, mkU_val, mkU_inv_val,
        show (-2 : ℤ) = -(2 : ℕ) from rfl, hXi_neg, hSi_neg]
      apply ((isUnit_of_invertible (2 : F)).pow 4).mul_left_cancel
      calc (2 : F) ^ 4 * (1 - r3lX s) = 8 * (2 - 2 * r3lX s) := by ring
        _ = 8 * (2 - (1 + 3 * s - 2 * s ^ 2 + s ^ 3)) := by rw [hX]
        _ = (2 - 2 * s + s ^ 2) * (2 - 2 * s + s ^ 2) ^ 2 * (9 - 9 * s + 4 * s ^ 2 - s ^ 3) ^ 2 := by
            linear_combination ((-1 : F) * s ^ 8 + 10 * s ^ 7 - 51 * s ^ 6 + 167 * s ^ 5
              - 376 * s ^ 4 + 594 * s ^ 3 - 644 * s ^ 2 + 444 * s - 160) * hs
        _ = (2 - 2 * s + s ^ 2) * (2 - 2 * s + s ^ 2) ^ 2 *
              (4 * (9 * (⅟(2 : F)) ^ 2 - 9 * (⅟(2 : F)) ^ 2 * s + s ^ 2 - (⅟(2 : F)) ^ 2 * s ^ 3)) ^ 2 := by
            rw [hSi]
        _ = _ := by ring
    · simp [Fin.prod_univ_four, r3lNahm, mkU_val, mkU_inv_val,
        show (-2 : ℤ) = -(2 : ℕ) from rfl, hXi_neg, hSi_neg]
      apply ((isUnit_of_invertible (2 : F)).pow 4).mul_left_cancel
      calc (2 : F) ^ 4 * (1 - r3lX s) = 8 * (2 - 2 * r3lX s) := by ring
        _ = 8 * (2 - (1 + 3 * s - 2 * s ^ 2 + s ^ 3)) := by rw [hX]
        _ = (2 - 2 * s + s ^ 2) ^ 2 * (2 - 2 * s + s ^ 2) * (9 - 9 * s + 4 * s ^ 2 - s ^ 3) ^ 2 := by
            linear_combination ((-1 : F) * s ^ 8 + 10 * s ^ 7 - 51 * s ^ 6 + 167 * s ^ 5
              - 376 * s ^ 4 + 594 * s ^ 3 - 644 * s ^ 2 + 444 * s - 160) * hs
        _ = (2 - 2 * s + s ^ 2) ^ 2 * (2 - 2 * s + s ^ 2) *
              (4 * (9 * (⅟(2 : F)) ^ 2 - 9 * (⅟(2 : F)) ^ 2 * s + s ^ 2 - (⅟(2 : F)) ^ 2 * s ^ 3)) ^ 2 := by
            rw [hSi]
        _ = _ := by ring
    · simp [Fin.prod_univ_four, r3lNahm, mkU_val, mkU_inv_val,
        show (-2 : ℤ) = -(2 : ℕ) from rfl, show (-4 : ℤ) = -(4 : ℕ) from rfl, hXi_neg, hSi_neg]
      have hss : s * (9 * (⅟(2 : F)) ^ 2 - 9 * (⅟(2 : F)) ^ 2 * s + s ^ 2 - (⅟(2 : F)) ^ 2 * s ^ 3) = 1 :=
        r3lS_mul_inv hs
      have hcancel : s ^ 3 * (9 * (⅟(2 : F)) ^ 2 - 9 * (⅟(2 : F)) ^ 2 * s + s ^ 2 - (⅟(2 : F)) ^ 2 * s ^ 3) ^ 4 =
          9 * (⅟(2 : F)) ^ 2 - 9 * (⅟(2 : F)) ^ 2 * s + s ^ 2 - (⅟(2 : F)) ^ 2 * s ^ 3 := by
        calc s ^ 3 * (9 * (⅟(2 : F)) ^ 2 - 9 * (⅟(2 : F)) ^ 2 * s + s ^ 2 - (⅟(2 : F)) ^ 2 * s ^ 3) ^ 4
            = (s * (9 * (⅟(2 : F)) ^ 2 - 9 * (⅟(2 : F)) ^ 2 * s + s ^ 2 - (⅟(2 : F)) ^ 2 * s ^ 3)) ^ 3 *
                (9 * (⅟(2 : F)) ^ 2 - 9 * (⅟(2 : F)) ^ 2 * s + s ^ 2 - (⅟(2 : F)) ^ 2 * s ^ 3) := by ring
          _ = _ := by rw [hss, one_pow, one_mul]
      rw [mul_assoc, hcancel]
      apply ((isUnit_of_invertible (2 : F)).pow 2).mul_left_cancel
      calc (2 : F) ^ 2 * (1 - s) = (2 - 2 * s + s ^ 2) ^ 2 * (9 - 9 * s + 4 * s ^ 2 - s ^ 3) := by
            linear_combination (s ^ 3 - 4 * s ^ 2 + 8 * s - 8) * hs
        _ = (2 - 2 * s + s ^ 2) ^ 2 *
              (4 * (9 * (⅟(2 : F)) ^ 2 - 9 * (⅟(2 : F)) ^ 2 * s + s ^ 2 - (⅟(2 : F)) ^ 2 * s ^ 3)) := by
            rw [hSi]
        _ = _ := by ring
    · simp [Fin.prod_univ_four, r3lNahm, mkU_val, mkU_inv_val,
        show (-2 : ℤ) = -(2 : ℕ) from rfl, show (-4 : ℤ) = -(4 : ℕ) from rfl, hXi_neg, hSi_neg]
      have hss : s * (9 * (⅟(2 : F)) ^ 2 - 9 * (⅟(2 : F)) ^ 2 * s + s ^ 2 - (⅟(2 : F)) ^ 2 * s ^ 3) = 1 :=
        r3lS_mul_inv hs
      have hcancel : (9 * (⅟(2 : F)) ^ 2 - 9 * (⅟(2 : F)) ^ 2 * s + s ^ 2 - (⅟(2 : F)) ^ 2 * s ^ 3) ^ 4 * s ^ 3 =
          9 * (⅟(2 : F)) ^ 2 - 9 * (⅟(2 : F)) ^ 2 * s + s ^ 2 - (⅟(2 : F)) ^ 2 * s ^ 3 := by
        calc (9 * (⅟(2 : F)) ^ 2 - 9 * (⅟(2 : F)) ^ 2 * s + s ^ 2 - (⅟(2 : F)) ^ 2 * s ^ 3) ^ 4 * s ^ 3
            = (s * (9 * (⅟(2 : F)) ^ 2 - 9 * (⅟(2 : F)) ^ 2 * s + s ^ 2 - (⅟(2 : F)) ^ 2 * s ^ 3)) ^ 3 *
                (9 * (⅟(2 : F)) ^ 2 - 9 * (⅟(2 : F)) ^ 2 * s + s ^ 2 - (⅟(2 : F)) ^ 2 * s ^ 3) := by ring
          _ = _ := by rw [hss, one_pow, one_mul]
      rw [mul_assoc, hcancel]
      apply ((isUnit_of_invertible (2 : F)).pow 2).mul_left_cancel
      calc (2 : F) ^ 2 * (1 - s) = (2 - 2 * s + s ^ 2) ^ 2 * (9 - 9 * s + 4 * s ^ 2 - s ^ 3) := by
            linear_combination (s ^ 3 - 4 * s ^ 2 + 8 * s - 8) * hs
        _ = (2 - 2 * s + s ^ 2) ^ 2 *
              (4 * (9 * (⅟(2 : F)) ^ 2 - 9 * (⅟(2 : F)) ^ 2 * s + s ^ 2 - (⅟(2 : F)) ^ 2 * s ^ 3)) := by
            rw [hSi]
        _ = _ := by ring

/-- **The `R³L` Nahm class lies in the Bloch group `B(F)`** over every commutative ring with `2`
invertible containing a root of `s⁴ - 4s³ + 9s² - 9s + 4 = 0`. -/
theorem r3lClass_mem_blochGroup {s : F}
    (hs : s ^ 4 - 4 * s ^ 3 + 9 * s ^ 2 - 9 * s + 4 = 0) :
    nahmClass (r3lSolution hs) ∈ BlochGroup F :=
  nahmClass_mem_blochGroup r3lNahm_isSymm _

end R3LQuarticRing

/-! ## 4. Exact Integrality Classification Across `RᵃL` (`a ≥ 3`) -/

/-- If an integer matrix `N` satisfies `raA a + raB a * N = 0` for `a ≥ 3`, then
`((a : ℤ) - 2)` divides `2`, forcing `a ≤ 4`. -/
theorem le_four_of_ra_nahm_integral {a : ℕ} (h3 : 3 ≤ a)
    {N : Matrix (Fin (a + 1)) (Fin (a + 1)) ℤ} (hN : raA a + raB a * N = 0) :
    a ≤ 4 := by
  let ia : Fin (a + 1) := ⟨a, Nat.lt_succ_self a⟩
  let i1 : Fin (a + 1) := ⟨1, by omega⟩
  have hcol : (raB a).mulVec (fun j => N j ia) = -(fun k => raA a k ia) := by
    ext k
    have hk := congrArg (fun M => M k ia) hN
    simp only [add_apply (A := _), mul_apply, zero_apply (m := _)] at hk
    simp only [mulVec, dotProduct, Pi.neg_apply]
    linarith
  have hmul : (raB a).mulVec (-(((a : ℤ) - 2) • (fun j => N j ia))) =
      (raB a).mulVec (vLast a) := by
    rw [mulVec_neg, mulVec_smul, hcol, raB_mulVec_vLast h3]
    ext k; simp [ia]
  have heq := mulVec_injective_of_det_ne_zero (raB_det_ne_zero h3) hmul
  have h1 := congrArg (fun w => w i1) heq
  simp only [Pi.neg_apply, Pi.smul_apply, smul_eq_mul, vLast, vLastFn, i1] at h1
  have h1ne : (1 : ℤ) ≠ (a : ℤ) := by omega
  simp only [Nat.cast_one, h1ne, if_false] at h1
  -- Now `-(((a : ℤ) - 2) * N i1 ia) = 2 * 1 = 2`, so `(a - 2) ∣ 2` with `a - 2 ≥ 1`.
  have hdvd : ((a : ℤ) - 2) ∣ (2 : ℤ) := ⟨-N i1 ia, by linarith⟩
  have hle : (a : ℤ) - 2 ≤ 2 := Int.le_of_dvd (by norm_num) hdvd
  omega

/-- **Exact Integrality Classification of the `RᵃL` Nahm Matrix (`a ≥ 3`).**
In the standard Floyd–Hatcher `(cusp₀, edge₂..a)` polarization, the rational Nahm quadratic
form `N_a = -(raB a)⁻¹(raA a)` has integer entries if and only if `a = 3` or `a = 4`.
Moreover, when it is integral (`a ∈ {3, 4}`), it is automatically symmetric (`r3lNahm` at
`a = 3`, `muNahm` at `a = 4`). -/
theorem ra_nahm_integral_iff {a : ℕ} (h3 : 3 ≤ a) :
    (∃ N : Matrix (Fin (a + 1)) (Fin (a + 1)) ℤ, raA a + raB a * N = 0) ↔
      a = 3 ∨ a = 4 := by
  constructor
  · rintro ⟨N, hN⟩
    have h4 := le_four_of_ra_nahm_integral h3 hN
    omega
  · rintro (rfl | rfl)
    · exact ⟨r3lNahm, r3l_rect_identity⟩
    · exact ⟨muNahm, ra4_rect_identity⟩

/-- Corollary at `a ≥ 5`: no integer Nahm matrix solves `raA a + raB a * N = 0` in the
standard polarization, whereas the cleared symmetric integer matrix
`clearedNahmForm (raA a) (raB a) = -(raB a).adjugate * raA a` is well-defined and symmetric
for **every** `a ≥ 3`. -/
theorem cleared_ra_isSymm_and_not_integral {a : ℕ} (h5 : 5 ≤ a) :
    (clearedNahmForm (raA a) (raB a)).IsSymm ∧
      ¬ ∃ N : Matrix (Fin (a + 1)) (Fin (a + 1)) ℤ, raA a + raB a * N = 0 := by
  have h3 : 3 ≤ a := by omega
  refine ⟨clearedNahmForm_isSymm (ra_isSymm_all h3) (raB_det_ne_zero h3), ?_⟩
  rw [ra_nahm_integral_iff h3]
  omega

end QOU.Archimedean.TetraplecticNahmQuadraticClassification
