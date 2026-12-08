import QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpBand.LogWhiteheadTermEqKashaev

/-!
# `WhiteheadSharpBand`, step 2 of 24: `abs_log_whiteheadTerm_sub_main_le`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpBand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadSharpBand.lean`.

Archimedean step: T3 abs_log_whiteheadTerm_sub_main_le
-/

namespace QOU.Knot.FigureEightVolume
open Real BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- **The term pin.**  For `1 ≤ k ≤ M`, `M ≥ 2`,
`|log S_{M,k} − (m_N(k+M) − m_N(k) − ½ log N)| ≤ e_N(k+M) + e_N(k)`,
both errors `O(1/N²)` once `k` and `k + M` are bounded away from `0` and `N`. -/
theorem abs_log_whiteheadTerm_sub_main_le {M k : ℕ} (hk1 : 1 ≤ k) (hk : k ≤ M)
    (hM : 2 ≤ M) :
    |Real.log (whiteheadTerm (2 * M + 1) M k)
        - (kashaevTermMain (2 * M + 1) (k + M) - kashaevTermMain (2 * M + 1) k
            - Real.log ((2 * M + 1 : ℕ) : ℝ) / 2)|
      ≤ kashaevTermErr (2 * M + 1) (k + M) + kashaevTermErr (2 * M + 1) k := by
  have h1 := log_kashaevProd_asymptotic (N := 2 * M + 1) (k := k + M)
    (by omega) (by omega) (by omega)
  have h2 := log_kashaevProd_asymptotic (N := 2 * M + 1) (k := k) hk1 (by omega) (by omega)
  rw [log_whiteheadTerm_eq_kashaev hk]
  unfold kashaevTermMain kashaevTermErr
  rw [abs_le] at h1 h2 ⊢
  constructor <;> linarith [h1.1, h1.2, h2.1, h2.2]

end QOU.Knot.FigureEightVolume
