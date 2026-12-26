import MathlibExt.DGBimodule.BaseRing
import MathlibExt.DGBimodule.FreeCover

/-!
# The parts of an injective term, and the parts of the algebra

`L` is graded in nonnegative degrees over the commutative ring `R`, with `L_0 = R`.

* `injective_part`: if `L` has projective parts, the homogeneous parts of a complex with injective terms are injective
  `R`-modules. An `R`-linear map `J → I^p_g` on an ideal `J` extends to the graded left ideal `L J = L ⊗_R J`, and from there
  to `L`; the value at `1` gives the extension to `R`.
* `finite_part`: if `L` is left noetherian, its parts are finitely generated over `R`.
* `IsConn.noetherian`: if `L` is left noetherian, `R` is noetherian.
-/

set_option autoImplicit false

open DirectSum TensorProduct

noncomputable section

namespace MathlibExt.DGBimodule

universe u

variable {R L : Type u} [CommRing R] [Ring L] [Algebra R L] {𝓛 : ℤ → Submodule R L}

section

variable {J : Ideal R} {X : Type u} [AddCommGroup X] [Module R X] [Module L X] [IsScalarTower R L X]

/-- The `L`-linear extension of an `R`-linear map. -/
def extL (φ : J →ₗ[R] X) : L ⊗[R] J →ₗ[L] X :=
  haveI : SMulCommClass R L X := IsScalarTower.to_smulCommClass
  TensorProduct.AlgebraTensorModule.lift (LinearMap.toSpanSingleton L (J →ₗ[R] X) φ)

theorem extL_tmul (φ : J →ₗ[R] X) (a : L) (r : J) : extL φ (a ⊗ₜ[R] r) = a • φ r := rfl

end

/-- The map `L ⊗ J → L`. -/
def mulJ (L : Type u) [Ring L] [Algebra R L] (J : Ideal R) : L ⊗[R] J →ₗ[L] L := extL ((Algebra.linearMap R L).comp J.subtype)

theorem mulJ_tmul (J : Ideal R) (a : L) (r : J) : mulJ L J (a ⊗ₜ[R] r) = a * algebraMap R L r := rfl

theorem mulJ_injective [Module.Flat R L] (J : Ideal R) : Function.Injective (mulJ L J) := by
  have h := (TensorProduct.rid R L).injective.comp (Module.Flat.lTensor_preserves_injective_linearMap (M := L) J.subtype
    Subtype.val_injective)
  refine (congrArg Function.Injective (funext fun t => ?_)).mp h
  refine LinearMap.congr_fun (TensorProduct.ext' (g := (TensorProduct.rid R L).toLinearMap ∘ₗ J.subtype.lTensor L)
    (h := (mulJ L J).restrictScalars R) fun a r => ?_) t
  change r.1 • a = a * algebraMap R L r.1
  rw [Algebra.smul_def, Algebra.commutes]

theorem mulJ_proj (h : IsInternal 𝓛) (J : Ideal R) (k : ℤ) (t : L ⊗[R] J) :
    mulJ L J ((proj h k).rTensor J t) = proj h k (mulJ L J t) := by
  refine LinearMap.congr_fun (TensorProduct.ext' (g := (mulJ L J).restrictScalars R ∘ₗ (proj h k).rTensor J)
    (h := proj h k ∘ₗ (mulJ L J).restrictScalars R) fun a r => ?_) t
  change proj h k a * algebraMap R L r.1 = proj h k (a * algebraMap R L r.1)
  rw [← Algebra.commutes, ← Algebra.smul_def, ← Algebra.commutes, ← Algebra.smul_def, map_smul]

