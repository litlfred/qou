import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Data.Real.Basic
import Mathlib.Tactic
import QOU.Core.GellMannFormalRoot
import QOU.Core.RibbonPantBernKosowerGluonVertex

set_option autoImplicit false

/-!
# Off-Shell 3-Edge Ribbon Pant, $\mathfrak{su}(3)_c$ Fierz–Jacobi Algebra, and Bern–Kosower Non-Abelian 3-Gluon Vertex

The algebraic part of this module (the commutator and ribbon trace, the kinematic 3-gluon vertex
and Ward identities, and the Bern–Kosower split, now over a commutative ring) lives in
`QOU.Core.RibbonPantBernKosowerGluonVertex`, same namespace, same names. What stays here is the
complex Gell-Mann instance (`√3 : ℂ`) and the proper-time Schwinger kernel (`Real.exp`, an
interval integral).

Unconditional Lean 4 formalization of the algebraic 3-edge ribbon pant colour factor and
Bern–Kosower cubic Yang–Mills vertex without Faddeev–Popov ghost fields (Bean `qou-t3zb`):

1. **§1 — Ribbon Pant Cyclic Colour Factor, $\mathfrak{su}(3)_c$ Gell-Mann Basis, Fierz Completeness,
   and Contracted Jacobi Identity:**
   - Defines the associative commutator `[A, B] = A B - B A` and cyclic 3-boundary ribbon trace
     functional `traceStructureMap A B C = tr([A, B] C)` over any commutative ring `R`, proving
     cyclic invariance, full $S_3$ oddness under transpositions, and the associative Jacobi identity.
   - Instantiates the 8 fundamental $\mathfrak{su}(3)_c$ generators $T^a = \frac{1}{2}\lambda_a$
     (`su3Gen : Fin 8 → Matrix (Fin 3) (Fin 3) ℂ`) and structure constants
     $f^{abc} = -2i\,\mathrm{tr}([T^a, T^b] T^c)$ (`su3StructConst`), proving tracelessness,
     Killing trace normalization $\mathrm{tr}(T^a T^b) = \frac{1}{2}\delta^{ab}$, explicit non-zero
     non-Abelian constants ($f^{123} = 1$, $f^{147} = 1/2$, $f^{458} = \sqrt{3}/2$), the
     $\mathfrak{su}(3)_c$ Fierz completeness identity
     $\sum_{e=0}^7 \mathrm{tr}(X T^e)\,\mathrm{tr}(Y T^e) = \frac{1}{2}\mathrm{tr}(X Y) - \frac{1}{6}\mathrm{tr}(X)\mathrm{tr}(Y)$,
     and the full 8-generator contracted Jacobi identity
     $\sum_{e=0}^7 (f^{abe} f^{cde} + f^{bce} f^{ade} + f^{cae} f^{bde}) = 0$.

2. **§2 — Yang–Mills / Bern–Kosower Kinematic 3-Gluon Tensor, Full $S_3$ Bose Symmetry, and
   Ghost-Free Off-Shell Slavnov–Taylor Ward Identity:**
   - Formalizes both the coordinate-free bilinear-form vertex `ymThreeGluonContracted` on any
     `R`-module `V` and the index-explicit tensor `ymThreeGluonTensor` on `Fin d → R` (specializing
     to $3+1\mathrm{D}$ Minkowski space `minkowskiMetricMat`).
   - Proves kinematic antisymmetry under all transpositions $(1 \leftrightarrow 2)$,
     $(2 \leftrightarrow 3)$, $(1 \leftrightarrow 3)$ and **complete $S_3$ Bose symmetry** of the
     colour-dressed vertex $f^{a_1 a_2 a_3} V^{\mu_1\mu_2\mu_3}(k_1, k_2, k_3)$.
   - Proves the **exact off-shell Slavnov–Taylor / Ward divergence identity** under momentum
     conservation $k_1 + k_2 + k_3 = 0$:
     $$V(\varepsilon_1, \varepsilon_2, k_3;\, k_1, k_2, k_3)
       = \bigl(k_2^2 (\varepsilon_1 \cdot \varepsilon_2) - (k_2 \cdot \varepsilon_1)(k_2 \cdot \varepsilon_2)\bigr)
       - \bigl(k_1^2 (\varepsilon_1 \cdot \varepsilon_2) - (k_1 \cdot \varepsilon_1)(k_1 \cdot \varepsilon_2)\bigr),$$
     manifestly equal to the difference of two transverse inverse gluon propagators (with zero
     longitudinal ghost remainder) and vanishing identically on transverse on-shell states.

