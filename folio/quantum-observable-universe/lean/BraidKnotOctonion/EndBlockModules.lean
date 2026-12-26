import Mathlib.Algebra.Algebra.Pi
import Mathlib.LinearAlgebra.Dual.Basis
import Mathlib.LinearAlgebra.TensorProduct.Basis
import Mathlib.LinearAlgebra.TensorProduct.Tower
import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
import Mathlib.RingTheory.SimpleModule.Basic

/-!
# The simple modules of a product of endomorphism algebras

Let `R` be a commutative ring, `A` an `R`-algebra and `Φ : A ≃ₐ[R] ∏ᵢ End_R(Wᵢ)` an isomorphism,
with finitely many free modules `Wᵢ ≠ 0` of finite rank. For an `R`-module `N` the algebra `A` acts on
`Wᵢ ⊗ N` through its block `i`: this is `Block Φ i N`.

* `Block Φ i N` is simple when `N` is (`isSimpleModule_block`);
* `Block Φ i N` and `Block Φ j N'` are isomorphic only if `i = j` and `N ≅ N'`
  (`block_eq_of_iso`, `iso_of_block_iso`);
* every simple `A`-module is some `Block Φ i N` with `N` simple (`exists_iso_block`).

So the simple `A`-modules are the pairs of a block and a simple `R`-module. If `R` is simple as a
module, that is if `R` is a field, they are the `Wᵢ` themselves (`exists_iso_self`). No basis is
chosen in the statements.
-/

open TensorProduct

namespace EndBlockModules

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A] {ι : Type*}
  {W : ι → Type*} [∀ i, AddCommGroup (W i)] [∀ i, Module R (W i)]

/-- The module `W i ⊗ N`, on which `A` acts through its block `i`. -/
def Block (_Φ : A ≃ₐ[R] ∀ i, Module.End R (W i)) (i : ι) (N : Type*) [AddCommGroup N] [Module R N] :
    Type _ := W i ⊗[R] N

/-- The module `W i` itself, on which `A` acts through its block `i`. -/
def Self (_Φ : A ≃ₐ[R] ∀ i, Module.End R (W i)) (i : ι) : Type _ := W i

