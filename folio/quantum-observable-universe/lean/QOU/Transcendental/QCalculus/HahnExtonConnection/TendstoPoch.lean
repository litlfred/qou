/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.QCalculus.HahnExtonConnection.Generic

/-!
# `HahnExtonConnection`, step 2 of 21: `tendsto_poch`

One step of the proof of Morita's connection formula for the Hahn–Exton `q`-Bessel function. The
overview is in `QOU.Transcendental.QCalculus.HahnExtonConnection`.

Archimedean step: T2 `tendsto_poch`
-/

set_option autoImplicit false

namespace QOU.HahnExtonConnection

open Finset Filter Topology QOU.Core.QPochhammerThetaTerm QOU.Core.QPochhammerPartialFractions
open QOU.Core.HahnExtonExponents MathlibExt.QPochhammerTheta

variable {p c : ℂ}

theorem tendsto_poch (hp1 : ‖p‖ < 1) (x : ℂ) :
    Tendsto (qPochFinRing x p) atTop (𝓝 (qPochInf x p)) :=
  (qPochInf_multipliable x hp1).hasProd.tendsto_prod_nat

end QOU.HahnExtonConnection
