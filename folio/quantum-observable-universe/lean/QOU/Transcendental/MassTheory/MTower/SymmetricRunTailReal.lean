import QOU.Transcendental.MassTheory.MTower.SymmetricRunTailReal.BoundaryTendstoZero

/-!
# Premise A3 — Infinite Colour Limit (`ℝ`, `Tendsto` / `tsum`)

Archimedean boundary half (§7c / `qou-dk7p`) of `QOU/MassTheory/MTower/SymmetricRunTail.lean`.

The earlier steps of this file are a chain of modules under `SymmetricRunTailReal/`, one
archimedean step each (issue #12834).

Archimedean step: T2 tail_sum_limit
-/
set_option autoImplicit false

namespace QOU.MTower.SymmetricRunTail

open Finset QOU.MTower.ColourTailBound QOU.Core.QStepIdentities Filter Topology

variable {q : ℝ}
/-- **The infinite limit of the tail-sum identity:** the expected accumulated cost along the
symmetric run converges to `Σ'_k τ_k g_k`. -/
theorem tail_sum_limit (hq : 1 < q) (g : ℕ → ℝ) (C : ℝ) (hg : ∀ k, |g k| ≤ C) :
    Tendsto (fun Kn => ∑ m ∈ range Kn, (tau q m * pDown q m) * ∑ k ∈ range (m + 1), g k) atTop
      (𝓝 (∑' k, tau q k * g k)) := by
  have hS := (summable_tau_mul hq g C hg).hasSum.tendsto_sum_nat
  have hS1 : Tendsto (fun Kn => ∑ k ∈ range (Kn + 1), tau q k * g k) atTop
      (𝓝 (∑' k, tau q k * g k)) := hS.comp (tendsto_add_atTop_nat 1)
  have hB := boundary_tendsto_zero hq g C hg
  have := hS1.sub hB
  rw [sub_zero] at this
  refine this.congr fun Kn => ?_
  obtain ⟨hu, hm, hp, hb⟩ := real_units hq
  rw [expected_run_cost hu hm hp hb g Kn]; ring

end QOU.MTower.SymmetricRunTail
