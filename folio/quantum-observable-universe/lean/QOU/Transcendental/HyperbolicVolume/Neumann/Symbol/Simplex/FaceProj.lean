import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.FaceIntProj
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.FluxSimplex
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Edge.ThetaReparam

/-!
# The term of a face, for a projective change of the parameters

Archimedean step: T3 faceTerm_proj
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.CornerSimplex
open MeasureTheory Set ExtendedBloch
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {A : Type*}

/-- **The term of a face does not change** when the parameters change by a projective map. -/
theorem faceTerm_proj {w : Fin 3 → ℝ} (hw : ∀ i, 0 < w i) {x : A → Fin 2 → ℂ} {c : A → A → ℂ} {B : (Fin 2 → ℝ) → SL2C}
    {l : A → (Fin 2 → ℝ) → ℂ} {a b d : A}
    (hB : ∀ r ∈ corner ℝ 2 \ {0}, (∀ i j, DifferentiableAt ℝ (fun q => B q i j) r) ∧ DifferentiableAt ℝ (l a) r)
    {V : Set (Fin 2 → ℝ)} (hV : IsOpen V) (hS : ∀ t ∈ Icc (0 : ℝ) 1, ![1 - t, t] ∈ V) (ha : ContDiffOn ℝ 1 (l a) V) (hb : ContDiffOn ℝ 1 (l b) V) :
    faceTerm x c (fun r => B (proj w r)) (fun i r => l i (proj w r)) a b d = faceTerm x c B l a b d := by
  have h1 : proj w ![0, 1] = ![0, 1] := by
    funext j; fin_cases j
    · simp [proj]
    · simp [proj, projDen, (hw 2).ne']
  obtain ⟨hD, hθ⟩ := integral_theta_reparam (hw 1) (hw 2)
  have hpτ : ∀ t ∈ Icc (0 : ℝ) 1, proj w ![1 - t, t] = ![1 - edgeProj (w 1) (w 2) t, edgeProj (w 1) (w 2) t] := fun t ht => by
    have h := (hD t ht).1.ne'
    have e : projDen w ![1 - t, t] = w 1 * (1 - t) + w 2 * t := by simp [projDen]
    funext j; fin_cases j
    · show w 1 * (1 - t) / projDen w ![1 - t, t] = 1 - w 2 * t / (w 1 * (1 - t) + w 2 * t)
      rw [e, eq_sub_iff_add_eq, ← add_div, div_self h]
    · show w 2 * t / projDen w ![1 - t, t] = w 2 * t / (w 1 * (1 - t) + w 2 * t)
      rw [e]
  let φ : ℝ → Fin 2 → ℝ := fun t => ![1 - t, t]
  have hφ : ContDiff ℝ 1 φ := contDiff_pi.2 fun j => by
    fin_cases j
    exacts [contDiff_const.sub contDiff_id, contDiff_id]
  have hc : ∀ {k : (Fin 2 → ℝ) → ℂ}, ContDiffOn ℝ 1 k V → ContDiffOn ℝ 1 (fun t => k (φ t)) (φ ⁻¹' V) := fun hk => hk.comp hφ.contDiffOn fun t ht => ht
  have h2 : edgeInt (fun r => l a (proj w r)) (fun r => l b (proj w r)) = edgeInt (l a) (l b) :=
    hθ (f := fun t => l a (φ t)) (g := fun t => l b (φ t)) (hV.preimage hφ.continuous) hS (hc ha) (hc hb) (fun t ht => congrArg (l a) (hpτ t ht))
      fun t ht => congrArg (l b) (hpτ t ht)
  simp only [faceTerm, faceInt_proj hw hB, h1, h2]

end QOU.HyperbolicVolume.Neumann
