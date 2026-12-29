import MathlibExt.LatticeCongruence
import Mathlib.Algebra.Group.Submonoid.Units
import Mathlib.LinearAlgebra.FreeModule.IdealQuotient

/-!
# The rational K-groups of a Dedekind domain and of its fraction field

For a Dedekind domain `R` with finite residue fields, a fraction field `K` of `R` and `m ≥ 2`,
the map `K_mR_ℚ → K_m(K)_ℚ` induced by `R → K` is bijective
(`FractionFieldK.rationalK_bijective`), given the stability of the rational homology of the
arithmetic groups of `GL_N`: for `16 q + 2 ≤ N` and `q ≥ 1`, an inclusion `Γ' ≤ Γ` of subgroups
of `GL_N(K)` commensurable with `GL_N(R)` induces an isomorphism on `H_q(-; ℚ)`
(`FractionFieldK.ArithmeticStability`).  For the ring of integers of a number field this is
Borel's theorem.

The general statement over `FractionRing R` is
`LatticeFamily.rationalK_bijective_of_commensurable`; here it is transported to any fraction
field `K`.
-/

open IsDedekindDomain KTheory LatticeFamily

namespace FractionFieldK

variable {R : Type} [CommRing R] [IsDomain R] [IsDedekindDomain R]
  (K : Type) [CommRing K] [Algebra R K] [IsFractionRing R K]

/-- `GL_N(K)`. -/
abbrev GLF (N : ℕ) : Type := ((Fin N → K) →ₗ[K] Fin N → K)ˣ

variable (R) in
/-- The linear maps of `K^N` that preserve the vectors with coordinates in `R`. -/
def integralEnd (N : ℕ) : Submonoid ((Fin N → K) →ₗ[K] Fin N → K) where
  carrier := {x | ∀ v : Fin N → R, ∃ w : Fin N → R,
    x (fun i => algebraMap R K (v i)) = fun i => algebraMap R K (w i)}
  one_mem' v := ⟨v, rfl⟩
  mul_mem' {x y} hx hy v := by
    obtain ⟨w, hw⟩ := hy v
    obtain ⟨u, hu⟩ := hx w
    exact ⟨u, by rw [Module.End.mul_apply, hw, hu]⟩

variable (R) in
/-- `GL_NR` in `GL_N(K)`. -/
def integerGroup (N : ℕ) : Subgroup (GLF K N) := (integralEnd R K N).units

