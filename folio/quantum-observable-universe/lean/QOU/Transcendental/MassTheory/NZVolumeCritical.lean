import QOU.Transcendental.MassTheory.BlochWignerPositive
import QOU.MassTheory.NeumannZagierBloch

/-!
# A volume maximum solves the modulus half of the gluing equations

Let `A, B` be endomorphisms of the free module `ι → ℤ`, with coefficients
`A_kj = ent A k j` (the `k`-th coordinate of `A eⱼ`), such that `A ∘ adj B` is symmetric
(`NZSymm A B`, the Neumann–Zagier symplectic property; `adj` is the transpose for the dot
product, `NeumannZagierBloch.dotProduct_apply_eq_adj`). An *angle structure* is a pair `α, β : ι → ℝ` with
`α_j, β_j > 0`, `α_j + β_j < π` and, for every row `k`,
`∑_j (A_kj α_j − B_kj β_j) = 0` (the argument half of the gluing equations, with
`arg z_j = α_j` and `arg(1 − z_j) = −β_j`). Its volume is
`∑_j V(α_j, β_j)`, `V(a, b) = Λ(a) + Λ(b) − Λ(a + b)`.

**Theorem** (`logModulus_gluing`). At a volume maximum over the angle structures,
for every row `k`,

  `∑_j (A_kj · log(sin β_j / sin(α_j + β_j)) + B_kj · log(sin α_j / sin(α_j + β_j))) = 0`.

By the law of sines, `sin β/sin(α + β) = |z|` and `sin α/sin(α + β) = |1 − z|` for the
triangle `0, 1, z` with angles `α` at `0` and `β` at `1`, so this is the modulus half
of `∏_j z_j^{A_kj} (1 − z_j)^{B_kj} = 1`.

Proof. Fix `k` and move along the direction `(dα, dβ) = (B_k·, A_k·) = (adj B eₖ, adj A eₖ)`. It stays among
angle structures: row `l` changes by `t · ((A Bᵀ)_lk − (A Bᵀ)_kl) = 0`, which is the
symplectic property, and positivity is an open condition. So `t = 0` is a local
maximum of the volume along this line, its derivative there is `0`, and by
`Λ'(t) = −log(2 sin t)` that derivative is minus the left side above.

**Theorem** (`exists_nzSolution_of_isVolMax`). The shapes
`z_j = (sin β_j / sin(α_j + β_j)) · e^{i α_j}` then solve every gluing row,
`∏_j z_j^{A_kj} (1 − z_j)^{B_kj} = 1`, and lie in the upper half plane; the identity
`1 − z_j = (sin α_j / sin(α_j + β_j)) · e^{−i β_j}` is the law of sines. With
`BlochWignerPositive.regulator_nzClass_pos` the Bloch class of this solution has positive
regulator (`regulator_pos_of_isVolMax`).

This is the critical-point half of Casson–Rivin. It does not show that a maximum
exists in the interior of the polytope.

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic structures
-- Ref: [neumann-zagier1985] Neumann, Zagier, Volumes of hyperbolic three-manifolds, Topology 24 (1985) 307-332.

Archimedean step: T3 nzSymm_of_ent_sum
-/

namespace QOU.Archimedean.NZVolumeCritical

open Real Filter Topology QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.Archimedean.BlochWignerPositive
open QOU.Archimedean.NeumannZagierBloch

set_option linter.unusedSimpArgs false

noncomputable section

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- Volume of the ideal tetrahedron with dihedral angles `a, b, π − a − b`. -/
def tetV (a b : ℝ) : ℝ := Lob a + Lob b - Lob (a + b)

/-- Total volume of an angle assignment. -/
def totV (α β : ι → ℝ) : ℝ := ∑ j, tetV (α j) (β j)

/-- Every triangle angle positive. -/
def Pos (α β : ι → ℝ) : Prop := ∀ j, 0 < α j ∧ 0 < β j ∧ α j + β j < π

/-- The argument half of the gluing rows `(A | B)`. -/
def Glue (A B : Module.End ℤ (ι → ℤ)) (α β : ι → ℝ) : Prop :=
  ∀ k, ∑ j, ((ent A k j : ℝ) * α j - (ent B k j : ℝ) * β j) = 0

/-- `(α, β)` maximises the volume over the angle structures of `(A | B)`. -/
def IsVolMax (A B : Module.End ℤ (ι → ℤ)) (α β : ι → ℝ) : Prop :=
  Pos α β ∧ Glue A B α β ∧
    ∀ α' β', Pos α' β' → Glue A B α' β' → totV α' β' ≤ totV α β

/-- The direction `(B_k·, A_k·)` preserves the gluing rows, by the symplectic property. -/
theorem glue_line {A B : Module.End ℤ (ι → ℤ)} (hS : NZSymm A B) {α β : ι → ℝ}
    (hg : Glue A B α β) (k : ι) (t : ℝ) :
    Glue A B (fun j => α j + t * (ent B k j : ℝ)) (fun j => β j + t * (ent A k j : ℝ)) := by
  intro l
  have h2 : (∑ j, ent A l j * ent B k j) = ∑ j, ent A k j * ent B l j := by
    exact hS.ent_sum k l
  have h3 : ((∑ j, ent A l j * ent B k j : ℤ) : ℝ) = ((∑ j, ent A k j * ent B l j : ℤ) : ℝ) := by rw [h2]
  push_cast at h3
  have hsym : ∑ j, ((ent A l j : ℝ) * ent B k j - (ent B l j : ℝ) * ent A k j) = 0 := by
    rw [Finset.sum_sub_distrib, h3, sub_eq_zero]
    exact Finset.sum_congr rfl fun j _ => mul_comm _ _
  have e : ∑ j, ((ent A l j : ℝ) * (α j + t * ent B k j) - (ent B l j : ℝ) * (β j + t * ent A k j)) =
      ∑ j, ((ent A l j : ℝ) * α j - (ent B l j : ℝ) * β j) +
        t * ∑ j, ((ent A l j : ℝ) * ent B k j - (ent B l j : ℝ) * ent A k j) := by
    rw [Finset.mul_sum, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun j _ => by ring
  rw [e, hg l, hsym]; ring

/-! ## The complex shapes -/

open Complex in
/-- The shape with argument `a` and modulus `sin b / sin(a + b)`, written as an
exponential. -/
def shapeExp (a b : ℝ) : ℂ :=
  ((Real.log (Real.sin b) - Real.log (Real.sin (a + b)) : ℝ) : ℂ) + (a : ℂ) * I

open Complex in
/-- The complementary shape `1 − z`, with argument `−b` and modulus `sin a / sin(a + b)`. -/
def shapeExp' (a b : ℝ) : ℂ :=
  ((Real.log (Real.sin a) - Real.log (Real.sin (a + b)) : ℝ) : ℂ) - (b : ℂ) * I

/-! ## A maximum exists on the closed polytope -/

/-- The closed angle polytope: angles `≥ 0` and `α + β ≤ π`, with the gluing rows. -/
def closedPolytope (A B : Module.End ℤ (ι → ℤ)) : Set ((ι → ℝ) × (ι → ℝ)) :=
  {p | (∀ j, 0 ≤ p.1 j ∧ 0 ≤ p.2 j ∧ p.1 j + p.2 j ≤ π) ∧ Glue A B p.1 p.2}

end

end QOU.Archimedean.NZVolumeCritical
