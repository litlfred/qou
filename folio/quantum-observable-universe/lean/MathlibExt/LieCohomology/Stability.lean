import MathlibExt.LieCohomology.SemilinearInvolution
import MathlibExt.LieCohomology.SymmetricInvariants

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

/-!
# Relative cohomology of `𝔤𝔩(V)` under enlarging `V`

Let `j : V → V'` and `r : V' → V` be linear with `r j = 1`. Then `X ↦ j X r` is a map of Lie
algebras `End(V) → End(V')` (`endInclusion`), the inclusion `𝔤𝔩_N → 𝔤𝔩_{N+1}` for example.
Restriction along it carries the trace monomial of a permutation `σ` to the trace monomial of `σ`
(`permTrace_inclusion`), so in the range where the cohomology is computed by such monomials it is
an isomorphism.

* `invForms_relMap`: for a map of symmetric pairs, the map on relative cohomology is restriction of
  invariant forms.
* `relCohomologyOrthogonalEquiv_relMap`: the computation of `Hⁿ(𝔤𝔩(V), O(V); M)` by partitions into
  distinct parts `≡ 1 mod 4` is compatible with the restriction, for `n ≤ rank V`.
* `SemilinearInvolution.relCohomologyEndEquiv_relMap`: the same for the fixed points of a semilinear
  involution, with partitions into distinct odd parts.
-/

set_option autoImplicit false

open CategoryTheory

namespace LieCohomology

open Function Equiv Equiv.Perm

universe u v w

/-! ## Restriction of invariant forms -/

section Pairs

