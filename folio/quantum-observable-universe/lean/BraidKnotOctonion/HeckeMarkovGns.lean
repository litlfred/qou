import BraidKnotOctonion.JimboActionKernel
import BraidKnotOctonion.WtraceTwistedPositivity
import CompactQuantumMetrics.AlgebraicGnsEmbedding
import BraidKnotOctonion.TLKernelThreshold

/-!
# The Markov-trace GNS construction on the Hecke tower, for every real `q > 0`

Lean backing for `prop:algebraic-gns-embedding` at each finite level of the tower.

## Results

* `Hecke.dag_dag` — the anti-involution `†` of `H_n(q)` fixing every `σᵢ`
  (`Hecke.dag`) is an involution, over any commutative ring.
* `jimbo_dag` — the Jimbo representation `ρ : H_{n+1}(q) → End(V^{⊗(n+1)})`, `dim V = 2`,
  sends `†` to the matrix transpose. The generators act by symmetric matrices
  (`rCheck_transpose`), and `†` reverses products as the transpose does.
* `jimboTrace_dag`, `jimboTrace_mul_dag_nonneg` — the convention-D Markov trace
  `tr(x) = Tr(K^{⊗(n+1)} ρ(x)) / (1+q²)^{n+1}`, `K = diag(1, q²)`, is hermitian and
  positive on `x · x†` for every real `q ≠ 0`. Positivity is a sum of squares weighted by
  the positive diagonal `K^{⊗(n+1)}`; no Wedderburn weights and no genericity of `q` enter.
* `jimboTrace_mul_dag_eq_zero_iff`, `jimboTrace_dag_mul_eq_zero_iff` — `tr(x x†) = 0` iff
  `ρ(x) = 0`: the GNS null set is the kernel of the Jimbo representation.
* `jimbo_eq_zero_iff_P` — for real `q > 0` that kernel is the Temperley–Lieb kernel: `ρ(x) = 0`
  iff the image of `x` under `σᵢ ↦ q − eᵢ` vanishes.
* `markov_trace_positive_hermitian`, `markov_gns_construction` — the bundled hypothesis (P) of
  `prop:algebraic-gns-embedding` for `H_{n+1}(q)` with `†` as star, and the GNS construction
  it yields.

The trace here is the convention-D Markov trace of the tower: `jimboMarkov` shows it is a
Markov trace family at `z = q³/(q²+1)`, and any other one equals it
(`HeckeCoset.markovTrace_unique`).

## Base ring

The involution `†` and its compatibility with the tower are over any commutative ring. The
Jimbo statements are over `ℝ`, the field the proposition is about (`q > 0` real): the
positivity argument is that a positive diagonal matrix makes `X ↦ Tr(K X Xᵀ)` positive
definite.

-- Ref: [jones1985]; [wenzl1988]; [jimbo1986]; [leitner2026] observations,
-- `prop:algebraic-gns-embedding`
-/

namespace QOU.SchurWeyl

namespace Hecke

variable (K : Type*) [CommRing K] (q qi : K) (n : ℕ)

/-- `† ∘ †` as an algebra map: `H → Hᵐᵒᵖ → Hᵐᵒᵖᵐᵒᵖ → H`. -/
noncomputable def dagDag : Hecke K q qi n →ₐ[K] Hecke K q qi n :=
  ((AlgEquiv.opOp K (Hecke K q qi n)).symm.toAlgHom.comp
    (AlgHom.op (dagOp K q qi n))).comp (dagOp K q qi n)

theorem dagDag_apply (x : Hecke K q qi n) : dagDag K q qi n x = dag K q qi n (dag K q qi n x) :=
  rfl

/-- **`†` is an involution**: `x†† = x`. -/
@[simp] theorem dag_dag (x : Hecke K q qi n) : dag K q qi n (dag K q qi n x) = x := by
  have h : dagDag K q qi n = AlgHom.id K _ :=
    hom_ext K q qi n fun i => by rw [dagDag_apply, dag_σ, dag_σ, AlgHom.id_apply]
  rw [← dagDag_apply, h, AlgHom.id_apply]

end Hecke

