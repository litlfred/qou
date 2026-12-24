import MathlibExt.DGBimodule.BalTensor
import MathlibExt.DGBimodule.Cone
import MathlibExt.DGBimodule.FreeResolution
import Mathlib.LinearAlgebra.Basis.VectorSpace

/-!
# A free bimodule resolution of the algebra splits on the right

* `rightOnly X`: the complex `X` with its right action only.
* `rightOnly_projective`: over a field a complex with free underlying bimodule has projective terms for the right action
  alone.
* `exists_right_contraction`: hence a free resolution `P → L` has a right linear homotopy inverse.
-/

set_option autoImplicit false

open DirectSum MulOpposite

noncomputable section

namespace MathlibExt.DGBimodule

universe u

variable {k : Type u} [Field k]

/-- The field, in degree zero. It is written as the opposite ring, so that its action is a second one. -/
def kGr (k : Type u) [Field k] (g : ℤ) : Submodule k kᵐᵒᵖ := if g = 0 then ⊤ else ⊥

theorem kGr_internal : IsInternal (kGr k) := by
  refine isInternal_of_proj ?_ (fun g => if g = 0 then LinearMap.id else 0) (fun g x hx => ?_) fun g g' hg x hx => ?_
  · rw [eq_top_iff]; exact le_trans (by rw [kGr, if_pos rfl]) (le_iSup (kGr k) 0)
  · rw [kGr] at hx
    beta_reduce
    split_ifs at hx ⊢
    · rfl
    · rw [(Submodule.mem_bot k).1 hx, map_zero]
  · rw [kGr] at hx
    beta_reduce
    split_ifs at hx with h
    · rw [if_neg (fun e : g = 0 => hg (h.trans e.symm))]; rfl
    · rw [(Submodule.mem_bot k).1 hx, map_zero]

variable {S T : Type u} [Ring S] [Algebra k S] [Ring T] [Algebra k T] {𝒮 : ℤ → Submodule k S} {𝒯 : ℤ → Submodule k T}

/-- The identity, as a ring homomorphism. -/
def unopHom (k : Type u) [Field k] : kᵐᵒᵖ →+* k where
  toFun := unop
  map_one' := rfl
  map_mul' _ _ := mul_comm _ _
  map_zero' := rfl
  map_add' _ _ := rfl

/-- The complex with the action of `T` only. -/
def rightOnly (X : BiCpx 𝒮 𝒯) : BiCpx (kGr k) 𝒯 :=
  letI : Module kᵐᵒᵖ X.X := Module.compHom X.X (unopHom k)
  haveI : IsScalarTower k kᵐᵒᵖ X.X := ⟨fun r a x => mul_smul r (unop a) x⟩
  haveI : SMulCommClass kᵐᵒᵖ T X.X := ⟨fun a b x => (smul_comm (unop a) b x)⟩
  { X := X.X
    gr := X.gr
    internal := X.internal
    left_mem := fun {p g h a x} ha hx => by
      rw [kGr] at ha
      split_ifs at ha with hg
      · rw [hg, zero_add]; exact Submodule.smul_mem _ (unop a) hx
      · rw [(Submodule.mem_bot k).1 ha, zero_smul]; exact zero_mem _
    right_mem := X.right_mem
    d := X.d
    d_left := fun a x => map_smul X.d (unop a) x
    d_right := X.d_right
    d_mem := X.d_mem
    d_d := X.d_d }

theorem op_smul_eq {M : BiCpx (kGr k) 𝒯} (r : kᵐᵒᵖ) (x : M.X) : r • x = unop r • x := by
  have := smul_assoc (unop r) (1 : kᵐᵒᵖ) x
  rw [one_smul] at this
  rw [← this]
  exact congrArg (· • x) (unop_injective (by simp))

/-- A map of complexes, for the right action only. -/
def BiCpx.Hom.rightOnly {X Y : BiCpx 𝒮 𝒯} (f : BiCpx.Hom X Y) : BiCpx.Hom (rightOnly X) (rightOnly Y) where
  f := (show X.X →ₗ[k] Y.X from f.f)
  left a x := map_smul f.f (unop a) x
  right := f.right
  mem := f.mem
  comm := f.comm