3. **§3 — Bern–Kosower Pinch + Spin-Field-Strength Decomposition and 3-Edge Proper-Time
   Pant Kernel:**
   - Proves the exact Bern–Kosower / Strassler algebraic decomposition
     `ymThreeGluonContracted = bkConvectionPinch + bkSpinFieldStrength`, splitting the cubic Yang–Mills
     vertex into the convection pinch term $\frac{1}{2}\sum_{\mathrm{cyc}}(\varepsilon_a \cdot \varepsilon_b)((k_a - k_b)\cdot \varepsilon_c)$
     plus the individually gauge-invariant spin-1 field-strength coupling
     $\frac{1}{2}\sum_{\mathrm{cyc}} \varepsilon_a \cdot F_c \cdot \varepsilon_b$
     ($F_c^{\mu\nu} = \varepsilon_c^\mu k_c^\nu - k_c^\mu \varepsilon_c^\nu$).
   - Defines the proper-time Schwinger kernel `worldlineKernel T s = exp(-T * s)` and the 3-edge
     proper-time ribbon pant kernel $K_{\mathrm{pant}}(T_1, T_2, T_3; s_1, s_2, s_3)$, proving
     monoidal factorization, cyclic $S_3$ invariance, FTC proper-time pinch boundary evaluation,
     and strict damping on $(0, 1)$.

## References
- [bern1992] Z. Bern, D. A. Kosower, *Nucl. Phys. B* 379 (1992) 451.
- [strassler1992] M. J. Strassler, *Nucl. Phys. B* 385 (1992) 145.
- [schubert2001] C. Schubert, *Phys. Rept.* 355 (2001) 73.
-/

namespace QOU.StandardModel.RibbonPantBernKosowerGluonVertex

open scoped BigOperators
open Matrix Filter Topology MeasureTheory intervalIntegral

-- ============================================================================
-- §1. Cyclic Ribbon Pant Colour Trace & su(3)_c Fierz–Jacobi Algebra
-- ============================================================================

section ColourAlgebra

/-- The 8 Gell-Mann matrices $\lambda_0, \dots, \lambda_7$ ($\lambda_1, \dots, \lambda_8$ in
    physics indexing) spanning traceless Hermitian $3 \times 3$ matrices. -/
noncomputable def gellMannLambda : Fin 8 → Matrix (Fin 3) (Fin 3) ℂ
  | 0 => !![0, 1, 0; 1, 0, 0; 0, 0, 0]
  | 1 => !![0, -Complex.I, 0; Complex.I, 0, 0; 0, 0, 0]
  | 2 => !![1, 0, 0; 0, -1, 0; 0, 0, 0]
  | 3 => !![0, 0, 1; 0, 0, 0; 1, 0, 0]
  | 4 => !![0, 0, -Complex.I; 0, 0, 0; Complex.I, 0, 0]
  | 5 => !![0, 0, 0; 0, 0, 1; 0, 1, 0]
  | 6 => !![0, 0, 0; 0, 0, -Complex.I; 0, Complex.I, 0]
  | 7 => ((1 : ℂ) / ((Real.sqrt 3 : ℝ) : ℂ)) • !![1, 0, 0; 0, 1, 0; 0, 0, -2]

/-- Fundamental $\mathfrak{su}(3)_c$ generators $T^a = \frac{1}{2}\lambda_a$. -/
noncomputable def su3Gen (a : Fin 8) : Matrix (Fin 3) (Fin 3) ℂ :=
  ((1 / 2 : ℂ)) • gellMannLambda a

/-- Real-normalized $\mathfrak{su}(3)_c$ structure constants
    $f^{abc} = -2 i\,\mathrm{tr}([T^a, T^b] T^c)$ satisfying $[T^a, T^b] = i f^{abc} T^c$. -/
noncomputable def su3StructConst (a b c : Fin 8) : ℂ :=
  (-2 * Complex.I) * traceStructureMap (su3Gen a) (su3Gen b) (su3Gen c)

/-- **Archimedean bridge.** The complex Gell-Mann family is the formal-root family
    `QOU.Core.GellMannFormalRoot.gellMann` at `i = Complex.I`, `s = √3`, and these values satisfy
    the formal-root hypotheses `i ^ 2 = -1`, `s ^ 2 = 3` (via `Real.sq_sqrt`), `s` a unit. -/
