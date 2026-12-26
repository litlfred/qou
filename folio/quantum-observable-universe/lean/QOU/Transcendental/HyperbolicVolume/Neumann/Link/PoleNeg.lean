import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleChart

/-!
# The negative of a field with a pole

Archimedean step: T3 PoleChart.neg
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Filter Topology

theorem div_neg_field (V : (Fin 3 → ℝ) → Fin 3 → ℂ) (y : Fin 3 → ℝ) : div (fun q i => -V q i) y = -div V y := by
  simp only [div, fderiv_fun_neg, ContinuousLinearMap.neg_apply, Finset.sum_neg_distrib]

/-- The negative field has the negative residue. -/
theorem PoleChart.neg {W : (Fin 3 → ℝ) → Fin 3 → ℂ} {Λ : Set (Fin 3 → ℝ)} {c : ℝ → Fin 3 → ℝ} {ρ : ℝ → ℂ} {x₀ : ℝ} (P : PoleChart W Λ c ρ x₀) :
    Nonempty (PoleChart (fun q i => -W q i) Λ c (fun x => -ρ x) x₀) :=
  ⟨{ Ψ := P.Ψ, mem := P.mem, smooth := P.smooth, det_pos := P.det_pos, target := P.target, axis := P.axis, curve := P.curve
     V := fun q i => -P.V q i
     contDiffOn := fun i => (P.contDiffOn i).neg
     pull := fun y hy h i => by
      rw [mul_neg, P.pull y hy h i, ← Finset.sum_neg_distrib]
      exact Finset.sum_congr rfl fun j _ => (mul_neg _ _).symm
     differentiableAt := fun y hy h i => (P.differentiableAt y hy h i).neg
     div_pull := fun y hy h => by rw [div_neg_field, div_neg_field, mul_neg, P.div_pull y hy h]
     bound := fun K hK hKS => by
      obtain ⟨C, hC⟩ := P.bound K hK hKS
      exact ⟨C, fun y hy h => ⟨fun i => by rw [norm_neg]; exact (hC y hy h).1 i, by rw [div_neg_field, norm_neg]; exact (hC y hy h).2⟩⟩
     a := fun x θ => -P.a x θ
     a_cont := P.a_cont.neg
     lim := fun x θ hx => (P.lim x θ hx).neg.congr fun r => by ring
     int := fun x hx => by rw [integral_neg, P.int x hx] }⟩

end QOU.HyperbolicVolume.Neumann
