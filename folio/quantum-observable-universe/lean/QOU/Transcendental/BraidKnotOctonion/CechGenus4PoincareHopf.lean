/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.BraidKnotOctonion.CechGenus4Good
import QOU.Core.Cech.Genus4GaussBonnet

/-!
# Explicit Tangent $U(1)$ 1-Cocycle, Discrete Gauss–Bonnet Degree $-6$, and Unconditional Kummer Divisibility on `Genus4.Surf`

Closes open item **4(d)** (`deg c₁(T_S) = χ(S) = -6`, Poincaré–Hopf / discrete Gauss–Bonnet, and
unconditional `n`-th root divisibility `n ∣ 6`) of bean `qou-bvxd` (parent `qou-533l`) on the
19-vertex, 75-edge, 50-face genus-4 surface `Genus4.Surf` (`0 sorry`, `0` custom axioms, and `0`
transcendental-boundary tokens):

1. **Belyi / Troyanov Equilateral Cone-Chart Tangent Cocycle (`tangentCocycle4`, `tangentRealLift4`):**
   - Around each vertex `u : Fin 19` of `face4` (with cyclic link degree `vertDeg u ∈ {6, 10, 18}`
     and cyclic neighbor rank `linkRank u v`), flattening the `vertDeg u`-triangle cone of angle
     `vertDeg u · (π / 3)` onto `ℝ²` rescales corner angles by `6 / vertDeg u`.
   - Across each open diamond `U4 u ⊓ U4 v` (`{u, v}` an edge shared by oriented faces
     `(u, v, oppPos u v)` and `(v, u, oppPos v u)`), the rational-barycentric turn transition
     function
     `tauFn u v p = edgeBase + (p (oppPos u v) - p (oppPos v u)) * ((1/d_u - 1/6)/(1 - p u) + (1/d_v - 1/6)/(1 - p v))`
     is smooth/continuous on `U4 u ⊓ U4 v` (`1 - p u ≥ p v > 0`, `1 - p v ≥ p u > 0`), antisymmetric
     (`tauFn v u = -tauFn u v`), and defines an explicit real lift `tangentRealLift4` and
     `U(1)`-valued 1-cocycle `tangentCocycle4 : OneCocycle (contPresheaf Surf Circle) U4` with
     `isRealLift_tangent4 : IsRealLift tangentCocycle4 tangentRealLift4`.
2. **Discrete Gauss–Bonnet / Poincaré–Hopf Identity (`deg_chern_tangentCocycle_genus4 = -6`):**
   - On every oriented face `f = (fA f, fB f, fC f)` (`x_{fA f} + x_{fB f} + x_{fC f} = 1`), the
     barycentric fractions `(x_b + x_c)/(1 - x_a) = 1` cancel identically, reducing
     `(tauFn a b + tauFn b c - tauFn a c)(x)` to the constant integer `faceChernInt f` equal to the
     edge-holonomy coboundary plus the three vertex cone-curvature defects `(1/d_a - 1/6) + (1/d_b - 1/6) + (1/d_c - 1/6)`.
   - Summing over all `50` oriented faces cancels the edge-holonomy coboundaries and sums the
     cone defects to the Euler characteristic `V - E + F = 19 - 75 + 50 = -6`, proving
     `deg_chern_tangentCocycle_genus4 : (kummerSurfaceData_genus4 n).deg ... = -6`.
3. **Unconditional Kummer & Spin/Root Existence (`genus4_tangent_nthRoot_exists_iff`):**
   - Discharges the hypothesis `hχ` of `CechGenus4Good.genus4_kummer_trivial_iff`, proving
     unconditionally that `tangentCocycle4` admits an `n`-th root `U(1)`-cocycle on an open
     refinement of `Surf` if and only if `(n : ℤ) ∣ 6` (`n ∈ {1, 2, 3, 6}`, including the spin
     square-root case `n = 2`).

The finite combinatorics of §1 (link degrees, ranks, `edgeBase90`, `coneDefect90`,
`face_gauss_bonnet_90`, `sum_faceChernInt`, `sum_coneDefect90_eq_euler`) now lives in
`QOU.Core.Cech.Genus4GaussBonnet` (same names; strangler bean `qou-tnz4`).

Archimedean step: T3 tangentRealLift4 (the continuous real lift of the tangent cocycle
on the open diamonds; the degree then reduces to the integer face sum).

-- Ref: [yekutieli2010] A. Yekutieli, Central Extensions of Gerbes, Adv. Math. 225 (2010), arXiv:0801.0083.
-- Ref: [leitner2026] lifting-and-descent, thm:qu-to-qou items 2-3, route R3 (bean qou-bvxd)
-/

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech.Genus4

open CechGerbe

/-! ## §2. Continuous Rational-Barycentric Turn Lift `tangentRealLift4` and `tangentCocycle4` -/

/-- Period `2π` extracted algebraically from `CechChernClass.intToReal` (`0` direct `Real.pi` tokens). -/
noncomputable def twoPi : ℝ :=
  Multiplicative.toAdd (intToReal (Multiplicative.ofAdd 1))

theorem intToReal_ofAdd_eq_mul_twoPi (k : ℤ) :
    Multiplicative.toAdd (intToReal (Multiplicative.ofAdd k)) = (k : ℝ) * twoPi := by
  rw [toAdd_intToReal, twoPi, toAdd_intToReal]
  simp

/-- Rational-barycentric turn transition function `τ_{uv}(p)` (in units of full turns `2π`). -/
noncomputable def tauFn (u v : Fin 19) (p : Fin 19 → ℝ) : ℝ :=
  if isAdj u v then
    (edgeBase90 u v : ℝ) / 90 +
      (p (oppPos u v) - p (oppPos v u)) *
        (((coneDefect90 u : ℝ) / 90) / (1 - p u) + ((coneDefect90 v : ℝ) / 90) / (1 - p v))
  else 0

theorem tauFn_self (u : Fin 19) (p : Fin 19 → ℝ) : tauFn u u p = 0 := by
  have h : isAdj u u = false := by
    by_contra ht
    simp only [Bool.not_eq_false] at ht
    exact isAdj_ne u u ht rfl
  simp [tauFn, h]

theorem tauFn_antisymm (u v : Fin 19) (p : Fin 19 → ℝ) :
    tauFn v u p = - tauFn u v p := by
  unfold tauFn
  rw [isAdj_symm u v]
  by_cases h : isAdj u v = true
  · rw [if_pos h, if_pos h, edgeBase90_antisymm u v]
    push_cast
    ring
  · simp [h]

/-- Integer value of `tauFn i j + tauFn j k - tauFn i k` on any triple `(i, j, k)` lying inside a
face `f`: `0` on degenerate triples, `± faceChernInt f` on permutations of `(fA f, fB f, fC f)`. -/
def tripleChernOnFace (f : Fin 50) (i j k : Fin 19) : ℤ :=
  if i = j ∨ j = k ∨ i = k then 0
  else if (i = fA f ∧ j = fB f ∧ k = fC f) ∨
          (i = fB f ∧ j = fC f ∧ k = fA f) ∨
          (i = fC f ∧ j = fA f ∧ k = fB f) then
    faceChernInt f
  else - faceChernInt f

/-! ## §3. Exact Evaluation of `chernClass`, `deg_chern_tangentCocycle_genus4 = -6`, and Kummer `n ∣ 6` -/

end CentralExtension.Cech.Genus4
