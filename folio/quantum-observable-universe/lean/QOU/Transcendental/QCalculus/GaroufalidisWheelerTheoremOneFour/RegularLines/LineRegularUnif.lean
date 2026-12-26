/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.RegularLines.EndsUpperPrime

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `LineRegular.unif`

Lines through `0` along which the state integral converges.

Archimedean step: T3 `LineRegular.unif`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open MathlibExt.QPochhammerTheta (qPochInf)

variable {ι : Type*} [Fintype ι]

theorem LineRegular.unif {P : Type*} [TopologicalSpace P] {d : P → ℂ} {φ : P → StateParam ι} {u₀ : P} (h : LineRegular (d u₀) (φ u₀)) (hφ : ContinuousAt φ u₀)
    (hd : ContinuousAt d u₀) : UnifDecay (fun _ => 0) d (fun u => (φ u).1.1) (fun u => (φ u).1.2.1) (fun u => (φ u).1.2.2) (fun u => (φ u).2) u₀ := by
  have c1 : ContinuousAt (fun u => (φ u).1.1) u₀ := continuous_fst.continuousAt.comp (continuous_fst.continuousAt.comp hφ)
  have c2 : ContinuousAt (fun u => (φ u).2) u₀ := continuous_snd.continuousAt.comp hφ
  have c3 : ∀ i, ContinuousAt (fun u => (φ u).1.2.1 i) u₀ := fun i =>
    ContinuousAt.comp (g := fun p : StateParam ι => p.1.2.1 i) (by fun_prop) hφ
  have c4 : ∀ i, ContinuousAt (fun u => (φ u).1.2.2 i) u₀ := fun i =>
    ContinuousAt.comp (g := fun p : StateParam ι => p.1.2.2 i) (by fun_prop) hφ
  obtain ⟨e1, e2⟩ := ends_upper' (c := fun _ => (0:ℂ)) (T := fun u => (φ u).2) (A := fun u => (φ u).1.2.1) (B := fun u => (φ u).1.2.2) h.im_pos c2 continuousAt_const hd c3 c4 h.d1 h.d2
  exact decay (c := fun _ => 0) (T := fun u => (φ u).2) (z := fun u => (φ u).1.1) (A := fun u => (φ u).1.2.1) (B := fun u => (φ u).1.2.2) (Or.inr h.im_pos.ne') c1 c2 continuousAt_const hd c3 c4 h.off e1 e2 h.z_pos h.w_neg

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
