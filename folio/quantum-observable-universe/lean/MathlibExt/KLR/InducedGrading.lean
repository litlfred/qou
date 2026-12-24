/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.KLR.Degree

/-!
# The grading of an induced module

* `IsGraded c Q S G`: the submodules `G d` make a module over `R(S)` a graded module.
* `IsGradedPair c Q S₁ S₂ G`: the same for a module over `R(S₁) ⊗ R(S₂)`.
* `isGradedPair_tensor`: `M ⊗ N` is graded, if `M` and `N` are.
* `isGraded_ind`: the induced module is graded: `r ⊗ x` has degree `a + b`, for `r` of degree `a`
  and `x` of degree `b`.

-- Ref: [khovanovlauda2009] M. Khovanov, A. D. Lauda, A diagrammatic approach to categorification
--   of quantum groups I, Represent. Theory 13 (2009) 309–347, §2.6.
-/

namespace MathlibExt.KLR

open TensorProduct

/-! ## Degree maps -/

section DegMap

variable {k X : Type*} [CommRing k] [AddCommGroup X] [Module k X] {G : ℤ → Submodule k X}

/-- The linear map that puts the elements of `G d` in degree `d`. -/
noncomputable def splitDeg (hG : DirectSum.IsInternal G) : X →ₗ[k] (ℤ →₀ X) :=
  DirectSum.toModule k ℤ (ℤ →₀ X) (fun d => Finsupp.lsingle d ∘ₗ (G d).subtype) ∘ₗ
    (LinearEquiv.ofBijective (DirectSum.coeLinearMap G) hG).symm.toLinearMap

theorem splitDeg_of_mem (hG : DirectSum.IsInternal G) {d : ℤ} {x : X} (hx : x ∈ G d) :
    splitDeg hG x = Finsupp.single d x := by
  have h1 : (LinearEquiv.ofBijective (DirectSum.coeLinearMap G) hG).symm x =
      DirectSum.lof k ℤ (fun d => G d) d ⟨x, hx⟩ := by
    rw [LinearEquiv.symm_apply_eq, LinearEquiv.ofBijective_apply]
    exact (DirectSum.coeLinearMap_of (R := k) G d ⟨x, hx⟩).symm
  rw [splitDeg, LinearMap.comp_apply, LinearEquiv.coe_coe, h1, DirectSum.toModule_lof]
  rfl

/-- A linear map is determined by its values on the homogeneous elements. -/
theorem ext_homog {Y : Type*} [AddCommGroup Y] [Module k Y] (hG : ⨆ d, G d = ⊤) {f g : X →ₗ[k] Y}
    (h : ∀ d, ∀ x ∈ G d, f x = g x) : f = g := by
  have h1 : ⨆ d, G d ≤ LinearMap.eqLocus f g := iSup_le fun d x hx => h d x hx
  rw [hG] at h1
  exact LinearMap.ext fun x => h1 Submodule.mem_top

variable {Y Z : Type*} [AddCommGroup Y] [Module k Y] [AddCommGroup Z] [Module k Z]

/-- A bilinear map, extended to families: degrees add up. -/
noncomputable def convDeg (B : X →ₗ[k] Y →ₗ[k] Z) : (ℤ →₀ X) →ₗ[k] (ℤ →₀ Y) →ₗ[k] (ℤ →₀ Z) :=
  Finsupp.lsum k fun a => (Finsupp.lsum k fun b => (B.compr₂ (Finsupp.lsingle (a + b))).flip).flip

theorem convDeg_single (B : X →ₗ[k] Y →ₗ[k] Z) (a b : ℤ) (x : X) (y : Y) :
    convDeg B (Finsupp.single a x) (Finsupp.single b y) = Finsupp.single (a + b) (B x y) := by
  simp [convDeg]

end DegMap

variable {k : Type*} [CommRing k] {I : Type*} [DecidableEq I] (c : I → I → ℤ)
variable (Q : I → I → (ℕ × ℕ →₀ k))

section Defs

/-- **A graded module over `R(S)`**: a direct sum decomposition, and homogeneous elements of the
algebra shift the degree. -/
structure IsGraded {n : ℕ} (S : Finset (Fin n → I)) {M : Type*} [AddCommGroup M] [Module k M]
    [Module (KLRAlgebra Q S) M] (G : ℤ → Submodule k M) : Prop where
  isInternal : DirectSum.IsInternal G
  smul_mem : ∀ {a b : ℤ} {r : KLRAlgebra Q S} {x : M}, r ∈ KLRAlgebra.homog Q S c a → x ∈ G b →
    r • x ∈ G (a + b)

