/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.VertexMoves.EventuallyRoom

set_option autoImplicit false

/-!
# The asymptotics move around a vertex: `Good.vertex`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

namespace Lab

open MathlibExt.Tetrahedron.Lab

variable {Φ : EdgeSpace → ℝ} {S T : Set Lab} {p : EdgeSpace}

/-- the common argument for the two relations at a vertex -/
theorem Good.vertex (H : IsPhase Φ) (hp : p ∈ tetDom) (G : Good Φ S p) (N₁ N₂ : Lab → Lab) {c₀ c₁ c₂ : ℝ → EdgeSpace → ℝ}
    {σ cd : ℝ} (k₀ : Continuous fun z : ℝ × EdgeSpace => c₀ z.1 z.2) (k₁ : Continuous fun z : ℝ × EdgeSpace => c₁ z.1 z.2)
    (k₂ : Continuous fun z : ℝ × EdgeSpace => c₂ z.1 z.2) (hc : c₀ 0 p ≠ 0)
    (m₁ : ∀ᶠ z : ℝ × Lab in nearLabels T p, N₁ z.2 ∈ S ∧ Adm (N₁ z.2)) (m₂ : ∀ᶠ z : ℝ × Lab in nearLabels T p, N₂ z.2 ∈ S ∧ Adm (N₂ z.2))
    (p₁ : ∀ᶠ z : ℝ × Lab in nearLabels T p, pos z.1 (N₁ z.2) =
      shift (shiftD (shiftB (pos z.1 z.2) (1 * z.1)) (cd * z.1)) (-1 * z.1))
    (p₂ : ∀ᶠ z : ℝ × Lab in nearLabels T p, pos z.1 (N₂ z.2) =
      shift (shiftD (shiftB (pos z.1 z.2) (1 * z.1)) (cd * z.1)) (1 * z.1))
    (rel : ∀ᶠ z : ℝ × Lab in nearLabels T p, c₀ z.1 (pos z.1 z.2) * labValue z.1 z.2 =
      c₁ z.1 (pos z.1 z.2) * labValue z.1 (N₁ z.2) + σ * (c₂ z.1 (pos z.1 z.2) * labValue z.1 (N₂ z.2)))
    (id : ∀ ψ, c₀ 0 p * Real.cos ψ =
      c₁ 0 p * Real.cos (ψ + (-1 * edgeAngle p + 1 * edgeAngle (swap02 p) + cd * edgeAngle (swap02 (EdgeSpace.swap23 p))) / 2) +
        σ * (c₂ 0 p * Real.cos (ψ + (1 * edgeAngle p + 1 * edgeAngle (swap02 p) + cd * edgeAngle (swap02 (EdgeSpace.swap23 p))) / 2))) :
    Good Φ T p := by
  have h0 := near_h T p
  have hl := h0.mono_right nhdsWithin_le_nhds
  have hh : ∀ᶠ z : ℝ × Lab in nearLabels T p, 0 < z.1 := h0.eventually self_mem_nhdsWithin
  have hy := near_pos T p
  have g0 : √√(gram p) ≠ 0 := (Real.sqrt_pos.2 (Real.sqrt_pos.2 hp.2.2)).ne'
  have cg : Continuous fun y => √√(gram y) := (continuous_gram.sqrt).sqrt
  have shifted : ∀ cx : ℝ, Tendsto (fun z : ℝ × Lab => shift (shiftD (shiftB (pos z.1 z.2) (1 * z.1)) (cd * z.1)) (cx * z.1))
      (nearLabels T p) (𝓝 p) := fun cx => tendsto_shift hl (tendsto_shiftD hl (tendsto_shiftB hl hy 1) cd) cx
  have q₁ : Tendsto (fun z : ℝ × Lab => pos z.1 (N₁ z.2)) (nearLabels T p) (𝓝 p) := (shifted (-1)).congr' (p₁.mono fun _ e => e.symm)
  have q₂ : Tendsto (fun z : ℝ × Lab => pos z.1 (N₂ z.2)) (nearLabels T p) (𝓝 p) := (shifted 1).congr' (p₂.mono fun _ e => e.symm)
  have s₁ := G.comp (h := Prod.fst) (N := fun z : ℝ × Lab => N₁ z.2) h0 q₁ m₁
  have s₂ := G.comp (h := Prod.fst) (N := fun z : ℝ × Lab => N₂ z.2) h0 q₂ m₂
  have co : ∀ {c : ℝ → EdgeSpace → ℝ}, (Continuous fun z : ℝ × EdgeSpace => c z.1 z.2) →
      Tendsto (fun z : ℝ × Lab => c z.1 (pos z.1 z.2)) (nearLabels T p) (𝓝 (c 0 p)) := fun {c} k =>
    (k.tendsto (0, p)).comp (hl.prodMk_nhds hy)
  have i₁ := inc_vertex H hp hh hl hy (-1) 1 cd
  have i₂ := inc_vertex H hp hh hl hy 1 1 cd
  have key := combine (l := nearLabels T p) (U₀ := fun z => labValue z.1 z.2) (U₁ := fun z => labValue z.1 (N₁ z.2)) (U₂ := fun z => labValue z.1 (N₂ z.2))
    (A₀ := fun z => √√(gram (pos z.1 z.2))) (A₁ := fun z => √√(gram (pos z.1 (N₁ z.2))))
    (A₂ := fun z => √√(gram (pos z.1 (N₂ z.2)))) (ψ := fun z => Φ (pos z.1 z.2) / (2 * z.1) + Real.pi / 4) hc g0
    ((cg.tendsto p).comp hy) ((cg.tendsto p).comp q₁) ((cg.tendsto p).comp q₂) (co k₀) (co k₁) (co k₂) i₁ i₂
    (s₁.congr' (by
      filter_upwards [p₁, hh] with z e hz
      rw [serr, e]
      congr 2
      field_simp; ring)) (s₂.congr' (by
      filter_upwards [p₂, hh] with z e hz
      rw [serr, e]
      congr 2
      field_simp; ring)) rel id
  exact ⟨key.congr fun z => by rw [serr]⟩

end Lab

end

end QOU.TaylorWoodward
