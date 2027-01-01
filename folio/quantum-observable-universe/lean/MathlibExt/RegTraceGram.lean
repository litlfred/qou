import MathlibExt.TraceFormSemisimple
import Mathlib.LinearAlgebra.Matrix.BilinearForm
import Mathlib.LinearAlgebra.Basis.Basic
import Mathlib.LinearAlgebra.Matrix.Adjugate
import Mathlib.Algebra.GroupWithZero.NonZeroDivisors

/-!
# QOU.MathlibExt.RegTraceGram — the Gram-determinant criterion

Brick B2f-core (epic `qou-hnhg`).  Packages the regular trace form
`regTraceForm` as a genuine `LinearMap.BilinForm`, so all of Mathlib's
Gram-determinant machinery applies to it.  In particular
`LinearMap.BilinForm.nondegenerate_iff_det_ne_zero` gives, for any finite
basis `b`,

  `(regTraceBilin).Nondegenerate  ↔  det (Gram matrix of regTraceBilin in b) ≠ 0`,

so the abstract semisimplicity keystone (B3d) becomes a **determinant
condition**:

> `H` is semisimple ⟸ the Gram matrix of the regular trace form has
> nonzero determinant.

For the Iwahori–Hecke algebra `H_2(q)` the determinant is `[2]_q²`
(`H2TraceForm`). In characteristic `p` the determinant vanishes as soon as `p`
divides the degree of a block, so this route does not give Wenzl's criterion in
every characteristic. The criterion is proved in
`BraidKnotOctonion.HeckeSemisimpleCriterion`. The packaging and the
`nondegenerate ⇒ semisimple` direction are proven here, sorry-free.
-/

namespace MathlibExt

open Algebra LinearMap

variable (K A : Type*) [CommRing K] [Ring A] [Algebra K A]

/-- The **regular trace form as a bilinear form**:
    `B(x, y) = trace(L_{xy})`.  Being a genuine `LinearMap.BilinForm`,
    it plugs into Mathlib's Gram-matrix / determinant API. -/
noncomputable def regTraceBilin : LinearMap.BilinForm K A :=
  LinearMap.compr₂ (LinearMap.mul K A)
    ((LinearMap.trace K A).comp (Algebra.lmul K A).toLinearMap)

variable {K A}

@[simp] theorem regTraceBilin_apply (x y : A) :
    regTraceBilin K A x y = regTraceForm K A x y := rfl

/-- **Abstract semisimplicity from the bilinear form's nondegeneracy
    (sorry-free).**  Restates the B3d keystone through `regTraceBilin`,
    so that Mathlib's `nondegenerate_iff_det_ne_zero` — applied to
    `regTraceBilin` — turns semisimplicity into a Gram-determinant
    condition on any chosen basis.

    Port note (Mathlib 56a0058): `BilinForm.Nondegenerate` now means left- *and*
    right-separating; the hypothesis used to be the left-separating condition alone, so it
    is now spelled `SeparatingLeft` to keep the statement unchanged. -/
theorem isSemisimpleRing_of_regTraceBilin_nondegenerate
    [IsArtinianRing K] [IsReduced K] [Module.Finite K A]
    (h : (regTraceBilin K A).Nondegenerate) : IsSemisimpleRing A :=
  isSemisimpleRing_of_regTraceForm_nondegenerate fun x hx =>
    h.1 x fun y => (regTraceBilin_apply x y).trans (hx y)

/-- **A Gram determinant that is not a zero divisor gives a nondegenerate form**, for any
    bilinear form over any commutative ring: `B(x, b_j) = 0` for all `j` says the coordinate
    vector of `x` is killed by the Gram matrix `G`, hence (multiply by the adjugate) by
    `det G`. -/