open HeckeInclusion in
/-- **`†` commutes with the tower inclusion** `H_n ↪ H_{n+1}`. -/
theorem heckeIncl_dag (K : Type*) [CommRing K] (q qi : K) (n : ℕ) (x : Hecke K q qi n) :
    heckeIncl K q qi n (Hecke.dag K q qi n x) = Hecke.dag K q qi (n + 1) (heckeIncl K q qi n x) := by
  let f : Hecke K q qi n →ₐ[K] (Hecke K q qi (n + 1))ᵐᵒᵖ :=
    (AlgHom.op (heckeIncl K q qi n)).comp (Hecke.dagOp K q qi n)
  let g : Hecke K q qi n →ₐ[K] (Hecke K q qi (n + 1))ᵐᵒᵖ :=
    (Hecke.dagOp K q qi (n + 1)).comp (heckeIncl K q qi n)
  have h : f = g := Hecke.hom_ext K q qi n fun i => by
    apply MulOpposite.unop_injective
    simp only [f, g, AlgHom.comp_apply, AlgHom.op_apply_apply, heckeIncl_σ]
    rw [← Hecke.dag_apply, ← Hecke.dag_apply, Hecke.dag_σ]
    simp [Hecke.dagOp, heckeIncl_σ]
  have := congrArg MulOpposite.unop (AlgHom.congr_fun h x)
  simpa [f, g, Hecke.dag_apply] using this

namespace JimboActionKernel

open QOU.IwahoriHecke.TensorEmbed QOU.IwahoriHecke.RMatrix
open scoped Matrix

section Dagger

/-- **The Jimbo representation sends `†` to the transpose.** -/
theorem jimbo_dag (q : ℝ) (hq : q ≠ 0) (m : ℕ) (x : Hecke ℝ q q⁻¹ m) :
    jimbo q hq m (Hecke.dag ℝ q q⁻¹ m x) = (jimbo q hq m x)ᵀ := by
  -- both sides are algebra maps into the opposite matrix algebra, agreeing on generators
  let f : Hecke ℝ q q⁻¹ m →ₐ[ℝ] (Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℝ)ᵐᵒᵖ :=
    (AlgHom.op (jimbo q hq m)).comp (Hecke.dagOp ℝ q q⁻¹ m)
  let g : Hecke ℝ q q⁻¹ m →ₐ[ℝ] (Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℝ)ᵐᵒᵖ :=
    (Matrix.transposeAlgEquiv _ ℝ ℝ).toAlgHom.comp (jimbo q hq m)
  have h : f = g := Hecke.hom_ext ℝ q q⁻¹ m fun i => by
    apply MulOpposite.unop_injective
    simp only [f, g, AlgHom.comp_apply, Hecke.dagOp, Hecke.lift_σ, AlgHom.op_apply_apply,
      MulOpposite.unop_op, AlgEquiv.toAlgHom_eq_coe, AlgHom.coe_coe,
      Matrix.transposeAlgEquiv_apply, jimbo_σ, strandBraid, braidAt, embedPair_transpose,
      rCheck_transpose]
  have := congrArg MulOpposite.unop (AlgHom.congr_fun h x)
  simpa [f, g, Hecke.dag_apply] using this

/-- The weighted trace does not see the transpose: `K^{⊗N}` is diagonal. -/
theorem qtr_transpose (q : ℝ) {N : ℕ} (X : Matrix (Fin N → Fin 2) (Fin N → Fin 2) ℝ) :
    qtr q Xᵀ = qtr q X := by
  simp [qtr, Matrix.transpose_apply]

/-- **The Markov trace is hermitian**: `tr(x†) = tr(x)`. -/
theorem jimboTrace_dag (q : ℝ) (hq : q ≠ 0) (n : ℕ) (x : Hecke ℝ q q⁻¹ n) :
    jimboTrace q hq n (Hecke.dag ℝ q q⁻¹ n x) = jimboTrace q hq n x := by
  rw [jimboTrace_apply, jimboTrace_apply, jimbo_dag, qtr_transpose]

end Dagger

section Positivity

