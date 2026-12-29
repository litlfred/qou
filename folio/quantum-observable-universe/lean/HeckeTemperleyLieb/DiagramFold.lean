import HeckeTemperleyLieb.GenericHeckeBasis

/-!
# The fold of a Coxeter diagram on the generic Hecke algebra

Let `(W, S)` be a Coxeter system with index set `B`, and let `f` be a permutation of `B` that
preserves the Coxeter matrix `M` and the parameters `a`, `b` (`IsDiagramSymmetry`). Then `f`
extends to an automorphism `foldW` of the group `W` and to an automorphism `fold` of the generic
Hecke algebra, `T_i ↦ T_{f i}`. This is the setting of Lusztig, Hecke algebras with unequal
parameters, Sec. 16.

## What is proved, over every commutative ring

* `fold_fold`: the fold is an involution if `f` is.
* `fold_altProd`: if `f` exchanges `i` and `f i`, the alternating product of `T_i` and `T_{f i}`
  with `M i (f i)` factors is fixed. It is the braid relation. For `M i (f i) = 1, 2, 3` this is
  `T_i`, `T_i T_{f i}` and `T_i T_{f i} T_i`: the longest element of the orbit `{i, f i}`.
* `length_foldW`, `fold_Tw`: the fold of `W` preserves the length, and `T_w ↦ T_{f(w)}`. So the
  fold permutes the basis `T_w`.
* `fold_eq_self_iff`: an element is fixed exactly when its coordinates are constant on the orbits
  of `foldW` on `W`.
* `fold_gen_eq_self_iff`: over a nonzero ring `T_i` is fixed exactly when `f i = i`.

The last two need parameters that agree on conjugate simple reflections, since they use the
basis `T_w`.

-- Ref: [lusztig2003] Sec. 16.2
-/

set_option autoImplicit false

namespace QOU.IwahoriHecke.Generic

open QOU.MathlibExt.IwahoriHecke (altProd altProd_zero altProd_succ map_altProd)
open QOU.IwahoriHecke.BraidWord QOU.IwahoriHecke.TwMatsumoto

variable {B W : Type*} [Group W] {M : CoxeterMatrix B} (cs : CoxeterSystem M W)
variable {R : Type*} [CommRing R] {a b : B → R} {f : Equiv.Perm B}

/-- A permutation of the simple reflections that preserves the Coxeter matrix and the
parameters. -/
structure IsDiagramSymmetry (M : CoxeterMatrix B) (a b : B → R) (f : Equiv.Perm B) : Prop where
  /-- The Coxeter matrix is preserved. -/
  matrix : ∀ i j, M (f i) (f j) = M i j
  /-- The first parameters are preserved. -/
  left : ∀ i, a (f i) = a i
  /-- The second parameters are preserved. -/
  right : ∀ i, b (f i) = b i

namespace IsDiagramSymmetry

omit [CommRing R] in
/-- The inverse permutation is a symmetry. -/
theorem symm (hf : IsDiagramSymmetry M a b f) : IsDiagramSymmetry M a b f.symm where
  matrix i j := by simpa using (hf.matrix (f.symm i) (f.symm j)).symm
  left i := by simpa using (hf.left (f.symm i)).symm
  right i := by simpa using (hf.right (f.symm i)).symm

/-- The permuted generators satisfy the relations. -/
theorem isHeckeFamily (hf : IsDiagramSymmetry M a b f) :
    IsHeckeFamily R a b (fun i j => M i j) (fun i => gen a b M (f i)) where
  quadratic i := by rw [T_mul_T, hf.left, hf.right]
  braid i j := by
    have h := T_braid R a b (fun i j => M i j) (f i) (f j)
    simpa only [hf.matrix] using h

end IsDiagramSymmetry

/-! ## The fold of the Hecke algebra -/

/-- **The fold** as an algebra map, `T_i ↦ T_{f i}`. -/
noncomputable def foldHom (hf : IsDiagramSymmetry M a b f) : H a b M →ₐ[R] H a b M :=
  lift R hf.isHeckeFamily

/-- The fold on a generator. -/
@[simp] theorem foldHom_gen (hf : IsDiagramSymmetry M a b f) (i : B) :
    foldHom hf (gen a b M i) = gen a b M (f i) :=
  lift_T R hf.isHeckeFamily i

