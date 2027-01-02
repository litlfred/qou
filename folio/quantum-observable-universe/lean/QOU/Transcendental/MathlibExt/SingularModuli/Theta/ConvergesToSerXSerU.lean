import QOU.Transcendental.MathlibExt.SingularModuli.Theta.IsSerSerX

/-!
# Theta nullvalues: `convergesTo_serX_serU`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `convergesTo_serX_serU`
-/

set_option autoImplicit false
open Complex hiding I
open UpperHalfPlane hiding I
open Complex (I)
open Filter Topology
open scoped Real MatrixGroups ModularForm

namespace MathlibExt.SingularModuli

noncomputable section

variable {A : Subring ℂ}

open QOU.Transcendental.ComplexGeometricMajorantLocatedCut in
/-- The two series are pairs of located cuts, with the rate `|z|`. -/
theorem convergesTo_serX_serU {z : ℂ} (hz : ‖z‖ < 1) :
    (QOU.Core.CutLimit.ConvergesTo (fun N => (∑ n ∈ Finset.range N, z ^ ((n + 1) ^ 2)).re)
        (serX z).re ∧
      QOU.Core.CutLimit.ConvergesTo (fun N => (∑ n ∈ Finset.range N, z ^ ((n + 1) ^ 2)).im)
        (serX z).im) ∧
    QOU.Core.CutLimit.ConvergesTo (fun N => (∑ n ∈ Finset.range N, z ^ (n * (n + 1))).re)
        (serU z).re ∧
      QOU.Core.CutLimit.ConvergesTo (fun N => (∑ n ∈ Finset.range N, z ^ (n * (n + 1))).im)
        (serU z).im := by
  have key : ∀ e : ℕ → ℕ, (∀ n, n ≤ e n) → ∀ n, ‖z ^ e n‖ ≤ 1 * ‖z‖ ^ n := fun e he n => by
    rw [norm_pow, one_mul]; exact pow_le_pow_of_le_one (norm_nonneg _) hz.le (he n)
  have h1 := convergesTo_re_im_tsum_of_geometric_majorant (norm_nonneg z) hz
    (key (fun n => (n + 1) ^ 2) fun n => by nlinarith)
  have h2 := convergesTo_re_im_tsum_of_geometric_majorant (norm_nonneg z) hz
    (key (fun n => n * (n + 1)) fun n => by nlinarith)
  exact ⟨⟨h1.1, h1.2.1⟩, h2.1, h2.2.1⟩

end

end MathlibExt.SingularModuli
