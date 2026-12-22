/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Nuclear.QHankelGreenIdentity
import QOU.Core.QHankelPochhammer
import Mathlib.Analysis.Normed.Group.InfiniteSum
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

set_option autoImplicit false

open scoped BigOperators Topology
open Filter Finset

/-!
# The real Hahn–Exton and Euler series (`qou-t3nx`)

The real-number objects behind the q-Hankel lattice state: the Hahn–Exton series
`hahnExtonSeries`, Euler's q-exponential `qExpEuler` with its majorant bound, and the symmetric
two-variable function `hahnExtonPhi`. The located-cut files
`QOU/Transcendental/Core/HahnExtonSeriesLocatedCut.lean` and `QExpEulerLocatedCut.lean` read
them.

Archimedean step: T2 norm_qExpEuler_le_majorant

Orthogonality, unit normalisation, kernel orthonormality, inversion and Plancherel on the
Jackson lattice `p^ℤ` are proved on cuts, with no real number and no `tsum`, in the QHankel cut
chain (owner card 2026-12-11, "Cut forms, chain by chain"):
`QOU.Core.QHankelOrthogonalityCut.latticeBox_orthogonality_cut'`,
`QOU.Core.QHankelUnitNormCut.latticeBox_unit_normalization_cut`,
`QOU.Core.QHankelInversionCut.winSmall_kernel_orthonormal`, `winSmall_inversion` and
`winSmall_plancherel`, on top of the Darboux, Casoratian and lattice-bound stages
`QOU/Core/QHankel*Cut.lean`. The former real-number proofs of these statements and of their
intermediate steps had no other consumer and are in the fsh-guts Recycle Bin
(`retired-lean/transcendental-per-theorem/qhankel-stage4d`).

-- Ref: [koelink-swarttouw-1994] H. T. Koelink, R. F. Swarttouw, J. Math. Anal. Appl. 186 (1994), 690–710.
-- Ref: [koornwinderswarttouw1992] T. H. Koornwinder, R. F. Swarttouw, Trans. Amer. Math. Soc. 333 (1992), 445–461.
-/

namespace QOU.Transcendental.Nuclear.QHankelReal

open QOU.Nuclear.QHankel

/-- Convergent Hahn–Exton series `S(y) = ∑'_{j=0}^∞ c_j y^j` on `ℝ`. -/
noncomputable def hahnExtonSeries (Q a y : ℝ) : ℝ :=
  ∑' j : ℕ, hahnExtonCoeff Q a j * y ^ j

theorem summable_eulerMajorant {Q : ℝ} (hQ0 : 0 < Q) (hQ1 : Q < 1) (B : ℝ) (hB : 0 ≤ B) :
    Summable (eulerMajorant Q B) := by
  have h1Q : 0 < 1 - Q := sub_pos.mpr hQ1
  have hpos_major : Summable (eulerMajorant Q (B + 1)) := by
    refine summable_of_ratio_norm_eventually_le (r := (1 : ℝ) / 2) (by norm_num) ?_
    have hlim : Tendsto (fun i : ℕ => Q ^ i * ((B + 1) / (1 - Q))) atTop (𝓝 0) := by
      simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (le_of_lt hQ0) hQ1).mul_const
        ((B + 1) / (1 - Q))
    filter_upwards [hlim.eventually (ge_mem_nhds (by norm_num : (0 : ℝ) < 1 / 2))] with i hi
    have hstep : eulerMajorant Q (B + 1) (i + 1) =
        (Q ^ i * ((B + 1) / (1 - Q))) * eulerMajorant Q (B + 1) i := by
      unfold eulerMajorant
      simp only [Ring.inverse_eq_inv', ← div_eq_mul_inv]
      simp only [Nat.add_sub_cancel, tri_succ_eq, pow_add, pow_succ]
      ring
    rw [hstep, norm_mul, Real.norm_of_nonneg (by positivity)]
    exact mul_le_mul_of_nonneg_right hi (norm_nonneg _)
  refine Summable.of_norm_bounded hpos_major (fun i => ?_)
  have hnn : 0 ≤ eulerMajorant Q B i := eulerMajorant_nonneg hQ0 hQ1 hB i
  rw [Real.norm_of_nonneg hnn]
  unfold eulerMajorant
  simp only [Ring.inverse_eq_inv', ← div_eq_mul_inv]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  exact pow_le_pow_left₀ (by positivity) (div_le_div_of_nonneg_right (by linarith) (le_of_lt h1Q)) i

/-- Euler's analytic `q`-exponential `E_Q(w) = ∑'_{i=0}^∞ (-1)^i Q^{i(i-1)/2} w^i / (Q; Q)_i = (w; Q)_∞`. -/
noncomputable def qExpEuler (Q w : ℝ) : ℝ :=
  ∑' i : ℕ, qExpEulerTerm Q w i

theorem norm_qExpEuler_le_majorant {Q B w : ℝ} (hQ0 : 0 < Q) (hQ1 : Q < 1)
    (hB : 0 ≤ B) (hw : |w| ≤ B) :
    ‖qExpEuler Q w‖ ≤ ∑' i : ℕ, eulerMajorant Q B i := by
  have hmaj := summable_eulerMajorant hQ0 hQ1 B hB
  have hsn : Summable (fun i : ℕ => ‖qExpEulerTerm Q w i‖) :=
    Summable.of_nonneg_of_le (fun _ => norm_nonneg _) ((fun k => (Real.norm_eq_abs _).trans_le (norm_qExpEulerTerm_le hQ0 hQ1 (isUnit_iff_ne_zero.mpr (sub_pos.mpr hQ1).ne') hB hw k))) hmaj
  exact (norm_tsum_le_tsum_norm hsn).trans (hsn.tsum_le_tsum ((fun k => (Real.norm_eq_abs _).trans_le (norm_qExpEulerTerm_le hQ0 hQ1 (isUnit_iff_ne_zero.mpr (sub_pos.mpr hQ1).ne') hB hw k))) hmaj)

/-- Symmetric two-variable Hahn–Exton entire function
`Φ(b, z; Q) = ∑'_{j=0}^∞ (-1)^j Q^{j(j-1)/2} E_Q(b Q^j) z^j / (Q; Q)_j`. -/
noncomputable def hahnExtonPhi (Q b z : ℝ) : ℝ :=
  ∑' j : ℕ, (-1 : ℝ) ^ j * Q ^ (j * (j - 1) / 2) * qExpEuler Q (b * Q ^ j) * z ^ j / qPoch Q Q j

end QOU.Transcendental.Nuclear.QHankelReal
