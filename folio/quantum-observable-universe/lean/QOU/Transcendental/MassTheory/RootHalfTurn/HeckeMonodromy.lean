import QOU.MassTheory.BraidPullbackHecke
import QOU.Transcendental.MassTheory.KohnoAssembly.KzConjJimboPos
import QOU.Transcendental.MassTheory.KZHolonomy.ConfConnected
import QOU.Transcendental.MassTheory.RootHalfTurn.BraidImage
import QOU.Transcendental.MassTheory.RootHalfTurn.RootPath
import QOU.Transcendental.MassTheory.RootHalfTurn.Representation

/-!
# The Hecke monodromy of the roots of the colour cubic

Let `P(X, z) = X³ + (z+1)X² + (z²+z+1)X + (z³+z²+z+1)`, let `Δ` be its discriminant in `X`, and let
`q₀ > 0`. On configurations of three points take the `𝔰𝔩₂` Knizhnik-Zamolodchikov connection with
values in `(ℂ²)^{⊗3}`, in the normalisation with the exchange of two factors as residue, at the
coupling `κ = ln q₀ / (2πi)`. `hecke_monodromy` states for its pull-back along
`z ↦ {roots of P(·, z)}`, with `Θ` the monodromy representation of `π₁(ℂ ∖ {Δ = 0}, z)`:

1. `Θ(γ) = ρ(π) T(Γ)`, for the motion `Γ` of the roots along `γ`, from the order `x` to `x ∘ π`;
2. there is one unit `g` such that every `Θ(γ)` is `g f(g_b) g⁻¹`, where `b ∈ B₃` has the
   permutation of the motion and `f : H₃(q₀) → End((ℂ²)^{⊗3})` is an algebra map. So `Θ` factors
   through the braid group and the Hecke algebra;
3. let `Δ(z₀) = 0`. A loop that goes to `z₀` along any path, runs once counterclockwise around `z₀`
   on a small circle, and returns, acts by a conjugate of `f(g_1)`. So `(T - q₀)(T + q₀⁻¹) = 0`;
4. for `q₀ = 1` it acts as the exchange of two tensor factors `i, j`, and these are the two roots
   that meet at `z₀`: their distance on the circle of radius `ε²` is at most `C ε`.

-- Ref: [kohno1987] Kohno, Ann. Inst. Fourier 37 (1987), Theorem 1.2.8 and Remark 1.3.14.

Archimedean step: T1 hecke_monodromy
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open QOU.Mass.KohnoAssembly QOU.Mass.BraidPullback QOU.SchurWeyl QOU.MathlibExt.Braid
open QOU.HeckeTemperleyLieb.BraidedStrandAction (braidPerm)
open QOU.Brings.ColourCubicMorse _root_.KZHolonomy _root_.MathlibExt

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

/-- The endomorphisms of `(ℂ²)^{⊗3}`. -/
abbrev End3 : Type := Matrix (Fin (2 + 1) → Fin 2) (Fin (2 + 1) → Fin 2) ℂ

/-- The permutation of the tensor factors. -/
def perm3 : Equiv.Perm (Fin 3) →* End3 := permRep (R := ℂ) (k := 2 + 1)

/-- The KZ representation is the Hecke representation on braids. -/
lemma kzBraidRep_eq (t : ℝ) (b : BraidGroup 2) :
    (kzBraidRep perm3 (kappa t) 0 b : End3) =
      kzHeckeRep 2 0 t (toHecke (mul_inv_cancel₀ (qOf_ne_zero t)) 2 b) := by
  have h : kzBraidRep perm3 (kappa t) 0 =
      (Units.map (kzHeckeRep 2 0 t : Hecke ℂ (qOf t) (qOf t)⁻¹ 2 →* End3)).comp
        (toHecke (mul_inv_cancel₀ (qOf_ne_zero t)) 2) := by
    refine PresentedGroup.ext fun j => Units.ext ?_
    change (kzBraidRep perm3 (kappa t) 0 (σ j) : End3) =
      kzHeckeRep 2 0 t (toHecke (mul_inv_cancel₀ (qOf_ne_zero t)) 2 (σ j))
    rw [toHecke_σ, kzHeckeRep_σ, show kzScale 0 t = 1 by simp [kzScale], one_smul]
    rfl
  exact congrArg Units.val (DFunLike.congr_fun h b)

