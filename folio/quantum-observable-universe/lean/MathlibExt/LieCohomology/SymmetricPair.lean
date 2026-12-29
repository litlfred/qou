import Mathlib.Algebra.Lie.Abelian
import Mathlib.LinearAlgebra.Projection
import MathlibExt.LieCohomology.Relative

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Relative cohomology of a symmetric pair

Let `L = K ⊕ P` with `K` a Lie subalgebra, `[K, P] ⊆ P` and `[P, P] ⊆ K`, for example the two
eigenspaces of an involution of `L`. Let `L` act trivially on `M`. Then the differential on
relative cochains is zero (`relD_eq_zero`), and

  `Hⁿ(L, K, S; M) ≃ {alternating maps Pⁿ → M fixed by K and S}`

(`relCohomologyEquivInvForms`). No division is used, so this holds over any commutative ring.

For `L = 𝔤𝔩_N(ℝ)`, `K = 𝔬(N)` the space `P` is the space of symmetric endomorphisms; for
`L = 𝔤𝔩_N(ℂ)`, `K = 𝔲(N)` it is the space of Hermitian ones. In both cases this turns relative
cohomology into invariant theory.
-/

set_option autoImplicit false

namespace LieCohomology

universe u v w

variable {R : Type u} {L : Type v} {M : Type w} [CommRing R] [LieRing L] [LieAlgebra R L]
variable [AddCommGroup M] [Module R M] [LieRingModule L M] [LieModule R L M]
variable {n : ℕ} {G : Type*}

/-- A symmetric decomposition `L = K ⊕ P`, preserved by the symmetries `S`. -/
structure IsSymmetricPair (K : LieSubalgebra R L) (P : Submodule R L)
    (S : Symmetries R L M G) : Prop where
  isCompl : IsCompl K.toSubmodule P
  lie_KP : ∀ x ∈ K, ∀ y ∈ P, ⁅x, y⁆ ∈ P
  lie_PP : ∀ x ∈ P, ∀ y ∈ P, ⁅x, y⁆ ∈ K
  symm_K : ∀ g, ∀ x ∈ K, S.onLie g x ∈ K
  symm_P : ∀ g, ∀ x ∈ P, S.onLie g x ∈ P

namespace IsSymmetricPair

variable {K : LieSubalgebra R L} {P : Submodule R L} {S : Symmetries R L M G}
variable (h : IsSymmetricPair K P S)
include h

/-- The projection of `L` onto `P` along `K`. -/
noncomputable def proj : L →ₗ[R] P := Submodule.projectionOnto P K.toSubmodule h.isCompl.symm

omit [LieModule R L M] in
theorem proj_coe (y : P) : h.proj y = y := Submodule.linearProjOfIsCompl_apply_left _ y

omit [LieModule R L M] in
theorem proj_of_mem {x : L} (hx : x ∈ K) : h.proj x = 0 :=
  (Submodule.linearProjOfIsCompl_apply_eq_zero_iff _).2 hx

omit [LieModule R L M] in
theorem sub_proj_mem (x : L) : x - h.proj x ∈ K := by
  have : h.proj (x - h.proj x) = 0 := by rw [map_sub, h.proj_coe, sub_self]
  exact (Submodule.linearProjOfIsCompl_apply_eq_zero_iff _).1 this

