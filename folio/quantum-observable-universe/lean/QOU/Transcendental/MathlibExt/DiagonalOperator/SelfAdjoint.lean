import Mathlib.Analysis.InnerProductSpace.LinearPMap
import Mathlib.Analysis.InnerProductSpace.l2Space

/-!
# Diagonal operators on `ℓ²`

`diagOp d` is the operator `(A v) i = d i v i` on `ℓ²(ι)` for a real sequence `d`, on its maximal domain, the
`v ∈ ℓ²` with `(d i v i) ∈ ℓ²`.

`isSelfAdjoint_diagOp`: it is self-adjoint. No bound on `d` is assumed.
-/

set_option autoImplicit false

namespace MathlibExt.DiagonalOperator

open scoped InnerProductSpace

variable {ι : Type*}

/-- `ℓ²(ι)` with complex coefficients. -/
abbrev L2 (ι : Type*) : Type _ := lp (fun _ : ι => ℂ) 2

theorem memℓp_congr {f g : ι → ℂ} (h : Memℓp f 2) (e : ∀ i, g i = f i) : Memℓp g 2 := (funext e : g = f) ▸ h

/-- **The diagonal operator with entries `d`**, on its maximal domain. -/
noncomputable def diagOp (d : ι → ℝ) : L2 ι →ₗ.[ℂ] L2 ι where
  domain :=
    { carrier := {v | Memℓp (fun i => (d i : ℂ) * v i) 2}
      add_mem' := fun hv hw => memℓp_congr (hv.add hw) fun _ => mul_add _ _ _
      zero_mem' := memℓp_congr (zero_memℓp : Memℓp (0 : ι → ℂ) 2) fun _ => mul_zero _
      smul_mem' := fun c _ hv => memℓp_congr (hv.const_smul c) fun _ => mul_left_comm _ _ _ }
  toFun :=
    { toFun := fun v => ⟨fun i => (d i : ℂ) * v.1 i, v.2⟩
      map_add' := fun v w => by ext i; exact mul_add _ _ _
      map_smul' := fun c v => by ext i; exact mul_left_comm _ _ _ }

theorem mem_domain {d : ι → ℝ} {v : L2 ι} : v ∈ (diagOp d).domain ↔ Memℓp (fun i => (d i : ℂ) * v i) 2 := Iff.rfl

theorem diagOp_apply (d : ι → ℝ) (v : (diagOp d).domain) (i : ι) : diagOp d v i = (d i : ℂ) * v.1 i := rfl

theorem single_mem [DecidableEq ι] (d : ι → ℝ) (i : ι) (a : ℂ) :
    (lp.single 2 i a : L2 ι) ∈ (diagOp d).domain := by
  refine memℓp_congr (lp.memℓp (lp.single 2 i ((d i : ℂ) * a) : L2 ι)) fun j => ?_
  by_cases hj : j = i
  · subst hj; rw [lp.single_apply_self, lp.single_apply_self]
  · rw [lp.single_apply_ne _ _ _ hj, lp.single_apply_ne _ _ _ hj, mul_zero]

/-- **A real diagonal operator is self-adjoint on its maximal domain.** -/
theorem isSelfAdjoint_diagOp [DecidableEq ι] (d : ι → ℝ) : IsSelfAdjoint (diagOp d) := by
  have dense : Dense ((diagOp d).domain : Set (L2 ι)) := fun f =>
    mem_closure_of_tendsto (lp.hasSum_single ENNReal.ofNat_ne_top f)
      (Filter.Eventually.of_forall fun s => Submodule.sum_mem _ fun i _ => single_mem d i (f i))
  have formal : (diagOp d).IsFormalAdjoint (diagOp d) := fun x y => by
    rw [lp.inner_eq_tsum, lp.inner_eq_tsum]
    refine tsum_congr fun i => ?_
    rw [diagOp_apply, diagOp_apply, RCLike.inner_apply, RCLike.inner_apply, map_mul, Complex.conj_ofReal]
    ring
  rw [LinearPMap.isSelfAdjoint_def]
  refine le_antisymm (And.intro ?_ ?_) (formal.le_adjoint dense)
  all_goals
    have entry : ∀ (y : (diagOp d).adjoint.domain) (i : ι), (diagOp d).adjoint y i = (d i : ℂ) * y.1 i := fun y i => by
      have h := (diagOp d).adjoint_isFormalAdjoint dense y ⟨lp.single 2 i 1, single_mem d i 1⟩
      have e : diagOp d ⟨lp.single 2 i 1, single_mem d i 1⟩ = (lp.single 2 i (d i : ℂ) : L2 ι) := by
        ext j
        rw [diagOp_apply]
        by_cases hj : j = i
        · subst hj; rw [lp.single_apply_self, lp.single_apply_self, mul_one]
        · rw [lp.single_apply_ne _ _ _ hj, lp.single_apply_ne _ _ _ hj, mul_zero]
      rw [e, lp.inner_single_right, lp.inner_single_right, RCLike.inner_apply, RCLike.inner_apply, one_mul] at h
      have h2 := congrArg (starRingEnd ℂ) h
      rw [Complex.conj_conj, map_mul, Complex.conj_conj, Complex.conj_ofReal] at h2
      exact h2
  · intro y hy
    exact memℓp_congr (lp.memℓp ((diagOp d).adjoint ⟨y, hy⟩)) fun i => (entry ⟨y, hy⟩ i).symm
  · intro y z hyz
    ext i
    rw [entry, diagOp_apply, hyz]

end MathlibExt.DiagonalOperator
