/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseAsymptotics.GoodSwap23

set_option autoImplicit false

/-!
# The symmetric form of the asymptotics: `Good.move`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

variable {Φ : EdgeSpace → ℝ}

namespace Lab

open MathlibExt.Tetrahedron.Lab

variable {ι : Type*} {l : Filter ι} {h : ι → ℝ} {N : ι → Lab} {p : EdgeSpace}

/-- **Moving the first edge**: labels in `S` and `S'` nearLabels `(p₀, q)` give the labels in `T` nearLabels `(p₁, q)`. The function `v`
chooses the two starting labels. -/
theorem Good.move (H : IsPhase Φ) {S S' T : Set Lab} {p₀ p₁ : ℝ} {q : ℝ × ℝ × ℝ × ℝ × ℝ} (G : Good Φ S (p₀, q))
    (G' : Good Φ S' (p₀, q))
    (seg : ∀ t ∈ uIcc p₀ p₁, ((t, q) : EdgeSpace) ∈ tetDom) (v : ℝ × Lab → ℕ)
    (hv : Tendsto (fun z : ℝ × Lab => len z.1 (v z)) (nearLabels T (p₁, q)) (𝓝 p₀))
    (hS : ∀ᶠ z in nearLabels T (p₁, q), (v z, z.2.2) ∈ S ∧ (v z + 2, z.2.2) ∈ S' ∧ Even (z.2.1 + v z)) :
    Good Φ T (p₁, q) := by
  have h0 := near_h T (p₁, q)
  have hl := h0.mono_right nhdsWithin_le_nhds
  have hN := near_pos T (p₁, q)
  have pv : Tendsto (fun z : ℝ × Lab => pos z.1 (v z, z.2.2)) (nearLabels T (p₁, q)) (𝓝 (p₀, q)) :=
    hv.prodMk_nhds ((continuous_snd.tendsto _).comp hN)
  have pv2 : Tendsto (fun z : ℝ × Lab => pos z.1 (v z + 2, z.2.2)) (nearLabels T (p₁, q)) (𝓝 (p₀, q)) := by
    have : Tendsto (fun z : ℝ × Lab => len z.1 (v z + 2)) (nearLabels T (p₁, q)) (𝓝 p₀) := by
      have := hv.add (hl.const_mul 2)
      rw [mul_zero, add_zero] at this
      refine this.congr fun z => ?_
      unfold len; push_cast; ring
    exact this.prodMk_nhds ((continuous_snd.tendsto _).comp hN)
  have ad := ((eventually_principal.2 fun _ h => h).filter_mono inf_le_right : ∀ᶠ z in nearLabels T (p₁, q), z.2 ∈ T ∧ Adm z.2).and hS
  have g0 := G.comp h0 pv (ad.mono fun z a => ⟨a.2.1, adm_add a.1.2 a.2.2.2⟩)
  have g1 := G'.comp h0 pv2 (ad.mono fun z a => ⟨a.2.2.1, adm_add a.1.2 (by
    have := a.2.2.2; rw [← add_assoc]; exact this.add (by decide))⟩)
  refine ⟨(gerr_iff (seg _ right_mem_uIcc) hN).1 (edge_move H.deriv_abs (h0.eventually self_mem_nhdsWithin) hl
    (((eventually_principal.2 fun _ h => h).filter_mono inf_le_right : ∀ᶠ z in nearLabels T _, z.2 ∈ T ∧ Adm z.2).mono fun _ a => a.2) (hS.mono fun _ a => a.2.2) hN pv (fun t ht => tetDom_subset (seg t ht))
    ((gerr_iff (seg _ left_mem_uIcc) pv).2 g0) ((gerr_iff (seg _ left_mem_uIcc) pv2).2 g1))⟩

end Lab

end

end QOU.TaylorWoodward