variable (R) in
/-- **The stability of the rational homology of arithmetic groups** (Borel), in the form proved
as `MathlibExt.GeneralLinear.stable_homologyMap_inclusion_bijective`. -/
def ArithmeticStability : Prop :=
  ∀ (N q : ℕ) (Γ Γ' : Subgroup (GLF K N)), Γ.Commensurable (integerGroup R K N) →
    Γ'.Commensurable (integerGroup R K N) → 1 ≤ q → 16 * q + 2 ≤ N → ∀ h : Γ' ≤ Γ,
      Function.Bijective (KTheory.homologyMap ℚ (Subgroup.inclusion h) q)

local notation "K'" => FractionRing R

variable (R) in
/-- `FractionRing R ≅ K`. -/
noncomputable def σ : K' ≃ₐ[R] K := FractionRing.algEquiv R K

variable {K}

variable (R K) in
/-- Coordinatewise `σ`. -/
noncomputable def Φ (N : ℕ) : (Fin N → K') ≃+ (Fin N → K) :=
  AddEquiv.piCongrRight fun _ => (σ R K).toAddEquiv

omit [IsDomain R] [IsDedekindDomain R] in
theorem Φ_apply {N : ℕ} (x : Fin N → K') (i : Fin N) : Φ R K N x i = σ R K (x i) := rfl

omit [IsDomain R] [IsDedekindDomain R] in
theorem Φ_symm_apply {N : ℕ} (x : Fin N → K) (i : Fin N) :
    (Φ R K N).symm x i = (σ R K).symm (x i) :=
  rfl

omit [IsDomain R] [IsDedekindDomain R] in
theorem Φ_smul {N : ℕ} (c : K') (x : Fin N → K') : Φ R K N (c • x) = σ R K c • Φ R K N x :=
  funext fun i => by simp [Φ_apply]

omit [IsDomain R] [IsDedekindDomain R] in
theorem Φ_symm_smul {N : ℕ} (c : K) (x : Fin N → K) :
    (Φ R K N).symm (c • x) = (σ R K).symm c • (Φ R K N).symm x :=
  funext fun i => by simp [Φ_symm_apply]

omit [IsDomain R] [IsDedekindDomain R] in
theorem Φ_incl {N : ℕ} (w : Fin N → R) : Φ R K N (incl R N w) = fun i => algebraMap R K (w i) :=
  funext fun i => by
    rw [Φ_apply, LatticeFamily.incl_apply, AlgEquiv.commutes]

omit [IsDomain R] [IsDedekindDomain R] in
theorem Φ_symm_coe {N : ℕ} (w : Fin N → R) :
    (Φ R K N).symm (fun i => algebraMap R K (w i)) = incl R N w := by
  rw [← Φ_incl, AddEquiv.symm_apply_apply]

variable (R K) in
/-- Conjugation by `Φ`. -/
noncomputable def conjEnd (N : ℕ) : Module.End K' (Fin N → K') ≃* Module.End K (Fin N → K) where
  toFun f :=
    { toFun := fun x => Φ R K N (f ((Φ R K N).symm x))
      map_add' := fun x y => by simp
      map_smul' := fun c x => by
        rw [Φ_symm_smul, map_smul, Φ_smul, AlgEquiv.apply_symm_apply]; rfl }
  invFun f :=
    { toFun := fun x => (Φ R K N).symm (f (Φ R K N x))
      map_add' := fun x y => by simp
      map_smul' := fun c x => by
        rw [Φ_smul, map_smul, Φ_symm_smul, AlgEquiv.symm_apply_apply]; rfl }
  left_inv f := LinearMap.ext fun x => by simp
  right_inv f := LinearMap.ext fun x => by simp
  map_mul' f g := LinearMap.ext fun x => by simp

variable (R K) in
/-- **`GL_N(FractionRing R) ≅ GL_N(K)`.** -/
noncomputable def T (N : ℕ) : ((Fin N → K') ≃ₗ[K'] (Fin N → K')) ≃* GLF K N :=
  (LinearMap.GeneralLinearGroup.generalLinearEquiv K' (Fin N → K')).symm.trans
    (Units.mapEquiv (conjEnd R K N))

omit [IsDomain R] [IsDedekindDomain R] in
theorem T_apply {N : ℕ} (g : (Fin N → K') ≃ₗ[K'] (Fin N → K')) (x : Fin N → K) :
    ((T R K N g : GLF K N) : (Fin N → K) →ₗ[K] Fin N → K) x = Φ R K N (g ((Φ R K N).symm x)) := rfl

omit [IsDomain R] [IsDedekindDomain R] in
theorem T_symm_apply {N : ℕ} (u : GLF K N) (x : Fin N → K') :
    (T R K N).symm u x = (Φ R K N).symm ((u : (Fin N → K) →ₗ[K] Fin N → K) (Φ R K N x)) := rfl

omit [IsDomain R] [IsDedekindDomain R] in
theorem T_baseLvl_mem {N : ℕ} (a : levelInStable R N) :
    ((T R K N (baseLvl R N a) : GLF K N) : (Fin N → K) →ₗ[K] Fin N → K) ∈ integralEnd R K N :=
  fun v => ⟨(toGL a : Module.End R (Fin N → R)) v, by
    rw [T_apply, Φ_symm_coe, baseLvl_incl, Φ_incl]⟩

/-- **`GL_NR` is the image of the integral group `Γ₀ ∅ def0`.** -/
theorem map_T_Γ₀ (N : ℕ) :
    (Γ₀ R ∅ (def0 N)).map (T R K N).toMonoidHom = integerGroup R K N := by
  ext u
  constructor
  · rintro ⟨g, hg, rfl⟩
    obtain ⟨a, rfl⟩ := exists_baseLvl_eq (exists_entry hg) (exists_entry (inv_mem hg))
    refine (Submonoid.mem_units_iff _ _).2 ⟨T_baseLvl_mem a, ?_⟩
    change (((T R K N).toMonoidHom (baseLvl R N a))⁻¹ : GLF K N).val ∈ _
    rw [← map_inv, ← map_inv]
    exact T_baseLvl_mem a⁻¹
  · intro hu
    have hu' := (Submonoid.mem_units_iff _ _).1 hu
    have hent (w : GLF K N) (hw : (w : (Fin N → K) →ₗ[K] Fin N → K) ∈ integralEnd R K N)
        (j i : Fin N) :
        ∃ r : R, (T R K N).symm w (Pi.single j 1) i = algebraMap R K' r := by
      obtain ⟨v, hv⟩ := hw (Pi.single j 1)
      have e : (fun i => algebraMap R K ((Pi.single j 1 : Fin N → R) i)) =
          Φ R K N (Pi.single j 1) := by
        rw [← Φ_incl, incl_single]
      rw [e] at hv
      refine ⟨v i, ?_⟩
      rw [T_symm_apply, hv, Φ_symm_coe, LatticeFamily.incl_apply]
    refine ⟨(T R K N).symm u, mem_of_entries (hent u hu'.1) ?_, (T R K N).apply_symm_apply u⟩
    have := hent u⁻¹ hu'.2
    rwa [map_inv] at this

variable (R K) in
/-- **The stability of arithmetic groups gives the hypothesis of the general theorem**, for
`16 m + 2 ≤ N`. -/
theorem stable_of_arithmeticStability (hS : ArithmeticStability R K) {m N : ℕ}
    (hN : 16 * m + 2 ≤ N) (Γ Γ' : Subgroup ((Fin N → K') ≃ₗ[K'] (Fin N → K')))
    (hΓ : Γ.Commensurable (Γ₀ R ∅ (def0 N)))
    (hΓ' : Γ'.Commensurable (Γ₀ R ∅ (def0 N))) (h : Γ' ≤ Γ) (t : ℕ) (ht1 : 1 ≤ t)
    (htm : t ≤ m) : Function.Bijective (KTheory.homologyMap ℚ (Subgroup.inclusion h) t) := by
  have hinj : Function.Injective (T R K N).toMonoidHom := (T R K N).injective
  have comm (H : Subgroup ((Fin N → K') ≃ₗ[K'] (Fin N → K')))
      (hH : H.Commensurable (Γ₀ R ∅ (def0 N))) :
      (H.map (T R K N).toMonoidHom).Commensurable (integerGroup R K N) := by
    rw [← map_T_Γ₀]
    exact ⟨⟨by rw [Subgroup.relIndex_map_map_of_injective _ _ hinj]; exact hH.1.relIndex_ne_zero⟩,
      ⟨by rw [Subgroup.relIndex_map_map_of_injective _ _ hinj]; exact hH.2.relIndex_ne_zero⟩⟩
  have h' : Γ'.map (T R K N).toMonoidHom ≤ Γ.map (T R K N).toMonoidHom := Subgroup.map_mono h
  have hb := hS N t _ _ (comm Γ hΓ) (comm Γ' hΓ') ht1 (by omega) h'
  let e (H : Subgroup ((Fin N → K') ≃ₗ[K'] (Fin N → K'))) : H ≃* H.map (T R K N).toMonoidHom :=
    Subgroup.equivMapOfInjective H (T R K N).toMonoidHom hinj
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

omit [IsDedekindDomain R] in
/-- A Dedekind domain that is a finite free `ℤ`-module (such as the ring of integers of a number
field) has finite residue fields. -/
theorem finite_residue [Module.Free ℤ R] [Module.Finite ℤ R] (v : HeightOneSpectrum R) :
    Finite (R ⧸ v.asIdeal) :=
  v.asIdeal.finiteQuotientOfFreeOfNeBot v.ne_bot

/-- **`K_mR_ℚ → K_m(K)_ℚ` is bijective for `m ≥ 2`**, given the stability of the rational
homology of arithmetic groups. -/
theorem rationalK_bijective [Module.Free ℤ R] [Module.Finite ℤ R] [DecidableEq K]
    (hS : ArithmeticStability R K) {m : ℕ} (hm : 2 ≤ m) :
    Function.Bijective (rationalKMap (algebraMap R K) m) := by
  haveI := finite_residue (R := R)
  haveI : DecidableEq K' := fun a b => decidable_of_iff (σ R K a = σ R K b) (σ R K).injective.eq_iff
  have h1 := rationalK_bijective_of_commensurable (R := R) hm (N₀ := 16 * m + 2)
    fun N hN => stable_of_arithmeticStability R K hS hN
  have h2 := rationalKMap_bijective_of_ringEquiv ((σ R K : K' ≃ₐ[R] K) : K' ≃+* K) m
  have e : algebraMap R K =
      (((σ R K : K' ≃ₐ[R] K) : K' ≃+* K) : K' →+* K).comp (algebraMap R K') :=
    RingHom.ext fun r => ((σ R K).commutes r).symm
  rw [e, rationalKMap_comp]
  exact h2.comp h1

/-- **`K_m(K)_ℚ ≅ K_mR_ℚ` for `m ≥ 2`**, given the stability of the rational homology of
arithmetic groups. -/
theorem nonempty_rationalK_equiv [Module.Free ℤ R] [Module.Finite ℤ R] [DecidableEq K]
    (hS : ArithmeticStability R K) {m : ℕ}
    (hm : 2 ≤ m) : Nonempty (RationalK K m ≃ₗ[ℚ] RationalK R m) :=
  ⟨(LinearEquiv.ofBijective _ (rationalK_bijective hS hm)).symm⟩

end FractionFieldK
