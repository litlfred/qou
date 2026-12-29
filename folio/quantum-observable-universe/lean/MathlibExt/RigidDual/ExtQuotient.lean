import MathlibExt.RigidDual.ExtVanishing

set_option backward.isDefEq.respectTransparency false

/-!
# Ext into the dual for modules over a quotient by one element

`Q` is a commutative ring, `δ` in `Q` is not a zero divisor, and `P = Q / δ`. `E` is a `Q`-algebra that is projective as
a module, not necessarily commutative, and `M` is a left `E`-module killed by `δ` that is projective over `P`. Then

* `hom_omega_eq_zero` : `Hom_E (M, Omega Q E) = 0`;
* `extOneEquiv` : `Ext¹_E (M, Omega Q E)` is `Hom_Q (M, P)`;
* `ext_omega_eq_zero_of_quotient` : `Extⁱ_E (M, Omega Q E) = 0` for `i ≥ 2`.

The isomorphism takes the action of `c` in `E` on `Omega Q E` from the right to composition with the action of `c` on `M`.
-/

set_option autoImplicit false

open MulOpposite CategoryTheory Abelian

noncomputable section

namespace MathlibExt.RigidDual

universe u w

section Kernel

variable {Q P F M : Type*} [CommRing Q] [CommRing P] [Algebra Q P] [AddCommGroup F] [Module Q F] [AddCommGroup M]
  [Module Q M] [Module P M] [IsScalarTower Q P M]

/-- A linear map with values in `δ Q` is `δ` times a linear map. -/
theorem exists_div {δ : Q} (hδ : δ ∈ nonZeroDivisors Q) (g : F →ₗ[Q] Q) (h : ∀ y, ∃ r, g y = δ * r) :
    ∃ g' : F →ₗ[Q] Q, ∀ y, g y = δ * g' y := by
  choose r hr using h
  have key : ∀ a b, δ * a = δ * b → a = b := fun a b => (mul_cancel_left_mem_nonZeroDivisors hδ).1
  exact ⟨{ toFun := r
           map_add' := fun y z => key _ _ (by rw [← hr, map_add, hr, hr, mul_add])
           map_smul' := fun q y => key _ _ (by
             rw [← hr, map_smul, hr, RingHom.id_apply, smul_eq_mul, smul_eq_mul, mul_left_comm]) }, hr⟩

theorem smul_eq_zero_of_quotient {δ : Q} (hP : ∀ q : Q, algebraMap Q P q = 0 ↔ ∃ r, q = δ * r) (m : M) : δ • m = 0 := by
  rw [← algebraMap_smul P, (hP δ).2 ⟨1, (mul_one δ).symm⟩, zero_smul]

