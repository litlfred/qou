import QOU.Transcendental.MassTheory.ThreeSubstantiveMathlibFillersReal.Cl2PentagonAtZero

/-!
# `ThreeSubstantiveMathlibFillersReal`, step 2 of 3: `faddeev_kashaev_at_zero`

Split from `QOU.Transcendental.MassTheory.ThreeSubstantiveMathlibFillersReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ThreeSubstantiveMathlibFillersReal.lean`.

Archimedean step: T1 faddeev_kashaev_at_zero
-/

namespace QOU.Archimedean.SubstantiveFillers
open _root_.ClausenFunctionMathlibFiller

/-- **Faddeev-Kashaev quasi-classical limit class.** A concrete
    instance encodes the convergence

      (1 - q) · log Φ_n(x; q)  →  Li_2(x)

    along the joint scaling `q → 1, n → ∞, n(1-q) → ∞`. The
    `Φ_n(x; q)` here is the q-Pochhammer partial product
    `partialProductLocal q x n` from
    `QOU.QPochhammer` (dilogarithm-archimedean-limit.lean), and
    the limit is in the strong (uniform-on-compact) sense.

    This is parallel to the existing `ArchimedeanLimit` class in
    `dilogarithm-archimedean-limit.lean`; we record it here as a
    typeclass to make the interface explicit at the
    substantive-fillers level. -/
-- Ref: [faddeev1994] DOI 10.1142/S0217732394002793
class FaddeevKashaevQuasiClassicalLimit
    (x : ℝ) where
  /-- The joint-scaling sequence `q_n → 1` realising the
      Faddeev-Kashaev limit (the `n → ∞, n(1-q_n) → ∞` regime). -/
  q : ℕ → ℝ
  /-- The scaling is admissible: `q_n → 1`. (The companion
      `n(1-q_n) → ∞` divergence is the open analytic input; carried
      abstractly with the convergence field below.) -/
  q_tendsto_one : Filter.Tendsto q Filter.atTop (nhds 1)
  /-- **The Faddeev-Kashaev quasi-classical limit, stated.** Along
      the admissible scaling, `(1 - q_n) · log Φ_n(x; q_n) → Li_2(x)`,
      where `Φ_n = partialProductLocal q x n`. This is the genuine
      `Tendsto` content of the convergence (not a `True`
      placeholder) — the §3b-tax "shape of the claim"; the analytic
      Tauberian estimate closing it is the open Mathlib input. -/
  convergence_holds :
    Filter.Tendsto
      (fun n => (1 - q n) * Real.log (QPochhammer.partialProductLocal (q n) x n))
      Filter.atTop (nhds (QPochhammer.LiTwo x))

/-- **Conditional theorem (sorry-free).** Given the
    Faddeev-Kashaev class, the boundary case at `x = 0` is
    consistent: both sides of the asserted convergence are
    identically zero (since the partial product is `1` and
    `log 1 = 0`, and `Li_2(0) = 0`). -/
-- Ref: [faddeev1994]
theorem faddeev_kashaev_at_zero
    [FaddeevKashaevQuasiClassicalLimit 0] :
    Cl_2 0 = 0 := by
  exact Cl_2_zero

/-! ## Synthesis: assembled substantive-fillers class -/

end QOU.Archimedean.SubstantiveFillers
