import QOU.Transcendental.MassTheory.RootHalfTurn.ValLoop

/-!
# The Hecke monodromy of the roots of the colour cubic

Let `P(X, z) = X³ + (z+1)X² + (z²+z+1)X + (z³+z²+z+1)`, let `Δ` be its discriminant in `X`, let
`ρ : S₃ → A` be a representation in a complete normed algebra over the complex numbers, and let `κ`
be a complex number. On configurations of three points take the Knizhnik-Zamolodchikov connection
with residue `ρ` of the exchange of two points and coupling `κ`, and put `q = e^{2πiκ}`.
`hecke_monodromy` states for its pull-back along `z ↦ {roots of P(·, z)}`, with `Θ` the monodromy
representation of `π₁(ℂ ∖ {Δ = 0}, z)`:

1. `Θ(γ) = ρ(π) T(Γ)`, for the motion `Γ` of the roots along `γ`, from the order `x` to `x ∘ π`;
2. there is one unit `g` such that every `Θ(γ)` is `g f(g_b) g⁻¹`, where `b ∈ B₃` has the
   permutation of the motion and `f : H₃(q) → A` is an algebra map. So `Θ` factors through the
   braid group and the Hecke algebra;
3. let `Δ(z₀) = 0`. A loop that goes to `z₀` along any path, runs once counterclockwise around `z₀`
   on a small circle, and returns, acts by a conjugate of `f(g_1)`. So `(T - q)(T + q⁻¹) = 0`;
4. for `κ = 0` it acts as the exchange `ρ((i j))`, and `i, j` are the two roots that meet at `z₀`:
   their distance on the circle of radius `ε²` is at most `C ε`.

The `𝔰𝔩₂` connection on `(ℂ²)^{⊗3}` at `q₀ > 0` is the case `ρ = permRep`, the exchange of tensor
factors, and `κ = ln q₀ / (2πi)`, so that `q = q₀`.

-- Ref: [kohno1987] Kohno, Ann. Inst. Fourier 37 (1987), Theorem 1.2.8 and Remark 1.3.14.

Archimedean step: T1 hecke_monodromy
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open QOU.Mass.BraidPullback QOU.SchurWeyl QOU.MathlibExt.Braid
open QOU.HeckeTemperleyLieb.BraidedStrandAction (braidPerm)
open Complex _root_.KZHolonomy.LocalMonodromy
open QOU.Mass.ColourCubicRoots QOU.Brings.ColourCubicMorse _root_.KZHolonomy _root_.MathlibExt