omit [LieModule R L M] in
/-- A cochain that vanishes on `K` only sees the `P`-components. -/
theorem apply_proj {f : L [⋀^Fin n]→ₗ[R] M}
    (hf : ∀ x ∈ K, ∀ (v : Fin n → L) (i : Fin n), v i = x → f v = 0) (v : Fin n → L) :
    f (fun i => (h.proj (v i) : L)) = f v := by
  have key : ∀ s : Finset (Fin n), f (s.piecewise (fun i => (h.proj (v i) : L)) v) = f v := by
    intro s
    induction s using Finset.induction_on with
    | empty => rw [Finset.piecewise_empty]
    | insert i s hi ih =>
      rw [Finset.piecewise_insert, ← ih]
      set w := s.piecewise (fun i => (h.proj (v i) : L)) v with hw
      have hwi : w i = v i := by rw [hw, Finset.piecewise_eq_of_notMem _ _ _ hi]
      have e := f.map_update_sub w i (v i) (h.proj (v i) : L)
      rw [hf _ (h.sub_proj_mem (v i)) _ i (Function.update_self ..), ← hwi,
        Function.update_eq_self, hwi] at e
      exact (sub_eq_zero.mp e.symm).symm
  simpa using key Finset.univ

/-- **For a symmetric pair and trivial coefficients the relative differential is zero.** -/
theorem relD_eq_zero [LieModule.IsTrivial L M] (n : ℕ) : relD K S n = 0 := by
  refine LinearMap.ext fun f => Subtype.ext ?_
  ext v
  have hd := (d_mem_relCochains f.2).1
  rw [coe_relD, ← h.apply_proj hd, d_apply]
  change _ = (0 : M)
  refine Finset.sum_eq_zero fun i _ => ?_
  rw [trivial_lie_zero, zero_sub, Finset.sum_eq_zero, neg_zero, smul_zero]
  intro j _
  split_ifs
  · exact f.2.1 _ (h.lie_PP _ (h.proj (v i)).2 _ (h.proj (v j.succ)).2) _ j
      (Function.update_self ..)
  · rfl

/-- The action of `x ∈ K` on `P`. -/
def adP (x : K) : P →ₗ[R] P := (LieAlgebra.ad R L (x : L)).restrict (h.lie_KP x x.2)

/-- A symmetry, restricted to `P`. -/
def symmP (g : G) : P →ₗ[R] P := (S.onLie g : L →ₗ[R] L).restrict (h.symm_P g)

