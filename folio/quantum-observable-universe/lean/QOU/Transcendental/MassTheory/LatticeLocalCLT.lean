import QOU.Transcendental.MassTheory.LatticeLocalCLT.TwoDimLimit
import QOU.Transcendental.MassTheory.EmPerLoopMeasureConditionalReal

/-!
# The lattice local CLT: `t^{d/2} K_{ℤᵈ}(t; 0, 0) → (4π)^{−d/2}`

`K_{ℤᵈ}(t; 0, 0)` is the diagonal heat kernel of the nearest-neighbour Laplacian on `ℤᵈ`,
the return probability of the continuous-time simple random walk that jumps along each edge
at rate 1. It is `(e^{−2t} I₀(2t))^d`, the `d`-th power of the diagonal `flatKernel t 0` of
the corpus's exact walk kernel (`QWalkHeatKernel` at `q = 1`). On `ℤ` that diagonal is also the
Fourier integral `latticeReturn t = (2π)⁻¹ ∫_{−π}^{π} exp(−2t(1 − cos k)) dk` (step 9).

The proof is the Laplace method with a Gaussian sandwich, on the scale `k = u/√t`:

1. `ReturnKernel`: the rescaling `√t · latticeReturn t = (2π)⁻¹ ∫_ℝ scaled t`.
2. `JordanCosBound`: `π²(1 − cos x) ≥ 2x²` on `[−π, π]` (lower half of the sandwich).
3. `ScaledBound`: hence `|scaled t u| ≤ exp(−(4/π²)u²)` for all `t > 0`.
4. `ScaledPointwise`: `|2t(1 − cos(u/√t)) − u²| ≤ (5/48)u⁴/t` (upper half), so
   `scaled t u → exp(−u²)`.
5. `SqrtLimit`: dominated convergence and `∫ exp(−u²) = √π` give
   `√t · latticeReturn t → (2π)⁻¹√π = 1/√(4π)`.
6. `WallisEven`, 7. `WallisOdd`: `∫_{−π}^{π} cos^m` in closed form.
8. `BesselIntegral`: `∫_{−π}^{π} e^{2t cos k} dk = 2π I₀(2t)` (exponential series, term by term).
9. `FlatKernelIdentification`: `latticeReturn t = e^{−2t} I₀(2t) = flatKernel t 0`.
10. `ZdLimit`: `(√t)^d · K_{ℤᵈ}(t; 0, 0) → (4π)^{−d/2}`.
11. `TwoDimLimit`: `t · K_{ℤ²}(t; 0, 0) → 1/(4π)`.

No measured value enters, and `q` enters only as the value `1` of the flat kernel. The `π` is the Fourier normalisation `(2π)⁻¹` of `ℤ`
against the Gaussian `√π`; the `4` is `2²`, the second-order term of `1 − cos`, times the
`d = 2` of the plane.

## Relation to Clause A, and the bridge premise

`HeatKernelLeadingCoeff a₀` (Clause A of the per-loop measure) only says `a₀ = 1/(4π)`. It
already has an instance from the continuum Gaussian on `ℝ²`
(`HeatKernelLeadingCoeffGaussian`). This file gives a second, lattice route, under an
explicit premise: `TransverseReturnBridge a₀` states that `a₀` is the large-time limit of
`t · K_{ℤ²}(t; 0, 0)`, i.e. that the α-chain's leading coefficient is the return
coefficient of a two-dimensional transverse lattice (`d_eff = 2`). That identification is
**not proved**; it is the premise, and the instance below is conditional on it. Given it,
uniqueness of limits and step 7 give `a₀ = 1/(4π)`.

-- Ref: [lawler-limic2010] G. F. Lawler, V. Limic, Random Walk: A Modern Introduction, CUP (2010), Thm 2.1.1 and §2.5 (continuous-time LCLT).
-- Ref: [spitzer1976] F. Spitzer, Principles of Random Walk, 2nd ed., Springer GTM 34 (1976), §7.
-- Ref: [dlmf-ch10] NIST DLMF 10.32.1, 10.40.1 (I₀: integral representation, large-argument asymptotic).

Archimedean step: T3 instHeatKernelLeadingCoeffOfTransverseReturnBridge
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace LatticeLocalCLT

open Filter Topology
open QOU.Archimedean.EmPerLoopMeasureConditionalReal

/-- **Bridge premise (`d_eff = 2`), not proved.** The heat-kernel leading coefficient `a₀` of
the α-chain is the large-time limit of `t · K_{ℤ²}(t; 0, 0)`. -/
class TransverseReturnBridge (a₀ : ℝ) : Prop where
  tendsto : Tendsto (fun t => t * latticeReturnZd 2 t) atTop (𝓝 a₀)

/-- Under the `d_eff = 2` bridge, Clause A holds: `a₀ = 1/(4π)`. -/
instance instHeatKernelLeadingCoeffOfTransverseReturnBridge (a₀ : ℝ)
    [h : TransverseReturnBridge a₀] : HeatKernelLeadingCoeff a₀ :=
  ⟨tendsto_nhds_unique h.tendsto tendsto_lattice_local_clt_two⟩

end LatticeLocalCLT
end QOU.Archimedean