/-- The weighted trace of `X Xᵀ` is a weighted sum of squares. -/
theorem qtr_mul_transpose_nonneg (q : ℝ) (hq : q ≠ 0) {N : ℕ}
    (X : Matrix (Fin N → Fin 2) (Fin N → Fin 2) ℝ) : 0 ≤ qtr q (X * Xᵀ) := by
  unfold qtr
  refine Finset.sum_nonneg fun a _ => mul_nonneg (dWeight_pos q hq a).le ?_
  simp only [Matrix.mul_apply, Matrix.transpose_apply]
  exact Finset.sum_nonneg fun c _ => mul_self_nonneg _

/-- **The convention-D Markov trace is positive**: `0 ≤ tr(x · x†)` for every real-ordered
`q ≠ 0`, in particular every real `q > 0`. -/
theorem jimboTrace_mul_dag_nonneg (q : ℝ) (hq : q ≠ 0) (n : ℕ) (x : Hecke ℝ q q⁻¹ n) :
    0 ≤ jimboTrace q hq n (x * Hecke.dag ℝ q q⁻¹ n x) := by
  rw [jimboTrace_apply, map_mul, jimbo_dag]
  exact mul_nonneg (inv_nonneg.mpr (by positivity)) (qtr_mul_transpose_nonneg q hq _)

/-- The same with the adjoint on the left: `0 ≤ tr(x† · x)`. -/
theorem jimboTrace_dag_mul_nonneg (q : ℝ) (hq : q ≠ 0) (n : ℕ) (x : Hecke ℝ q q⁻¹ n) :
    0 ≤ jimboTrace q hq n (Hecke.dag ℝ q q⁻¹ n x * x) := by
  simpa using jimboTrace_mul_dag_nonneg q hq n (Hecke.dag ℝ q q⁻¹ n x)

/-- **The GNS null set is the kernel of the Jimbo representation**:
`tr(x · x†) = 0 ↔ ρ(x) = 0`. -/
theorem jimboTrace_mul_dag_eq_zero_iff (q : ℝ) (hq : q ≠ 0) (n : ℕ) (x : Hecke ℝ q q⁻¹ n) :
    jimboTrace q hq n (x * Hecke.dag ℝ q q⁻¹ n x) = 0 ↔ jimbo q hq n x = 0 := by
  have hc : ((1 + q ^ 2) ^ (n + 1))⁻¹ ≠ 0 := by positivity
  rw [jimboTrace_apply, map_mul, jimbo_dag, mul_eq_zero, or_iff_right hc]
  exact ⟨eq_zero_of_qtr_mul_transpose q hq _, fun h => by rw [h, zero_mul, qtr_zero]⟩

/-- **Null on either side**: `tr(x† · x) = 0 ↔ ρ(x) = 0`. -/
theorem jimboTrace_dag_mul_eq_zero_iff (q : ℝ) (hq : q ≠ 0) (n : ℕ) (x : Hecke ℝ q q⁻¹ n) :
    jimboTrace q hq n (Hecke.dag ℝ q q⁻¹ n x * x) = 0 ↔ jimbo q hq n x = 0 := by
  have h : jimboTrace q hq n (Hecke.dag ℝ q q⁻¹ n x * x)
      = jimboTrace q hq n (x * Hecke.dag ℝ q q⁻¹ n x) :=
    (jimboMarkov q hq (by positivity)).tr_cyclic n _ _
  rw [h, jimboTrace_mul_dag_eq_zero_iff]

/-- **The trace on `x† x` is the same on every level of the tower.** -/
theorem jimboTrace_dag_mul_incl (q : ℝ) (hq : q ≠ 0) (n : ℕ) (x : Hecke ℝ q q⁻¹ n) :
    jimboTrace q hq (n + 1)
        (Hecke.dag ℝ q q⁻¹ (n + 1) (HeckeInclusion.heckeIncl ℝ q q⁻¹ n x) *
          HeckeInclusion.heckeIncl ℝ q q⁻¹ n x)
      = jimboTrace q hq n (Hecke.dag ℝ q q⁻¹ n x * x) := by
  rw [← heckeIncl_dag, ← map_mul]
  exact (jimboMarkov q hq (by positivity)).tr_incl n _

end Positivity

section TemperleyLieb

open QOU.IwahoriHecke.TLKernelThreshold

