/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.HeckeLimitTraceUnique
import BraidKnotOctonion.JimboActionKernel
import BraidKnotOctonion.WtraceTwistedPositivity
import BraidKnotOctonion.TLKernelThreshold
import HeckeTemperleyLieb.HeckeColimitFamilyTrace
import MathlibExt.PositiveTraceGns

/-!
# The Markov trace on the Hecke tower is positive

Let `K` be a linearly ordered commutative ring and `q · qi = 1`. On `H_∞(q)`, the direct limit of
the Hecke algebras `H_n(q)`, let `†` be the anti-involution that fixes every generator. The Markov
trace with parameter `q³ / (q² + 1)` satisfies `0 ≤ tr (x† x)` and `tr (x†) = tr x`. This is
hypothesis (P) of `prop:algebraic-gns-embedding`, so the algebraic GNS construction applies to
`H_∞(q)`.

## Why it holds

The Jimbo matrices of the generators are symmetric, so `†` becomes the transpose (`jimboOf_dag`).
The trace is `X ↦ ∑ₐ K_a X_{aa}` with weights `K_a = q^{2k} > 0`, and `∑ₐ K_a (Xᵀ X)_{aa}` is a sum
of squares with positive weights. It vanishes only for `X = 0` (`qtr_transpose_mul_eq_zero`).

## Results

* `dag_dag`, `heckeIncl_dag`, `dagLim`: `†` is an involution, is compatible with adding a strand,
  and so passes to `H_∞(q)`. Any commutative ring.
* `qtr_dag_mul_nonneg`, `qtr_dag_mul_eq_zero_iff`: positivity and the null elements at each level
  for the trace without its normalisation. No unit other than `q` is used.
* `isPositiveTrace_markovLim`: positivity on `H_∞(q)` when `q² + 1` is a unit, which the parameter
  needs. `markovLim` is the only trace with this parameter (`markovLim_unique`).
* `null_ofLim_iff`: an element of a finite level is null iff its Jimbo matrix is zero.
* `markovLim_gns`: the ideal of null elements, the definite form and the faithful `*`-action.
* `null_ofLim_iff_tl`: over an ordered field, null means zero in the Temperley–Lieb algebra.

The completion to a Hilbert space is not treated here.

-- Ref: [jones1985]; [wenzl1988]; [jimbo1986]; [leitner2026] `prop:algebraic-gns-embedding`,
-- bean qou-dtrs
-/

namespace QOU.SchurWeyl.HeckeMarkovGns

open QOU.SchurWeyl QOU.SchurWeyl.HeckeInclusion QOU.SchurWeyl.HeckeDirectedSystem
open QOU.SchurWeyl.HeckeColimit QOU.SchurWeyl.HeckeColimitFamilyTrace
open QOU.SchurWeyl.HeckeLimitTraceUnique
open QOU.SchurWeyl.JimboActionKernel QOU.IwahoriHecke.TensorEmbed QOU.IwahoriHecke.RMatrix
open QOU.MathlibExt.PositiveTraceGns
open scoped Matrix

section Dagger

variable (K : Type*) [CommRing K] (q qi : K)

/-- **`†` is an involution.** -/
theorem dag_dag (n : ℕ) (x : Hecke K q qi n) :
    Hecke.dag K q qi n (Hecke.dag K q qi n x) = x := by
  let f : Hecke K q qi n →ₐ[K] Hecke K q qi n :=
    ((AlgEquiv.opOp K (Hecke K q qi n)).symm.toAlgHom.comp
      (AlgHom.op (Hecke.dagOp K q qi n))).comp (Hecke.dagOp K q qi n)
  have hf : ∀ y, f y = Hecke.dag K q qi n (Hecke.dag K q qi n y) := fun _ => rfl
  have h : f = AlgHom.id K _ := Hecke.hom_ext K q qi n fun i => by
    rw [hf, Hecke.dag_σ, Hecke.dag_σ, AlgHom.id_apply]
  rw [← hf, h, AlgHom.id_apply]