/-- A homogeneous linear section of a surjection of graded vector spaces. -/
theorem exists_graded_section {ι : Type*} {M N : Type u} [DecidableEq ι] [AddCommGroup M] [Module k M] [AddCommGroup N] [Module k N]
    {gM : ι → Submodule k M} {gN : ι → Submodule k N} (hM : IsInternal gM) (hN : IsInternal gN) {π : M →ₗ[k] N}
    (hπ : Function.Surjective π) (hg : ∀ i, ∀ x ∈ gM i, π x ∈ gN i) :
    ∃ σ : N →ₗ[k] M, (∀ i, ∀ y ∈ gN i, σ y ∈ gM i) ∧ ∀ y, π (σ y) = y := by
  have h : ∀ i, ∃ σ : gN i →ₗ[k] gM i, ∀ y, π (σ y).1 = y.1 := fun i => by
    let f : gM i →ₗ[k] gN i := π.restrict (hg i)
    have hf : Function.Surjective f := fun y => by
      obtain ⟨x, hx⟩ := hπ y.1
      refine ⟨⟨proj hM i x, proj_mem hM i x⟩, Subtype.ext ?_⟩
      change π (proj hM i x) = y.1
      rw [proj_comm hM hN π hg, hx, proj_same _ y.2]
    obtain ⟨σ, hσ⟩ := f.exists_rightInverse_of_surjective (LinearMap.range_eq_top.2 hf)
    exact ⟨σ, fun y => congrArg Subtype.val (LinearMap.congr_fun hσ y)⟩
  choose σ hσ using h
  refine ⟨glue hN fun i => (gM i).subtype ∘ₗ σ i, fun i y hy => by rw [glue_apply _ _ hy]; exact (σ i _).2, fun y => ?_⟩
  exact LinearMap.congr_fun (hom_ext hN (f := π ∘ₗ glue hN fun i => (gM i).subtype ∘ₗ σ i) (g := LinearMap.id) fun i y hy => by
    rw [LinearMap.comp_apply, glue_apply _ _ hy]; exact hσ i ⟨y, hy⟩) y

