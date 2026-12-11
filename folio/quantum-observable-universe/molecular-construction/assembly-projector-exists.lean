import Mathlib.Data.List.Basic
import HeckeTemperleyLieb.TrivialCentralIdempotent

/-!
# QOU.Molecular.symmetric_assembly_projector_exists

For every strand-partition there exists the *data* of a symmetric-block
assembly projector: take the target Wedderburn block to be the one-row
partition `μ = (N)`.  The algebraic idempotency `e² = e` of the
corresponding element of `H_N(q)` is the `q`-Young-symmetriser / Wenzl
property, cited in the narrative — existence of the projector data is the
combinatorial precondition for it.

This deliberately proves only the combinatorial existence, keeping the
free (algebraic) fact distinct from the earned (physical) stability claim
made elsewhere.

## References
- [wenzl1988] https://doi.org/10.1007/BF01393695
- [kassel1995] Kassel, "Quantum Groups," GTM 155
-/

namespace QOU.Molecular

/-- Combinatorial data of an assembly projector: a strand-partition and a
    target Wedderburn block partitioning the same `N`. -/
structure AssemblyProjectorData where
  parts : List ℕ
  block : List ℕ
  block_total : block.sum = parts.sum

/-- For every strand-partition, the symmetric-block (`μ = (N)`) assembly
    projector data exists.  (Idempotency `e² = e` in `H_N(q)` is the
    `q`-Young-symmetriser property, cited in the narrative.) -/
-- Ref: [wenzl1988] https://doi.org/10.1007/BF01393695
-- Ref: [kassel1995] Kassel, "Quantum Groups," GTM 155
theorem symmetric_assembly_projector_exists (parts : List ℕ) :
    ∃ d : AssemblyProjectorData, d.parts = parts ∧ d.block = [parts.sum] :=
  ⟨{ parts := parts, block := [parts.sum], block_total := by simp }, rfl, rfl⟩

/-! ## The projector itself, in `H_N(q)`, with `e² = e`

`symmetric_assembly_projector_exists` above records only the combinatorial data. The
algebraic statement of `prop:assembly-projector-exists` is proved below from
`QOU.BraidKnot.TrivialCentralIdempotent` (the trivial-block idempotent of the
Iwahori–Hecke algebra over a commutative ring).

**Normalisation.** `QOU.Hecke.IwahoriHecke K Q n` is `H_{n+1}` in the Iwahori
normalisation `T_i² = (Q − 1)T_i + Q`. The block uses `σ_i² = (q − q⁻¹)σ_i + 1`. The two
agree under `Q = q²`, `σ_i = q⁻¹ T_i`: `symGen_quadratic` proves that the rescaled
generators satisfy the block's relation, so the statement is proved in the block's own
normalisation, realised inside `IwahoriHecke K (q²) n`. (That this realisation is the
whole of the block's algebra, an isomorphism of presentations, is not needed for the
existence of the idempotent and is not claimed here.)

**Genericity.** The hypothesis is `P(q²) ≠ 0`, `P` the Poincaré polynomial
`Σ_{w ∈ S_N} Q^{ℓ(w)}` of `S_N`, which is exactly what the construction divides by. The
product formula `P = Π_{k ≤ N} (1 + Q + ⋯ + Q^{k−1})`, which turns this into the
root-of-unity condition of the narrative, is proved here only for `N = 4`
(`TrivialCentralIdempotent.poincare_three`).

**Every strand-partition.** The element does not depend on `λ`; the theorem quantifies
over all generators, so in particular over the generators of every parabolic
subalgebra `H_λ`. -/

section HeckeProjector

open QOU.BraidKnot.TrivialCentralIdempotent
open QOU.Hecke.IwahoriHecke (σ σ_quadratic)

/-- The generator in the block's normalisation: `σ_i := q⁻¹ T_i` in `H_{n+1}(q²)`,
with `qinv` a named inverse of `q`. -/
noncomputable def symGen (K : Type*) [CommRing K] (q qinv : K) (n : ℕ) (i : Fin n) :
    QOU.Hecke.IwahoriHecke K (q ^ 2) n :=
  qinv • σ K (q ^ 2) n i

/-- The rescaled generators satisfy the block's quadratic relation
`σ_i² = (q − q⁻¹)σ_i + 1`. -/
theorem symGen_quadratic {K : Type*} [CommRing K] {q qinv : K} (hq : q * qinv = 1)
    (n : ℕ) (i : Fin n) :
    symGen K q qinv n i * symGen K q qinv n i = (q - qinv) • symGen K q qinv n i + 1 := by
  have h1 : qinv * qinv * (q ^ 2 - 1) = (q - qinv) * qinv := by
    linear_combination (q * qinv) * hq
  have h2 : qinv * qinv * q ^ 2 = 1 := by
    linear_combination (q * qinv + 1) * hq
  rw [symGen, smul_mul_smul_comm, σ_quadratic, smul_add, smul_smul, smul_smul, h1, h2,
    one_smul, ← smul_smul]

/-- Each rescaled generator acts on the trivial-block element by the scalar `q`. -/
theorem symGen_mul_e {K : Type*} [CommRing K] {q qinv : K} (hq : q * qinv = 1)
    (n : ℕ) (pinv : K) (i : Fin n) :
    symGen K q qinv n i * e (q := q ^ 2) (n := n) pinv = q • e (q := q ^ 2) (n := n) pinv := by
  rw [symGen, smul_mul_assoc, σ_mul_e, smul_smul]
  congr 1
  linear_combination q * hq

/-- **Proposition `prop:assembly-projector-exists`.** Let `K` be a field, `q ∈ K`
nonzero, `N = n + 1`, and suppose `q` is generic in the sense `P(q²) ≠ 0`, `P` the
Poincaré polynomial of `S_N`. Then there is `e ∈ H_N` such that `e² = e`, `e ≠ 0`, `e`
is central, and every generator `σ_i = q⁻¹ T_i` (which satisfies
`σ_i² = (q − q⁻¹)σ_i + 1`) acts on `e` as the scalar `q`. Since the conclusion holds for
every generator, it holds for the generators of every parabolic subalgebra `H_λ`, for
every strand-partition `λ` of `N`. The element is `e = P(q²)⁻¹ Σ_{w ∈ S_N} T_w`. -/
theorem symmetric_assembly_projector_idempotent {K : Type*} [Field K] (q : K) (hq : q ≠ 0)
    (n : ℕ) (hgen : poincare K (q ^ 2) n ≠ 0) :
    ∃ E : QOU.Hecke.IwahoriHecke K (q ^ 2) n,
      E * E = E ∧ E ≠ 0 ∧ (∀ a, a * E = E * a) ∧
      (∀ i : Fin n, symGen K q q⁻¹ n i * symGen K q q⁻¹ n i =
          (q - q⁻¹) • symGen K q q⁻¹ n i + 1) ∧
      (∀ i : Fin n, symGen K q q⁻¹ n i * E = q • E) := by
  have hP : poincare K (q ^ 2) n * (poincare K (q ^ 2) n)⁻¹ = 1 := mul_inv_cancel₀ hgen
  have hqi : q * q⁻¹ = 1 := mul_inv_cancel₀ hq
  exact ⟨e (poincare K (q ^ 2) n)⁻¹, e_mul_e hP, e_ne_zero hP,
    e_mem_center _, symGen_quadratic hqi n, symGen_mul_e hqi n _⟩

end HeckeProjector

end QOU.Molecular