/-- A graded module over `R(S₁) ⊗ R(S₂)`. -/
structure IsGradedPair {m n : ℕ} (S₁ : Finset (Fin m → I)) (S₂ : Finset (Fin n → I)) {W : Type*}
    [AddCommGroup W] [Module k W] [Module (KLRAlgebra Q S₁ ⊗[k] KLRAlgebra Q S₂) W]
    (G : ℤ → Submodule k W) : Prop where
  isInternal : DirectSum.IsInternal G
  smul_mem : ∀ {a a' b : ℤ} {r : KLRAlgebra Q S₁} {r' : KLRAlgebra Q S₂} {x : W},
    r ∈ KLRAlgebra.homog Q S₁ c a → r' ∈ KLRAlgebra.homog Q S₂ c a' → x ∈ G b →
      (r ⊗ₜ[k] r') • x ∈ G (a + a' + b)

end Defs

/-! ## The tensor product of two graded modules -/

section Tensor

variable {M N : Type*} [AddCommGroup M] [Module k M] [AddCommGroup N] [Module k N]

/-- The elements of degree `d` of `M ⊗ N`. -/
def tensorDeg (G₁ : ℤ → Submodule k M) (G₂ : ℤ → Submodule k N) (d : ℤ) :
    Submodule k (M ⊗[k] N) :=
  Submodule.span k {t | ∃ a b x y, a + b = d ∧ x ∈ G₁ a ∧ y ∈ G₂ b ∧ t = x ⊗ₜ y}

variable {G₁ : ℤ → Submodule k M} {G₂ : ℤ → Submodule k N}

theorem tmul_mem_tensorDeg {a b : ℤ} {x : M} {y : N} (hx : x ∈ G₁ a) (hy : y ∈ G₂ b) :
    x ⊗ₜ y ∈ tensorDeg G₁ G₂ (a + b) :=
  Submodule.subset_span ⟨a, b, x, y, rfl, hx, hy, rfl⟩

theorem isInternal_tensorDeg (h₁ : DirectSum.IsInternal G₁) (h₂ : DirectSum.IsInternal G₂) :
    DirectSum.IsInternal (tensorDeg G₁ G₂) := by
  refine isInternal_of_degMap (TensorProduct.lift
    ((convDeg (TensorProduct.mk k M N)).compl₁₂ (splitDeg h₁) (splitDeg h₂))) ?_ ?_
  · intro d x hx
    have h3 : tensorDeg G₁ G₂ d ≤ LinearMap.eqLocus (TensorProduct.lift
        ((convDeg (TensorProduct.mk k M N)).compl₁₂ (splitDeg h₁) (splitDeg h₂)))
        (Finsupp.lsingle d) := by
      refine Submodule.span_le.2 ?_
      rintro _ ⟨a, b, x, y, rfl, hx, hy, rfl⟩
      change TensorProduct.lift _ (x ⊗ₜ y) = Finsupp.single (a + b) (x ⊗ₜ y)
      rw [TensorProduct.lift.tmul, LinearMap.compl₁₂_apply, splitDeg_of_mem h₁ hx,
        splitDeg_of_mem h₂ hy, convDeg_single, TensorProduct.mk_apply]
    exact h3 hx
  · set T := ⨆ d, tensorDeg G₁ G₂ d with hT
    have h3 : ∀ a, ∀ x ∈ G₁ a, ∀ y : N, x ⊗ₜ y ∈ T := fun a x hx y => by
      have h4 : ⨆ b, G₂ b ≤ T.comap (TensorProduct.mk k M N x) := iSup_le fun b y hy =>
        le_iSup (tensorDeg G₁ G₂) (a + b) (tmul_mem_tensorDeg hx hy)
      rw [h₂.submodule_iSup_eq_top] at h4
      exact h4 (Submodule.mem_top (x := y))
    refine eq_top_iff.2 fun t _ => ?_
    induction t with
    | zero => exact T.zero_mem
    | add a b ha hb => exact T.add_mem (ha trivial) (hb trivial)
    | tmul x y =>
      have h4 : ⨆ a, G₁ a ≤ T.comap ((TensorProduct.mk k M N).flip y) :=
        iSup_le fun a x hx => h3 a x hx y
      rw [h₁.submodule_iSup_eq_top] at h4
      exact h4 (Submodule.mem_top (x := x))

