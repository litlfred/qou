import MathlibExt.OneLoopTorsion.Pivot
import MathlibExt.TraceDeterminant
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.RingTheory.OrzechProperty
import Mathlib.Tactic.LinearCombination

/-!
# Duality of a reduced determinant

Let `A` and `W` be finite free modules over a commutative ring and `f` an endomorphism of `A × W` that fixes the image
of a map `δ : A → A × W` and preserves a map `∂ : A × W → A`. So `1 - f` has a kernel and a cokernel, and its
determinant is zero. The reduced determinant is `N = det (1 - f)₂₂`, the determinant of the block `W → W`.

* `det_one_sub_quotient`: let `f̄` be the map that `f` gives on the quotient by the image of `δ`, in the chart `W`. Then
  `det (1 - f̄) · det δ₁ = N · det (∂ δ)`.
* `reducedDet_duality`: let `f'` be a second such endomorphism and `T` a nondegenerate pairing with
  `T(f z, f' z') = T(z, z')`, for which the image of `δ` is orthogonal to the kernel of `∂'`. Then
  `N' · det (∂' δ') · det δ₁ · det f = (-1) ^ rank W · N · det (∂ δ) · det δ'₁`.

This is the algebra of Milnor's duality for torsion: the kernel of `∂'` is dual to the quotient by `δ`.
-/

set_option autoImplicit false

namespace TwistedTorsion

open LinearMap OneLoopTorsion

variable {R A W : Type*} [CommRing R] [AddCommGroup A] [Module R A] [AddCommGroup W] [Module R W]
  [Module.Free R A] [Module.Finite R A] [Module.Free R W] [Module.Finite R W]

/-- Pivot on the first block: `det F = det a · det (F₂₂ - F₂₁ a⁻¹ F₁₂)`. -/
theorem det_pivot_fst (F : (A × W) →ₗ[R] A × W) (a : A ≃ₗ[R] A) (ha : ∀ c, (F (c, 0)).1 = a c) :
    LinearMap.det F = LinearMap.det (a : A →ₗ[R] A) *
      LinearMap.det (snd R A W ∘ₗ F ∘ₗ inr R A W -
        (snd R A W ∘ₗ F ∘ₗ inl R A W) ∘ₗ (a.symm : A →ₗ[R] A) ∘ₗ fst R A W ∘ₗ F ∘ₗ inr R A W) := by
  rw [← LinearMap.det_conj F (LinearEquiv.prodComm R A W), det_eq_mul_det_elim _ a (fun c => ha c)]
  rfl

/-- The map on the quotient by the image of `δ`, in the chart `W`. -/
def quotientMap (f : (A × W) →ₗ[R] A × W) (δ : A →ₗ[R] A × W) (d : A ≃ₗ[R] A) : W →ₗ[R] W :=
  snd R A W ∘ₗ f ∘ₗ inr R A W - (snd R A W ∘ₗ δ) ∘ₗ (d.symm : A →ₗ[R] A) ∘ₗ fst R A W ∘ₗ f ∘ₗ inr R A W

/-- The reduced determinant: the block `W → W` of `1 - f`. -/
noncomputable def blockDet (f : (A × W) →ₗ[R] A × W) : R :=
  LinearMap.det (snd R A W ∘ₗ (LinearMap.id - f) ∘ₗ inr R A W)

/-- The endomorphism `1 + δ₂ δ₁⁻¹ ∂₂` of `W`. -/
def corr (δ : A →ₗ[R] A × W) (b : (A × W) →ₗ[R] A) (d : A ≃ₗ[R] A) : W →ₗ[R] W :=
  LinearMap.id + (snd R A W ∘ₗ δ) ∘ₗ (d.symm : A →ₗ[R] A) ∘ₗ b ∘ₗ inr R A W

theorem det_corr {δ : A →ₗ[R] A × W} {b : (A × W) →ₗ[R] A} {d : A ≃ₗ[R] A} (hd : ∀ c, (δ c).1 = d c)
    (hb : ∀ c, b (c, 0) = c) :
    LinearMap.det (corr δ b d) * LinearMap.det (d : A →ₗ[R] A) = LinearMap.det (b ∘ₗ δ) := by
  let F : (A × W) →ₗ[R] A × W :=
    ((d : A →ₗ[R] A) ∘ₗ fst R A W - (b ∘ₗ inr R A W) ∘ₗ snd R A W).prod ((snd R A W ∘ₗ δ) ∘ₗ fst R A W + snd R A W)
  have h1 := det_pivot_fst F d fun c => by simp [F, Prod.mk_zero_zero]
  have h2 := det_eq_mul_det_elim F (LinearEquiv.refl R W) fun w => by simp [F]
  have e1 : snd R A W ∘ₗ F ∘ₗ inr R A W -
      (snd R A W ∘ₗ F ∘ₗ inl R A W) ∘ₗ (d.symm : A →ₗ[R] A) ∘ₗ fst R A W ∘ₗ F ∘ₗ inr R A W = corr δ b d := by
    refine LinearMap.ext fun w => ?_
    simp [F, corr]
  have e2 : elim F (LinearEquiv.refl R W) = b ∘ₗ δ := by
    refine LinearMap.ext fun c => ?_
    have h : b (δ c) = b ((δ c).1, 0) + b (0, (δ c).2) := by rw [← map_add]; simp
    simp [F, elim, h, hb, hd]
  rw [e1] at h1
  rw [e2] at h2
  rw [mul_comm, ← h1, h2]
  simp

section One

variable {f : (A × W) →ₗ[R] A × W} {δ : A →ₗ[R] A × W} {b : (A × W) →ₗ[R] A} {d : A ≃ₗ[R] A}

/-- The first entry of `f` on `W`, from `∂ f = ∂`. -/
private theorem first_entry (hb : ∀ c, b (c, 0) = c) (hbf : b ∘ₗ f = b) (y : W) :
    (f (0, y)).1 = b (0, y - (f (0, y)).2) := by
  have h : b (f (0, y)) = b (0, y) := LinearMap.congr_fun hbf (0, y)
  have h1 : b (f (0, y)) = (f (0, y)).1 + b (0, (f (0, y)).2) := by
    conv_lhs => rw [show f (0, y) = ((f (0, y)).1, 0) + (0, (f (0, y)).2) by simp]
    rw [map_add, hb]
  have h2 : b (0, y - (f (0, y)).2) = b (0, y) - b (0, (f (0, y)).2) := by rw [← map_sub]; simp
  rw [h2, ← h, h1]; abel

/-- **The determinant on the quotient** by the image of `δ`. -/
theorem det_one_sub_quotient (hd : ∀ c, (δ c).1 = d c) (hb : ∀ c, b (c, 0) = c) (hbf : b ∘ₗ f = b) :
    LinearMap.det (LinearMap.id - quotientMap f δ d) * LinearMap.det (d : A →ₗ[R] A) =
      blockDet f * LinearMap.det (b ∘ₗ δ) := by
  have h : LinearMap.id - quotientMap f δ d = corr δ b d ∘ₗ (snd R A W ∘ₗ (LinearMap.id - f) ∘ₗ inr R A W) := by
    refine LinearMap.ext fun y => ?_
    simp only [quotientMap, corr, LinearMap.sub_apply, LinearMap.add_apply, LinearMap.comp_apply, LinearMap.id_apply,
      inr_apply, snd_apply, fst_apply, Prod.snd_sub, LinearEquiv.coe_coe]
    rw [first_entry hb hbf y]
    abel
  rw [h, det_comp, blockDet, ← det_corr hd hb]
  ring

/-- `f` in the coordinates `δ c + (0, y)`. -/
private theorem f_inr (hd : ∀ c, (δ c).1 = d c) (y : W) :
    f (0, y) = δ (d.symm (f (0, y)).1) + (0, quotientMap f δ d y) := by
  refine Prod.ext ?_ ?_
  · simp [hd]
  · simp [quotientMap]

theorem det_quotientMap (hd : ∀ c, (δ c).1 = d c) (hfδ : f ∘ₗ δ = δ) :
    LinearMap.det (quotientMap f δ d) = LinearMap.det f := by
  let S : (A × W) →ₗ[R] A × W := δ ∘ₗ fst R A W + inr R A W ∘ₗ snd R A W
  let G : (A × W) →ₗ[R] A × W :=
    (fst R A W + ((d.symm : A →ₗ[R] A) ∘ₗ fst R A W ∘ₗ f ∘ₗ inr R A W) ∘ₗ snd R A W).prod
      (quotientMap f δ d ∘ₗ snd R A W)
  have hS := det_pivot_fst S d fun c => by simp [S, hd]
  have hG := det_pivot_fst G (LinearEquiv.refl R A) fun c => by simp [G, Prod.mk_zero_zero]
  have e1 : snd R A W ∘ₗ S ∘ₗ inr R A W -
      (snd R A W ∘ₗ S ∘ₗ inl R A W) ∘ₗ (d.symm : A →ₗ[R] A) ∘ₗ fst R A W ∘ₗ S ∘ₗ inr R A W = LinearMap.id :=
    LinearMap.ext fun w => by simp [S]
  have e2 : snd R A W ∘ₗ G ∘ₗ inr R A W - (snd R A W ∘ₗ G ∘ₗ inl R A W) ∘ₗ
      ((LinearEquiv.refl R A).symm : A →ₗ[R] A) ∘ₗ fst R A W ∘ₗ G ∘ₗ inr R A W = quotientMap f δ d :=
    LinearMap.ext fun w => by simp [G]
  rw [e1, det_id, mul_one] at hS
  rw [e2] at hG
  have hu : IsUnit (LinearMap.det S) := by rw [hS]; exact LinearEquiv.isUnit_det' d
  have hc : f ∘ₗ S = S ∘ₗ G := by
    refine LinearMap.ext fun x => ?_
    have h1 : f (δ x.1) = δ x.1 := LinearMap.congr_fun hfδ x.1
    simp only [S, G, LinearMap.comp_apply, LinearMap.add_apply, fst_apply, snd_apply, inr_apply, LinearMap.prod_apply,
      Pi.prod, Function.prod, map_add, LinearEquiv.coe_coe, h1]
    conv_lhs => rw [f_inr (f := f) hd x.2]
    (try rw [add_assoc])
  have h := congrArg LinearMap.det hc
  rw [det_comp, det_comp, mul_comm] at h
  have h2 := hu.mul_left_cancel h
  rw [h2, hG]; simp

end One

/-- The map on the kernel of `∂'`, in the chart `W`. -/
def kernelMap (f : (A × W) →ₗ[R] A × W) (b : (A × W) →ₗ[R] A) : W →ₗ[R] W :=
  snd R A W ∘ₗ f ∘ₗ (-(b ∘ₗ inr R A W)).prod LinearMap.id

