/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Data.Real.Basic
import Mathlib.Tactic

set_option autoImplicit false

/-!
# Ribbon-pant colour trace, Yang–Mills 3-gluon vertex and Bern–Kosower split over a commutative ring

**Algebraic part, moved out of `QOU.Transcendental.StandardModel.RibbonPantBernKosowerGluonVertex`**
(per-theorem strangler, `skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old name
and namespace, so every user still resolves; the transcendental module imports this one.

1. **Colour algebra.** The associative commutator `[A, B] = A B - B A`, the associative Jacobi
   identity, and the cyclic 3-boundary ribbon trace `traceStructureMap A B C = tr([A, B] C)` over
   any commutative ring: vanishing trace of a commutator, cyclic invariance, full `S₃` oddness.
2. **Kinematic 3-gluon vertex.** The coordinate-free vertex `ymThreeGluonContracted` on an
   `R`-module with a bilinear form, the index tensor `ymThreeGluonTensor`, the Minkowski metric,
   `S₃` Bose symmetry of the colour-dressed vertex, and the off-shell Slavnov–Taylor / Ward
   identity with zero ghost remainder, and its on-shell corollary.
3. **Bern–Kosower split.** `ymThreeGluonContracted = bkConvectionPinch + bkSpinFieldStrength`,
   off shell. Restated from `ℝ` to a commutative ring in which `2` is a unit
   (`[Invertible (2 : R)]`, the halving written `⅟2`), as `QOU.Core.GellMannFormalRoot` does.

The complex Gell-Mann instance, the `su(3)` structure constants and the proper-time
Schwinger kernel (`Real.exp`, an interval integral) stay in the transcendental module.

No `sorry`, no axiom, no empirical input.

## References
- [bern1992] Z. Bern, D. A. Kosower, *Nucl. Phys. B* 379 (1992) 451.
- [strassler1992] M. J. Strassler, *Nucl. Phys. B* 385 (1992) 145.
-/

namespace QOU.StandardModel.RibbonPantBernKosowerGluonVertex

open scoped BigOperators
open Matrix

-- ============================================================================
-- §1. Cyclic Ribbon Pant Colour Trace & su(3)_c Fierz–Jacobi Algebra
-- ============================================================================

section ColourAlgebra

/-- Associative ring commutator $[A, B] = A B - B A$. -/
def commutator {α : Type*} [Ring α] (A B : α) : α :=
  A * B - B * A

theorem commutator_swap {α : Type*} [Ring α] (A B : α) :
    commutator B A = -commutator A B := by
  simp only [commutator, neg_sub]

/-- Associative Jacobi identity $[[A, B], C] + [[B, C], A] + [[C, A], B] = 0$ in any ring. -/
theorem commutator_jacobi {α : Type*} [Ring α] (A B C : α) :
    commutator (commutator A B) C +
    commutator (commutator B C) A +
    commutator (commutator C A) B = 0 := by
  simp only [commutator, sub_mul, mul_sub, mul_assoc]
  abel

/-- Cyclic 3-boundary ribbon pant colour trace functional $\mathrm{tr}([A, B] C)$ on $n \times n$
    matrices over any commutative ring `R`. -/
def traceStructureMap {n R : Type*} [Fintype n] [DecidableEq n] [CommRing R]
    (A B C : Matrix n n R) : R :=
  Matrix.trace (commutator A B * C)

/-- Every matrix commutator has vanishing trace. -/
theorem trace_commutator_eq_zero {n R : Type*} [Fintype n] [DecidableEq n] [CommRing R]
    (A B : Matrix n n R) :
    Matrix.trace (commutator A B) = 0 := by
  unfold commutator
  rw [Matrix.trace_sub, Matrix.trace_mul_comm A B, sub_self]

/-- Cyclic invariance of the 3-boundary ribbon pant trace functional:
    $\mathrm{tr}([A, B] C) = \mathrm{tr}([B, C] A) = \mathrm{tr}([C, A] B)$. -/
theorem traceStructureMap_cyclic {n R : Type*} [Fintype n] [DecidableEq n] [CommRing R]
    (A B C : Matrix n n R) :
    traceStructureMap A B C = traceStructureMap B C A ∧
    traceStructureMap B C A = traceStructureMap C A B := by
  have hcyc : ∀ X Y Z : Matrix n n R, traceStructureMap X Y Z = traceStructureMap Y Z X := by
    intro X Y Z
    unfold traceStructureMap commutator
    rw [sub_mul, sub_mul, Matrix.trace_sub, Matrix.trace_sub]
    have h1 : Matrix.trace (X * Y * Z) = Matrix.trace (Y * Z * X) := by
      rw [mul_assoc, Matrix.trace_mul_comm X (Y * Z)]
    have h2 : Matrix.trace (Y * X * Z) = Matrix.trace (Z * Y * X) := by
      rw [Matrix.trace_mul_comm (Y * X) Z, mul_assoc]
    rw [h1, h2]
  exact ⟨hcyc A B C, hcyc B C A⟩

/-- Complete antisymmetry of `traceStructureMap` under all three transpositions of $S_3$. -/
theorem traceStructureMap_antisymm {n R : Type*} [Fintype n] [DecidableEq n] [CommRing R]
    (A B C : Matrix n n R) :
    traceStructureMap B A C = -traceStructureMap A B C ∧
    traceStructureMap A C B = -traceStructureMap A B C ∧
    traceStructureMap C B A = -traceStructureMap A B C := by
  have h12 : ∀ X Y Z : Matrix n n R, traceStructureMap Y X Z = -traceStructureMap X Y Z := by
    intro X Y Z
    unfold traceStructureMap
    rw [commutator_swap, neg_mul, Matrix.trace_neg]
  have h23 : traceStructureMap A C B = -traceStructureMap A B C := by
    calc traceStructureMap A C B
        = traceStructureMap C B A := (traceStructureMap_cyclic A C B).1
      _ = -traceStructureMap B C A := h12 B C A
      _ = -traceStructureMap A B C := by rw [← (traceStructureMap_cyclic A B C).1]
  have h13 : traceStructureMap C B A = -traceStructureMap A B C := by
    calc traceStructureMap C B A
        = -traceStructureMap B C A := h12 B C A
      _ = -traceStructureMap A B C := by rw [← (traceStructureMap_cyclic A B C).1]
  exact ⟨h12 A B C, h23, h13⟩

end ColourAlgebra

-- ============================================================================
-- §2. Kinematic 3-Gluon Vertex, S_3 Bose Symmetry, & Off-Shell Ward Identity
-- ============================================================================

section KinematicAndWard

variable {R : Type*} [CommRing R]

/-- Coordinate-free Yang–Mills 3-gluon kinematic vertex contracted with polarizations
    $\varepsilon_1, \varepsilon_2, \varepsilon_3 \in V$ and incoming momenta $k_1, k_2, k_3 \in V$
    via a bilinear metric $B : V \to_R V \to_R R$. -/
def ymThreeGluonContracted {V : Type*} [AddCommGroup V] [Module R V]
    (B : V →ₗ[R] V →ₗ[R] R) (ε1 ε2 ε3 k1 k2 k3 : V) : R :=
  B ε1 ε2 * B (k1 - k2) ε3 +
  B ε2 ε3 * B (k2 - k3) ε1 +
  B ε3 ε1 * B (k3 - k1) ε2

/-- Component-index Yang–Mills 3-gluon kinematic tensor
    $V^{\mu_1\mu_2\mu_3}(k_1, k_2, k_3) = \eta^{\mu_1\mu_2}(k_1 - k_2)^{\mu_3} + \eta^{\mu_2\mu_3}(k_2 - k_3)^{\mu_1} + \eta^{\mu_3\mu_1}(k_3 - k_1)^{\mu_2}$
    on $d$-dimensional momentum space `Fin d → R`. -/
def ymThreeGluonTensor {d : ℕ} (η : Matrix (Fin d) (Fin d) R)
    (k1 k2 k3 : Fin d → R) (μ1 μ2 μ3 : Fin d) : R :=
  η μ1 μ2 * (k1 μ3 - k2 μ3) +
  η μ2 μ3 * (k2 μ1 - k3 μ1) +
  η μ3 μ1 * (k3 μ2 - k1 μ2)

/-- Standard $3+1\mathrm{D}$ Minkowski metric $\eta = \mathrm{diag}(1, -1, -1, -1)$. -/
def minkowskiMetricMat (R : Type*) [CommRing R] : Matrix (Fin 4) (Fin 4) R :=
  !![1, 0, 0, 0;
     0, -1, 0, 0;
     0, 0, -1, 0;
     0, 0, 0, -1]

theorem minkowskiMetricMat_symm (μ ν : Fin 4) :
    minkowskiMetricMat R μ ν = minkowskiMetricMat R ν μ := by
  fin_cases μ <;> fin_cases ν <;> rfl

/-- Kinematic antisymmetry under all transpositions and invariance under 3-cycles when $\eta$ is symmetric. -/
theorem ymThreeGluonTensor_symmetries {d : ℕ} {η : Matrix (Fin d) (Fin d) R}
    (hη : ∀ μ ν : Fin d, η μ ν = η ν μ) (k1 k2 k3 : Fin d → R) (μ1 μ2 μ3 : Fin d) :
    ymThreeGluonTensor η k2 k1 k3 μ2 μ1 μ3 = -ymThreeGluonTensor η k1 k2 k3 μ1 μ2 μ3 ∧
    ymThreeGluonTensor η k1 k3 k2 μ1 μ3 μ2 = -ymThreeGluonTensor η k1 k2 k3 μ1 μ2 μ3 ∧
    ymThreeGluonTensor η k3 k2 k1 μ3 μ2 μ1 = -ymThreeGluonTensor η k1 k2 k3 μ1 μ2 μ3 ∧
    ymThreeGluonTensor η k2 k3 k1 μ2 μ3 μ1 = ymThreeGluonTensor η k1 k2 k3 μ1 μ2 μ3 := by
  unfold ymThreeGluonTensor
  rw [hη μ2 μ1, hη μ3 μ2, hη μ1 μ3]
  refine ⟨by ring, by ring, by ring, by ring⟩

/-- Colour-dressed non-Abelian 3-gluon vertex $f^{a_1 a_2 a_3} V^{\mu_1\mu_2\mu_3}(k_1, k_2, k_3)$. -/
def fullThreeGluonVertex {α : Type*} {d : ℕ}
    (f : α → α → α → R) (η : Matrix (Fin d) (Fin d) R)
    (a1 a2 a3 : α) (k1 k2 k3 : Fin d → R) (μ1 μ2 μ3 : Fin d) : R :=
  f a1 a2 a3 * ymThreeGluonTensor η k1 k2 k3 μ1 μ2 μ3

/-- **Complete $S_3$ Bose Symmetry of the Non-Abelian 3-Gluon Vertex (`qou-t3zb`, §2):**
    Because both the ribbon-pant colour factor $f^{a_1 a_2 a_3}$ and the kinematic vertex
    $V^{\mu_1\mu_2\mu_3}(k_1, k_2, k_3)$ flip sign under every odd permutation, their product is
    invariant under all transpositions $(1 \leftrightarrow 2)$, $(2 \leftrightarrow 3)$,
    $(1 \leftrightarrow 3)$ and cyclic permutations. -/
theorem fullThreeGluonVertex_bose_symmetry {α : Type*} {d : ℕ}
    {f : α → α → α → R} {η : Matrix (Fin d) (Fin d) R}
    (hf12 : ∀ a b c, f b a c = -f a b c)
    (hf23 : ∀ a b c, f a c b = -f a b c)
    (hf13 : ∀ a b c, f c b a = -f a b c)
    (hfcyc : ∀ a b c, f b c a = f a b c)
    (hη : ∀ μ ν : Fin d, η μ ν = η ν μ)
    (a1 a2 a3 : α) (k1 k2 k3 : Fin d → R) (μ1 μ2 μ3 : Fin d) :
    fullThreeGluonVertex f η a2 a1 a3 k2 k1 k3 μ2 μ1 μ3 =
      fullThreeGluonVertex f η a1 a2 a3 k1 k2 k3 μ1 μ2 μ3 ∧
    fullThreeGluonVertex f η a1 a3 a2 k1 k3 k2 μ1 μ3 μ2 =
      fullThreeGluonVertex f η a1 a2 a3 k1 k2 k3 μ1 μ2 μ3 ∧
    fullThreeGluonVertex f η a3 a2 a1 k3 k2 k1 μ3 μ2 μ1 =
      fullThreeGluonVertex f η a1 a2 a3 k1 k2 k3 μ1 μ2 μ3 ∧
    fullThreeGluonVertex f η a2 a3 a1 k2 k3 k1 μ2 μ3 μ1 =
      fullThreeGluonVertex f η a1 a2 a3 k1 k2 k3 μ1 μ2 μ3 := by
  rcases ymThreeGluonTensor_symmetries hη k1 k2 k3 μ1 μ2 μ3 with ⟨hv12, hv23, hv13, hvcyc⟩
  unfold fullThreeGluonVertex
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [hf12, hv12, neg_mul_neg]
  · rw [hf23, hv23, neg_mul_neg]
  · rw [hf13, hv13, neg_mul_neg]
  · rw [hfcyc, hvcyc]

/-- Transverse inverse gluon propagator bilinear form
    $\Pi_{\mathrm{inv}}(k; \varepsilon_1, \varepsilon_2) = k^2 (\varepsilon_1 \cdot \varepsilon_2) - (k \cdot \varepsilon_1)(k \cdot \varepsilon_2)$. -/
def invTransverseGluonProp {V : Type*} [AddCommGroup V] [Module R V]
    (B : V →ₗ[R] V →ₗ[R] R) (k ε1 ε2 : V) : R :=
  B k k * B ε1 ε2 - B k ε1 * B k ε2

/-- **Off-Shell Slavnov–Taylor / Ward Divergence Identity (`qou-t3zb`, §2):**
    For any symmetric bilinear metric $B$ and momenta $k_1 + k_2 + k_3 = 0$, contracting leg 3 of
    the 3-gluon vertex with its momentum $k_3$ yields the exact difference of transverse inverse
    gluon propagators on legs 2 and 1, with **zero longitudinal Faddeev–Popov ghost remainder**:
    $$V(\varepsilon_1, \varepsilon_2, k_3;\, k_1, k_2, k_3)
      = \Pi_{\mathrm{inv}}(k_2; \varepsilon_1, \varepsilon_2)
      - \Pi_{\mathrm{inv}}(k_1; \varepsilon_1, \varepsilon_2).$$ -/
theorem ymThreeGluon_ward_identity {V : Type*} [AddCommGroup V] [Module R V]
    (B : V →ₗ[R] V →ₗ[R] R) (hB : ∀ u v : V, B u v = B v u)
    {k1 k2 k3 : V} (hk : k1 + k2 + k3 = 0) (ε1 ε2 : V) :
    ymThreeGluonContracted B ε1 ε2 k3 k1 k2 k3 =
      invTransverseGluonProp B k2 ε1 ε2 - invTransverseGluonProp B k1 ε1 ε2 := by
  have hk3 : k3 = -(k1 + k2) := eq_neg_of_add_eq_zero_right hk
  unfold ymThreeGluonContracted invTransverseGluonProp
  rw [hk3]
  simp only [map_sub, map_add, map_neg, LinearMap.sub_apply, LinearMap.add_apply,
    LinearMap.neg_apply]
  rw [hB k2 k1, hB ε2 k1, hB ε2 k2, hB ε1 ε2]
  ring

/-- **On-Shell Ghost-Free Ward Vanishing Corollary:**
    When legs 1 and 2 are massless transverse gluons ($k_1^2 = k_2^2 = 0$ and
    $k_1 \cdot \varepsilon_1 = k_2 \cdot \varepsilon_2 = 0$) and $k_1 + k_2 + k_3 = 0$, a pure
    gauge polarization $\varepsilon_3 = k_3$ decouples identically (`= 0`) without ghosts. -/
theorem ymThreeGluon_onshell_ward_zero {V : Type*} [AddCommGroup V] [Module R V]
    (B : V →ₗ[R] V →ₗ[R] R) (hB : ∀ u v : V, B u v = B v u)
    {k1 k2 k3 ε1 ε2 : V} (hk : k1 + k2 + k3 = 0)
    (hm1 : B k1 k1 = 0) (hm2 : B k2 k2 = 0)
    (ht1 : B k1 ε1 = 0) (ht2 : B k2 ε2 = 0) :
    ymThreeGluonContracted B ε1 ε2 k3 k1 k2 k3 = 0 := by
  rw [ymThreeGluon_ward_identity B hB hk ε1 ε2]
  unfold invTransverseGluonProp
  rw [hm1, hm2, ht1, ht2]
  ring

end KinematicAndWard

-- ============================================================================
-- §3. Bern–Kosower Pinch + Spin Decomposition
-- ============================================================================

section BernKosower

/-- Scalar-convection pinch vertex (`½` times the cyclic sea-gull + IBP derivative sum)
    generated when adjacent proper-time insertions coalesce. Over any commutative ring in which
    `2` is a unit. -/
def bkConvectionPinch {R V : Type*} [CommRing R] [Invertible (2 : R)] [AddCommGroup V]
    [Module R V] (B : V →ₗ[R] V →ₗ[R] R) (ε1 ε2 ε3 k1 k2 k3 : V) : R :=
  ⅟2 * (B ε1 ε2 * B (k1 - k2) ε3 +
        B ε2 ε3 * B (k2 - k3) ε1 +
        B ε3 ε1 * B (k3 - k1) ε2)

/-- Abelianized single-leg Lorentz spin field-strength bilinear
    $\varepsilon_a \cdot F_c \cdot \varepsilon_b = (\varepsilon_a \cdot \varepsilon_c)(k_c \cdot \varepsilon_b) - (\varepsilon_a \cdot k_c)(\varepsilon_c \cdot \varepsilon_b)$
    associated with $F_c^{\mu\nu} = \varepsilon_c^\mu k_c^\nu - k_c^\mu \varepsilon_c^\nu$. -/
def bkLegFieldStrength {R V : Type*} [CommRing R] [AddCommGroup V] [Module R V]
    (B : V →ₗ[R] V →ₗ[R] R) (εa εb εc kc : V) : R :=
  B εa εc * B kc εb - B εa kc * B εc εb

/-- Each single-leg spin field-strength insertion vanishes identically under pure-gauge
    substitution $\varepsilon_c = k_c$. -/
theorem bkLegFieldStrength_pure_gauge_zero {R V : Type*} [CommRing R] [AddCommGroup V] [Module R V]
    (B : V →ₗ[R] V →ₗ[R] R) (εa εb kc : V) :
    bkLegFieldStrength B εa εb kc kc = 0 := by
  unfold bkLegFieldStrength
  ring

/-- Cyclic spin-1 magnetic-moment vertex $\frac{1}{2}\sum_{\mathrm{cyc}} \varepsilon_a \cdot F_c \cdot \varepsilon_b$,
    over any commutative ring in which `2` is a unit. -/
def bkSpinFieldStrength {R V : Type*} [CommRing R] [Invertible (2 : R)] [AddCommGroup V]
    [Module R V] (B : V →ₗ[R] V →ₗ[R] R) (ε1 ε2 ε3 k1 k2 k3 : V) : R :=
  ⅟2 * (bkLegFieldStrength B ε1 ε2 ε3 k3 +
        bkLegFieldStrength B ε2 ε3 ε1 k1 +
        bkLegFieldStrength B ε3 ε1 ε2 k2)

/-- **Bern–Kosower / Strassler Convection + Spin Decomposition (`qou-t3zb`, §3):**
    For any symmetric bilinear metric $B$, the sum of the convection pinch vertex and the
    individually gauge-invariant spin-1 field-strength vertex equals the exact Yang–Mills 3-gluon
    vertex `ymThreeGluonContracted` **off shell** (even prior to imposing $k_1 + k_2 + k_3 = 0$). -/
theorem bernKosower_convection_plus_spin_eq_ymThreeGluon {R V : Type*} [CommRing R]
    [Invertible (2 : R)] [AddCommGroup V] [Module R V]
    (B : V →ₗ[R] V →ₗ[R] R) (hB : ∀ u v : V, B u v = B v u)
    (ε1 ε2 ε3 k1 k2 k3 : V) :
    bkConvectionPinch B ε1 ε2 ε3 k1 k2 k3 + bkSpinFieldStrength B ε1 ε2 ε3 k1 k2 k3 =
      ymThreeGluonContracted B ε1 ε2 ε3 k1 k2 k3 := by
  have half : ∀ X Y Z : R, X + Y = 2 * Z → ⅟2 * X + ⅟2 * Y = Z := by
    intro X Y Z h
    rw [← mul_add, h, ← mul_assoc, invOf_mul_self, one_mul]
  unfold bkConvectionPinch bkSpinFieldStrength
  refine half _ _ _ ?_
  unfold bkLegFieldStrength ymThreeGluonContracted
  simp only [map_sub, LinearMap.sub_apply]
  rw [hB ε2 ε1, hB ε3 ε2, hB ε1 ε3,
    hB k1 ε3, hB k2 ε3, hB k2 ε1, hB k3 ε1, hB k3 ε2, hB k1 ε2]
  ring

/-- Archimedean `(R := ℝ)` specialisation of `ymThreeGluon_ward_identity` (§7c `_real` pair). -/
theorem ymThreeGluon_ward_identity_real {V : Type*} [AddCommGroup V] [Module ℝ V]
    (B : V →ₗ[ℝ] V →ₗ[ℝ] ℝ) (hB : ∀ u v : V, B u v = B v u)
    {k1 k2 k3 : V} (hk : k1 + k2 + k3 = 0) (ε1 ε2 : V) :
    ymThreeGluonContracted B ε1 ε2 k3 k1 k2 k3 =
      invTransverseGluonProp B k2 ε1 ε2 - invTransverseGluonProp B k1 ε1 ε2 :=
  ymThreeGluon_ward_identity B hB hk ε1 ε2


end BernKosower

end QOU.StandardModel.RibbonPantBernKosowerGluonVertex
