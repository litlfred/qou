import Mathlib.LinearAlgebra.Dual.Basis
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.LinearAlgebra.Dimension.Finite
import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.RingTheory.SimpleModule.Basic

/-!
# The simple modules of a product of endomorphism algebras

Let `K` be a field, `A` a `K`-algebra and `Φ : A ≃ₐ[K] ∏ᵢ End_K(Wᵢ)` an isomorphism, with finitely
many finite-dimensional spaces `Wᵢ ≠ 0`. The spaces `Wᵢ`, as `A`-modules `Block Φ i`, are simple
(`isSimpleModule_block`), pairwise non-isomorphic (`block_not_iso`), and every simple `A`-module is
isomorphic to one of them (`exists_iso_block`). No basis is chosen in the statements.
-/

namespace EndBlockModules

variable {K : Type*} [Field K] {A : Type*} [Ring A] [Algebra K A] {ι : Type*}
  {W : ι → Type*} [∀ i, AddCommGroup (W i)] [∀ i, Module K (W i)]

/-- The space `W i` as an `A`-module. -/
def Block (_Φ : A ≃ₐ[K] ∀ i, Module.End K (W i)) (i : ι) : Type _ := W i

variable (Φ : A ≃ₐ[K] ∀ i, Module.End K (W i))

instance (i : ι) : AddCommGroup (Block Φ i) := inferInstanceAs (AddCommGroup (W i))

instance (i : ι) : Module A (Block Φ i) :=
  Module.compHom (W i) ((Pi.evalRingHom (fun j => Module.End K (W j)) i).comp Φ.toRingHom)

theorem smul_block (i : ι) (a : A) (v : Block Φ i) : a • v = (Φ a i (v : W i) : W i) := rfl

/-- The operator `w ↦ μ w • v`. -/
def rankOne {V : Type*} [AddCommGroup V] [Module K V] (μ : Module.Dual K V) (v : V) :
    Module.End K V := μ.smulRight v

theorem exists_dual_eq_one {V : Type*} [AddCommGroup V] [Module K V] {v : V} (hv : v ≠ 0) :
    ∃ μ : Module.Dual K V, μ v = 1 := by
  obtain ⟨μ, hμ⟩ : ∃ μ : Module.Dual K V, μ v ≠ 0 := by
    by_contra h
    push_neg at h
    exact hv ((Module.forall_dual_apply_eq_zero_iff K v).1 h)
  exact ⟨(μ v)⁻¹ • μ, by simp [hμ]⟩

variable [DecidableEq ι]

/-- The element of `A` that acts as `T` on `W i` and as `0` on the other blocks. -/
noncomputable def el (i : ι) (T : Module.End K (W i)) : A := Φ.symm (Pi.single i T)

theorem el_smul (i : ι) (T : Module.End K (W i)) (v : Block Φ i) :
    el Φ i T • v = (T (v : W i) : W i) := by
  rw [smul_block, el, AlgEquiv.apply_symm_apply, Pi.single_eq_same]

theorem el_smul_ne {i j : ι} (h : i ≠ j) (T : Module.End K (W i)) (v : Block Φ j) :
    el Φ i T • v = 0 := by
  rw [smul_block, el, AlgEquiv.apply_symm_apply, Pi.single_eq_of_ne h.symm]; rfl

theorem mul_el (a : A) (i : ι) (T : Module.End K (W i)) : a * el Φ i T = el Φ i (Φ a i * T) := by
  apply Φ.injective
  rw [map_mul, el, el, AlgEquiv.apply_symm_apply, AlgEquiv.apply_symm_apply]
  funext j
  by_cases h : j = i
  · subst h; simp
  · simp [h]

/-- The spaces `W i ≠ 0` are simple modules. -/
theorem isSimpleModule_block (i : ι) [Nontrivial (W i)] : IsSimpleModule A (Block Φ i) := by
  refine isSimpleModule_iff_toSpanSingleton_surjective.2 ⟨inferInstanceAs (Nontrivial (W i)), ?_⟩
  intro v hv w
  obtain ⟨μ, hμ⟩ := exists_dual_eq_one (K := K) (V := W i) hv
  exact ⟨el Φ i (rankOne μ w), (el_smul Φ i _ v).trans (by simp [rankOne, hμ])⟩