theorem det_one_sub_kernel {f : (A × W) →ₗ[R] A × W} {δ : A →ₗ[R] A × W} {b : (A × W) →ₗ[R] A} {d : A ≃ₗ[R] A}
    (hd : ∀ c, (δ c).1 = d c) (hb : ∀ c, b (c, 0) = c) (hfδ : f ∘ₗ δ = δ) :
    LinearMap.det (LinearMap.id - kernelMap f b) * LinearMap.det (d : A →ₗ[R] A) =
      blockDet f * LinearMap.det (b ∘ₗ δ) := by
  have h : LinearMap.id - kernelMap f b = (snd R A W ∘ₗ (LinearMap.id - f) ∘ₗ inr R A W) ∘ₗ corr δ b d := by
    refine LinearMap.ext fun y => ?_
    set c := d.symm (b (0, y)) with hc
    have h1 : ((-(b (0, y)), y) : A × W) = (0, y + (δ c).2) - δ c := by
      refine Prod.ext ?_ ?_ <;> simp [hd, hc]
    have h2 : f (δ c) = δ c := LinearMap.congr_fun hfδ c
    have h3 : kernelMap f b y = (f (0, y + (δ c).2)).2 - (δ c).2 := by
      show (f (-(b (0, y)), y)).2 = _
      rw [h1, map_sub, h2]; rfl
    have h4 : corr δ b d y = y + (δ c).2 := rfl
    rw [LinearMap.sub_apply, h3, LinearMap.comp_apply, h4]
    simp only [LinearMap.comp_apply, LinearMap.sub_apply, LinearMap.id_apply, inr_apply, snd_apply, Prod.snd_sub]
    abel
  rw [h, det_comp, blockDet, ← det_corr hd hb]
  ring