variable {m n : ℕ} {S₁ : Finset (Fin m → I)} {S₂ : Finset (Fin n → I)}
variable [Module (KLRAlgebra Q S₁) M] [IsScalarTower k (KLRAlgebra Q S₁) M]
variable [Module (KLRAlgebra Q S₂) N] [IsScalarTower k (KLRAlgebra Q S₂) N]

/-- The action of `R(S₁) ⊗ R(S₂)` on `M ⊗ N`. -/
noncomputable def pairAct :
    KLRAlgebra Q S₁ ⊗[k] KLRAlgebra Q S₂ →ₐ[k] Module.End k (M ⊗[k] N) :=
  (Module.endTensorEndAlgHom (R := k) (S := k) (A := k) (M := M) (N := N)).comp
    (Algebra.TensorProduct.map (Algebra.lsmul k k M) (Algebra.lsmul k k N))

/-- `M ⊗ N` as a module over `R(S₁) ⊗ R(S₂)`: the first factor acts on `M`, the second on `N`. -/
noncomputable abbrev pairModule : Module (KLRAlgebra Q S₁ ⊗[k] KLRAlgebra Q S₂) (M ⊗[k] N) :=
  Module.compHom _ (pairAct Q (S₁ := S₁) (S₂ := S₂) (M := M) (N := N)).toRingHom

attribute [local instance] pairModule

