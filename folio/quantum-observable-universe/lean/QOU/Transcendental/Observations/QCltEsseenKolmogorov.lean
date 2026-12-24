import QOU.Transcendental.Observations.QCltEsseenKolmogorov.KolmogorovRateAtomic
import QOU.Transcendental.Observations.QCltEsseenCharFun
import QOU.Transcendental.Observations.QCltEsseenCharFun.NormCharFunSubLe
import QOU.Transcendental.Observations.QCltEsseenSmoothing
import QOU.Transcendental.Observations.QCltEsseenSmoothing.AbsFdSubPhiLeOfCharFun
import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure
import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure.LevelOneLawIffJones

/-!
# A proved Kolmogorov bound from uniform cumulant bounds (finitely supported laws)

Combines `QCltEsseenCharFun.norm_charFun_sub_le` with
`QCltEsseenSmoothing.abs_Fd_sub_Phi_le_of_charFun` for `μ = Σ_λ w_λ δ_λ`
(`QCltMarkovSpectralMeasure.atomic`).

* **`kolmogorov_atomic`**: the hypotheses of `QCltBerryEsseenCited.FMNCorollary30`, for a
  finitely supported `μ`, give `|ℙ[X ≤ a√Var] − Φ(a)| ≤ 59·C₀^{1/3}`,
  `C₀ = (N/D)(2eDA/√Var)³ = 8e³A³√D/(σ̃³√N)`. That is
  `d_Kol ≤ 118e · (A/σ̃) · (D/N)^{1/6}` (`118e ≈ 320.8`).
* `kolmogorov_rate_atomic`: the sequence form, replacing `kolmogorov_rate_of_FMN`: under
  `Var(μ_n) ≥ nDs²`, `d_Kol ≤ 59·(8e³A³√D/(s³√n))^{1/3}`, a rate `n^{−1/6}`.

## Comparison with the cited corollary

`FMNCorollary30` asserts `d_Kol ≤ 76.36·(A/σ̃)³·√(D/N)`, a rate `N^{−1/2}`. The bound here is
proved, with an explicit constant, at the weaker rate `N^{−1/6}`: Gaussian smoothing over a
window `[−L, L]` replaces Esseen's smoothing inequality. `FMNCorollary30` itself is
proved in `QCltFMN`, not here: it is not derivable from `kolmogorov_atomic` (the rates differ). Only finitely
supported laws are covered; this is every law used downstream.

**Sharp rate:** `QCltEsseenSharp.kolmogorov_sharp` / `kolmogorov_atomic_sharp` prove
`d_Kol ≤ 15·C₀` (rate `N^{−1/2}`) by Esseen's smoothing inequality; in the normalisation of
`FMNCorollary30` that is the constant `120e³ ≈ 2410` (`QCltEsseenSharp.fmn_sharp`).

No `sorry`, no axiom, no empirical input.

This file is split into a chain under `QCltEsseenKolmogorov/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; it is the chain end.
Names and namespaces are unchanged.

-/
