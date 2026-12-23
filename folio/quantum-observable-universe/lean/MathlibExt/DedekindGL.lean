import MathlibExt.LatticeFamilyUnion
import MathlibExt.GLTower
import Mathlib.LinearAlgebra.Charpoly.BaseChange
import Mathlib.LinearAlgebra.TensorProduct.Pi

/-!
# `GL_N` of a Dedekind domain inside `GL_N` of its fraction field

* `KTheory.stableGLMap`: a ring homomorphism `R → S` induces `GL(R) → GL(S)`.
* `KTheory.rationalKMap`: the induced map `K_m(R)_ℚ → K_m(S)_ℚ`.
* `LatticeFamily.exists_eq_algebraMap`: an element of `K` that is integral at every prime is in
  `R` (Mathlib's `IsDedekindDomain.HeightOneSpectrum.iInf_localization_eq_bot`).
* `LatticeFamily.det_baseLvl`: the determinant of `a ∈ GL_N(R)` in `GL_N(K)` is `det a`.
* `LatticeFamily.baseΓEquiv`: `GL_N(R)` is the group `Γ₀ ∅ def0` of automorphisms of `K^N` with
  determinant in `Rˣ` preserving `O_v^N` at every prime `v`.
* `LatticeFamily.rationalK_bijective`: **`K_m(R)_ℚ → K_m(K)_ℚ` is bijective for `m ≥ 2`**, given
  the comparison statement `Claim N ℚ m ∅` for all large `N` (for a number field, the stability
  of the rational homology of arithmetic groups).  The proof: the induction over primes
  (`LatticeFamily.bijective_univ`) identifies the homology of `GL_N(R)` with that of the
  automorphisms with determinant in `Rˣ`, and the determinant step
  (`KTheory.primitive_bijective_GL`) compares their primitive classes with those of `GL(K)`.
-/

open IsDedekindDomain LatticeFlags LocalLattice

namespace KTheory

section StableMap

variable {R S : Type*} [Ring R] [Ring S] (φ : R →+* S)

/-- **The homomorphism `GL(R) → GL(S)` induced by `φ : R → S`.** -/
noncomputable def stableGLMap : stableGL R →* stableGL S :=
  ((Units.map (stableEndMap φ).toMonoidHom).comp (stableGL R).subtype).codRestrict _ fun g => by
    obtain ⟨N, hN⟩ := (mem_stableGL (R := R)).1 g.2
    exact (le_iSup (levelGL S) N) (levelGLMap φ N ⟨g, hN⟩).2

theorem stableGLMap_le (N : ℕ) : levelInStable R N ≤ (levelInStable S N).comap (stableGLMap φ) :=
  fun g hg => (levelGLMap φ N ⟨g, hg⟩).2

theorem stableGLMap_apply (g : stableGL R) (v : ℕ →₀ R) :
    ((stableGLMap φ g : (StableEnd S)ˣ) : StableEnd S) (coeffMap φ v) =
      coeffMap φ (((g : (StableEnd R)ˣ) : StableEnd R) v) :=
  stableEndMap_coeffMap φ _ v

theorem coeffMap_comp {T : Type*} [Ring T] (ψ : S →+* T) (v : ℕ →₀ R) :
    coeffMap (ψ.comp φ) v = coeffMap ψ (coeffMap φ v) := Finsupp.ext fun _ => rfl

theorem stableGLMap_comp {T : Type*} [Ring T] (ψ : S →+* T) :
    stableGLMap (ψ.comp φ) = (stableGLMap ψ).comp (stableGLMap φ) :=
  MonoidHom.ext fun g => Subtype.ext (Units.ext (stableEnd_ext (ψ.comp φ) fun v => by
    change stableEndMap (ψ.comp φ) _ _ = stableEndMap ψ (stableEndMap φ _) _
    rw [stableEndMap_coeffMap]
    simp only [coeffMap_comp, stableEndMap_coeffMap]))

omit [Ring S] in
theorem coeffMap_id (v : ℕ →₀ R) : coeffMap (RingHom.id R) v = v := Finsupp.ext fun _ => rfl

omit [Ring S] in
theorem stableGLMap_id : stableGLMap (RingHom.id R) = MonoidHom.id _ :=
  MonoidHom.ext fun g => Subtype.ext (Units.ext (stableEnd_ext (RingHom.id R) fun v => by
    change stableEndMap (RingHom.id R) _ _ = _
    rw [stableEndMap_coeffMap, coeffMap_id, coeffMap_id]
    rfl))

/-- **The map `K_m(R)_ℚ → K_m(S)_ℚ`** induced by a ring homomorphism. -/
noncomputable def rationalKMap {R S : Type} [Ring R] [Ring S] (φ : R →+* S) (m : ℕ) :
    RationalK R m →ₗ[ℚ] RationalK S m :=
  (homologyMap ℚ (stableGLMap φ) m).restrict fun _ hx => map_mem_primitiveHomology ℚ _ hx

theorem rationalKMap_comp {R S T : Type} [Ring R] [Ring S] [Ring T] (φ : R →+* S) (ψ : S →+* T)
    (m : ℕ) : rationalKMap (ψ.comp φ) m = (rationalKMap ψ m).comp (rationalKMap φ m) :=
  LinearMap.ext fun x => Subtype.ext (by
    change homologyMap ℚ (stableGLMap (ψ.comp φ)) m x.1 =
      homologyMap ℚ (stableGLMap ψ) m (homologyMap ℚ (stableGLMap φ) m x.1)
    rw [stableGLMap_comp, homologyMap_comp])

theorem rationalKMap_id {R : Type} [Ring R] (m : ℕ) :
    rationalKMap (RingHom.id R) m = LinearMap.id :=
  LinearMap.ext fun x => Subtype.ext (by
    change homologyMap ℚ (stableGLMap (RingHom.id R)) m x.1 = x.1
    rw [stableGLMap_id, homologyMap_id])

/-- A ring isomorphism induces an isomorphism of rational K-groups. -/
theorem rationalKMap_bijective_of_ringEquiv {R S : Type} [Ring R] [Ring S] (e : R ≃+* S)
    (m : ℕ) : Function.Bijective (rationalKMap (e : R →+* S) m) := by
  refine Function.bijective_iff_has_inverse.2 ⟨rationalKMap (e.symm : S →+* R) m, fun x => ?_,
    fun x => ?_⟩
  · have h := congrArg (fun f => f x) (rationalKMap_comp (e : R →+* S) (e.symm : S →+* R) m)
    simp only [RingEquiv.symm_comp, rationalKMap_id, LinearMap.id_apply,
      LinearMap.comp_apply] at h
    exact h.symm
  · have h := congrArg (fun f => f x) (rationalKMap_comp (e.symm : S →+* R) (e : R →+* S) m)
    simp only [RingEquiv.comp_symm, rationalKMap_id, LinearMap.id_apply,
      LinearMap.comp_apply] at h
    exact h.symm

end StableMap

end KTheory

namespace LatticeFamily

variable {R : Type} [CommRing R] [IsDomain R] [IsDedekindDomain R] {N : ℕ}

local notation "K" => FractionRing R
local notation "V" => Fin N → FractionRing R

/-- **An element of `K` integral at every prime lies in `R`.** -/
theorem exists_eq_algebraMap {x : K}
    (h : ∀ v : HeightOneSpectrum R, ∃ o : DedekindLocal.O v, x = algebraMap _ K o) :
    ∃ r : R, x = algebraMap R K r := by
  have hx : x ∈ (⨅ v : HeightOneSpectrum R, Localization.subalgebra.ofField K _
      v.asIdeal.primeCompl_le_nonZeroDivisors) := by
    refine Algebra.mem_iInf.2 fun v => ?_
    obtain ⟨o, rfl⟩ := h v
    obtain ⟨⟨a, s⟩, hs⟩ := IsLocalization.surj v.asIdeal.primeCompl o
    change o * algebraMap R (DedekindLocal.O v) s = algebraMap R _ a at hs
    have hs' : algebraMap R K s ≠ 0 :=
      IsFractionRing.to_map_ne_zero_of_mem_nonZeroDivisors
        (v.asIdeal.primeCompl_le_nonZeroDivisors s.2)
    refine ⟨a, s, s.2, ?_⟩
    rw [eq_mul_inv_iff_mul_eq₀ hs', DedekindLocal.algebraMap_apply v s,
      DedekindLocal.algebraMap_apply v a, ← map_mul, hs]
  rw [HeightOneSpectrum.iInf_localization_eq_bot, Algebra.mem_bot] at hx
  obtain ⟨r, hr⟩ := hx
  exact ⟨r, hr.symm⟩

open KTheory

variable (R N) in
/-- `R^N` inside `K^N`. -/
def incl : (Fin N → R) →ₗ[R] V := (Algebra.linearMap R K).compLeft (Fin N)

omit [IsDomain R] [IsDedekindDomain R] in
theorem incl_apply (w : Fin N → R) (i : Fin N) : incl R N w i = algebraMap R K (w i) := rfl

omit [IsDomain R] [IsDedekindDomain R] in
theorem incl_injective : Function.Injective (incl R N) := fun _ _ h =>
  funext fun i => IsFractionRing.injective R K (congrFun h i)

omit [IsDomain R] [IsDedekindDomain R] in
theorem incl_single (j : Fin N) : incl R N (Pi.single j 1) = Pi.single j 1 := by
  refine funext fun i => ?_
  rw [incl_apply]
  rcases eq_or_ne i j with rfl | h
  · simp
  · simp [Pi.single_eq_of_ne h]

omit [IsDomain R] [IsDedekindDomain R] in
theorem levelIncl_incl (w : Fin N → R) :
    levelIncl K N (incl R N w) = coeffMap (algebraMap R K) (levelIncl R N w) := by
  rw [levelIncl_apply, levelIncl_apply, map_sum]
  simp only [coeffMap_single, incl_apply]

variable (R N) in
/-- **`GL_N(R) → GL_N(K)`**, with values in the automorphisms of `K^N`. -/
noncomputable def baseLvl : levelInStable R N →* (V ≃ₗ[K] V) :=
  (lvl K N).symm.toMonoidHom.comp
    (towerRes (stableGLMap (algebraMap R K)) (stableGLMap_le (algebraMap R K)) N)

/-- An element of `GL_N(R)` as an automorphism of `R^N`. -/
noncomputable def toGL (a : levelInStable R N) : LinearMap.GeneralLinearGroup R (Fin N → R) :=
  levelGLEquiv R N (Subgroup.subgroupOfEquivOfLe (le_iSup (levelGL R) N) a)

omit [IsDomain R] [IsDedekindDomain R] in
theorem baseLvl_incl (a : levelInStable R N) (w : Fin N → R) :
    baseLvl R N a (incl R N w) = incl R N ((toGL a : Module.End R (Fin N → R)) w) := by
  refine funext fun i => ?_
  change (stableEndMap (algebraMap R K) (((a : stableGL R) : (StableEnd R)ˣ) : StableEnd R))
      (levelIncl K N (incl R N w)) i =
    algebraMap R K ((((a : stableGL R) : (StableEnd R)ˣ) : StableEnd R) (levelIncl R N w) i)
  rw [levelIncl_incl, stableEndMap_coeffMap, coeffMap_apply]

omit [IsDomain R] [IsDedekindDomain R] in
/-- **`det` commutes with base change**: `det (a ⊗ K) = det a`. -/
theorem det_baseLvl (a : levelInStable R N) :
    LinearMap.det (baseLvl R N a : V →ₗ[K] V) =
      algebraMap R K (LinearMap.det (toGL a : Module.End R (Fin N → R))) := by
  let e := TensorProduct.piScalarRight R K K (Fin N)
  have he (x : K) (f : Fin N → R) : e (x ⊗ₜ f) = x • incl R N f := by
    rw [TensorProduct.piScalarRight_apply, TensorProduct.piScalarRightHom_tmul]
    refine funext fun i => ?_
    rw [Pi.smul_apply, incl_apply, smul_eq_mul, Algebra.smul_def, mul_comm]
  have key : (baseLvl R N a : V →ₗ[K] V) ∘ₗ
      (e : TensorProduct R (FractionRing R) (Fin N → R) →ₗ[K] V) =
      (e : TensorProduct R (FractionRing R) (Fin N → R) →ₗ[K] V) ∘ₗ
        ((toGL a : Module.End R (Fin N → R)).baseChange K) :=
    TensorProduct.AlgebraTensorModule.ext fun x f => by
      rw [LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.baseChange_tmul,
        LinearEquiv.coe_coe, LinearEquiv.coe_coe, he, he, map_smul,
        baseLvl_incl]
  have h : (baseLvl R N a : V →ₗ[K] V) =
      (e : TensorProduct R (FractionRing R) (Fin N → R) →ₗ[K] V) ∘ₗ
      ((toGL a : Module.End R (Fin N → R)).baseChange K) ∘ₗ
        (e.symm : V →ₗ[K] TensorProduct R (FractionRing R) (Fin N → R)) := by
    refine LinearMap.ext fun v => ?_
    have := LinearMap.congr_fun key (e.symm v)
    rw [LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.coe_coe,
      LinearEquiv.apply_symm_apply] at this
    rw [LinearEquiv.coe_coe, this]; rfl
  rw [h, LinearMap.det_conj, LinearMap.det_baseChange]

omit [IsDomain R] [IsDedekindDomain R] in
theorem baseLvl_inv_incl (a : levelInStable R N) (w : Fin N → R) :
    (baseLvl R N a)⁻¹ (incl R N w) = incl R N ((toGL a⁻¹ : Module.End R (Fin N → R)) w) := by
  rw [← map_inv, baseLvl_incl]

theorem baseLvl_mem (a : levelInStable R N) : baseLvl R N a ∈ Γ₀ R ∅ (def0 N) := by
  refine ⟨⟨Units.map (LinearMap.det : Module.End R (Fin N → R) →* R) (toGL a),
    (det_baseLvl a).symm⟩, fun v _ L hL => ?_⟩
  rw [Set.mem_singleton_iff.1 hL]
  refine act_std_zero_eq _ (fun i j => ?_) (fun i j => ?_)
  · rw [← incl_single, baseLvl_incl, incl_apply, DedekindLocal.algebraMap_apply v]
    exact ⟨_, rfl⟩
  · rw [← incl_single, baseLvl_inv_incl, incl_apply, DedekindLocal.algebraMap_apply v]
    exact ⟨_, rfl⟩

variable (R N) in
/-- **`GL_N(R)` as the group `Γ₀ ∅ def0`** of automorphisms of `K^N` with determinant in `Rˣ`
that preserve `O_v^N` for every prime `v`. -/
noncomputable def baseΓ : levelInStable R N →* Γ₀ R ∅ (def0 N) :=
  (baseLvl R N).codRestrict _ baseLvl_mem

theorem single_mem_std (v : HeightOneSpectrum R) (j : Fin N) :
    (Pi.single j 1 : V) ∈ std K N (DedekindLocal.ϖ v) 0 :=
  mem_std_zero.2 fun i => ⟨Pi.single (M := fun _ => DedekindLocal.O v) j 1 i, by
    rcases eq_or_ne i j with rfl | h
    · simp
    · simp [Pi.single_eq_of_ne h]⟩

/-- The entries of an element of `Γ₀ ∅ def0` are in `R`. -/
theorem exists_entry {g : V ≃ₗ[K] V} (hg : g ∈ Γ₀ R ∅ (def0 N)) (j i : Fin N) :
    ∃ r : R, g (Pi.single j 1) i = algebraMap R K r :=
  exists_eq_algebraMap fun v => by
    have hL := hg.2 v (Set.notMem_empty v) _ (Set.mem_singleton _)
    have hm : g (Pi.single j 1) ∈ std K N (DedekindLocal.ϖ v) 0 :=
      hL ▸ Submodule.mem_map_of_mem (single_mem_std v j)
    obtain ⟨o, ho⟩ := mem_std_zero.1 hm i
    exact ⟨o, ho.symm⟩

/-- The `R`-linear endomorphism of `R^N` given by an automorphism of `K^N` with entries in `R`. -/
noncomputable def lift {g : V ≃ₗ[K] V}
    (hg : ∀ j i, ∃ r : R, g (Pi.single j 1) i = algebraMap R K r) : Module.End R (Fin N → R) :=
  (Pi.basisFun R (Fin N)).constr R fun j i => (hg j i).choose

omit [IsDomain R] [IsDedekindDomain R] in
theorem incl_lift {g : V ≃ₗ[K] V} (hg : ∀ j i, ∃ r : R, g (Pi.single j 1) i = algebraMap R K r)
    (w : Fin N → R) : incl R N (lift hg w) = g (incl R N w) := by
  have h : incl R N ∘ₗ lift hg = (g : V →ₗ[K] V).restrictScalars R ∘ₗ incl R N :=
    (Pi.basisFun R (Fin N)).ext fun j => by
      rw [LinearMap.comp_apply, LinearMap.comp_apply, lift, Module.Basis.constr_basis,
        Pi.basisFun_apply, incl_single]
      exact funext fun i => (hg j i).choose_spec.symm
  exact LinearMap.congr_fun h w

omit [IsDomain R] [IsDedekindDomain R] in
/-- **An automorphism of `K^N` whose entries and whose inverse's entries are in `R` comes from
`GL_N(R)`.** -/
theorem exists_baseLvl_eq {g : V ≃ₗ[K] V}
    (hg : ∀ j i, ∃ r : R, g (Pi.single j 1) i = algebraMap R K r)
    (hg' : ∀ j i, ∃ r : R, g⁻¹ (Pi.single j 1) i = algebraMap R K r) :
    ∃ a : levelInStable R N, baseLvl R N a = g := by
  have e₁ : lift hg * lift hg' = 1 := LinearMap.ext fun w => incl_injective (by
    rw [Module.End.mul_apply, incl_lift, incl_lift]
    exact g.apply_symm_apply _)
  have e₂ : lift hg' * lift hg = 1 := LinearMap.ext fun w => incl_injective (by
    rw [Module.End.mul_apply, incl_lift, incl_lift]
    exact g.symm_apply_apply _)
  let u : LinearMap.GeneralLinearGroup R (Fin N → R) := ⟨lift hg, lift hg', e₁, e₂⟩
  refine ⟨(Subgroup.subgroupOfEquivOfLe (le_iSup (levelGL R) N)).symm
    ((levelGLEquiv R N).symm u), ?_⟩
  have hu : toGL ((Subgroup.subgroupOfEquivOfLe (le_iSup (levelGL R) N)).symm
      ((levelGLEquiv R N).symm u)) = u := by
    rw [toGL, MulEquiv.apply_symm_apply, MulEquiv.apply_symm_apply]
  refine LinearEquiv.toLinearMap_injective ((Pi.basisFun K (Fin N)).ext fun j => ?_)
  change baseLvl R N _ (Pi.basisFun K (Fin N) j) = g (Pi.basisFun K (Fin N) j)
  rw [Pi.basisFun_apply, ← incl_single, baseLvl_incl, hu]
  exact incl_lift hg _

