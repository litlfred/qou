import MathlibExt.LieCohomology.CasimirHomotopy
import MathlibExt.CartanCriterion
import Mathlib.LinearAlgebra.BilinearForm.Properties
import Mathlib.Algebra.Lie.InvariantForm
import Mathlib.LinearAlgebra.Matrix.BilinearForm

/-!
# The Casimir operator of a module of a semisimple Lie algebra

Two families in `L` that are dual for an invariant symmetric form make an invariant pair
(`isInvariantPair_of_dual`), over every commutative ring. For a semisimple Lie algebra over a field
of characteristic zero and a simple finite-dimensional module `M` that is not trivial, the trace form
of `M` is non-degenerate on the ideal complementary to the kernel, by Cartan's criterion. The
operator `C` of the resulting pair has trace the dimension of that ideal, so it is not zero, and by
Schur's lemma it is bijective (`exists_invariantPair_bijective`).
-/

set_option autoImplicit false

namespace LieCohomology

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

open Finset Function Module LieAlgebra LieAlgebra.CartanCriterion

section Ring

variable {R L κ : Type*} [CommRing R] [LieRing L] [LieAlgebra R L] [Fintype κ]

/-- Dual families of an invariant form are an invariant pair. -/
theorem isInvariantPair_of_dual (B : LinearMap.BilinForm R L)
    (hB : ∀ x u v : L, B ⁅x, u⁆ v = -B u ⁅x, v⁆) {e e' : κ → L}
    (h : ∀ (x : L) a, ⁅x, e a⁆ = ∑ c, B ⁅x, e a⁆ (e' c) • e c)
    (h' : ∀ (x : L) a, ⁅x, e' a⁆ = ∑ c, B (e c) ⁅x, e' a⁆ • e' c) : IsInvariantPair R e e' := fun x => by
  rw [sum_add_distrib]
  have h1 : ∑ a, (⁅x, e a⁆ ⊗ₜ[R] e' a : TensorProduct R L L) =
      ∑ a, ∑ c, B ⁅x, e a⁆ (e' c) • (e c ⊗ₜ[R] e' a) := sum_congr rfl fun a _ => by
    conv_lhs => rw [h x a]
    rw [TensorProduct.sum_tmul]
    exact sum_congr rfl fun c _ => (TensorProduct.smul_tmul' _ _ _).symm
  have h2 : ∑ a, (e a ⊗ₜ[R] ⁅x, e' a⁆ : TensorProduct R L L) =
      ∑ a, ∑ c, B (e c) ⁅x, e' a⁆ • (e a ⊗ₜ[R] e' c) := sum_congr rfl fun a _ => by
    conv_lhs => rw [h' x a]
    rw [TensorProduct.tmul_sum]
    exact sum_congr rfl fun c _ => TensorProduct.tmul_smul _ _ _
  rw [h1, h2, sum_comm, ← sum_add_distrib]
  refine sum_eq_zero fun a _ => ?_
  rw [← sum_add_distrib]
  refine sum_eq_zero fun c _ => ?_
  rw [hB, ← add_smul, neg_add_cancel, zero_smul]

end Ring

section Field

variable {K L M : Type*} [Field K] [CharZero K] [LieRing L] [LieAlgebra K L] [FiniteDimensional K L]
variable [IsSemisimple K L] [AddCommGroup M] [Module K M] [LieRingModule L M] [LieModule K L M]
variable [FiniteDimensional K M]

omit [FiniteDimensional K L] in
/-- An ideal on which the trace form of `M` vanishes is zero if it meets the kernel of the action
in zero. -/
theorem eq_bot_of_traceForm_eq_zero (S : LieIdeal K L)
    (hS : ∀ x ∈ S, ∀ y ∈ S, LieModule.traceForm K L M x y = 0)
    (hk : ∀ x ∈ S, LieModule.toEnd K L M x = 0 → x = 0) : S = ⊥ := by
  let φ : S →ₗ⁅K⁆ Module.End K M := (LieModule.toEnd K L M).comp S.incl
  have hφ : Injective φ := by
    have h : LinearMap.ker (φ : S →ₗ[K] Module.End K M) = ⊥ :=
      LinearMap.ker_eq_bot'.2 fun x hx => Subtype.ext (hk x x.2 hx)
    exact LinearMap.ker_eq_bot.1 h
  have hr : IsSolvable φ.range := by
    refine isSolvable_of_trace_eq_zero φ.range ?_
    rintro a ⟨u, rfl⟩ c ⟨v, rfl⟩
    exact hS u u.2 v v.2
  have : IsSolvable S :=
    (LieEquiv.ofInjective φ hφ).injective.lieAlgebra_isSolvable
  exact HasTrivialRadical.eq_bot_of_isSolvable S

/-- **The Casimir operator of a simple module that is not trivial is bijective.** -/
theorem exists_invariantPair_bijective [LieModule.IsIrreducible K L M]
    (hM : ¬ LieModule.IsTrivial L M) :
    ∃ (κ : Type) (_ : Fintype κ) (e e' : κ → L), IsInvariantPair K e e' ∧
      Bijective (casimirOp K M e e') := by
  let B := LieModule.traceForm K L M
  have hBs : ∀ x y, B x y = B y x := LieModule.traceForm_comm K L M
  have hBi : ∀ x u v : L, B ⁅x, u⁆ v = -B u ⁅x, v⁆ := LieModule.traceForm_lieInvariant K L M
  obtain ⟨I, hI⟩ := exists_isCompl (LieModule.toEnd K L M).ker
  -- the radical of the form on `I` is zero
  let S : LieIdeal K L :=
    { I.toSubmodule ⊓ LinearMap.ker B with
      lie_mem := fun {x m} hm => by
        refine ⟨I.lie_mem hm.1, ?_⟩
        change B ⁅x, m⁆ = 0
        ext v
        rw [hBi, show B m = 0 from hm.2]; simp }
  have hS : S = ⊥ := eq_bot_of_traceForm_eq_zero (M := M) S
    (fun x hx y _ => LinearMap.congr_fun (LinearMap.mem_ker.1 hx.2) y) fun x hx h0 => by
      have : x ∈ (LieModule.toEnd K L M).ker ⊓ I := ⟨h0, hx.1⟩
      rw [hI.inf_eq_bot] at this
      simpa using this
  have hrad : ∀ x ∈ I, (∀ y ∈ I, B x y = 0) → x = 0 := fun x hx h => by
    have hxS : x ∈ S := ⟨hx, by
      change B x = 0
      ext y
      have hy : y ∈ (LieModule.toEnd K L M).ker ⊔ I := by rw [hI.sup_eq_top]; trivial
      obtain ⟨a, ha, b, hb, rfl⟩ := (LieSubmodule.mem_sup _ _ _).1 hy
      have ha0 : B x a = 0 := by
        rw [LieModule.traceForm_apply_apply, LieHom.mem_ker.1 ha, LinearMap.comp_zero, map_zero]
      rw [map_add, ha0, h b hb, add_zero]; rfl⟩
    rw [hS] at hxS
    simpa using hxS
  let BI : LinearMap.BilinForm K I := B.restrict I.toSubmodule
  have hBI : BI.Nondegenerate := .ofSeparatingLeft fun x h => Subtype.ext (hrad x x.2 fun y hy => h ⟨y, hy⟩)
  let b := Module.finBasis K I
  let b' := BI.dualBasis hBI b
  have hd : ∀ i j, B (b' i) (b j) = if j = i then 1 else 0 := fun i j =>
    BI.apply_dualBasis_left hBI b i j
  have r1 : ∀ v : I, (v : L) = ∑ c, B v (b' c) • (b c : L) := fun v => by
    have : ∀ c, b.repr v c = B v (b' c) := fun c => by
      conv_rhs => rw [← b.sum_repr v]
      rw [hBs, Submodule.coe_sum, map_sum, sum_eq_single c]
      · simp [hd]
      · intro i _ hi; simp [hd, hi]
      · intro h; exact absurd (mem_univ c) h
    conv_lhs => rw [← b.sum_repr v]
    rw [Submodule.coe_sum]
    exact sum_congr rfl fun c _ => by rw [this]; rfl
  have r2 : ∀ v : I, (v : L) = ∑ c, B (b c) v • (b' c : L) := fun v => by
    have : ∀ c, b'.repr v c = B (b c) v := fun c => by
      conv_rhs => rw [← b'.sum_repr v]
      rw [Submodule.coe_sum, map_sum, sum_eq_single c]
      · simp [hBs (b c), hd]
      · intro i _ hi; simp [hBs (b c), hd, Ne.symm hi]
      · intro h; exact absurd (mem_univ c) h
    conv_lhs => rw [← b'.sum_repr v]
    rw [Submodule.coe_sum]
    exact sum_congr rfl fun c _ => by rw [this]; rfl
  have hp : IsInvariantPair K (fun a => (b a : L)) fun a => (b' a : L) :=
    isInvariantPair_of_dual B hBi (fun x a => r1 ⟨_, I.lie_mem (b a).2⟩)
      fun x a => r2 ⟨_, I.lie_mem (b' a).2⟩
  refine ⟨Fin (finrank K I), inferInstance, _, _, hp, ?_⟩
  set C := casimirOp K M (fun a => (b a : L)) fun a => (b' a : L) with hC
  have htr : LinearMap.trace K M C = finrank K I := by
    rw [hC, casimirOp, map_sum]
    have : ∀ a, LinearMap.trace K M (LieModule.toEnd K L M (b a : L) * LieModule.toEnd K L M (b' a : L)) = 1 :=
      fun a => by
        change B (b a) (b' a) = 1
        rw [hBs, hd, if_pos rfl]
    rw [sum_congr rfl fun a _ => this a]; simp
  have hI0 : finrank K I ≠ 0 := fun h0 => hM ⟨fun x m => by
    have hI1 : I = ⊥ := by
      rw [← LieSubmodule.toSubmodule_eq_bot]; exact Submodule.finrank_eq_zero.1 h0
    have hx : x ∈ (LieModule.toEnd K L M).ker ⊔ I := by rw [hI.sup_eq_top]; trivial
    rw [hI1, sup_bot_eq] at hx
    exact LinearMap.congr_fun (LieHom.mem_ker.1 hx) m⟩
  have hC0 : C ≠ 0 := fun h => hI0 (by
    rw [h, map_zero] at htr; exact_mod_cast htr.symm)
  let k : LieSubmodule K L M :=
    { LinearMap.ker C with
      lie_mem := fun {x m} hm => by
        change C ⁅x, m⁆ = 0
        rw [hC, hp.casimirOp_lie, ← hC, show C m = 0 from hm, lie_zero] }
  have hk : k = ⊥ := by
    by_contra hne
    have ht : k = ⊤ := (IsSimpleOrder.eq_bot_or_eq_top k).resolve_left hne
    exact hC0 (LinearMap.ext fun m => show m ∈ k by rw [ht]; trivial)
  have hinj : Injective C := LinearMap.ker_eq_bot.1 (by
    have := congrArg LieSubmodule.toSubmodule hk; exact this)
  exact ⟨hinj, LinearMap.injective_iff_surjective.1 hinj⟩

end Field

end LieCohomology
