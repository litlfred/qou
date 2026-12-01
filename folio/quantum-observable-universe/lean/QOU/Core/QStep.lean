import MathlibExt.QStep

/-!
# `QOU.Core.QStep` (import shim)

The q-step vocabulary (`stepFwd`, `stepBwd`, `stepTwo`, `qIntSym`) is defined in
`MathlibExt/QStep.lean`, under the same namespace `QOU.Core.QStep`. It lives in the lowest
library so that `HeckeTemperleyLieb` and `BraidKnotOctonion`, which sit below `QOU` in the
package's library order, can import it too (owner card R-A, 2026-12-01, bean `qou-2k68`).
This module re-exports it, so existing `import QOU.Core.QStep` lines keep working.
-/