/-- **For `q > 0` the Jimbo kernel is the Temperley–Lieb kernel**: `ρ(x) = 0` iff
`x ↦ 0` under `H_{n+1}(q) → TL_{n+1}(q + q⁻¹)`, `σᵢ ↦ q − eᵢ`. The exact threshold
`rad_eq_tlKernel_iff_sum` asks `1 + q² + ⋯ + q^{2(k−1)} ≠ 0` for `3 ≤ k ≤ n + 2`; for
`q > 0` every such sum is positive. -/
theorem jimbo_eq_zero_iff_P (q : ℝ) (hq : 0 < q) (n : ℕ) (x : Hecke ℝ q q⁻¹ n) :
    jimbo q hq.ne' n x = 0 ↔ P q hq.ne' n x = 0 := by
  have hq21 : q ^ 2 + 1 ≠ 0 := by positivity
  have hthr := (rad_eq_tlKernel_iff_sum q hq.ne' hq21 n).mpr fun k hk _ =>
    (Finset.sum_pos (fun j _ => by positivity) ⟨0, Finset.mem_range.mpr (by omega)⟩).ne'
  rw [← mem_tlKernelPulled_iff_P q hq.ne' n x, ← hthr x, jimbo_eq_zero_iff_qtr]
  have hc : ((1 + q ^ 2) ^ (n + 1))⁻¹ ≠ 0 := by positivity
  refine forall_congr' fun y => ?_
  rw [jimboTrace_apply, mul_eq_zero, or_iff_right hc]

end TemperleyLieb

/-! ## The real `*`-algebra `H_{n+1}(q)` and the GNS construction at each level -/

section RealGns

open QOU.Observations.AlgebraicGnsEmbedding QOU.IwahoriHecke.TLKernelThreshold

/-- `H_{n+1}(q)` over `ℝ`, with the anti-involution `†` as its star. A type synonym, so that
the star structure is attached only where it is meant. -/
def HeckeStar (q : ℝ) (n : ℕ) : Type := Hecke ℝ q q⁻¹ n

namespace HeckeStar

variable (q : ℝ) (n : ℕ)

noncomputable instance : Ring (HeckeStar q n) := inferInstanceAs (Ring (Hecke ℝ q q⁻¹ n))

noncomputable instance : Algebra ℝ (HeckeStar q n) :=
  inferInstanceAs (Algebra ℝ (Hecke ℝ q q⁻¹ n))

noncomputable instance : StarRing (HeckeStar q n) where
  star := Hecke.dag ℝ q q⁻¹ n
  star_involutive := Hecke.dag_dag ℝ q q⁻¹ n
  star_mul := Hecke.dag_mul ℝ q q⁻¹ n
  star_add := map_add (Hecke.dag ℝ q q⁻¹ n)

noncomputable instance : StarModule ℝ (HeckeStar q n) where
  star_smul r x := by
    show Hecke.dag ℝ q q⁻¹ n (r • x) = star r • Hecke.dag ℝ q q⁻¹ n x
    rw [map_smul, star_trivial]

theorem star_def (x : HeckeStar q n) : star x = Hecke.dag ℝ q q⁻¹ n x := rfl

end HeckeStar

/-- **The convention-D Markov trace on `H_{n+1}(q)`, `q > 0` real**, as a functional on the
`*`-algebra. -/
noncomputable def markovTrace (q : ℝ) (hq : 0 < q) (n : ℕ) : HeckeStar q n →ₗ[ℝ] ℝ :=
  jimboTrace q hq.ne' n

/-- **Hypothesis (P) of `prop:algebraic-gns-embedding` holds at every level, for every real
`q > 0`**, together with what identifies the trace and its null set:

* the trace is a Markov trace family at `z = q³/(q²+1)` (`jimboMarkov`), hence the
  convention-D Markov trace (`HeckeCoset.markovTrace_unique`);
* it is positive, `0 ≤ tr(x† x)`, hermitian, `tr(x†) = tr(x)`, and tracial;
* `x` is null, `tr(x† x) = 0`, iff the Jimbo representation kills `x`, iff `x` maps to `0`
  in `TL_{n+1}(q + q⁻¹)`: the null set is the Temperley–Lieb kernel;
* the Jimbo representation is a finite-dimensional `*`-representation,
  `ρ(x†) = ρ(x)ᵀ`, whose kernel is the null set, so `H_{n+1}(q)/𝒩` acts on it faithfully;
* the null set is compatible with the tower: `tr(ι(x)† ι(x)) = tr(x† x)`. -/
theorem markov_trace_positive_hermitian (q : ℝ) (hq : 0 < q) (n : ℕ) :
    (∀ x : HeckeStar q n, 0 ≤ markovTrace q hq n (star x * x)) ∧
    (∀ x : HeckeStar q n, markovTrace q hq n (star x) = markovTrace q hq n x) ∧
    (∀ x y : HeckeStar q n, markovTrace q hq n (x * y) = markovTrace q hq n (y * x)) ∧
    (∀ x : HeckeStar q n,
      markovTrace q hq n (star x * x) = 0 ↔ jimbo q hq.ne' n x = 0) ∧
    (∀ x : HeckeStar q n, jimbo q hq.ne' n x = 0 ↔ P q hq.ne' n x = 0) ∧
    (∀ x : HeckeStar q n, jimbo q hq.ne' n (Hecke.dag ℝ q q⁻¹ n x) = (jimbo q hq.ne' n x)ᵀ) ∧
    (∀ x : Hecke ℝ q q⁻¹ n,
      jimboTrace q hq.ne' (n + 1)
          (Hecke.dag ℝ q q⁻¹ (n + 1) (HeckeInclusion.heckeIncl ℝ q q⁻¹ n x) *
            HeckeInclusion.heckeIncl ℝ q q⁻¹ n x)
        = jimboTrace q hq.ne' n (Hecke.dag ℝ q q⁻¹ n x * x)) :=
  ⟨fun x => jimboTrace_dag_mul_nonneg q hq.ne' n x,
   fun x => jimboTrace_dag q hq.ne' n x,
   fun x y => (jimboMarkov q hq.ne' (by positivity)).tr_cyclic n x y,
   fun x => jimboTrace_dag_mul_eq_zero_iff q hq.ne' n x,
   fun x => jimbo_eq_zero_iff_P q hq n x,
   fun x => jimbo_dag q hq.ne' n x,
   fun x => jimboTrace_dag_mul_incl q hq.ne' n x⟩

/-- **`prop:algebraic-gns-embedding` without hypothesis (P), at each level of the tower.**
For every real `q > 0`, the convention-D Markov trace on `H_{n+1}(q)` satisfies (P), so the
algebraic GNS construction applies: the null set is a two-sided ideal, the form is well
defined and definite on the quotient, left multiplication is a `*`-action, and it is faithful
on the trace-quotient. -/
theorem markov_gns_construction (q : ℝ) (hq : 0 < q) (n : ℕ) :
    let tr := markovTrace q hq n
    (tr (star (0 : HeckeStar q n) * 0) = 0 ∧
      (∀ x y : HeckeStar q n, tr (star x * x) = 0 → tr (star y * y) = 0 →
        tr (star (x + y) * (x + y)) = 0) ∧
      (∀ a x : HeckeStar q n, tr (star x * x) = 0 → tr (star (a * x) * (a * x)) = 0) ∧
      (∀ x a : HeckeStar q n, tr (star x * x) = 0 → tr (star (x * a) * (x * a)) = 0)) ∧
    (∀ x x' y y' : HeckeStar q n, tr (star (x - x') * (x - x')) = 0 →
      tr (star (y - y') * (y - y')) = 0 → tr (star x * y) = tr (star x' * y')) ∧
    (∀ x : HeckeStar q n, tr (star x * x) = 0 ↔ ∀ y : HeckeStar q n, tr (star y * x) = 0) ∧
    (∀ a x x' : HeckeStar q n, tr (star (x - x') * (x - x')) = 0 →
      tr (star (a * x - a * x') * (a * x - a * x')) = 0) ∧
    (∀ a x y : HeckeStar q n, tr (star (a * x) * y) = tr (star x * (star a * y))) ∧
    (∀ a : HeckeStar q n,
      (∀ b : HeckeStar q n, tr (star (a * b) * (a * b)) = 0) ↔ tr (star a * a) = 0) := by
  obtain ⟨hpos, hherm, hcyc, -⟩ := markov_trace_positive_hermitian q hq n
  exact algebraic_gns_construction _ hpos hcyc hherm

end RealGns

end JimboActionKernel

end QOU.SchurWeyl
