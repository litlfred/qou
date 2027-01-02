/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Lichnerowicz.ReebClifford
import Mathlib.Algebra.Quaternion
import Mathlib.Tactic.Module

/-!
# The Lichnerowicz identity on the contact three-sphere, for every `q`

A curved case of `QOU.Lichnerowicz.ReebClifford.cliffordReeb_weitzenbock` in which every hypothesis
is checked. The frame `e 0, e 1, e 2` satisfies `[e 0, e 1] = 4 e 2` and its cyclic images, as the
left-invariant fields of `SU(2)`, and `e 2` is the Reeb field. The Clifford elements are quaternion
units that commute with the `e a`. Write `p = q⁻¹`. The weights `p, p, 1` make the frame orthonormal
for a Berger metric, and the spinor derivatives of its connection without torsion are
`p e 0 + p² c 0`, `p e 1 + p² c 1` and `e 2 + (2 - p²) c 2`.

* `berger_curvature`: the Clifford image of the spinor curvature is the constant `8 p² - 2 p⁴`;
* `berger_weitzenbock`: `𝔇² = Δ_q + (8 p² - 2 p⁴)`.

At `q = 1` the constant is `6`, a quarter of the scalar curvature `24` of this round sphere.

The relations hold in the quaternions with `e a = 0`, the constant spinors
(`berger_constant_spinors`), so the hypotheses are consistent.
-/

set_option autoImplicit false

namespace QOU.Lichnerowicz.BergerSphere

open Finset Weitzenbock QOU.Lichnerowicz.ReebClifford

variable {R E : Type*} [CommRing R] [Ring E] [Algebra R E]

/-- The Christoffel symbols of the weighted frame. -/
def gam (p : R) : Fin 3 → Fin 3 → Fin 3 → R :=
  ![![![0, 0, 0], ![0, 0, 2 * p ^ 2], ![0, -(2 * p ^ 2), 0]],
    ![![0, 0, -(2 * p ^ 2)], ![0, 0, 0], ![2 * p ^ 2, 0, 0]],
    ![![0, 2 * (2 - p ^ 2), 0], ![-(2 * (2 - p ^ 2)), 0, 0], ![0, 0, 0]]]

/-- The structure constants of the weighted frame. -/
def str (p : R) (a b d : Fin 3) : R := gam p a b d - gam p b a d

/-- The spinor derivatives before the weights are applied. -/
def nab (p : R) (e c : Fin 3 → E) : Fin 3 → E :=
  ![e 0 + p • c 0, e 1 + p • c 1, e 2 + (2 - p ^ 2) • c 2]

/-- The relations of the frame and of the Clifford elements. -/
structure Rel (e c : Fin 3 → E) : Prop where
  /-- squares -/
  sq : ∀ a, c a * c a = -1
  /-- products of distinct units -/
  c01 : c 0 * c 1 = c 2
  /-- products of distinct units -/
  c12 : c 1 * c 2 = c 0
  /-- products of distinct units -/
  c20 : c 2 * c 0 = c 1
  /-- products of distinct units -/
  c10 : c 1 * c 0 = -c 2
  /-- products of distinct units -/
  c21 : c 2 * c 1 = -c 0
  /-- products of distinct units -/
  c02 : c 0 * c 2 = -c 1
  /-- brackets of the frame -/
  e01 : e 0 * e 1 = e 1 * e 0 + (4 : R) • e 2
  /-- brackets of the frame -/
  e12 : e 1 * e 2 = e 2 * e 1 + (4 : R) • e 0
  /-- brackets of the frame -/
  e20 : e 2 * e 0 = e 0 * e 2 + (4 : R) • e 1
  /-- the units commute with the frame -/
  ec : ∀ a b, e a * c b = c b * e a

/-- The structure constants of the weighted frame are those of the brackets: `4 p²`, `4`, `4`. -/
theorem str_values (p : R) : str p 0 1 2 = 4 * p ^ 2 ∧ str p 1 2 0 = 4 ∧ str p 2 0 1 = 4 := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [str, gam] <;> ring

