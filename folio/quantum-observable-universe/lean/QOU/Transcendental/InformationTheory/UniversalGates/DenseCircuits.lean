import QOU.Transcendental.InformationTheory.UniversalGates.CircuitOperator
import Mathlib.Topology.Algebra.Group.SubmonoidClosure

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Circuits are dense in the closed group

Y. Shi, Both Toffoli and controlled-NOT need little help to do universal quantum computation,
Quantum Inf. Comput. 3 (2003), 84–92, arXiv:quant-ph/0205115v2.

Archimedean step: T3 `exists_circuit_near`
-/

set_option autoImplicit false

open scoped BigOperators
open Filter Topology

open MathlibExt.RealKernel

namespace QOU.InformationTheory.ToffoliHadamard.Universal

variable {k n : ℕ}

/-- The adjoint is compatible with real scalars; stated so that instance search finds it at once. -/
instance (k : ℕ) : StarModule ℝ (WireOp k) := inferInstance

/-- **Circuits are dense in the closed group.** -/
theorem exists_circuit_near {G : Set (RealGate ℝ)} (hG : ∀ g ∈ G, IsOrthogonal g.kernel)
    {u : unitary (WireOp n)} (hu : u ∈ circuitGroup hG n) {ε : ℝ} (hε : 0 < ε) :
    ∃ C : Circuit G n, ∀ Φ : RealQState ℝ n,
      normSq (fun x => C.eval Φ x - (u : WireOp n) (WithLp.toLp 2 Φ : WireSpace n) x) ≤
        ε ^ 2 * normSq Φ := by
  have hcl : u ∈ closure (Submonoid.closure (Set.range (gateU' hG (n := n))) :
      Set (unitary (WireOp n))) := by
    have : CompactSpace (unitary (WireOp n)) := isCompact_iff_compactSpace.1 isCompact_unitary
    rw [closure_submonoidClosure_eq_closure_subgroupClosure]; exact hu
  obtain ⟨w, hw, hdist⟩ := Metric.mem_closure_iff.1 hcl ε hε
  obtain ⟨L, hL, rfl⟩ := Submonoid.exists_list_of_mem_closure hw
  obtain ⟨C, rfl⟩ : ∃ C : Circuit G n, C.reverse.map (gateU' hG) = L := by
    obtain ⟨C, rfl⟩ : L ∈ Set.range (List.map (gateU' hG)) := by
      rw [Set.range_list_map]; exact hL
    exact ⟨C.reverse, by rw [List.reverse_reverse]⟩
  refine ⟨C, fun Φ => ?_⟩
  let v : WireSpace n := WithLp.toLp 2 Φ
  have h0 : ‖(((C.reverse.map (gateU' hG)).prod : unitary (WireOp n)) : WireOp n) - u‖ ≤ ε := by
    have := hdist.le
    rwa [Subtype.dist_eq, dist_comm, dist_eq_norm] at this
  have h1 := ContinuousLinearMap.le_of_opNorm_le _ h0 v
  have h2 := pow_le_pow_left₀ (norm_nonneg _) h1 2
  rw [mul_pow, norm_sq_wire, norm_sq_wire] at h2
  refine le_trans (le_of_eq (congrArg normSq (funext fun x => ?_))) h2
  exact congrArg (· - (u : WireOp n) v x) (congrFun (prod_gateU'_apply hG C v) x).symm

end QOU.InformationTheory.ToffoliHadamard.Universal