theorem mem_of_entries {g : V ≃ₗ[K] V}
    (hg : ∀ j i, ∃ r : R, g (Pi.single j 1) i = algebraMap R K r)
    (hg' : ∀ j i, ∃ r : R, g⁻¹ (Pi.single j 1) i = algebraMap R K r) :
    g ∈ Γ₀ R ∅ (def0 N) := by
  obtain ⟨a, rfl⟩ := exists_baseLvl_eq hg hg'
  exact baseLvl_mem a

theorem baseΓ_bijective : Function.Bijective (baseΓ R N) := by
  refine ⟨fun a b hab => ?_, fun g => ?_⟩
  · have h : toGL a = toGL b := Units.ext (LinearMap.ext fun w => incl_injective (by
      rw [← baseLvl_incl, ← baseLvl_incl]
      exact congrArg (fun g : Γ₀ R ∅ (def0 N) => (g : V ≃ₗ[K] V) (incl R N w)) hab))
    exact (Subgroup.subgroupOfEquivOfLe _).injective ((levelGLEquiv R N).injective h)
  · obtain ⟨g, hg⟩ := g
    obtain ⟨a, ha⟩ := exists_baseLvl_eq (exists_entry hg) (exists_entry (inv_mem hg))
    exact ⟨a, Subtype.ext ha⟩

/-- `GL_N(R) ≅ Γ₀ ∅ def0`. -/
noncomputable def baseΓEquiv : levelInStable R N ≃* Γ₀ R ∅ (def0 N) :=
  MulEquiv.ofBijective (baseΓ R N) baseΓ_bijective

/-- The automorphisms with determinant in `Rˣ` are `Γ₀ univ def0`. -/
theorem Γ₀_univ_eq (N : ℕ) :
    Γ₀ R Set.univ (def0 N) = detGroup (Units.map (algebraMap R K : R →* K)).range N := by
  ext g
  constructor
  · rintro ⟨⟨c, hc⟩, -⟩
    exact ⟨c, Units.ext (by rw [Units.coe_map, LinearEquiv.coe_det]; exact hc)⟩
  · rintro ⟨c, hc⟩
    refine ⟨⟨c, ?_⟩, fun v hv => absurd (Set.mem_univ v) hv⟩
    have := congrArg Units.val hc
    rwa [Units.coe_map, LinearEquiv.coe_det] at this

variable [DecidableEq (FractionRing R)]

/-- **`K_m(R)_ℚ ≅ K_m(K)_ℚ` for a Dedekind domain `R` with fraction field `K` and `m ≥ 2`**,
given the comparison statement `Claim N ℚ m ∅` for all large `N`: the rational homology in
degrees `≤ m` of the groups `Γ₀ ∅ D` (automorphisms of `K^N` with determinant in `Rˣ` fixing
a family of lattices at every prime) does not change when `D` is replaced by a smaller family
of good lattice data.  For a number field this hypothesis is the stability of the rational
homology of arithmetic subgroups of `GL_N` (Borel). -/
theorem rationalK_bijective {m : ℕ} (hm : 2 ≤ m) {N₀ : ℕ}
    (h0 : ∀ N, N₀ ≤ N → Claim (R := R) N ℚ m ∅) :
    Function.Bijective (rationalKMap (algebraMap R K) m) := by
  let U : Subgroup Kˣ := (Units.map (algebraMap R K : R →* K)).range
  let α : ∀ N, levelInStable R N →* detGroup U N := fun N =>
    (MulEquiv.subgroupCongr (Γ₀_univ_eq (R := R) N)).toMonoidHom.comp
      ((Subgroup.inclusion (Γ₀_mono (Set.empty_subset Set.univ) (def0 (R := R) N))).comp
        (baseΓ R N))
  have hια : ∀ N, (towerι U N).comp (α N) =
      towerRes (stableGLMap (algebraMap R K)) (stableGLMap_le _) N :=
    fun N => MonoidHom.ext fun a => (lvl K N).apply_symm_apply _
  have hα : ∀ N, max N₀ 1 ≤ N → ∀ t ≤ m, Function.Bijective (homologyMap ℚ (α N) t) := by
    intro N hN t ht
    have e : ⇑(homologyMap ℚ (α N) t) =
        ⇑(homologyMap ℚ (MulEquiv.subgroupCongr (Γ₀_univ_eq (R := R) N)).toMonoidHom t) ∘
          ⇑(homologyMap ℚ (Subgroup.inclusion (Γ₀_mono (Set.empty_subset Set.univ)
            (def0 (R := R) N))) t) ∘
          ⇑(homologyMap ℚ (baseΓEquiv (R := R) (N := N)).toMonoidHom t) :=
      funext fun x => by
        simp only [Function.comp_apply, ← homologyMap_comp]
        rfl
    rw [e]
    exact (_root_.homologyMap_equiv_bijective ℚ _ t).comp
      ((bijective_univ (fun M _ _ => inferInstance) (lt_of_lt_of_le one_pos (le_of_max_le_right hN))
        (h0 N (le_of_max_le_left hN)) ht).comp (_root_.homologyMap_equiv_bijective ℚ _ t))
  obtain ⟨hinj, hsurj⟩ := primitive_bijective_GL U (stableGLMap (algebraMap R K))
    (stableGLMap_le _) (levelInStable_mono R) (iSup_levelInStable R) α hια hm hα
  refine ⟨(injective_iff_map_eq_zero _).2 fun x hx => Subtype.ext (hinj x.1 x.2
    (congrArg Subtype.val hx)), fun y => ?_⟩
  obtain ⟨x, hx, e⟩ := hsurj y.1 y.2
  exact ⟨⟨x, hx⟩, Subtype.ext e⟩

end LatticeFamily
