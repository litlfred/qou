import QOU.Transcendental.BraidKnotOctonion.WhiteheadBraidVolumeConjecture.KashaevSigmaSq
import QOU.Transcendental.BraidKnotOctonion.WhiteheadBraidVolumeConjecture
import BraidKnotOctonion.WhiteheadMarkovClosure
import QOU.Transcendental.BraidKnotOctonion.WhiteheadVolumeConjectureUnconditional

/-!
# `WhiteheadBraidVolumeConjecture`, step 6 of 7: `tendsto_braidJonesRT_whitehead`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadBraidVolumeConjecture` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 tendsto_braidJonesRT_whitehead
-/

namespace QOU.Knot.FigureEightVolume
open Filter Topology Complex
open QOU.Mass.QuantumSl2.Alg
open QOU.IwahoriHecke.BraidGroup (BraidGroupN)
open QOU.Torsion.MassTraceMarkovClass (artinTower)
open QOU.MathlibExt.MarkovMoves

/-- **The normalised coloured Jones of the Whitehead braid at the Kashaev point.** For every braid
`p` Markov-equivalent to `β = σ₁⁻² σ₂ σ₁⁻¹ σ₂`, `[N]⁻¹ J(p)(σ) → whiteheadLinkKashaev N` as `σ`
tends to `e^{πi/(2N)}` through the points where the construction is defined. -/
theorem tendsto_braidJonesRT_whitehead {N : ℕ} (hN : 1 ≤ N) {p : Tot BraidGroupN}
    (hp : MarkovEquiv artinTower ⟨2, whiteheadWord⟩ p) :
    Tendsto (fun σ : GenericPt (N - 1) => braidJonesRT (N - 1) p σ σ.2)
      (genericNhds (N - 1) (kashaevSigma N)) (𝓝 (whiteheadLinkKashaev N)) := by
  have hm : N - 1 + 1 = N := by omega
  have hs0 : Complex.exp (((Real.pi / N : ℝ) : ℂ) * I) ≠ 0 := Complex.exp_ne_zero _
  have hvdv := tendsto_vdvWhiteheadLinkJones (N := N) hs0 fun i h1 h2 => kashaev_pow_ne_one h1 h2
  rw [vdvWhiteheadLinkJones_at_kashaev_point hN, ← kashaevSigma_sq hN] at hvdv
  have hsq : Tendsto (fun σ : ℂ => σ ^ 2) (𝓝 (kashaevSigma N)) (𝓝 (kashaevSigma N ^ 2)) :=
    (continuous_pow 2).tendsto _
  have hcomp := ((hvdv.comp hsq).mono_left (nhdsWithin_le_nhds (s := {kashaevSigma N}ᶜ))).comp
    (Filter.tendsto_comap : Tendsto (Subtype.val : GenericPt (N - 1) → ℂ)
      (genericNhds (N - 1) (kashaevSigma N)) (𝓝[≠] kashaevSigma N))
  refine hcomp.congr fun σ => ?_
  rw [Function.comp_apply, Function.comp_apply, braidJonesRT_eq_vdv hp σ.2, hm]
end QOU.Knot.FigureEightVolume
