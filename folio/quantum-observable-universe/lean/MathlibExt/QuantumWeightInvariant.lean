import MathlibExt.QuantumWeightQuotient
import MathlibExt.QuantumClassification

/-!
# Invariant vectors in tensor products of weight modules

A vector is invariant (`Invt`) if it has weight `0` and is killed by all `E_i` and `F_i`. Let
`c ∈ M ⊗ N` be invariant. The vectors `(id ⊗ φ)(c)`, for linear forms `φ` on `N`, form a stable
submodule of `M` (`stable_coefL`), and the vectors `(ψ ⊗ id)(c)` one of `N` (`stable_coefR`). So if
`M` and `N` are simple and `c ≠ 0`, both are everything, and `dim M = dim N`.

Tensoring with `c` is a map of weight modules `X → (M ⊗ N) ⊗ X` (`tmul_intertwines`).
-/

open TensorProduct

namespace QuantumWeight

namespace QWt

variable {I : Type*} [DecidableEq I] [Fintype I] {a : I → I → ℤ} {d : I → ℕ}

section Ring

variable {A : Type*} [CommRing A] {q : Aˣ} {M N X : Type*} [AddCommGroup M] [Module A M]
  [AddCommGroup N] [Module A N] [AddCommGroup X] [Module A X]
  {ρ : QWt q a d (Module.End A M)} {σ : QWt q a d (Module.End A N)}
  {τ : QWt q a d (Module.End A X)}

/-- Invariant vectors. -/
structure Invt (ρ : QWt q a d (Module.End A M)) (x : M) : Prop where
  P : ρ.P 0 x = x
  E : ∀ i, ρ.E i x = 0
  F : ∀ i, ρ.F i x = 0

lemma Invt.Kz {x : M} (h : ρ.Invt x) (i : I) (z : ℤ) : ρ.Kz i z x = x := by
  rw [ρ.Kz_weight i z h.P, Pi.zero_apply, mul_zero, zpow_zero, Units.val_one, one_smul]

lemma Invt.map {x : M} (h : ρ.Invt x) {f : M →ₗ[A] N} (hf : Intertwines ρ σ f) : σ.Invt (f x) :=
  ⟨by rw [← hf.P, h.P], fun i => by rw [← hf.E, h.E, map_zero],
    fun i => by rw [← hf.F, h.F, map_zero]⟩

/-- `K_i^{-z} K_i^z = 1`. -/
lemma Kz_neg_Kz (ρ : QWt q a d (Module.End A M)) (i : I) (z : ℤ) (x : M) :
    ρ.Kz i (-z) (ρ.Kz i z x) = x := by
  induction x using weight_induction (ρ := ρ) with
  | h0 => simp
  | hadd x y hx hy => rw [map_add, map_add, hx, hy]
  | hP ν x hx =>
    rw [ρ.Kz_weight i z hx, map_smul, ρ.Kz_weight i (-z) hx, smul_smul, ← Units.val_mul,
      ← zpow_add, neg_mul, add_neg_cancel, zpow_zero, Units.val_one, one_smul]

variable (hs : ∀ i j, (d i : ℤ) * a i j = d j * a j i) (hd : ∀ i, a i i = 2)
  (hl : ∀ i j, i ≠ j → a i j = 0 ∨ a i j = -1)

/-- Tensoring with an invariant vector on the left. -/
lemma tmul_intertwines {c : M} (hc : ρ.Invt c) :
    Intertwines τ (ρ.tensor τ hs hd hl) (TensorProduct.mk A M X c) := by
  refine ⟨fun i x => ?_, fun i x => ?_, fun μ x => ?_⟩
  · rw [TensorProduct.mk_apply, TensorProduct.mk_apply, tensor_E, hc.E, zero_tmul, zero_add]
  · rw [TensorProduct.mk_apply, TensorProduct.mk_apply, tensor_F, hc.F, zero_tmul, zero_add, hc.Kz]
  · induction x using weight_induction (ρ := τ) with
    | h0 => simp
    | hadd x y hx hy => rw [map_add, map_add, map_add, map_add, hx, hy]
    | hP ν x hx =>
      rw [TensorProduct.mk_apply, TensorProduct.mk_apply, tensor_P hs hd hl μ hc.P hx, zero_add,
        ← hx, ← Module.End.mul_apply, τ.P_mul]
      split_ifs with h
      · rw [h]
      · rw [LinearMap.zero_apply, tmul_zero]

