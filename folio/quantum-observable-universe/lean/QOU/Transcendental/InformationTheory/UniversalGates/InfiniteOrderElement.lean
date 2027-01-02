import QOU.Transcendental.InformationTheory.UniversalGates.WireMember
import QOU.Transcendental.InformationTheory.UniversalGates.ControlledNotMember
import QOU.InformationTheory.UniversalGates.Rotations
import MathlibExt.RootOfUnityRealPart

/-!
# An element of infinite order

Y. Shi, Both Toffoli and controlled-NOT need little help to do universal quantum computation,
Quantum Inf. Comput. 3 (2003), 84–92, arXiv:quant-ph/0205115v2.

Archimedean step: T3 `exists_infinite_order`
-/

set_option autoImplicit false

open scoped BigOperators

open MathlibExt.RealKernel

namespace QOU.InformationTheory.ToffoliHadamard.Universal

variable {n : ℕ} {G : Set (RealGate ℝ)}

/-- **An element of infinite order.** For a rotation by an angle that is not a multiple of an eighth
of a turn, the rotation or its product with a controlled NOT has infinite order. -/
theorem exists_infinite_order (hG : ∀ g ∈ G, IsOrthogonal g.kernel) (hcn : cnotGate ∈ G) {c s : ℝ}
    (hS : oneGate (rotGate c s) ∈ G) (hcs : c ^ 2 + s ^ 2 = 1) (hc : c ≠ 0) (hs : s ≠ 0)
    (hne : c ^ 2 ≠ s ^ 2) :
    ∃ g ∈ circuitGroup hG 2, ∀ n : ℕ, 0 < n → g ^ n ≠ 1 := by
  by_contra hcon
  push_neg at hcon
  obtain ⟨u, hu, hu'⟩ := exists_wire_mem hG hS (0 : Fin 2)
  obtain ⟨v, hv, hv'⟩ := exists_wire_mem hG hS (1 : Fin 2)
  obtain ⟨w, hw, hw'⟩ := exists_cnot_mem hG hcn (show (0 : Fin 2) ≠ 1 by decide)
  rw [wireKernel_rot] at hu' hv'
  -- the rotation has finite order, so `c + i s` is a root of unity
  let z : ℂ := ⟨c, s⟩
  have hone : op (rotKernel (1 : ℝ) 0 (0 : Fin 2)) = 1 := by
    ext1 Φ; refine PiLp.ext fun x => ?_
    change applyRealOp (rotKernel (1 : ℝ) 0 0) Φ x = _
    rw [← wireKernel_rot, applyRealOp_wireKernel, Fintype.sum_bool]
    cases hx : x 0 <;> simp [rotGate] <;> rw [← hx, Function.update_eq_self]
  have hpow : ∀ k : ℕ, ((u ^ k : unitary (WireOp 2)) : WireOp 2) =
      op (rotKernel (z ^ k).re (z ^ k).im 0) := by
    intro k
    induction k with
    | zero => simpa using hone.symm
    | succ k ih =>
      rw [pow_succ, Submonoid.coe_mul, ih, hu', ← op_kmul, rotKernel_mul, pow_succ,
        Complex.mul_re, Complex.mul_im]
  obtain ⟨a, ha, hua⟩ := hcon u hu
  have hza : z ^ a = 1 := by
    have h1 := hpow a
    rw [hua, OneMemClass.coe_one, ← hone] at h1
    have h2 := op.injective h1
    have h3 := congrFun (congrFun h2 (b2 false false)) (b2 false false)
    have h4 := congrFun (congrFun h2 (b2 true false)) (b2 false false)
    simp only [rotKernel_zero, if_true, if_false, reduceCtorEq] at h3 h4
    exact Complex.ext h3.symm h4.symm
  -- the mixing operator has finite order, so `2 c ^ 2` is an algebraic integer
  obtain ⟨b, hb, hub⟩ := hcon (u * (v * w)) (mul_mem hu (mul_mem hv hw))
  have hmix : ((u * (v * w) : unitary (WireOp 2)) : WireOp 2) = op (mixKernel c s) := by
    rw [Submonoid.coe_mul, Submonoid.coe_mul, hu', hv', hw', ← op_kmul, ← op_kmul]; rfl
  let p : WireSpace 2 := WithLp.toLp 2 planeVec
  have hint : IsIntegral ℤ (2 * c ^ 2) := by
    refine MathlibExt.isIntegral_of_recurrence (M := WireSpace 2)
      (op (mixKernel c s)).toLinearMap hb ?_ (v := p) (fun h => ?_) ?_
    · have h1 : op (mixKernel c s) ^ b = 1 := by
        rw [← hmix, ← SubmonoidClass.coe_pow, hub]; rfl
      have h2 : ∀ k : ℕ, (op (mixKernel c s)).toLinearMap ^ k =
          (op (mixKernel c s) ^ k).toLinearMap := by
        intro k
        induction k with
        | zero => rfl
        | succ k ih => rw [pow_succ, pow_succ, ih]; rfl
      rw [h2, h1]; rfl
    · have := congrArg (fun v : WireSpace 2 => v (b2 false false)) h
      simp [p, planeVec] at this
    · refine PiLp.ext fun x => ?_
      exact mix_recurrence hcs x
  have hre : (z ^ 2).re = 2 * c ^ 2 - 1 := by
    rw [pow_two, Complex.mul_re]; change c * c - s * s = _; linarith
  have hw2 : (z ^ 2) ^ a = 1 := by rw [← pow_mul, mul_comm, pow_mul, hza, one_pow]
  have hint2 : IsIntegral ℤ (((z ^ 2).re : ℝ) : ℂ) := by
    rw [hre]
    exact (hint.sub isIntegral_one).map (Complex.ofRealHom.toIntAlgHom)
  rcases MathlibExt.re_of_isIntegral ha hw2 hint2 with h | h
  · exact hne (by rw [hre] at h; linarith)
  · rw [hre] at h
    rcases eq_or_eq_neg_of_abs_eq h with h | h
    · exact hs (pow_eq_zero_iff two_ne_zero |>.1 (by linarith))
    · exact hc (pow_eq_zero_iff two_ne_zero |>.1 (by linarith))

end QOU.InformationTheory.ToffoliHadamard.Universal
