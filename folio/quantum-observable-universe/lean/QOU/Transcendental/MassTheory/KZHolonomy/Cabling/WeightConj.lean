import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.GhostMonodromy
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.KzBraidRepOfMem

/-!
# An intertwiner that preserves weights

`kz_conj_jimboN_complex_σ` gives an invertible `V` that carries the KZ monodromy on `(ℂ^d)^{⊗(k+1)}` to Jimbo's
representation. Here `V` is chosen to commute with the weights: a word has the content `i ↦ #{x : a(x) = i}`, and `V`
preserves the span of the words of each content (`exists_weight_isKZJimbo`). Hence conjugation by `V` carries an
idempotent to one with an image of the same weight multiplicities.

*Proof.* Both representations preserve the content, and at `κ = 0` they agree. So `conj_of_isPreconnected_hecke`
applies to the span of the words of each content separately. ∎

-- Ref: [kohno1987] T. Kohno, Ann. Inst. Fourier 37 (1987) 139–160.
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open QOU.MathlibExt.Braid QOU.Mass.KohnoAssemblyGL QOU.IwahoriHecke.TensorEmbedGL QOU.Mass.KohnoAssembly
open QOU.SchurWeyl QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.JMProjector
open Complex Set

attribute [local instance] matNNormedRing matNNormedAlgebra

variable {d m : ℕ}

/-- The number of times each letter occurs in a word. -/
def content {n : ℕ} (a : Fin n → Fin d) (i : Fin d) : ℕ := ∑ x, if a x = i then 1 else 0

theorem content_perm {n : ℕ} (a : Fin n → Fin d) (π : Equiv.Perm (Fin n)) : content (a ∘ π) = content a :=
  funext fun i => Equiv.sum_comp π fun x => if a x = i then 1 else 0

