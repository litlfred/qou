import Mathlib.LinearAlgebra.TensorProduct.Prod
import MathlibExt.PrimitiveDecomposable
import MathlibExt.StableBlochMap

/-!
# Tensor products of automorphisms, on homology

Let `R` be a commutative ring. For free modules `E` and `F` of finite rank the tensor product of automorphisms
is a homomorphism `GL(E) × GL(F) → GL(E ⊗ F)`. The classes are taken in `H_n(GL(R); k)` modulo the additivity
relations.

* `TensorGL.toStable`: the homomorphism `GL(E) → GL(R)` for an isomorphism `E ≃ R^N`. On homology it depends
  only on `N` (`TensorGL.toStable_indep`).
* `TensorGL.freeClass_prodGL`: the class of a block sum is the sum of the classes of the two blocks.
* `TensorGL.tensorClass`: the class of the tensor product, a bilinear map on `H_p(GL(E)) × H_q(GL(F))`.
* `TensorGL.tensorClass_prod_left`, `TensorGL.tensorClass_prod_right`: it is additive for block sums in each
  variable, because the tensor product distributes over direct sums.

Reference: J.-L. Loday (1976), *K-théorie algébrique et représentations de groupes*, Ann. Sci. ÉNS 9, 309-377.
-/

open TensorProduct groupHomology KTheory StableBloch

universe u

namespace TensorGL

local notation "GL" => LinearMap.GeneralLinearGroup

noncomputable section