/-- **The fold** as an automorphism. -/
noncomputable def fold (hf : IsDiagramSymmetry M a b f) : H a b M ≃ₐ[R] H a b M :=
  AlgEquiv.ofAlgHom (foldHom hf) (foldHom hf.symm)
    (hom_ext R fun i => by
      show foldHom hf (foldHom hf.symm (gen a b M i)) = gen a b M i
      simp)
    (hom_ext R fun i => by
      show foldHom hf.symm (foldHom hf (gen a b M i)) = gen a b M i
      simp)

/-- The fold on a generator. -/
@[simp] theorem fold_gen (hf : IsDiagramSymmetry M a b f) (i : B) :
    fold hf (gen a b M i) = gen a b M (f i) :=
  foldHom_gen hf i

/-- **The fold is an involution** if the permutation is. -/
theorem fold_fold (hf : IsDiagramSymmetry M a b f) (h2 : ∀ i, f (f i) = i) (x : H a b M) :
    fold hf (fold hf x) = x := by
  have h : (foldHom hf).comp (foldHom hf) = AlgHom.id R (H a b M) :=
    hom_ext R fun i => by
      show foldHom hf (foldHom hf (gen a b M i)) = gen a b M i
      rw [foldHom_gen, foldHom_gen, h2]
  exact congrArg (fun φ : H a b M →ₐ[R] H a b M => φ x) h

/-- **The longest element of an orbit is fixed.** If `f` exchanges `i` and `f i`, the alternating
product of `T_i` and `T_{f i}` with `M i (f i)` factors is fixed by the fold. -/
theorem fold_altProd (hf : IsDiagramSymmetry M a b f) {i : B} (h2 : f (f i) = i) :
    fold hf (altProd (gen a b M i) (gen a b M (f i)) (M i (f i)))
      = altProd (gen a b M i) (gen a b M (f i)) (M i (f i)) := by
  rw [map_altProd, fold_gen, fold_gen, h2]
  have h := T_braid R a b (fun i j => M i j) i (f i)
  rw [M.symmetric (f i) i] at h
  exact h.symm

/-! ## The fold of the group -/

/-- The fold of the group, `s_i ↦ s_{f i}`. -/
noncomputable def foldW (hf : ∀ i j, M (f i) (f j) = M i j) : W →* W :=
  cs.lift ⟨fun i => cs.simple (f i), fun i j => by
    rw [← hf i j]; exact cs.simple_mul_simple_pow (f i) (f j)⟩

variable {cs}

/-- The fold of a simple reflection. -/
@[simp] theorem foldW_simple (hf : ∀ i j, M (f i) (f j) = M i j) (i : B) :
    foldW cs hf (cs.simple i) = cs.simple (f i) :=
  cs.lift_apply_simple _ i

/-- The fold of the product of a word is the product of the permuted word. -/
theorem foldW_wordProd (hf : ∀ i j, M (f i) (f j) = M i j) (l : List B) :
    foldW cs hf (cs.wordProd l) = cs.wordProd (l.map f) := by
  induction l with
  | nil => simp
  | cons i l ih => rw [cs.wordProd_cons, map_mul, ih, foldW_simple, List.map_cons,
      cs.wordProd_cons]

