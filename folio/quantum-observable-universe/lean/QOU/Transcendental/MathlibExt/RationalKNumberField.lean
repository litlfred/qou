import MathlibExt.LatticeCongruence
import Mathlib.NumberTheory.NumberField.Basic
import Mathlib.LinearAlgebra.FreeModule.IdealQuotient
import Mathlib.Algebra.Group.Submonoid.Units

/-!
# The rational K-groups of a number field and of its ring of integers

For a number field `F` and `m ≥ 2`, the map `K_m(𝓞 F)_ℚ → K_m(F)_ℚ` induced by `𝓞 F → F` is
bijective (`NumberFieldK.rationalK_bijective`), given the stability of the rational homology of
arithmetic groups: for `16 q + 2 ≤ N` and `q ≥ 1`, an inclusion `Γ' ≤ Γ` of subgroups of
`GL_N(F)` commensurable with `GL_N(𝓞 F)` induces an isomorphism on `H_q(-; ℚ)`
(`NumberFieldK.ArithmeticStability`, Borel's theorem).

The general statement is `LatticeFamily.rationalK_bijective_of_commensurable`, for a Dedekind
domain with finite residue fields and its fraction ring; here it is transported from
`FractionRing (𝓞 F)` to `F`.
-/

open NumberField IsDedekindDomain KTheory LatticeFamily

namespace NumberFieldK

variable (F : Type) [Field F] [NumberField F]

/-- `GL_N(F)`. -/
abbrev GLF (N : ℕ) : Type := ((Fin N → F) →ₗ[F] Fin N → F)ˣ

/-- The linear maps of `F^N` that preserve the vectors with integral coordinates. -/
def integralEnd (N : ℕ) : Submonoid ((Fin N → F) →ₗ[F] Fin N → F) where
  carrier := {x | ∀ v : Fin N → 𝓞 F, ∃ w : Fin N → 𝓞 F, x (fun i => (v i : F)) = fun i => (w i : F)}
  one_mem' v := ⟨v, rfl⟩
  mul_mem' {x y} hx hy v := by
    obtain ⟨w, hw⟩ := hy v
    obtain ⟨u, hu⟩ := hx w
    exact ⟨u, by rw [Module.End.mul_apply, hw, hu]⟩

/-- `GL_N(𝓞 F)` in `GL_N(F)`. -/
def integerGroup (N : ℕ) : Subgroup (GLF F N) := (integralEnd F N).units

/-- **The stability of the rational homology of arithmetic groups** (Borel), in the form proved
as `MathlibExt.GeneralLinear.stable_homologyMap_inclusion_bijective`. -/
def ArithmeticStability : Prop :=
  ∀ (N q : ℕ) (Γ Γ' : Subgroup (GLF F N)), Γ.Commensurable (integerGroup F N) →
    Γ'.Commensurable (integerGroup F N) → 1 ≤ q → 16 * q + 2 ≤ N → ∀ h : Γ' ≤ Γ,
      Function.Bijective (KTheory.homologyMap ℚ (Subgroup.inclusion h) q)

local notation "K'" => FractionRing (𝓞 F)

/-- `FractionRing (𝓞 F) ≅ F`. -/
noncomputable def σ : K' ≃ₐ[𝓞 F] F := FractionRing.algEquiv (𝓞 F) F

variable {F}

/-- Coordinatewise `σ`. -/
noncomputable def Φ (N : ℕ) : (Fin N → K') ≃+ (Fin N → F) :=
  AddEquiv.piCongrRight fun _ => (σ F).toAddEquiv

theorem Φ_apply {N : ℕ} (x : Fin N → K') (i : Fin N) : Φ N x i = σ F (x i) := rfl

theorem Φ_symm_apply {N : ℕ} (x : Fin N → F) (i : Fin N) : (Φ N).symm x i = (σ F).symm (x i) :=
  rfl

theorem Φ_smul {N : ℕ} (c : K') (x : Fin N → K') : Φ N (c • x) = σ F c • Φ N x :=
  funext fun i => by simp [Φ_apply]

theorem Φ_symm_smul {N : ℕ} (c : F) (x : Fin N → F) :
    (Φ N).symm (c • x) = (σ F).symm c • (Φ N).symm x :=
  funext fun i => by simp [Φ_symm_apply]

theorem Φ_incl {N : ℕ} (w : Fin N → 𝓞 F) : Φ N (incl (𝓞 F) N w) = fun i => (w i : F) :=
  funext fun i => by
    rw [Φ_apply, LatticeFamily.incl_apply, AlgEquiv.commutes]

theorem Φ_symm_coe {N : ℕ} (w : Fin N → 𝓞 F) :
    (Φ N).symm (fun i => (w i : F)) = incl (𝓞 F) N w := by
  rw [← Φ_incl, AddEquiv.symm_apply_apply]

variable (F) in
/-- Conjugation by `Φ`. -/
noncomputable def conjEnd (N : ℕ) : Module.End K' (Fin N → K') ≃* Module.End F (Fin N → F) where
  toFun f :=
    { toFun := fun x => Φ N (f ((Φ N).symm x))
      map_add' := fun x y => by simp
      map_smul' := fun c x => by
        rw [Φ_symm_smul, map_smul, Φ_smul, AlgEquiv.apply_symm_apply]; rfl }
  invFun f :=
    { toFun := fun x => (Φ N).symm (f (Φ N x))
      map_add' := fun x y => by simp
      map_smul' := fun c x => by
        rw [Φ_smul, map_smul, Φ_symm_smul, AlgEquiv.symm_apply_apply]; rfl }
  left_inv f := LinearMap.ext fun x => by simp
  right_inv f := LinearMap.ext fun x => by simp
  map_mul' f g := LinearMap.ext fun x => by simp

variable (F) in
/-- **`GL_N(FractionRing (𝓞 F)) ≅ GL_N(F)`.** -/
noncomputable def T (N : ℕ) : ((Fin N → K') ≃ₗ[K'] (Fin N → K')) ≃* GLF F N :=
  (LinearMap.GeneralLinearGroup.generalLinearEquiv K' (Fin N → K')).symm.trans
    (Units.mapEquiv (conjEnd F N))

theorem T_apply {N : ℕ} (g : (Fin N → K') ≃ₗ[K'] (Fin N → K')) (x : Fin N → F) :
    ((T F N g : GLF F N) : (Fin N → F) →ₗ[F] Fin N → F) x = Φ N (g ((Φ N).symm x)) := rfl

theorem T_symm_apply {N : ℕ} (u : GLF F N) (x : Fin N → K') :
    (T F N).symm u x = (Φ N).symm ((u : (Fin N → F) →ₗ[F] Fin N → F) (Φ N x)) := rfl

theorem T_baseLvl_mem {N : ℕ} (a : levelInStable (𝓞 F) N) :
    ((T F N (baseLvl (𝓞 F) N a) : GLF F N) : (Fin N → F) →ₗ[F] Fin N → F) ∈ integralEnd F N :=
  fun v => ⟨(toGL a : Module.End (𝓞 F) (Fin N → 𝓞 F)) v, by
    rw [T_apply, Φ_symm_coe, baseLvl_incl, Φ_incl]⟩

/-- **`GL_N(𝓞 F)` is the image of the integral group `Γ₀ ∅ def0`.** -/
theorem map_T_Γ₀ (N : ℕ) :
    (Γ₀ (𝓞 F) ∅ (def0 N)).map (T F N).toMonoidHom = integerGroup F N := by
  ext u
  constructor
  · rintro ⟨g, hg, rfl⟩
    obtain ⟨a, rfl⟩ := exists_baseLvl_eq (exists_entry hg) (exists_entry (inv_mem hg))
    refine (Submonoid.mem_units_iff _ _).2 ⟨T_baseLvl_mem a, ?_⟩
    change (((T F N).toMonoidHom (baseLvl (𝓞 F) N a))⁻¹ : GLF F N).val ∈ _
    rw [← map_inv, ← map_inv]
    exact T_baseLvl_mem a⁻¹
  · intro hu
    have hu' := (Submonoid.mem_units_iff _ _).1 hu
    have hent (w : GLF F N) (hw : (w : (Fin N → F) →ₗ[F] Fin N → F) ∈ integralEnd F N)
        (j i : Fin N) :
        ∃ r : 𝓞 F, (T F N).symm w (Pi.single j 1) i = algebraMap (𝓞 F) K' r := by
      obtain ⟨v, hv⟩ := hw (Pi.single j 1)
      have e : (fun i => ((Pi.single j 1 : Fin N → 𝓞 F) i : F)) = Φ N (Pi.single j 1) := by
        rw [← Φ_incl, incl_single]
      rw [e] at hv
      refine ⟨v i, ?_⟩
      rw [T_symm_apply, hv, Φ_symm_coe, LatticeFamily.incl_apply]
    refine ⟨(T F N).symm u, mem_of_entries (hent u hu'.1) ?_, (T F N).apply_symm_apply u⟩
    have := hent u⁻¹ hu'.2
    rwa [map_inv] at this

variable (F) in
/-- **The stability of arithmetic groups gives the hypothesis of the general theorem**, for
`16 m + 2 ≤ N`. -/
theorem stable_of_arithmeticStability (hS : ArithmeticStability F) {m N : ℕ}
    (hN : 16 * m + 2 ≤ N) (Γ Γ' : Subgroup ((Fin N → K') ≃ₗ[K'] (Fin N → K')))
    (hΓ : Γ.Commensurable (Γ₀ (𝓞 F) ∅ (def0 N)))
    (hΓ' : Γ'.Commensurable (Γ₀ (𝓞 F) ∅ (def0 N))) (h : Γ' ≤ Γ) (t : ℕ) (ht1 : 1 ≤ t)
    (htm : t ≤ m) : Function.Bijective (KTheory.homologyMap ℚ (Subgroup.inclusion h) t) := by
  have hinj : Function.Injective (T F N).toMonoidHom := (T F N).injective
  have comm (H : Subgroup ((Fin N → K') ≃ₗ[K'] (Fin N → K')))
      (hH : H.Commensurable (Γ₀ (𝓞 F) ∅ (def0 N))) :
      (H.map (T F N).toMonoidHom).Commensurable (integerGroup F N) := by
    rw [← map_T_Γ₀]
    exact ⟨by rw [Subgroup.relIndex_map_map_of_injective _ _ hinj]; exact hH.1,
      by rw [Subgroup.relIndex_map_map_of_injective _ _ hinj]; exact hH.2⟩
  have h' : Γ'.map (T F N).toMonoidHom ≤ Γ.map (T F N).toMonoidHom := Subgroup.map_mono h
  have hb := hS N t _ _ (comm Γ hΓ) (comm Γ' hΓ') ht1 (by omega) h'
  let e (H : Subgroup ((Fin N → K') ≃ₗ[K'] (Fin N → K'))) : H ≃* H.map (T F N).toMonoidHom :=
    Subgroup.equivMapOfInjective H (T F N).toMonoidHom hinj
  have hsq : ⇑(KTheory.homologyMap ℚ (e Γ).toMonoidHom t) ∘
      ⇑(KTheory.homologyMap ℚ (Subgroup.inclusion h) t) =
      ⇑(KTheory.homologyMap ℚ (Subgroup.inclusion h') t) ∘
        ⇑(KTheory.homologyMap ℚ (e Γ').toMonoidHom t) := by
    funext x
    simp only [Function.comp_apply, ← KTheory.homologyMap_comp]
    rfl
  have := hb.comp (_root_.homologyMap_equiv_bijective ℚ (e Γ') t)
  rw [← hsq] at this
  exact (Function.Bijective.of_comp_iff' (_root_.homologyMap_equiv_bijective ℚ (e Γ) t) _).1 this

variable (F) in
theorem finite_residue (v : HeightOneSpectrum (𝓞 F)) : Finite (𝓞 F ⧸ v.asIdeal) :=
  v.asIdeal.finiteQuotientOfFreeOfNeBot v.ne_bot

/-- **`K_m(𝓞 F)_ℚ → K_m(F)_ℚ` is bijective for `m ≥ 2`**, given the stability of the rational
homology of arithmetic groups. -/
theorem rationalK_bijective [DecidableEq F] (hS : ArithmeticStability F) {m : ℕ} (hm : 2 ≤ m) :
    Function.Bijective (rationalKMap (algebraMap (𝓞 F) F) m) := by
  haveI := finite_residue F
  haveI : DecidableEq K' := fun a b => decidable_of_iff (σ F a = σ F b) (σ F).injective.eq_iff
  have h1 := rationalK_bijective_of_commensurable (R := 𝓞 F) hm (N₀ := 16 * m + 2)
    fun N hN => stable_of_arithmeticStability F hS hN
  have h2 := rationalKMap_bijective_of_ringEquiv ((σ F : K' ≃ₐ[𝓞 F] F) : K' ≃+* F) m
  have e : algebraMap (𝓞 F) F =
      (((σ F : K' ≃ₐ[𝓞 F] F) : K' ≃+* F) : K' →+* F).comp (algebraMap (𝓞 F) K') :=
    RingHom.ext fun r => ((σ F).commutes r).symm
  rw [e, rationalKMap_comp]
  exact h2.comp h1

/-- **`K_m(F)_ℚ ≅ K_m(𝓞 F)_ℚ` for `m ≥ 2`**, given the stability of the rational homology of
arithmetic groups. -/
theorem nonempty_rationalK_equiv [DecidableEq F] (hS : ArithmeticStability F) {m : ℕ}
    (hm : 2 ≤ m) : Nonempty (RationalK F m ≃ₗ[ℚ] RationalK (𝓞 F) m) :=
  ⟨(LinearEquiv.ofBijective _ (rationalK_bijective hS hm)).symm⟩

end NumberFieldK