/-- Different blocks give non-isomorphic modules. -/
theorem block_not_iso {i j : ι} (hij : i ≠ j) [Nontrivial (W i)] :
    IsEmpty (Block Φ i ≃ₗ[A] Block Φ j) := by
  refine ⟨fun e => ?_⟩
  obtain ⟨v, hv⟩ := exists_ne (0 : W i)
  let v' : Block Φ i := v
  have h1 : el Φ i 1 • v' = v' := el_smul Φ i 1 v'
  have h2 := el_smul_ne Φ hij 1 (e v')
  rw [← map_smul, h1] at h2
  exact hv (e.map_eq_zero_iff.1 h2)

/-- Every simple module is isomorphic to a block. -/
theorem exists_iso_block [Fintype ι] [∀ i, Module.Finite K (W i)] (M : Type*)
    [AddCommGroup M] [Module A M] [IsSimpleModule A M] : ∃ i, Nonempty (M ≃ₗ[A] Block Φ i) := by
  haveI := IsSimpleModule.nontrivial A M
  obtain ⟨m, hm⟩ := exists_ne (0 : M)
  let b : ∀ i, Module.Basis (Fin (Module.finrank K (W i))) K (W i) :=
    fun i => Module.finBasis K (W i)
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
  let f : Block Φ i →ₗ[A] M :=
    { toFun := fun w => el Φ i (rankOne ((b i).coord k) w) • m
      map_add' := fun v w => by
        have e : rankOne ((b i).coord k) ((v : W i) + (w : W i))
            = rankOne ((b i).coord k) v + rankOne ((b i).coord k) w := by
          ext x; simp [rankOne]
        have e' : el Φ i (rankOne ((b i).coord k) ((v : W i) + (w : W i)))
            = el Φ i (rankOne ((b i).coord k) v) + el Φ i (rankOne ((b i).coord k) w) := by
          rw [e, el, Pi.single_add, map_add]; rfl
        exact (congrArg (· • m) e').trans (add_smul _ _ _)
      map_smul' := fun a w => by
        have e : rankOne ((b i).coord k) (Φ a i w) = Φ a i * rankOne ((b i).coord k) w := by
          ext x; simp [rankOne]
        have e' : el Φ i (rankOne ((b i).coord k) (Φ a i w))
            = a * el Φ i (rankOne ((b i).coord k) w) := by rw [e, mul_el]
        exact (congrArg (· • m) e').trans (mul_smul _ _ _) }
  have hinj : Function.Injective f := by
    rw [injective_iff_map_eq_zero]
    intro w hw
    by_contra h0
    obtain ⟨μ, hμ⟩ := exists_dual_eq_one (K := K) (V := W i) h0
    apply hik
    have e : el Φ i (rankOne μ (b i k)) * el Φ i (rankOne ((b i).coord k) w)
        = el Φ i (rankOne ((b i).coord k) (b i k)) := by
      have e1 : Φ (el Φ i (rankOne μ (b i k))) i = rankOne μ (b i k) := by
        rw [el, AlgEquiv.apply_symm_apply, Pi.single_eq_same]
      rw [mul_el, e1]
      congr 1
      ext x; simp [rankOne, hμ]
    rw [← e, mul_smul]
    exact (congrArg _ hw).trans (smul_zero _)
  have hsurj : Function.Surjective f :=
    LinearMap.range_eq_top.1 ((IsSimpleOrder.eq_bot_or_eq_top _).resolve_left fun h => hik (by
      have : f (b i k) ∈ LinearMap.range f := LinearMap.mem_range_self _ _
      rwa [h, Submodule.mem_bot] at this))
  exact ⟨i, ⟨(LinearEquiv.ofBijective f ⟨hinj, hsurj⟩).symm⟩⟩

end EndBlockModules
