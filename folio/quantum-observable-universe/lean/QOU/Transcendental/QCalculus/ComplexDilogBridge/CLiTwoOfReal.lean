import QOU.Transcendental.QCalculus.ComplexDilogarithm
import QOU.Transcendental.QCalculus.ComplexDilogarithm.CLiTwoExtOneIm
import QOU.Transcendental.MathlibExt.DilogReflection
import QOU.Transcendental.MathlibExt.DilogReflection.LiTwoSumSubTwoLiTwoHalf

/-!
# `ComplexDilogBridge`, step 1 of 4: `cLiTwo_ofReal`

Split from `QOU.Transcendental.QCalculus.ComplexDilogBridge` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexDilogBridge.lean`.

Archimedean step: T2 cLiTwo_ofReal
-/

namespace QOU.Archimedean
open _root_.DilogReflection

-- `LiTwo` and its theory live in `QOU.QPochhammer` (in
-- `QOU/Archimedean/DilogarithmArchimedeanLimit.lean` — the namespace does not
-- follow the directory), so it must be opened explicitly.
open Complex QOU.MathlibExt _root_.QPochhammer

/-- **The bridge.** `cLiTwo` at a real argument is the real `LiTwo`.

Unconditional: both series are the same termwise after casting, and where
neither converges both `tsum`s are `0` by Mathlib's junk-value convention, so
no disc hypothesis is needed. -/
theorem cLiTwo_ofReal (x : ℝ) : cLiTwo (x : ℂ) = ((LiTwo x : ℝ) : ℂ) := by
  unfold cLiTwo LiTwo
  rw [Complex.ofReal_tsum]
  refine tsum_congr fun k => ?_
  push_cast
  ring

-- NOTE (2026-08-06): a `cLiTwo_one : cLiTwo 1 = π²/6` corollary follows in one
-- line from `QPochhammer.LiTwo_one` + `cLiTwo_ofReal`, but is NOT included
-- here because it could not be VERIFIED in this environment: the restored
-- `lake-cache/qou-v4-24-0` olean for `DilogarithmArchimedeanLimit` is stale —
-- it exports `LiTwo` but not `LiTwo_one` (unknown identifier even fully
-- qualified). Rather than ship an unverified lemma, it is left out; add it
-- once the cache branch is reseeded against current `main`.

end QOU.Archimedean
