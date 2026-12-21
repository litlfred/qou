/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.PLMaps
import QOU.Transcendental.BraidKnotOctonion.PLMapsTopology
import QOU.Transcendental.BraidKnotOctonion.PLIsotopy
import QOU.Transcendental.BraidKnotOctonion.PLPush
import QOU.Transcendental.BraidKnotOctonion.PLPush.PushSmulOfGaugeEqOne

set_option autoImplicit false

/-!
# The push of a polyhedral body is PL (issue #8902, stage 2, part 9)

Connects Minkowski `gauge (polySet φ r)` on a finite-dimensional real normed space to the pure
ordered-field `polyGauge φ r` from `BraidKnotOctonion/PLMaps.lean`, proving `isPL_push_polySet`.

Archimedean step: T3 `IsPL.clm`. The remaining 3 statement(s) of this file are one per module in the `PLPolyPush/` chain; import `QOU.Transcendental.BraidKnotOctonion.PLPolyPush.IsPLPushPolySet` for all of them.

-/

namespace QOU.MathlibExt.PL

open Set

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F]

lemma IsPL.clm (φ : E →L[ℝ] F) : IsPL ℝ φ :=
  IsPL.linear ℝ φ.toLinearMap


end QOU.MathlibExt.PL
