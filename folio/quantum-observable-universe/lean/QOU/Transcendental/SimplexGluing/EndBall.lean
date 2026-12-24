import QOU.Transcendental.SimplexGluing.EndFold
import QOU.Transcendental.SimplexGluing.EndRects

/-!
# SimplexGluing: a folded triangulated surface bounds a ball without two arcs

* `EndCyl`: the cylinder `ℝ / ℤ × (-1, 1)` without two points. This is a sphere without four points.
* `EndArcs`: the cylinder times `[0, 1]`, without two strands that start at the same point of the bottom.
* `EndBall r`: `EndArcs` with the bottom folded by the reflection `(t, u) ↦ (t, -u)`, and with the relation `r` on
  the top. Without a relation on the top, this is a ball without two arcs.
* `exists_end_ball`: a surface `Z` that is triangulated by four triangles, with a folding that has the normal form
  `endFun` after the triangles and the vertices are renamed. Then `Z × [0, 1]` with the bottom folded is `EndBall r`,
  and the top goes to the top.

Archimedean step: T3 `exists_end_ball`
-/

set_option autoImplicit false

open Set Topology

namespace QOU.Core.SimplexGluing

/-- A cylinder without two points. -/
abbrev EndCyl : Type := {c : AddCircle (1 : ℝ) × ℝ // (-1 < c.2 ∧ c.2 < 1) ∧
  c ≠ (((9 / 32 : ℝ) : AddCircle (1 : ℝ)), 9 / 32) ∧ c ≠ (((-(1 / 16) : ℝ) : AddCircle (1 : ℝ)), -(1 / 16))}

/-- A cylinder times an interval, without two strands that start at the same point of the bottom. -/
abbrev EndArcs : Type := {x : (AddCircle (1 : ℝ) × ℝ) × ℝ // (0 ≤ x.2 ∧ x.2 ≤ 1) ∧ (-1 < x.1.2 ∧ x.1.2 < 1) ∧
  x.1 ≠ (((9 * x.2 / 32 : ℝ) : AddCircle (1 : ℝ)), 9 * x.2 / 32) ∧
  x.1 ≠ (((-(x.2 / 16) : ℝ) : AddCircle (1 : ℝ)), -(x.2 / 16))}

/-- The bottom is folded by a reflection, and the top has the relation `r`. -/
abbrev EndBall (r : EndCyl → EndCyl → Prop) : Type := Quot fun x y : EndArcs =>
  (y.1.1 = (x.1.1.1, -x.1.1.2) ∧ x.1.2 = 0 ∧ y.1.2 = 0) ∨
    ((∃ c c', r c c' ∧ x.1.1 = c.1 ∧ y.1.1 = c'.1) ∧ x.1.2 = 1 ∧ y.1.2 = 1)

/-- **A folded triangulated surface bounds a ball without two arcs.** -/
theorem exists_end_ball {Z : Type*} [TopologicalSpace Z] {μ : Fin 4 → Point (Fin 3) ℝ 2 → Z} (hμ : IsMarked μ)
    {e₀ : Fin 4 → Fin 3 → Fin 4 × Equiv.Perm (Fin 3)} (rμ : Respects ℝ (Glue.ofFun e₀) μ)
    (pμ : ∀ s, IsProperMap (μ s)) {π : Equiv.Perm (Fin 4)} {ρ τ : Fin 4 → Equiv.Perm (Fin 3)} {φ : Fin 4 → Fin 4}
    (h : ∀ s, (∀ k, e₀ (π s) (ρ s k) = (π (endFun s k).1, ρ (endFun s k).1 * (endFun s k).2 * (ρ s)⁻¹)) ∧
      φ (π s) = π (s + 2) ∧ τ (π s) * ρ s = ρ (s + 2)) :
    ∃ f : Z ≃ EndCyl, Continuous f ∧ Continuous f.symm ∧ ∀ r₁ : Z → Z → Prop,
      ∃ e : Folded (fun _ => (1 : ℝ)) (foldOf μ φ fun s a => a.map (τ s)) r₁ ≃
          EndBall fun c c' => r₁ (f.symm c) (f.symm c'),
        Continuous e ∧ Continuous e.symm ∧ ∀ z h h', e (Quot.mk _ ⟨(z, 1), h⟩) = Quot.mk _ ⟨((f z).1, 1), h'⟩ := by
  have hν := (hμ.reindex π).relab ρ
  have rν := rμ.rename fun s => (h s).1
  have cm : ∀ σ : Equiv.Perm (Fin 3), Continuous fun a : Point (Fin 3) ℝ 2 => a.map σ := fun σ =>
    continuous_induced_rng.2 (continuous_pi fun i => (continuous_apply (σ.symm i)).comp continuous_induced_dom)
  have pν : ∀ s, IsProperMap fun a : Point (Fin 3) ℝ 2 => μ (π s) (a.map (ρ s)) := fun s => by
    let i : Point (Fin 3) ℝ 2 ≃ₜ Point (Fin 3) ℝ 2 := ⟨⟨fun a => a.map (ρ s), fun a => a.map (ρ s)⁻¹,
      fun a => Point.ext (funext fun i => congrArg a.coord ((ρ s).symm_apply_apply i)),
      fun a => Point.ext (funext fun i => congrArg a.coord ((ρ s).apply_symm_apply i))⟩, cm _, cm _⟩
    exact (pμ (π s)).comp i.isProperMap
  obtain ⟨G, cG, hG, hcov, hglue, hinj, hr⟩ := exists_end_rects hν rν pν
  refine exists_folded_end cG hG hcov hglue hinj fun z z' => Iff.trans ?_ (hr z z').symm
  have mm : ∀ (a : Point (Fin 3) ℝ 2) s, (a.map (ρ s)).map (τ (π s)) = a.map (ρ (s + 2)) := fun a s => by
    rw [← (h s).2.2]; rfl
  constructor
  · rintro ⟨t, a, rfl, rfl⟩
    obtain ⟨s, rfl⟩ := π.surjective t
    have e : (a.map (ρ s)⁻¹).map (ρ s) = a :=
      Point.ext (funext fun i => congrArg a.coord ((ρ s).apply_symm_apply i))
    refine ⟨s, a.map (ρ s)⁻¹, by rw [e], ?_⟩
    rw [(h s).2.1, ← mm (a.map (ρ s)⁻¹) s, e]
  · rintro ⟨s, a, rfl, rfl⟩
    exact ⟨π s, a.map (ρ s), rfl, by rw [(h s).2.1]; exact (congrArg _ (mm a s)).symm⟩

end QOU.Core.SimplexGluing