/-- **`†` commutes with adding a strand.** -/
theorem heckeIncl_dag (n : ℕ) (x : Hecke K q qi n) :
    heckeIncl K q qi n (Hecke.dag K q qi n x)
      = Hecke.dag K q qi (n + 1) (heckeIncl K q qi n x) := by
  let f : Hecke K q qi n →ₐ[K] (Hecke K q qi (n + 1))ᵐᵒᵖ :=
    (AlgHom.op (heckeIncl K q qi n)).comp (Hecke.dagOp K q qi n)
  let g : Hecke K q qi n →ₐ[K] (Hecke K q qi (n + 1))ᵐᵒᵖ :=
    (Hecke.dagOp K q qi (n + 1)).comp (heckeIncl K q qi n)
  have h : f = g := Hecke.hom_ext K q qi n fun i => by
    apply MulOpposite.unop_injective
    show heckeIncl K q qi n (Hecke.dag K q qi n (Hecke.σ K q qi n i))
      = Hecke.dag K q qi (n + 1) (heckeIncl K q qi n (Hecke.σ K q qi n i))
    rw [Hecke.dag_σ, heckeIncl_σ, Hecke.dag_σ]
  exact congrArg MulOpposite.unop (AlgHom.congr_fun h x)

theorem heckeInclLE_dag (i j : ℕ) (hij : i ≤ j) (x : Hecke K q qi i) :
    heckeInclLE K q qi i j hij (Hecke.dag K q qi i x)
      = Hecke.dag K q qi j (heckeInclLE K q qi i j hij x) := by
  induction j, hij using Nat.le_induction with
  | base => rw [heckeInclLE_self]; rfl
  | succ n hn ih =>
      rw [heckeInclLE_succ K q qi i n hn, AlgHom.comp_apply, AlgHom.comp_apply, ih, heckeIncl_dag]

/-- **The anti-involution `†` of `H_∞(q)`.** -/
noncomputable def dagLim : HeckeLim K q qi →ₗ[K] HeckeLim K q qi :=
  DirectLimit.Module.lift K ℕ (Hecke K q qi) (heckeF K q qi)
    (fun n => (ofLimₐ K q qi n).toLinearMap ∘ₗ Hecke.dag K q qi n)
    (fun i j hij x => by
      show ofLimₐ K q qi j (Hecke.dag K q qi j (heckeInclLE K q qi i j hij x))
        = ofLimₐ K q qi i (Hecke.dag K q qi i x)
      rw [← heckeInclLE_dag, ofLimₐ_comp])

@[simp] theorem dagLim_ofLim (n : ℕ) (x : Hecke K q qi n) :
    dagLim K q qi (ofLimₐ K q qi n x) = ofLimₐ K q qi n (Hecke.dag K q qi n x) :=
  DirectLimit.Module.lift_of (f := heckeF K q qi) _ _ x

/-- `†` fixes every generator of `H_∞(q)`. -/
theorem dagLim_gLim (n : ℕ) : dagLim K q qi (gLim K q qi n) = gLim K q qi n := by
  rw [gLim, dagLim_ofLim, Hecke.dag_σ]

theorem isAntiInvolution_dagLim : IsAntiInvolution (dagLim K q qi) where
  mul x y := by
    induction x, y using DirectLimit.induction₂ (f := heckeF K q qi) with
    | _ i x y =>
      show dagLim K q qi (ofLimₐ K q qi i x * ofLimₐ K q qi i y)
        = dagLim K q qi (ofLimₐ K q qi i y) * dagLim K q qi (ofLimₐ K q qi i x)
      rw [← map_mul, dagLim_ofLim, dagLim_ofLim, dagLim_ofLim, Hecke.dag_mul, map_mul]
  invol x := by
    induction x using DirectLimit.induction (f := heckeF K q qi) with
    | _ i x =>
      show dagLim K q qi (dagLim K q qi (ofLimₐ K q qi i x)) = ofLimₐ K q qi i x
      rw [dagLim_ofLim, dagLim_ofLim, dag_dag]

end Dagger

section Transpose

variable {K : Type*} [CommRing K] (q qi : K) (hqi : q * qi = 1)

