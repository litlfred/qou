import QOU.Transcendental.MassTheory.RootHalfTurn.BranchLoop

/-!
# The Hecke monodromy of the roots of the colour cubic

Let `P(X, z) = X³ + (z+1)X² + (z²+z+1)X + (z³+z²+z+1)` and let `Δ` be its discriminant in `X`. Over
`ℂ ∖ {Δ = 0}` the three roots of `P(·, z)` are distinct. `hecke_monodromy` states that there is a
homomorphism `β : π₁(ℂ ∖ {Δ = 0}, z) → B₃`, the braid of the roots, with these properties.

1. The permutation of the braid `β γ` is the permutation of the roots along `γ`.
2. Let `Δ(z₀) = 0`. Take a loop that goes to `z₀` along any path, runs once counterclockwise around
   `z₀` on a circle of small radius `ε²`, and returns. Its braid is a conjugate of `σ₀`, and it
   exchanges two roots, whose distance at the start of the circle is at most `C ε`.
3. Let `ρ : S₃ → A` be a representation in a complete normed algebra over the complex numbers, let
   `κ` be a complex number and `q = e^{2πiκ}`. Take the Knizhnik-Zamolodchikov connection with
   residue `ρ` of the exchange of two points and coupling `κ`, and let `Θ` be the monodromy
   representation of its pull-back along `z ↦ {roots of P(·, z)}`. Then `Θ(γ) = g f(g_{β γ}) g⁻¹` for
   a unit `g` and an algebra map `f : H₃(q) → A`, which do not depend on `γ`. So `Θ` factors through
   `β` and through the Hecke algebra. In the proof `f` is `heckeOfKZ` and `g` is the transport from
   the base configuration to the roots at `z` (`IsBraidOfRoots`).
4. For a loop as in 2, `T = Θ(γ)` is a conjugate of `f(g_1)`, and `(T - q)(T + q⁻¹) = 0`.
5. For `κ = 0`, `Θ(γ)` is `ρ` of the permutation of the roots.

The `𝔰𝔩₂` connection on `(ℂ²)^{⊗3}` at `q₀ > 0` is the case `ρ = permRep`, the exchange of tensor
factors, and `κ = ln q₀ / (2πi)`, so that `q = q₀`.

-- Ref: [kohno1987] Kohno, Ann. Inst. Fourier 37 (1987), Theorem 1.2.8 and Remark 1.3.14.

Archimedean step: T1 hecke_monodromy
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open QOU.Mass.BraidPullback QOU.SchurWeyl QOU.MathlibExt.Braid
open QOU.HeckeTemperleyLieb.BraidedStrandAction (braidPerm braidPerm_σ)
open Complex _root_.KZHolonomy.LocalMonodromy
open QOU.Mass.ColourCubicRoots QOU.Brings.ColourCubicMorse _root_.KZHolonomy _root_.MathlibExt

