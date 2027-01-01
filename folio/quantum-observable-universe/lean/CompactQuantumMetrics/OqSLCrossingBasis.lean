import CompactQuantumMetrics.OqSLStrandEndomorphisms
import Mathlib.LinearAlgebra.TensorProduct.Basis
import Mathlib.RingTheory.TensorProduct.Basic

/-!
# The endomorphisms of the strands form a free module that commutes with a change of ring

`V` is the strand of `O_q(SL_n)` over a commutative ring `R`, with a unit `q`, and `BB n q M` the algebra of combinations of
crossings on `M` strands, which by `isHom_iff_mem_crossings` is the algebra of endomorphisms of `V^{⊗M}`.

* `Leading.basis`: a family of combinations of crossings in which every pair of lattice words leads once is a basis of `BB n q M`.
  So this is a free module, and its rank, the number of pairs of lattice words of the same content, does not depend on `R` or `q`.
* `bc φ`: the change of ring along `φ : R → R'`, entry by entry. It takes crossings to crossings (`bc_g`).
* `exists_basis_bc`: there is a basis that every `φ` takes to a basis.
* `bijective_baseChange`: **`R' ⊗ End(V^{⊗M}) → End(V'^{⊗M})` is an isomorphism of algebras** for every `R`-algebra `R'`. In
  particular the endomorphisms over `(R, q)` come from those over `ℤ[T, T⁻¹]` by `T ↦ q`.
-/

set_option autoImplicit false

namespace QOU.AlgebraicSubstrate.OqMat.WordTower

open Finset Function TensorProduct

variable {n M : ℕ} {R : Type*} [CommRing R] {q : Rˣ}

/-- The basis of the algebra of crossings made of a family of leading pairs. -/
noncomputable def Leading.basis {b : LatPair n M → Op R n M} (hb : Leading b) (hB : ∀ p, b p ∈ BB n q M) :
    Module.Basis (LatPair n M) R (BB n q M) :=
  .mk (v := fun p => ⟨b p, hB p⟩) (LinearIndependent.of_comp (BB n q M).val.toLinearMap hb.linearIndependent) (by
    rintro ⟨X, hX⟩ -
    have h := hb.mem_span hB (comm_of_mem_BB hX)
    have h1 : Submodule.span R (Set.range b) =
        (Submodule.span R (Set.range fun p => (⟨b p, hB p⟩ : BB n q M))).map (BB n q M).val.toLinearMap := by
      rw [Submodule.map_span, ← Set.range_comp]; rfl
    rw [h1] at h
    obtain ⟨Y, hY, h2⟩ := h
    have h3 : Y = ⟨X, hX⟩ := Subtype.ext h2
    rwa [← h3])

@[simp] theorem Leading.basis_apply {b : LatPair n M → Op R n M} (hb : Leading b) (hB : ∀ p, b p ∈ BB n q M) (p : LatPair n M) :
    (hb.basis hB p : Op R n M) = b p := by rw [basis, Module.Basis.mk_apply]

/-! ### Change of ring -/

variable {R' : Type*} [CommRing R']