/-- **The spinor curvature of the Berger sphere** has the constant Clifford image `8 p² - 2 p⁴`. -/
theorem berger_curvature (p : R) {e c : Fin 3 → E} (h : Rel (R := R) e c) :
    cliff c (curv (fun a b d => algebraMap R E (str p a b d)) (weighted p 2 (nab p e c))) =
      algebraMap R E (8 * p ^ 2 - 2 * p ^ 4) := by
  obtain ⟨sq, c01, c12, c20, c10, c21, c02, e01, e12, e20, ec⟩ := h
  have hf : (univ : Finset (Fin 3 × Fin 3)).filter (fun p => p.1 < p.2) =
      {(0, 1), (0, 2), (1, 2)} := by decide
  rw [cliff, hf, Algebra.algebraMap_eq_smul_one]
  simp only [curv, Fin.sum_univ_three, ← Algebra.smul_def]
  simp [weighted, nab, str, gam, add_mul, mul_add, mul_sub, ec, e01, e12, e20]
  have as : ∀ {a b : Fin 3} {z : E}, c a * c b = z → ∀ y, c a * (c b * y) = z * y :=
    fun h y => by rw [← mul_assoc, h]
  simp only [c01, c12, c20, c10, c21, c02, sq, as c01, as c12, as c20, as c10, as c21, as c02,
    neg_mul, mul_neg, neg_neg, smul_neg]
  module

/-- **The Lichnerowicz identity on the Berger sphere, for every `q`.** -/
theorem berger_weitzenbock (p : R) {e c : Fin 3 → E} (h : Rel (R := R) e c) :
    (p • dirac c (nab p e c) + (1 - p) • (c 2 * nab p e c 2)) *
        (p • dirac c (nab p e c) + (1 - p) • (c 2 * nab p e c 2)) =
      -∑ a, weighted p 2 (nab p e c) a * weighted p 2 (nab p e c) a +
        algebraMap R E (8 * p ^ 2 - 2 * p ^ 4) := by
  have hc : ∀ a b, a ≠ b → c a * c b = -(c b * c a) := by
    intro a b hab
    fin_cases a <;> fin_cases b <;>
      simp [h.c01, h.c12, h.c20, h.c10, h.c21, h.c02] at hab ⊢
  rw [← berger_curvature p h, cliffordReeb_weitzenbock p 2
    (G := fun a b d => algebraMap R E (gam p a b d))
    (s := fun a b d => algebraMap R E (str p a b d)) hc]
  · congr 1
    rw [← sum_neg_distrib]
    refine sum_congr rfl fun a _ => ?_
    rw [h.sq, hess]
    fin_cases a <;> simp [Fin.sum_univ_three, gam]
  · intro a b
    simp only [Fin.sum_univ_three, ← Algebra.smul_def]
    fin_cases a <;> fin_cases b <;>
      simp [weighted, nab, gam, add_mul, mul_add, h.ec, h.sq, h.c01, h.c12, h.c20, h.c10, h.c21,
        h.c02]
    all_goals module
  · intro a b d
    fin_cases a <;> fin_cases b <;> fin_cases d <;> simp [gam]
  · intro a b d i; exact Algebra.commutes _ _
  · intro a b d; exact map_sub _ _ _

/-- **Constant spinors.** The quaternion units with `e a = 0` satisfy the relations. -/
theorem berger_constant_spinors :
    Rel (R := R) (E := Quaternion R) (fun _ => 0) ![⟨0, 1, 0, 0⟩, ⟨0, 0, 1, 0⟩, ⟨0, 0, 0, 1⟩] := by
  constructor
  case sq => intro a; fin_cases a <;> ext <;> simp
  all_goals first
    | (intro a b; simp)
    | (simp; done)
    | (ext <;> simp; done)