variable (Φ : A ≃ₐ[R] ∀ i, Module.End R (W i)) {N N' : Type*} [AddCommGroup N] [Module R N]
  [AddCommGroup N'] [Module R N']

/-- The block `i` of an element of `A`. -/
def comp (i : ι) : A →+* Module.End R (W i) :=
  (Pi.evalRingHom (fun j => Module.End R (W j)) i).comp Φ.toRingHom

instance (i : ι) : AddCommGroup (Block Φ i N) := inferInstanceAs (AddCommGroup (W i ⊗[R] N))

instance (i : ι) : Module A (Block Φ i N) := Module.compHom (W i ⊗[R] N) (comp Φ i)

instance (i : ι) : AddCommGroup (Self Φ i) := inferInstanceAs (AddCommGroup (W i))

instance (i : ι) : Module A (Self Φ i) := Module.compHom (W i) (comp Φ i)

/-- The pure tensors of `Block Φ i N`. -/
def tm (i : ι) (w : W i) (n : N) : Block Φ i N := w ⊗ₜ[R] n

theorem smul_tm (i : ι) (a : A) (w : W i) (n : N) : a • tm Φ i w n = tm Φ i (Φ a i w) n := rfl

theorem smul_self (i : ι) (a : A) (w : Self Φ i) : a • w = (Φ a i (w : W i) : W i) := rfl

/-- `W i ⊗ R` is `W i`. -/
noncomputable def blockSelf (i : ι) : Block Φ i R ≃ₗ[A] Self Φ i :=
  { (TensorProduct.rid R (W i)).toAddEquiv with
    map_smul' := fun a x => by
      have h : ∀ x : W i ⊗[R] R, TensorProduct.rid R (W i) (Φ a i • x) =
          Φ a i (TensorProduct.rid R (W i) x) := fun x => by
        induction x using TensorProduct.induction_on with
        | zero => simp
        | tmul w r => simp [smul_tmul']
        | add x y hx hy => rw [smul_add, map_add, hx, hy, map_add, map_add]
      exact h x }

theorem block_ext {i : ι} {M : Type*} [AddCommMonoid M] {f g : Block Φ i N →+ M}
    (h : ∀ w n, f (tm Φ i w n) = g (tm Φ i w n)) : f = g :=
  DFunLike.ext _ _ fun x => by
    induction x using TensorProduct.induction_on with
    | zero => exact (map_zero f).trans (map_zero g).symm
    | tmul w n => exact h w n
    | add x y hx hy => exact (map_add f x y).trans ((congrArg₂ _ hx hy).trans (map_add g x y).symm)

/-- The operator `w ↦ μ w • v`. -/
def rankOne {V : Type*} [AddCommGroup V] [Module R V] (μ : Module.Dual R V) (v : V) :
    Module.End R V := μ.smulRight v

section basis

variable {κ : Type*} [DecidableEq κ] {i : ι} (b : Module.Basis κ R (W i))

/-- The coordinate `k` of an element of `W i ⊗ N` in a basis of `W i`. -/
noncomputable def cd (k : κ) : Block Φ i N →+ N :=
  (Finsupp.lapply k ∘ₗ (equivFinsuppOfBasisLeft (N := N) b).toLinearMap).toAddMonoidHom

theorem cd_tm (k : κ) (w : W i) (n : N) : cd Φ b k (tm Φ i w n) = b.repr w k • n :=
  equivFinsuppOfBasisLeft_apply_tmul_apply b w n k

theorem exists_cd_ne {x : Block Φ i N} (hx : x ≠ 0) : ∃ k, cd Φ b k x ≠ 0 := by
  by_contra h
  push_neg at h
  exact hx ((equivFinsuppOfBasisLeft (N := N) b).map_eq_zero_iff.1 (Finsupp.ext h))

variable [DecidableEq ι]

/-- The element of `A` that acts as `T` on the block `i` and as `0` on the other blocks. -/
noncomputable def el (i : ι) (T : Module.End R (W i)) : A := Φ.symm (Pi.single i T)

theorem apply_el (i : ι) (T : Module.End R (W i)) : Φ (el Φ i T) i = T := by
  rw [el, AlgEquiv.apply_symm_apply, Pi.single_eq_same]

theorem apply_el_ne {i j : ι} (h : i ≠ j) (T : Module.End R (W i)) : Φ (el Φ i T) j = 0 := by
  rw [el, AlgEquiv.apply_symm_apply, Pi.single_eq_of_ne h.symm]

theorem el_add (i : ι) (S T : Module.End R (W i)) : el Φ i (S + T) = el Φ i S + el Φ i T := by
  rw [el, Pi.single_add, map_add]; rfl

theorem el_smul (i : ι) (r : R) (T : Module.End R (W i)) : el Φ i (r • T) = r • el Φ i T := by
  rw [el, Pi.single_smul, map_smul]; rfl

theorem mul_el (a : A) (i : ι) (T : Module.End R (W i)) : a * el Φ i T = el Φ i (Φ a i * T) := by
  apply Φ.injective
  rw [map_mul, el, el, AlgEquiv.apply_symm_apply, AlgEquiv.apply_symm_apply]
  funext j
  by_cases h : j = i
  · subst h; simp
  · simp [h]

/-- The operator `w ↦ (coordinate k of w) • v` picks out one coordinate. -/
theorem el_smul_block (k : κ) (v : W i) (x : Block Φ i N) :
    el Φ i (rankOne (b.coord k) v) • x = tm Φ i v (cd Φ b k x) := by
  refine DFunLike.congr_fun (f := (DistribMulAction.toAddMonoidHom (Block Φ i N)
    (el Φ i (rankOne (b.coord k) v)))) (g := AddMonoidHom.comp
      (AddMonoidHom.mk' (fun n : N => tm Φ i v n) fun _ _ => tmul_add _ _ _) (cd Φ b k))
    (block_ext Φ fun w n => ?_) x
  change el Φ i _ • tm Φ i w n = tm Φ i v (cd Φ b k (tm Φ i w n))
  rw [smul_tm, apply_el, cd_tm]
  exact smul_tmul _ _ _

theorem el_smul_block_ne {j : ι} (h : i ≠ j) (T : Module.End R (W i)) (x : Block Φ j N) :
    el Φ i T • x = 0 := by
  have h0 : ∀ y : W j ⊗[R] N, Φ (el Φ i T) j • y = 0 := fun y => by
    rw [apply_el_ne Φ h, zero_smul]
  exact h0 x

end basis

/-- **The blocks are simple modules**: `W i ⊗ N` is simple when `N` is. -/
theorem isSimpleModule_block (i : ι) [Module.Free R (W i)] [Nontrivial (W i)] [IsSimpleModule R N] :
    IsSimpleModule A (Block Φ i N) := by
  have := Classical.decEq ι
  have := Classical.decEq (Module.Free.ChooseBasisIndex R (W i))
  let b := Module.Free.chooseBasis R (W i)
  haveI := IsSimpleModule.nontrivial R N
  have key : ∀ x : Block Φ i N, x ≠ 0 → ∀ (w : W i) (n : N), ∃ a : A, a • x = tm Φ i w n := by
    intro x hx w n
    obtain ⟨k, hk⟩ := exists_cd_ne Φ b hx
    obtain ⟨r, hr⟩ :=
      (isSimpleModule_iff_toSpanSingleton_surjective.1 ‹IsSimpleModule R N›).2 _ hk n
    refine ⟨el Φ i (rankOne (b.coord k) (r • w)), ?_⟩
    rw [el_smul_block, ← hr]
    exact smul_tmul _ _ _
  haveI : Nontrivial (Block Φ i N) := by
    haveI := Module.nontrivial R (W i)
    obtain ⟨k⟩ := b.index_nonempty
    obtain ⟨n, hn⟩ := exists_ne (0 : N)
    refine ⟨tm Φ i (b k) n, 0, fun h => hn ?_⟩
    have := congrArg (cd Φ b k) h
    rwa [cd_tm, b.repr_self, Finsupp.single_eq_same, one_smul, map_zero] at this
  refine { eq_bot_or_eq_top := fun P => or_iff_not_imp_left.2 fun hP => ?_ }
  obtain ⟨x, hxP, hx⟩ := P.ne_bot_iff.1 hP
  refine eq_top_iff.2 fun y _ => ?_
  induction y using TensorProduct.induction_on with
  | zero => exact P.zero_mem
  | tmul w n =>
    obtain ⟨a, ha⟩ := key x hx w n
    have := P.smul_mem a hxP
    rw [ha] at this
    exact this
  | add y z hy hz => exact P.add_mem (hy trivial) (hz trivial)

/-- Isomorphic blocks have the same index. -/
theorem block_eq_of_iso {i j : ι} [Module.Free R (W i)] [Nontrivial (W i)] [Nontrivial N]
    (e : Block Φ i N ≃ₗ[A] Block Φ j N') : i = j := by
  have := Classical.decEq ι
  have := Classical.decEq (Module.Free.ChooseBasisIndex R (W i))
  let b := Module.Free.chooseBasis R (W i)
  by_contra hij
  haveI := Module.nontrivial R (W i)
  obtain ⟨k⟩ := b.index_nonempty
  obtain ⟨n, hn⟩ := exists_ne (0 : N)
  have h := el_smul_block_ne Φ hij (rankOne (b.coord k) (b k)) (e (tm Φ i (b k) n))
  rw [← map_smul, e.map_eq_zero_iff, el_smul_block, cd_tm, b.repr_self, Finsupp.single_eq_same,
    one_smul] at h
  have := congrArg (cd Φ b k) h
  rw [cd_tm, b.repr_self, Finsupp.single_eq_same, one_smul, map_zero] at this
  exact hn this

section iso

variable {κ : Type*} [DecidableEq κ] {i : ι} (b : Module.Basis κ R (W i)) (k : κ)

theorem cd_tm_self (n : N) : cd Φ b k (tm Φ i (b k) n) = n := by
  rw [cd_tm, b.repr_self, Finsupp.single_eq_same, one_smul]

variable [DecidableEq ι]

theorem tm_smul (r : R) (n : N) :
    tm Φ i (b k) (r • n) = el Φ i (rankOne (b.coord k) (r • b k)) • tm Φ i (b k) n := by
  rw [el_smul_block, cd_tm_self]
  exact (smul_tmul r (b k) n).symm

theorem cd_smul (r : R) (x : Block Φ i N) :
    cd Φ b k (el Φ i (rankOne (b.coord k) (r • b k)) • x) = r • cd Φ b k x := by
  rw [el_smul_block, cd_tm, map_smul, b.repr_self, Finsupp.smul_single, Finsupp.single_eq_same,
    smul_eq_mul, mul_one]

theorem cd_symm_cd (e : Block Φ i N ≃ₗ[A] Block Φ i N') (n : N) :
    cd Φ b k (e.symm (tm Φ i (b k) (cd Φ b k (e (tm Φ i (b k) n))))) = n := by
  rw [← el_smul_block, map_smul, e.symm_apply_apply, el_smul_block, cd_tm_self, cd_tm_self]

end iso

/-- Isomorphic blocks with the same index come from isomorphic modules. -/
theorem iso_of_block_iso {i : ι} [Module.Free R (W i)] [Nontrivial (W i)]
    (e : Block Φ i N ≃ₗ[A] Block Φ i N') : Nonempty (N ≃ₗ[R] N') := by
  have := Classical.decEq ι
  have := Classical.decEq (Module.Free.ChooseBasisIndex R (W i))
  let b := Module.Free.chooseBasis R (W i)
  haveI := Module.nontrivial R (W i)
  obtain ⟨k⟩ := b.index_nonempty
  exact ⟨{  toFun := fun n => cd Φ b k (e (tm Φ i (b k) n))
            invFun := fun n => cd Φ b k (e.symm (tm Φ i (b k) n))
            map_add' := fun m n => by
              rw [← map_add, ← map_add]; exact congrArg _ (congrArg e (tmul_add _ _ _))
            map_smul' := fun r n => by rw [tm_smul, map_smul, cd_smul, RingHom.id_apply]
            left_inv := cd_symm_cd Φ b k e
            right_inv := cd_symm_cd Φ b k e.symm }⟩

/-- **Every simple module is a block**: a simple `A`-module is isomorphic to `W i ⊗ N` for some `i`
and some simple `R`-module `N`, which is a submodule of it. -/
theorem exists_iso_block [Fintype ι] [∀ i, Module.Free R (W i)] [∀ i, Module.Finite R (W i)]
    (M : Type*) [AddCommGroup M] [Module A M] [Module R M] [IsScalarTower R A M]
    [IsSimpleModule A M] :
    ∃ (i : ι) (N : Submodule R M), IsSimpleModule R N ∧ Nonempty (M ≃ₗ[A] Block Φ i N) := by
  have := Classical.decEq ι
  have := fun i => Classical.decEq (Module.Free.ChooseBasisIndex R (W i))
  let b := fun i => Module.Free.chooseBasis R (W i)
  haveI := IsSimpleModule.nontrivial A M
  obtain ⟨m, hm⟩ := exists_ne (0 : M)
  have hsum : (1 : A) = ∑ i, ∑ k, el Φ i (rankOne ((b i).coord k) (b i k)) := by
    apply Φ.injective
    simp only [map_one, map_sum, el, AlgEquiv.apply_symm_apply]
    funext j
    refine LinearMap.ext fun v => ?_
    rw [Finset.sum_apply, Finset.sum_eq_single j]
    · simp only [Finset.sum_apply, Pi.single_eq_same, LinearMap.sum_apply]
      exact ((b j).sum_repr v).symm
    · intro i _ hi
      rw [Finset.sum_apply]
      exact Finset.sum_eq_zero fun k _ => Pi.single_eq_of_ne hi.symm _
    · simp
  obtain ⟨i, k, hik⟩ : ∃ i k, el Φ i (rankOne ((b i).coord k) (b i k)) • m ≠ 0 := by
    by_contra h
    push_neg at h
    apply hm
    rw [← one_smul A m, hsum, Finset.sum_smul]
    exact Finset.sum_eq_zero fun i _ => by
      rw [Finset.sum_smul]; exact Finset.sum_eq_zero fun k _ => h i k
  let U : W i → A := fun w => el Φ i (rankOne ((b i).coord k) w)
  have hU : ∀ (a : A) (w : W i), a * U w = U (Φ a i w) := fun a w => by
    rw [mul_el]; congr 1; ext x; simp [rankOne]
  have hUU : ∀ v w : W i, U v * U w = (b i).repr w k • U v := fun v w => by
    rw [hU, apply_el]
    change el Φ i _ = _ • el Φ i _
    rw [← el_smul]
    congr 1; ext x; simp [rankOne, smul_smul, mul_comm]
  have hUa : ∀ v w : W i, U (v + w) = U v + U w := fun v w => by
    change el Φ i _ = _
    rw [← el_add]; congr 1; ext x; simp [rankOne]
  have hUs : ∀ (r : R) (w : W i), U (r • w) = r • U w := fun r w => by
    change el Φ i _ = _ • el Φ i _
    rw [← el_smul]; congr 1; ext x; simp [rankOne, smul_smul, mul_comm]
  -- the image of the projection to the coordinate `k`
  let P : M →ₗ[R] M :=
    { toFun := fun x => U (b i k) • x
      map_add' := smul_add _
      map_smul' := fun r x => (smul_algebra_smul_comm r (U (b i k)) x) }
  let N : Submodule R M := LinearMap.range P
  have hN : ∀ n ∈ N, U (b i k) • n = n := by
    rintro _ ⟨x, rfl⟩
    change U (b i k) • U (b i k) • x = U (b i k) • x
    rw [smul_smul, hUU, (b i).repr_self, Finsupp.single_eq_same, one_smul]
  have hn₀ : (⟨P m, LinearMap.mem_range_self P m⟩ : N) ≠ 0 := fun h => hik (congrArg Subtype.val h)
  have hNs : IsSimpleModule R N := by
    refine isSimpleModule_iff_toSpanSingleton_surjective.2 ⟨⟨_, 0, hn₀⟩, fun n hn n' => ?_⟩
    obtain ⟨a, ha⟩ := (isSimpleModule_iff_toSpanSingleton_surjective.1 ‹IsSimpleModule A M›).2 n.1
      (fun h => hn (Subtype.ext h)) n'.1
    refine ⟨(b i).repr (Φ a i (b i k)) k, Subtype.ext ?_⟩
    change _ • n.1 = n'.1
    have ha' : a • n.1 = n'.1 := ha
    rw [← hN _ n'.2, ← ha', ← hN _ n.2, smul_smul a, hU, smul_smul, hUU, smul_assoc]
    rfl
  refine ⟨i, N, hNs, ?_⟩
  let g : W i ⊗[R] N →ₗ[R] M := TensorProduct.lift (LinearMap.mk₂ R (fun w (n : N) => U w • n.1)
    (fun v w n => (congrArg (· • n.1) (hUa v w)).trans (add_smul _ _ _))
    (fun r w n => (congrArg (· • n.1) (hUs r w)).trans (smul_assoc _ _ _))
    (fun w n n' => smul_add _ _ _) fun r w n => smul_algebra_smul_comm r (U w) n.1)
  let f : Block Φ i N →ₗ[A] M :=
    { toFun := g
      map_add' := map_add g
      map_smul' := fun a x => by
        refine DFunLike.congr_fun (f := g.toAddMonoidHom.comp
          (DistribMulAction.toAddMonoidHom (Block Φ i N) a)) (g := (DistribMulAction.toAddMonoidHom
            M a).comp g.toAddMonoidHom) (block_ext Φ fun w n => ?_) x
        change g (a • tm Φ i w n) = a • g (w ⊗ₜ n)
        rw [smul_tm]
        change U _ • n.1 = a • U w • n.1
        rw [smul_smul, hU] }
  haveI : Nontrivial (W i) := ⟨b i k, 0, fun h => hik (by rw [h]; simp [rankOne, el])⟩
  haveI := isSimpleModule_block Φ i (N := N)
  have hf : f ≠ 0 := fun h => hik (by
    have := LinearMap.congr_fun h (tm Φ i (b i k) ⟨P m, LinearMap.mem_range_self P m⟩)
    change U (b i k) • P m = 0 at this
    rwa [hN _ (LinearMap.mem_range_self P m)] at this)
  exact ⟨(LinearEquiv.ofBijective f (LinearMap.bijective_of_ne_zero hf)).symm⟩

/-- If `R` is simple as a module, that is if `R` is a field, the `W i` are simple `A`-modules. -/
theorem isSimpleModule_self (i : ι) [Module.Free R (W i)] [Nontrivial (W i)] [IsSimpleModule R R] :
    IsSimpleModule A (Self Φ i) :=
  haveI := isSimpleModule_block Φ i (N := R)
  IsSimpleModule.congr (blockSelf Φ i).symm

/-- The `W i ≠ 0` are pairwise non-isomorphic, over every commutative ring. -/
theorem self_not_iso {i j : ι} (hij : i ≠ j) [Module.Free R (W i)] [Nontrivial (W i)] :
    IsEmpty (Self Φ i ≃ₗ[A] Self Φ j) :=
  haveI := Module.nontrivial R (W i)
  ⟨fun e => hij (block_eq_of_iso Φ (((blockSelf Φ i).trans e).trans (blockSelf Φ j).symm))⟩

/-- If `R` is simple as a module, that is if `R` is a field, every simple `A`-module is isomorphic
to some `W i`. -/
theorem exists_iso_self [Fintype ι] [∀ i, Module.Free R (W i)] [∀ i, Module.Finite R (W i)]
    [IsSimpleModule R R] (M : Type*) [AddCommGroup M] [Module A M] [IsSimpleModule A M] :
    ∃ i, Nonempty (M ≃ₗ[A] Self Φ i) := by
  letI : Module R M := Module.compHom M (algebraMap R A)
  haveI : IsScalarTower R A M := ⟨fun r a m => by rw [Algebra.smul_def, mul_smul]; rfl⟩
  obtain ⟨i, N, hN, ⟨e⟩⟩ := exists_iso_block Φ M
  haveI := IsSimpleModule.nontrivial R N
  obtain ⟨n, hn⟩ := exists_ne (0 : N)
  let f := LinearEquiv.ofBijective (LinearMap.toSpanSingleton R N n)
    (LinearMap.bijective_of_ne_zero fun h => hn (by simpa using LinearMap.congr_fun h 1))
  let t : Block Φ i R ≃ₗ[A] Block Φ i N :=
    { (LinearEquiv.lTensor (W i) f).toAddEquiv with
      map_smul' := fun a x => by
        refine DFunLike.congr_fun (f :=
          (LinearEquiv.lTensor (W i) f).toLinearMap.toAddMonoidHom.comp
          (DistribMulAction.toAddMonoidHom (Block Φ i R) a)) (g := (DistribMulAction.toAddMonoidHom
            (Block Φ i N) a).comp (LinearEquiv.lTensor (W i) f).toLinearMap.toAddMonoidHom)
              (block_ext Φ fun w r => rfl) x }
  exact ⟨i, ⟨(e.trans t.symm).trans (blockSelf Φ i)⟩⟩

end EndBlockModules
