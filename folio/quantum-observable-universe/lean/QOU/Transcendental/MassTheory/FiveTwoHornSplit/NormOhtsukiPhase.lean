import QOU.Transcendental.MassTheory.FiveTwoHornSplit.NormQPochZ

/-!
# `FiveTwoHornSplit`, step 10 of 20: `norm_ohtsukiPhase`

Split from `QOU.Transcendental.MassTheory.FiveTwoHornSplit` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoHornSplit.lean`.

Archimedean step: T1 norm_ohtsukiPhase
-/

namespace QOU.Knot.FiveTwoHorn

open Real QOU.Archimedean QOU.Knot.FigureEightVolume
open _root_.BlochWignerLobachevsky

noncomputable def ohtsukiTerm (N i j : ℕ) : ℂ :=
  (N : ℂ) ^ 2 * zetaN N * (zetaN N)⁻¹ ^ (i * j) / (qPochZ N i * qPochZ N j ^ 2)

def ohtsukiExponent (i j : ℕ) : ℤ :=
  4 - 4 * (i : ℤ) * j - (i : ℤ) * (i + 1) - 2 * (j : ℤ) * (j + 1)

noncomputable def ohtsukiPhase (N i j : ℕ) : ℂ :=
  Complex.I ^ (i + 2 * j) * hornUnit N ^ ohtsukiExponent i j

noncomputable def ohtsukiAmp (N i j : ℕ) : ℝ :=
  (N : ℝ) ^ 2 / (sinProd N i * sinProd N j ^ 2)

theorem norm_ohtsukiPhase (N i j : ℕ) : ‖ohtsukiPhase N i j‖ = 1 := by
  simp [ohtsukiPhase, norm_zpow, norm_hornUnit]

end QOU.Knot.FiveTwoHorn