lemma tensor_Kz (i : I) (z : ℤ) :
    (ρ.tensor σ hs hd hl).Kz i z = TensorProduct.map (ρ.Kz i z) (σ.Kz i z) :=
  TensorProduct.ext' fun x y => by rw [Kz_tmul, map_tmul]

lemma slide_E_of_E {c : M ⊗[A] N} {i : I} (hc : (ρ.tensor σ hs hd hl).E i c = 0) :
    (ρ.E i).rTensor N c = -((σ.Kz i (-1) ∘ₗ σ.E i).lTensor M c) := by
  have h : TensorProduct.map (ρ.E i) (σ.Kz i 1) c + (σ.E i).lTensor M c = 0 := hc
  have h1 := congrArg ((σ.Kz i (-1)).lTensor M) h
  rw [map_add, map_zero] at h1
  rw [eq_neg_iff_add_eq_zero, ← h1]
  congr 1
  · change _ = TensorProduct.map _ _ _
    rw [← LinearMap.comp_apply, ← TensorProduct.map_comp]
    congr 1
    refine TensorProduct.ext' fun x y => ?_
    rw [LinearMap.rTensor_tmul, map_tmul, LinearMap.id_comp, LinearMap.comp_apply, Kz_neg_Kz]
  · rw [LinearMap.lTensor_comp]; rfl

section Slide

variable {c : M ⊗[A] N} (hc : (ρ.tensor σ hs hd hl).Invt c)
include hc

lemma slide_P (μ : I → ℤ) : (ρ.P μ).rTensor N c = (σ.P (-μ)).lTensor M c := by
  have h1 : ∑ ν ∈ ρ.S, TensorProduct.map (ρ.P ν) (σ.P (-ν)) c = c := by
    have h := hc.P
    change Module.endTensorEndAlgHom (R := A) (S := A) (A := A) (tP ρ σ 0) c = c at h
    rw [tP, map_sum, LinearMap.sum_apply] at h
    refine Eq.trans (Finset.sum_congr rfl fun ν _ => ?_) h
    rw [zero_sub]; rfl
  have key : ∀ ν, TensorProduct.map (ρ.P μ) (LinearMap.id : N →ₗ[A] N)
        (TensorProduct.map (ρ.P ν) (σ.P (-ν)) c)
      = TensorProduct.map (LinearMap.id : M →ₗ[A] M) (σ.P (-μ))
        (TensorProduct.map (ρ.P ν) (σ.P (-ν)) c) := fun ν => by
    rw [← LinearMap.comp_apply, ← LinearMap.comp_apply, ← TensorProduct.map_comp,
      ← TensorProduct.map_comp, LinearMap.id_comp, LinearMap.id_comp]
    change TensorProduct.map (ρ.P μ * ρ.P ν) _ c = TensorProduct.map _ (σ.P (-μ) * σ.P (-ν)) c
    rw [ρ.P_mul, σ.P_mul]
    by_cases h : μ = ν
    · subst h; rw [if_pos rfl, if_pos rfl]
    · rw [if_neg h, if_neg fun h' => h (neg_injective h'), TensorProduct.map_zero_left,
        TensorProduct.map_zero_right]
  change TensorProduct.map _ _ c = TensorProduct.map _ _ c
  rw [← h1, map_sum, map_sum]
  exact Finset.sum_congr rfl fun ν _ => key ν

lemma slide_K (i : I) (z : ℤ) : (ρ.Kz i z).rTensor N c = (σ.Kz i (-z)).lTensor M c := by
  have h := hc.Kz i z
  rw [tensor_Kz] at h
  conv_rhs => rw [← h]
  change _ = TensorProduct.map _ _ _
  rw [← LinearMap.comp_apply, ← TensorProduct.map_comp]
  congr 1
  refine TensorProduct.ext' fun x y => ?_
  rw [LinearMap.rTensor_tmul, map_tmul, LinearMap.id_comp, LinearMap.comp_apply, Kz_neg_Kz]