/-- The fold does not increase the length. -/
theorem length_foldW_le (hf : ∀ i j, M (f i) (f j) = M i j) (x : W) :
    cs.length (foldW cs hf x) ≤ cs.length x := by
  obtain ⟨l, hl, rfl⟩ := cs.exists_isReduced x
  have hl' : cs.length (cs.wordProd l) = l.length := hl
  rw [foldW_wordProd]
  simpa [hl'] using cs.length_wordProd_le (l.map f)

/-- The folds of `f` and of its inverse are inverse to each other. -/
theorem foldW_symm_foldW (hf : ∀ i j, M (f i) (f j) = M i j)
    (hf' : ∀ i j, M (f.symm i) (f.symm j) = M i j) (x : W) :
    foldW cs hf' (foldW cs hf x) = x := by
  obtain ⟨l, rfl⟩ := cs.wordProd_surjective x
  simp [foldW_wordProd]

/-- **The fold preserves the length.** -/
theorem length_foldW (hf : ∀ i j, M (f i) (f j) = M i j) (x : W) :
    cs.length (foldW cs hf x) = cs.length x := by
  have hf' : ∀ i j, M (f.symm i) (f.symm j) = M i j := fun i j => by
    simpa using (hf (f.symm i) (f.symm j)).symm
  refine le_antisymm (length_foldW_le hf x) ?_
  have h := length_foldW_le (cs := cs) hf' (foldW cs hf x)
  rwa [foldW_symm_foldW hf hf'] at h

/-- The fold of the group is injective. -/
theorem foldW_injective (hf : ∀ i j, M (f i) (f j) = M i j) :
    Function.Injective (foldW cs hf) := by
  have hf' : ∀ i j, M (f.symm i) (f.symm j) = M i j := fun i j => by
    simpa using (hf (f.symm i) (f.symm j)).symm
  exact Function.LeftInverse.injective (foldW_symm_foldW hf hf')

/-! ## The fold on the basis -/

/-- **The fold permutes the elements `T_w`**: `T_w ↦ T_{f(w)}`. -/
theorem fold_Tw (hf : IsDiagramSymmetry M a b f) (x : W) :
    fold hf (Tw cs a b x) = Tw cs a b (foldW cs hf.matrix x) := by
  obtain ⟨l, hr, rfl⟩ := cs.exists_isReduced x
  have hr' : cs.IsReduced (l.map f) := by
    rw [CoxeterSystem.IsReduced, ← foldW_wordProd hf.matrix, length_foldW, List.length_map]
    exact hr
  rw [foldW_wordProd, Tw_wordProd cs a b hr, Tw_wordProd cs a b hr', map_list_prod, List.map_map,
    List.map_map]
  congr 2
  funext i
  exact fold_gen hf i

/-- The coordinates of the fold of an element. -/
theorem repr_fold (hf : IsDiagramSymmetry M a b f) (hab : ConjInvariant cs a b) (y : H a b M)
    (x : W) : (basisTw hab).repr (fold hf y) (foldW cs hf.matrix x) = (basisTw hab).repr y x := by
  have h : (basisTw hab).repr (fold hf y)
      = Finsupp.mapDomain (foldW cs hf.matrix) ((basisTw hab).repr y) := by
    have hlin : (basisTw hab).repr.toLinearMap ∘ₗ (fold hf).toLinearMap
        = Finsupp.lmapDomain R R (foldW cs hf.matrix) ∘ₗ (basisTw hab).repr.toLinearMap :=
      (basisTw hab).ext fun w => by
        show (basisTw hab).repr (fold hf (basisTw hab w))
          = Finsupp.mapDomain (foldW cs hf.matrix) ((basisTw hab).repr (basisTw hab w))
        rw [Module.Basis.repr_self, Finsupp.mapDomain_single, basisTw_apply, fold_Tw,
          ← basisTw_apply hab, Module.Basis.repr_self]
    exact LinearMap.congr_fun hlin y
  rw [h]; exact Finsupp.mapDomain_apply_of_injective (foldW_injective hf.matrix) _ _

/-- **The fixed elements.** An element is fixed by the fold exactly when its coordinates in the
basis `T_w` are constant on the orbits of the fold on `W`. -/
theorem fold_eq_self_iff (hf : IsDiagramSymmetry M a b f) (hab : ConjInvariant cs a b)
    (y : H a b M) : fold hf y = y ↔
      ∀ x, (basisTw hab).repr y (foldW cs hf.matrix x) = (basisTw hab).repr y x := by
  refine ⟨fun h x => ?_, fun h => ?_⟩
  · conv_lhs => rw [← h]
    exact repr_fold hf hab y x
  · apply (basisTw hab).repr.injective
    ext x
    have hsurj : foldW cs hf.matrix (foldW cs hf.symm.matrix x) = x :=
      foldW_symm_foldW (f := f.symm) hf.symm.matrix hf.matrix x
    rw [← hsurj, repr_fold, h]

/-- **A generator is fixed exactly when its index is**, over a nonzero ring. -/
theorem fold_gen_eq_self_iff [Nontrivial R] (hf : IsDiagramSymmetry M a b f)
    (hab : ConjInvariant cs a b) (i : B) : fold hf (gen a b M i) = gen a b M i ↔ f i = i := by
  rw [fold_gen]
  exact (gen_injective hab).eq_iff

end QOU.IwahoriHecke.Generic