omit [Module.Free R W] [Module.Finite R W] in
private theorem det_symm_conj {N : Type*} [AddCommGroup N] [Module R N] (e : W ≃ₗ[R] N) (g : N →ₗ[R] N) :
    LinearMap.det ((e.symm : N →ₗ[R] W) ∘ₗ g ∘ₗ (e : W →ₗ[R] N)) = LinearMap.det g :=
  LinearMap.det_conj g e.symm

/-- **Duality of the reduced determinant.** -/
theorem reducedDet_duality {f f' : (A × W) →ₗ[R] A × W} {δ δ' : A →ₗ[R] A × W} {b b' : (A × W) →ₗ[R] A}
    {d d' : A ≃ₗ[R] A} (hd : ∀ c, (δ c).1 = d c) (hd' : ∀ c, (δ' c).1 = d' c) (hb : ∀ c, b (c, 0) = c)
    (hb' : ∀ c, b' (c, 0) = c) (hbf : b ∘ₗ f = b) (hbf' : b' ∘ₗ f' = b') (hfδ : f ∘ₗ δ = δ) (hfδ' : f' ∘ₗ δ' = δ')
    (T : (A × W) →ₗ[R] Module.Dual R (A × W)) (hT : Function.Surjective T) (hTf : ∀ z z', T (f z) (f' z') = T z z')
    (hTδ : ∀ c z', b' z' = 0 → T (δ c) z' = 0) :
    blockDet f' * LinearMap.det (b' ∘ₗ δ') * LinearMap.det (d : A →ₗ[R] A) * LinearMap.det f =
      (-1) ^ Module.finrank R W * (blockDet f * LinearMap.det (b ∘ₗ δ)) * LinearMap.det (d' : A →ₗ[R] A) := by
  set k : W →ₗ[R] A × W := (-(b' ∘ₗ inr R A W)).prod LinearMap.id with hk
  have hk0 : ∀ y, b' (k y) = 0 := fun y => by
    have : k y = (-(b' (0, y)), 0) + (0, y) := by simp [hk]
    rw [this, map_add, hb']; simp
  have hkf : ∀ y, f' (k y) = k (kernelMap f' b' y) := fun y => by
    have h0 : b' (f' (k y)) = 0 := (LinearMap.congr_fun hbf' (k y)).trans (hk0 y)
    have h1 : b' (f' (k y)) = (f' (k y)).1 + b' (0, (f' (k y)).2) := by
      conv_lhs => rw [show f' (k y) = ((f' (k y)).1, 0) + (0, (f' (k y)).2) by simp]
      rw [map_add, hb']
    refine Prod.ext ?_ rfl
    show (f' (k y)).1 = -(b' (0, (f' (k y)).2))
    exact eq_neg_of_add_eq_zero_left (h1.symm.trans h0)
  let S : W →ₗ[R] Module.Dual R W := k.dualMap ∘ₗ T ∘ₗ inr R A W
  have hS : ∀ y y', S y y' = T (0, y) (k y') := fun _ _ => rfl
  have hsurj : Function.Surjective S := fun l => by
    obtain ⟨z, hz⟩ := hT (l ∘ₗ snd R A W)
    refine ⟨z.2 - (δ (d.symm z.1)).2, LinearMap.ext fun y' => ?_⟩
    have h1 : ((0, z.2 - (δ (d.symm z.1)).2) : A × W) = z - δ (d.symm z.1) := by
      refine Prod.ext ?_ ?_ <;> simp [hd]
    rw [hS, h1, map_sub, LinearMap.sub_apply, hTδ _ _ (hk0 y'), sub_zero, hz]
    rfl
  let e : W ≃ₗ[R] Module.Dual R W := LinearEquiv.ofBijective S
    ⟨OrzechProperty.injective_of_surjective_of_injective (Module.Free.chooseBasis R W).toDualEquiv.toLinearMap S
      (Module.Free.chooseBasis R W).toDualEquiv.injective hsurj, hsurj⟩
  set q := quotientMap f δ d with hq
  set κ := kernelMap f' b' with hκ
  have hinv : ∀ y y', S (q y) (κ y') = S y y' := fun y y' => by
    have h1 : ((0, q y) : A × W) = f (0, y) - δ (d.symm (f (0, y)).1) := by
      conv_rhs => rw [f_inr (f := f) hd y]
      simp [hd, hq]
    rw [hS, hS, h1, map_sub, LinearMap.sub_apply, ← hkf, hTf, hTδ _ _ (by rw [hkf]; exact hk0 _), sub_zero]
  have hrel : (LinearMap.id - κ).dualMap ∘ₗ S ∘ₗ q = -(S ∘ₗ (LinearMap.id - q)) := by
    refine LinearMap.ext fun y => LinearMap.ext fun y' => ?_
    have h := hinv y y'
    simp only [LinearMap.comp_apply, LinearMap.dualMap_apply, LinearMap.sub_apply, LinearMap.id_apply, map_sub,
      LinearMap.neg_apply, h]
    abel
  have hrel' : ((e.symm : Module.Dual R W →ₗ[R] W) ∘ₗ (LinearMap.id - κ).dualMap ∘ₗ
      (e : W →ₗ[R] Module.Dual R W)) ∘ₗ q =
      (-1 : R) • (LinearMap.id - q) := by
    refine LinearMap.ext fun y => e.injective ?_
    have h := LinearMap.congr_fun hrel y
    simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.apply_symm_apply, neg_one_smul,
      LinearMap.neg_apply, map_neg] at h ⊢
    exact h
  have hdet := congrArg LinearMap.det hrel'
  have hconj : LinearMap.det ((e.symm : Module.Dual R W →ₗ[R] W) ∘ₗ (LinearMap.id - κ).dualMap ∘ₗ
      (e : W →ₗ[R] Module.Dual R W)) = LinearMap.det (LinearMap.id - κ) := by
    rw [← MathlibExt.TraceDeterminant.det_dualMap (LinearMap.id - κ)]
    exact det_symm_conj e _
  rw [det_comp, hconj, det_smul, det_quotientMap hd hfδ] at hdet
  have h1 := det_one_sub_quotient (f := f) hd hb hbf
  have h2 := det_one_sub_kernel (f := f') hd' hb' hfδ'
  rw [← h1, ← h2]
  linear_combination LinearMap.det (d' : A →ₗ[R] A) * LinearMap.det (d : A →ₗ[R] A) * hdet

end TwistedTorsion