/-- **The statement of `prop:reeb-clifford-weitzenbock`.** (1) The Lichnerowicz identity for the
Clifford Reeb term, for a frame of any size; (2) the curvature term is a quarter of the scalar
curvature plus the Clifford image of the twist; (3) without the Clifford factor the identity on flat
spinors forces `8 (1 - q⁻¹) = 0`; (4) the contact three-sphere. -/
theorem reeb_clifford_weitzenbock (q : Rˣ) {ι : Type*} [Fintype ι] [LinearOrder ι] (ξ : ι)
    {c η N : ι → E} {G s : ι → ι → ι → E} {Riem : ι → ι → ι → ι → E} {F : ι → ι → E}
    (hc : IsClifford c η)
    (hN : ∀ a b, weighted ((q⁻¹ : Rˣ) : R) ξ N a * c b =
      c b * weighted ((q⁻¹ : Rˣ) : R) ξ N a + ∑ d, G a b d * c d)
    (hG : ∀ a b d, G a b d = -G a d b) (hGc : ∀ a b d i, G a b d * c i = c i * G a b d)
    (hs : ∀ a b d, s a b d = G a b d - G b a d) :
    ((((q⁻¹ : Rˣ) : R) • dirac c N + (1 - ((q⁻¹ : Rˣ) : R)) • (c ξ * N ξ)) *
        (((q⁻¹ : Rˣ) : R) • dirac c N + (1 - ((q⁻¹ : Rˣ) : R)) • (c ξ * N ξ)) =
      ∑ a, c a * c a * hess G (weighted ((q⁻¹ : Rˣ) : R) ξ N) a a +
        cliff c (curv s (weighted ((q⁻¹ : Rˣ) : R) ξ N))) ∧
    (IsRiemann c Riem → (∀ a b, 4 * (curv s (weighted ((q⁻¹ : Rˣ) : R) ξ N) a b - F a b) =
        ∑ i, ∑ j, Riem a b i j * (c i * c j)) → (∀ x : E, 12 * x = 0 → x = 0) →
      4 * cliff c (curv s (weighted ((q⁻¹ : Rˣ) : R) ξ N)) =
        ∑ a, ∑ b, Riem a b b a * (η b * η a) + 4 * cliff c F) ∧
    (∀ Δ Z : AddMonoid.End (FlatPlane.Spin R),
      Z * FlatPlane.mulBy (.X 0) = FlatPlane.mulBy (.X 0) * Z →
      ((Δ * FlatPlane.mulBy (.X 0) - FlatPlane.mulBy (.X 0) * Δ) * FlatPlane.mulBy (.X 0)
        - FlatPlane.mulBy (.X 0) * (Δ * FlatPlane.mulBy (.X 0) - FlatPlane.mulBy (.X 0) * Δ))
          * FlatPlane.g1 = FlatPlane.g1 *
        ((Δ * FlatPlane.mulBy (.X 0) - FlatPlane.mulBy (.X 0) * Δ) * FlatPlane.mulBy (.X 0)
        - FlatPlane.mulBy (.X 0) * (Δ * FlatPlane.mulBy (.X 0) - FlatPlane.mulBy (.X 0) * Δ)) →
      (FlatPlane.mulBy (.C ((q⁻¹ : Rˣ) : R)) *
            (FlatPlane.g0 * FlatPlane.der 0 + FlatPlane.g1 * FlatPlane.der 1)
          + FlatPlane.mulBy (.C (1 - ((q⁻¹ : Rˣ) : R))) * FlatPlane.der 0)
        * (FlatPlane.mulBy (.C ((q⁻¹ : Rˣ) : R)) *
            (FlatPlane.g0 * FlatPlane.der 0 + FlatPlane.g1 * FlatPlane.der 1)
          + FlatPlane.mulBy (.C (1 - ((q⁻¹ : Rˣ) : R))) * FlatPlane.der 0) = Δ + Z →
      8 * (1 - ((q⁻¹ : Rˣ) : R)) = 0) ∧
    ∀ (e u : Fin 3 → E), Rel (R := R) e u → ∀ p : R,
      (p • dirac u (nab p e u) + (1 - p) • (u 2 * nab p e u 2)) *
          (p • dirac u (nab p e u) + (1 - p) • (u 2 * nab p e u 2)) =
        -∑ a, weighted p 2 (nab p e u) a * weighted p 2 (nab p e u) a +
          algebraMap R E (8 * p ^ 2 - 2 * p ^ 4) :=
  ⟨cliffordReeb_weitzenbock _ ξ
      (fun a b h => eq_neg_of_add_eq_zero_left (by rw [hc.rel, if_neg h])) hN hG hGc hs,
    fun hR hF h12 => cliffordReeb_scalar _ ξ hc hR hF h12,
    fun _ _ hZ hΔ hW => FlatPlane.no_weitzenbock q hZ hΔ hW,
    fun _ _ h p => berger_weitzenbock p h⟩

end QOU.Lichnerowicz.BergerSphere
