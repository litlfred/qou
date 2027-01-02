/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.FluidDynamics.FrozenVortex.ParticlesDistinct
import QOU.Transcendental.FluidDynamics.FrozenVortex.VortexLines

/-!
# Helmholtz's theorem on vortex lines, all items

One statement for `prop:vortex-lines-move-with-the-fluid`: the transport of `ω / ρ`, of vortex lines
and of links, the invertibility of the flow and of its derivative, and the invariance
of the vorticity form in a normed space.

Archimedean step: T3 vortex_lines_move
-/

namespace QOU.FluidDynamics.FrozenVortex

universe u

open Set

/-- **Vortex lines move with an ideal fluid.** (1) `ω / ρ` is carried by the flow. (2) Vortex lines go
to vortex lines. (3) The flow moves a compact set by an ambient isotopy. (4) The flow is injective, and
its derivative is bijective at every point. (5) In every real normed space, with a symmetric continuous bilinear form in place
of the scalar product, the form `Ω` built from the derivative of the velocity is constant along the flow. -/
theorem vortex_lines_move {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) (h0 : (0 : ℝ) ∈ I)
    {φ V : ℝ × (Fin 3 → ℝ) → Fin 3 → ℝ} {ρ h : ℝ × (Fin 3 → ℝ) → ℝ}
    (hφ : ∀ t ∈ I, ∀ y, ContDiffAt ℝ 2 φ (t, y)) (hV : ∀ t ∈ I, ∀ y, ContDiffAt ℝ 2 V (t, y))
    (hh : ∀ t ∈ I, ∀ y, ContDiffAt ℝ 2 h (t, y)) (hρ : ∀ t ∈ I, ∀ y, DifferentiableAt ℝ ρ (t, y))
    (pos : ∀ t ∈ I, ∀ y, ρ (t, y) ≠ 0) (start : ∀ y, φ (0, y) = y)
    (flow : ∀ t ∈ I, ∀ y, fderiv ℝ φ (t, y) (1, 0) = V (t, φ (t, y)))
    (euler : ∀ t ∈ I, ∀ y i, fderiv ℝ V (t, y) (1, V (t, y)) i
      = -fderiv ℝ h (t, y) (0, Pi.single i 1))
    (mass : ∀ t ∈ I, ∀ y,
      fderiv ℝ ρ (t, y) (1, V (t, y)) + ρ (t, y) * divergence (table V (t, y)) = 0) :
    (∀ t ∈ I, ∀ x, (ρ (t, φ (t, x)))⁻¹ • vorticity V (t, φ (t, x)) =
      fderiv ℝ φ (t, x) (0, (ρ (0, x))⁻¹ • vorticity V (0, x))) ∧
    (∀ t ∈ I, ∀ (γ : ℝ → Fin 3 → ℝ) (s : ℝ),
      HasDerivAt γ ((ρ (0, γ s))⁻¹ • vorticity V (0, γ s)) s →
      HasDerivAt (fun r => φ (t, γ r))
        ((ρ (t, φ (t, γ s)))⁻¹ • vorticity V (t, φ (t, γ s))) s) ∧
    (∀ (a b : ℝ) (hab : (0 : ℝ) ∈ Icc a b), Icc a b ⊆ I → ∀ S : Set (Fin 3 → ℝ), IsCompact S →
      ∃ Ψ : Icc a b → (Fin 3 → ℝ) ≃ₜ (Fin 3 → ℝ),
        Continuous (fun p : Icc a b × (Fin 3 → ℝ) => Ψ p.1 p.2) ∧ (∀ x, Ψ ⟨0, hab⟩ x = x) ∧
        ∀ s : Icc a b, ∀ x ∈ S, Ψ s x = φ (s, x)) ∧
    (∀ t ∈ I, Function.Injective (fun x => φ (t, x)) ∧
      ∀ x, Function.Bijective fun a : Fin 3 → ℝ => fderiv ℝ φ (t, x) (0, a)) ∧
    ∀ {E : Type u} [NormedAddCommGroup E] [NormedSpace ℝ E] (B : E →L[ℝ] E →L[ℝ] ℝ),
      (∀ a b, B a b = B b a) → ∀ (ψ W : ℝ × E → E) (g : ℝ × E → ℝ),
      (∀ t ∈ I, ∀ y, ContDiffAt ℝ 2 ψ (t, y)) → (∀ t ∈ I, ∀ y, ContDiffAt ℝ 2 W (t, y)) →
      (∀ t ∈ I, ∀ y, ContDiffAt ℝ 2 g (t, y)) →
      (∀ t ∈ I, ∀ y, fderiv ℝ ψ (t, y) (1, 0) = W (t, ψ (t, y))) →
      (∀ t ∈ I, ∀ y c, B (fderiv ℝ W (t, y) (1, W (t, y))) c = -fderiv ℝ g (t, y) (0, c)) →
      ∀ s ∈ I, ∀ t ∈ I, ∀ x a b,
        vform B W (t, ψ (t, x)) (fderiv ℝ ψ (t, x) (0, a)) (fderiv ℝ ψ (t, x) (0, b)) =
          vform B W (s, ψ (s, x)) (fderiv ℝ ψ (s, x) (0, a)) (fderiv ℝ ψ (s, x) (0, b)) := by
  have hφ1 : ∀ t ∈ I, ∀ y, DifferentiableAt ℝ φ (t, y) := fun t ht y =>
    (hφ t ht y).differentiableAt two_ne_zero
  have hV1 : ∀ t ∈ I, ∀ y, ContDiffAt ℝ 1 V (t, y) := fun t ht y => (hV t ht y).of_le one_le_two
  refine ⟨fun t ht x => ?_, fun t ht γ s hγ =>
    vortexLine_flow hI hc h0 hφ hV hh hρ pos start flow euler mass ht hγ,
    fun a b hab sub S hS => link_isotopy hφ1 hV1 start flow hab sub hS, fun t ht =>
    ⟨fun x y hxy => particles_distinct hc h0 hφ1 hV1 start flow ht hxy, fun x => ?_⟩,
    fun B hB ψ W g h1 h2 h3 h4 h5 s hs t ht x a b =>
      vform_flow hB hI hc h1 h2 h3 h4 h5 hs ht x a b⟩
  · have k := vorticity_flow hI hc h0 hφ hV hh hρ start flow euler mass ht x
    have e : ((0 : ℝ), (ρ (0, x))⁻¹ • vorticity V (0, x)) =
        (ρ (0, x))⁻¹ • ((0 : ℝ), vorticity V (0, x)) := by simp
    rw [e, map_smul, inv_smul_eq_iff₀ (pos t ht _), smul_comm, ← k, inv_smul_smul₀ (pos 0 h0 _)]
  · have id0 : ∀ a, fderiv ℝ φ (0, x) (0, a) = a := by
      intro a
      have l : HasFDerivAt (fun y : Fin 3 → ℝ => ((0 : ℝ), y))
          ((0 : (Fin 3 → ℝ) →L[ℝ] ℝ).prod (ContinuousLinearMap.id ℝ (Fin 3 → ℝ))) x :=
        (hasFDerivAt_const (0 : ℝ) x).prodMk (hasFDerivAt_id x)
      have e : HasFDerivAt (fun y : Fin 3 → ℝ => φ (0, y)) _ x :=
        (hφ1 0 h0 x).hasFDerivAt.comp x l
      have e' : HasFDerivAt (fun y : Fin 3 → ℝ => φ (0, y))
          (ContinuousLinearMap.id ℝ (Fin 3 → ℝ)) x := by
        simp only [start]; exact hasFDerivAt_id x
      simpa using congrArg (fun L => L a) (e.unique e')
    let D : (Fin 3 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ) :=
      (fderiv ℝ φ (t, x)).toLinearMap ∘ₗ LinearMap.inr ℝ ℝ (Fin 3 → ℝ)
    have hD : Function.Injective D := by
      refine (injective_iff_map_eq_zero D).2 fun a ha => ?_
      have ha' : fderiv ℝ φ (t, x) (0, a) = 0 := ha
      have vol : ∀ b c, triple a b c = 0 := fun b c => by
        have := mass_flow hI hc hφ (fun t ht y => (hV t ht y).differentiableAt two_ne_zero) hρ flow
          mass h0 ht x a b c
        rw [id0, id0, id0, start, ha'] at this
        refine (mul_eq_zero.1 (this.symm.trans ?_)).resolve_left (pos 0 h0 x)
        simp [triple, dot]
      funext i
      fin_cases i
      · simpa [triple, dot, cross] using vol (Pi.single 1 1) (Pi.single 2 1)
      · simpa [triple, dot, cross] using vol (Pi.single 2 1) (Pi.single 0 1)
      · simpa [triple, dot, cross] using vol (Pi.single 0 1) (Pi.single 1 1)
    exact ⟨hD, LinearMap.injective_iff_surjective.1 hD⟩

end QOU.FluidDynamics.FrozenVortex
