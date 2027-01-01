import QOU.Transcendental.InformationTheory.UniversalGates.WireMember
import QOU.Transcendental.InformationTheory.UniversalGates.TangentKernels
import QOU.InformationTheory.UniversalGates.Simulation
import QOU.Transcendental.InformationTheory.ToffoliHadamard.AharonovTangent

/-!
# The group of the Toffoli and Hadamard gates on three wires

Y. Shi, Both Toffoli and controlled-NOT need little help to do universal quantum computation,
Quantum Inf. Comput. 3 (2003), 84–92, arXiv:quant-ph/0205115v2.

Archimedean step: T3 `full_three_wires`
-/

set_option autoImplicit false

open scoped BigOperators

open MathlibExt.RealKernel

namespace QOU.InformationTheory.ToffoliHadamard.Universal

/-- The three-wire group of the Toffoli and Hadamard gates has every skew tangent direction. -/
theorem full_three_wires {G : Set (RealGate ℝ)} (hG : ∀ g ∈ G, IsOrthogonal g.kernel) {r : ℝ}
    (hr : 2 * r ^ 2 = 1) (ht : toffoliGate ∈ G) (hh : oneGate (reflGate r r) ∈ G)
    {κ : BitVec 3 → BitVec 3 → ℝ} (hκ : ∀ x y, κ x y = -κ y x) :
    κ ∈ tangentKernels (circuitGroup hG 3) := by
  have hle : wireGroup hr ≤ circuitGroup hG 3 := by
    refine Subgroup.topologicalClosure_minimal _ ((Subgroup.closure_le _).2 ?_)
      (Subgroup.isClosed_topologicalClosure _)
    rintro _ ⟨⟨g, hg⟩, rfl⟩
    cases g with
    | hadamard i =>
      obtain ⟨u, hu, hu'⟩ := exists_wire_mem hG hh i
      refine (congrArg (· ∈ circuitGroup hG 3) (Subtype.ext ?_)).mpr hu
      rw [hu']
      ext1 v; refine PiLp.ext fun x => ?_
      refine Eq.trans ?_ (applyRealOp_wireKernel _ i _ x).symm
      rw [Fintype.sum_bool]
      change r * (v (Function.update x i false) +
        (if x i then (-1 : ℝ) else 1) * v (Function.update x i true)) = _
      cases x i <;> simp [reflGate] <;> ring
    | toffoli a b t ha hb =>
      have hab : a ≠ b := hg
      have hσ : Function.Injective fun x : Fin 3 =>
          if x = 0 then a else if x = 1 then b else t := by
        intro x y h
        fin_cases x <;> fin_cases y <;> simp_all [ha.symm, hb.symm, hab.symm]
      refine (congrArg (· ∈ circuitGroup hG 3) (Subtype.ext ?_)).mpr
        (gateU'_mem hG ⟨toffoliGate, ht, ⟨_, hσ⟩⟩)
      refine Eq.trans ?_ (congrArg op (place_toffoli hσ)).symm
      ext1 v; refine PiLp.ext fun x => ?_
      exact (applyRealOp_permKernel _ _ x).symm
  have hw : ∀ i j : BitVec 3, (fun x y => (if x = i ∧ y = j then (1 : ℝ) else 0) -
      if x = j ∧ y = i then 1 else 0) ∈ tangentKernels (circuitGroup hG 3) := by
    intro i j
    change op _ ∈ tangentSpace (circuitGroup hG 3)
    obtain ⟨c, hc, h⟩ := wedgeOp_basis_mem_tangentSpace hr i j
    refine ⟨c, hc, fun t => ?_⟩
    obtain ⟨g, hg, hgt⟩ := h t
    refine ⟨g, hle hg, le_of_eq_of_le ?_ hgt⟩
    congr 3
    ext1 v; refine PiLp.ext fun x => ?_
    have hin : ∀ i : BitVec 3, inner ℝ (EuclideanSpace.basisFun (BitVec 3) ℝ i) v = v i := by
      intro i
      simp [EuclideanSpace.inner_single_left]
    change _ = inner ℝ (EuclideanSpace.basisFun (BitVec 3) ℝ j) v *
        EuclideanSpace.basisFun (BitVec 3) ℝ i x -
      inner ℝ (EuclideanSpace.basisFun (BitVec 3) ℝ i) v *
        EuclideanSpace.basisFun (BitVec 3) ℝ j x
    rw [hin, hin, op_apply]
    simp only [sub_mul, Finset.sum_sub_distrib, ite_mul, one_mul, zero_mul, ite_and]
    by_cases h1 : x = i <;> by_cases h2 : x = j <;> simp [h1, h2, PiLp.single_apply]
  have hsum : κ = ∑ p : BitVec 3 × BitVec 3, (1 / 2 * κ p.1 p.2) •
      fun x y => (if x = p.1 ∧ y = p.2 then (1 : ℝ) else 0) -
        if x = p.2 ∧ y = p.1 then 1 else 0 := by
    funext x y
    rw [Finset.sum_apply, Finset.sum_apply]
    simp only [Pi.smul_apply, smul_eq_mul, mul_sub, mul_ite, mul_one, mul_zero,
      Finset.sum_sub_distrib]
    rw [Finset.sum_eq_single (x, y), Finset.sum_eq_single (y, x)]
    · simp only [and_self, if_true]; rw [hκ y x]; ring
    · rintro ⟨a, b⟩ _ h
      exact if_neg fun ⟨h1, h2⟩ => h (by rw [h1, h2])
    · simp
    · rintro ⟨a, b⟩ _ h
      exact if_neg fun ⟨h1, h2⟩ => h (by rw [h1, h2])
    · simp
  rw [hsum]
  exact Submodule.sum_mem _ fun p _ => Submodule.smul_mem _ _ (hw p.1 p.2)

end QOU.InformationTheory.ToffoliHadamard.Universal