lemma cfgC_shift (p : Near) : cfgC (shift p) = permC (Equiv.swap 0 1) (cfgC p) :=
  Subtype.ext (cfg_add_pi _ _ _)

lemma permC_comp (π τ : Equiv.Perm (Fin 3)) (x : confSet 3) :
    permC τ (permC π x) = permC (π * τ) x := rfl

section Loop

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
variable (ρ : Equiv.Perm (Fin 3) →* A) (κ c : ℂ)

/-- **The value on a loop around a branch point.** Let `Γ` move the roots along `δ` from `x` to
`y = (cfg p) ∘ τ`, and let the loop `ℓ` move `cfg p` along `cfg ∘ r`. -/
lemma val_loop {z e : Base} {x : confSet 3} {p : Near} (r : Path p (shift p)) (ℓ : Path e e)
    (hr : ∀ t, IsRoots (cfgC (r t)) (ℓ t)) (δ : Path z e) (τ : Equiv.Perm (Fin 3))
    (Γ : Path x (permC τ (cfgC p))) (hΓ : ∀ t, IsRoots (Γ t) (δ t)) :
    Val ρ κ c x ((δ.trans ℓ).trans δ.symm)
      (permU ρ (τ⁻¹ * Equiv.swap 0 1 * τ) * ((permU ρ (τ⁻¹ * Equiv.swap 0 1 * τ))⁻¹ *
        (transp ρ κ c Γ)⁻¹ * permU ρ (τ⁻¹ * Equiv.swap 0 1 * τ) * ((permU ρ τ)⁻¹ *
          transp ρ κ c (r.map continuous_cfgC) * permU ρ τ) * transp ρ κ c Γ)) := by
  set π := τ⁻¹ * Equiv.swap 0 1 * τ with hπ
  have he : permC τ (cfgC (shift p)) = permC π (permC τ (cfgC p)) := by
    rw [cfgC_shift, permC_comp, permC_comp, hπ]; congr 2; group
  let L : Path (permC τ (cfgC p)) (permC π (permC τ (cfgC p))) :=
    ((r.map continuous_cfgC).map (permC τ).continuous).cast rfl he.symm
  let Γ' : Path (permC π x) (permC π (permC τ (cfgC p))) := Γ.map (permC π).continuous
  refine ⟨π, (Γ.trans L).trans Γ'.symm, fun t => ?_, ?_⟩
  · rw [Path.trans_apply, Path.trans_apply]
    split_ifs
    · rw [Path.trans_apply, Path.trans_apply]
      split_ifs
      · exact hΓ _
      · exact isRoots_perm (hr _) τ
    · exact isRoots_perm (hΓ _) π
  · have e1 : transp ρ κ c L = _ := transp_perm ρ κ c τ (r.map continuous_cfgC)
    have e2 : transp ρ κ c Γ' = _ := transp_perm ρ κ c π Γ
    have e3 : transp ρ κ c Γ'.symm = (transp ρ κ c Γ')⁻¹ := by
      unfold transp; rw [LocalCocycle.transport_symm, MulOpposite.unop_inv]
    rw [transp_trans, transp_trans, e3, e1, e2]
    group

end Loop