variable {R : Type u} [CommRing R] {L L' : Type v} {M M' : Type w}
variable [LieRing L] [LieAlgebra R L] [AddCommGroup M] [Module R M] [LieRingModule L M]
variable [LieModule R L M] [LieRing L'] [LieAlgebra R L'] [AddCommGroup M'] [Module R M']
variable [LieRingModule L' M'] [LieModule R L' M'] {G G' : Type*}
variable {K : LieSubalgebra R L} {S : Symmetries R L M G}
variable {K' : LieSubalgebra R L'} {S' : Symmetries R L' M' G'} (F : RelHom K S K' S')

omit [LieModule R L' M'] [LieModule R L M] in
theorem relComplex_d_eq_zero [LieModule R L M] (h : ∀ n, relD K S n = 0) (i k : ℕ) :
    (relComplex K S).d i k = 0 := by
  by_cases hik : i + 1 = k
  · subst hik
    refine (CochainComplex.of_d (fun n => ModuleCat.of R (relCochains K S n))
      (fun n => ModuleCat.ofHom (relD K S n)) i).trans ?_
    rw [h]; rfl
  · exact CochainComplex.of_d_ne (fun n => ModuleCat.of R (relCochains K S n))
      (fun n => ModuleCat.ofHom (relD K S n)) hik

/-- When the relative differentials vanish, the map on cohomology is the map on cochains. -/
theorem relCohomologyIsoOfRelDEqZero_relMap (h : ∀ n, relD K S n = 0) (h' : ∀ n, relD K' S' n = 0)
    (n : ℕ) (x : relCohomology K S n) :
    relCohomologyIsoOfRelDEqZero K' S' h' n (relMap F n x) =
      F.onCochains n (relCohomologyIsoOfRelDEqZero K S h n x) := by
  obtain ⟨z, rfl⟩ := (ModuleCat.epi_iff_surjective ((relComplex K S).homologyπ n)).mp inferInstance x
  have a : ∀ (i₁ i₂ : ℕ) (h₁ : (ComplexShape.up ℕ).prev n = i₁) (h₂ : (relComplex K S).d i₁ n = 0)
      (h₃ : (ComplexShape.up ℕ).next n = i₂) (h₄ : (relComplex K S).d n i₂ = 0),
      (relComplex K S).homologyπ n ≫ ((relComplex K S).isoHomologyπ i₁ n h₁ h₂).inv ≫
        ((relComplex K S).iCyclesIso n i₂ h₃ h₄).hom = (relComplex K S).iCycles n :=
    fun _ _ _ _ _ _ => by rw [HomologicalComplex.isoHomologyπ_hom_inv_id_assoc]; rfl
  have a' : ∀ (i₁ i₂ : ℕ) (h₁ : (ComplexShape.up ℕ).prev n = i₁) (h₂ : (relComplex K' S').d i₁ n = 0)
      (h₃ : (ComplexShape.up ℕ).next n = i₂) (h₄ : (relComplex K' S').d n i₂ = 0),
      (relComplex K' S').homologyπ n ≫ ((relComplex K' S').isoHomologyπ i₁ n h₁ h₂).inv ≫
        ((relComplex K' S').iCyclesIso n i₂ h₃ h₄).hom = (relComplex K' S').iCycles n :=
    fun _ _ _ _ _ _ => by rw [HomologicalComplex.isoHomologyπ_hom_inv_id_assoc]; rfl
  have e₁ : relCohomologyIsoOfRelDEqZero K S h n ((relComplex K S).homologyπ n z) =
      (relComplex K S).iCycles n z := ConcreteCategory.congr_hom (a _ _ rfl (relComplex_d_eq_zero h _ _) rfl
      (relComplex_d_eq_zero h _ _)) z
  have e₂ : relMap F n ((relComplex K S).homologyπ n z) = (relComplex K' S').homologyπ n
      (HomologicalComplex.cyclesMap F.onComplex n z) :=
    ConcreteCategory.congr_hom (HomologicalComplex.homologyπ_naturality F.onComplex n) z
  have e₃ : relCohomologyIsoOfRelDEqZero K' S' h' n ((relComplex K' S').homologyπ n
      (HomologicalComplex.cyclesMap F.onComplex n z)) = (relComplex K' S').iCycles n
        (HomologicalComplex.cyclesMap F.onComplex n z) :=
    ConcreteCategory.congr_hom (a' _ _ rfl (relComplex_d_eq_zero h' _ _) rfl
      (relComplex_d_eq_zero h' _ _)) _
  rw [e₁, e₂, e₃]
  exact ConcreteCategory.congr_hom (HomologicalComplex.cyclesMap_i F.onComplex n) z

variable {P : Submodule R L} {P' : Submodule R L'} (h : IsSymmetricPair K P S)
  (h' : IsSymmetricPair K' P' S') [LieModule.IsTrivial L M] [LieModule.IsTrivial L' M']

/-- **For symmetric pairs, the map on relative cohomology is restriction of invariant forms.** -/
theorem invForms_relMap (n : ℕ) (x : relCohomology K S n) (p : Fin n → P')
    (q : Fin n → P) (hq : ∀ i, F.φ (p i) = q i) :
    (h'.relCohomologyEquivInvForms n (relMap F n x) : P' [⋀^Fin n]→ₗ[R] M') p =
      F.ψ ((h.relCohomologyEquivInvForms n x : P [⋀^Fin n]→ₗ[R] M) q) := by
  have e := relCohomologyIsoOfRelDEqZero_relMap F h.relD_eq_zero h'.relD_eq_zero n x
  change (relCohomologyIsoOfRelDEqZero K' S' h'.relD_eq_zero n (relMap F n x) :
    L' [⋀^Fin n]→ₗ[R] M') (fun i => p i) = _
  rw [e]
  refine congrArg F.ψ (congrArg (relCohomologyIsoOfRelDEqZero K S h.relD_eq_zero n x :
    L [⋀^Fin n]→ₗ[R] M) (funext hq))

end Pairs

/-- A map between modules of functions `X → M'` and `X → M` that acts through a bijection of the
values is a bijection. -/
theorem bijective_of_values {A A' X M M' : Type*} (E : A ≃ (X → M)) (E' : A' ≃ (X → M'))
    (f : A' → A) (ψ : M' → M) (hψ : Bijective ψ) (h : ∀ a x, E (f a) x = ψ (E' a x)) :
    Bijective f := by
  have e : E ∘ f = (fun g x => ψ (g x)) ∘ E' := funext fun a => funext fun x => h a x
  refine (Function.Bijective.of_comp_iff' E.bijective f).mp ?_
  rw [e]
  exact Bijective.comp (Bijective.piMap fun _ => hψ) E'.bijective

/-! ## Trace monomials -/

section Trace

variable {R V V' M M' : Type*} [CommRing R] [AddCommGroup V] [Module R V] [AddCommGroup V']
variable [Module R V'] [AddCommGroup M] [Module R M] [AddCommGroup M'] [Module R M']
variable {j : V →ₗ[R] V'} {r : V' →ₗ[R] V} (hrj : r ∘ₗ j = LinearMap.id)

/-- The Lie algebra map `X ↦ j X r` from `End(V)` to `End(V')`, for `r j = 1`. -/
def endInclusion : Module.End R V →ₗ⁅R⁆ Module.End R V' where
  toFun X := j ∘ₗ X ∘ₗ r
  map_add' X Y := by rw [LinearMap.add_comp, LinearMap.comp_add]
  map_smul' c X := by rw [LinearMap.smul_comp, LinearMap.comp_smul]; rfl
  map_lie' {X Y} := by
    have h : ∀ v, r (j v) = v := LinearMap.congr_fun hrj
    ext v
    change j (X (Y (r v)) - Y (X (r v))) = j (X (r (j (Y (r v))))) - j (Y (r (j (X (r v)))))
    rw [h, h, map_sub]

theorem endInclusion_apply (X : Module.End R V) : endInclusion hrj X = j ∘ₗ X ∘ₗ r := rfl

variable {ι ι' α : Type*} [Fintype ι] [DecidableEq ι] [Fintype ι'] [DecidableEq ι'] [Fintype α]
  [DecidableEq α] (b : Module.Basis ι R V) (b' : Module.Basis ι' R V')

omit [DecidableEq ι'] in
/-- **Trace monomials are stable.** -/
theorem permTrace_inclusion (σ : Perm α) (X : α → Module.End R V) :
    permTrace b' σ (fun a => endInclusion hrj (X a)) = permTrace b σ X := by
  have h : ∀ v, r (j v) = v := LinearMap.congr_fun hrj
  have e : (permTrace b' σ).compLinearMap (fun _ => (endInclusion hrj).toLinearMap) =
      permTrace b σ := ext_rankOne (b := b) fun p q => by
    have h₁ : ∀ i k, endInclusion hrj (rankOne b i k) = (b.coord k ∘ₗ r).smulRight (j (b i)) :=
      fun i k => by ext v; simp [endInclusion_apply, rankOne]
    refine Eq.trans (congrArg (permTrace b' σ) (funext fun a => h₁ (p a) (q a))) ?_
    rw [permTrace_smulRight]
    simp only [rankOne, permTrace_smulRight, LinearMap.comp_apply, h]
  exact DFunLike.congr_fun e X

/-- Restriction of an invariant form is the invariant form with the same coefficients. -/
theorem altInvariantEquiv_inclusion (ψ : M →ₗ[R] M') (e : α ↪ ι) (e' : α ↪ ι')
    (h2 : ∀ x : M, (2 : ℕ) • x = 0 → x = 0) (h2' : ∀ x : M', (2 : ℕ) • x = 0 → x = 0)
    (m : signClassFunctions R M α) (m' : signClassFunctions R M' α)
    (hm : ∀ σ, (m' : Perm α → M') σ = ψ ((m : Perm α → M) σ)) (X : α → Module.End R V) :
    ψ ((altInvariantEquiv b' e' h2 m : Module.End R V' [⋀^α]→ₗ[R] M)
      fun a => endInclusion hrj (X a)) =
        (altInvariantEquiv b e h2' m' : Module.End R V [⋀^α]→ₗ[R] M') X := by
  change ψ (ofCoeffs b' (m : Perm α → M) _) = ofCoeffs b (m' : Perm α → M') X
  rw [ofCoeffs_apply, ofCoeffs_apply, map_sum]
  refine Finset.sum_congr rfl fun σ _ => ?_
  rw [map_smul, permTrace_inclusion hrj b b', hm]

/-- Coefficients of an invariant form, transported along `ψ`. -/
def mapSignClass (ψ : M →ₗ[R] M') (m : signClassFunctions R M α) : signClassFunctions R M' α :=
  ⟨fun σ => ψ ((m : Perm α → M) σ), fun τ σ => by
    change ψ ((m : Perm α → M) _) = _
    rw [m.2 τ σ, Units.smul_def, Units.smul_def, map_zsmul]⟩

end Trace

/-! ## The orthogonal group -/

section Orthogonal

variable {R : Type u} [CommRing R] {V V' : Type v} {M M' : Type w} {ι ι' : Type*}
variable [AddCommGroup V] [Module R V] [AddCommGroup V'] [Module R V'] [AddCommGroup M] [Module R M]
variable [AddCommGroup M'] [Module R M'] [Fintype ι] [DecidableEq ι] [Fintype ι'] [DecidableEq ι']
variable {B : LinearMap.BilinForm R V} {B' : LinearMap.BilinForm R V'} {b : Module.Basis ι R V}
  {b' : Module.Basis ι' R V'} (hB : IsOrthonormalBasis B b) (hB' : IsOrthonormalBasis B' b')
variable {j : V →ₗ[R] V'} (hj : ∀ x y, B' (j x) (j y) = B x y)

/-- The adjoint of a linear map out of a space with an orthonormal basis. -/
noncomputable def coisometry (B' : LinearMap.BilinForm R V') (b : Module.Basis ι R V)
    (j : V →ₗ[R] V') : V' →ₗ[R] V := ∑ i, (B' (j (b i))).smulRight (b i)

include hB in
theorem apply_coisometry (x : V) (y : V') : B x (coisometry B' b j y) = B' (j x) y := by
  rw [coisometry, LinearMap.sum_apply, map_sum]
  conv_rhs => rw [← b.sum_repr x, map_sum, map_sum, LinearMap.sum_apply]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [LinearMap.smulRight_apply, map_smul, hB.apply_right, map_smul, map_smul,
    LinearMap.smul_apply, smul_eq_mul, smul_eq_mul, mul_comm]; rfl

include hB hj in
theorem coisometry_comp : coisometry B' b j ∘ₗ j = LinearMap.id := by
  refine LinearMap.ext fun y => b.ext_elem fun i => ?_
  have h : ∀ z, b.repr z i = B (b i) z := fun z => (hB.apply_left i z).symm
  rw [h, h, LinearMap.comp_apply, apply_coisometry hB, hj, LinearMap.id_apply]

/-- `j g r + (1 - j r)`: the extension of `g` by the identity on the complement of `j V`. -/
def extendEnd (j : V →ₗ[R] V') (r : V' →ₗ[R] V) (g : Module.End R V) : Module.End R V' :=
  j ∘ₗ g ∘ₗ r + (LinearMap.id - j ∘ₗ r)

theorem extendEnd_apply (j : V →ₗ[R] V') (r : V' →ₗ[R] V) (g : Module.End R V) (x : V') :
    extendEnd j r g x = j (g (r x)) + (x - j (r x)) := rfl

theorem extendEnd_mul {j : V →ₗ[R] V'} {r : V' →ₗ[R] V} (hrj : r ∘ₗ j = LinearMap.id)
    (g h : Module.End R V) : extendEnd j r g * extendEnd j r h = extendEnd j r (g * h) := by
  have e : ∀ v, r (j v) = v := LinearMap.congr_fun hrj
  ext x
  simp only [Module.End.mul_apply, extendEnd_apply, map_add, map_sub, e, sub_self, add_zero]
  abel

theorem extendEnd_one (j : V →ₗ[R] V') (r : V' →ₗ[R] V) : extendEnd j r 1 = 1 := by
  ext x; simp [extendEnd_apply]

/-- The extension of an automorphism by the identity. -/
def extendUnit {j : V →ₗ[R] V'} {r : V' →ₗ[R] V} (hrj : r ∘ₗ j = LinearMap.id)
    (g : (Module.End R V)ˣ) : (Module.End R V')ˣ where
  val := extendEnd j r g
  inv := extendEnd j r (g⁻¹ : (Module.End R V)ˣ)
  val_inv := by rw [extendEnd_mul hrj, Units.mul_inv, extendEnd_one]
  inv_val := by rw [extendEnd_mul hrj, Units.inv_mul, extendEnd_one]

theorem endInclusion_conj {j : V →ₗ[R] V'} {r : V' →ₗ[R] V} (hrj : r ∘ₗ j = LinearMap.id)
    (g h X : Module.End R V) :
    endInclusion hrj (g * X * h) = extendEnd j r g * endInclusion hrj X * extendEnd j r h := by
  have e : ∀ v, r (j v) = v := LinearMap.congr_fun hrj
  ext x
  simp only [Module.End.mul_apply, extendEnd_apply, endInclusion_apply, LinearMap.comp_apply,
    map_add, map_sub, e, sub_self, add_zero]

include hB hB' hj in
theorem extendUnit_mem (g : orthogonalGroup B) :
    extendUnit (coisometry_comp hB hj) (g : (Module.End R V)ˣ) ∈ orthogonalGroup B' := by
  set r := coisometry B' b j with hr
  have e : ∀ v, r (j v) = v := LinearMap.congr_fun (coisometry_comp hB hj)
  have adj : ∀ x y, B' (j x) y = B x (r y) := fun x y => (apply_coisometry hB x y).symm
  have adj' : ∀ x y, B' x (j y) = B (r x) y := fun x y => by
    rw [hB'.symm, adj, hB.symm]
  intro x y
  change B' (extendEnd j r _ x) (extendEnd j r _ y) = _
  simp only [extendEnd_apply, map_add, map_sub, LinearMap.add_apply, LinearMap.sub_apply, adj, adj',
    e, g.2 (r x) (r y)]
  abel

variable [LieRingModule (Module.End R V) M] [LieModule R (Module.End R V) M]
variable [LieModule.IsTrivial (Module.End R V) M]
variable [LieRingModule (Module.End R V') M'] [LieModule R (Module.End R V') M']
variable [LieModule.IsTrivial (Module.End R V') M']

include hB hB' in
theorem endInclusion_mem_skewAdjoint {X : Module.End R V} (hX : X ∈ skewAdjointLieSubalgebra B) :
    endInclusion (coisometry_comp hB hj) X ∈ skewAdjointLieSubalgebra B' := by
  rw [mem_skewAdjoint_iff] at hX ⊢
  intro x y
  change B' (j (X (coisometry B' b j x))) y = -B' x (j (X (coisometry B' b j y)))
  rw [← apply_coisometry hB, hX, hB'.symm x, ← apply_coisometry hB, hB.symm (X _)]

include hB hB' in
theorem endInclusion_mem_selfAdjoint {X : Module.End R V} (hX : X ∈ B.selfAdjointSubmodule) :
    endInclusion (coisometry_comp hB hj) X ∈ B'.selfAdjointSubmodule := by
  intro x y
  change B' (j (X (coisometry B' b j x))) y = B' x (j (X (coisometry B' b j y)))
  rw [← apply_coisometry hB, hX, hB'.symm x, ← apply_coisometry hB, hB.symm (X _)]

/-- **The inclusion `(𝔤𝔩(V), O(V)) → (𝔤𝔩(V'), O(V'))`** of an isometry `j : V → V'`, with a map of
coefficients. -/
noncomputable def orthogonalInclusion (ψ : M' →ₗ[R] M) :
    RelHom (skewAdjointLieSubalgebra B') (orthogonalSymmetries M' B')
      (skewAdjointLieSubalgebra B) (orthogonalSymmetries M B) where
  φ := endInclusion (coisometry_comp hB hj)
  ψ := ψ
  compat x m := by rw [trivial_lie_zero, trivial_lie_zero, map_zero]
  map_mem _ hX := endInclusion_mem_skewAdjoint hB hB' hj hX
  symm g := ⟨⟨_, extendUnit_mem hB hB' hj g⟩, fun X => endInclusion_conj _ _ _ X, fun _ => rfl⟩

/-- **Stability for the orthogonal group.** For `n ≤ rank V`, restriction along an isometry
`V → V'` is the identity on the partitions of `n` into distinct parts `≡ 1 mod 4`. -/
theorem relCohomologyOrthogonalGroupEquiv_relMap (ψ : M' →ₗ[R] M) {n : ℕ} (e : Fin n ↪ ι)
    (e' : Fin n ↪ ι') (hu : IsUnit (2 : R))
    (x : relCohomology (skewAdjointLieSubalgebra B') (orthogonalSymmetries M' B') n)
    (p : DistinctOneModFour (Fintype.card (Fin n))) :
    relCohomologyOrthogonalGroupEquiv M hB e hu (relMap (orthogonalInclusion hB hB' hj ψ) n x) p =
      ψ (relCohomologyOrthogonalGroupEquiv M' hB' e' hu x p) := by
  have h2 : ∀ x : M, (2 : ℕ) • x = 0 → x = 0 := eq_zero_of_two_nsmul_of_isUnit hu
  have h2' : ∀ x : M', (2 : ℕ) • x = 0 → x = 0 := eq_zero_of_two_nsmul_of_isUnit hu
  have hs := hB.isSymmetricPair (orthogonalSymmetries M B) hu orthogonalSymmetries_inner
  have hs' := hB'.isSymmetricPair (orthogonalSymmetries M' B') hu orthogonalSymmetries_inner
  obtain ⟨m, hm⟩ := exists_restrict_eq hB' (orthogonalSymmetries M' B') e' hu
    orthogonalSymmetries_inner (orthogonalSymmetries_refl hB') (fun _ _ => rfl)
    (hs'.relCohomologyEquivInvForms n x)
  have key : (hs.relCohomologyEquivInvForms n (relMap (orthogonalInclusion hB hB' hj ψ) n x) :
      B.selfAdjointSubmodule [⋀^Fin n]→ₗ[R] M) = (altInvariantEquiv b e h2 (mapSignClass ψ m) :
        Module.End R V [⋀^Fin n]→ₗ[R] M).compLinearMap B.selfAdjointSubmodule.subtype := by
    ext X
    rw [invForms_relMap (orthogonalInclusion hB hB' hj ψ) hs' hs n x X
      (fun i => ⟨_, endInclusion_mem_selfAdjoint hB hB' hj (X i).2⟩) fun _ => rfl, ← hm]
    exact altInvariantEquiv_inclusion (coisometry_comp hB hj) b b' ψ e e' h2' h2 m _
      (fun _ => rfl) fun i => (X i : Module.End R V)
  change cycleValues hB e (hs.relCohomologyEquivInvForms n
      (relMap (orthogonalInclusion hB hB' hj ψ) n x) : B.selfAdjointSubmodule [⋀^Fin n]→ₗ[R] M) p =
    ψ (cycleValues hB' e' (hs'.relCohomologyEquivInvForms n x :
      B'.selfAdjointSubmodule [⋀^Fin n]→ₗ[R] M') p)
  rw [key, ← hm, cycleValues_restrict, cycleValues_restrict, map_nsmul]
  rfl

/-- **Stability for the orthogonal group**: for `n ≤ rank V`, restriction along an isometry
`V → V'` is an isomorphism `Hⁿ(𝔤𝔩(V'), O(V'); M) → Hⁿ(𝔤𝔩(V), O(V); M)`. -/
theorem relMap_orthogonalInclusion_bijective (ψ : M' →ₗ[R] M) (hψ : Bijective ψ) {n : ℕ}
    (e : Fin n ↪ ι) (e' : Fin n ↪ ι') (hu : IsUnit (2 : R)) :
    Bijective (relMap (orthogonalInclusion hB hB' hj ψ) n) :=
  bijective_of_values (relCohomologyOrthogonalGroupEquiv M hB e hu).toEquiv
    (relCohomologyOrthogonalGroupEquiv M' hB' e' hu).toEquiv _ ψ hψ
    (relCohomologyOrthogonalGroupEquiv_relMap hB hB' hj ψ e e' hu)

end Orthogonal

/-! ## Semilinear involutions -/

section Semilinear

variable {R : Type u} {S : Type*} [CommRing R] [CommRing S] [StarRing S] [Algebra R S]
variable {ε : Sˣ} (hq : IsQuadratic R S ε)

section Coefficients

variable {V : Type v} [AddCommGroup V] [Module S V] [Module R V] [IsScalarTower R S V]
variable (θ : SemilinearInvolution S (Module.End S V))
variable {M : Type w} [AddCommGroup M] [Module R M] [Module S M] [IsScalarTower R S M]
variable [LieRingModule (Module.End S V) M] [LieModule R (Module.End S V) M]
variable [LieModule.IsTrivial (Module.End S V) M]
variable {G : Type*} (T : Symmetries R (Module.End S V) M G) {ι : Type*} [Fintype ι] [DecidableEq ι]
  (b : Module.Basis ι S V) {n : ℕ} (e : Fin n ↪ ι)
  (hT : ∀ g x, T.onLie g (θ.toAddMonoidHom x) = θ.toAddMonoidHom (T.onLie g x))
  (hinner : ∀ g, ∃ u : (Module.End S V)ˣ, ∀ X, T.onLie g X = u * X * (u⁻¹ : (Module.End S V)ˣ))
  (hmod : ∀ g m, T.onMod g m = m)

/-- The invariant form on `P` of a class is the restriction of the `End(V)`-invariant form whose
coefficients are the values of the class. -/
theorem SemilinearInvolution.exists_coefficients (x : relCohomology (θ.fixed hq) T n) :
    ∃ m : signClassFunctions S M (Fin n),
      (∀ q, θ.relCohomologyEndEquiv hq T b n e hT hinner hmod x q =
        (m : Perm (Fin n) → M) (repr q.1)) ∧
      ∀ p : Fin n → θ.antifixed hq,
        ((θ.isSymmetricPair hq T hT).relCohomologyEquivInvForms n x :
          θ.antifixed hq [⋀^Fin n]→ₗ[R] M) p =
        (altInvariantEquiv b e (SemilinearInvolution.eq_zero_of_two_nsmul hq) m :
          Module.End S V [⋀^Fin n]→ₗ[S] M) fun i => (p i : Module.End S V) := by
  have hsymm : ∀ g, ∀ F ∈ lieInvariantForms S (Module.End S V) M n, ∀ X : Fin n → Module.End S V,
      T.onMod g (F fun i => T.onLie g (X i)) = F X := fun g F hF X => by
    obtain ⟨u, hu⟩ := hinner g
    rw [lieInvariantForms_end] at hF
    simp only [hu, hmod]
    exact IsInvariant.conj b e hF u X
  let F₀ := θ.relCohomologyEquiv hq T n hT hsymm x
  let F₁ : altInvariants S V M (Fin n) := LinearEquiv.ofEq _ _ (lieInvariantForms_end S V M n) F₀
  let E := altInvariantEquiv b e (SemilinearInvolution.eq_zero_of_two_nsmul (M := M) hq)
  refine ⟨E.symm F₁, fun q => rfl, fun p => ?_⟩
  have h₁ : E (E.symm F₁) = F₁ := E.apply_symm_apply F₁
  refine Eq.trans ?_ (DFunLike.congr_fun (congrArg Subtype.val h₁)
    fun i => (p i : Module.End S V)).symm
  have h₂ := (LinearEquiv.ofBijective _ ((θ.isSymmetricPair hq T hT).restrictForms_bijective n
    (fun g F hF p => hsymm g F hF fun i => (p i : Module.End S V)) (θ.span_fixed hq)
    (θ.isBaseChange hq) (SemilinearInvolution.eq_zero_of_two_nsmul hq))).apply_symm_apply
      ((θ.isSymmetricPair hq T hT).relCohomologyEquivInvForms n x)
  exact (DFunLike.congr_fun (congrArg Subtype.val h₂) p).symm

end Coefficients

variable {V V' : Type v} {M M' : Type w}
variable [AddCommGroup V] [Module S V] [Module R V] [IsScalarTower R S V]
variable [AddCommGroup V'] [Module S V'] [Module R V'] [IsScalarTower R S V']
variable [AddCommGroup M] [Module R M] [Module S M] [IsScalarTower R S M]
variable [AddCommGroup M'] [Module R M'] [Module S M'] [IsScalarTower R S M']
variable [LieRingModule (Module.End S V) M] [LieModule R (Module.End S V) M]
variable [LieModule.IsTrivial (Module.End S V) M]
variable [LieRingModule (Module.End S V') M'] [LieModule R (Module.End S V') M']
variable [LieModule.IsTrivial (Module.End S V') M']
variable (θ : SemilinearInvolution S (Module.End S V)) (θ' : SemilinearInvolution S (Module.End S V'))
variable {G G' ι ι' : Type*} (T : Symmetries R (Module.End S V) M G)
  (T' : Symmetries R (Module.End S V') M' G') [Fintype ι] [DecidableEq ι] [Fintype ι']
  [DecidableEq ι'] (b : Module.Basis ι S V) (b' : Module.Basis ι' S V')

/-- **Stability for semilinear involutions.** Let `F` be a map from `(End(V), θ)` to
`(End(V'), θ')` of the form `X ↦ j X r` with `r j = 1`. For `n ≤ rank V`, restriction along `F` is
the identity on the partitions of `n` into distinct odd parts. -/
theorem SemilinearInvolution.relCohomologyEndEquiv_relMap {n : ℕ} (e : Fin n ↪ ι) (e' : Fin n ↪ ι')
    (hT : ∀ g x, T.onLie g (θ.toAddMonoidHom x) = θ.toAddMonoidHom (T.onLie g x))
    (hinner : ∀ g, ∃ u : (Module.End S V)ˣ, ∀ X, T.onLie g X = u * X * (u⁻¹ : (Module.End S V)ˣ))
    (hmod : ∀ g m, T.onMod g m = m)
    (hT' : ∀ g x, T'.onLie g (θ'.toAddMonoidHom x) = θ'.toAddMonoidHom (T'.onLie g x))
    (hinner' : ∀ g, ∃ u : (Module.End S V')ˣ,
      ∀ X, T'.onLie g X = u * X * (u⁻¹ : (Module.End S V')ˣ))
    (hmod' : ∀ g m, T'.onMod g m = m)
    (F : RelHom (θ'.fixed hq) T' (θ.fixed hq) T) {j : V →ₗ[S] V'} {r : V' →ₗ[S] V}
    (hrj : r ∘ₗ j = LinearMap.id) (hF : ∀ X, F.φ X = endInclusion hrj X)
    (hθ : ∀ X, endInclusion hrj (θ.toAddMonoidHom X) = θ'.toAddMonoidHom (endInclusion hrj X))
    (ψ : M' →ₗ[S] M) (hψ : ∀ m, F.ψ m = ψ m)
    (x : relCohomology (θ'.fixed hq) T' n) (q : OddDistinct (Fintype.card (Fin n))) :
    θ.relCohomologyEndEquiv hq T b n e hT hinner hmod (relMap F n x) q =
      ψ (θ'.relCohomologyEndEquiv hq T' b' n e' hT' hinner' hmod' x q) := by
  have h2 := SemilinearInvolution.eq_zero_of_two_nsmul (M := M) hq
  have h2' := SemilinearInvolution.eq_zero_of_two_nsmul (M := M') hq
  obtain ⟨m', hm', hf'⟩ := exists_coefficients hq θ' T' b' e' hT' hinner' hmod' x
  obtain ⟨m, hm, hf⟩ := exists_coefficients hq θ T b e hT hinner hmod (relMap F n x)
  have key : m = mapSignClass ψ m' := by
    refine (altInvariantEquiv b e h2).injective (Subtype.ext
      (AlternatingMap.coe_multilinearMap_injective (ext_of_isBaseChange (θ.isBaseChange hq)
        fun p => ?_)))
    refine (hf p).symm.trans ?_
    have hP : ∀ i, F.φ (p i) ∈ θ'.antifixed hq := fun i => by
      rw [mem_antifixed, hF, ← hθ, (θ.mem_antifixed hq).1 (p i).2, map_neg]
    rw [invForms_relMap F (θ'.isSymmetricPair hq T' hT') (θ.isSymmetricPair hq T hT) n x p
      (fun i => ⟨_, hP i⟩) fun _ => rfl, hf', hψ]
    simp only [hF]
    exact altInvariantEquiv_inclusion hrj b b' ψ e e' h2' h2 m' _ (fun _ => rfl)
      fun i => (p i : Module.End S V)
  rw [hm, hm', key]; rfl

end Semilinear

end LieCohomology