lemma slide_E (i : I) :
    (ρ.E i).rTensor N c = -((σ.Kz i (-1) ∘ₗ σ.E i).lTensor M c) :=
  slide_E_of_E hs hd hl (hc.E i)

lemma slide_F (i : I) :
    (ρ.F i).rTensor N c = -((σ.F i ∘ₗ σ.Kz i 1).lTensor M c) := by
  have h : (ρ.F i).rTensor N c + TensorProduct.map (ρ.Kz i (-1)) (σ.F i) c = 0 := hc.F i
  rw [eq_neg_iff_add_eq_zero, ← h]
  congr 1
  have h1 : TensorProduct.map (ρ.Kz i (-1)) (σ.F i) c
      = (σ.F i).lTensor M ((ρ.Kz i (-1)).rTensor N c) := by
    change _ = TensorProduct.map _ _ (TensorProduct.map _ _ c)
    rw [← LinearMap.comp_apply, ← TensorProduct.map_comp, LinearMap.id_comp, LinearMap.comp_id]
  rw [h1, slide_K hs hd hl hc, neg_neg, LinearMap.lTensor_comp]; rfl

lemma slide_E' (i : I) :
    (σ.E i).lTensor M c = -((ρ.E i ∘ₗ ρ.Kz i (-1)).rTensor N c) := by
  have h : TensorProduct.map (ρ.E i) (σ.Kz i 1) c + (σ.E i).lTensor M c = 0 := hc.E i
  rw [eq_neg_iff_add_eq_zero, ← h, add_comm]
  congr 1
  have h1 : TensorProduct.map (ρ.E i) (σ.Kz i 1) c
      = (ρ.E i).rTensor N ((σ.Kz i 1).lTensor M c) := by
    change _ = TensorProduct.map _ _ (TensorProduct.map _ _ c)
    rw [← LinearMap.comp_apply, ← TensorProduct.map_comp, LinearMap.id_comp, LinearMap.comp_id]
  have h2 := slide_K hs hd hl hc i (-1)
  rw [neg_neg] at h2
  rw [h1, ← h2, LinearMap.rTensor_comp]; rfl

lemma slide_F' (i : I) :
    (σ.F i).lTensor M c = -((ρ.Kz i 1 ∘ₗ ρ.F i).rTensor N c) := by
  have h : (ρ.F i).rTensor N c + TensorProduct.map (ρ.Kz i (-1)) (σ.F i) c = 0 := hc.F i
  have h1 := congrArg ((ρ.Kz i 1).rTensor N) h
  rw [map_add, map_zero] at h1
  rw [eq_neg_iff_add_eq_zero, ← h1, add_comm]
  congr 1
  · rw [LinearMap.rTensor_comp]; rfl
  · change _ = TensorProduct.map _ _ _
    rw [← LinearMap.comp_apply, ← TensorProduct.map_comp]
    congr 1
    refine TensorProduct.ext' fun x y => ?_
    have h3 := ρ.Kz_neg_Kz i (-1) x
    rw [neg_neg] at h3
    rw [LinearMap.lTensor_tmul, map_tmul, LinearMap.id_comp, LinearMap.comp_apply, h3]

end Slide

/-- `φ ↦ (id ⊗ φ)(c)`. -/
def coefL (c : M ⊗[A] N) : Module.Dual A N →ₗ[A] M :=
  (TensorProduct.rid A M).toLinearMap ∘ₗ LinearMap.applyₗ c ∘ₗ LinearMap.lTensorHom M

/-- `ψ ↦ (ψ ⊗ id)(c)`. -/
def coefR (c : M ⊗[A] N) : Module.Dual A M →ₗ[A] N :=
  (TensorProduct.lid A N).toLinearMap ∘ₗ LinearMap.applyₗ c ∘ₗ LinearMap.rTensorHom N

lemma coefL_apply (c : M ⊗[A] N) (φ : Module.Dual A N) :
    coefL c φ = TensorProduct.rid A M (φ.lTensor M c) := rfl

