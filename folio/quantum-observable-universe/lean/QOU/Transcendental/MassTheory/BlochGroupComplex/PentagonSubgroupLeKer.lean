import QOU.Transcendental.MassTheory.BlochGroupComplex.LiftFunGen

/-!
# `BlochGroupComplex`, step 2 of 12: `pentagonSubgroup_le_ker`

Split from `QOU.Transcendental.MassTheory.BlochGroupComplex` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochGroupComplex.lean`.

Archimedean step: T3 pentagonSubgroup_le_ker
-/

namespace QOU.Archimedean.BlochGroupComplex
open _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller
open QOU.Archimedean.SubstantiveFillers QOU.Archimedean.FiveTermProof
noncomputable section

/-- A function satisfying Suslin's five-term relation on admissible pairs. -/
def FiveTermSolution (f : ℂ → ℝ) : Prop :=
  ∀ x y : ℂ, Admissible x y →
    f x - f y + f (y / x) - f ((1 - x⁻¹) / (1 - y⁻¹)) + f ((1 - x) / (1 - y)) = 0

/-- A five-term solution kills the five-term subgroup. -/
theorem pentagonSubgroup_le_ker {f : ℂ → ℝ} (hf : FiveTermSolution f) :
    pentagonSubgroup ≤ (liftFun f).ker := by
  refine (AddSubgroup.closure_le _).2 ?_
  rintro r ⟨x, y, h, rfl⟩
  obtain ⟨hx0, hx1, hy0, hy1, hxy⟩ := id h
  obtain ⟨⟨a0, a1⟩, ⟨b0, b1⟩, ⟨c0, c1⟩⟩ := fiveArgs_admissible ⟨hx0.isUnit,
    (sub_ne_zero.2 (Ne.symm hx1)).isUnit, hy0.isUnit, (sub_ne_zero.2 (Ne.symm hy1)).isUnit,
    (sub_ne_zero.2 hxy).isUnit⟩
  simp only [Ring.inverse_eq_inv, ← div_eq_mul_inv] at a0 a1 b0 b1 c0 c1
  simp only [SetLike.mem_coe, AddMonoidHom.mem_ker, fiveRel, map_add, map_sub,
    liftFun_gen f hx0 hx1, liftFun_gen f hy0 hy1, liftFun_gen f a0 a1,
    liftFun_gen f b0 b1, liftFun_gen f c0 c1]
  exact hf x y h

end
end QOU.Archimedean.BlochGroupComplex
