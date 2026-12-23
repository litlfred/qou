/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Complex.HasPrimitives
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Integral.IntegralEqImproper

/-!
# `hasSum_of_eq`

Part of the proof of Johansson's Lemma 3.9: Hankel's integral for −2 < s < −1. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `hasSum_of_eq`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology
open scoped Nat

theorem hasSum_of_eq {E : Type*} [AddCommMonoid E] [TopologicalSpace E] {f g : ℕ → E} {c : E}
    (h : HasSum f c) (e : ∀ k, f k = g k) : HasSum g c := by
  rwa [← funext e]

end MathlibExt.BesselAiry