lemma coefR_apply (c : M ⊗[A] N) (φ : Module.Dual A M) :
    coefR c φ = TensorProduct.lid A N (φ.rTensor N c) := rfl

/-- Coefficients of the image under `f ⊗ id`. -/
lemma coefL_map (f : M →ₗ[A] X) (c : M ⊗[A] N) (φ : Module.Dual A N) :
    f (coefL c φ) = coefL (f.rTensor N c) φ := by
  rw [coefL_apply, coefL_apply]
  induction c using TensorProduct.induction_on with
  | zero => simp
  | tmul x y => simp
  | add x y hx hy => simp only [map_add, hx, hy]

lemma coefR_map (f : N →ₗ[A] X) (c : M ⊗[A] N) (φ : Module.Dual A M) :
    f (coefR c φ) = coefR (f.lTensor M c) φ := by
  rw [coefR_apply, coefR_apply]
  induction c using TensorProduct.induction_on with
  | zero => simp
  | tmul x y => simp
  | add x y hx hy => simp only [map_add, hx, hy]

lemma coefL_lTensor (g : Module.End A N) (c : M ⊗[A] N) (φ : Module.Dual A N) :
    coefL (g.lTensor M c) φ = coefL c (φ ∘ₗ g) := by
  rw [coefL_apply, coefL_apply, LinearMap.lTensor_comp]; rfl

lemma coefR_rTensor (g : Module.End A M) (c : M ⊗[A] N) (φ : Module.Dual A M) :
    coefR (g.rTensor N c) φ = coefR c (φ ∘ₗ g) := by
  rw [coefR_apply, coefR_apply, LinearMap.rTensor_comp]; rfl

lemma coefL_neg (c : M ⊗[A] N) (φ : Module.Dual A N) : coefL (-c) φ = -coefL c φ := by
  rw [coefL_apply, coefL_apply, map_neg, map_neg]

lemma coefR_neg (c : M ⊗[A] N) (φ : Module.Dual A M) : coefR (-c) φ = -coefR c φ := by
  rw [coefR_apply, coefR_apply, map_neg, map_neg]

variable {c : M ⊗[A] N} (hc : (ρ.tensor σ hs hd hl).Invt c)
include hc

/-- The coefficients of an invariant vector form a stable submodule. -/
lemma stable_coefL : ρ.Stable (LinearMap.range (coefL c)) := by
  refine ⟨?_, ?_, ?_⟩ <;> rintro i _ ⟨φ, rfl⟩ <;> rw [coefL_map]
  · rw [slide_E hs hd hl hc, coefL_neg, coefL_lTensor]; exact Submodule.neg_mem _ ⟨_, rfl⟩
  · rw [slide_F hs hd hl hc, coefL_neg, coefL_lTensor]; exact Submodule.neg_mem _ ⟨_, rfl⟩
  · rw [slide_P hs hd hl hc, coefL_lTensor]; exact ⟨_, rfl⟩

