import QOU.Transcendental.MathlibExt.MahlerJensen
import Mathlib.Analysis.Polynomial.MahlerMeasure
import Mathlib.Analysis.SpecialFunctions.Integrals.PosLog
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.RingTheory.Polynomial.Vieta
import Mathlib.Data.Nat.Choose.Bounds
import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Multiset

/-!
# `MahlerJensen`, step 2 of 12: `mahlerMeasure_eq_leadingCoeff_mul_prod_roots`

Split from `QOU.Transcendental.MathlibExt.MahlerJensen` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 mahlerMeasure_eq_leadingCoeff_mul_prod_roots

Since Lean v4.35 this theorem is in Mathlib, under the same name and with the same statement:
`Polynomial.mahlerMeasure_eq_leadingCoeff_mul_prod_roots (p : ℂ[X]) :
p.mahlerMeasure = ‖p.leadingCoeff‖ * (p.roots.map (fun a => max 1 ‖a‖)).prod`.
This file makes it available to the later steps through its imports.
-/