theorem su3Gen_eq_coreGellMann :
    su3Gen = QOU.Core.GellMannFormalRoot.su3Gen Complex.I ((Real.sqrt 3 : ℝ) : ℂ) ∧
    Complex.I ^ 2 = -1 ∧ (((Real.sqrt 3 : ℝ) : ℂ)) ^ 2 = 3 ∧ IsUnit (((Real.sqrt 3 : ℝ) : ℂ)) := by
  have hs3_ne : ((Real.sqrt 3 : ℝ) : ℂ) ≠ 0 :=
    Complex.ofReal_ne_zero.mpr (ne_of_gt (Real.sqrt_pos.mpr (by norm_num)))
  refine ⟨?_, Complex.I_sq, ?_, isUnit_iff_ne_zero.mpr hs3_ne⟩
  · funext a
    simp only [su3Gen, QOU.Core.GellMannFormalRoot.su3Gen, invOf_eq_inv, one_div]
    congr 1
    fin_cases a <;>
      simp [gellMannLambda, QOU.Core.GellMannFormalRoot.gellMann, Ring.inverse_eq_inv']
  · norm_cast
    exact Real.sq_sqrt (by norm_num)

/-- Every $\mathfrak{su}(3)_c$ generator $T^a$ is traceless and satisfies Killing trace
    orthonormality $\mathrm{tr}(T^a T^b) = \frac{1}{2}\delta^{ab}$. -/
theorem su3Gen_trace_zero_and_killing_orthonormal :
    (∀ a : Fin 8, Matrix.trace (su3Gen a) = 0) ∧
    (∀ a b : Fin 8, Matrix.trace (su3Gen a * su3Gen b) = if a = b then (1 / 2 : ℂ) else 0) := by
  obtain ⟨hb, hi, hs, hu⟩ := su3Gen_eq_coreGellMann
  rw [hb, one_div, ← invOf_eq_inv]
  exact QOU.Core.GellMannFormalRoot.su3Gen_trace_zero_and_killing_orthonormal hi hs hu

/-- Explicit non-zero non-Abelian $\mathfrak{su}(3)_c$ structure constants:
    $f^{123} = 1$, $f^{147} = 1/2$, $f^{458} = \sqrt{3}/2$. -/
theorem su3StructConst_fundamental_examples :
    su3StructConst 0 1 2 = 1 ∧
    su3StructConst 0 3 6 = 1 / 2 ∧
    su3StructConst 3 4 7 = ((Real.sqrt 3 : ℝ) : ℂ) / 2 := by
  have hs3_pos : (0 : ℝ) < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
  have hs3_ne : ((Real.sqrt 3 : ℝ) : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr (ne_of_gt hs3_pos)
  have hs3_sq : (((Real.sqrt 3 : ℝ) : ℂ)) ^ 2 = 3 := by
    norm_cast
    exact Real.sq_sqrt (by norm_num)
  refine ⟨?_, ?_, ?_⟩
  · simp [su3StructConst, traceStructureMap, commutator, su3Gen, gellMannLambda,
      Matrix.trace_fin_three]
    ring_nf; rw [Complex.I_sq]; norm_num
  · simp [su3StructConst, traceStructureMap, commutator, su3Gen, gellMannLambda,
      Matrix.trace_fin_three]
    ring_nf; rw [Complex.I_sq]; norm_num
  · simp [su3StructConst, traceStructureMap, commutator, su3Gen, gellMannLambda,
      Matrix.trace_fin_three]
    field_simp [hs3_ne]
    ring_nf; rw [Complex.I_sq, hs3_sq]; ring

/-- **$\mathfrak{su}(3)_c$ Fierz Completeness Identity:**
    For arbitrary $3 \times 3$ complex matrices $X, Y$,
    $$\sum_{e=0}^{7} \mathrm{tr}(X T^e)\,\mathrm{tr}(Y T^e)
      = \frac{1}{2}\,\mathrm{tr}(X Y) - \frac{1}{6}\,\mathrm{tr}(X)\,\mathrm{tr}(Y).$$ -/
theorem su3_fierz_trace_completeness (X Y : Matrix (Fin 3) (Fin 3) ℂ) :
    (∑ e : Fin 8, Matrix.trace (X * su3Gen e) * Matrix.trace (Y * su3Gen e)) =
      (1 / 2 : ℂ) * Matrix.trace (X * Y) - (1 / 6 : ℂ) * Matrix.trace X * Matrix.trace Y := by
  obtain ⟨hb, hi, hs, hu⟩ := su3Gen_eq_coreGellMann
  rw [hb, QOU.Core.GellMannFormalRoot.su3_fierz_trace_completeness hi hs hu,
    Ring.inverse_eq_inv']
  norm_num

/-- Cyclic invariance and complete antisymmetry of `su3StructConst`. -/
theorem su3StructConst_cyclic_and_antisymm (a b c : Fin 8) :
    su3StructConst a b c = su3StructConst b c a ∧
    su3StructConst b c a = su3StructConst c a b ∧
    su3StructConst b a c = -su3StructConst a b c ∧
    su3StructConst a c b = -su3StructConst a b c ∧
    su3StructConst c b a = -su3StructConst a b c := by
  unfold su3StructConst
  rcases traceStructureMap_cyclic (su3Gen a) (su3Gen b) (su3Gen c) with ⟨hc1, hc2⟩
  rcases traceStructureMap_antisymm (su3Gen a) (su3Gen b) (su3Gen c) with ⟨ha1, ha2, ha3⟩
  refine ⟨by rw [hc1], by rw [hc2], by rw [ha1, mul_neg], by rw [ha2, mul_neg],
    by rw [ha3, mul_neg]⟩

/-- **Contracted $\mathfrak{su}(3)_c$ Jacobi Identity (`qou-t3zb`, §1):**
    $$\sum_{e=0}^{7} \bigl(f^{abe} f^{cde} + f^{bce} f^{ade} + f^{cae} f^{bde}\bigr) = 0.$$ -/
theorem su3StructConst_jacobi (a b c d : Fin 8) :
    (∑ e : Fin 8,
      (su3StructConst a b e * su3StructConst c d e +
       su3StructConst b c e * su3StructConst a d e +
       su3StructConst c a e * su3StructConst b d e)) = 0 := by
  have hpair : ∀ x y z w : Fin 8,
      (∑ e : Fin 8, su3StructConst x y e * su3StructConst z w e) =
        (-2 : ℂ) * Matrix.trace (commutator (commutator (su3Gen x) (su3Gen y)) (su3Gen z) *
          su3Gen w) := by
    intro x y z w
    have hpull :
        (∑ e : Fin 8, su3StructConst x y e * su3StructConst z w e) =
          (-4 : ℂ) * (∑ e : Fin 8,
            Matrix.trace (commutator (su3Gen x) (su3Gen y) * su3Gen e) *
              Matrix.trace (commutator (su3Gen z) (su3Gen w) * su3Gen e)) := by
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl ?_
      intro e _
      unfold su3StructConst traceStructureMap
      calc
        (-2 * Complex.I * Matrix.trace (commutator (su3Gen x) (su3Gen y) * su3Gen e)) *
            (-2 * Complex.I * Matrix.trace (commutator (su3Gen z) (su3Gen w) * su3Gen e))
            = (4 * Complex.I ^ 2) *
                (Matrix.trace (commutator (su3Gen x) (su3Gen y) * su3Gen e) *
                  Matrix.trace (commutator (su3Gen z) (su3Gen w) * su3Gen e)) := by ring
        _ = (-4 : ℂ) *
              (Matrix.trace (commutator (su3Gen x) (su3Gen y) * su3Gen e) *
                Matrix.trace (commutator (su3Gen z) (su3Gen w) * su3Gen e)) := by
            rw [Complex.I_sq]; ring
    rw [hpull, su3_fierz_trace_completeness, trace_commutator_eq_zero,
      trace_commutator_eq_zero]
    have htr :
        Matrix.trace (commutator (su3Gen x) (su3Gen y) * commutator (su3Gen z) (su3Gen w)) =
          Matrix.trace (commutator (commutator (su3Gen x) (su3Gen y)) (su3Gen z) * su3Gen w) := by
      rw [Matrix.trace_mul_comm]
      exact (traceStructureMap_cyclic (commutator (su3Gen x) (su3Gen y)) (su3Gen z) (su3Gen w)).1.symm
    rw [htr]
    ring
  rw [Finset.sum_add_distrib, Finset.sum_add_distrib,
    hpair a b c d, hpair b c a d, hpair c a b d]
  have hsum :
      (-2 : ℂ) * Matrix.trace (commutator (commutator (su3Gen a) (su3Gen b)) (su3Gen c) * su3Gen d) +
      (-2 : ℂ) * Matrix.trace (commutator (commutator (su3Gen b) (su3Gen c)) (su3Gen a) * su3Gen d) +
      (-2 : ℂ) * Matrix.trace (commutator (commutator (su3Gen c) (su3Gen a)) (su3Gen b) * su3Gen d) =
        (-2 : ℂ) * Matrix.trace
          ((commutator (commutator (su3Gen a) (su3Gen b)) (su3Gen c) +
            commutator (commutator (su3Gen b) (su3Gen c)) (su3Gen a) +
            commutator (commutator (su3Gen c) (su3Gen a)) (su3Gen b)) * su3Gen d) := by
    rw [add_mul, add_mul, Matrix.trace_add, Matrix.trace_add]
    ring
  rw [hsum, commutator_jacobi, zero_mul, Matrix.trace_zero, mul_zero]

end ColourAlgebra

-- ============================================================================
-- §3. 3-Edge Proper-Time Pant Kernel
-- ============================================================================

section BernKosowerWorldline

/-- Single-edge proper-time Schwinger heat kernel `K(T, s) = exp(-T * s)`. -/
noncomputable def worldlineKernel (T s : ℝ) : ℝ :=
  Real.exp (-T * s)

/-- 3-edge proper-time Schwinger ribbon pant kernel
    $K_{\mathrm{pant}}(T_1, T_2, T_3; s_1, s_2, s_3) = \exp(-T_1 s_1 - T_2 s_2 - T_3 s_3)$. -/
noncomputable def ribbonPantKernel (T1 T2 T3 s1 s2 s3 : ℝ) : ℝ :=
  worldlineKernel T1 s1 * worldlineKernel T2 s2 * worldlineKernel T3 s3

/-- Monoidal exponent additivity, cyclic $S_3$ symmetry, and strict damping $(0, 1)$ of the
    3-edge proper-time ribbon pant kernel. -/
theorem ribbonPantKernel_properties (T1 T2 T3 s1 s2 s3 : ℝ) :
    ribbonPantKernel T1 T2 T3 s1 s2 s3 = Real.exp (-(T1 * s1 + T2 * s2 + T3 * s3)) ∧
    ribbonPantKernel T2 T3 T1 s2 s3 s1 = ribbonPantKernel T1 T2 T3 s1 s2 s3 ∧
    (0 < T1 → 0 < T2 → 0 < T3 → 0 < s1 → 0 < s2 → 0 < s3 →
      0 < ribbonPantKernel T1 T2 T3 s1 s2 s3 ∧ ribbonPantKernel T1 T2 T3 s1 s2 s3 < 1) := by
  have hexp : ∀ a b c d e f : ℝ,
      ribbonPantKernel a b c d e f = Real.exp (-(a * d + b * e + c * f)) := by
    intro a b c d e f
    unfold ribbonPantKernel worldlineKernel
    rw [← Real.exp_add, ← Real.exp_add]
    congr 1
    ring
  refine ⟨hexp T1 T2 T3 s1 s2 s3, ?_, ?_⟩
  · rw [hexp, hexp]
    congr 1
    ring
  · intro hT1 hT2 hT3 hs1 hs2 hs3
    rw [hexp]
    refine ⟨Real.exp_pos _, Real.exp_lt_one_iff.mpr ?_⟩
    have h1 : 0 < T1 * s1 := mul_pos hT1 hs1
    have h2 : 0 < T2 * s2 := mul_pos hT2 hs2
    have h3 : 0 < T3 * s3 := mul_pos hT3 hs3
    linarith

/-- **Proper-Time Pinch Integration-by-Parts Identity (`qou-t3zb`, §3):**
    Integrating the proper-time derivative $(-s)\exp(-T s)$ on $[T_{\min}, T_{\max}]$ produces the
    exact boundary pinch difference $\exp(-T_{\max} s) - \exp(-T_{\min} s)$. -/
theorem worldline_pinch_ibp_interval_integral (s Tmin Tmax : ℝ) :
    (∫ T in Tmin..Tmax, (-s) * worldlineKernel T s) =
      worldlineKernel Tmax s - worldlineKernel Tmin s := by
  unfold worldlineKernel
  have hderiv : ∀ T ∈ Set.uIcc Tmin Tmax,
      HasDerivAt (fun t : ℝ => Real.exp (-t * s)) ((-s) * Real.exp (-T * s)) T := by
    intro T _
    have hlin : HasDerivAt (fun t : ℝ => -t * s) (-s) T := by
      simpa using (hasDerivAt_id T).neg.mul_const s
    simpa [mul_comm] using hlin.exp
  have hint : IntervalIntegrable (fun T : ℝ => (-s) * Real.exp (-T * s)) volume Tmin Tmax := by
    have hcont : Continuous (fun T : ℝ => (-s) * Real.exp (-T * s)) :=
      continuous_const.mul (Real.continuous_exp.comp (continuous_id.neg.mul continuous_const))
    exact hcont.intervalIntegrable Tmin Tmax
  exact integral_eq_sub_of_hasDerivAt hderiv hint

end BernKosowerWorldline

end QOU.StandardModel.RibbonPantBernKosowerGluonVertex