lemma stable_coefR : σ.Stable (LinearMap.range (coefR c)) := by
  refine ⟨?_, ?_, ?_⟩ <;> rintro i _ ⟨φ, rfl⟩ <;> rw [coefR_map]
  · rw [slide_E' hs hd hl hc, coefR_neg, coefR_rTensor]; exact Submodule.neg_mem _ ⟨_, rfl⟩
  · rw [slide_F' hs hd hl hc, coefR_neg, coefR_rTensor]; exact Submodule.neg_mem _ ⟨_, rfl⟩
  · have h := slide_P hs hd hl hc (-i)
    rw [neg_neg] at h
    rw [← h, coefR_rTensor]; exact ⟨_, rfl⟩

end Ring

section FreeModule

variable {K : Type*} [CommRing K] {q : Kˣ} {M N : Type*} [AddCommGroup M] [Module K M]
  [AddCommGroup N] [Module K N]
  {ρ : QWt q a d (Module.End K M)} {σ : QWt q a d (Module.End K N)}

lemma eq_zero_of_coefL [Module.Free K N] {c : M ⊗[K] N} (h : ∀ φ, coefL c φ = 0) : c = 0 := by
  let b := Module.Free.chooseBasis K N
  refine (TensorProduct.equivFinsuppOfBasisRight (M := M) b).injective ?_
  rw [map_zero]
  ext i
  refine Eq.trans ?_ (h (b.coord i))
  rw [coefL_apply]
  clear h
  induction c using TensorProduct.induction_on with
  | zero => simp
  | tmul x y => simp
  | add x y hx hy => rw [map_add, Finsupp.add_apply, hx, hy, map_add, map_add]

lemma eq_zero_of_coefR [Module.Free K M] {c : M ⊗[K] N} (h : ∀ φ, coefR c φ = 0) : c = 0 := by
  let b := Module.Free.chooseBasis K M
  refine (TensorProduct.equivFinsuppOfBasisLeft (N := N) b).injective ?_
  rw [map_zero]
  ext i
  refine Eq.trans ?_ (h (b.coord i))
  rw [coefR_apply]
  clear h
  induction c using TensorProduct.induction_on with
  | zero => simp
  | tmul x y => simp
  | add x y hx hy => rw [map_add, Finsupp.add_apply, hx, hy, map_add, map_add]

variable (hs : ∀ i j, (d i : ℤ) * a i j = d j * a j i) (hd : ∀ i, a i i = 2)
  (hl : ∀ i j, i ≠ j → a i j = 0 ∨ a i j = -1) {c : M ⊗[K] N}
  (hc : (ρ.tensor σ hs hd hl).Invt c) (hc0 : c ≠ 0)
include hc hc0

lemma range_coefL [Module.Free K N] (h : ρ.IsSimple) : LinearMap.range (coefL c) = ⊤ :=
  (h _ (stable_coefL hs hd hl hc)).resolve_left fun h1 =>
    hc0 (eq_zero_of_coefL fun φ => (Submodule.mem_bot K).mp (h1 ▸ ⟨φ, rfl⟩))

lemma range_coefR [Module.Free K M] (h : σ.IsSimple) : LinearMap.range (coefR c) = ⊤ :=
  (h _ (stable_coefR hs hd hl hc)).resolve_left fun h1 =>
    hc0 (eq_zero_of_coefR fun φ => (Submodule.mem_bot K).mp (h1 ▸ ⟨φ, rfl⟩))

end FreeModule

/-- A vector of weight `0` killed by all `E_i` in a finite-dimensional module is invariant, if
`[m]` is a unit for `m ≠ 0`. -/
lemma invt_of_prim {K : Type*} [CommRing K] {q : Kˣ} {ht : (I → ℤ) →+ ℤ}
    (hht : ∀ i, 0 < ht (root a i)) (hd : ∀ i, a i i = 2)
    (hgen : ∀ (i : I) (m : ℤ), m ≠ 0 → IsUnit (qIntZ (q ^ d i) m)) {M : Type*} [AddCommGroup M]
    [Module K M] {ρ : QWt q a d (Module.End K M)} {x : M} (hP : ρ.P 0 x = x)
    (hE : ∀ i, ρ.E i x = 0) : ρ.Invt x := by
  refine ⟨hP, hE, fun i => ?_⟩
  by_contra h
  have h1 : ρ.P (0 - root a i) (ρ.F i x) = ρ.F i x := by
    have := LinearMap.congr_fun (ρ.F_P i 0) x
    rw [Module.End.mul_apply, Module.End.mul_apply, hP] at this
    exact this.symm
  have h2 : ∀ j, ρ.E j (ρ.F i x) = 0 := fun j => by
    have := LinearMap.congr_fun (ρ.EF j i 0) x
    rw [Module.End.mul_apply, hP, LinearMap.sub_apply, Module.End.mul_apply, Module.End.mul_apply,
      hE, map_zero, sub_zero] at this
    rw [this]
    split_ifs
    · simp [qIntZ]
    · rfl
  have h3 := dominant_of_generic hht hd hgen h1 h2 h i
  rw [Pi.sub_apply, Pi.zero_apply, root, hd] at h3
  omega

end QWt

end QuantumWeight