/-- The alternating maps `Pⁿ → M` that are fixed by `K` and by the symmetries. -/
def invForms (n : ℕ) : Submodule R (P [⋀^Fin n]→ₗ[R] M) where
  carrier := {f | (∀ x : K, sumUpdate (h.adP x) f = 0) ∧
    ∀ g, (S.onMod g).compAlternatingMap (f.compLinearMap (h.symmP g)) = f}
  add_mem' := by
    rintro f f' ⟨h₁, h₂⟩ ⟨h₁', h₂'⟩
    refine ⟨fun x => ?_, fun g => ?_⟩
    · ext v
      have a := DFunLike.congr_fun (h₁ x) v
      have b := DFunLike.congr_fun (h₁' x) v
      simp only [sumUpdate_apply, AlternatingMap.add_apply, Finset.sum_add_distrib] at a b ⊢
      rw [a, b]; exact add_zero _
    · rw [AlternatingMap.add_compLinearMap, LinearMap.compAlternatingMap_add, h₂, h₂']
  zero_mem' := ⟨fun x => by ext v; simp [sumUpdate_apply], fun g => by ext v; simp⟩
  smul_mem' := by
    rintro c f ⟨h₁, h₂⟩
    refine ⟨fun x => ?_, fun g => ?_⟩
    · ext v
      have a := DFunLike.congr_fun (h₁ x) v
      simp only [sumUpdate_apply, AlternatingMap.smul_apply, ← Finset.smul_sum] at a ⊢
      rw [a]; exact smul_zero _
    · ext v
      have a := DFunLike.congr_fun (h₂ g) v
      simp only [LinearMap.compAlternatingMap_apply, AlternatingMap.compLinearMap_apply,
        AlternatingMap.smul_apply, map_smul] at a ⊢
      rw [a]

/-- Restriction to `P` identifies the relative cochains with the invariant forms on `P`. -/
noncomputable def relCochainsEquivInvForms [LieModule.IsTrivial L M] (n : ℕ) :
    relCochains K S n ≃ₗ[R] h.invForms n where
  toFun f := ⟨(f : L [⋀^Fin n]→ₗ[R] M).compLinearMap P.subtype, by
    obtain ⟨f, h₁, h₂, h₃⟩ := f
    refine ⟨fun x => ?_, fun g => ?_⟩
    · ext v
      have a := DFunLike.congr_fun (h₂ x x.2) fun i => (v i : L)
      rw [lieDer_apply, trivial_lie_zero, zero_sub] at a
      rw [sumUpdate_apply]
      refine Eq.trans (Finset.sum_congr rfl fun i _ => ?_) (neg_eq_zero.mp a)
      refine congrArg f ?_
      ext j
      rcases eq_or_ne j i with rfl | hj <;> simp [*, adP]
    · ext v
      exact DFunLike.congr_fun (h₃ g) fun i => (v i : L)⟩
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  invFun f := ⟨(f : P [⋀^Fin n]→ₗ[R] M).compLinearMap h.proj, by
    obtain ⟨f, h₁, h₂⟩ := f
    have ad_proj : ∀ x : K, ∀ y : L, h.proj ⁅(x : L), y⁆ = h.adP x (h.proj y) := by
      intro x y
      have e : ⁅(x : L), y⁆ = ⁅(x : L), y - h.proj y⁆ + (h.adP x (h.proj y) : L) := by
        change _ = _ + ⁅(x : L), (h.proj y : L)⁆
        rw [← lie_add, sub_add_cancel]
      rw [e, map_add, h.proj_of_mem (K.lie_mem x.2 (h.sub_proj_mem y)), zero_add, h.proj_coe]
    have symm_proj : ∀ g, ∀ y : L, h.proj (S.onLie g y) = h.symmP g (h.proj y) := by
      intro g y
      have e : S.onLie g y = S.onLie g (y - h.proj y) + (h.symmP g (h.proj y) : L) := by
        change _ = _ + S.onLie g (h.proj y : L)
        rw [← map_add, sub_add_cancel]
      rw [e, map_add, h.proj_of_mem (h.symm_K g _ (h.sub_proj_mem y)), zero_add, h.proj_coe]
    refine ⟨fun x hx v i hi => ?_, fun x hx => ?_, fun g => ?_⟩
    · refine f.map_coord_zero i ?_
      rw [hi]; exact h.proj_of_mem hx
    · ext v
      have a := DFunLike.congr_fun (h₁ ⟨x, hx⟩) fun i => h.proj (v i)
      rw [sumUpdate_apply] at a
      rw [lieDer_apply, trivial_lie_zero, zero_sub]
      refine neg_eq_zero.mpr (Eq.trans (Finset.sum_congr rfl fun i _ => ?_) a)
      refine congrArg f ?_
      ext1 j
      rcases eq_or_ne j i with rfl | hj
      · simp only [Function.update_self]; exact ad_proj ⟨x, hx⟩ (v j)
      · simp only [Function.update_of_ne hj]
    · ext v
      have a := DFunLike.congr_fun (h₂ g) fun i => h.proj (v i)
      refine Eq.trans (congrArg (S.onMod g) (congrArg f ?_)) a
      ext1 i
      exact symm_proj g (v i)⟩
  left_inv f := by
    ext v
    exact h.apply_proj f.2.1 v
  right_inv f := by
    ext v
    exact congrArg (f : P [⋀^Fin n]→ₗ[R] M) (funext fun i => h.proj_coe (v i))

/-- **The relative cohomology of a symmetric pair with trivial coefficients is the module of
invariant forms on `P`.** -/
noncomputable def relCohomologyEquivInvForms [LieModule.IsTrivial L M] (n : ℕ) :
    relCohomology K S n ≃ₗ[R] h.invForms n :=
  (relCohomologyIsoOfRelDEqZero K S h.relD_eq_zero n).trans (h.relCochainsEquivInvForms n)

end IsSymmetricPair

end LieCohomology