theorem extT_mem {I : Type} (c γ : I → ℤ) (hmS : ∀ {g h : ℤ} {a b : S}, a ∈ 𝒮 g → b ∈ 𝒮 h → a * b ∈ 𝒮 (g + h))
    (h1S : (1 : S) ∈ 𝒮 0) (h1 : (1 : T) ∈ 𝒯 0) {M : BiCpx (kGr k) 𝒯} {τ : FrI k S T I →ₗ[k] M.X}
    (hτ : ∀ j, ∀ x ∈ freeGr 𝒮 𝒯 c γ j, τ x ∈ M.gr j) {τ' : I → S →ₗ[k] M.X} (hτ' : ∀ i a, τ' i a = τ (a • bas k S T i)) {j : ℤ × ℤ}
    {x : FrI k S T I} (hx : x ∈ freeGr 𝒮 𝒯 c γ j) : extT τ' x ∈ M.gr j := by
  rw [extT, Finsupp.lsum_apply]
  refine Submodule.sum_mem _ fun i _ => ?_
  have := hx i
  rw [cellGr] at this
  change actT (τ' i) (x i) ∈ _
  split_ifs at this with hc
  · refine frGr_induction (K := M.gr j) (f := actT (τ' i)) (fun p q hpq a ha b hb => ?_) this
    rw [actT_fr, hτ']
    have h2 := M.right_mem hb (hτ _ _ (freeGr_left c γ hmS ha (bas_mem c γ h1S h1 i)))
    rwa [show (c i, q + (p + γ i)) = j from Prod.ext hc (by change q + (p + γ i) = j.2; omega)] at h2
  · rw [(Submodule.mem_bot k).1 this, map_zero]; exact zero_mem _

/-- **A free bimodule is projective on the right**, over a field. -/
theorem rightOnly_projective {I : Type} (c γ : I → ℤ) (hS : IsInternal 𝒮) (hT : IsInternal 𝒯)
    (hmS : ∀ {g h : ℤ} {a b : S}, a ∈ 𝒮 g → b ∈ 𝒮 h → a * b ∈ 𝒮 (g + h)) (hmT)
    (w : I → FrI k S T I) (hw : ∀ i, w i ∈ freeGr 𝒮 𝒯 c γ (c i + 1, γ i)) (hww : ∀ i, ext w (w i) = 0)
    (h1S : (1 : S) ∈ 𝒮 0) (h1 : (1 : T) ∈ 𝒯 0) : Projective (rightOnly (freeCpx c γ hS hT hmS hmT w hw hww)) := by
  intro M N π hπ hb hg φ hφ hφg
  obtain ⟨σ, hσ, hs⟩ := exists_graded_section M.internal N.internal hπ hg
  let φ' : FrI k S T I →ₗ[k] N.X := φ
  let τ : I → S →ₗ[k] M.X := fun i => σ ∘ₗ φ' ∘ₗ LinearMap.toSpanSingleton S (FrI k S T I) (bas k S T i) |>.restrictScalars k
  have hτ : ∀ i a, τ i a = (σ ∘ₗ φ') (a • bas k S T i) := fun _ _ => rfl
  let ψ : FrI k S T I →ₗ[k] M.X := extT τ
  have hψ : ∀ x, π (ψ x) = φ' x := fun x => LinearMap.congr_fun (frI_ext (f := π ∘ₗ ψ) (g := φ') fun i a b => by
    rw [LinearMap.comp_apply]
    change π (extT τ (a • b • bas k S T i)) = _
    rw [extT_bas, hb.right, hτ, LinearMap.comp_apply, hs, smul_comm a b]
    exact (hφ.right b _).symm) x
  exact ⟨ψ, ⟨fun a x => (map_smul ψ (unop a) x).trans (op_smul_eq a (ψ x)).symm, fun b x => extT_right τ b x⟩,
    fun j x hx => extT_mem c γ hmS h1S h1 (fun j x hx => hσ j _ (hφg j x hx)) hτ hx, hψ⟩

/-- **A free resolution of `L` has a right linear homotopy inverse.** -/
theorem exists_right_contraction {L : Type u} [Ring L] [Algebra k L] {𝓛 : ℤ → Submodule k L} (hg : IsGradedAlg 𝓛) {P : Bi 𝓛}
    (hP : Projective (rightOnly P)) (hb : P.BoundedAbove) {ε : BiCpx.Hom P (reg hg)} (hε : ε.IsQuasiIso) :
    ∃ e ∈ P.gr (0, 0), P.d e = 0 ∧ ε.f e = (1 : L) ∧ ∃ η : P.X →ₗ[k] P.X, (∀ (b : Lᵐᵒᵖ) p, η (b • p) = b • η p) ∧
      (∀ (p : ℤ) (g : ℤ), ∀ x ∈ P.gr (p, g), η x ∈ P.gr (p - 1, g)) ∧
        ∀ p, p - op (show L from ε.f p) • e = P.d (η p) + η (P.d p) := by
  have h1 : (1 : L) ∈ (reg hg).gr (0, 0) := by
    change (1 : L) ∈ inZero 𝓛 (0, 0)
    rw [inZero_zero]; exact hg.one_mem
  obtain ⟨e, he, hed, z, -, he1⟩ := hε.surj_homogeneous h1 rfl
  have he1 : ε.f e = (1 : L) := by
    have : (reg hg).d z = 0 := rfl
    rw [this, add_zero] at he1; exact he1.symm
  let q : P.X →ₗ[k] P.X := LinearMap.toSpanSingleton Lᵐᵒᵖ P.X e |>.restrictScalars k |> fun f =>
    f ∘ₗ (opLinearEquiv k (M := L)).toLinearMap ∘ₗ (show P.X →ₗ[k] L from ε.f)
  have hq : ∀ x, q x = op (show L from ε.f x) • e := fun _ => rfl
  have hεq : ∀ b : Lᵐᵒᵖ, ε.f (b • e) = unop b := fun b => by
    rw [ε.right, he1]; exact one_mul (unop b)
  obtain ⟨η, a1, a2, a3⟩ := hom_inj (P := rightOnly P) (Y := rightOnly P) (Y' := rightOnly (reg hg)) (m := 0) (g := 0)
    (φ := (LinearMap.id - q : P.X →ₗ[k] P.X)) kGr_internal (opGr_internal hg.internal) hP hb
    (ρ := ε.rightOnly) ⟨hε.surj, hε.inj⟩
    ⟨fun a x => map_smul (LinearMap.id - q : P.X →ₗ[k] P.X) (unop a) x, fun b (x : P.X) => by
      change b • x - q (b • x) = b • (x - q x)
      rw [smul_sub, hq, hq, ε.right, smul_smul]; rfl⟩
    (fun p g x hx => by
      rw [add_zero, add_zero]
      refine sub_mem hx ?_
      rw [hq]
      obtain ⟨rfl, h2⟩ | h2 := mem_inZero (gr := 𝓛) (x := (show L from ε.f x)) (ε.mem hx)
      · have := P.right_mem (b := op (show L from ε.f x)) h2 he
        rwa [add_zero] at this
      · rw [h2, op_zero, zero_smul]; exact zero_mem _)
    (fun (x : P.X) => by
      rw [eps_zero, one_smul]
      change P.d (x - q x) = P.d x - q (P.d x)
      have h3 : (show L from ε.f (P.d x)) = 0 := ε.comm x
      rw [map_sub, hq, hq, P.d_right, hed, smul_zero, h3, op_zero, zero_smul])
    ⟨0, ⟨fun a _ => (smul_zero a).symm, fun a _ => (smul_zero a).symm⟩, fun p g x _ => zero_mem _, fun (x : P.X) => by
      change ε.f (x - q x) = _
      rw [map_sub, hq, hεq]
      exact (sub_self _).trans ((congrArg₂ (· + ·) (map_zero (rightOnly (reg hg)).d)
        (smul_zero (eps 0 : k))).trans (add_zero _)).symm⟩
  refine ⟨e, he, hed, he1, η, a1.right, fun p g x hx => ?_, fun p => ?_⟩
  · have := a2 p g x hx
    rwa [zero_sub, add_zero, ← sub_eq_add_neg] at this
  · have := a3 p
    rw [eps_zero, one_smul] at this
    exact this

end MathlibExt.DGBimodule