/-- The span of the words of content `μ`, as functions on these words. -/
abbrev WSpace (d m : ℕ) (μ : Fin d → ℕ) := {a : Fin (m + 1) → Fin d // content a = μ} → ℂ

/-- Restriction to the words of content `μ`. -/
def wres (μ : Fin d → ℕ) : Tensor ℂ d (m + 1) →ₗ[ℂ] WSpace d m μ where
  toFun φ a := φ a
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

/-- Extension by zero. -/
def wext (μ : Fin d → ℕ) : WSpace d m μ →ₗ[ℂ] Tensor ℂ d (m + 1) where
  toFun φ a := if h : content a = μ then φ ⟨a, h⟩ else 0
  map_add' φ ψ := funext fun a => by simp only [Pi.add_apply]; split_ifs <;> simp
  map_smul' c φ := funext fun a => by simp only [Pi.smul_apply, RingHom.id_apply]; split_ifs <;> simp

@[simp] theorem wres_wext (μ : Fin d → ℕ) (φ : WSpace d m μ) : wres μ (wext μ φ) = φ :=
  funext fun a => dif_pos a.2

/-- `X` does not mix words of different contents. -/
def KeepsContent (X : MatN d m) : Prop := ∀ a b, content a ≠ content b → X a b = 0

theorem KeepsContent.wres {X : MatN d m} (hX : KeepsContent X) (μ : Fin d → ℕ) (φ : Tensor ℂ d (m + 1)) :
    wres μ (endOf ℂ d (m + 1) X φ) = wres μ (endOf ℂ d (m + 1) X (wext μ (Cabling.wres μ φ))) := funext fun a => by
  change endOf ℂ d (m + 1) X φ a = endOf ℂ d (m + 1) X (wext μ (Cabling.wres μ φ)) a
  rw [endOf_apply, endOf_apply]
  refine Finset.sum_congr rfl fun b _ => ?_
  by_cases h : content b = μ
  · refine congrArg (X a b * ·) ?_
    change _ = dite _ _ _
    rw [dif_pos h]; rfl
  · rw [hX a b (by rw [a.2]; exact Ne.symm h), zero_mul, zero_mul]

theorem one_entry {a b : Fin (m + 1) → Fin d} (h : content a ≠ content b) : (1 : MatN d m) a b = 0 := by
  rw [← map_one permRepN, permRepN_apply, if_neg]
  exact fun e => h (by rw [e]; rfl)

/-- The operators that keep the content, as an algebra. -/
def contentAlg (d m : ℕ) : Subalgebra ℂ (MatN d m) where
  carrier := {X | KeepsContent X}
  zero_mem' _ _ _ := rfl
  one_mem' _ _ h := one_entry h
  add_mem' {X Y} hX hY a b h := by
    change X a b + Y a b = 0
    rw [hX a b h, hY a b h, add_zero]
  mul_mem' {X Y} hX hY a b h := by
    change ∑ c, X a c * Y c b = 0
    refine Finset.sum_eq_zero fun c _ => ?_
    by_cases hc : content a = content c
    · rw [hY c b fun e => h (hc.trans e), mul_zero]
    · rw [hX a c hc, zero_mul]
  algebraMap_mem' c a b h := by
    rw [Algebra.algebraMap_eq_smul_one]
    change c * (1 : MatN d m) a b = 0
    rw [one_entry h, mul_zero]

theorem perm_mem_contentAlg (π : Equiv.Perm (Fin (m + 1))) : (permRepN π : MatN d m) ∈ contentAlg d m := fun a b h => by
  rw [permRepN_apply, if_neg]
  rintro rfl
  exact h (content_perm a π).symm

theorem kz_mem_contentAlg (κ c : ℂ) (β : BraidGroup m) :
    ((kzBraidRep permRepN κ c β : (MatN d m)ˣ) : MatN d m) ∈ contentAlg d m :=
  kzBraidRepOf_mem (contentAlg d m)
    (Submodule.closed_of_finiteDimensional (Subalgebra.toSubmodule (contentAlg d m)))
    (fun _ _ => sub_mem (perm_mem_contentAlg _) (Subalgebra.algebraMap_mem _ _)) perm_mem_contentAlg
    (kzResidue_fourT _ c) (General.permResid_equivariant _ c) κ β

theorem strandBraid_mem_contentAlg (q qi : ℂ) (j : Fin m) :
    (strandBraid (d := d) q qi j : MatN d m) ∈ contentAlg d m := fun a b h => by
  rw [strandBraid, braidAt, embedPair_apply]
  split_ifs with h1
  swap
  · rfl
  rw [rCheckN_apply]
  split_ifs with h2 h3 h4 h5
  · exact absurd (congrArg content (funext fun x => by
      by_cases hx : x = j.castSucc
      · rw [hx]; exact congrArg Prod.fst h2
      by_cases hx' : x = j.succ
      · rw [hx']; exact congrArg Prod.snd h2
      exact h1 x hx hx')) h
  · exact absurd (congrArg content (funext fun x => by
      by_cases hx : x = j.castSucc
      · rw [hx]; exact congrArg Prod.fst h2
      by_cases hx' : x = j.succ
      · rw [hx']; exact congrArg Prod.snd h2
      exact h1 x hx hx')) h
  · rfl
  · refine absurd ?_ h
    rw [← content_perm b (Equiv.swap j.castSucc j.succ)]
    refine congrArg content (funext fun x => ?_)
    by_cases hx : x = j.castSucc
    · rw [hx, Function.comp_apply, Equiv.swap_apply_left]; exact congrArg Prod.fst h5
    by_cases hx' : x = j.succ
    · rw [hx', Function.comp_apply, Equiv.swap_apply_right]; exact congrArg Prod.snd h5
    rw [Function.comp_apply, Equiv.swap_apply_of_ne_of_ne hx hx']; exact h1 x hx hx'
  · rfl

/-- An operator that keeps the content, on the words of content `μ`. -/
noncomputable def onContent (μ : Fin d → ℕ) : contentAlg d m →ₐ[ℂ] Module.End ℂ (WSpace d m μ) :=
  AlgHom.ofLinearMap
    { toFun := fun X => wres μ ∘ₗ endOf ℂ d (m + 1) (X : MatN d m) ∘ₗ wext μ
      map_add' := fun X Y => by
        rw [Subalgebra.coe_add, map_add, LinearMap.add_comp, LinearMap.comp_add]
      map_smul' := fun c X => by
        rw [Subalgebra.coe_smul, map_smul, LinearMap.smul_comp, LinearMap.comp_smul]; rfl }
    (LinearMap.ext fun φ => by
      change wres μ (endOf ℂ d (m + 1) ((1 : contentAlg d m) : MatN d m) (wext μ φ)) = φ
      rw [Subalgebra.coe_one, map_one, Module.End.one_apply, wres_wext])
    fun X Y => LinearMap.ext fun φ => by
      change wres μ (endOf ℂ d (m + 1) ((X * Y : contentAlg d m) : MatN d m) (wext μ φ)) =
        wres μ (endOf ℂ d (m + 1) X (wext μ (wres μ (endOf ℂ d (m + 1) Y (wext μ φ)))))
      rw [Subalgebra.coe_mul, map_mul, Module.End.mul_apply, X.2.wres]

theorem onContent_wres (μ : Fin d → ℕ) (X : contentAlg d m) (φ : Tensor ℂ d (m + 1)) :
    onContent μ X (wres μ φ) = wres μ (endOf ℂ d (m + 1) (X : MatN d m) φ) := (X.2.wres μ φ).symm

/-- The matrix of an operator on the words of content `μ` is a block of the matrix. -/
theorem onContent_entry (μ : Fin d → ℕ) (X : contentAlg d m) (a b : {a : Fin (m + 1) → Fin d // content a = μ}) :
    LinearMap.toMatrixAlgEquiv' (onContent μ X) a b = (X : MatN d m) a b := by
  rw [LinearMap.toMatrixAlgEquiv'_apply]
  change endOf ℂ d (m + 1) (X : MatN d m) (wext μ fun b' => if b' = b then 1 else 0) a = _
  rw [endOf_apply, Finset.sum_eq_single (b : Fin (m + 1) → Fin d)]
  · change _ * dite _ _ _ = _
    rw [dif_pos b.2]
    exact (congrArg _ (if_pos rfl)).trans (mul_one _)
  · intro b' _ hb
    change _ * dite _ _ _ = _
    split_ifs with h1
    · exact (congrArg _ (if_neg fun h2 => hb (congrArg Subtype.val h2))).trans (mul_zero _)
    · exact mul_zero _
  · intro h; exact absurd (Finset.mem_univ _) h

/-- **Two continuous families of representations of the Hecke algebras `H(e^{2πiκ})` that agree at `κ = 0`** are
conjugate at every `κ` with `e^{2πiκ}` not a root of unity. -/
theorem exists_conj_of_continuous {ι : Type*} [Fintype ι] [DecidableEq ι]
    (ρ ρ' : ∀ x : ℂ, Hecke ℂ (qC x) (qC x)⁻¹ m →ₐ[ℂ] Module.End ℂ (ι → ℂ))
    (hρ : ∀ j a b, Continuous fun x => LinearMap.toMatrixAlgEquiv' (ρ x (Hecke.σ ℂ (qC x) (qC x)⁻¹ m j)) a b)
    (hρ' : ∀ j a b, Continuous fun x => LinearMap.toMatrixAlgEquiv' (ρ' x (Hecke.σ ℂ (qC x) (qC x)⁻¹ m j)) a b)
    (h0 : ∀ j, ρ 0 (Hecke.σ ℂ (qC 0) (qC 0)⁻¹ m j) = ρ' 0 (Hecke.σ ℂ (qC 0) (qC 0)⁻¹ m j)) {κ : ℂ}
    (hκ : GenericParameter.NotRootOfUnity (qC κ)) :
    ∃ U : (Module.End ℂ (ι → ℂ))ˣ, ∀ h, (U : Module.End ℂ (ι → ℂ)) * ρ κ h = ρ' κ h * U := by
  set G : Set ℂ := {κ : ℂ | ¬ GenericParameter.NotRootOfUnity (qC κ)}
  set S : Set ℂ := {κ : ℂ | Set.InjOn (qInt2 (qC κ)) {d | d ∈ contentRange m}}
  have hGc : G.Countable := countable_rootOfUnity_couplings
  have hrank : (1 : Cardinal) < Module.rank ℝ ℂ := by
    rw [Complex.rank_real_complex]; norm_num
  have hGcS : Gᶜ ⊆ S := fun x hx =>
    (qInt2_injective (qC x) (qC_ne_zero x) (by simpa [G] using hx)).injOn
  have hcl : closure Gᶜ = Set.univ := (hGc.dense_compl ℂ).closure_eq
  have hS : IsPreconnected S :=
    (hGc.isPathConnected_compl_of_one_lt_rank hrank).isConnected.isPreconnected.subset_closure
      hGcS (by rw [hcl]; exact Set.subset_univ _)
  have hdense : S ⊆ closure (S ∩ {x | GenericParameter.NotRootOfUnity (qC x)}) := by
    have : Gᶜ ⊆ S ∩ {x | GenericParameter.NotRootOfUnity (qC x)} := fun x hx =>
      ⟨hGcS hx, by simpa [G] using hx⟩
    calc S ⊆ closure Gᶜ := by rw [hcl]; exact Set.subset_univ _
      _ ⊆ _ := closure_mono this
  have h0S : (0 : ℂ) ∈ S := by
    show Set.InjOn (qInt2 (qC 0)) _
    rw [qC_zero]
    exact (qInt2_one_injective (K := ℂ)).injOn
  obtain ⟨U, hU⟩ := conj_of_isPreconnected_hecke (n := m) hS continuous_qC.continuousOn
    (fun x _ => qC_ne_zero x) (fun x hx => hx) hdense
    (fun x => (LinearMap.toMatrixAlgEquiv' (R := ℂ) (n := ι)).toAlgHom.comp (ρ x))
    (fun x => (LinearMap.toMatrixAlgEquiv' (R := ℂ) (n := ι)).toAlgHom.comp (ρ' x))
    (fun j => (continuous_pi fun a => continuous_pi fun b => hρ j a b).continuousOn)
    (fun j => (continuous_pi fun a => continuous_pi fun b => hρ' j a b).continuousOn)
    (fun _ => Classical.arbitrary _) (x₀ := 0) h0S 1
    (fun j => by rw [Units.val_one, one_mul, mul_one, AlgHom.comp_apply, AlgHom.comp_apply, h0])
    (hGcS (by simpa [G] using hκ)) hκ
  refine ⟨Units.map (LinearMap.toMatrixAlgEquiv' (R := ℂ) (n := ι)).symm.toAlgHom.toMonoidHom U, fun h => ?_⟩
  refine (LinearMap.toMatrixAlgEquiv' (R := ℂ) (n := ι)).injective ?_
  rw [map_mul, map_mul]
  have := hU h
  change LinearMap.toMatrixAlgEquiv' ((LinearMap.toMatrixAlgEquiv' (R := ℂ) (n := ι)).symm _) * _ =
    _ * LinearMap.toMatrixAlgEquiv' ((LinearMap.toMatrixAlgEquiv' (R := ℂ) (n := ι)).symm _)
  rw [AlgEquiv.apply_symm_apply]
  exact this

/-- **An intertwiner on the words of one content.** -/
theorem exists_onContent {κ : ℂ} (hκ : GenericParameter.NotRootOfUnity (qC κ)) (c : ℂ) (d m : ℕ) (μ : Fin d → ℕ) :
    ∃ U : (Module.End ℂ (WSpace d m μ))ˣ, ∀ j : Fin m,
      (U : Module.End ℂ (WSpace d m μ)) * (Complex.exp (2 * κ * (Real.pi * Complex.I) * c) •
          onContent μ ⟨_, kz_mem_contentAlg κ c (σ j)⟩) = onContent μ ⟨_, strandBraid_mem_contentAlg (qC κ) (qC κ)⁻¹ j⟩ * U := by
  have hgen : ∀ (q qi : ℂ) (f : Hecke ℂ q qi m →ₐ[ℂ] MatN d m),
      (∀ j, f (Hecke.σ ℂ q qi m j) ∈ contentAlg d m) → ∀ h, f h ∈ contentAlg d m := fun q qi f hf h => by
    have h1 : (Algebra.adjoin ℂ (Set.range (Hecke.σ ℂ q qi m))).map f ≤ contentAlg d m := by
      rw [AlgHom.map_adjoin, Algebra.adjoin_le_iff]
      rintro _ ⟨_, ⟨j, rfl⟩, rfl⟩
      exact hf j
    rw [HeckeInclusion.adjoin_range_σ_eq_top] at h1
    exact h1 ⟨h, trivial, rfl⟩
  have h1 : ∀ x h, kzHeckeN (d := d) m c x h ∈ contentAlg d m := fun x => hgen _ _ _ fun j => by
    rw [kzHeckeN_σ]; exact Subalgebra.smul_mem _ (kz_mem_contentAlg x c _) _
  have h2 : ∀ x h, jimboRepN (d := d) (qC x) (qC_ne_zero x) m h ∈ contentAlg d m := fun x => hgen _ _ _ fun j => by
    rw [jimboRepN_σ]; exact strandBraid_mem_contentAlg _ _ j
  have hentry : ∀ a b : Fin (m + 1) → Fin d, Continuous fun X : MatN d m => X a b := fun a b =>
    LinearMap.continuous_of_finiteDimensional
      ({ toFun := fun X => X a b, map_add' := fun _ _ => rfl, map_smul' := fun _ _ => rfl } : MatN d m →ₗ[ℂ] ℂ)
  obtain ⟨U, hU⟩ := exists_conj_of_continuous
    (fun x => (onContent μ).comp ((kzHeckeN (d := d) m c x).codRestrict (contentAlg d m) (h1 x)))
    (fun x => (onContent μ).comp ((jimboRepN (d := d) (qC x) (qC_ne_zero x) m).codRestrict (contentAlg d m) (h2 x)))
    (fun j a b => by
      simp only [AlgHom.comp_apply, onContent_entry]
      exact (hentry a b).comp (continuous_kzHeckeN_σ c j))
    (fun j a b => by
      simp only [AlgHom.comp_apply, onContent_entry]
      exact (hentry a b).comp (continuous_jimboRepN_σ j))
    (fun j => congrArg (onContent μ) (Subtype.ext (kzHeckeN_zero_σ c j))) hκ
  refine ⟨U, fun j => ?_⟩
  have h := hU (Hecke.σ ℂ (qC κ) (qC κ)⁻¹ m j)
  have e1 : (kzHeckeN (d := d) m c κ).codRestrict (contentAlg d m) (h1 κ) (Hecke.σ ℂ (qC κ) (qC κ)⁻¹ m j) =
      Complex.exp (2 * κ * (Real.pi * Complex.I) * c) • ⟨_, kz_mem_contentAlg κ c (σ j)⟩ :=
    Subtype.ext (kzHeckeN_σ c κ j)
  have e2 : (jimboRepN (d := d) (qC κ) (qC_ne_zero κ) m).codRestrict (contentAlg d m) (h2 κ)
      (Hecke.σ ℂ (qC κ) (qC κ)⁻¹ m j) = ⟨_, strandBraid_mem_contentAlg (qC κ) (qC κ)⁻¹ j⟩ :=
    Subtype.ext (jimboRepN_σ _ _ _ _)
  rwa [AlgHom.comp_apply, AlgHom.comp_apply, e1, e2, map_smul] at h

/-- An operator given on the words of each content. -/
noncomputable def glue (U : ∀ μ : Fin d → ℕ, Module.End ℂ (WSpace d m μ)) : Module.End ℂ (Tensor ℂ d (m + 1)) where
  toFun φ a := U (content a) (wres (content a) φ) ⟨a, rfl⟩
  map_add' φ ψ := funext fun a => by rw [map_add, map_add]; rfl
  map_smul' c φ := funext fun a => by rw [map_smul, map_smul]; rfl

theorem wres_glue (U : ∀ μ : Fin d → ℕ, Module.End ℂ (WSpace d m μ)) (μ : Fin d → ℕ) (φ : Tensor ℂ d (m + 1)) :
    wres μ (glue U φ) = U μ (wres μ φ) := funext fun ⟨a, ha⟩ => by subst ha; rfl

theorem ext_wres {φ ψ : Tensor ℂ d (m + 1)} (h : ∀ μ, wres μ φ = wres μ ψ) : φ = ψ := funext fun a =>
  congrFun (h (content a)) ⟨a, rfl⟩

/-- **An intertwiner of the KZ monodromy and Jimbo's representation that preserves weights.** -/
theorem exists_weight_isKZJimbo {κ : ℂ} (hκ : GenericParameter.NotRootOfUnity (qC κ)) (c : ℂ) (d m : ℕ) :
    ∃ V : (MatN d m)ˣ, IsKZJimbo c κ V ∧ (V : MatN d m) ∈ contentAlg d m := by
  choose U hU using exists_onContent hκ c d m
  let W : (Module.End ℂ (Tensor ℂ d (m + 1)))ˣ :=
    ⟨glue fun μ => U μ, glue fun μ => ((U μ)⁻¹ : (Module.End ℂ (WSpace d m μ))ˣ),
      LinearMap.ext fun φ => ext_wres fun μ => by
        rw [Module.End.mul_apply, wres_glue, wres_glue, ← Module.End.mul_apply, Units.mul_inv]; rfl,
      LinearMap.ext fun φ => ext_wres fun μ => by
        rw [Module.End.mul_apply, wres_glue, wres_glue, ← Module.End.mul_apply, Units.inv_mul]; rfl⟩
  let E := endOf ℂ d (m + 1)
  let V : (MatN d m)ˣ := Units.map E.symm.toAlgHom.toMonoidHom W
  have hV : E (V : MatN d m) = glue fun μ => U μ := E.apply_symm_apply _
  refine ⟨V, isKZJimbo_iff.2 fun j => E.injective (LinearMap.ext fun φ => ext_wres fun μ => ?_), fun a b hab => ?_⟩
  · rw [map_mul, map_mul, Module.End.mul_apply, Module.End.mul_apply, hV, wres_glue]
    rw [map_smul, LinearMap.smul_apply, map_smul]
    have h1 : onContent μ ⟨_, kz_mem_contentAlg κ c (σ j)⟩ (wres μ φ) =
        wres μ (endOf ℂ d (m + 1) ((kzBraidRep permRepN κ c (σ j) : (MatN d m)ˣ) : MatN d m) φ) := onContent_wres μ _ φ
    rw [← h1]
    refine Eq.trans ?_ (onContent_wres μ ⟨_, strandBraid_mem_contentAlg (qC κ) (qC κ)⁻¹ j⟩ _)
    rw [wres_glue]
    exact LinearMap.congr_fun (hU μ j) _
  · rw [SiteEmbedding.coeff_eq (V : MatN d m)]
    change E (V : MatN d m) _ a = 0
    rw [hV]
    change (U (content a) : Module.End ℂ (WSpace d m (content a))) (wres (content a) (Pi.single b 1)) ⟨a, rfl⟩ = 0
    have : wres (content a) (Pi.single b (1 : ℂ) : Tensor ℂ d (m + 1)) = 0 := funext fun c =>
      Pi.single_eq_of_ne (fun e => hab (by rw [← e]; exact c.2.symm)) _
    rw [this, map_zero]; rfl

end KZHolonomy.Cabling
