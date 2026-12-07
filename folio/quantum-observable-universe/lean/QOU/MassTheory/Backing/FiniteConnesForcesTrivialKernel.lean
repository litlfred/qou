import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp

/-!
# Backing: a finite Connes distance forces agreement on the kernel
(`cor:finite-connes-forces-trivial-kernel`)

`A` is a module over an ordered field `K`, `L : A → K` a seminorm (subadditive and
absolutely homogeneous), `φ ψ : A →ₗ[K] K` two states (only linearity is used). If
`|φ b − ψ b| ≤ M` for every `b` with `L b ≤ 1`, then `φ k = ψ k` for every `k` with
`L k = 0`.

-- Ref: [leitner2026] quantum-observable-universe/mass-theory/finite-connes-forces-trivial-kernel.md
-/

namespace QOU.MassTheory.Backing.FiniteConnesForcesTrivialKernel

variable {K A : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
  [AddCommGroup A] [Module K A]

/-- One sign: under the hypotheses, `Δ k ≤ 0` where `Δ = φ − ψ`. -/
theorem sub_le_zero_of_kernel (L : A → K)
    (_hadd : ∀ x y, L (x + y) ≤ L x + L y) (hsmul : ∀ (t : K) x, L (t • x) = |t| * L x)
    (φ ψ : A →ₗ[K] K) (M : K) (hbound : ∀ b, L b ≤ 1 → |φ b - ψ b| ≤ M)
    (k : A) (hk : L k = 0) : φ k - ψ k ≤ 0 := by
  by_contra hpos
  push_neg at hpos
  set d := φ k - ψ k with hd
  set t : K := M / d + 1
  -- every point of the line `t • k` is admissible, since `L (t • k) = |t| * L k = 0`
  have hadm : L (t • k) ≤ 1 := by
    rw [hsmul, hk]; simp
  have h1 := hbound (t • k) hadm
  have hval : φ (t • k) - ψ (t • k) = M + d := by
    simp only [map_smul, smul_eq_mul]
    rw [← mul_sub, ← hd, show t = M / d + 1 from rfl, add_mul,
      div_mul_cancel₀ M (ne_of_gt hpos), one_mul]
  rw [hval] at h1
  have : M + d ≤ |M + d| := le_abs_self _
  linarith

/-- **`cor:finite-connes-forces-trivial-kernel`.** A finite bound `M` on
`|φ − ψ|` over the unit ball of the seminorm `L` forces `φ k = ψ k` for every
`k` with `L k = 0`. -/
theorem finite_connes_forces_trivial_kernel (L : A → K)
    (hadd : ∀ x y, L (x + y) ≤ L x + L y) (hsmul : ∀ (t : K) x, L (t • x) = |t| * L x)
    (φ ψ : A →ₗ[K] K) (M : K) (hbound : ∀ b, L b ≤ 1 → |φ b - ψ b| ≤ M)
    (k : A) (hk : L k = 0) : φ k = ψ k := by
  have h1 := sub_le_zero_of_kernel L hadd hsmul φ ψ M hbound k hk
  have hk' : L (-k) = 0 := by
    have := hsmul (-1) k; rw [hk] at this; simpa using this
  have h2 := sub_le_zero_of_kernel L hadd hsmul φ ψ M hbound (-k) hk'
  simp only [map_neg] at h2
  linarith

end QOU.MassTheory.Backing.FiniteConnesForcesTrivialKernel
