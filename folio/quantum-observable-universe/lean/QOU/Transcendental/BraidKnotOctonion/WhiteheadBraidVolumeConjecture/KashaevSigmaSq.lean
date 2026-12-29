import QOU.Transcendental.BraidKnotOctonion.WhiteheadBraidVolumeConjecture.KashaevPowNeOne
import BraidKnotOctonion.WhiteheadMarkovClosure
import QOU.Transcendental.BraidKnotOctonion.WhiteheadVolumeConjectureUnconditional

/-!
# `WhiteheadBraidVolumeConjecture`, step 4 of 7: `kashaevSigma_sq`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadBraidVolumeConjecture` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 kashaevSigma_sq
-/

namespace QOU.Knot.FigureEightVolume
open Filter Topology Complex
open QOU.Mass.QuantumSl2.Alg
open QOU.IwahoriHecke.BraidGroup (BraidGroupN)
open QOU.Torsion.MassTraceMarkovClass (artinTower)
open QOU.MathlibExt.MarkovMoves

/-! ### The generic hypotheses hold near the Kashaev point -/

/-- The hypotheses of the braid-closure construction at `σ`, `q = σ²`, colour `N = m + 1`. -/
def BraidGeneric (m : ℕ) (σ : ℂ) : Prop :=
  σ ≠ 0 ∧ σ ^ 2 - (σ ^ 2)⁻¹ ≠ 0 ∧ ∀ i, 0 < i → i ≤ 2 * m + 1 → qint (σ ^ 2) i ≠ 0

/-- The finite set where the generic hypotheses can fail: `0` and the roots of unity of order
dividing `4i`, `1 ≤ i ≤ 2m + 1`. -/
def braidBadSet (m : ℕ) : Set ℂ :=
  {0} ∪ ⋃ i ∈ Finset.Icc 1 (2 * m + 1), {σ : ℂ | σ ^ (4 * i) = 1}

/-! ### The normalised RT invariant and its limit at the Kashaev point -/

/-- `[N]⁻¹ J(p)` at a generic `σ` (`q = σ²`, `N = m + 1`): the writhe-normalised quantum trace of
the braid `p`, divided by `[N]`, the value on the one-strand unknot. It takes the genericity
`BraidGeneric m σ` as an argument rather than splitting on it: equality in `ℂ` is not decidable,
so a case split would be a classical choice, and only generic points are ever used. -/
noncomputable def braidJonesRT (m : ℕ) (p : Tot BraidGroupN) (σ : ℂ) (h : BraidGeneric m σ) : ℂ :=
  (qint (σ ^ 2) (m + 1))⁻¹ * normalise artinFraming (thetaU (sigma_mul_inv h.1) m)⁻¹ 1
    (qtrace (sigma_mul_inv h.1) m (isUnit_sq_sub h.2.1) (isUnit_qfact h.2.1 h.2.2)) p

/-- The generic points, on which `braidJonesRT m p` is a function. -/
abbrev GenericPt (m : ℕ) := {σ : ℂ // BraidGeneric m σ}

/-- The punctured neighbourhood of `σ₀` seen through the generic points. -/
noncomputable def genericNhds (m : ℕ) (σ₀ : ℂ) : Filter (GenericPt m) := (𝓝[≠] σ₀).comap Subtype.val

/-- The Kashaev point in the braid variable: `σ₀ = e^{πi/(2N)}`, so `q = σ₀² = e^{πi/N}`. -/
noncomputable def kashaevSigma (N : ℕ) : ℂ := Complex.exp (((Real.pi / (2 * N) : ℝ) : ℂ) * I)

theorem kashaevSigma_sq {N : ℕ} (hN : 1 ≤ N) :
    kashaevSigma N ^ 2 = Complex.exp (((Real.pi / N : ℝ) : ℂ) * I) := by
  have hN' : (N : ℂ) ≠ 0 := by exact_mod_cast (by omega : N ≠ 0)
  rw [kashaevSigma, ← Complex.exp_nat_mul]
  congr 1
  push_cast
  field_simp
end QOU.Knot.FigureEightVolume
