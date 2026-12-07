/-
# Where `1 + 3 g_A²` comes from: the spin sum of the β vertex

Bean `qou-g0jn` (β rate law). The neutron rate carries the nucleon factor `g_V² + 3 g_A²`
(`g_V = 1`). This file proves the algebra behind it.

The nucleon side of the vertex is `O_0 = g_V·σ_0` (Fermi) and `O_k = g_A·σ_k`, `k = 1,2,3`
(Gamow–Teller). The spin-summed squared amplitude is `Σ_{μν} L_{μν} tr(O_μ O_ν)`, where `L` is the
lepton tensor. The Pauli matrices are Hermitian, so `tr(O_μ† O_ν) = tr(O_μ O_ν)` and no complex
conjugation is needed.

* `pauli_trace` : `tr(σ_j σ_k) = 2·δ_jk` for `j, k ∈ {0,1,2,3}`.
* `spin_sum` : for any lepton tensor `L`,
  `Σ_{μν} L_{μν} tr(O_μ O_ν) = 2·(L₀₀ g_V² + g_A²(L₁₁ + L₂₂ + L₃₃))`.
  Off-diagonal entries of `L` drop out, so there is no `g_V g_A` interference term.
* `spin_sum_isotropic` : if `L` is `w` on the diagonal and `0` off it, the sum is
  `2w(g_V² + 3 g_A²)`.

## What is NOT proved here

The isotropic form of `L` is an input. After the lepton spin sum and the angular integral it holds
for the leading term (Jackson–Treiman–Wyld 1957). This file does not derive it, and does not derive
`g_A`. It derives only the counting: one Fermi channel and three Gamow–Teller channels, with no
interference between them.

Base ring (§7c): generic `[CommRing R]` with an element `ι` satisfying `ι·ι = -1`. No `ℝ`, no `sorry`.

-- Ref: [jackson1957] https://doi.org/10.1103/PhysRev.106.517
-/
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Data.Matrix.Mul
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

namespace QOU.Core.BetaSpinSum

open Matrix

variable {R : Type*} [CommRing R]

/-- The four spin matrices `σ_0 = 1, σ_x, σ_y, σ_z`, with `ι` standing for `i`. -/
def sigma (ι : R) : Fin 4 → Matrix (Fin 2) (Fin 2) R
  | 0 => !![1, 0; 0, 1]
  | 1 => !![0, 1; 1, 0]
  | 2 => !![0, -ι; ι, 0]
  | 3 => !![1, 0; 0, -1]

/-- **Trace orthogonality:** `tr(σ_j σ_k) = 2·δ_jk`. -/
theorem pauli_trace (ι : R) (hι : ι * ι = -1) (j k : Fin 4) :
    trace (sigma ι j * sigma ι k) = if j = k then 2 else 0 := by
  fin_cases j <;> fin_cases k <;>
    simp [sigma, trace, Fin.sum_univ_two] <;>
    first | ring1 | linear_combination hι | linear_combination (-1 : R) * hι | linear_combination (-2 : R) * hι

/-- The nucleon side of the vertex: Fermi `g_V σ_0`, Gamow–Teller `g_A σ_k`. -/
def vertex (ι gV gA : R) (μ : Fin 4) : Matrix (Fin 2) (Fin 2) R :=
  (if μ = 0 then gV else gA) • sigma ι μ

/-- **Spin sum:** only the diagonal of the lepton tensor survives; no Fermi–GT interference. -/
theorem spin_sum (ι : R) (hι : ι * ι = -1) (gV gA : R) (L : Fin 4 → Fin 4 → R) :
    ∑ μ, ∑ ν, L μ ν * trace (vertex ι gV gA μ * vertex ι gV gA ν)
      = 2 * (L 0 0 * gV ^ 2 + gA ^ 2 * (L 1 1 + L 2 2 + L 3 3)) := by
  have h : ∀ μ ν, trace (vertex ι gV gA μ * vertex ι gV gA ν)
      = (if μ = 0 then gV else gA) * (if ν = 0 then gV else gA) *
          (if μ = ν then 2 else 0) := by
    intro μ ν
    rw [vertex, vertex, smul_mul_smul_comm, trace_smul, pauli_trace ι hι, smul_eq_mul]
  simp only [h, Fin.sum_univ_four]
  simp
  ring

/-- **Isotropic lepton tensor:** the spin sum is `2w(g_V² + 3 g_A²)`. -/
theorem spin_sum_isotropic (ι : R) (hι : ι * ι = -1) (gV gA w : R) :
    ∑ μ, ∑ ν, (if μ = ν then w else 0) * trace (vertex ι gV gA μ * vertex ι gV gA ν)
      = 2 * w * (gV ^ 2 + 3 * gA ^ 2) := by
  rw [spin_sum ι hι]
  simp
  ring

end QOU.Core.BetaSpinSum