/-- The change of ring, entry by entry. -/
def bc (φ : R →+* R') : Op R n M →+* Op R' n M where
  toFun X := ofKer fun c d => φ (ker X c d)
  map_one' := ker_ext fun c d => by rw [ker_ofKer, ker_one, ker_one]; split_ifs <;> simp
  map_mul' X Y := ker_ext fun c d => by simp only [ker_ofKer, ker_mul, map_sum, map_mul]
  map_zero' := ker_ext fun c d => by rw [ker_ofKer, ker_zero, ker_zero, map_zero]
  map_add' X Y := ker_ext fun c d => by simp only [ker_ofKer, ker_add, map_add]

@[simp] theorem ker_bc (φ : R →+* R') (X : Op R n M) (c d : W n M) : ker (bc φ X) c d = φ (ker X c d) := ker_ofKer _ _ _

theorem bc_smul (φ : R →+* R') (r : R) (X : Op R n M) : bc φ (r • X) = φ r • bc φ X := ker_ext fun c d => by
  rw [ker_bc, ker_smul, ker_smul, ker_bc, map_mul]

theorem bc_up (φ : R →+* R') (X : Op R n M) : bc φ (up X) = up (bc φ X) := by
  refine ker_ext (forall_con.2 fun i c => forall_con.2 fun j d => ?_)
  rw [ker_bc, up_con, up_con, ker_bc]
  split_ifs <;> simp

theorem bc_g (φ : R →+* R') (q : Rˣ) : ∀ M p : ℕ, bc φ (g (n := n) q M p) = g (Units.map φ.toMonoidHom q) M p
  | 0, _ => map_zero _
  | M + 1, 0 => by
    refine ker_ext (forall_con.2 fun i => forall_con.2 fun k c => forall_con.2 fun j => forall_con.2 fun l d => ?_)
    rw [ker_bc, g_zero, g_zero, tw_con, tw_con]
    have h1 : φ (braidDiag q i k) = braidDiag (Units.map φ.toMonoidHom q) i k := by
      simp only [braidDiag]; split_ifs <;> simp [← map_inv]
    have h2 : φ (braidSwap R i k) = braidSwap R' i k := by simp only [braidSwap]; split_ifs <;> simp
    rw [← h1, ← h2]
    split_ifs <;> simp
  | M + 1, p + 1 => by rw [g_succ, g_succ, bc_up, bc_g φ q M p]

theorem bc_mem (φ : R →+* R') {X : Op R n M} (hX : X ∈ BB n q M) : bc φ X ∈ BB n (Units.map φ.toMonoidHom q) M := by
  cases M with
  | zero => trivial
  | succ M =>
    refine Algebra.adjoin_induction (p := fun X _ => bc φ X ∈ B n (Units.map φ.toMonoidHom q) M) ?_ (fun r => ?_)
      (fun X Y _ _ hX hY => ?_) (fun X Y _ _ hX hY => ?_) hX
    · rintro _ ⟨p, hp, rfl⟩; rw [bc_g]; exact g_mem _ hp
    · rw [Algebra.algebraMap_eq_smul_one, bc_smul, map_one]; exact Subalgebra.smul_mem _ (one_mem _) _
    · rw [map_add]; exact add_mem hX hY
    · rw [map_mul]; exact mul_mem hX hY

theorem LeadAt.bc (φ : R →+* R') {X : Op R n M} {c d : W n M} (h : LeadAt X c d) : LeadAt (bc φ X) c d :=
  ⟨by rw [ker_bc]; exact h.1.map φ, fun c' d' h1 => h.2 c' d' fun h2 => h1 (by rw [ker_bc, h2, map_zero])⟩

theorem Leading.bc (φ : R →+* R') {b : LatPair n M → Op R n M} (hb : Leading b) : Leading fun p => WordTower.bc φ (b p) :=
  fun p => (hb p).bc φ

theorem bc_bc {R'' : Type*} [CommRing R''] (φ : R →+* R') (ψ : R' →+* R'') (X : Op R n M) : bc ψ (bc φ X) = bc (ψ.comp φ) X :=
  ker_ext fun c d => by simp

theorem bc_id (X : Op R n M) : bc (RingHom.id R) X = X := ker_ext fun c d => by simp

/-- The change of ring preserves the weighted partial trace. -/
theorem bc_pt (φ : R →+* R') (X : Op R n (M + 1)) : bc φ (pt q X) = pt (Units.map φ.toMonoidHom q) (bc φ X) := ker_ext fun c d => by
  rw [ker_bc, pt_apply, pt_apply, map_sum]
  refine sum_congr rfl fun a _ => ?_
  rw [map_mul, ker_bc]
  simp [wt, ← map_inv]

/-- **There is a basis of the algebra of crossings that every change of ring takes to a basis.** -/
theorem exists_basis_bc (n M : ℕ) (q : Rˣ) : ∃ b : Module.Basis (LatPair n M) R (BB n q M),
    ∀ (R' : Type*) [CommRing R'] (φ : R →+* R'), ∃ b' : Module.Basis (LatPair n M) R' (BB n (Units.map φ.toMonoidHom q) M),
      ∀ p, (b' p : Op R' n M) = bc φ (b p : Op R n M) := by
  obtain ⟨b, hB, hb⟩ := exists_leading (M := M) (strandRings_BB (n := n) (q := q))
  exact ⟨hb.basis hB, fun R' _ φ => ⟨(hb.bc φ).basis fun p => bc_mem φ (hB p), fun p => by
    rw [Leading.basis_apply, Leading.basis_apply]⟩⟩

section Algebra

variable [Algebra R R']

/-- The change of ring on the algebra of crossings, along `R → R'`. -/
def bcAlg (n : ℕ) (q : Rˣ) (M : ℕ) : BB n q M →ₐ[R] BB n (Units.map (algebraMap R R').toMonoidHom q) M where
  toFun X := ⟨bc (algebraMap R R') X, bc_mem _ X.2⟩
  map_one' := Subtype.ext (map_one _)
  map_mul' _ _ := Subtype.ext (map_mul _ _ _)
  map_zero' := Subtype.ext (map_zero _)
  map_add' _ _ := Subtype.ext (map_add _ _ _)
  commutes' r := Subtype.ext (by
    change bc _ (algebraMap R (Op R n M) r) = algebraMap R (Op R' n M) r
    rw [Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_eq_smul_one, bc_smul, map_one, algebraMap_smul])

variable (R') in
/-- The map `R' ⊗ End(V^{⊗M}) → End(V'^{⊗M})`. -/
noncomputable def baseChange (n : ℕ) (q : Rˣ) (M : ℕ) :
    R' ⊗[R] BB n q M →ₐ[R'] BB n (Units.map (algebraMap R R').toMonoidHom q) M :=
  Algebra.TensorProduct.lift (Algebra.ofId R' _) (bcAlg n q M) fun r _ => Algebra.commute_algebraMap_left r _

/-- **Base change.** The endomorphisms of `V^{⊗M}` over `R'` are `R' ⊗ End(V^{⊗M})`, for every `R`-algebra `R'`. Nothing is
assumed about `R'`, for example flatness. -/
theorem bijective_baseChange (n : ℕ) (q : Rˣ) (M : ℕ) : Bijective (baseChange R' n q M) := by
  obtain ⟨b, hB, hb⟩ := exists_leading (M := M) (strandRings_BB (n := n) (q := q))
  let e := ((hb.basis hB).baseChange R').equiv ((hb.bc (algebraMap R R')).basis fun p => bc_mem _ (hB p)) (Equiv.refl _)
  have h : (baseChange R' n q M).toLinearMap = e.toLinearMap := ((hb.basis hB).baseChange R').ext fun p => by
    refine Subtype.ext ?_
    rw [LinearEquiv.coe_coe, Module.Basis.equiv_apply, Module.Basis.baseChange_apply, Equiv.refl_apply, Leading.basis_apply]
    have h1 : baseChange R' n q M (1 ⊗ₜ hb.basis hB p) = bcAlg n q M (hb.basis hB p) := by
      refine (Algebra.TensorProduct.lift_tmul _ _ _ _ _).trans ?_
      rw [map_one, one_mul]
    refine (congrArg Subtype.val h1).trans ?_
    change bc _ (hb.basis hB p : Op R n M) = _
    rw [Leading.basis_apply]
  have h1 : ⇑(baseChange R' n q M) = e := congrArg DFunLike.coe h
  rw [h1]; exact e.bijective

end Algebra

end QOU.AlgebraicSubstrate.OqMat.WordTower