/-- A module that is projective over `Q / δ` has projective dimension at most one over `Q`: the kernel of a surjection
from a projective `Q`-module is projective. -/
theorem ker_projective_of_quotient {δ : Q} (hδ : δ ∈ nonZeroDivisors Q) (hs : Function.Surjective (algebraMap Q P))
    (hP : ∀ q : Q, algebraMap Q P q = 0 ↔ ∃ r, q = δ * r) [Module.Projective Q F] [Module.Projective P M]
    (π : F →ₗ[Q] M) (hπ : Function.Surjective π) : Module.Projective Q (LinearMap.ker π) := by
  obtain ⟨σ, hσ⟩ := Module.projective_def'.1 (inferInstance : Module.Projective P M)
  let q : (M →₀ Q) →ₗ[Q] (M →₀ P) := Finsupp.mapRange.linearMap (Algebra.linearMap Q P)
  have hq : Function.Surjective q := Finsupp.mapRange_surjective _ (map_zero _) hs
  obtain ⟨θ, hθ⟩ := Module.projective_lifting_property q (σ.restrictScalars Q ∘ₗ π) hq
  obtain ⟨l, hl⟩ := Module.projective_lifting_property π
    ((Finsupp.linearCombination P (id : M → M)).restrictScalars Q ∘ₗ q) hπ
  have h1 : ∀ x, π (l (θ x)) = π x := fun x => by
    have a := LinearMap.congr_fun hl (θ x)
    have b := LinearMap.congr_fun hθ x
    rw [LinearMap.comp_apply] at a b
    rw [a, LinearMap.comp_apply, b]
    exact LinearMap.congr_fun hσ (π x)
  have h2 : ∀ x : LinearMap.ker π, ∀ m, ∃ r, θ x m = δ * r := fun x m => by
    rw [← hP]
    have b := LinearMap.congr_fun hθ (x : F)
    rw [LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.mem_ker.1 x.2, map_zero] at b
    exact DFunLike.congr_fun b m
  have key : ∀ a b : Q, δ * a = δ * b → a = b := fun a b => (mul_cancel_left_mem_nonZeroDivisors hδ).1
  have h3 : ∀ x : LinearMap.ker π, ∃ y : M →₀ Q, θ x = δ • y := fun x => by
    choose r hr using h2 x
    refine ⟨Finsupp.onFinset (θ x).support r fun m hm => Finsupp.mem_support_iff.2 fun h0 => hm (key _ _ ?_),
      Finsupp.ext fun m => hr m⟩
    rw [← hr, h0, mul_zero]
  choose g hg using h3
  have key' : ∀ a b : M →₀ Q, δ • a = δ • b → a = b := fun a b h => Finsupp.ext fun m => key _ _ (DFunLike.congr_fun h m)
  let g' : LinearMap.ker π →ₗ[Q] (M →₀ Q) :=
    { toFun := g
      map_add' := fun x y => key' _ _ (by rw [← hg, smul_add, ← hg, ← hg, ← map_add]; rfl)
      map_smul' := fun r x => key' _ _ (by rw [← hg, RingHom.id_apply, smul_comm, ← hg, ← map_smul]; rfl) }
  let i : LinearMap.ker π →ₗ[Q] F × (M →₀ Q) := (LinearMap.ker π).subtype.prod g'
  let a : F →ₗ[Q] LinearMap.ker π := LinearMap.codRestrict _ (LinearMap.id - l ∘ₗ θ) fun x => by
    rw [LinearMap.mem_ker, LinearMap.sub_apply, map_sub, LinearMap.id_apply, LinearMap.comp_apply, h1, sub_self]
  let b : (M →₀ Q) →ₗ[Q] LinearMap.ker π := LinearMap.codRestrict _ (δ • l) fun x => by
    rw [LinearMap.mem_ker, LinearMap.smul_apply, map_smul, smul_eq_zero_of_quotient (P := P) hP]
  refine Module.Projective.of_split i (a.coprod b) (LinearMap.ext fun x => Subtype.ext ?_)
  change ((x : F) - l (θ x)) + δ • l (g x) = x
  rw [hg, map_smul, sub_add_cancel]

end Kernel

variable {Q P E : Type u} [CommRing Q] [CommRing P] [Algebra Q P] [Ring E] [Algebra Q E]
  {M : Type u} [AddCommGroup M] [Module Q M] [Module P M] [IsScalarTower Q P M] [Module E M] [IsScalarTower Q E M]
  {δ : Q} (hδ : δ ∈ nonZeroDivisors Q) (hs : Function.Surjective (algebraMap Q P))
  (hP : ∀ q : Q, algebraMap Q P q = 0 ↔ ∃ r, q = δ * r)

include hδ hP in
/-- There is no homomorphism from a module killed by `δ` to the dual. -/
theorem hom_omega_eq_zero (f : M →ₗ[E] Omega Q E) : f = 0 := LinearMap.ext fun m => Omega.ext fun b => by
  have h : δ * f m b = δ * 0 := by
    rw [mul_zero, ← Omega.smul_apply, ← LinearMap.map_smul_of_tower, smul_eq_zero_of_quotient (P := P) hP, map_zero,
      Omega.zero_apply]
  exact (mul_cancel_left_mem_nonZeroDivisors hδ).1 h