/-- **The parts of an injective term are injective over the base ring.** -/
theorem injective_part (h : IsGradedAlg 𝓛) (hp : ∀ n, Module.Projective R (𝓛 n)) {I : Bi 𝓛} (hI : I.InjectiveLeft) (p g : ℤ) :
    Module.Injective R (I.gr (p, g)) := by
  haveI : Module.Projective R L := projective_of_parts h hp
  refine Module.Baer.injective fun J φ => ?_
  let φ' : J →ₗ[R] I.X := (I.gr (p, g)).subtype ∘ₗ φ
  let M : GrMod 𝓛 := (GrMod.reg h).shift g
  let K : Submodule L M.X := LinearMap.range (mulJ L J)
  have hK : ∀ k, ∀ x ∈ K, proj M.internal k x ∈ K := by
    rintro k _ ⟨t, rfl⟩
    refine ⟨(proj h.internal (k - g)).rTensor J t, (mulJ_proj h.internal J _ t).trans ?_⟩
    refine LinearMap.congr_fun (hom_ext h.internal (f := proj h.internal (k - g)) (g := proj M.internal k) fun j x hx => ?_) _
    have hx' : x ∈ M.gr (j + g) := by change x ∈ 𝓛 (j + g - g); rwa [add_sub_cancel_right]
    by_cases hj : j = k - g
    · subst hj
      exact (proj_same _ hx).trans (proj_same M.internal (i := k) hx).symm
    · have hj' : j + g ≠ k := fun e => hj (by omega)
      exact (proj_ne _ hj hx).trans (proj_ne M.internal hj' hx').symm
  let E := LinearEquiv.ofInjective (mulJ L J) (mulJ_injective J)
  obtain ⟨ψ, h1, h2⟩ := hI p (M.sub K hK) M K.subtype Subtype.val_injective (fun _ _ hx => hx) (extL φ' ∘ₗ E.symm.toLinearMap) (by
    intro k x hx
    obtain ⟨t, rfl⟩ := E.surjective x
    have hx : mulJ L J t ∈ 𝓛 (k - g) := hx
    have h3 : (proj h.internal (k - g)).rTensor J t = t := mulJ_injective J (by rw [mulJ_proj, proj_same _ hx])
    change extL φ' (E.symm (E t)) ∈ _
    rw [E.symm_apply_apply, ← h3]
    generalize t = t
    induction t with
    | zero => rw [map_zero, map_zero]; exact zero_mem _
    | add x y hx hy => rw [map_add, map_add]; exact add_mem hx hy
    | tmul a r =>
      have := I.left_mem (p := p) (h := g) (proj_mem h.internal (k - g) a) (φ r).2
      rw [sub_add_cancel] at this; exact this)
  have h4 : ψ (1 : L) ∈ I.gr (p, g) := h1 g _ (by change (1 : L) ∈ 𝓛 (g - g); rw [sub_self]; exact h.one_mem)
  refine ⟨LinearMap.toSpanSingleton R _ ⟨_, h4⟩, fun r hr => Subtype.ext ?_⟩
  change r • ψ (1 : L) = φ' ⟨r, hr⟩
  have h5 := h2 (E (1 ⊗ₜ ⟨r, hr⟩))
  have h6 : (extL φ' ∘ₗ E.symm.toLinearMap) (E (1 ⊗ₜ ⟨r, hr⟩)) = φ' ⟨r, hr⟩ := by
    change extL φ' (E.symm (E _)) = _
    rw [E.symm_apply_apply, extL_tmul, one_smul]
  refine Eq.trans ?_ (h5.trans h6)
  rw [← algebraMap_smul L r (ψ (1 : L)), ← ψ.map_smul]
  refine congrArg ψ ?_
  change algebraMap R L r * 1 = 1 * algebraMap R L r
  rw [mul_one, one_mul]

/-- **The parts of a noetherian connected graded algebra are finitely generated.** -/
theorem finite_part [IsNoetherianRing L] (h : IsConn 𝓛) (n : ℤ) : Module.Finite R (𝓛 n) := by
  obtain ⟨s, hs, e⟩ := (Submodule.fg_span_iff_fg_span_finset_subset (R := L) (𝓛 n : Set L)).1 (IsNoetherian.noetherian _)
  have h1 : ∀ y ∈ Submodule.span L (s : Set L), ∀ a : L, proj h.graded.internal n (a • y) ∈ Submodule.span R (s : Set L) :=
    fun y hy => by
      refine Submodule.span_induction (p := fun y _ => ∀ a : L, proj h.graded.internal n (a • y) ∈ Submodule.span R (s : Set L))
        (fun c hc a => ?_) (fun a => by rw [smul_zero, map_zero]; exact zero_mem _) (fun x y _ _ hx hy a => by
        rw [smul_add, map_add]; exact add_mem (hx a) (hy a)) (fun b x _ hx a => by rw [smul_smul]; exact hx _) hy
      refine induction h.graded.internal (p := fun a => proj h.graded.internal n (a • c) ∈ Submodule.span R (s : Set L))
        (by beta_reduce; rw [zero_smul, map_zero]; exact zero_mem _) (fun a b ha hb => by beta_reduce; rw [add_smul, map_add]; exact add_mem ha hb)
        (fun g a ha => ?_) a
      beta_reduce
      have h2 : a • c ∈ 𝓛 (g + n) := h.graded.mul_mem ha (hs hc)
      by_cases hg : g = 0
      · subst hg
        obtain ⟨r, rfl⟩ := h.zero a ha
        rw [zero_add] at h2
        rw [proj_same _ h2, algebraMap_smul]
        exact Submodule.smul_mem _ _ (Submodule.subset_span hc)
      · have hg' : g + n ≠ n := by omega
        rw [proj_ne _ hg' h2]; exact zero_mem _
  refine Module.Finite.iff_fg.2 ⟨s, le_antisymm (Submodule.span_le.2 hs) fun x hx => ?_⟩
  have h3 := h1 x (by rw [← e]; exact Submodule.subset_span hx) 1
  rwa [one_smul, proj_same _ hx] at h3

/-- The base ring of a noetherian connected graded algebra is noetherian. -/
theorem IsConn.noetherian [IsNoetherianRing L] (h : IsConn 𝓛) : IsNoetherianRing R := by
  obtain ⟨-, ε, -⟩ := exists_gen h
  exact isNoetherianRing_of_surjective L R ε fun r => ⟨algebraMap R L r, ε.commutes r⟩

end MathlibExt.DGBimodule
