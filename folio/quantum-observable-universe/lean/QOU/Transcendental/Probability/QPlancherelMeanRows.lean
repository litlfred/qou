import BraidKnotOctonion.QPlancherelDefectSums
import QOU.Transcendental.Probability.QPlancherelWordLimit

/-!
# The mean number of rows under the q-Plancherel measure

For `0 < q < 1` and every `M`, the mean number of rows of a diagram with law `M_{n,q}` is at most
`M + n q^M / (1 - q)`. With `M` near `log n / log(1/q)` this is `O(log n)`.

Archimedean step: T3 sum_qPlancherel_mul_rows_le

Reference: V. Féray, P.-L. Méliot, *Asymptotics of q-Plancherel measures*, arXiv 1001.2180v2.
-/

set_option autoImplicit false

open Finset Filter Topology QOU.Mathlib

namespace QOU.QPlancherelProcess

-- Ref: [feray-meliot2012] Theorem 1
theorem sum_qPlancherel_mul_rows_le {q : ℝ} (h0 : 0 < q) (h1 : q < 1) (n M : ℕ) :
    ∑ μ : Level n, qPlancherel q μ.1 * (μ.1.colLen 0 : ℝ) ≤ M + n * (q ^ M / (1 - q)) :=
  le_of_tendsto' (tendsto_sum_words h0 h1 fun μ : Level n => (μ.1.colLen 0 : ℝ))
    fun m => sum_words_rows_le h0 h1 n m M

end QOU.QPlancherelProcess
