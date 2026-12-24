/-
# Where `1 + 3 g_A²` comes from: the spin sum of the β vertex

Bean `qou-g0jn` (β rate law). The neutron rate carries the nucleon factor `g_V² + 3 g_A²`
(`g_V = 1`). This file proves the algebra behind it over any `[CommRing R]` with `ι·ι = -1`:

* `pauli_trace` : `tr(σ_j σ_k) = 2·δ_jk` for `j, k ∈ {0,1,2,3}`.
* `spin_sum` : for any lepton tensor `L`,
  `Σ_{μν} L_{μν} tr(O_μ O_ν) = 2·(L₀₀ g_V² + g_A²(L₁₁ + L₂₂ + L₃₃))`.
* `spin_sum_isotropic` : if `L` is `w` on the diagonal and `0` off it, the sum is
  `2w(g_V² + 3 g_A²)`.

-- Ref: [jackson1957] https://doi.org/10.1103/PhysRev.106.517
-/
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

namespace QOU.Core.BetaSpinSum

variable {R : Type*} [CommRing R]

/-- Rank-2 spin endomorphism carrier `(a, b; c, d)` over `R`. -/
@[ext]
structure SpinOp (R : Type*) where
  a : R
  b : R
  c : R
  d : R

instance : Mul (SpinOp R) where
  mul x y := ⟨x.a * y.a + x.b * y.c, x.a * y.b + x.b * y.d,
              x.c * y.a + x.d * y.c, x.c * y.b + x.d * y.d⟩

instance : SMul R (SpinOp R) where
  smul r x := ⟨r * x.a, r * x.b, r * x.c, r * x.d⟩

@[simp] theorem mul_a (x y : SpinOp R) : (x * y).a = x.a * y.a + x.b * y.c := rfl
@[simp] theorem mul_b (x y : SpinOp R) : (x * y).b = x.a * y.b + x.b * y.d := rfl
@[simp] theorem mul_c (x y : SpinOp R) : (x * y).c = x.c * y.a + x.d * y.c := rfl
@[simp] theorem mul_d (x y : SpinOp R) : (x * y).d = x.c * y.b + x.d * y.d := rfl

@[simp] theorem smul_a (r : R) (x : SpinOp R) : (r • x).a = r * x.a := rfl
@[simp] theorem smul_b (r : R) (x : SpinOp R) : (r • x).b = r * x.b := rfl
@[simp] theorem smul_c (r : R) (x : SpinOp R) : (r • x).c = r * x.c := rfl
@[simp] theorem smul_d (r : R) (x : SpinOp R) : (r • x).d = r * x.d := rfl

/-- Trace `a + d` of a rank-2 spin operator. -/
def spinTr (x : SpinOp R) : R := x.a + x.d

theorem smul_mul_smul_spinTr (r s : R) (x y : SpinOp R) :
    spinTr ((r • x) * (s • y)) = r * s * spinTr (x * y) := by
  simp [spinTr]
  ring

/-- The four spin operators `σ_0 = 1, σ_x, σ_y, σ_z`, with `ι` standing for `i`. -/
def sigma (ι : R) : Fin 4 → SpinOp R
  | 0 => ⟨1, 0, 0, 1⟩
  | 1 => ⟨0, 1, 1, 0⟩
  | 2 => ⟨0, -ι, ι, 0⟩
  | 3 => ⟨1, 0, 0, -1⟩

/-- **Trace orthogonality:** `tr(σ_j σ_k) = 2·δ_jk`. -/
theorem pauli_trace (ι : R) (hι : ι * ι = -1) (j k : Fin 4) :
    spinTr (sigma ι j * sigma ι k) = if j = k then 2 else 0 := by
  fin_cases j <;> fin_cases k <;>
    simp [sigma, spinTr] <;>
    first | ring1 | linear_combination hι | linear_combination (-1 : R) * hι | linear_combination (-2 : R) * hι

/-- The nucleon side of the vertex: Fermi `g_V σ_0`, Gamow–Teller `g_A σ_k`. -/
def vertex (ι gV gA : R) (μ : Fin 4) : SpinOp R :=
  (if μ = 0 then gV else gA) • sigma ι μ

/-- **Spin sum:** only the diagonal of the lepton tensor survives; no Fermi–GT interference. -/
theorem spin_sum (ι : R) (hι : ι * ι = -1) (gV gA : R) (L : Fin 4 → Fin 4 → R) :
    ∑ μ : Fin 4, ∑ ν : Fin 4, L μ ν * spinTr (vertex ι gV gA μ * vertex ι gV gA ν)
      = 2 * (L 0 0 * gV ^ 2 + gA ^ 2 * (L 1 1 + L 2 2 + L 3 3)) := by
  have h : ∀ μ ν, spinTr (vertex ι gV gA μ * vertex ι gV gA ν)
      = (if μ = 0 then gV else gA) * (if ν = 0 then gV else gA) *
          (if μ = ν then 2 else 0) := by
    intro μ ν
    rw [vertex, vertex, smul_mul_smul_spinTr, pauli_trace ι hι]
  simp only [h, Fin.sum_univ_four]
  simp
  ring

/-- **Isotropic lepton tensor:** the spin sum is `2w(g_V² + 3 g_A²)`. -/
theorem spin_sum_isotropic (ι : R) (hι : ι * ι = -1) (gV gA w : R) :
    ∑ μ : Fin 4, ∑ ν : Fin 4, (if μ = ν then w else 0) * spinTr (vertex ι gV gA μ * vertex ι gV gA ν)
      = 2 * w * (gV ^ 2 + 3 * gA ^ 2) := by
  rw [spin_sum ι hι]
  simp
  ring

end QOU.Core.BetaSpinSum