section Cover

variable (E M) in
/-- The free cover of `M`. -/
def coverMap : (M →₀ E) →ₗ[E] M := Finsupp.linearCombination E id

theorem coverMap_surjective : Function.Surjective (coverMap E M) := Finsupp.linearCombination_id_surjective E M

variable (E M) in
/-- The short exact sequence of the free cover of `M`. -/
def coverSeq : ShortComplex (ModuleCat.{u} E) :=
  ShortComplex.mk (X₁ := ModuleCat.of E (LinearMap.ker (coverMap E M))) (X₂ := ModuleCat.of E (M →₀ E)) (X₃ := ModuleCat.of E M)
    (ModuleCat.ofHom (LinearMap.ker (coverMap E M)).subtype) (ModuleCat.ofHom (coverMap E M))
    (ModuleCat.hom_ext (LinearMap.ext fun y : LinearMap.ker (coverMap E M) => y.2))

theorem coverSeq_shortExact : (coverSeq E M).ShortExact where
  exact := (ShortComplex.moduleCat_exact_iff _).2 fun y hy => ⟨⟨y, hy⟩, rfl⟩
  mono_f := (ModuleCat.mono_iff_injective _).2 Subtype.val_injective
  epi_g := (ModuleCat.epi_iff_surjective _).2 coverMap_surjective

instance : Projective (coverSeq E M).X₂ :=
  ModuleCat.projective_of_free (Finsupp.basisSingleOne (R := E) (ι := M))

end Cover

variable [HasExt.{w} (ModuleCat.{u} E)] [Module.Projective Q E] [Module.Projective P M]

include hδ hs hP in
/-- **The Ext groups into the dual vanish from degree two on.** -/
theorem ext_omega_eq_zero_of_quotient (i : ℕ)
    (x : Ext (ModuleCat.of E M) (ModuleCat.of E (Omega Q E)) (i + 2)) : x = 0 := by
  obtain ⟨x₁, rfl⟩ := Ext.contravariant_sequence_exact₃ (coverSeq_shortExact (E := E) (M := M)) _ x
    (Ext.eq_zero_of_projective _) (n₀ := i + 1) (by omega)
  haveI : Module.Projective Q (M →₀ E) := finsupp_projective M
  haveI : Module.Projective Q (LinearMap.ker (coverMap E M)) :=
    ker_projective_of_quotient hδ hs hP ((coverMap E M).restrictScalars Q) coverMap_surjective
  rw [ext_omega_eq_zero (R := Q) i (LinearMap.ker (coverMap E M)) x₁, Ext.comp_zero]

omit [Module.Projective Q E] [Module.Projective P M] in
/-- `x` is the class of `f`: a lift `g` of `f` to the free cover is `δ h` on the kernel, and `x` is the image of `h`
under the connecting map. -/
def IsClass (δ : Q) (f : M →ₗ[Q] P) (x : Ext (ModuleCat.of E M) (ModuleCat.of E (Omega Q E)) 1) : Prop :=
  ∃ (g : (M →₀ E) →ₗ[Q] Q) (h : LinearMap.ker (coverMap E M) →ₗ[Q] Q),
    (∀ y, algebraMap Q P (g y) = f (coverMap E M y)) ∧ (∀ k : LinearMap.ker (coverMap E M), g k = δ * h k) ∧
    x = (coverSeq_shortExact (E := E) (M := M)).extClass.comp
      (Ext.mk₀ (ModuleCat.ofHom ((homOmega Q E (LinearMap.ker (coverMap E M))).symm h))) (add_zero 1)

