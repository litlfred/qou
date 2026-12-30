import MathlibExt.DiagonalOperator.Spectrum
import Mathlib.Analysis.Normed.Operator.Compact

/-!
# Entries of a diagonal operator

* `isCompactOperator_functional`: a bounded functional is a compact operator, and `entryL i` is the functional of the entry `i`.
* `isClosed_entries`: if only finitely many entries of `d` lie in each bounded interval, the set of the entries is closed.
-/

set_option autoImplicit false

namespace MathlibExt.DiagonalOperator

variable {ι : Type*}

theorem isCompactOperator_functional {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] (φ : E →L[ℂ] ℂ) :
    IsCompactOperator φ :=
  ⟨Metric.closedBall 0 1, isCompact_closedBall _ _,
    φ.continuous.continuousAt.preimage_mem_nhds (by rw [map_zero]; exact Metric.closedBall_mem_nhds _ one_pos)⟩

/-- The `i`-th entry, as a bounded functional. -/
noncomputable def entryL (i : ι) : L2 ι →L[ℂ] ℂ :=
  LinearMap.mkContinuous { toFun := fun v => v i, map_add' := fun _ _ => rfl, map_smul' := fun _ _ => rfl } 1
    fun v => by rw [one_mul]; exact lp.norm_apply_le_norm (by norm_num) v i

/-- The entries themselves are the whole spectrum in that case. -/
theorem isClosed_entries {d : ι → ℝ} (hd : ∀ B : ℝ, {i | |d i| ≤ B}.Finite) :
    closure (Set.range fun i => (d i : ℂ)) = Set.range fun i => (d i : ℂ) := by
  refine Set.Subset.antisymm (fun c hc => ?_) subset_closure
  by_contra hn
  have hfin := (hd (‖c‖ + 1)).image fun i => (d i : ℂ)
  have hcn : c ∈ ((fun i => (d i : ℂ)) '' {i | |d i| ≤ ‖c‖ + 1})ᶜ := fun ⟨i, _, h⟩ => hn ⟨i, h⟩
  obtain ⟨ε, hε, hb⟩ := Metric.isOpen_iff.mp hfin.isClosed.isOpen_compl c hcn
  obtain ⟨_, ⟨i, rfl⟩, hi⟩ := Metric.mem_closure_iff.mp hc (min ε 1) (lt_min hε one_pos)
  rw [dist_comm] at hi
  refine hb (Metric.mem_ball.mpr (hi.trans_le (min_le_left _ _))) ⟨i, ?_, rfl⟩
  have h1 := hi.trans_le (min_le_right _ _)
  rw [dist_eq_norm] at h1
  have := norm_sub_norm_le (d i : ℂ) c
  rw [Complex.norm_real, Real.norm_eq_abs] at this
  show |d i| ≤ _
  linarith

end MathlibExt.DiagonalOperator