variable {R : Type u} [CommRing R] {E E₁ E₂ F F₁ F₂ : Type u} [AddCommGroup E] [Module R E] [AddCommGroup E₁] [Module R E₁]
  [AddCommGroup E₂] [Module R E₂] [AddCommGroup F] [Module R F] [AddCommGroup F₁] [Module R F₁]
  [AddCommGroup F₂] [Module R F₂] {N N' a b : ℕ}

/-- The automorphisms of a free module of rank `N` in `GL(R)`. -/
def toStable (s : E ≃ₗ[R] (Fin N → R)) : GL R E →* stableGL R :=
  (inStable R N).comp ((levelGLEquiv R N).symm.toMonoidHom.comp
    (LinearMap.GeneralLinearGroup.congrLinearEquiv s).toMonoidHom)

theorem congr_conj (s s' : E ≃ₗ[R] F) (g : GL R E) : LinearMap.GeneralLinearGroup.congrLinearEquiv s' g =
    LinearMap.GeneralLinearGroup.ofLinearEquiv (s.symm.trans s') * LinearMap.GeneralLinearGroup.congrLinearEquiv s g *
      (LinearMap.GeneralLinearGroup.ofLinearEquiv (s.symm.trans s'))⁻¹ := by
  rw [eq_mul_inv_iff_mul_eq]
  refine Units.ext (LinearMap.ext fun x => ?_)
  obtain ⟨x, rfl⟩ := s.surjective x
  change s' (g.val (s'.symm (s' (s.symm (s x))))) = s' (s.symm (s (g.val (s.symm (s x)))))
  rw [s'.symm_apply_apply, s.symm_apply_apply, s.symm_apply_apply]

variable (k : Type u) [CommRing k] {n p q : ℕ}

/-- **On homology the map to `GL(R)` does not depend on the basis.** -/
theorem toStable_indep (h : N = N') (s : E ≃ₗ[R] (Fin N → R)) (s' : E ≃ₗ[R] (Fin N' → R)) :
    homologyMap k (toStable s) n = homologyMap k (toStable s') n := by
  subst h
  refine homologyMap_eq_of_conj k _ _ (fun _ _ => ⟨inStable R N ((levelGLEquiv R N).symm
    (LinearMap.GeneralLinearGroup.ofLinearEquiv (s'.symm.trans s))), fun g _ => ?_⟩) n
  rw [← map_inv, ← map_inv]
  refine (congrArg (fun x => inStable R N ((levelGLEquiv R N).symm x)) (congr_conj s' s g)).trans ?_
  rw [map_mul, map_mul, map_mul, map_mul]
  rfl

variable (R n) in
/-- The homology of `GL(R)` modulo the additivity relations. -/
abbrev Indec : Type u := groupHomology (Rep.trivial k (stableGL R) k) n ⧸ (stableBlocks R).additivity k n

/-- The class of an automorphism group of a free module. -/
def freeClass (n : ℕ) (s : E ≃ₗ[R] (Fin N → R)) : groupHomology (Rep.trivial k (GL R E) k) n →ₗ[k] Indec R k n :=
  ((stableBlocks R).additivity k n).mkQ ∘ₗ homologyMap k (toStable s) n

theorem freeClass_indep (h : N = N') (s : E ≃ₗ[R] (Fin N → R)) (s' : E ≃ₗ[R] (Fin N' → R)) :
    freeClass k n s = freeClass k n s' := by
  rw [freeClass, freeClass, toStable_indep k h s s']

theorem freeClass_congr (φ : E ≃ₗ[R] F) (s : F ≃ₗ[R] (Fin N → R)) (x) :
    freeClass k n s (homologyMap k (LinearMap.GeneralLinearGroup.congrLinearEquiv φ).toMonoidHom n x) =
      freeClass k n (φ.trans s) x := by
  rw [freeClass, freeClass, LinearMap.comp_apply, LinearMap.comp_apply, ← homologyMap_comp]
  rfl

/-- The class of a block sum in the quotient. -/
theorem mkQ_mul (z) : ((stableBlocks R).additivity k n).mkQ (homologyMap k (stableBlocks R).mul n z) =
    ((stableBlocks R).additivity k n).mkQ (homologyMap k (MonoidHom.fst _ _) n z) +
      ((stableBlocks R).additivity k n).mkQ (homologyMap k (MonoidHom.snd _ _) n z) := by
  rw [← map_add]
  refine (Submodule.Quotient.eq _).2 ⟨z, ?_⟩
  rw [BlockGroup.additivityDefect, LinearMap.sub_apply, LinearMap.sub_apply, sub_sub]

/-- **The class of a block sum** is the sum of the classes of the blocks. -/
theorem freeClass_prodGL (h : N = a + b) (s : (E₁ × E₂) ≃ₗ[R] (Fin N → R)) (s₁ : E₁ ≃ₗ[R] (Fin a → R))
    (s₂ : E₂ ≃ₗ[R] (Fin b → R)) (z) : freeClass k n s (homologyMap k (prodGL R E₁ E₂) n z) =
      freeClass k n s₁ (homologyMap k (MonoidHom.fst _ _) n z) +
        freeClass k n s₂ (homologyMap k (MonoidHom.snd _ _) n z) := by
  let j (E : Type u) [AddCommGroup E] [Module R E] (a : ℕ) (s : E ≃ₗ[R] (Fin a → R)) : GL R E →* levelGL R a :=
    (levelGLEquiv R a).symm.toMonoidHom.comp (LinearMap.GeneralLinearGroup.congrLinearEquiv s).toMonoidHom
  have e : (toStable ((s₁.prodCongr s₂).trans (LineGenerators.split R rfl))).comp (prodGL R E₁ E₂) =
      (inStable R (a + b)).comp ((levelSum R a b).comp ((j E₁ a s₁).prodMap (j E₂ b s₂))) := by
    refine MonoidHom.ext fun x => congrArg (fun y => inStable R (a + b) ((levelGLEquiv R (a + b)).symm y)) ?_
    refine Eq.trans ?_ (congrArg (diagSum R a b) (Prod.ext
      ((levelGLEquiv R a).apply_symm_apply (LinearMap.GeneralLinearGroup.congrLinearEquiv s₁ x.1))
      ((levelGLEquiv R b).apply_symm_apply (LinearMap.GeneralLinearGroup.congrLinearEquiv s₂ x.2)) :
      _ = (LinearMap.GeneralLinearGroup.congrLinearEquiv s₁ x.1,
        LinearMap.GeneralLinearGroup.congrLinearEquiv s₂ x.2))).symm
    exact Units.ext rfl
  rw [freeClass_indep k h s ((s₁.prodCongr s₂).trans (LineGenerators.split R rfl)), freeClass, freeClass, freeClass,
    LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.comp_apply, ← homologyMap_comp, e, homologyMap_comp,
    homologyMap_comp, ← mul_inStable, mkQ_mul, ← homologyMap_comp, ← homologyMap_comp, ← homologyMap_comp,
    ← homologyMap_comp, ← homologyMap_comp, ← homologyMap_comp]
  rfl

variable (R E F) in
/-- **The tensor product of two automorphisms.** -/
def tensorGL : GL R E × GL R F →* GL R (E ⊗[R] F) where
  toFun x := LinearMap.GeneralLinearGroup.ofLinearEquiv (TensorProduct.congr
    (LinearMap.GeneralLinearGroup.toLinearEquiv x.1) (LinearMap.GeneralLinearGroup.toLinearEquiv x.2))
  map_one' := Units.ext (TensorProduct.ext' fun _ _ => rfl)
  map_mul' _ _ := Units.ext (TensorProduct.ext' fun _ _ => rfl)

theorem tensorGL_tmul (x : GL R E × GL R F) (v : E) (w : F) :
    (tensorGL R E F x).val (v ⊗ₜ w) = x.1.val v ⊗ₜ x.2.val w := rfl

/-- **The class of the tensor product**, for a basis of `E ⊗ F`. -/
def tensorClass (h : p + q = n) (s : (E ⊗[R] F) ≃ₗ[R] (Fin N → R)) : groupHomology (Rep.trivial k (GL R E) k) p →ₗ[k]
    groupHomology (Rep.trivial k (GL R F) k) q →ₗ[k] Indec R k n :=
  (AlgebraTensorModule.mk k k _ _).compr₂ (freeClass k n s ∘ₗ homologyMap k (tensorGL R E F) n ∘ₗ cross k h)

variable (h : p + q = n)

theorem tensorClass_apply (s : (E ⊗[R] F) ≃ₗ[R] (Fin N → R)) (x) (y) :
    tensorClass k h s x y = freeClass k n s (homologyMap k (tensorGL R E F) n (cross k h (x ⊗ₜ y))) := rfl

theorem tensorClass_indep (hN : N = N') (s : (E ⊗[R] F) ≃ₗ[R] (Fin N → R)) (s' : (E ⊗[R] F) ≃ₗ[R] (Fin N' → R)) :
    tensorClass k h s = tensorClass k h s' := by
  rw [tensorClass, tensorClass, freeClass_indep k hN s s']

/-- The class of the tensor product, after a change of the two modules. -/
theorem tensorClass_congr (φ : E₁ ≃ₗ[R] E) (ψ : F₁ ≃ₗ[R] F) (s : (E ⊗[R] F) ≃ₗ[R] (Fin N → R)) (x) (y) :
    tensorClass k h s (homologyMap k (LinearMap.GeneralLinearGroup.congrLinearEquiv φ).toMonoidHom p x)
      (homologyMap k (LinearMap.GeneralLinearGroup.congrLinearEquiv ψ).toMonoidHom q y) =
      tensorClass k h ((TensorProduct.congr φ ψ).trans s) x y := by
  have e : (tensorGL R E F).comp ((LinearMap.GeneralLinearGroup.congrLinearEquiv φ).toMonoidHom.prodMap
      (LinearMap.GeneralLinearGroup.congrLinearEquiv ψ).toMonoidHom) =
      (LinearMap.GeneralLinearGroup.congrLinearEquiv (TensorProduct.congr φ ψ)).toMonoidHom.comp (tensorGL R E₁ F₁) :=
    MonoidHom.ext fun x => Units.ext (TensorProduct.ext' fun v w => rfl)
  rw [tensorClass_apply, tensorClass_apply, ← homologyMap_cross, ← homologyMap_comp, e, homologyMap_comp, freeClass_congr]

/-- **The tensor product is additive for block sums in the first variable.** -/
theorem tensorClass_prod_left (hN : N = a + b) (s : ((E₁ × E₂) ⊗[R] F) ≃ₗ[R] (Fin N → R))
    (s₁ : (E₁ ⊗[R] F) ≃ₗ[R] (Fin a → R)) (s₂ : (E₂ ⊗[R] F) ≃ₗ[R] (Fin b → R)) (z) (y) :
    tensorClass k h s (homologyMap k (prodGL R E₁ E₂) p z) y =
      tensorClass k h s₁ (homologyMap k (MonoidHom.fst _ _) p z) y +
        tensorClass k h s₂ (homologyMap k (MonoidHom.snd _ _) p z) y := by
  let δ : ((E₁ × E₂) ⊗[R] F) ≃ₗ[R] (E₁ ⊗[R] F) × (E₂ ⊗[R] F) := TensorProduct.prodLeft R R E₁ E₂ F
  let J : (GL R E₁ × GL R E₂) × GL R F →* GL R (E₁ ⊗[R] F) × GL R (E₂ ⊗[R] F) :=
    ((tensorGL R E₁ F).comp ((MonoidHom.fst _ _).prodMap (MonoidHom.id _))).prod
      ((tensorGL R E₂ F).comp ((MonoidHom.snd _ _).prodMap (MonoidHom.id _)))
  have e : (tensorGL R (E₁ × E₂) F).comp ((prodGL R E₁ E₂).prodMap (MonoidHom.id _)) =
      (LinearMap.GeneralLinearGroup.congrLinearEquiv δ.symm).toMonoidHom.comp ((prodGL _ _ _).comp J) :=
    MonoidHom.ext fun x => Units.ext (TensorProduct.ext' fun v w => (δ.symm_apply_apply _).symm)
  have hc {E' : Type u} [AddCommGroup E'] [Module R E'] (f : GL R E₁ × GL R E₂ →* GL R E') :
      homologyMap k (f.prodMap (MonoidHom.id (GL R F))) n (cross k h (z ⊗ₜ y)) =
        cross k h (homologyMap k f p z ⊗ₜ y) := by rw [homologyMap_cross, homologyMap_id']
  rw [tensorClass_apply, tensorClass_apply, tensorClass_apply, ← hc, ← hc, ← hc, ← homologyMap_comp, e, homologyMap_comp,
    freeClass_congr, homologyMap_comp, freeClass_prodGL k hN _ s₁ s₂, ← homologyMap_comp, ← homologyMap_comp,
    ← homologyMap_comp, ← homologyMap_comp]
  rfl

/-- **The tensor product is additive for block sums in the second variable.** -/
theorem tensorClass_prod_right (hN : N = a + b) (s : (E ⊗[R] (F₁ × F₂)) ≃ₗ[R] (Fin N → R))
    (s₁ : (E ⊗[R] F₁) ≃ₗ[R] (Fin a → R)) (s₂ : (E ⊗[R] F₂) ≃ₗ[R] (Fin b → R)) (x) (z) :
    tensorClass k h s x (homologyMap k (prodGL R F₁ F₂) q z) =
      tensorClass k h s₁ x (homologyMap k (MonoidHom.fst _ _) q z) +
        tensorClass k h s₂ x (homologyMap k (MonoidHom.snd _ _) q z) := by
  let δ : (E ⊗[R] (F₁ × F₂)) ≃ₗ[R] (E ⊗[R] F₁) × (E ⊗[R] F₂) := TensorProduct.prodRight R R E F₁ F₂
  let J : GL R E × (GL R F₁ × GL R F₂) →* GL R (E ⊗[R] F₁) × GL R (E ⊗[R] F₂) :=
    ((tensorGL R E F₁).comp ((MonoidHom.id _).prodMap (MonoidHom.fst _ _))).prod
      ((tensorGL R E F₂).comp ((MonoidHom.id _).prodMap (MonoidHom.snd _ _)))
  have e : (tensorGL R E (F₁ × F₂)).comp ((MonoidHom.id _).prodMap (prodGL R F₁ F₂)) =
      (LinearMap.GeneralLinearGroup.congrLinearEquiv δ.symm).toMonoidHom.comp ((prodGL _ _ _).comp J) :=
    MonoidHom.ext fun x => Units.ext (TensorProduct.ext' fun v w => (δ.symm_apply_apply _).symm)
  have hc {E' : Type u} [AddCommGroup E'] [Module R E'] (f : GL R F₁ × GL R F₂ →* GL R E') :
      homologyMap k ((MonoidHom.id (GL R E)).prodMap f) n (cross k h (x ⊗ₜ z)) =
        cross k h (x ⊗ₜ homologyMap k f q z) := by rw [homologyMap_cross, homologyMap_id']
  rw [tensorClass_apply, tensorClass_apply, tensorClass_apply, ← hc, ← hc, ← hc, ← homologyMap_comp, e, homologyMap_comp,
    freeClass_congr, homologyMap_comp, freeClass_prodGL k hN _ s₁ s₂, ← homologyMap_comp, ← homologyMap_comp,
    ← homologyMap_comp, ← homologyMap_comp]
  rfl

end

end TensorGL
