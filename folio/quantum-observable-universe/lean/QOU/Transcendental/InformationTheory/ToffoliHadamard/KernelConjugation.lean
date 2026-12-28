import QOU.Transcendental.InformationTheory.ToffoliHadamard.WireOperators
import QOU.InformationTheory.ToffoliHadamardPlanes

/-!
# Conjugating a kernel by a circuit

`conjKernel` applies a circuit to both variables of a kernel. On operators this is conjugation by
the unitary of the circuit.

Archimedean step: T3 `kernelOp_conj`
-/

namespace QOU.InformationTheory.ToffoliHadamard

/-- The operator of `conjKernel s C κ` is `U κ U*`, with `U` the unitary of the circuit `C`. -/
theorem kernelOp_conj {s : ℝ} (hs : 2 * s ^ 2 = 1) (C : THCircuit 3) (κ : BitVec 3 → BitVec 3 → ℝ) :
    kernelOp (conjKernel s C κ) =
      ((C.reverse.map (gateU hs)).prod : unitary (WireOp 3)).1 * kernelOp κ *
        star ((C.reverse.map (gateU hs)).prod : unitary (WireOp 3)).1 := by
  set U := ((C.reverse.map (gateU hs)).prod : unitary (WireOp 3)) with hU
  have hUv : ∀ v : WireSpace 3, U.1 v = evalTHCircuit s C v := prod_gateU_apply hs C
  ext1 v
  ext x
  have hadj : ∀ w : WireSpace 3, ∑ y, evalTHCircuit s C w y * v y = ∑ y, w y * (star U.1 v) y := by
    intro w
    have h := ContinuousLinearMap.adjoint_inner_right U.1 w v
    have hin : ∀ v w : WireSpace 3, inner ℝ v w = ∑ y, v y * w y := fun v w => by
      rw [PiLp.inner_apply]; exact Finset.sum_congr rfl fun y _ => by simp [mul_comm]
    rw [hin, hin, hUv] at h
    exact h.symm
  have hsum : ∀ (f : BitVec 3 → WireSpace 3) (x : BitVec 3), (∑ y, f y) x = ∑ y, f y x := fun f x =>
    map_sum (EuclideanSpace.proj (𝕜 := ℝ) x) f Finset.univ
  have hlin : ∀ (F : BitVec 3 → BitVec 3 → ℝ) (a : BitVec 3 → ℝ),
      ∑ y, evalTHCircuit s C (fun x' => F x' y) x * a y =
        evalTHCircuit s C (fun x' => ∑ y, F x' y * a y) x := by
    intro F a
    let w : BitVec 3 → WireSpace 3 := fun y => WithLp.toLp 2 fun x' => F x' y
    have h1 : U.1 (∑ y, a y • w y) = ∑ y, a y • U.1 (w y) := by simp [map_sum]
    have h2 := congrArg (fun v : WireSpace 3 => v x) h1
    rw [hUv] at h2
    have e1 : (∑ y, a y • w y : WireSpace 3) = WithLp.toLp 2 fun x' => ∑ y, F x' y * a y := by
      ext x'
      rw [hsum]
      exact Finset.sum_congr rfl fun y _ => mul_comm _ _
    rw [e1] at h2
    rw [h2, hsum]
    refine Finset.sum_congr rfl fun y _ => ?_
    change _ = a y * U.1 (w y) x
    rw [hUv]; exact mul_comm _ _
  change ∑ y, conjKernel s C κ x y * v y = _
  simp only [conjKernel]
  rw [hlin (fun x' y => evalTHCircuit s C (κ x') y) v]
  change _ = U.1 (kernelOp κ (star U.1 v)) x
  rw [hUv]
  congr 1
  funext x'
  exact hadj (WithLp.toLp 2 (κ x'))

end QOU.InformationTheory.ToffoliHadamard