/-- **The Hecke monodromy of the roots of the colour cubic.** The statement is explained at the head
of the file. -/
theorem hecke_monodromy {A : Type} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
    (ρ : Equiv.Perm (Fin 3) →* A) (κ : ℂ) {z : Base} {x : confSet 3} (hx : IsRoots x z) :
    ∃ (Θ : FundamentalGroup Base z →* Aˣ) (g : Aˣ)
      (f : Hecke ℂ (exp (θk κ)) (exp (θk κ))⁻¹ 2 →ₐ[ℂ] A),
      (∀ (γ : Path z z) (π : Equiv.Perm (Fin 3)) (Γ : Path x (permC π x)),
        (∀ t, IsRoots (Γ t) (γ t)) → Θ (FundamentalGroup.fromPath ⟦γ⟧) =
          permU ρ π * transp ρ κ 0 Γ) ∧
      (∀ γ : Path z z, ∃ b : BraidGroup 2,
        (∀ (π : Equiv.Perm (Fin 3)) (Γ : Path x (permC π x)),
          (∀ t, IsRoots (Γ t) (γ t)) → braidPerm 2 b = π) ∧
        (Θ (FundamentalGroup.fromPath ⟦γ⟧) : A) =
          g * f (toHecke (mul_inv_cancel₀ (exp_ne_zero (θk κ))) 2 b) * (g⁻¹ : Aˣ)) ∧
      ∀ z₀ : ℂ, Δ z₀ = 0 → ∃ C : ℝ, ∃ ε₀ > 0, ∀ ε : ℝ, 0 < ε → ε < ε₀ →
        ∃ (e : Base) (ℓ : Path e e),
          (∀ t : unitInterval,
            (ℓ t : ℂ) = z₀ + ε ^ 2 * Complex.exp (2 * Real.pi * Complex.I * (t : ℝ))) ∧
          ∀ δ : Path z e, ∃ T : A,
            (Θ (FundamentalGroup.fromPath ⟦(δ.trans ℓ).trans δ.symm⟧) : A) = T ∧
            (∃ h : Aˣ, T = h * f (Hecke.σ ℂ _ _ 2 0) * (h⁻¹ : Aˣ)) ∧
            (T - algebraMap ℂ A (exp (θk κ))) * (T + algebraMap ℂ A (exp (θk κ))⁻¹) = 0 ∧
            (κ = 0 → ∃ i j : Fin 3, i ≠ j ∧ T = ρ (Equiv.swap i j) ∧
              ∀ (y : confSet 3) (Γ : Path x y), (∀ t, IsRoots (Γ t) (δ t)) →
                ‖y.1 i - y.1 j‖ ≤ C * ε) := by
  obtain ⟨Θ, hΘ⟩ := exists_rep ρ κ 0 hx
  let α : Path (bp 1) x := PathConnectedSpace.somePath _ _
  refine ⟨Θ, transp ρ κ 0 α, heckeOfKZ (m := 1) ρ κ 0,
    fun γ π Γ h => hΘ γ _ ⟨π, Γ, h, rfl⟩, fun γ => ?_, fun z₀ hz₀ => ?_⟩
  · obtain ⟨_, π, Γ, h, rfl⟩ := exists_val ρ κ 0 hx γ
    obtain ⟨b, hb, hb'⟩ := exists_braid π α Γ
    refine ⟨b, fun π' Γ' h' => ?_, ?_⟩
    · obtain ⟨e, -⟩ := lift_homotopic (Path.Homotopic.refl γ) Γ Γ' h h'
      rw [hb, permC_injective x e]
    · rw [hΘ γ _ ⟨π, Γ, h, rfl⟩, hb' A ρ κ 0, ← kzBraidRep_eq]
      rfl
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
    refine ⟨_, ℓ, fun t => rfl, fun δ => ⟨_, rfl, ?_⟩⟩
    obtain ⟨y, Γ, hΓ⟩ := exists_lift δ hx
    have hy : IsRoots y (w 0) := by have := hΓ 1; rwa [Γ.target, δ.target] at this
    have hp : IsRoots (cfgC p) (w 0) := by have := hr' 0; rwa [r.source] at this
    obtain ⟨τ, rfl⟩ := exists_perm hp hy
    have hv := hΘ _ _ (val_loop ρ κ 0 r ℓ hr' δ τ Γ hΓ)
    obtain ⟨g, hg⟩ := monodromy_conj ρ κ 0 r
    have hσ : (kzBraidRep ρ κ 0 (σ (0 : Fin 2)) : A) =
        heckeOfKZ (m := 1) ρ κ 0 (Hecke.σ ℂ _ _ 2 0) := by rw [kzBraidRep_eq, toHecke_σ]
    have hg' : permU ρ (Equiv.swap 0 1) * transp ρ κ 0 (r.map continuous_cfgC) =
        g * kzBraidRep ρ κ 0 (σ (0 : Fin 2)) * g⁻¹ := Units.ext hg
    have hconj : ∃ h : Aˣ, Θ (FundamentalGroup.fromPath ⟦(δ.trans ℓ).trans δ.symm⟧) =
        h * kzBraidRep ρ κ 0 (σ (0 : Fin 2)) * h⁻¹ := by
      refine ⟨(transp ρ κ 0 Γ)⁻¹ * (permU ρ τ)⁻¹ * g, ?_⟩
      rw [hv, permU_mul, permU_mul, permU_inv]
      have := congrArg (fun u => (transp ρ κ 0 Γ)⁻¹ * (permU ρ τ)⁻¹ * u *
        permU ρ τ * transp ρ κ 0 Γ) hg'
      refine Eq.trans ?_ (this.trans ?_) <;> group
    obtain ⟨h, hh⟩ := hconj
    have hT := congrArg Units.val hh
    rw [Units.val_mul, Units.val_mul, hσ] at hT
    refine ⟨⟨h, hT⟩, ?_, fun h0 => ?_⟩
    · exact conj_quad (mul_inv_cancel₀ (exp_ne_zero (θk κ))) (heckeOfKZ (m := 1) ρ κ 0) hT
    · refine ⟨τ⁻¹ 0, τ⁻¹ 1, fun e => absurd (τ⁻¹.injective e) (by decide), ?_, fun y' Γ' h' => ?_⟩
      · have hs : τ⁻¹ * Equiv.swap 0 1 * τ = Equiv.swap (τ⁻¹ 0) (τ⁻¹ 1) := by
          rw [Equiv.mul_swap_eq_swap_mul, mul_assoc, inv_mul_cancel, mul_one]
        rw [hv, h0, transp_zero, transp_zero, hs, ← permU_val]
        congr 1
        group
      · obtain ⟨rfl, -⟩ := lift_homotopic (Path.Homotopic.refl δ) Γ Γ' hΓ h'
        have e : ∀ i, (permC τ (cfgC p)).1 (τ⁻¹ i) = cfg p i := fun i => by
          change cfg p (τ (τ⁻¹ i)) = _; simp
        rw [e, e, norm_sub_rev]
        exact hC

end QOU.Mass.RootHalfTurn
