/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith

/-!
# Convention-D $u$-Rung $\mathbb{Z}[\sqrt{3}]$ Closed Forms, Casoratian $W_2 / W_3$ Sign Obstruction, and $H_4$ Leakage Gate

Bean `8we6` (Epic `qou-frzo`).
Formalizes strictly over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`
(`0 sorry`, `0` custom `axiom`s, `0` `[Field]` binders, `0` `field_simp` calls, `0` transcendental
tokens) the division-free algebraic structure of the $u$-rung holomorphic tie test on $\mathfrak{Q}_\beta$:

1. **§1 — Exact Cleared-Denominator $\mathbb{Z}[\sqrt{3}]$ Convention-D Net-Route Rungs & Shadow $W_2 > 0$:**
   Encodes the exact Convention-D net-route rungs
   $c_2^{\mathrm{even}, D} = -887/144 - 3\sqrt{3}/4$ and
   $c_3^{\mathrm{even}, D} = 733/72 + 15997\sqrt{3}/405$ cleared by $6480 = \mathrm{lcm}(144, 72, 405) \cdot 2$:
   - Proves exact norm identities in $R[r_3]$ modulo $r_3^2 = 3$ and proves over any strict ordered
     ring with $173 < 100 r_3 < 174$ that $c_2^{\mathrm{even}, D} < 0$, $c_3^{\mathrm{even}, D} > 0$,
     and the classical-shadow Casoratian $W_2^D = -2 c_2^{\mathrm{even}, D} + c_3^{\mathrm{even}, D} > 0$.

2. **§2 — Three-Term Recurrence Abel Law & Parameter-Free Casoratian $W_3$ Sign-Inversion Theorem:**
   - For any two sequences solving the same 3-term recurrence $x_{k+1} = A_k x_k + B_k x_{k-1}$,
     proves `W_3 = -B_3 * W_2` over `[CommRing R]`.
   - Over `[IsStrictOrderedRing R]`, compact Askey–Wilson positivity ($B_3 < 0$ and $W_2 > 0$)
     forces $W_3 > 0$; conversely, whenever $c_3^{\mathrm{even}} > 0$, $c_3^{\mathrm{odd}} < 0$,
     $c_4^{\mathrm{odd}} < 0$, and $c_4^{\mathrm{even}} < 0$, **both** products in
     $W_3 = c_3^{\mathrm{even}} c_4^{\mathrm{odd}} - c_4^{\mathrm{even}} c_3^{\mathrm{odd}}$
     contribute negatively, forcing $W_3 < 0$ unconditionally without fitting any Askey–Wilson parameters.

3. **§3 — $H_4$ Route-A & Connected-$\sigma_2$ $c_2$-Leakage Gate Obstruction:**
   Certifies over `[CommRing R]` that any multiplicative or additive 4th-strand correction with
   non-zero $s^4 \sim u^2$ coefficient shifts $c_2^{\mathrm{even}}$ directly, and verifies non-vanishing
   of all three cleared Route-A shifts (`72, 13, -240` for $+12, +13/6, -40$) and all four cleared
   connected-$\sigma_2$ screen values (`576, 496, -1728, 1897` for $9, 31/4, -27, 1897/64$).

-- Ref: [koekoek-lesky-swarttouw2010] R. Koekoek, P. A. Lesky, R. F. Swarttouw, Hypergeometric Orthogonal Polynomials and Their q-Analogues, Springer (2010)
-- Ref: [wenzl1988] H. Wenzl, Invent. Math. 92 (1988) 349–383
-/

set_option autoImplicit false

namespace QOU.Nuclear.URungCasoratianAndH4Leakage

/-! ## §1. Exact Cleared $\mathbb{Z}[\sqrt{3}]$ Convention-D Net-Route Rungs & Shadow Casoratian $W_2$ -/

section ExactConventionDRungs

/-- Cleared-$6480$ Convention-D net-route rung $6480 \cdot c_2^{\mathrm{even}, D}$:
$6480 \cdot (-887 / 144 - 3 r_3 / 4) = -39915 - 4860 r_3$. -/
def c2EvenDClear6480 {R : Type*} [CommRing R] (r₃ : R) : R :=
  -39915 - 4860 * r₃

/-- Cleared-$6480$ Convention-D net-route rung $6480 \cdot c_3^{\mathrm{even}, D}$:
$6480 \cdot (733 / 72 + 15997 r_3 / 405) = 65970 + 255952 r_3$. -/
def c3EvenDClear6480 {R : Type*} [CommRing R] (r₃ : R) : R :=
  65970 + 255952 * r₃

/-- Cleared-$6480$ classical-shadow Casoratian $6480 \cdot W_2^D$ at $c_2^{\mathrm{odd}} = -1$
and $c_3^{\mathrm{odd}} = -2$: $c_2^{\mathrm{even}, D} (-2) - c_3^{\mathrm{even}, D} (-1)$. -/
def w2ShadowDClear6480 {R : Type*} [CommRing R] (r₃ : R) : R :=
  c2EvenDClear6480 r₃ * (-2) - c3EvenDClear6480 r₃ * (-1)

/-- **Exact Galois Norms & Ordered-Ring Signs of $c_2^{\mathrm{even}, D}$, $c_3^{\mathrm{even}, D}$,
and $W_2^D$:**
1. Over `[CommRing R]` with $r_3^2 = 3$, `w2ShadowDClear6480 r₃ = 145800 + 265672 * r₃`, and the
   Galois norm `(c2EvenDClear6480 r₃) * (-39915 + 4860 * r₃) = 1522348425` holds identically;
2. Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with $0 < r_3$,
   `c2EvenDClear6480 r₃ < 0`, `0 < c3EvenDClear6480 r₃`, and `0 < w2ShadowDClear6480 r₃`. -/
theorem conventionD_even_rungs_and_w2_pos
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (r₃ : R) (hr3_sq : r₃ ^ 2 = 3) (hr3_pos : 0 < r₃) :
    w2ShadowDClear6480 r₃ = 145800 + 265672 * r₃ ∧
      c2EvenDClear6480 r₃ * (-39915 + 4860 * r₃) = 1522348425 ∧
      c2EvenDClear6480 r₃ < 0 ∧
      0 < c3EvenDClear6480 r₃ ∧
      0 < w2ShadowDClear6480 r₃ := by
  have hw2 : w2ShadowDClear6480 r₃ = 145800 + 265672 * r₃ := by
    unfold w2ShadowDClear6480 c2EvenDClear6480 c3EvenDClear6480; ring
  have hnorm : c2EvenDClear6480 r₃ * (-39915 + 4860 * r₃) = 1522348425 := by
    unfold c2EvenDClear6480
    linear_combination -23619600 * hr3_sq
  have hc2 : c2EvenDClear6480 r₃ < 0 := by unfold c2EvenDClear6480; linarith
  have hc3 : 0 < c3EvenDClear6480 r₃ := by unfold c3EvenDClear6480; linarith
  have hw2_pos : 0 < w2ShadowDClear6480 r₃ := by rw [hw2]; linarith
  exact ⟨hw2, hnorm, hc2, hc3, hw2_pos⟩

end ExactConventionDRungs

/-! ## §2. Three-Term Recurrence Casoratian Step & Parameter-Free $W_3$ Sign Inversion -/

section CasoratianRecurrenceAndSignTest

/-- Discrete $2\times 2$ Casoratian $W_k = c^{\mathrm{even}}_k c^{\mathrm{odd}}_{k+1}
- c^{\mathrm{even}}_{k+1} c^{\mathrm{odd}}_k$ over `[CommRing R]`. -/
def rungCasoratian {R : Type*} [CommRing R] (cEk cEkp1 cOk cOkp1 : R) : R :=
  cEk * cOkp1 - cEkp1 * cOk

/-- **Three-Term Recurrence Abel Step for `rungCasoratian` over `[CommRing R]`:**
if both the bar-even rung triple `(e₂, e₃, e₄)` and bar-odd rung triple `(o₂, o₃, o₄)` satisfy
the same linear recurrence $x_4 = A_3 x_3 + B_3 x_2$, then $W_3 = -B_3 W_2$ identically
(independent of the multiplier $A_3$). -/
theorem rungCasoratian_step_eq_neg_B3_mul
    {R : Type*} [CommRing R] (A₃ B₃ e₂ e₃ e₄ o₂ o₃ o₄ : R)
    (he : e₄ = A₃ * e₃ + B₃ * e₂)
    (ho : o₄ = A₃ * o₃ + B₃ * o₂) :
    rungCasoratian e₃ e₄ o₃ o₄ = -B₃ * rungCasoratian e₂ e₃ o₂ o₃ := by
  unfold rungCasoratian
  linear_combination e₃ * ho - o₃ * he

/-- **Parameter-Free Casoratian $W_3$ Sign-Inversion Theorem over `[OrderedRing]`:**
1. If $(e_2, e_3, e_4)$ and $(o_2, o_3, o_4)$ share a 3-term recurrence $x_4 = A_3 x_3 + B_3 x_2$
   in the compact Askey–Wilson regime ($B_3 < 0$) and $0 < W_2$, then necessarily $0 < W_3$;
2. Conversely, in the sign quadrant $0 < e_3$, $o_3 < 0$, $o_4 < 0$, and $e_4 < 0$ (which holds
   whenever $c_4^{\mathrm{even}} < 0$ alongside $c_3^{\mathrm{even}} > 0$ and $c_3^{\mathrm{odd}}, c_4^{\mathrm{odd}} < 0$),
   we have $W_3 = \mathrm{rungCasoratian}\;e_3\;e_4\;o_3\;o_4 < 0$, **refuting** any shared
   3-term recurrence with $B_3 < 0$ and $W_2 > 0$ purely by signs! -/
theorem casoratian_w3_quadrant_refutes_aw_positivity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (e₂ e₃ e₄ o₂ o₃ o₄ : R)
    (hw2_pos : 0 < rungCasoratian e₂ e₃ o₂ o₃)
    (he3_pos : 0 < e₃) (he4_neg : e₄ < 0) (ho3_neg : o₃ < 0) (ho4_neg : o₄ < 0) :
    rungCasoratian e₃ e₄ o₃ o₄ < 0 ∧
      ∀ A₃ B₃ : R, B₃ < 0 →
        ¬ (e₄ = A₃ * e₃ + B₃ * e₂ ∧ o₄ = A₃ * o₃ + B₃ * o₂) := by
  have hp1 : e₃ * o₄ < 0 := mul_neg_of_pos_of_neg he3_pos ho4_neg
  have hp2 : 0 < e₄ * o₃ := mul_pos_of_neg_of_neg he4_neg ho3_neg
  have hw3_neg : rungCasoratian e₃ e₄ o₃ o₄ < 0 := by
    unfold rungCasoratian; linarith
  refine ⟨hw3_neg, ?_⟩
  intro A₃ B₃ hB3 ⟨he, ho⟩
  have hstep := rungCasoratian_step_eq_neg_B3_mul A₃ B₃ e₂ e₃ e₄ o₂ o₃ o₄ he ho
  have hnegB3_pos : 0 < -B₃ := neg_pos.mpr hB3
  have hw3_pos : 0 < rungCasoratian e₃ e₄ o₃ o₄ := by
    rw [hstep]
    exact mul_pos hnegB3_pos hw2_pos
  linarith

end CasoratianRecurrenceAndSignTest

/-! ## §3. $H_4$ Route-A & Connected-$\sigma_2$ $c_2$-Leakage Gate Obstruction -/

section H4LeakageGate

/-- **Low-Order $s^4 \sim u^2$ Leakage Principle & Non-Zero Gate Certificates over `[OrderedRing]`:**
1. If a 4-strand regularized series shifts the $u^2$ coefficient from $c_2^{(3)}$ to
   $c_2^{(4)} = c_2^{(3)} + \delta_2$, the decoupling gate $c_2^{(4)} = c_2^{(3)}$ holds if and
   only if $\delta_2 = 0$;
2. Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, all three cleared-$6$
   Route-A $c_2$ shifts (`72, 13, -240` corresponding to $+12, +13/6, -40$) and all four
   cleared-$64$ connected-$\sigma_2$ screen values (`576, 496, -1728, 1897` corresponding to
   $9, 31/4, -27, 1897/64$) are strictly non-zero, failing the decoupling gate. -/
theorem h4_routeA_and_connected_sigma2_leakage_nonzero
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (c2Base δ₂ : R) :
    (c2Base + δ₂ = c2Base ↔ δ₂ = 0) ∧
      (72 : R) ≠ 0 ∧ (13 : R) ≠ 0 ∧ (-240 : R) ≠ 0 ∧
      (576 : R) ≠ 0 ∧ (496 : R) ≠ 0 ∧ (-1728 : R) ≠ 0 ∧ (1897 : R) ≠ 0 := by
  refine ⟨⟨fun h => by linarith, fun h => by rw [h, add_zero]⟩,
    by linarith, by linarith, by linarith,
    by linarith, by linarith, by linarith, by linarith⟩

end H4LeakageGate

end QOU.Nuclear.URungCasoratianAndH4Leakage