theorem hecke_monodromy {q₀ : ℝ} (hq : 0 < q₀) {z : Base} {x : confSet 3} (hx : IsRoots x z) :
    ∃ (Θ : FundamentalGroup Base z →* End3ˣ) (g : End3ˣ)
      (f : Hecke ℂ (qOf (Real.log q₀)) (qOf (Real.log q₀))⁻¹ 2 →ₐ[ℂ] End3),
      (∀ (γ : Path z z) (π : Equiv.Perm (Fin 3)) (Γ : Path x (permC π x)),
        (∀ t, IsRoots (Γ t) (γ t)) → Θ (FundamentalGroup.fromPath ⟦γ⟧) =
          permU perm3 π * transp perm3 (kappa (Real.log q₀)) 0 Γ) ∧
      (∀ γ : Path z z, ∃ b : BraidGroup 2,
        (∀ (π : Equiv.Perm (Fin 3)) (Γ : Path x (permC π x)),
          (∀ t, IsRoots (Γ t) (γ t)) → braidPerm 2 b = π) ∧
        (Θ (FundamentalGroup.fromPath ⟦γ⟧) : End3) =
          g * f (toHecke (mul_inv_cancel₀ (qOf_ne_zero (Real.log q₀))) 2 b) * (g⁻¹ : End3ˣ)) ∧
      ∀ z₀ : ℂ, Δ z₀ = 0 → ∃ C : ℝ, ∃ ε₀ > 0, ∀ ε : ℝ, 0 < ε → ε < ε₀ →
        ∃ (e : Base) (ℓ : Path e e),
          (∀ t : unitInterval,
            (ℓ t : ℂ) = z₀ + ε ^ 2 * Complex.exp (2 * Real.pi * Complex.I * (t : ℝ))) ∧
          ∀ δ : Path z e, ∃ T : End3,
            (Θ (FundamentalGroup.fromPath ⟦(δ.trans ℓ).trans δ.symm⟧) : End3) = T ∧
            (∃ h : End3ˣ, T = h * f (Hecke.σ ℂ _ _ 2 0) * (h⁻¹ : End3ˣ)) ∧
            (T - algebraMap ℂ End3 q₀) * (T + algebraMap ℂ End3 (q₀ : ℂ)⁻¹) = 0 ∧
            (q₀ = 1 → ∃ i j : Fin 3, i ≠ j ∧ T = perm3 (Equiv.swap i j) ∧
              ∀ (y : confSet 3) (Γ : Path x y), (∀ t, IsRoots (Γ t) (δ t)) →
                ‖y.1 i - y.1 j‖ ≤ C * ε) := by
  set t₀ := Real.log q₀ with ht₀
  obtain ⟨Θ, hΘ⟩ := exists_rep perm3 (kappa t₀) 0 hx
  let α : Path (bp 1) x := PathConnectedSpace.somePath _ _
  refine ⟨Θ, transp perm3 (kappa t₀) 0 α, kzHeckeRep 2 0 t₀,
    fun γ π Γ h => hΘ γ _ ⟨π, Γ, h, rfl⟩, fun γ => ?_, fun z₀ hz₀ => ?_⟩
  · obtain ⟨_, π, Γ, h, rfl⟩ := exists_val perm3 (kappa t₀) 0 hx γ
    obtain ⟨b, hb, hb'⟩ := exists_braid π α Γ
    refine ⟨b, fun π' Γ' h' => ?_, ?_⟩
    · obtain ⟨e, -⟩ := lift_homotopic (Path.Homotopic.refl γ) Γ Γ' h h'
      rw [hb, permC_injective x e]
    · rw [hΘ γ _ ⟨π, Γ, h, rfl⟩, hb' End3 perm3 (kappa t₀) 0, ← kzBraidRep_eq]
      rfl
  · obtain ⟨C, ε₀, hε₀, H⟩ := exists_root_path hz₀
    refine ⟨C, ε₀, hε₀, fun ε h1 h2 => ?_⟩
    obtain ⟨p, r, hC, hr⟩ := H ε h1 h2
    let w : unitInterval → ℂ := fun t =>
      z₀ + ε ^ 2 * Complex.exp (2 * Real.pi * Complex.I * (t : ℝ))
    have hr' : ∀ t, IsRoots (cfgC (r t)) (w t) := fun t X => hr t X
    have hw1 : w 1 = w 0 := by simp [w, Complex.exp_two_pi_mul_I]
    let ℓ : Path (⟨w 0, (hr' 0).disc_ne⟩ : Base) ⟨w 0, (hr' 0).disc_ne⟩ :=
      { toFun := fun t => ⟨w t, (hr' t).disc_ne⟩
        continuous_toFun := by refine Continuous.subtype_mk ?_ _; fun_prop
        source' := rfl
        target' := Subtype.ext hw1 }
    refine ⟨_, ℓ, fun t => rfl, fun δ => ⟨_, rfl, ?_⟩⟩
    obtain ⟨y, Γ, hΓ⟩ := exists_lift δ hx
    have hy : IsRoots y (w 0) := by have := hΓ 1; rwa [Γ.target, δ.target] at this
    have hp : IsRoots (cfgC p) (w 0) := by have := hr' 0; rwa [r.source] at this
    obtain ⟨τ, rfl⟩ := exists_perm hp hy
    have hv := hΘ _ _ (val_loop perm3 (kappa t₀) 0 r ℓ hr' δ τ Γ hΓ)
    obtain ⟨g, hg⟩ := monodromy_conj perm3 (kappa t₀) 0 r
    have hσ : (kzBraidRep perm3 (kappa t₀) 0 (σ (0 : Fin 2)) : End3) =
        kzHeckeRep 2 0 t₀ (Hecke.σ ℂ _ _ 2 0) := by rw [kzBraidRep_eq, toHecke_σ]
    have hg' : permU perm3 (Equiv.swap 0 1) * transp perm3 (kappa t₀) 0 (r.map continuous_cfgC) =
        g * kzBraidRep perm3 (kappa t₀) 0 (σ (0 : Fin 2)) * g⁻¹ := Units.ext hg
    have hconj : ∃ h : End3ˣ, Θ (FundamentalGroup.fromPath ⟦(δ.trans ℓ).trans δ.symm⟧) =
        h * kzBraidRep perm3 (kappa t₀) 0 (σ (0 : Fin 2)) * h⁻¹ := by
      refine ⟨(transp perm3 (kappa t₀) 0 Γ)⁻¹ * (permU perm3 τ)⁻¹ * g, ?_⟩
      rw [hv, permU_mul, permU_mul, permU_inv]
      have := congrArg (fun u => (transp perm3 (kappa t₀) 0 Γ)⁻¹ * (permU perm3 τ)⁻¹ * u *
        permU perm3 τ * transp perm3 (kappa t₀) 0 Γ) hg'
      refine Eq.trans ?_ (this.trans ?_) <;> group
    obtain ⟨h, hh⟩ := hconj
    have hT := congrArg Units.val hh
    rw [Units.val_mul, Units.val_mul, hσ] at hT
    refine ⟨⟨h, hT⟩, ?_, fun h0 => ?_⟩
    · have := conj_quad (mul_inv_cancel₀ (qOf_ne_zero t₀)) (kzHeckeRep 2 0 t₀) hT
      rw [← qOf_log hq]
      exact this
    · have hk : kappa t₀ = 0 := by rw [ht₀, h0, Real.log_one, kappa_zero]
      refine ⟨τ⁻¹ 0, τ⁻¹ 1, fun e => absurd (τ⁻¹.injective e) (by decide), ?_, fun y' Γ' h' => ?_⟩
      · have hs : τ⁻¹ * Equiv.swap 0 1 * τ = Equiv.swap (τ⁻¹ 0) (τ⁻¹ 1) := by
          rw [Equiv.mul_swap_eq_swap_mul, mul_assoc, inv_mul_cancel, mul_one]
        rw [hv, hk, transp_zero, transp_zero, hs, ← permU_val]
        congr 1
        group
      · obtain ⟨rfl, -⟩ := lift_homotopic (Path.Homotopic.refl δ) Γ Γ' hΓ h'
        have e : ∀ i, (permC τ (cfgC p)).1 (τ⁻¹ i) = cfg p i := fun i => by
          change cfg p (τ (τ⁻¹ i)) = _; simp
        rw [e, e, norm_sub_rev]
        exact hC

end QOU.Mass.RootHalfTurn