/-- **The Hecke monodromy of the roots of the colour cubic.** The statement is explained at the head
of the file. -/
theorem hecke_monodromy {z : Base} {x : confSet 3} (hx : IsRoots x z) :
    ∃ β : FundamentalGroup Base z →* BraidGroup 2,
      (∀ (γ : Path z z) (π : Equiv.Perm (Fin 3)) (Γ : Path x (permC π x)),
        (∀ t, IsRoots (Γ t) (γ t)) → braidPerm 2 (β (FundamentalGroup.fromPath ⟦γ⟧)) = π) ∧
      (∀ z₀ : ℂ, Δ z₀ = 0 → ∃ C : ℝ, ∃ ε₀ > 0, ∀ ε : ℝ, 0 < ε → ε < ε₀ →
        ∃ (e : Base) (ℓ : Path e e),
          (∀ t : unitInterval,
            (ℓ t : ℂ) = z₀ + ε ^ 2 * Complex.exp (2 * Real.pi * Complex.I * (t : ℝ))) ∧
          ∀ δ : Path z e,
            (∃ b : BraidGroup 2,
              β (FundamentalGroup.fromPath ⟦(δ.trans ℓ).trans δ.symm⟧) = b * σ 0 * b⁻¹) ∧
            ∃ i j : Fin 3, i ≠ j ∧
              braidPerm 2 (β (FundamentalGroup.fromPath ⟦(δ.trans ℓ).trans δ.symm⟧)) =
                Equiv.swap i j ∧
              ∀ (y : confSet 3) (Γ : Path x y), (∀ t, IsRoots (Γ t) (δ t)) →
                ‖y.1 i - y.1 j‖ ≤ C * ε) ∧
      ∀ (A : Type) [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
        (ρ : Equiv.Perm (Fin 3) →* A) (κ : ℂ),
        ∃ (Θ : FundamentalGroup Base z →* Aˣ) (g : Aˣ)
          (f : Hecke ℂ (exp (θk κ)) (exp (θk κ))⁻¹ 2 →ₐ[ℂ] A),
          (∀ (γ : Path z z) (π : Equiv.Perm (Fin 3)) (Γ : Path x (permC π x)),
            (∀ t, IsRoots (Γ t) (γ t)) → Θ (FundamentalGroup.fromPath ⟦γ⟧) =
              permU ρ π * transp ρ κ 0 Γ) ∧
          (∀ p, (Θ p : A) =
            g * f (toHecke (mul_inv_cancel₀ (exp_ne_zero (θk κ))) 2 (β p)) * (g⁻¹ : Aˣ)) ∧
          (∀ p (b : BraidGroup 2), β p = b * σ 0 * b⁻¹ →
            (∃ h : Aˣ, (Θ p : A) = h * f (Hecke.σ ℂ _ _ 2 0) * (h⁻¹ : Aˣ)) ∧
            ((Θ p : A) - algebraMap ℂ A (exp (θk κ))) *
              ((Θ p : A) + algebraMap ℂ A (exp (θk κ))⁻¹) = 0) ∧
          (κ = 0 → ∀ p, (Θ p : A) = ρ (braidPerm 2 (β p))) := by
  let α : Path (bp 1) x := PathConnectedSpace.somePath _ _
  obtain ⟨β, hβ⟩ := exists_braid_hom hx α
  refine ⟨β, fun γ π Γ h => (hβ γ π Γ h).1, fun z₀ hz₀ => ?_, fun A _ _ _ ρ κ => ?_⟩
  · obtain ⟨C, ε₀, hε₀, H⟩ := exists_root_path hz₀
    refine ⟨C, ε₀, hε₀, fun ε h1 h2 => ?_⟩
    obtain ⟨p, r, hC, hr⟩ := H ε h1 h2
    let w : unitInterval → ℂ := fun t =>
      z₀ + ε ^ 2 * Complex.exp (2 * Real.pi * Complex.I * (t : ℝ))
    have hr' : ∀ t, IsRoots (cfgC (r t)) (w t) := fun t X => hr t X
    have hw1 : w 1 = w 0 := by simp [w, Complex.exp_two_pi_mul_I]
    let ℓ : Path (⟨w 0, disc_ne (cfgC (r 0)).2 (hr' 0)⟩ : Base) ⟨w 0, disc_ne (cfgC (r 0)).2 (hr' 0)⟩ :=
      { toFun := fun t => ⟨w t, disc_ne (cfgC (r t)).2 (hr' t)⟩
        continuous_toFun := by refine Continuous.subtype_mk ?_ _; fun_prop
        source' := rfl
        target' := Subtype.ext hw1 }
    refine ⟨_, ℓ, fun t => rfl, fun δ => ?_⟩
    obtain ⟨y, Γ, hΓ⟩ := exists_lift δ hx
    have hy : IsRoots y (w 0) := by have := hΓ 1; rwa [Γ.target, δ.target] at this
    have hp : IsRoots (cfgC p) (w 0) := by have := hr' 0; rwa [r.source] at this
    obtain ⟨τ, rfl⟩ := exists_perm hp hy
    obtain ⟨h3, h4⟩ := braid_loop hβ r ℓ hr' δ τ Γ hΓ
    refine ⟨h3, τ⁻¹ 0, τ⁻¹ 1, fun e => absurd (τ⁻¹.injective e) (by decide), h4,
      fun y' Γ' h' => ?_⟩
    obtain ⟨rfl, -⟩ := lift_homotopic (Path.Homotopic.refl δ) Γ Γ' hΓ h'
    have e : ∀ i, (permC τ (cfgC p)).1 (τ⁻¹ i) = cfg p i := fun i => by
      change cfg p (τ (τ⁻¹ i)) = _; simp
    rw [e, e, norm_sub_rev]
    exact hC
  · have hqi := mul_inv_cancel₀ (exp_ne_zero (θk κ))
    let g := transp ρ κ 0 α
    let f := heckeOfKZ (m := 1) ρ κ 0
    let Θ : FundamentalGroup Base z →* Aˣ :=
      (MulAut.conj g).toMonoidHom.comp ((kzBraidRep ρ κ 0).comp β)
    have hΘ : ∀ p, Θ p = g * kzBraidRep ρ κ 0 (β p) * g⁻¹ := fun p => rfl
    have hΘ' : ∀ p, (Θ p : A) = g * f (toHecke hqi 2 (β p)) * (g⁻¹ : Aˣ) := fun p => by
      rw [hΘ, Units.val_mul, Units.val_mul, kzBraidRep_eq]
    refine ⟨Θ, g, f, fun γ π Γ h => ((hβ γ π Γ h).2 A ρ κ 0).symm, hΘ', fun p b hb => ?_,
      fun h0 p => ?_⟩
    · have hT : (Θ p : A) = (g * kzBraidRep ρ κ 0 b : Aˣ) * f (Hecke.σ ℂ _ _ 2 0) *
          ((g * kzBraidRep ρ κ 0 b)⁻¹ : Aˣ) := by
        have hσ : f (Hecke.σ ℂ _ _ 2 0) = kzBraidRep ρ κ 0 (σ (0 : Fin 2)) := by
          rw [kzBraidRep_eq, toHecke_σ]
        rw [hσ, ← Units.val_mul, ← Units.val_mul, hΘ, hb, map_mul, map_mul, map_inv]
        congr 1
        group
      exact ⟨⟨_, hT⟩, conj_quad hqi f hT⟩
    · obtain ⟨γ, rfl⟩ := exists_loop p
      obtain ⟨_, π, Γ, h, -⟩ := exists_val ρ κ 0 hx γ
      rw [(hβ γ π Γ h).1, hΘ, ← (hβ γ π Γ h).2 A ρ κ 0, h0, transp_zero, mul_one, permU_val]

end QOU.Mass.RootHalfTurn
