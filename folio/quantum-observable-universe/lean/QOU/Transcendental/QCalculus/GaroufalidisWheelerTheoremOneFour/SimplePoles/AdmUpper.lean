/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SimplePoles.EndsUpper

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `adm_upper`

Simple poles and their residues.

Archimedean step: T3 `adm_upper`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι]

/-- admissible lines for `τ` in the upper half plane -/
theorem adm_upper {z τ : ℂ} {A B : ι → ℂ} (h : 0 < τ.im) {p : ℂ × ℂ} (d1 : 0 < p.2.im) (d2 : 0 < (p.2 / τ).im)
    (hline : ∀ s : ℝ, OffPoles A B τ (p.1 + s * p.2)) (h0 : 0 < (p.2 * z / τ).im)
    (h1 : (p.2 * (z + ∑ i, (A i - B i)) / τ).im < 0) : Admissible z A B τ p := by
  obtain ⟨e1, e2⟩ := ends_upper (P := ℂ × ℂ) (A := fun _ => A) (B := fun _ => B) (u₀ := p) h continuousAt_fst continuousAt_snd
    (fun _ => continuousAt_const) (fun _ => continuousAt_const) d1 d2
  exact decay (P := ℂ × ℂ) (T := fun _ => τ) (z := fun _ => z) (Or.inr h.ne') continuousAt_const continuousAt_const continuousAt_fst continuousAt_snd
    (fun _ => continuousAt_const) (fun _ => continuousAt_const) hline e1 e2 h0 h1

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