/-- **The Jimbo representation sends `†` to the transpose.** -/
theorem jimboOf_dag (m : ℕ) (x : Hecke K q qi m) :
    jimboOf q qi hqi m (Hecke.dag K q qi m x) = (jimboOf q qi hqi m x)ᵀ := by
  let f : Hecke K q qi m →ₐ[K] (Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) K)ᵐᵒᵖ :=
    (AlgHom.op (jimboOf q qi hqi m)).comp (Hecke.dagOp K q qi m)
  let g : Hecke K q qi m →ₐ[K] (Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) K)ᵐᵒᵖ :=
    (Matrix.transposeAlgEquiv _ K K).toAlgHom.comp (jimboOf q qi hqi m)
  have h : f = g := Hecke.hom_ext K q qi m fun i => by
    apply MulOpposite.unop_injective
    show jimboOf q qi hqi m (Hecke.dag K q qi m (Hecke.σ K q qi m i))
      = (jimboOf q qi hqi m (Hecke.σ K q qi m i))ᵀ
    rw [Hecke.dag_σ, jimboOf_σ, strandBraid, braidAt, embedPair_transpose, rCheck_transpose]
  exact congrArg MulOpposite.unop (AlgHom.congr_fun h x)

/-- The weighted trace is diagonal, so it does not see the transpose. -/
theorem qtr_transpose {N : ℕ} (X : Matrix (Fin N → Fin 2) (Fin N → Fin 2) K) :
    qtr q Xᵀ = qtr q X := by
  simp [qtr, Matrix.transpose_apply]

end Transpose

section Level

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
variable (q qi : K) (hqi : q * qi = 1)

include hqi in
theorem dWeight_pos_of_unit {N : ℕ} (a : Fin N → Fin 2) : 0 < dWeight q a := by
  have hq : q ≠ 0 := left_ne_zero_of_mul_eq_one hqi
  refine Finset.prod_pos fun s _ => ?_
  unfold wt
  split_ifs
  · exact one_pos
  · exact pow_two_pos_of_ne_zero hq

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- `∑ₐ K_a (Xᵀ X)_{aa}` is a sum of squares with positive weights. -/
theorem qtr_transpose_mul (q : K) {N : ℕ} (X : Matrix (Fin N → Fin 2) (Fin N → Fin 2) K) :
    qtr q (Xᵀ * X) = ∑ a, ∑ c, dWeight q a * (X c a * X c a) := by
  simp only [qtr, Matrix.mul_apply, Matrix.transpose_apply, Finset.mul_sum]

include hqi in
theorem qtr_transpose_mul_nonneg {N : ℕ} (X : Matrix (Fin N → Fin 2) (Fin N → Fin 2) K) :
    0 ≤ qtr q (Xᵀ * X) := by
  rw [qtr_transpose_mul]
  exact Finset.sum_nonneg fun a _ => Finset.sum_nonneg fun c _ =>
    mul_nonneg (dWeight_pos_of_unit q qi hqi a).le (mul_self_nonneg _)