theorem tmul_smul_tmul (r : KLRAlgebra Q S₁) (r' : KLRAlgebra Q S₂) (x : M) (y : N) :
    (r ⊗ₜ[k] r') • (x ⊗ₜ[k] y) = (r • x) ⊗ₜ[k] (r' • y) := rfl

theorem pair_isScalarTower :
    IsScalarTower k (KLRAlgebra Q S₁ ⊗[k] KLRAlgebra Q S₂) (M ⊗[k] N) :=
  ⟨fun t a x => by
    change pairAct Q (t • a) x = t • pairAct Q a x
    rw [map_smul]; rfl⟩

/-- **`M ⊗ N` is graded.** -/
theorem isGradedPair_tensor (h₁ : IsGraded c Q S₁ G₁) (h₂ : IsGraded c Q S₂ G₂) :
    IsGradedPair c Q S₁ S₂ (tensorDeg G₁ G₂) where
  isInternal := isInternal_tensorDeg h₁.isInternal h₂.isInternal
  smul_mem {a a' b r r' x} hr hr' hx := by
    have h3 : tensorDeg G₁ G₂ b ≤
        (tensorDeg G₁ G₂ (a + a' + b)).comap (pairAct Q (r ⊗ₜ[k] r')) := by
      refine Submodule.span_le.2 ?_
      rintro _ ⟨i, j, x, y, rfl, hx, hy, rfl⟩
      have h4 := tmul_mem_tensorDeg (h₁.smul_mem hr hx) (h₂.smul_mem hr' hy)
      rw [show a + i + (a' + j) = a + a' + (i + j) by ring] at h4
      exact h4
    exact h3 hx

end Tensor

/-! ## The induced module -/

section Ind

variable {m n : ℕ} {S₁ : Finset (Fin m → I)} {S₂ : Finset (Fin n → I)}
variable (S : Finset (Fin (m + n) → I)) (h₁ : PermClosed S₁) (h₂ : PermClosed S₂)
variable {W : Type*} [AddCommGroup W] [Module k W]
variable [Module (KLRAlgebra Q S₁ ⊗[k] KLRAlgebra Q S₂) W]
variable [IsScalarTower k (KLRAlgebra Q S₁ ⊗[k] KLRAlgebra Q S₂) W]

/-- The elements of degree `d` of the induced module: `r ⊗ x` has degree `a + b`, for `r` of degree
`a` and `x` of degree `b`. -/
noncomputable def indDeg (G : ℤ → Submodule k W) (d : ℤ) : Submodule k (Ind Q S h₁ h₂ W) :=
  Submodule.span k {z | ∃ a b r x, a + b = d ∧ r ∈ KLRAlgebra.homog Q S c a ∧ x ∈ G b ∧
    z = indMk Q S h₁ h₂ r x}

variable {G : ℤ → Submodule k W}

omit [IsScalarTower k (KLRAlgebra Q S₁ ⊗[k] KLRAlgebra Q S₂) W] in
theorem indMk_mem_indDeg {a b : ℤ} {r : KLRAlgebra Q S} {x : W}
    (hr : r ∈ KLRAlgebra.homog Q S c a) (hx : x ∈ G b) :
    indMk Q S h₁ h₂ r x ∈ indDeg c Q S h₁ h₂ G (a + b) :=
  Submodule.subset_span ⟨a, b, r, x, rfl, hr, hx, rfl⟩

omit [IsScalarTower k (KLRAlgebra Q S₁ ⊗[k] KLRAlgebra Q S₂) W] in
theorem indMk_induction {P : Submodule k (Ind Q S h₁ h₂ W)} (hG : ⨆ d, G d = ⊤)
    (h : ∀ a b, ∀ r ∈ KLRAlgebra.homog Q S c a, ∀ x ∈ G b, indMk Q S h₁ h₂ r x ∈ P) : P = ⊤ := by
  have h3 : ∀ a, ∀ r ∈ KLRAlgebra.homog Q S c a, ∀ x : W, indMk Q S h₁ h₂ r x ∈ P :=
    fun a r hr x => by
      have h4 : ⨆ b, G b ≤ P.comap (indMkₗ Q S h₁ h₂ r) := iSup_le fun b x hx => h a b r hr x hx
      rw [hG] at h4
      exact h4 (Submodule.mem_top (x := x))
  refine eq_top_iff.2 fun z _ => ?_
  obtain ⟨t, rfl⟩ := Submodule.Quotient.mk_surjective _ z
  induction t with
  | zero => exact P.zero_mem
  | add a b ha hb => exact P.add_mem (ha trivial) (hb trivial)
  | tmul r x =>
    have h4 : ⨆ a, KLRAlgebra.homog Q S c a ≤ P.comap ((indMkₗ Q S h₁ h₂).flip x) :=
      iSup_le fun a r hr => h3 a r hr x
    rw [KLRAlgebra.iSup_homog] at h4
    exact h4 (Submodule.mem_top (x := r))

variable {c Q} (hc : ∀ i j, c i j = c j i) (hQ : IsHomog c Q)

/-- The degree map before the quotient. -/
noncomputable def indSplit₀ (hG : DirectSum.IsInternal G) :
    KLRAlgebra Q S ⊗[k] W →ₗ[k] (ℤ →₀ Ind Q S h₁ h₂ W) :=
  TensorProduct.lift ((convDeg (indMkₗ Q S h₁ h₂)).compl₁₂
    (degMap (S := S) hc hQ).toLinearMap (splitDeg hG))

omit [IsScalarTower k (KLRAlgebra Q S₁ ⊗[k] KLRAlgebra Q S₂) W] in
theorem indSplit₀_tmul (hG : DirectSum.IsInternal G) {a b : ℤ} {r : KLRAlgebra Q S} {x : W}
    (hr : r ∈ KLRAlgebra.homog Q S c a) (hx : x ∈ G b) :
    indSplit₀ S h₁ h₂ hc hQ hG (r ⊗ₜ x) = Finsupp.single (a + b) (indMk Q S h₁ h₂ r x) := by
  have h3 : (degMap (S := S) hc hQ).toLinearMap r = Finsupp.single a r := degMap_homog hc hQ _ hr
  rw [indSplit₀, TensorProduct.lift.tmul, LinearMap.compl₁₂_apply, splitDeg_of_mem hG hx]
  refine (congrArg (fun z => convDeg (indMkₗ Q S h₁ h₂) z (Finsupp.single b x)) h3).trans ?_
  exact convDeg_single _ _ _ _ _

/-- The relations of the induced module are homogeneous. -/
theorem indSplit₀_gen (hG : IsGradedPair c Q S₁ S₂ G) (r : KLRAlgebra Q S)
    (a : KLRAlgebra Q S₁ ⊗[k] KLRAlgebra Q S₂) (x : W) :
    indSplit₀ S h₁ h₂ hc hQ hG.isInternal ((r * pairVal Q S h₁ h₂ a) ⊗ₜ x) =
      indSplit₀ S h₁ h₂ hc hQ hG.isInternal (r ⊗ₜ (a • x)) := by
  set δ := indSplit₀ S h₁ h₂ hc hQ hG.isInternal with hδ
  induction a with
  | zero =>
    have h0 : (0 : KLRAlgebra Q S₁ ⊗[k] KLRAlgebra Q S₂) • x = 0 :=
      zero_smul (KLRAlgebra Q S₁ ⊗[k] KLRAlgebra Q S₂) x
    rw [map_zero, mul_zero, zero_tmul]
    exact congrArg δ ((congrArg (r ⊗ₜ[k] ·) h0).trans (tmul_zero _ _)).symm
  | add a b ha hb =>
    have h0 : (a + b) • x = a • x + b • x := add_smul a b x
    rw [map_add, mul_add, add_tmul, map_add, ha, hb, ← map_add, ← tmul_add]
    exact congrArg δ (congrArg (r ⊗ₜ[k] ·) h0).symm
  | tmul u v =>
    -- both sides are linear in each variable, so homogeneous elements are enough
    let act : KLRAlgebra Q S₁ →ₗ[k] KLRAlgebra Q S₂ →ₗ[k] W →ₗ[k] W :=
      (TensorProduct.mk k _ _).compr₂ (Algebra.lsmul k k W).toLinearMap
    have key : ∀ a₁, ∀ u ∈ KLRAlgebra.homog Q S₁ c a₁, ∀ a₂, ∀ v ∈ KLRAlgebra.homog Q S₂ c a₂,
        ∀ a₃, ∀ r ∈ KLRAlgebra.homog Q S c a₃, ∀ b, ∀ x ∈ G b,
        δ ((r * pairVal Q S h₁ h₂ (u ⊗ₜ v)) ⊗ₜ x) = δ (r ⊗ₜ ((u ⊗ₜ[k] v) • x)) := by
      intro a₁ u hu a₂ v hv a₃ r hr b x hx
      rw [hδ, indSplit₀_tmul S h₁ h₂ hc hQ _ (mul_mem_homog c (KLRAlgebra.relations Q S) hr
        (pairVal_mem_homog c Q S h₁ h₂ hu hv)) hx,
        indSplit₀_tmul S h₁ h₂ hc hQ _ hr (hG.smul_mem hu hv hx), indMk_mul]
      congr 1; ring
    have key1 : ∀ a₁, ∀ u ∈ KLRAlgebra.homog Q S₁ c a₁, ∀ a₂, ∀ v ∈ KLRAlgebra.homog Q S₂ c a₂,
        ∀ a₃, ∀ r ∈ KLRAlgebra.homog Q S c a₃, ∀ x,
        δ ((r * pairVal Q S h₁ h₂ (u ⊗ₜ v)) ⊗ₜ x) = δ (r ⊗ₜ ((u ⊗ₜ[k] v) • x)) :=
      fun a₁ u hu a₂ v hv a₃ r hr x => LinearMap.congr_fun (ext_homog
        hG.isInternal.submodule_iSup_eq_top (f := δ ∘ₗ TensorProduct.mk k _ W _)
        (g := δ ∘ₗ TensorProduct.mk k _ W r ∘ₗ act u v) (key a₁ u hu a₂ v hv a₃ r hr)) x
    have key2 : ∀ a₁, ∀ u ∈ KLRAlgebra.homog Q S₁ c a₁, ∀ a₂, ∀ v ∈ KLRAlgebra.homog Q S₂ c a₂,
        ∀ r x, δ ((r * pairVal Q S h₁ h₂ (u ⊗ₜ v)) ⊗ₜ x) = δ (r ⊗ₜ ((u ⊗ₜ[k] v) • x)) :=
      fun a₁ u hu a₂ v hv r x => LinearMap.congr_fun (ext_homog (KLRAlgebra.iSup_homog Q S c)
        (f := δ ∘ₗ (TensorProduct.mk k _ W).flip x ∘ₗ LinearMap.mulRight k _)
        (g := δ ∘ₗ (TensorProduct.mk k _ W).flip _)
        fun a₃ r hr => key1 a₁ u hu a₂ v hv a₃ r hr x) r
    have key3 : ∀ a₁, ∀ u ∈ KLRAlgebra.homog Q S₁ c a₁, ∀ v r x,
        δ ((r * pairVal Q S h₁ h₂ (u ⊗ₜ v)) ⊗ₜ x) = δ (r ⊗ₜ ((u ⊗ₜ[k] v) • x)) :=
      fun a₁ u hu v r x => LinearMap.congr_fun (ext_homog (KLRAlgebra.iSup_homog Q S₂ c)
        (f := δ ∘ₗ (TensorProduct.mk k _ W).flip x ∘ₗ LinearMap.mulLeft k r ∘ₗ
          pairVal Q S h₁ h₂ ∘ₗ TensorProduct.mk k _ _ u)
        (g := δ ∘ₗ TensorProduct.mk k _ W r ∘ₗ (act u).flip x)
        fun a₂ v hv => key2 a₁ u hu a₂ v hv r x) v
    exact LinearMap.congr_fun (ext_homog (KLRAlgebra.iSup_homog Q S₁ c)
      (f := δ ∘ₗ (TensorProduct.mk k _ W).flip x ∘ₗ LinearMap.mulLeft k r ∘ₗ
        pairVal Q S h₁ h₂ ∘ₗ (TensorProduct.mk k _ _).flip v)
      (g := δ ∘ₗ TensorProduct.mk k _ W r ∘ₗ LinearMap.applyₗ x ∘ₗ act.flip v)
      fun a₁ u hu => key3 a₁ u hu v r x) u

theorem indSplit₀_rel (hG : IsGradedPair c Q S₁ S₂ G) {x : KLRAlgebra Q S ⊗[k] W}
    (hx : x ∈ indRel Q S h₁ h₂ W) : indSplit₀ S h₁ h₂ hc hQ hG.isInternal x = 0 := by
  have key : ∀ s : KLRAlgebra Q S, indSplit₀ S h₁ h₂ hc hQ hG.isInternal (s • x) = 0 := by
    induction hx using Submodule.span_induction with
    | mem x hx =>
      obtain ⟨r, a, w, rfl⟩ := hx
      intro s
      rw [smul_sub, TensorProduct.smul_tmul', TensorProduct.smul_tmul', smul_eq_mul, smul_eq_mul,
        ← mul_assoc, map_sub, indSplit₀_gen S h₁ h₂ hc hQ hG, sub_self]
    | zero => intro s; rw [smul_zero, map_zero]
    | add a b _ _ ha hb => intro s; rw [smul_add, map_add, ha, hb, add_zero]
    | smul t a _ ha => intro s; rw [smul_smul]; exact ha _
  simpa using key 1

include hc hQ in
/-- **The induced module of a graded module is graded.** -/
theorem isGraded_ind (hG : IsGradedPair c Q S₁ S₂ G) :
    IsGraded c Q S (indDeg c Q S h₁ h₂ G) where
  isInternal := by
    refine isInternal_of_degMap (((indRel Q S h₁ h₂ W).restrictScalars k).liftQ
      (indSplit₀ S h₁ h₂ hc hQ hG.isInternal) fun _ hx => indSplit₀_rel S h₁ h₂ hc hQ hG hx) ?_ ?_
    · intro d z hz
      have h3 : indDeg c Q S h₁ h₂ G d ≤ LinearMap.eqLocus
          (((indRel Q S h₁ h₂ W).restrictScalars k).liftQ (indSplit₀ S h₁ h₂ hc hQ hG.isInternal)
            fun _ hx => indSplit₀_rel S h₁ h₂ hc hQ hG hx) (Finsupp.lsingle d) := by
        refine Submodule.span_le.2 ?_
        rintro _ ⟨a, b, r, x, rfl, hr, hx, rfl⟩
        exact indSplit₀_tmul S h₁ h₂ hc hQ hG.isInternal hr hx
      exact h3 hz
    · exact indMk_induction c Q S h₁ h₂ hG.isInternal.submodule_iSup_eq_top fun a b r hr x hx =>
        le_iSup (indDeg c Q S h₁ h₂ G) (a + b) (indMk_mem_indDeg c Q S h₁ h₂ hr hx)
  smul_mem {a b r z} hr hz := by
    have h3 : indDeg c Q S h₁ h₂ G b ≤ (indDeg c Q S h₁ h₂ G (a + b)).comap
        (Algebra.lsmul k k (Ind Q S h₁ h₂ W) r) := by
      refine Submodule.span_le.2 ?_
      rintro _ ⟨i, j, s, x, rfl, hs, hx, rfl⟩
      have h4 := indMk_mem_indDeg c Q S h₁ h₂
        (mul_mem_homog c (KLRAlgebra.relations Q S) hr hs) hx
      rw [add_assoc] at h4
      exact h4
    exact h3 hz

end Ind

end MathlibExt.KLR
