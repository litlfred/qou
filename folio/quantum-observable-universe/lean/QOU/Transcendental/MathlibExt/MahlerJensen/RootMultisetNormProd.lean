import QOU.Transcendental.MathlibExt.MahlerJensen.MahlerMeasureCMulXSubC
import Mathlib.Analysis.Polynomial.MahlerMeasure
import Mathlib.Analysis.SpecialFunctions.Integrals.PosLog
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.RingTheory.Polynomial.Vieta
import Mathlib.Data.Nat.Choose.Bounds
import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Multiset

/-!
# `MahlerJensen`, step 4 of 12: `_root_.Multiset.norm_prod`

Split from `QOU.Transcendental.MathlibExt.MahlerJensen` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 _root_.Multiset.norm_prod

Since Lean v4.35 this theorem is in Mathlib, under the same name: `Multiset.norm_prod`, the norm of a
multiset product is the product of the norms. This file makes it available to the later steps through its
imports.
-/