include hqi in
theorem qtr_transpose_mul_eq_zero {N : ℕ} (X : Matrix (Fin N → Fin 2) (Fin N → Fin 2) K)
    (h : qtr q (Xᵀ * X) = 0) : X = 0 := by
  rw [qtr_transpose_mul] at h
  have hc : ∀ a c, 0 ≤ dWeight q a * (X c a * X c a) := fun a c =>
    mul_nonneg (dWeight_pos_of_unit q qi hqi a).le (mul_self_nonneg _)
  ext c a
  have h1 := (Finset.sum_eq_zero_iff_of_nonneg
    fun a _ => Finset.sum_nonneg fun c _ => hc a c).mp h a (Finset.mem_univ _)
  have h2 := (Finset.sum_eq_zero_iff_of_nonneg fun c _ => hc a c).mp h1 c (Finset.mem_univ _)
  exact mul_self_eq_zero.mp
    ((mul_eq_zero.mp h2).resolve_left (dWeight_pos_of_unit q qi hqi a).ne')

/-- **Positivity at each level**, for the trace without its normalisation. -/
theorem qtr_dag_mul_nonneg (n : ℕ) (x : Hecke K q qi n) :
    0 ≤ qtr q (jimboOf q qi hqi n (Hecke.dag K q qi n x * x)) := by
  rw [map_mul, jimboOf_dag]
  exact qtr_transpose_mul_nonneg q qi hqi _

/-- **The null elements at each level are the kernel of the Jimbo representation.** -/
theorem qtr_dag_mul_eq_zero_iff (n : ℕ) (x : Hecke K q qi n) :
    qtr q (jimboOf q qi hqi n (Hecke.dag K q qi n x * x)) = 0 ↔ jimboOf q qi hqi n x = 0 := by
  rw [map_mul, jimboOf_dag]
  exact ⟨qtr_transpose_mul_eq_zero q qi hqi _, fun h => by rw [h, mul_zero, qtr_zero]⟩

end Level

section Limit

variable {K : Type*} [CommRing K] (q qi : K) (hqi : q * qi = 1) (hq21 : IsUnit (q ^ 2 + 1))

/-- **The Markov trace on `H_∞(q)`** with parameter `q³ (q² + 1)⁻¹`. -/
noncomputable def markovLim : HeckeLim K q qi →ₗ[K] K := trFam (jimboMarkovOf q qi hqi hq21)

theorem markovLim_ofLim (n : ℕ) (x : Hecke K q qi n) :
    markovLim q qi hqi hq21 (ofLimₐ K q qi n x)
      = Ring.inverse ((1 + q ^ 2) ^ (n + 1)) * qtr q (jimboOf q qi hqi n x) :=
  trFam_ofLim _ n x

/-- A trace on `H_∞(q)` with this parameter equals `markovLim`. -/
theorem markovLim_unique {τ : HeckeLim K q qi →ₗ[K] K}
    (h : IsLimitTrace (q ^ 3 * Ring.inverse (q ^ 2 + 1)) τ) : τ = markovLim q qi hqi hq21 :=
  limitTrace_unique h ⟨trFam_one _, trFam_cyclic _, trFam_markov _⟩

variable [LinearOrder K] [IsStrictOrderedRing K]

include hq21 in
theorem inverse_norm_pos (n : ℕ) : 0 < Ring.inverse ((1 + q ^ 2) ^ (n + 1)) := by
  have hp : 0 < (1 + q ^ 2) ^ (n + 1) := pow_pos (by nlinarith [sq_nonneg q]) _
  have hu : IsUnit ((1 + q ^ 2) ^ (n + 1)) := by rw [add_comm]; exact hq21.pow _
  have h : 0 < Ring.inverse ((1 + q ^ 2) ^ (n + 1)) * (1 + q ^ 2) ^ (n + 1) := by
    rw [Ring.inverse_mul_cancel _ hu]; exact one_pos
  exact (pos_iff_pos_of_mul_pos h).mpr hp

/-- **Hypothesis (P): the Markov trace on `H_∞(q)` is positive, tracial and hermitian.** -/
theorem isPositiveTrace_markovLim :
    IsPositiveTrace (dagLim K q qi) (markovLim q qi hqi hq21) where
  nonneg x := by
    induction x using DirectLimit.induction (f := heckeF K q qi) with
    | _ i x =>
      show 0 ≤ markovLim q qi hqi hq21 (dagLim K q qi (ofLimₐ K q qi i x) * ofLimₐ K q qi i x)
      rw [dagLim_ofLim, ← map_mul, markovLim_ofLim]
      exact mul_nonneg (inverse_norm_pos q hq21 i).le (qtr_dag_mul_nonneg q qi hqi i x)
  cyclic := trFam_cyclic _
  herm x := by
    induction x using DirectLimit.induction (f := heckeF K q qi) with
    | _ i x =>
      show markovLim q qi hqi hq21 (dagLim K q qi (ofLimₐ K q qi i x))
        = markovLim q qi hqi hq21 (ofLimₐ K q qi i x)
      rw [dagLim_ofLim, markovLim_ofLim, markovLim_ofLim, jimboOf_dag, qtr_transpose]

/-- **An element of a finite level is null iff its Jimbo matrix is zero.** -/
theorem null_ofLim_iff (n : ℕ) (x : Hecke K q qi n) :
    Null (dagLim K q qi) (markovLim q qi hqi hq21) (ofLimₐ K q qi n x)
      ↔ jimboOf q qi hqi n x = 0 := by
  rw [Null, dagLim_ofLim, ← map_mul, markovLim_ofLim, mul_eq_zero,
    or_iff_right (inverse_norm_pos q hq21 n).ne', qtr_dag_mul_eq_zero_iff]

/-- **The GNS construction on `H_∞(q)`** (`prop:algebraic-gns-embedding` without hypothesis (P)).
The null elements form a two-sided ideal; the form `tr (x† y)` is well defined and definite modulo
null elements; left multiplication is a `*`-action, and `a` acts as zero iff `a` is null. -/
theorem markovLim_gns :
    let s := dagLim K q qi
    let tr := markovLim q qi hqi hq21
    (Null s tr 0 ∧ (∀ x y, Null s tr x → Null s tr y → Null s tr (x + y)) ∧
      (∀ a x, Null s tr x → Null s tr (a * x)) ∧ (∀ x a, Null s tr x → Null s tr (x * a))) ∧
    (∀ x x' y y', Null s tr (x - x') → Null s tr (y - y') → tr (s x * y) = tr (s x' * y')) ∧
    (∀ x, Null s tr x ↔ ∀ y, tr (y * x) = 0) ∧
    (∀ a x y, tr (s (a * x) * y) = tr (s x * (s a * y))) ∧
    (∀ a, (∀ b, Null s tr (a * b)) ↔ Null s tr a) := by
  have hs := isAntiInvolution_dagLim K q qi
  have ht := isPositiveTrace_markovLim q qi hqi hq21
  exact ⟨⟨null_zero, fun _ _ => null_add ht.nonneg, fun a _ => null_mul_left hs ht.nonneg a,
    fun _ a hx => null_mul_right hs ht hx a⟩, fun _ _ _ _ => form_congr hs ht, null_iff hs ht,
    act_adjoint hs, act_faithful hs ht⟩

end Limit

section TemperleyLieb

open QOU.IwahoriHecke.TLKernelThreshold

variable {L : Type*} [Field L] [LinearOrder L] [IsStrictOrderedRing L]

/-- **Over an ordered field the null elements are the Temperley–Lieb kernel**: `x` is null iff
`σᵢ ↦ q − eᵢ` sends it to zero in `TL_{n+1}(q + q⁻¹)`. The threshold `rad_eq_tlKernel_iff_sum` asks
that `1 + q² + ⋯ + q^{2(k−1)} ≠ 0`, and here every such sum is positive. -/
theorem null_ofLim_iff_tl (q : L) (hq : q ≠ 0) (hq21 : IsUnit (q ^ 2 + 1)) (n : ℕ)
    (x : Hecke L q q⁻¹ n) :
    Null (dagLim L q q⁻¹) (markovLim q q⁻¹ (mul_inv_cancel₀ hq) hq21) (ofLimₐ L q q⁻¹ n x)
      ↔ P q hq n x = 0 := by
  rw [null_ofLim_iff]
  show jimbo q hq n x = 0 ↔ _
  have hthr := (rad_eq_tlKernel_iff_sum q hq hq21.ne_zero n).mpr fun k hk _ => by
    have hk0 : 0 ∈ Finset.range k := Finset.mem_range.mpr (by omega)
    exact (Finset.sum_pos (fun j _ => (even_two_mul j).pow_pos hq) ⟨0, hk0⟩).ne'
  rw [← mem_tlKernelPulled_iff_P q hq n x, ← hthr x, jimbo_eq_zero_iff_qtr]
  have hc : ((1 + q ^ 2) ^ (n + 1))⁻¹ ≠ 0 := by positivity
  refine forall_congr' fun y => ?_
  rw [jimboTrace_apply, mul_eq_zero, or_iff_right hc]

end TemperleyLieb

end QOU.SchurWeyl.HeckeMarkovGns