omit [Module.Projective Q E] [Module.Projective P M] [Module P M] [IsScalarTower Q P M] [IsScalarTower Q E M] in
theorem IsClass.sub {f f' : M →ₗ[Q] P} {x x' : Ext (ModuleCat.of E M) (ModuleCat.of E (Omega Q E)) 1}
    (hx : IsClass δ f x) (hx' : IsClass δ f' x') : IsClass δ (f - f') (x - x') := by
  obtain ⟨g, h, h1, h2, rfl⟩ := hx
  obtain ⟨g', h', h1', h2', rfl⟩ := hx'
  refine ⟨g - g', h - h', fun y => ?_, fun k => ?_, ?_⟩
  · rw [LinearMap.sub_apply, map_sub, h1, h1', LinearMap.sub_apply]
  · rw [LinearMap.sub_apply, h2, h2', LinearMap.sub_apply, mul_sub]
  · rw [sub_eq_iff_eq_add, ← Ext.comp_add, ← Ext.mk₀_add]
    congr 2
    exact ModuleCat.hom_ext ((map_add (homOmega Q E (LinearMap.ker (coverMap E M))).symm _ _).symm.trans
      (congrArg _ (sub_add_cancel h h'))).symm

omit [Module.Projective P M] [Module P M] [IsScalarTower Q P M] in
include hδ hs hP in
theorem exists_isClass (f : M →ₗ[Q] P) :
    ∃ x : Ext (ModuleCat.of E M) (ModuleCat.of E (Omega Q E)) 1, IsClass δ f x := by
  haveI : Module.Projective Q (M →₀ E) := finsupp_projective M
  obtain ⟨g, hg⟩ := Module.projective_lifting_property (Algebra.linearMap Q P)
    (f ∘ₗ (coverMap E M).restrictScalars Q) hs
  have hg' : ∀ y, algebraMap Q P (g y) = f (coverMap E M y) := fun y => LinearMap.congr_fun hg y
  obtain ⟨h, hh⟩ := exists_div hδ (g ∘ₗ ((LinearMap.ker (coverMap E M)).subtype.restrictScalars Q))
    fun k : LinearMap.ker (coverMap E M) => by
    rw [← hP]
    exact (hg' k).trans (by rw [LinearMap.mem_ker.1 k.2, map_zero])
  exact ⟨_, g, h, hg', hh, rfl⟩

omit [Module.Projective Q E] [Module.Projective P M] in
include hP in
theorem exists_of_class (x : Ext (ModuleCat.of E M) (ModuleCat.of E (Omega Q E)) 1) :
    ∃ f : M →ₗ[Q] P, IsClass δ f x := by
  obtain ⟨x₁, rfl⟩ := Ext.contravariant_sequence_exact₃ (coverSeq_shortExact (E := E) (M := M)) _ x
    (Ext.eq_zero_of_projective _) (n₀ := 0) (by omega)
  obtain ⟨φ, rfl⟩ := (Ext.mk₀_bijective _ _).2 x₁
  let h : LinearMap.ker (coverMap E M) →ₗ[Q] Q := homOmega Q E (LinearMap.ker (coverMap E M)) φ.hom
  have hm : ∀ y, δ • y ∈ LinearMap.ker (coverMap E M) := fun y => by
    rw [LinearMap.mem_ker, LinearMap.map_smul_of_tower, smul_eq_zero_of_quotient (P := P) hP]
  let g : (M →₀ E) →ₗ[Q] Q :=
    { toFun := fun y => h ⟨δ • y, hm y⟩
      map_add' := fun y z => by
        rw [← map_add]; exact congrArg h (Subtype.ext (smul_add δ y z))
      map_smul' := fun q y => by
        rw [RingHom.id_apply, ← map_smul]; exact congrArg h (Subtype.ext (smul_comm δ q y)) }
  have hg : ∀ k : LinearMap.ker (coverMap E M), g k = δ * h k := fun k => by
    rw [← smul_eq_mul, ← map_smul]; rfl
  let π : (M →₀ E) →ₗ[Q] M := (coverMap E M).restrictScalars Q
  have hk : LinearMap.ker π ≤ LinearMap.ker (Algebra.linearMap Q P ∘ₗ g) := fun k hk =>
    (hP _).2 ⟨_, hg ⟨k, hk⟩⟩
  refine ⟨(LinearMap.ker π).liftQ _ hk ∘ₗ (π.quotKerEquivOfSurjective coverMap_surjective).symm.toLinearMap,
    g, h, fun y => ?_, hg, ?_⟩
  · have : (π.quotKerEquivOfSurjective coverMap_surjective).symm (coverMap E M y) = Submodule.Quotient.mk y := by
      rw [LinearEquiv.symm_apply_eq]; rfl
    rw [LinearMap.comp_apply, LinearEquiv.coe_coe, this]
    rfl
  · congr 2
    exact ModuleCat.hom_ext ((homOmega Q E (LinearMap.ker (coverMap E M))).symm_apply_apply φ.hom).symm

omit [Module.Projective Q E] [Module.Projective P M] [Module P M] [IsScalarTower Q P M] [IsScalarTower Q E M] in
include hδ hP in
theorem IsClass.eq_zero_of_left {x : Ext (ModuleCat.of E M) (ModuleCat.of E (Omega Q E)) 1}
    (hx : IsClass δ (0 : M →ₗ[Q] P) x) : x = 0 := by
  obtain ⟨g, h, h1, h2, rfl⟩ := hx
  obtain ⟨g', hg'⟩ := exists_div hδ g fun y => (hP _).1 (h1 y)
  have : ModuleCat.ofHom ((homOmega Q E (LinearMap.ker (coverMap E M))).symm h) =
      (coverSeq E M).f ≫ ModuleCat.ofHom ((homOmega Q E (M →₀ E)).symm g') :=
    ModuleCat.hom_ext (LinearMap.ext fun k => Omega.ext fun b =>
      (mul_cancel_left_mem_nonZeroDivisors hδ).1 ((h2 (b • k)).symm.trans (hg' _)))
  rw [this, ← Ext.mk₀_comp_mk₀]
  exact (coverSeq_shortExact (E := E) (M := M)).extClass_comp_assoc _

omit [Module.Projective Q E] [Module.Projective P M] in
include hδ hP in
theorem IsClass.eq_zero_of_right {f : M →ₗ[Q] P}
    (hf : IsClass δ f (0 : Ext (ModuleCat.of E M) (ModuleCat.of E (Omega Q E)) 1)) : f = 0 := by
  obtain ⟨g, h, h1, h2, h3⟩ := hf
  obtain ⟨x₂, hx₂⟩ := Ext.contravariant_sequence_exact₁ (coverSeq_shortExact (E := E) (M := M)) _ _ (add_zero 1) h3.symm
  obtain ⟨φ, rfl⟩ := (Ext.mk₀_bijective _ _).2 x₂
  rw [Ext.mk₀_comp_mk₀] at hx₂
  have h4 := congrArg ModuleCat.Hom.hom ((Ext.mk₀_bijective _ _).1 hx₂)
  let h' : (M →₀ E) →ₗ[Q] Q := homOmega Q E (M →₀ E) φ.hom
  have h5 : ∀ k : LinearMap.ker (coverMap E M), h' k = h k := fun k => by
    have := DFunLike.congr_fun (LinearMap.congr_fun h4 k) (1 : E)
    exact this.trans (congrArg h (one_smul E k))
  have h6 : ∀ y, g y = δ * h' y := fun y => by
    have hm : δ • y ∈ LinearMap.ker (coverMap E M) := by
      rw [LinearMap.mem_ker, LinearMap.map_smul_of_tower, smul_eq_zero_of_quotient (P := P) hP]
    have := h2 ⟨δ • y, hm⟩
    rw [← h5] at this
    change g (δ • y) = δ * h' (δ • y) at this
    rw [map_smul, map_smul, smul_eq_mul, smul_eq_mul] at this
    exact (mul_cancel_left_mem_nonZeroDivisors hδ).1 this
  refine LinearMap.ext fun m => ?_
  obtain ⟨y, rfl⟩ := coverMap_surjective (E := E) m
  rw [← h1, LinearMap.zero_apply]
  exact (hP _).2 ⟨_, h6 y⟩

omit [Module.Projective Q E] [Module.Projective P M] [Module P M] [IsScalarTower Q P M] in
/-- The class of `f` composed with the action of `c` on `M` is the class of `f` followed by the action of `c` on the
dual from the right. -/
theorem IsClass.right {f : M →ₗ[Q] P} {x : Ext (ModuleCat.of E M) (ModuleCat.of E (Omega Q E)) 1}
    (hx : IsClass δ f x) (c : E) (ρ : Omega Q E →ₗ[E] Omega Q E) (hρ : ∀ F, ρ F = op c • F) :
    IsClass δ (f ∘ₗ Algebra.lsmul Q Q M c) (x.comp (Ext.mk₀ (ModuleCat.ofHom ρ)) (add_zero 1)) := by
  obtain ⟨g, h, h1, h2, rfl⟩ := hx
  refine ⟨g ∘ₗ Algebra.lsmul Q Q _ c, h ∘ₗ Algebra.lsmul Q Q (LinearMap.ker (coverMap E M)) c, fun y => ?_, fun k => h2 (c • k), ?_⟩
  · exact (h1 (c • y)).trans (congrArg f (map_smul (coverMap E M) c y))
  · rw [Ext.comp_assoc_of_third_deg_zero, Ext.mk₀_comp_mk₀]
    congr 2
    refine ModuleCat.hom_ext (LinearMap.ext fun k => Omega.ext fun b => ?_)
    change ρ ((homOmega Q E (LinearMap.ker (coverMap E M))).symm h k) b = h (c • b • k)
    rw [hρ, Omega.right_apply, homOmega_symm_apply, mul_smul]

omit [Module.Projective P M] in
/-- **The first Ext group into the dual** is `Hom (M, Q / δ)`, and the right action of `E` on the dual corresponds to
composition with the action on `M`. -/
theorem exists_extOneEquiv (hδ : δ ∈ nonZeroDivisors Q) (hs : Function.Surjective (algebraMap Q P))
    (hP : ∀ q : Q, algebraMap Q P q = 0 ↔ ∃ r, q = δ * r) :
    ∃ θ : (M →ₗ[Q] P) ≃+ Ext (ModuleCat.of E M) (ModuleCat.of E (Omega Q E)) 1, (∀ f, IsClass δ f (θ f)) ∧
      ∀ (c : E) (ρ : Omega Q E →ₗ[E] Omega Q E), (∀ F, ρ F = op c • F) → ∀ f,
        θ (f ∘ₗ Algebra.lsmul Q Q M c) = (θ f).comp (Ext.mk₀ (ModuleCat.ofHom ρ)) (add_zero 1) := by
  choose t ht using exists_isClass (E := E) (M := M) hδ hs hP
  have uniq : ∀ {f : M →ₗ[Q] P} {x y : Ext (ModuleCat.of E M) (ModuleCat.of E (Omega Q E)) 1}, IsClass δ f x →
      IsClass δ f y → x = y := fun hx hy => sub_eq_zero.1 (IsClass.eq_zero_of_left (P := P) hδ hP (by
        have := hx.sub hy
        rwa [sub_self] at this))
  have hadd : ∀ f f', t (f + f') = t f + t f' := fun f f' => by
    have h1 := (ht (f + f')).sub (ht f')
    rw [add_sub_cancel_right] at h1
    rw [← uniq h1 (ht f), sub_add_cancel]
  let τ := AddMonoidHom.mk' t hadd
  refine ⟨AddEquiv.ofBijective τ ⟨(injective_iff_map_eq_zero τ).2 fun f hf => ?_, fun x => ?_⟩, ht,
    fun c ρ hρ f => uniq (ht _) ((ht f).right c ρ hρ)⟩
  · have := ht f
    rw [show t f = 0 from hf] at this
    exact this.eq_zero_of_right hδ hP
  · obtain ⟨f, hf⟩ := exists_of_class (E := E) hP x
    exact ⟨f, uniq (ht f) hf⟩

end MathlibExt.RigidDual
