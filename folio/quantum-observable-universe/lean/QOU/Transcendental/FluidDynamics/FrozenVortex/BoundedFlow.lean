/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.FluidDynamics.FrozenVortex.SolutionExists
import Mathlib.Topology.Homeomorph.Defs

/-!
# The flow of a bounded Lipschitz field is an ambient isotopy

The solutions that start at time `0` give a homeomorphism of the whole space at every time.

Archimedean step: T3 bounded_flow
-/

namespace QOU.FluidDynamics.FrozenVortex

open Set Metric

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]

/-- **The flow of a bounded Lipschitz field.** -/
theorem bounded_flow {W : ℝ → E → E} {a b : ℝ} {K L : NNReal}
    (hW : ∀ s ∈ Icc a b, LipschitzWith K (W s)) (hc : ∀ x, ContinuousOn (fun s => W s x) (Icc a b))
    (hL : ∀ s ∈ Icc a b, ∀ x, ‖W s x‖ ≤ L) (h0 : (0 : ℝ) ∈ Icc a b) :
    ∃ Ψ : Icc a b → E ≃ₜ E, Continuous (fun p : Icc a b × E => Ψ p.1 p.2) ∧
      (∀ x, Ψ ⟨0, h0⟩ x = x) ∧
      ∀ f, Solves W a b f → ∀ s : Icc a b, Ψ s (f 0) = f s := by
  have ex : ∀ (t : Icc a b) x, ∃ f, f t = x ∧ Solves W a b f := fun t x => by
    obtain ⟨α, h, -⟩ := solution_exists hW hc hL t.2 x
    exact ⟨fun s => α (x, s), h x (mem_closedBall_self zero_le_one)⟩
  choose G hG hS using ex
  have uniq : ∀ (t : Icc a b) f, Solves W a b f → ∀ s : Icc a b, G t (f t) s = f s :=
    fun t f hf s => solution_unique hW (hS t _) hf t.2 (hG t _) s.2
  have cont : ∀ t : Icc a b, Continuous fun p : Icc a b × E => G t p.2 p.1 := by
    intro t
    refine continuous_iff_continuousAt.2 fun p => ?_
    obtain ⟨α, h, hα⟩ := solution_exists hW hc hL t.2 p.2
    have nb : ∀ᶠ r : Icc a b × E in nhds p, r.2 ∈ closedBall p.2 1 :=
      continuous_snd.continuousAt.eventually (closedBall_mem_nhds p.2 one_pos)
    have e : (fun r : Icc a b × E => G t r.2 r.1) =ᶠ[nhds p] fun r => α (r.2, r.1) :=
      nb.mono fun r hr => by
        have := uniq t _ (h r.2 hr).2 r.1
        rwa [(h r.2 hr).1] at this
    refine ContinuousAt.congr ?_ e.symm
    have c := hα (p.2, p.1) ⟨mem_closedBall_self zero_le_one, p.1.2⟩
    have j : Filter.Tendsto (fun r : Icc a b × E => (r.2, (r.1 : ℝ))) (nhds p)
        (nhdsWithin (p.2, (p.1 : ℝ)) (closedBall p.2 1 ×ˢ Icc a b)) :=
      tendsto_nhdsWithin_iff.2
        ⟨(continuous_snd.prodMk (continuous_subtype_val.comp continuous_fst)).continuousAt,
          nb.mono fun r hr => ⟨hr, r.1.2⟩⟩
    exact c.tendsto.comp j
  let z : Icc a b := ⟨0, h0⟩
  refine ⟨fun s => ⟨⟨fun x => G z x s, fun y => G s y z, fun x => ?_, fun y => ?_⟩, ?_, ?_⟩,
    cont z, fun x => hG z x, fun f hf s => uniq z f hf s⟩
  · exact (uniq s _ (hS z x) z).trans (hG z x)
  · exact (uniq z _ (hS s y) s).trans (hG s y)
  · exact (cont z).comp (Continuous.prodMk_right s)
  · exact (cont s).comp (Continuous.prodMk_right z)

end QOU.FluidDynamics.FrozenVortex