theorem bilin_nondegenerate_of_det_mem_nonZeroDivisors {M : Type*} [AddCommGroup M] [Module K M]
    {ι : Type*} [Fintype ι] [DecidableEq ι] (b : Module.Basis ι K M) {B : LinearMap.BilinForm K M}
    (h : (BilinForm.toMatrix b B).det ∈ nonZeroDivisors K) : B.Nondegenerate := by
  let G := BilinForm.toMatrix b B
  have hadj' : ∀ i k, ∑ j, G.adjugate i j * G j k = if i = k then G.det else 0 := fun i k =>
    (congrFun₂ G.adjugate_mul i k).trans (by by_cases hik : i = k <;> simp [hik])
  refine ⟨fun x hx => ?_, fun y hy => ?_⟩
  swap
  · have hv : ∀ i, ∑ j, G i j * b.repr y j = 0 := fun i => by
      rw [← hy (b i)]
      simpa only [G, BilinForm.toMatrix_apply, map_sum, map_smul, smul_eq_mul, mul_comm] using
        congrArg (fun z => B (b i) z) (b.sum_repr y)
    refine b.repr.injective (Finsupp.ext fun k => ?_)
    rw [map_zero, Finsupp.zero_apply, ← mul_right_mem_nonZeroDivisors_eq_zero_iff h]
    calc b.repr y k * G.det = ∑ j, (∑ i, G.adjugate k i * G i j) * b.repr y j := by
          simp_rw [hadj']; simp [mul_comm]
      _ = ∑ i, G.adjugate k i * ∑ j, G i j * b.repr y j := by
          simp only [Finset.mul_sum, Finset.sum_mul, mul_assoc]; exact Finset.sum_comm
      _ = 0 := by simp [hv]
  have hv : ∀ j, ∑ i, b.repr x i * G i j = 0 := fun j => by
    rw [← hx (b j)]
    simpa only [G, BilinForm.toMatrix_apply, map_sum, map_smul, LinearMap.sum_apply,
      LinearMap.smul_apply, smul_eq_mul] using congrArg (fun y => B y (b j)) (b.sum_repr x)
  have hadj : ∀ i k, ∑ j, G i j * G.adjugate j k = if i = k then G.det else 0 := fun i k =>
    (congrFun₂ G.mul_adjugate i k).trans (by by_cases hik : i = k <;> simp [hik])
  refine b.repr.injective (Finsupp.ext fun k => ?_)
  rw [map_zero, Finsupp.zero_apply, ← mul_right_mem_nonZeroDivisors_eq_zero_iff h]
  calc b.repr x k * G.det = ∑ i, b.repr x i * ∑ j, G i j * G.adjugate j k := by simp [hadj]
    _ = ∑ j, (∑ i, b.repr x i * G i j) * G.adjugate j k := by
        simp only [Finset.mul_sum, Finset.sum_mul, mul_assoc]; exact Finset.sum_comm
    _ = 0 := by simp [hv]

/-- **Gram determinant ⟹ semisimple**, over a reduced Artinian commutative ring: it is enough
    that the determinant is not a zero divisor. -/
theorem isSemisimpleRing_of_regTraceGram_det_mem_nonZeroDivisors
    [IsArtinianRing K] [IsReduced K]
    {ι : Type*} [Fintype ι] [DecidableEq ι] (b : Module.Basis ι K A)
    (h : (BilinForm.toMatrix b (regTraceBilin K A)).det ∈ nonZeroDivisors K) :
    IsSemisimpleRing A :=
  haveI : Module.Finite K A := .of_basis b
  isSemisimpleRing_of_regTraceBilin_nondegenerate (K := K)
    (bilin_nondegenerate_of_det_mem_nonZeroDivisors b h)

/-- **Gram-determinant ⟹ semisimple, explicit-matrix form (sorry-free).**
    The field case. (An Artinian domain is a field, so with `≠ 0` this is the general case.)
    For any finite basis `b` of `A`, a nonzero determinant of the regular
    trace form's Gram matrix `BilinForm.toMatrix b (regTraceBilin K A)`
    forces semisimplicity.  The Gram entries are the observable traces
    `toMatrix b (regTraceBilin) i j = regTraceForm K A (b i) (b j)
    = tr(L_{b_i b_j})` (`BilinForm.toMatrix_apply` ∘ `regTraceBilin_apply`).

    This is the exact hook a `T_w`-basis Gram computation plugs into:
    supply the basis `b` (brick `qou-lrz1`) and the determinant value
    `det = [n]_q!` (brick `qou-twwf`), and semisimplicity of `H_n(q)`
    follows — no further Hecke input.  The `n = 2` value is already
    computed concretely in `QOU.Hecke.H2CompanionRep`. -/
theorem isSemisimpleRing_of_regTraceGram_det_ne_zero
    {K A : Type*} [CommRing K] [IsDomain K] [IsArtinianRing K] [Ring A] [Algebra K A]
    {ι : Type*} [Fintype ι] [DecidableEq ι] (b : Module.Basis ι K A)
    (h : (BilinForm.toMatrix b (regTraceBilin K A)).det ≠ 0) :
    IsSemisimpleRing A :=
  isSemisimpleRing_of_regTraceGram_det_mem_nonZeroDivisors b (mem_nonZeroDivisors_of_ne_zero h)

/-- **Gram entries are the observable regular-trace values (sorry-free).**
    Records that the `(i, j)` entry of the Gram matrix in a basis `b` is
    `tr(L_{b_i b_j})`, so a `T_w`-basis Gram computation is literally a
    table of Markov-trace observables. -/
@[simp] theorem regTraceGram_toMatrix_apply
    {ι : Type*} [Fintype ι] [DecidableEq ι] (b : Module.Basis ι K A) (i j : ι) :
    BilinForm.toMatrix b (regTraceBilin K A) i j = regTraceForm K A (b i) (b j) := by
  rw [BilinForm.toMatrix_apply, regTraceBilin_apply]

end MathlibExt
