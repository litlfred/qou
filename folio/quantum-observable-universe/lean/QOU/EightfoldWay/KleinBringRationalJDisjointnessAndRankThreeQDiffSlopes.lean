/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Klein & Bring Rational Elliptic Quotient `j`-Invariant Disjointness from Local Patch Curves and Coordinate-Array-Free Rank-3 Companion `q`-Difference RSZ Slopes (`#15335`)

Ring-first (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `0 sorry`,
`0` custom axioms, `0 Matrix`, `0 Module`, `0 Classical`, `0 noncomputable`, `0 [Field]`, `0 ℝ/ℂ`,
`0` empirical literals, zero fitting outside `(Cal_e, Cal_q, Cal_pi)`, `selected = "none"`)
formalisation attacking Standard Model Wall 6 (`#15335`, extending `#15275`, `#15300`, and `#15307`):

1. **Section 1 (Exact Rational Elliptic Quotient `j`-Invariants of Klein `Σ₃` & Bring `Σ₄` vs
   Locally Varying Cosmic Patch Curves `E_{q_T}` and `E_q`):**
   - Formalises general Weierstrass elliptic models `(a₁, a₂, a₃, a₄, a₆)` over `[CommRing R]` with
     Tate invariants `(b₂, b₄, b₆, b₈, c₄, c₆, Δ)` and the universal syzygy `c₄³ - c₆² = 1728 Δ`.
   - Computes exact cleared `c₄`, `c₆`, `Δ`, and negative rational `j = c₄³ / Δ < 0` (`j_den * c₄³ = j_num * Δ`)
     for Klein's genus-3 quartic Complex-Multiplication elliptic quotient `49a1`
     (`Jac(Σ₃) ~ E_Klein³`, `j = -3375 = -15³`) and three further curves
     (Bring's genus-4 curve has, over ℚ, `Jac(Σ₄) ~ E_{50a}⁴` for the P4 model, Braden–Disney-Hogg
     Prop. 4.5): `50a1` (`j = -25/2`), the
     conductor-320 curve `y² = (x + 2)(x² + 1)` (`j = -64/25`), and a conductor-50 curve in class `50b`,
     the twist of class `50a` by `ℚ(√5)` (`j = -121945/32`).
   - **Obstruction 1A (Sign & `1728` Interval Obstruction):** Over `[IsStrictOrderedRing R]`, every
     Weierstrass / real split-nome Tate curve with `Δ > 0` (`0 < q_T < 1`) satisfies
     `c₄³ ≥ 1728 Δ > 0` (and truncated positive-nome Tate products `Δ_M(q_T) = q_T ∏_{m=1}^M (1 - q_T^m)^{24} > 0`
     with `E_{4,M}(q_T) > 1` satisfy `E_{4,M}(q_T)³ > 1 > q_T ≥ Δ_M(q_T) > 0`), while `#15275`'s
     colour spectral elliptic curve `E_q(s)` (`j = 256 P₄(s)³ / N₁₂(s)`) satisfies
     `32 P₄(s) = (8 s² + 2 s - 5)² + 3 (2 s - 1)² + 36 > 0` and `N₁₂(s) > 0` for **all** `s : R`.
     Hence both `j(E_{q_T}) ≥ 1728 > 0` and `j(E_q(s)) > 0` are strictly disjoint from every
     negative rational `j = nJ / dJ < 0` (including all four Klein, Bring, conductor-320 and class-`50b` curves).
   - **Obstruction 1B (Local Cosmic Patch-Variation Obstruction vs Quadratic Aether Extension):**
     Across locally varying cosmic patches `q(x) > 1`, any constant `q`-independent rational
     `j(E_Σ) = nJ / dJ` can intersect the cleared Laurent modular locus `dJ (q² + 744 q + 196884) = nJ q`
     at most twice (provably failing on at least one of any three distinct patches `q₁ < q₂ < q₃`),
     whereas the quadratic extension `k_{q(x)} = R[X] / (X² - δ(x) X + 1)` (`δ(x) = q(x) + q(x)⁻¹`)
     maintains strictly positive hyperbolic discriminant `δ(x)² - 4 = (q(x) - q(x)⁻¹)² > 0` across
     **every** locally varying patch `1 < q(x)`.

2. **Section 2 (Coordinate-Array-Free Rank-3 Companion `q`-Difference Operators & Ramis–Sauloy–Zhang
   `3`-Slope Newton-Polygon Splitting):**
   - Constructs explicit 3-tuples `Wall6Vec3 R` and 9-entry endomorphisms `Wall6End3 R` (`0 Matrix`,
     `0 Module`) for the order-3 `q`-difference companion operator `C(a₂, a₁, a₀)`, proving exact
     characteristic polynomial `det(λ I₃ - C) = λ³ + a₂ λ² + a₁ λ + a₀`, `tr(C) = -a₂`,
     `det(C) = -a₀`, Cayley–Hamilton annihilation `C³ + a₂ C² + a₁ C + a₀ I₃ = 0`, and 3-term
     recurrence shift equivalence.
   - Proves the Ramis–Sauloy–Zhang (RSZ) Newton-polygon slope sum rule `s₁ + s₂ + s₃ = v₃ - v₀`
     (`= 0` when unimodular `v₀ = v₃ = 0`), proves scalar rank-3 operators `(σ_q - α)³` collapse to
     a single repeated slope `s₁ = s₂ = s₃ = -v(α)` (`0` splitting), and proves every palindromic
     unimodular rank-3 companion system with valuations `(0, -r, -r, 0)` (`r ≥ 1`; Section 3
     realises `r = 2` by the `H_3(R, q)` gluon unit `g` and `r = 4` by the figure-eight `4₁`
     square `g²`) splits into **three strictly distinct symmetric RSZ slopes `(-r, 0, +r)`**
     with `s₁ < s₂ < s₃` and `s₁ + s₂ + s₃ = 0`.
   - Realises the `(0, -r, -r, 0)` profile at `r = 1, 2, 4` by exact integer Laurent coefficient
     lists and their `q`-adic valuations (`palindromic_companion_slope_realizations_r1_r2_r4`), and
     bundles the full block statement (`klein_bring_rational_j_disjointness_and_rank3_qdiff_slopes_statement`).
   - Proves unimodularity `det = 1`, fixed slope-`0` vector `(1, 1, 1)`, and the unipotent Stokes
     commutant dichotomy (`[U(α, β, γ), c I₃] = 0` identically vs `[U(α, β, γ), diag(q⁻ʳ, 1, qʳ)] = 0 ↔ α = β = γ = 0`
     for `1 < q`), isolating zero-instance `ModularCurveJInvariantPinPremise` and
     `RankThreeQDiffStokesSlopePremise` (`selected = "none"`).

3. **Section 3 (Laurent `q`-order valuations of the gluon and figure-eight companions):**
   defines the lowest `q`-order `HasLowestQOrder a n` of `a ∈ R[T;T⁻¹]` (`q^{-n} a` a polynomial
   with non-zero constant term), proves it unique, and computes the coefficient valuations of
   `gluonCompanion3` as `(0, -2, -2, 0) = palindromicCompanionValuations 2` and of `fig8Companion3`
   as `(0, -4, -4, 0) = palindromicCompanionValuations 4`; also factors the aether quadratic
   `(X - q)(X - q⁻¹) = X² - (q + q⁻¹) X + 1` in `R[X]`.

Across the framework `q(x) > 1` varies locally across spacetime patches; `q_0` enters only in the
companion 85-dps witness as our local proton-pinned ambient patch benchmark.

-- Ref: [klein1879] F. Klein, Math. Ann. 14 (1879), 428–471
-- Ref: [riera-rodriguez-1992] G. Riera & R. E. Rodríguez, Pacific J. Math. 154 (1992), 179–200
-- Ref: [braden-northover-2012] H. W. Braden & T. P. Northover, SIGMA 8 (2012), 065
-- Ref: [rsz2013] J.-P. Ramis, J. Sauloy & C. Zhang, Astérisque 355 (2013)
-- Ref: [garoufalidis-le-2005] S. Garoufalidis & T. T. Q. Lê, Geom. Topol. 9 (2005), 1253–1293
-/

namespace QOU.EightfoldWay.KleinBringRationalJDisjointnessAndRankThreeQDiffSlopes

/-! ## Section 1: Exact Rational Elliptic Quotient `j`-Invariants of Klein (`Σ₃`) & Bring (`Σ₄`) vs Local Patch Curves -/

/-- General Weierstrass plane cubic model `y² + a₁ x y + a₃ y = x³ + a₂ x² + a₄ x + a₆` over `[CommRing R]`. -/
@[ext]
structure WeierstrassCurve (R : Type*) where
  a1 : R
  a2 : R
  a3 : R
  a4 : R
  a6 : R
  deriving DecidableEq, Repr

namespace WeierstrassCurve

variable {R : Type*} [CommRing R] (W : WeierstrassCurve R)

def b2 : R := W.a1 ^ 2 + 4 * W.a2

def b4 : R := 2 * W.a4 + W.a1 * W.a3

def b6 : R := W.a3 ^ 2 + 4 * W.a6

def b8 : R :=
  W.a1 ^ 2 * W.a6 + 4 * W.a2 * W.a6 - W.a1 * W.a3 * W.a4 + W.a2 * W.a3 ^ 2 - W.a4 ^ 2

def c4 : R := W.b2 ^ 2 - 24 * W.b4

def c6 : R := -(W.b2 ^ 3) + 36 * W.b2 * W.b4 - 216 * W.b6

def disc : R :=
  -(W.b2 ^ 2 * W.b8) - 8 * W.b4 ^ 3 - 27 * W.b6 ^ 2 + 9 * W.b2 * W.b4 * W.b6

/-- Universal Tate–Weierstrass syzygy `c₄³ - c₆² = 1728 Δ` over every `[CommRing R]`. -/
theorem c4_cubed_sub_c6_sq : W.c4 ^ 3 - W.c6 ^ 2 = 1728 * W.disc := by
  dsimp [c4, c6, disc, b2, b4, b6, b8]
  ring

end WeierstrassCurve

/-- Klein's genus-3 quartic (`PSL(2, 7)`) Complex-Multiplication elliptic quotient `49a1`
(`Jac(Σ₃) ~ E_Klein³`, `y² + x y = x³ - x² - 2 x - 1`, CM by `ℤ[(1 + √-7)/2]`). -/
def kleinQuartic49a1 {R : Type*} [CommRing R] : WeierstrassCurve R :=
  ⟨1, -1, 0, -2, -1⟩

/-- Bring's genus-4 curve (`S₅`) conductor-50 elliptic quotient `50a1`
(`y² + x y + y = x³ - x - 2`, over ℚ, `Jac(Σ₄) ~ E_{50a}⁴`). -/
def bringQuotient50a1 {R : Type*} [CommRing R] : WeierstrassCurve R :=
  ⟨1, 0, 1, -1, -2⟩

/-- Conductor-320 elliptic curve (the declaration name keeps its historical `50b`)
(`y² = (x + 2)(x² + 1) = x³ + 2 x² + x + 2`); it is not a quotient of Bring's curve. -/
def bringRieraRodriguez50b {R : Type*} [CommRing R] : WeierstrassCurve R :=
  ⟨0, 2, 0, 1, 2⟩

/-- Conductor-50 elliptic curve in isogeny class `50b` (twist of class `50a` by `ℚ(√5)`; the
declaration name keeps its historical `50a3`)
(`y² + x y + y = x³ + x² - 3 x + 1`). -/
def bringQuotient50a3 {R : Type*} [CommRing R] : WeierstrassCurve R :=
  ⟨1, 1, 1, -3, 1⟩

/-- **Exact Cleared Weierstrass Invariants & Negative Rational `j`-Invariants of Klein (`Σ₃`) and
Bring (`Σ₄`) Elliptic Quotients and Two Further Curves (`#15335`).**
Over every `[CommRing R]`:
1. `kleinQuartic49a1`: `c₄ = 105`, `c₆ = 1323`, `Δ = -343 = -7³`, `1 · c₄³ = (-3375) · Δ` (`j = -3375 = -15³`);
2. `bringQuotient50a1`: `c₄ = 25`, `c₆ = 1475`, `Δ = -1250 = -2 · 5⁴`, `2 · c₄³ = (-25) · Δ` (`j = -25/2`);
3. `bringRieraRodriguez50b`: `c₄ = 16`, `c₆ = -1664`, `Δ = -1600 = -2⁶ · 5²`, `25 · c₄³ = (-64) · Δ` (`j = -64/25`);
4. `bringQuotient50a3`: `c₄ = 145`, `c₆ = -2105`, `Δ = -800 = -2⁵ · 5²`, `32 · c₄³ = (-121945) · Δ` (`j = -121945/32`). -/
theorem klein_and_bring_elliptic_quotients_negative_rational_j
    (R : Type*) [CommRing R] :
    (kleinQuartic49a1 : WeierstrassCurve R).c4 = 105 ∧
    (kleinQuartic49a1 : WeierstrassCurve R).c6 = 1323 ∧
    (kleinQuartic49a1 : WeierstrassCurve R).disc = -343 ∧
    1 * (kleinQuartic49a1 : WeierstrassCurve R).c4 ^ 3 =
      (-3375) * (kleinQuartic49a1 : WeierstrassCurve R).disc ∧
    (bringQuotient50a1 : WeierstrassCurve R).c4 = 25 ∧
    (bringQuotient50a1 : WeierstrassCurve R).c6 = 1475 ∧
    (bringQuotient50a1 : WeierstrassCurve R).disc = -1250 ∧
    2 * (bringQuotient50a1 : WeierstrassCurve R).c4 ^ 3 =
      (-25) * (bringQuotient50a1 : WeierstrassCurve R).disc ∧
    (bringRieraRodriguez50b : WeierstrassCurve R).c4 = 16 ∧
    (bringRieraRodriguez50b : WeierstrassCurve R).c6 = -1664 ∧
    (bringRieraRodriguez50b : WeierstrassCurve R).disc = -1600 ∧
    25 * (bringRieraRodriguez50b : WeierstrassCurve R).c4 ^ 3 =
      (-64) * (bringRieraRodriguez50b : WeierstrassCurve R).disc ∧
    (bringQuotient50a3 : WeierstrassCurve R).c4 = 145 ∧
    (bringQuotient50a3 : WeierstrassCurve R).c6 = -2105 ∧
    (bringQuotient50a3 : WeierstrassCurve R).disc = -800 ∧
    32 * (bringQuotient50a3 : WeierstrassCurve R).c4 ^ 3 =
      (-121945) * (bringQuotient50a3 : WeierstrassCurve R).disc := by
  dsimp [kleinQuartic49a1, bringQuotient50a1, bringRieraRodriguez50b, bringQuotient50a3,
    WeierstrassCurve.c4, WeierstrassCurve.c6, WeierstrassCurve.disc,
    WeierstrassCurve.b2, WeierstrassCurve.b4, WeierstrassCurve.b6, WeierstrassCurve.b8]
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num,
          by norm_num, by norm_num, by norm_num, by norm_num,
          by norm_num, by norm_num, by norm_num, by norm_num,
          by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- `M`-factor partial product `Δ_M(q_T) = q_T · ∏_{m=1}^M (1 - q_T^m)²⁴` of the Tate curve
discriminant over `[CommRing R]`. -/
def tateDiscPartial {R : Type*} [CommRing R] (qT : R) : Nat → R
  | 0 => qT
  | m + 1 => tateDiscPartial qT m * (1 - qT ^ (m + 1)) ^ 24

/-- `M`-term partial sum `E_{4,M}(q_T) = 1 + 240 · ∑_{m=1}^M m³ q_T^m` of the weight-4 Eisenstein
series of the Tate curve over `[CommRing R]`. -/
def tateE4Partial {R : Type*} [CommRing R] (qT : R) : Nat → R
  | 0 => 1
  | m + 1 => tateE4Partial qT m + 240 * ((m + 1 : Nat) : R) ^ 3 * qT ^ (m + 1)

/-- Cleared degree-4 Weierstrass numerator `P₄(s) = 2 s⁴ + s³ - 2 s² - s + 2` of `#15275`'s colour
spectral elliptic curve `E_q(s)` (`s = √q`, `j(E_q(s)) = 256 P₄(s)³ / N₁₂(s)`). -/
def wall6ColourP4 {R : Type*} [CommRing R] (s : R) : R :=
  2 * s ^ 4 + s ^ 3 - 2 * s ^ 2 - s + 2

/-- Cleared degree-12 discriminant polynomial `N₁₂(s)` of `#15275`'s colour elliptic curve `E_q(s)`. -/
def wall6ColourDisc12 {R : Type*} [CommRing R] (s : R) : R :=
  16 * s ^ 12 + 24 * s ^ 11 - 61 * s ^ 10 - 70 * s ^ 9 + 135 * s ^ 8 +
    114 * s ^ 7 - 164 * s ^ 6 - 114 * s ^ 5 + 135 * s ^ 4 + 70 * s ^ 3 -
    61 * s ^ 2 - 24 * s + 16

/-- Exact sum-of-squares + `36` decomposition of `32 · P₄(s)`:
`32 P₄(s) = (8 s² + 2 s - 5)² + 3 (2 s - 1)² + 36`. -/
theorem wall6ColourP4_times_32_sum_of_squares {R : Type*} [CommRing R] (s : R) :
    32 * wall6ColourP4 s = (8 * s ^ 2 + 2 * s - 5) ^ 2 + 3 * (2 * s - 1) ^ 2 + 36 := by
  dsimp [wall6ColourP4]
  ring

private theorem wall6ColourDisc12_pos
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (s : R) :
    0 < wall6ColourDisc12 s := by
  have hsos :
      2 * wall6ColourDisc12 s =
        2 * (4 * s ^ 6 + 3 * s ^ 5 - 9 * s ^ 4 - 2 * s ^ 3 + 9 * s ^ 2 + 3 * s - 4) ^ 2 +
          s ^ 2 * (s ^ 2 - 1) ^ 2 * ((2 * s ^ 2 - 1) ^ 2 + 3) := by
    dsimp [wall6ColourDisc12]
    ring
  have h2N : 0 < 2 * wall6ColourDisc12 s := by
    rw [hsos]
    have hcore_nn :
        0 ≤ (4 * s ^ 6 + 3 * s ^ 5 - 9 * s ^ 4 - 2 * s ^ 3 + 9 * s ^ 2 + 3 * s - 4) ^ 2 :=
      sq_nonneg _
    have h2s_nn : 0 ≤ (2 * s ^ 2 - 1) ^ 2 := sq_nonneg _
    have hfac3_pos : 0 < (2 * s ^ 2 - 1) ^ 2 + 3 := by linarith
    by_cases hs0 : s = 0
    · subst hs0
      norm_num
    · by_cases hs2 : s ^ 2 - 1 = 0
      · have hs2_eq : s ^ 2 = 1 := by linear_combination hs2
        have h4 : s ^ 4 = 1 := by linear_combination (s ^ 2 + 1) * hs2
        have h6 : s ^ 6 = 1 := by linear_combination s ^ 2 * h4 + hs2
        have hcore_sq :
            (4 * s ^ 6 + 3 * s ^ 5 - 9 * s ^ 4 - 2 * s ^ 3 + 9 * s ^ 2 + 3 * s - 4) ^ 2 = 16 := by
          calc (4 * s ^ 6 + 3 * s ^ 5 - 9 * s ^ 4 - 2 * s ^ 3 + 9 * s ^ 2 + 3 * s - 4) ^ 2
              = (4 * s ^ 6 - 9 * s ^ 4 + 9 * s ^ 2 - 4 + s * (3 * s ^ 4 - 2 * s ^ 2 + 3)) ^ 2 := by ring
            _ = (4 * 1 - 9 * 1 + 9 * 1 - 4 + s * (3 * 1 - 2 * 1 + 3)) ^ 2 := by rw [hs2_eq, h4, h6]
            _ = 16 * s ^ 2 := by ring
            _ = 16 := by rw [hs2_eq]; ring
        rw [hcore_sq, hs2]
        norm_num
      · have hsq_pos : ∀ {x : R}, x ≠ 0 → 0 < x ^ 2 := by
          intro x hx
          rcases lt_or_gt_of_ne hx with hlt | hgt
          · have hp : 0 < (-x) * (-x) := mul_pos (neg_pos.mpr hlt) (neg_pos.mpr hlt)
            have heq : (-x) * (-x) = x ^ 2 := by ring
            rwa [heq] at hp
          · have hp : 0 < x * x := mul_pos hgt hgt
            have heq : x * x = x ^ 2 := by ring
            rwa [heq] at hp
        have hterm2_pos : 0 < s ^ 2 * (s ^ 2 - 1) ^ 2 * ((2 * s ^ 2 - 1) ^ 2 + 3) :=
          mul_pos (mul_pos (hsq_pos hs0) (hsq_pos hs2)) hfac3_pos
        linarith
  linarith

/-- **Obstruction 1A (`#15335`): Real Split-Tate (`j ≥ 1728 > 0`) and Colour Spectral Curve (`E_q`,
`j > 0`) Disjointness from Every Negative Rational `j = nJ / dJ < 0` (Klein `49a1`, Bring `50a`, conductor-320 and class-`50b` curves).**
Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, for every negative rational target
`(nJ, dJ)` with `nJ < 0 < dJ` (instantiating immediately to Klein `49a1` `(-3375, 1)`, Bring
`50a1` `(-25, 2)`, the conductor-320 curve `(-64, 25)` and the class-`50b` curve `(-121945, 32)`):
1. Every Weierstrass / real split-nome Tate curve `W` with `0 < W.disc` satisfies
   `1728 * W.disc ≤ W.c4 ^ 3` and `dJ * W.c4 ^ 3 ≠ nJ * W.disc`;
2. For every real split nome `0 < qT < 1` and truncation depth `M : ℕ`,
   `0 < tateDiscPartial qT M`, `1 ≤ tateE4Partial qT M`, and
   `dJ * (tateE4Partial qT M) ^ 3 ≠ nJ * tateDiscPartial qT M`;
3. Across **every** `s : R`, `#15275`'s colour elliptic curve `E_q(s)` satisfies `0 < wall6ColourP4 s`,
   `0 < wall6ColourDisc12 s`, and `dJ * (256 * (wall6ColourP4 s) ^ 3) ≠ nJ * wall6ColourDisc12 s`. -/
theorem split_tate_and_colour_curve_disjoint_from_negative_rational_j
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {nJ dJ : R} (hnJ : nJ < 0) (hdJ : 0 < dJ) :
    (∀ W : WeierstrassCurve R, 0 < W.disc →
      1728 * W.disc ≤ W.c4 ^ 3 ∧ dJ * W.c4 ^ 3 ≠ nJ * W.disc) ∧
    (∀ (qT : R), 0 < qT → qT < 1 → ∀ (M : Nat),
      0 < tateDiscPartial qT M ∧
      1 ≤ tateE4Partial qT M ∧
      dJ * (tateE4Partial qT M) ^ 3 ≠ nJ * tateDiscPartial qT M) ∧
    (∀ s : R,
      0 < wall6ColourP4 s ∧
      0 < wall6ColourDisc12 s ∧
      dJ * (256 * (wall6ColourP4 s) ^ 3) ≠ nJ * wall6ColourDisc12 s) := by
  have h1 : (0 : R) < 1 := zero_lt_one
  refine ⟨?_, ?_, ?_⟩
  · intro W hW
    have hsyz : W.c4 ^ 3 - W.c6 ^ 2 = 1728 * W.disc := W.c4_cubed_sub_c6_sq
    have hc6_nn : 0 ≤ W.c6 ^ 2 := sq_nonneg W.c6
    have hge : 1728 * W.disc ≤ W.c4 ^ 3 := by linarith
    have hc4_pos : 0 < W.c4 ^ 3 := lt_of_lt_of_le (mul_pos (by norm_num) hW) hge
    have hlhs_pos : 0 < dJ * W.c4 ^ 3 := mul_pos hdJ hc4_pos
    have hrhs_neg : nJ * W.disc < 0 := mul_neg_of_neg_of_pos hnJ hW
    exact ⟨hge, ne_of_gt (lt_trans hrhs_neg hlhs_pos)⟩
  · intro qT hqT_pos hqT_lt1 M
    have hpow_bounds : ∀ k : Nat, 0 < qT ^ (k + 1) ∧ qT ^ (k + 1) < 1 := by
      intro k
      induction k with
      | zero => simpa using ⟨hqT_pos, hqT_lt1⟩
      | succ r ih =>
        rw [pow_succ]
        refine ⟨mul_pos ih.1 hqT_pos, ?_⟩
        have hm : qT ^ (r + 1) * qT < 1 * 1 :=
          mul_lt_mul ih.2 (le_of_lt hqT_lt1) hqT_pos (le_of_lt h1)
        simpa only [mul_one] using hm
    have htate_disc_pos : ∀ k : Nat, 0 < tateDiscPartial qT k := by
      intro k
      induction k with
      | zero => simpa [tateDiscPartial] using hqT_pos
      | succ r ih =>
        simp only [tateDiscPartial]
        have hsub : 0 < 1 - qT ^ (r + 1) := sub_pos.mpr (hpow_bounds r).2
        exact mul_pos ih (pow_pos hsub 24)
    have htate_e4_ge1 : ∀ k : Nat, 1 ≤ tateE4Partial qT k := by
      intro k
      induction k with
      | zero => simp [tateE4Partial]
      | succ r ih =>
        simp only [tateE4Partial]
        have hnat_nn : (0 : R) ≤ ((r + 1 : Nat) : R) := Nat.cast_nonneg (r + 1)
        have hterm_nn : 0 ≤ 240 * ((r + 1 : Nat) : R) ^ 3 * qT ^ (r + 1) :=
          mul_nonneg (mul_nonneg (by norm_num) (pow_nonneg hnat_nn 3))
            (le_of_lt (hpow_bounds r).1)
        linarith
    have hdp := htate_disc_pos M
    have he4 := htate_e4_ge1 M
    have he4_pos : 0 < (tateE4Partial qT M) ^ 3 := pow_pos (lt_of_lt_of_le h1 he4) 3
    have hlhs_pos : 0 < dJ * (tateE4Partial qT M) ^ 3 := mul_pos hdJ he4_pos
    have hrhs_neg : nJ * tateDiscPartial qT M < 0 := mul_neg_of_neg_of_pos hnJ hdp
    exact ⟨hdp, he4, ne_of_gt (lt_trans hrhs_neg hlhs_pos)⟩
  · intro s
    have hp4_pos : 0 < wall6ColourP4 s := by
      have h32 := wall6ColourP4_times_32_sum_of_squares s
      have hsq1 : 0 ≤ (8 * s ^ 2 + 2 * s - 5) ^ 2 := sq_nonneg _
      have hsq2 : 0 ≤ (2 * s - 1) ^ 2 := sq_nonneg _
      linarith
    have hn12_pos : 0 < wall6ColourDisc12 s := wall6ColourDisc12_pos s
    have hlhs_pos : 0 < dJ * (256 * (wall6ColourP4 s) ^ 3) :=
      mul_pos hdJ (mul_pos (by norm_num) (pow_pos hp4_pos 3))
    have hrhs_neg : nJ * wall6ColourDisc12 s < 0 := mul_neg_of_neg_of_pos hnJ hn12_pos
    exact ⟨hp4_pos, hn12_pos, ne_of_gt (lt_trans hrhs_neg hlhs_pos)⟩

/-- **Non-vacuity witness over discrete `R = ℤ` (`qou-ub6z`).** Instantiating
`split_tate_and_colour_curve_disjoint_from_negative_rational_j` on `R = ℤ` at Klein `49a1`'s
negative target `(nJ, dJ) = (-3375, 1)` applies directly to `W = ⟨0, 0, 0, -1, 0⟩`
(`y² = x³ - x`, `disc = 64 > 0`, `c₄ = 48`) in Item 1 and to every `s : ℤ` in Item 3. -/
theorem split_tate_and_colour_curve_disjoint_int_nonvacuous :
    let W : WeierstrassCurve ℤ := ⟨0, 0, 0, -1, 0⟩
    0 < W.disc ∧
    (1728 * W.disc ≤ W.c4 ^ 3 ∧ (1 : ℤ) * W.c4 ^ 3 ≠ (-3375 : ℤ) * W.disc) ∧
    (∀ s : ℤ,
      0 < wall6ColourP4 s ∧
      0 < wall6ColourDisc12 s ∧
      (1 : ℤ) * (256 * (wall6ColourP4 s) ^ 3) ≠ (-3375 : ℤ) * wall6ColourDisc12 s) := by
  have h := split_tate_and_colour_curve_disjoint_from_negative_rational_j
    (R := ℤ) (nJ := -3375) (dJ := 1) (by decide) (by decide)
  have hW : (0 : ℤ) < (⟨0, 0, 0, -1, 0⟩ : WeierstrassCurve ℤ).disc := by
    dsimp [WeierstrassCurve.disc, WeierstrassCurve.b2, WeierstrassCurve.b4,
      WeierstrassCurve.b6, WeierstrassCurve.b8]
    decide
  exact ⟨hW, h.1 ⟨0, 0, 0, -1, 0⟩ hW, h.2.2⟩

/-- Quadratic aether extension polynomial `X² - δ X + 1` (`k_{q(x)} = k[X]/(X² - δ(x) X + 1)`,
`δ(x) = q(x) + q(x)⁻¹`). -/
def aetherQuadraticPoly {R : Type*} [CommRing R] (delta X : R) : R :=
  X ^ 2 - delta * X + 1

/-- **Obstruction 1B (`#15335`): Local Cosmic Patch-Variation Obstruction vs Locally Varying
Quadratic Aether Extension `k_{q(x)} = R[X]/(X² - δ(x) X + 1)`.**
Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`:
1. No fixed `q`-independent rational target `(nJ, dJ)` (`0 < dJ`) can pin the cleared first-order
   Laurent modular equation `dJ * (q² + 744 q + 196884) = nJ * q` across any three distinct cosmic
   patches `q₁ < q₂ < q₃` (nor the leading reciprocal `dJ * q = nJ` across any two patches `q₁ < q₂`);
2. By contrast, for **every** locally varying patch `1 < q` (`q * qi = 1`) with `δ = q + qi`,
   `aetherQuadraticPoly δ q = 0`, `aetherQuadraticPoly δ qi = 0`, and its hyperbolic discriminant
   `δ² - 4 = (q - qi)² > 0` increases strictly across ordered patches `1 < q₁ < q₂`. -/
theorem patch_variation_obstruction_and_aether_quadratic_extension
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q1 qi1 q2 qi2 q3 nJ dJ : R}
    (hq1 : 1 < q1) (hq12 : q1 < q2) (hq23 : q2 < q3)
    (hinv1 : q1 * qi1 = 1) (hinv2 : q2 * qi2 = 1) (hdJ : 0 < dJ) :
    ¬ (dJ * (q1 ^ 2 + 744 * q1 + 196884) = nJ * q1 ∧
       dJ * (q2 ^ 2 + 744 * q2 + 196884) = nJ * q2 ∧
       dJ * (q3 ^ 2 + 744 * q3 + 196884) = nJ * q3) ∧
    ¬ (dJ * q1 = nJ ∧ dJ * q2 = nJ) ∧
    aetherQuadraticPoly (q1 + qi1) q1 = 0 ∧
    aetherQuadraticPoly (q1 + qi1) qi1 = 0 ∧
    (q1 + qi1) ^ 2 - 4 = (q1 - qi1) ^ 2 ∧
    0 < (q1 + qi1) ^ 2 - 4 ∧
    (q1 + qi1) ^ 2 - 4 < (q2 + qi2) ^ 2 - 4 := by
  have h1 : (0 : R) < 1 := zero_lt_one
  have hq2_gt1 : 1 < q2 := lt_trans hq1 hq12
  have hq1_pos : 0 < q1 := lt_trans h1 hq1
  have hq2_pos : 0 < q2 := lt_trans h1 hq2_gt1
  have hqi1_pos : 0 < qi1 := by
    by_contra hnp
    have hle : qi1 ≤ 0 := le_of_not_gt hnp
    have hm : q1 * qi1 ≤ q1 * 0 := mul_le_mul_of_nonneg_left hle (le_of_lt hq1_pos)
    rw [hinv1, mul_zero] at hm
    exact not_lt_of_ge hm h1
  have hqi2_pos : 0 < qi2 := by
    by_contra hnp
    have hle : qi2 ≤ 0 := le_of_not_gt hnp
    have hm : q2 * qi2 ≤ q2 * 0 := mul_le_mul_of_nonneg_left hle (le_of_lt hq2_pos)
    rw [hinv2, mul_zero] at hm
    exact not_lt_of_ge hm h1
  have hqi1_lt1 : qi1 < 1 := by
    have hm : 1 * qi1 < q1 * qi1 := mul_lt_mul_of_pos_right hq1 hqi1_pos
    rwa [one_mul, hinv1] at hm
  have hqi2_lt_qi1 : qi2 < qi1 := by
    have hm1 : q1 * qi2 < q2 * qi2 := mul_lt_mul_of_pos_right hq12 hqi2_pos
    rw [hinv2] at hm1
    have hm2 : (q1 * qi2) * qi1 < 1 * qi1 := mul_lt_mul_of_pos_right hm1 hqi1_pos
    have hlhs : (q1 * qi2) * qi1 = qi2 := by
      calc (q1 * qi2) * qi1 = (q1 * qi1) * qi2 := by ring
        _ = 1 * qi2 := by rw [hinv1]
        _ = qi2 := one_mul qi2
    rwa [hlhs, one_mul] at hm2
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rintro ⟨hp1, hp2, hp3⟩
    have hd12 : (q2 - q1) * (dJ * (q1 + q2) + 744 * dJ - nJ) = 0 := by
      linear_combination hp2 - hp1
    have hd23 : (q3 - q2) * (dJ * (q2 + q3) + 744 * dJ - nJ) = 0 := by
      linear_combination hp3 - hp2
    have h12_zero : dJ * (q1 + q2) + 744 * dJ - nJ = 0 := by
      rcases mul_eq_zero.mp hd12 with hq | hlin
      · exfalso; exact ne_of_gt (sub_pos.mpr hq12) hq
      · exact hlin
    have h23_zero : dJ * (q2 + q3) + 744 * dJ - nJ = 0 := by
      rcases mul_eq_zero.mp hd23 with hq | hlin
      · exfalso; exact ne_of_gt (sub_pos.mpr hq23) hq
      · exact hlin
    have hd13 : dJ * (q3 - q1) = 0 := by linear_combination h23_zero - h12_zero
    have hd13_pos : 0 < dJ * (q3 - q1) :=
      mul_pos hdJ (sub_pos.mpr (lt_trans hq12 hq23))
    exact ne_of_gt hd13_pos hd13
  · rintro ⟨hl1, hl2⟩
    have hdiff : dJ * (q2 - q1) = 0 := by linear_combination hl2 - hl1
    exact ne_of_gt (mul_pos hdJ (sub_pos.mpr hq12)) hdiff
  · dsimp [aetherQuadraticPoly]
    linear_combination -hinv1
  · dsimp [aetherQuadraticPoly]
    linear_combination -hinv1
  · linear_combination 4 * hinv1
  · have hdisc : (q1 + qi1) ^ 2 - 4 = (q1 - qi1) ^ 2 := by linear_combination 4 * hinv1
    rw [hdisc]
    have hstep1 : 0 < q1 - qi1 := by linarith
    have hm : 0 < (q1 - qi1) * (q1 - qi1) := mul_pos hstep1 hstep1
    simpa only [sq] using hm
  · have hdisc1 : (q1 + qi1) ^ 2 - 4 = (q1 - qi1) ^ 2 := by linear_combination 4 * hinv1
    have hdisc2 : (q2 + qi2) ^ 2 - 4 = (q2 - qi2) ^ 2 := by linear_combination 4 * hinv2
    rw [hdisc1, hdisc2]
    have hstep1_pos : 0 < q1 - qi1 := by linarith
    have hstep_lt : q1 - qi1 < q2 - qi2 := by linarith
    have hdiff_fac :
        (q2 - qi2) ^ 2 - (q1 - qi1) ^ 2 =
          ((q2 - qi2) - (q1 - qi1)) * ((q2 - qi2) + (q1 - qi1)) := by ring
    have hpos : 0 < (q2 - qi2) ^ 2 - (q1 - qi1) ^ 2 := by
      rw [hdiff_fac]
      exact mul_pos (by linarith) (by linarith)
    linarith

/-- Explicit zero-instance class carrier isolating any global modular-curve `j`-invariant pin
equating `j(E_{q_T})` to a fixed rational `j(E_Σ)` (`0` instances supplied, `selected = "none"`). -/
class ModularCurveJInvariantPinPremise (R : Type*) [CommRing R] where
  pinnedPatchModulus : R
  satisfiesGlobalModularPin : pinnedPatchModulus = 1

/-! ## Section 2: Coordinate-Array-Free Rank-3 Companion `q`-Difference Operators & RSZ 3-Slope Splitting -/

/-- Explicit 3-component state vector `(v₀, v₁, v₂)` over `R` (`0 Matrix`, `0 Module`). -/
@[ext]
structure Wall6Vec3 (R : Type*) where
  v0 : R
  v1 : R
  v2 : R
  deriving DecidableEq, Repr

/-- Explicit 9-entry `3 × 3` endomorphism over `R` (`0 Matrix`, `0 Module`). -/
@[ext]
structure Wall6End3 (R : Type*) where
  e00 : R
  e01 : R
  e02 : R
  e10 : R
  e11 : R
  e12 : R
  e20 : R
  e21 : R
  e22 : R
  deriving DecidableEq, Repr

namespace Wall6End3

variable {R : Type*} [CommRing R]

def zero3 : Wall6End3 R := ⟨0, 0, 0, 0, 0, 0, 0, 0, 0⟩

def id3 : Wall6End3 R := ⟨1, 0, 0, 0, 1, 0, 0, 0, 1⟩

def scalar3 (c : R) : Wall6End3 R := ⟨c, 0, 0, 0, c, 0, 0, 0, c⟩

def diag3 (d0 d1 d2 : R) : Wall6End3 R := ⟨d0, 0, 0, 0, d1, 0, 0, 0, d2⟩

/-- Monic order-3 `q`-difference companion operator `C(a₂, a₁, a₀)` advancing `(ψ_n, ψ_{n+1}, ψ_{n+2})`
to `(ψ_{n+1}, ψ_{n+2}, -a₀ ψ_n - a₁ ψ_{n+1} - a₂ ψ_{n+2})`. -/
def companion3 (a2 a1 a0 : R) : Wall6End3 R :=
  ⟨0, 1, 0, 0, 0, 1, -a0, -a1, -a2⟩

/-- Upper-triangular unipotent Stokes operator `U(α, β, γ)` across 3 strictly ordered RSZ slopes. -/
def stokesUnip3 (alpha beta gamma : R) : Wall6End3 R :=
  ⟨1, alpha, gamma, 0, 1, beta, 0, 0, 1⟩

def add (A B : Wall6End3 R) : Wall6End3 R :=
  ⟨A.e00 + B.e00, A.e01 + B.e01, A.e02 + B.e02,
   A.e10 + B.e10, A.e11 + B.e11, A.e12 + B.e12,
   A.e20 + B.e20, A.e21 + B.e21, A.e22 + B.e22⟩

def sub (A B : Wall6End3 R) : Wall6End3 R :=
  ⟨A.e00 - B.e00, A.e01 - B.e01, A.e02 - B.e02,
   A.e10 - B.e10, A.e11 - B.e11, A.e12 - B.e12,
   A.e20 - B.e20, A.e21 - B.e21, A.e22 - B.e22⟩

def smul (r : R) (A : Wall6End3 R) : Wall6End3 R :=
  ⟨r * A.e00, r * A.e01, r * A.e02,
   r * A.e10, r * A.e11, r * A.e12,
   r * A.e20, r * A.e21, r * A.e22⟩

def mul (A B : Wall6End3 R) : Wall6End3 R :=
  ⟨A.e00 * B.e00 + A.e01 * B.e10 + A.e02 * B.e20,
   A.e00 * B.e01 + A.e01 * B.e11 + A.e02 * B.e21,
   A.e00 * B.e02 + A.e01 * B.e12 + A.e02 * B.e22,
   A.e10 * B.e00 + A.e11 * B.e10 + A.e12 * B.e20,
   A.e10 * B.e01 + A.e11 * B.e11 + A.e12 * B.e21,
   A.e10 * B.e02 + A.e11 * B.e12 + A.e12 * B.e22,
   A.e20 * B.e00 + A.e21 * B.e10 + A.e22 * B.e20,
   A.e20 * B.e01 + A.e21 * B.e11 + A.e22 * B.e21,
   A.e20 * B.e02 + A.e21 * B.e12 + A.e22 * B.e22⟩

def apply (A : Wall6End3 R) (v : Wall6Vec3 R) : Wall6Vec3 R :=
  ⟨A.e00 * v.v0 + A.e01 * v.v1 + A.e02 * v.v2,
   A.e10 * v.v0 + A.e11 * v.v1 + A.e12 * v.v2,
   A.e20 * v.v0 + A.e21 * v.v1 + A.e22 * v.v2⟩

def tr3 (A : Wall6End3 R) : R :=
  A.e00 + A.e11 + A.e22

def det3 (A : Wall6End3 R) : R :=
  A.e00 * (A.e11 * A.e22 - A.e12 * A.e21) -
    A.e01 * (A.e10 * A.e22 - A.e12 * A.e20) +
    A.e02 * (A.e10 * A.e21 - A.e11 * A.e20)

end Wall6End3

/-- **Exact Characteristic Polynomial, Cayley–Hamilton Identity, & 3-Term Recurrence Equivalence
for Rank-3 Companion `q`-Difference Operators (`#15335`).** -/
theorem companion3_char_poly_and_cayley_hamilton
    {R : Type*} [CommRing R] (a2 a1 a0 lam p0 p1 p2 p3 : R) :
    let C := Wall6End3.companion3 a2 a1 a0
    Wall6End3.det3 (Wall6End3.sub (Wall6End3.scalar3 lam) C) =
      lam ^ 3 + a2 * lam ^ 2 + a1 * lam + a0 ∧
    Wall6End3.tr3 C = -a2 ∧
    Wall6End3.det3 C = -a0 ∧
    Wall6End3.add
      (Wall6End3.add (Wall6End3.mul (Wall6End3.mul C C) C)
        (Wall6End3.smul a2 (Wall6End3.mul C C)))
      (Wall6End3.add (Wall6End3.smul a1 C) (Wall6End3.smul a0 Wall6End3.id3)) =
      Wall6End3.zero3 ∧
    (Wall6End3.apply C ⟨p0, p1, p2⟩ = ⟨p1, p2, p3⟩ ↔
      p3 + a2 * p2 + a1 * p1 + a0 * p0 = 0) := by
  dsimp only
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · dsimp [Wall6End3.companion3, Wall6End3.scalar3, Wall6End3.sub, Wall6End3.det3]
    ring
  · dsimp [Wall6End3.companion3, Wall6End3.tr3]
    ring
  · dsimp [Wall6End3.companion3, Wall6End3.det3]
    ring
  · ext <;> dsimp [Wall6End3.companion3, Wall6End3.id3, Wall6End3.zero3,
      Wall6End3.add, Wall6End3.smul, Wall6End3.mul] <;> ring
  · constructor
    · intro h
      have h2 : -(a0 * p0) + -(a1 * p1) + -(a2 * p2) = p3 := by
        have hv := congrArg Wall6Vec3.v2 h
        dsimp [Wall6End3.apply, Wall6End3.companion3] at hv
        linear_combination hv
      linear_combination -h2
    · intro h
      ext <;> dsimp [Wall6End3.apply, Wall6End3.companion3]
      · ring
      · ring
      · linear_combination -h

/-- Ramis–Sauloy–Zhang (RSZ) Newton-polygon valuation quadruple `(v₀, v₁, v₂, v₃) ∈ ℤ⁴` for an
order-3 `q`-difference operator `A₃ σ_q³ + A₂ σ_q² + A₁ σ_q + A₀`. -/
structure RszValuationQuad where
  v0 : Int
  v1 : Int
  v2 : Int
  v3 : Int
  deriving DecidableEq, Repr

def RszValuationQuad.slope1 (V : RszValuationQuad) : Int := V.v1 - V.v0
def RszValuationQuad.slope2 (V : RszValuationQuad) : Int := V.v2 - V.v1
def RszValuationQuad.slope3 (V : RszValuationQuad) : Int := V.v3 - V.v2

/-- Valuation profile of a scalar rank-3 operator `(σ_q - α)³` (`v(α) = vAlpha`). -/
def scalarRszValuations (vAlpha : Int) : RszValuationQuad :=
  ⟨3 * vAlpha, 2 * vAlpha, vAlpha, 0⟩

/-- Valuation profile `(0, -r, -r, 0)` of a palindromic unimodular rank-3 companion system of
Laurent radius `r ≥ 1`; `r = 2` (`H_3(R, q)` gluon cubic) and `r = 4` (figure-eight `4₁` square
`g²` cubic) are realised by `gluonCompanion3_laurent_valuations` and
`fig8Companion3_laurent_valuations`. -/
def palindromicCompanionValuations (r : Int) : RszValuationQuad :=
  ⟨0, -r, -r, 0⟩

/-- **Ramis–Sauloy–Zhang (RSZ) Newton-Polygon Slope Sum Rule & Scalar vs Rank-3 Companion
Splitting Theorem (`#15335`, resolving `#15307`'s rank-1 single-slope wall).**
1. **Universal Sum Rule:** `s₁ + s₂ + s₃ = v₃ - v₀` (vanishing identically when unimodular `v₀ = v₃ = 0`);
2. **Scalar Degeneracy:** `(σ_q - α)³` collapses to a single repeated slope `s₁ = s₂ = s₃ = -v(α)`
   (`s₂ - s₁ = 0 ∧ s₃ - s₂ = 0`);
3. **Non-Scalar Palindromic Rank-3 Companion Splitting (`1 ≤ r`):** `palindromicCompanionValuations r`
   splits into **three strictly ordered symmetric slopes `(-r, 0, +r)`** (`s₁ < s₂ < s₃`, `s₁ + s₂ + s₃ = 0`),
   instantiating to `(-1, 0, +1)` (`r = 1`), `(-2, 0, +2)` (`r = 2`, `H_3` gluon unit `g`), and
   `(-4, 0, +4)` (`r = 4`, figure-eight `4₁` braid square `g²`). -/
theorem rsz_newton_three_slope_sum_and_scalar_vs_companion_splitting
    (V : RszValuationQuad) (vAlpha r : Int) (hr : 1 ≤ r) :
    V.slope1 + V.slope2 + V.slope3 = V.v3 - V.v0 ∧
    (V.v0 = 0 → V.v3 = 0 → V.slope1 + V.slope2 + V.slope3 = 0) ∧
    ((scalarRszValuations vAlpha).slope1 = -vAlpha ∧
      (scalarRszValuations vAlpha).slope2 = -vAlpha ∧
      (scalarRszValuations vAlpha).slope3 = -vAlpha) ∧
    ((palindromicCompanionValuations r).slope1 = -r ∧
      (palindromicCompanionValuations r).slope2 = 0 ∧
      (palindromicCompanionValuations r).slope3 = r ∧
      (palindromicCompanionValuations r).slope1 < (palindromicCompanionValuations r).slope2 ∧
      (palindromicCompanionValuations r).slope2 < (palindromicCompanionValuations r).slope3 ∧
      (palindromicCompanionValuations r).slope1 +
        (palindromicCompanionValuations r).slope2 +
        (palindromicCompanionValuations r).slope3 = 0) ∧
    ((palindromicCompanionValuations 2).slope1 = -2 ∧
      (palindromicCompanionValuations 2).slope2 = 0 ∧
      (palindromicCompanionValuations 2).slope3 = 2 ∧
      (palindromicCompanionValuations 4).slope1 = -4 ∧
      (palindromicCompanionValuations 4).slope2 = 0 ∧
      (palindromicCompanionValuations 4).slope3 = 4) := by
  unfold RszValuationQuad.slope1 RszValuationQuad.slope2 RszValuationQuad.slope3
    scalarRszValuations palindromicCompanionValuations
  dsimp only
  refine ⟨by omega, ?_, ⟨by omega, by omega, by omega⟩,
    ⟨by omega, by omega, by omega, by omega, by omega, by omega⟩,
    ⟨by decide, by decide, by decide, by decide, by decide, by decide⟩⟩
  intro hv0 hv3
  omega

/-- `H_3(R, q)` gluon-unit rank-3 companion operator for `(X - 1)(X² - (1 - q² - q⁻²) X + 1)`. -/
def gluonCompanion3 {R : Type*} [CommRing R] (q qi : R) : Wall6End3 R :=
  let u := 1 - q ^ 2 - qi ^ 2
  Wall6End3.companion3 (-(u + 1)) (u + 1) (-1)

/-- Figure-eight `4₁` (`g²`) rank-3 companion operator for `(X - 1)(X² - ((1 - q² - q⁻²)² - 2) X + 1)`. -/
def fig8Companion3 {R : Type*} [CommRing R] (q qi : R) : Wall6End3 R :=
  let u := 1 - q ^ 2 - qi ^ 2
  let uf := u ^ 2 - 2
  Wall6End3.companion3 (-(uf + 1)) (uf + 1) (-1)

/-- **Unimodularity, Fixed Slope-`0` Vector, & Unipotent Stokes Commutant Dichotomy (`#15335`).**
Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `q · q⁻¹ = 1` and `1 < q`:
1. Both `gluonCompanion3 q qi` and `fig8Companion3 q qi` are unimodular (`det = 1`) and fix `(1, 1, 1)`;
2. Upper-triangular unipotent Stokes operators form a determinant-`1` group with explicit inverse
   `U(-α, -β, α β - γ)`;
3. Every `U(α, β, γ)` commutes trivially with every scalar 1-slope operator `c · I₃`, whereas
   against the 3-slope graded diagonal model `diag(q⁻^{(m+1)}, 1, q^{m+1})`,
   `U(α, β, γ) D = D U(α, β, γ) ↔ α = 0 ∧ β = 0 ∧ γ = 0`. -/
theorem gluon_and_fig8_companion3_unimodular_and_stokes_dichotomy
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hq : q * qi = 1) (hq_gt1 : 1 < q)
    (alpha beta gamma c : R) (m : Nat) :
    Wall6End3.det3 (gluonCompanion3 q qi) = 1 ∧
    Wall6End3.det3 (fig8Companion3 q qi) = 1 ∧
    Wall6End3.apply (gluonCompanion3 q qi) ⟨1, 1, 1⟩ = ⟨1, 1, 1⟩ ∧
    Wall6End3.apply (fig8Companion3 q qi) ⟨1, 1, 1⟩ = ⟨1, 1, 1⟩ ∧
    Wall6End3.det3 (Wall6End3.stokesUnip3 alpha beta gamma) = 1 ∧
    Wall6End3.mul (Wall6End3.stokesUnip3 alpha beta gamma)
      (Wall6End3.stokesUnip3 (-alpha) (-beta) (alpha * beta - gamma)) = Wall6End3.id3 ∧
    Wall6End3.mul (Wall6End3.stokesUnip3 alpha beta gamma) (Wall6End3.scalar3 c) =
      Wall6End3.mul (Wall6End3.scalar3 c) (Wall6End3.stokesUnip3 alpha beta gamma) ∧
    (Wall6End3.mul (Wall6End3.stokesUnip3 alpha beta gamma)
        (Wall6End3.diag3 (qi ^ (m + 1)) 1 (q ^ (m + 1))) =
      Wall6End3.mul (Wall6End3.diag3 (qi ^ (m + 1)) 1 (q ^ (m + 1)))
        (Wall6End3.stokesUnip3 alpha beta gamma) ↔
      (alpha = 0 ∧ beta = 0 ∧ gamma = 0)) := by
  have h1 : (0 : R) < 1 := zero_lt_one
  have hq_pos : 0 < q := lt_trans h1 hq_gt1
  have hpow_gt1 : ∀ k : Nat, 1 < q ^ (k + 1) := by
    intro k
    induction k with
    | zero => simpa using hq_gt1
    | succ r ih =>
      rw [pow_succ]
      have hm : 1 * 1 < q ^ (r + 1) * q :=
        mul_lt_mul ih (le_of_lt hq_gt1) h1 (le_of_lt (lt_trans h1 ih))
      simpa only [mul_one] using hm
  have hqm_gt1 : 1 < q ^ (m + 1) := hpow_gt1 m
  have hprod : q ^ (m + 1) * qi ^ (m + 1) = 1 := by
    calc q ^ (m + 1) * qi ^ (m + 1) = (q * qi) ^ (m + 1) := by ring
      _ = 1 ^ (m + 1) := by rw [hq]
      _ = 1 := one_pow (m + 1)
  have hqim_lt1 : qi ^ (m + 1) < 1 := by
    by_contra hge
    have hle : 1 ≤ qi ^ (m + 1) := not_lt.mp hge
    have hm : q ^ (m + 1) * 1 ≤ q ^ (m + 1) * qi ^ (m + 1) :=
      mul_le_mul_of_nonneg_left hle (le_of_lt (lt_trans h1 hqm_gt1))
    rw [mul_one, hprod] at hm
    exact not_lt_of_ge hm hqm_gt1
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · dsimp [gluonCompanion3, Wall6End3.companion3, Wall6End3.det3]; ring
  · dsimp [fig8Companion3, Wall6End3.companion3, Wall6End3.det3]; ring
  · ext <;> dsimp [gluonCompanion3, Wall6End3.companion3, Wall6End3.apply] <;> ring
  · ext <;> dsimp [fig8Companion3, Wall6End3.companion3, Wall6End3.apply] <;> ring
  · dsimp [Wall6End3.stokesUnip3, Wall6End3.det3]; ring
  · ext <;> dsimp [Wall6End3.stokesUnip3, Wall6End3.mul, Wall6End3.id3] <;> ring
  · ext <;> dsimp [Wall6End3.stokesUnip3, Wall6End3.scalar3, Wall6End3.mul] <;> ring
  · constructor
    · intro hcomm
      have h01 : (1 - qi ^ (m + 1)) * alpha = 0 := by
        have he := congrArg Wall6End3.e01 hcomm
        dsimp [Wall6End3.stokesUnip3, Wall6End3.diag3, Wall6End3.mul] at he
        linear_combination he
      have h12 : (q ^ (m + 1) - 1) * beta = 0 := by
        have he := congrArg Wall6End3.e12 hcomm
        dsimp [Wall6End3.stokesUnip3, Wall6End3.diag3, Wall6End3.mul] at he
        linear_combination he
      have h02 : (q ^ (m + 1) - qi ^ (m + 1)) * gamma = 0 := by
        have he := congrArg Wall6End3.e02 hcomm
        dsimp [Wall6End3.stokesUnip3, Wall6End3.diag3, Wall6End3.mul] at he
        linear_combination he
      have ha : alpha = 0 := by
        rcases mul_eq_zero.mp h01 with hd | hz
        · exfalso; exact ne_of_gt (sub_pos.mpr hqim_lt1) hd
        · exact hz
      have hb : beta = 0 := by
        rcases mul_eq_zero.mp h12 with hd | hz
        · exfalso; exact ne_of_gt (sub_pos.mpr hqm_gt1) hd
        · exact hz
      have hg : gamma = 0 := by
        rcases mul_eq_zero.mp h02 with hd | hz
        · exfalso; exact ne_of_gt (sub_pos.mpr (lt_trans hqim_lt1 hqm_gt1)) hd
        · exact hz
      exact ⟨ha, hb, hg⟩
    · rintro ⟨rfl, rfl, rfl⟩
      ext <;> dsimp [Wall6End3.stokesUnip3, Wall6End3.diag3, Wall6End3.mul] <;> ring

/-! ### Laurent coefficient valuations of the `r = 1, 2, 4` palindromic companions

The coefficients of the three concrete rank-3 companions are Laurent polynomials in `q`. We record
each as an explicit finite list of integer terms `c · q^e`, evaluate it into any `[CommRing R]` at a
unit `q` with inverse `qi` (`q · qi = 1`), and read off its `q`-adic valuation (lowest exponent with
nonzero coefficient) by exact integer arithmetic (`0` `Field`, `0` fractions, `0` `q^{1/2}`). -/

/-- One integer Laurent term `c · q^e`. -/
structure LaurentTerm where
  exp : Int
  coeff : Int
  deriving DecidableEq, Repr

/-- Integer power `q^e` of a unit `q` with inverse `qi` (`q^{-k} := qi^k`). -/
def qpow {R : Type*} [CommRing R] (q qi : R) : Int → R
  | Int.ofNat k => q ^ k
  | Int.negSucc k => qi ^ (k + 1)

namespace LaurentTerms

/-- Evaluation `∑ c · q^e` of a finite list of Laurent terms in `R`. -/
def eval {R : Type*} [CommRing R] (q qi : R) : List LaurentTerm → R
  | [] => 0
  | t :: L => (t.coeff : R) * qpow q qi t.exp + eval q qi L

/-- Collected integer coefficient of `q^n`. -/
def coeffAt : List LaurentTerm → Int → Int
  | [], _ => 0
  | t :: L, n => (if t.exp = n then t.coeff else 0) + coeffAt L n

/-- `q`-adic valuation: `q^v` has nonzero collected coefficient and every lower power vanishes. -/
def HasValuation (L : List LaurentTerm) (v : Int) : Prop :=
  coeffAt L v ≠ 0 ∧ ∀ n : Int, n < v → coeffAt L n = 0

theorem coeffAt_eq_zero_of_lt (L : List LaurentTerm) (v n : Int)
    (hL : ∀ t ∈ L, v ≤ t.exp) (hn : n < v) : coeffAt L n = 0 := by
  induction L with
  | nil => rfl
  | cons t L ih =>
    have ht : v ≤ t.exp := hL t (List.mem_cons_self ..)
    have hne : t.exp ≠ n := by omega
    simp only [coeffAt, if_neg hne, zero_add]
    exact ih (fun s hs => hL s (List.mem_cons_of_mem _ hs))

/-- A lower exponent bound attained with nonzero coefficient is the valuation. -/
theorem hasValuation_of_bound (L : List LaurentTerm) (v : Int)
    (hL : ∀ t ∈ L, v ≤ t.exp) (hv : coeffAt L v ≠ 0) : HasValuation L v :=
  ⟨hv, fun n hn => coeffAt_eq_zero_of_lt L v n hL hn⟩

/-- The valuation is unique. -/
theorem HasValuation.unique {L : List LaurentTerm} {v w : Int}
    (hv : HasValuation L v) (hw : HasValuation L w) : v = w := by
  rcases lt_trichotomy v w with h | h | h
  · exact absurd (hw.2 v h) hv.1
  · exact h
  · exact absurd (hv.2 w h) hw.1

end LaurentTerms

/-- Laurent coefficient lists `(A₀, A₁, A₂, A₃)` of an order-3 operator
`A₃ σ_q³ + A₂ σ_q² + A₁ σ_q + A₀`. -/
structure CompanionLaurentProfile where
  A0 : List LaurentTerm
  A1 : List LaurentTerm
  A2 : List LaurentTerm
  A3 : List LaurentTerm
  deriving DecidableEq, Repr

/-- The profile's coefficient valuations are the quadruple `V`. -/
def CompanionLaurentProfile.HasValuationQuad (P : CompanionLaurentProfile)
    (V : RszValuationQuad) : Prop :=
  LaurentTerms.HasValuation P.A0 V.v0 ∧ LaurentTerms.HasValuation P.A1 V.v1 ∧
    LaurentTerms.HasValuation P.A2 V.v2 ∧ LaurentTerms.HasValuation P.A3 V.v3

/-- Coefficient valuations determine the quadruple uniquely. -/
theorem CompanionLaurentProfile.HasValuationQuad.unique {P : CompanionLaurentProfile}
    {V W : RszValuationQuad} (hV : P.HasValuationQuad V) (hW : P.HasValuationQuad W) : V = W := by
  obtain ⟨h0, h1, h2, h3⟩ := hV
  obtain ⟨g0, g1, g2, g3⟩ := hW
  cases V; cases W
  simp only [RszValuationQuad.mk.injEq]
  exact ⟨h0.unique g0, h1.unique g1, h2.unique g2, h3.unique g3⟩

/-- `r = 1` colour-shift-graded coloured-Jones companion: the unknot coloured Jones function
`J_k = [k + 1]` obeys `J_{k+2} - (q + q⁻¹) J_{k+1} + J_k = 0` (`#rem:colour-tower-ladder`,
Garoufalidis–Lê `q`-holonomy); adjoining the constant solution gives the palindromic unimodular cubic
`(X - 1)(X² - (q + q⁻¹) X + 1)`. -/
def jonesCompanion3 {R : Type*} [CommRing R] (q qi : R) : Wall6End3 R :=
  Wall6End3.companion3 (-(q + qi + 1)) (q + qi + 1) (-1)

/-- Coefficients `(-1, q + 1 + q⁻¹, -(q + 1 + q⁻¹), 1)` of `jonesCompanion3`. -/
def jonesProfile : CompanionLaurentProfile :=
  ⟨[⟨0, -1⟩], [⟨1, 1⟩, ⟨0, 1⟩, ⟨-1, 1⟩], [⟨1, -1⟩, ⟨0, -1⟩, ⟨-1, -1⟩], [⟨0, 1⟩]⟩

/-- Coefficients `(-1, 2 - q² - q⁻², q² - 2 + q⁻², 1)` of `gluonCompanion3`. -/
def gluonProfile : CompanionLaurentProfile :=
  ⟨[⟨0, -1⟩], [⟨2, -1⟩, ⟨0, 2⟩, ⟨-2, -1⟩], [⟨2, 1⟩, ⟨0, -2⟩, ⟨-2, 1⟩], [⟨0, 1⟩]⟩

/-- Coefficients `(-1, u² - 1, 1 - u², 1)` (`u = 1 - q² - q⁻²`,
`u² - 1 = q⁴ - 2q² + 2 - 2q⁻² + q⁻⁴`) of `fig8Companion3`. -/
def fig8Profile : CompanionLaurentProfile :=
  ⟨[⟨0, -1⟩], [⟨4, 1⟩, ⟨2, -2⟩, ⟨0, 2⟩, ⟨-2, -2⟩, ⟨-4, 1⟩],
    [⟨4, -1⟩, ⟨2, 2⟩, ⟨0, -2⟩, ⟨-2, 2⟩, ⟨-4, -1⟩], [⟨0, 1⟩]⟩

/-- **Realisation of the palindromic `(0, -r, -r, 0)` profile at `r = 1, 2, 4` (`#15335`).**
Over every `[CommRing R]` with a unit `q` (`q · qi = 1`), each of the three concrete companions
`jonesCompanion3` (`r = 1`), `gluonCompanion3` (`r = 2`) and `fig8Companion3` (`r = 4`):
1. is the companion of the evaluated monic Laurent coefficient lists of its profile;
2. has characteristic polynomial `(λ - 1)(λ² - d λ + 1)` with `d = q + q⁻¹`, `1 - q² - q⁻²`,
   `(1 - q² - q⁻²)² - 2` respectively;
3. has coefficient `q`-adic valuations exactly `palindromicCompanionValuations r`, hence the three
   RSZ slopes `(-r, 0, +r)`. -/
theorem palindromic_companion_slope_realizations_r1_r2_r4
    {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) (lam : R) :
    (jonesCompanion3 q qi = Wall6End3.companion3 (LaurentTerms.eval q qi jonesProfile.A2)
        (LaurentTerms.eval q qi jonesProfile.A1) (LaurentTerms.eval q qi jonesProfile.A0) ∧
      LaurentTerms.eval q qi jonesProfile.A3 = 1 ∧
      Wall6End3.det3 (Wall6End3.sub (Wall6End3.scalar3 lam) (jonesCompanion3 q qi)) =
        (lam - 1) * (lam ^ 2 - (q + qi) * lam + 1) ∧
      jonesProfile.HasValuationQuad (palindromicCompanionValuations 1) ∧
      ((palindromicCompanionValuations 1).slope1 = -1 ∧
        (palindromicCompanionValuations 1).slope2 = 0 ∧
        (palindromicCompanionValuations 1).slope3 = 1)) ∧
    (gluonCompanion3 q qi = Wall6End3.companion3 (LaurentTerms.eval q qi gluonProfile.A2)
        (LaurentTerms.eval q qi gluonProfile.A1) (LaurentTerms.eval q qi gluonProfile.A0) ∧
      LaurentTerms.eval q qi gluonProfile.A3 = 1 ∧
      Wall6End3.det3 (Wall6End3.sub (Wall6End3.scalar3 lam) (gluonCompanion3 q qi)) =
        (lam - 1) * (lam ^ 2 - (1 - q ^ 2 - qi ^ 2) * lam + 1) ∧
      gluonProfile.HasValuationQuad (palindromicCompanionValuations 2) ∧
      ((palindromicCompanionValuations 2).slope1 = -2 ∧
        (palindromicCompanionValuations 2).slope2 = 0 ∧
        (palindromicCompanionValuations 2).slope3 = 2)) ∧
    (fig8Companion3 q qi = Wall6End3.companion3 (LaurentTerms.eval q qi fig8Profile.A2)
        (LaurentTerms.eval q qi fig8Profile.A1) (LaurentTerms.eval q qi fig8Profile.A0) ∧
      LaurentTerms.eval q qi fig8Profile.A3 = 1 ∧
      Wall6End3.det3 (Wall6End3.sub (Wall6End3.scalar3 lam) (fig8Companion3 q qi)) =
        (lam - 1) * (lam ^ 2 - ((1 - q ^ 2 - qi ^ 2) ^ 2 - 2) * lam + 1) ∧
      fig8Profile.HasValuationQuad (palindromicCompanionValuations 4) ∧
      ((palindromicCompanionValuations 4).slope1 = -4 ∧
        (palindromicCompanionValuations 4).slope2 = 0 ∧
        (palindromicCompanionValuations 4).slope3 = 4)) := by
  have e1 : qpow q qi (-1) = qi ^ 1 := rfl
  have e2 : qpow q qi (-2) = qi ^ 2 := rfl
  have e4 : qpow q qi (-4) = qi ^ 4 := rfl
  have hval : ∀ (L : List LaurentTerm) (v : Int), (∀ t ∈ L, v ≤ t.exp) →
      LaurentTerms.coeffAt L v ≠ 0 → LaurentTerms.HasValuation L v :=
    LaurentTerms.hasValuation_of_bound
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_, ?_, ?_⟩⟩
  -- r = 1
  · simp only [jonesCompanion3, jonesProfile, LaurentTerms.eval, e1]
    simp only [qpow]
    congr 1 <;> push_cast <;> ring
  · simp only [jonesProfile, LaurentTerms.eval, qpow]; push_cast; ring
  · dsimp [jonesCompanion3, Wall6End3.companion3, Wall6End3.scalar3, Wall6End3.sub,
      Wall6End3.det3]
    ring
  · exact ⟨hval _ _ (by decide) (by decide), hval _ _ (by decide) (by decide),
      hval _ _ (by decide) (by decide), hval _ _ (by decide) (by decide)⟩
  · exact ⟨by decide, by decide, by decide⟩
  -- r = 2
  · simp only [gluonCompanion3, gluonProfile, LaurentTerms.eval, e2]
    simp only [qpow]
    congr 1 <;> push_cast <;> ring
  · simp only [gluonProfile, LaurentTerms.eval, qpow]; push_cast; ring
  · dsimp [gluonCompanion3, Wall6End3.companion3, Wall6End3.scalar3, Wall6End3.sub,
      Wall6End3.det3]
    ring
  · exact ⟨hval _ _ (by decide) (by decide), hval _ _ (by decide) (by decide),
      hval _ _ (by decide) (by decide), hval _ _ (by decide) (by decide)⟩
  · exact ⟨by decide, by decide, by decide⟩
  -- r = 4
  · simp only [fig8Companion3, fig8Profile, LaurentTerms.eval, e2, e4]
    simp only [qpow]
    congr 1
    · push_cast; linear_combination (-2 * (q * qi + 1)) * hq
    · push_cast; linear_combination (2 * (q * qi + 1)) * hq
    · push_cast; ring
  · simp only [fig8Profile, LaurentTerms.eval, qpow]; push_cast; ring
  · dsimp [fig8Companion3, Wall6End3.companion3, Wall6End3.scalar3, Wall6End3.sub,
      Wall6End3.det3]
    ring
  · exact ⟨hval _ _ (by decide) (by decide), hval _ _ (by decide) (by decide),
      hval _ _ (by decide) (by decide), hval _ _ (by decide) (by decide)⟩
  · exact ⟨by decide, by decide, by decide⟩
/-! ## Section 3: Laurent `q`-order valuations of the gluon and figure-eight companion coefficients

The RSZ valuation quadruple of `A₃ σ_q³ + A₂ σ_q² + A₁ σ_q + A₀` records the lowest `q`-order of
each coefficient `A_k` as an element of the Laurent ring `R[T;T⁻¹]` (`q = T 1`, `q⁻¹ = T (-1)`).
A Laurent polynomial `a` has lowest `q`-order `n` when `T (-n) * a` is an honest polynomial in
`q` with non-zero constant term; this order is unique (`hasLowestQOrder_unique`). The theorems
below compute it for the coefficients of `gluonCompanion3` and `fig8Companion3`, read off the
companion's last row `(-A₀, -A₁, -A₂)` with `A₃ = 1`, and identify the resulting quadruples with
`palindromicCompanionValuations 2` and `palindromicCompanionValuations 4`. -/

open LaurentPolynomial in
/-- `a ∈ R[T;T⁻¹]` has lowest `q`-order `n`: `q^{-n} a` is a polynomial in `q` whose constant
term is non-zero. -/
def HasLowestQOrder {R : Type*} [CommRing R] (a : R[T;T⁻¹]) (n : ℤ) : Prop :=
  ∃ P : Polynomial R, P.coeff 0 ≠ 0 ∧ T (-n) * a = Polynomial.toLaurent P

open LaurentPolynomial in
/-- The lowest `q`-order of a Laurent polynomial is unique. -/
theorem hasLowestQOrder_unique {R : Type*} [CommRing R] {a : R[T;T⁻¹]} {n m : ℤ}
    (hn : HasLowestQOrder a n) (hm : HasLowestQOrder a m) : n = m := by
  have key : ∀ {n m : ℤ}, HasLowestQOrder a n → HasLowestQOrder a m → n < m → False := by
    intro n m ⟨P, hP0, hP⟩ ⟨Q, hQ0, hQ⟩ hlt
    obtain ⟨k, hk⟩ : ∃ k : ℕ, m - n = (k + 1 : ℕ) := ⟨(m - n - 1).toNat, by omega⟩
    have hT : (T ((k + 1 : ℕ) : ℤ) : R[T;T⁻¹]) * T (-m) = T (-n) := by
      rw [← T_add, show ((k + 1 : ℕ) : ℤ) + -m = -n by omega]
    have hrel : Polynomial.toLaurent (Polynomial.X ^ (k + 1) * Q) = Polynomial.toLaurent P := by
      rw [map_mul, Polynomial.toLaurent_X_pow, ← hP, ← hQ, ← mul_assoc, hT]
    have hPX : P = Polynomial.X ^ (k + 1) * Q := (Polynomial.toLaurent_injective hrel).symm
    apply hP0
    rw [hPX, Polynomial.coeff_X_pow_mul', if_neg (by omega)]
  rcases lt_trichotomy n m with h | h | h
  · exact (key hn hm h).elim
  · exact h
  · exact (key hm hn h).elim

open LaurentPolynomial in
private theorem laurent_q_mul_qinv {R : Type*} [CommRing R] :
    (T 1 : R[T;T⁻¹]) * T (-1) = 1 := by
  rw [← T_add]; simp

open LaurentPolynomial in
private theorem laurent_T_eq_pow (n : ℕ) {R : Type*} [CommRing R] :
    (T (n : ℤ) : R[T;T⁻¹]) = T 1 ^ n := by
  rw [T_pow, mul_one]

open LaurentPolynomial in
/-- **Gluon-unit companion valuations `(0, -2, -2, 0)`.** Over any nontrivial `[CommRing R]`, the
coefficients `A₀ = -1`, `A₁ = 2 - q² - q⁻²`, `A₂ = -(2 - q² - q⁻²)`, `A₃ = 1` of
`gluonCompanion3 q q⁻¹` in `R[T;T⁻¹]` have lowest `q`-orders `(0, -2, -2, 0)`, which is
`palindromicCompanionValuations 2`; hence its RSZ slopes are `(-2, 0, +2)`. -/
theorem gluonCompanion3_laurent_valuations {R : Type*} [CommRing R] [Nontrivial R] :
    let C := gluonCompanion3 (T 1 : R[T;T⁻¹]) (T (-1))
    HasLowestQOrder (-C.e20) (palindromicCompanionValuations 2).v0 ∧
    HasLowestQOrder (-C.e21) (palindromicCompanionValuations 2).v1 ∧
    HasLowestQOrder (-C.e22) (palindromicCompanionValuations 2).v2 ∧
    HasLowestQOrder (1 : R[T;T⁻¹]) (palindromicCompanionValuations 2).v3 := by
  have h := (laurent_q_mul_qinv : (T 1 : R[T;T⁻¹]) * T (-1) = 1)
  dsimp only [gluonCompanion3, Wall6End3.companion3, palindromicCompanionValuations]
  refine ⟨⟨-1, by simp, ?_⟩, ⟨2 * Polynomial.X ^ 2 - Polynomial.X ^ 4 - 1, ?_, ?_⟩,
    ⟨Polynomial.X ^ 4 - 2 * Polynomial.X ^ 2 + 1, ?_, ?_⟩, ⟨1, by simp, ?_⟩⟩
  · simp
  · simp [Polynomial.coeff_X_pow, Polynomial.coeff_one]
  · rw [neg_neg, show (2 : ℤ) = ((2 : ℕ) : ℤ) from rfl, laurent_T_eq_pow 2]
    simp only [map_sub, map_mul, map_pow, map_one, map_ofNat,
      Polynomial.toLaurent_X]
    linear_combination (-(T 1 * T (-1)) - 1 : R[T;T⁻¹]) * h
  · simp [Polynomial.coeff_X_pow, Polynomial.coeff_one]
  · rw [neg_neg, show (2 : ℤ) = ((2 : ℕ) : ℤ) from rfl, laurent_T_eq_pow 2]
    simp only [map_add, map_sub, map_mul, map_pow, map_one, map_ofNat,
      Polynomial.toLaurent_X]
    linear_combination (T 1 * T (-1) + 1 : R[T;T⁻¹]) * h
  · simp

open LaurentPolynomial in
/-- **Figure-eight `g²` companion valuations `(0, -4, -4, 0)`.** Over any nontrivial
`[CommRing R]`, with `u = 1 - q² - q⁻²`, the coefficients `A₀ = -1`, `A₁ = u² - 1`,
`A₂ = -(u² - 1)`, `A₃ = 1` of `fig8Companion3 q q⁻¹` in `R[T;T⁻¹]` have lowest `q`-orders
`(0, -4, -4, 0)`, which is `palindromicCompanionValuations 4`; here
`q⁴ (u² - 1) = q⁸ - 2q⁶ + 2q⁴ - 2q² + 1`. -/
theorem fig8Companion3_laurent_valuations {R : Type*} [CommRing R] [Nontrivial R] :
    let C := fig8Companion3 (T 1 : R[T;T⁻¹]) (T (-1))
    HasLowestQOrder (-C.e20) (palindromicCompanionValuations 4).v0 ∧
    HasLowestQOrder (-C.e21) (palindromicCompanionValuations 4).v1 ∧
    HasLowestQOrder (-C.e22) (palindromicCompanionValuations 4).v2 ∧
    HasLowestQOrder (1 : R[T;T⁻¹]) (palindromicCompanionValuations 4).v3 := by
  have h := (laurent_q_mul_qinv : (T 1 : R[T;T⁻¹]) * T (-1) = 1)
  dsimp only [fig8Companion3, Wall6End3.companion3, palindromicCompanionValuations]
  refine ⟨⟨-1, by simp, ?_⟩,
    ⟨Polynomial.X ^ 8 - 2 * Polynomial.X ^ 6 + 2 * Polynomial.X ^ 4 - 2 * Polynomial.X ^ 2 + 1,
      ?_, ?_⟩,
    ⟨2 * Polynomial.X ^ 6 - Polynomial.X ^ 8 - 2 * Polynomial.X ^ 4 + 2 * Polynomial.X ^ 2 - 1,
      ?_, ?_⟩, ⟨1, by simp, ?_⟩⟩
  · simp
  · simp [Polynomial.coeff_X_pow, Polynomial.coeff_one]
  · rw [neg_neg, show (4 : ℤ) = ((4 : ℕ) : ℤ) from rfl, laurent_T_eq_pow 4]
    simp only [map_add, map_sub, map_mul, map_pow, map_one, map_ofNat,
      Polynomial.toLaurent_X]
    linear_combination ((T 1 * T (-1) + 1) * (2 * T 1 ^ 4 + T 1 ^ 2 * T (-1) ^ 2 - 2 * T 1 ^ 2 + 1)
      : R[T;T⁻¹]) * h
  · simp [Polynomial.coeff_X_pow, Polynomial.coeff_one]
  · rw [neg_neg, show (4 : ℤ) = ((4 : ℕ) : ℤ) from rfl, laurent_T_eq_pow 4]
    simp only [map_add, map_sub, map_mul, map_pow, map_one, map_ofNat,
      Polynomial.toLaurent_X]
    linear_combination (-((T 1 * T (-1) + 1) *
      (2 * T 1 ^ 4 + T 1 ^ 2 * T (-1) ^ 2 - 2 * T 1 ^ 2 + 1)) : R[T;T⁻¹]) * h
  · simp

/-- **Factorisation of the aether quadratic in `R[X]`.** For `q * qi = 1` in a commutative ring,
`(X - q)(X - qi) = X² - (q + qi) X + 1` as polynomials, i.e. `k_q = R[X]/(X² - δ X + 1)` with
`δ = q + qi` has the two roots `q`, `qi`. -/
theorem aether_quadratic_factorisation {R : Type*} [CommRing R] {q qi : R} (h : q * qi = 1) :
    (Polynomial.X - Polynomial.C q) * (Polynomial.X - Polynomial.C qi) =
      Polynomial.X ^ 2 - Polynomial.C (q + qi) * Polynomial.X + 1 := by
  have hC : Polynomial.C q * Polynomial.C qi = (1 : Polynomial R) := by
    rw [← Polynomial.C_mul, h, Polynomial.C_1]
  rw [Polynomial.C_add]
  linear_combination hC

/-- Explicit zero-instance class carrier isolating any physical identification of the 3 RSZ
companion slopes `(-r, 0, +r)` or unipotent Stokes multipliers with Standard Model generation
observables (`0` instances supplied, `selected = "none"`). -/
class RankThreeQDiffStokesSlopePremise (R : Type*) [CommRing R] where
  canonicalStokesBasepointObservable : R
  derivedWithoutFreeParameters : canonicalStokesBasepointObservable = 0

/-- **Statement bundle for `thm:klein-bring-rational-j-disjointness-and-rank3-qdiff-slopes`.**
1. Universal syzygy `c₄³ - c₆² = 1728 Δ` and the exact `(c₄, Δ)` with cleared negative `j` of the
   Klein `49a1` and Bring `50a1` quotients, the conductor-320 curve and the class-`50b` curve over every `[CommRing R]`;
2. over every strict linearly ordered commutative ring: `c₄³ ≥ 1728 Δ > 0` and disjointness for
   `Δ > 0` Weierstrass models and truncated split-nome Tate products; the sum-of-squares identity
   `32 P₄(s) = (8s² + 2s - 5)² + 3(2s - 1)² + 36`, `P₄ > 0`, `N₁₂ > 0` and colour-curve disjointness;
   the three-patch obstruction; the factorisation `X² - δX + 1 = (X - q)(X - q⁻¹)` and
   `δ² - 4 = (q - q⁻¹)² > 0` for `q > 1`;
3. companion characteristic polynomial and Cayley–Hamilton; the RSZ slope sum, scalar degeneracy and
   `(0, -r, -r, 0) ↦ (-r, 0, +r)` splitting for `r ≥ 1`; its realisation at `r = 1, 2, 4` by the
   coloured-Jones, gluon and figure-eight companions; and the unipotent Stokes commutant dichotomy. -/
theorem klein_bring_rational_j_disjointness_and_rank3_qdiff_slopes_statement :
    -- Item 1
    (∀ (R : Type) [CommRing R] (W : WeierstrassCurve R),
      W.c4 ^ 3 - W.c6 ^ 2 = 1728 * W.disc) ∧
    (∀ (R : Type) [CommRing R],
      (kleinQuartic49a1 : WeierstrassCurve R).c4 = 105 ∧
      (kleinQuartic49a1 : WeierstrassCurve R).disc = -343 ∧
      1 * (kleinQuartic49a1 : WeierstrassCurve R).c4 ^ 3 =
        (-3375) * (kleinQuartic49a1 : WeierstrassCurve R).disc ∧
      (bringQuotient50a1 : WeierstrassCurve R).c4 = 25 ∧
      (bringQuotient50a1 : WeierstrassCurve R).disc = -1250 ∧
      2 * (bringQuotient50a1 : WeierstrassCurve R).c4 ^ 3 =
        (-25) * (bringQuotient50a1 : WeierstrassCurve R).disc ∧
      (bringRieraRodriguez50b : WeierstrassCurve R).c4 = 16 ∧
      (bringRieraRodriguez50b : WeierstrassCurve R).disc = -1600 ∧
      25 * (bringRieraRodriguez50b : WeierstrassCurve R).c4 ^ 3 =
        (-64) * (bringRieraRodriguez50b : WeierstrassCurve R).disc ∧
      (bringQuotient50a3 : WeierstrassCurve R).c4 = 145 ∧
      (bringQuotient50a3 : WeierstrassCurve R).disc = -800 ∧
      32 * (bringQuotient50a3 : WeierstrassCurve R).c4 ^ 3 =
        (-121945) * (bringQuotient50a3 : WeierstrassCurve R).disc) ∧
    -- Item 2
    (∀ (R : Type) [CommRing R] (s : R),
      32 * wall6ColourP4 s = (8 * s ^ 2 + 2 * s - 5) ^ 2 + 3 * (2 * s - 1) ^ 2 + 36) ∧
    (∀ (R : Type) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
      (nJ dJ qT : R), nJ < 0 → 0 < dJ → 0 < qT → qT < 1 → ∀ (M : Nat) (s : R),
      (∀ W : WeierstrassCurve R, 0 < W.disc →
        1728 * W.disc ≤ W.c4 ^ 3 ∧ dJ * W.c4 ^ 3 ≠ nJ * W.disc) ∧
      (0 < tateDiscPartial qT M ∧ 1 ≤ tateE4Partial qT M ∧
        dJ * (tateE4Partial qT M) ^ 3 ≠ nJ * tateDiscPartial qT M) ∧
      (0 < wall6ColourP4 s ∧ 0 < wall6ColourDisc12 s ∧
        dJ * (256 * (wall6ColourP4 s) ^ 3) ≠ nJ * wall6ColourDisc12 s)) ∧
    (∀ (R : Type) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
      (q1 qi1 q2 qi2 q3 nJ dJ : R), 1 < q1 → q1 < q2 → q2 < q3 →
      q1 * qi1 = 1 → q2 * qi2 = 1 → 0 < dJ →
      ¬ (dJ * (q1 ^ 2 + 744 * q1 + 196884) = nJ * q1 ∧
         dJ * (q2 ^ 2 + 744 * q2 + 196884) = nJ * q2 ∧
         dJ * (q3 ^ 2 + 744 * q3 + 196884) = nJ * q3) ∧
      (∀ X : R, aetherQuadraticPoly (q1 + qi1) X = (X - q1) * (X - qi1)) ∧
      (q1 + qi1) ^ 2 - 4 = (q1 - qi1) ^ 2 ∧
      0 < (q1 + qi1) ^ 2 - 4) ∧
    -- Item 3
    (∀ (R : Type) [CommRing R] (a2 a1 a0 lam : R),
      Wall6End3.det3 (Wall6End3.sub (Wall6End3.scalar3 lam) (Wall6End3.companion3 a2 a1 a0)) =
        lam ^ 3 + a2 * lam ^ 2 + a1 * lam + a0 ∧
      Wall6End3.add
        (Wall6End3.add
          (Wall6End3.mul (Wall6End3.mul (Wall6End3.companion3 a2 a1 a0)
            (Wall6End3.companion3 a2 a1 a0)) (Wall6End3.companion3 a2 a1 a0))
          (Wall6End3.smul a2 (Wall6End3.mul (Wall6End3.companion3 a2 a1 a0)
            (Wall6End3.companion3 a2 a1 a0))))
        (Wall6End3.add (Wall6End3.smul a1 (Wall6End3.companion3 a2 a1 a0))
          (Wall6End3.smul a0 Wall6End3.id3)) = Wall6End3.zero3) ∧
    (∀ (V : RszValuationQuad) (vAlpha r : Int), 1 ≤ r →
      V.slope1 + V.slope2 + V.slope3 = V.v3 - V.v0 ∧
      ((scalarRszValuations vAlpha).slope1 = -vAlpha ∧
        (scalarRszValuations vAlpha).slope2 = -vAlpha ∧
        (scalarRszValuations vAlpha).slope3 = -vAlpha) ∧
      ((palindromicCompanionValuations r).slope1 = -r ∧
        (palindromicCompanionValuations r).slope2 = 0 ∧
        (palindromicCompanionValuations r).slope3 = r ∧
        -r < 0 ∧ 0 < r ∧
        (palindromicCompanionValuations r).slope1 +
          (palindromicCompanionValuations r).slope2 +
          (palindromicCompanionValuations r).slope3 = 0)) ∧
    (∀ (R : Type) [CommRing R] (q qi : R), q * qi = 1 →
      (jonesCompanion3 q qi = Wall6End3.companion3 (LaurentTerms.eval q qi jonesProfile.A2)
          (LaurentTerms.eval q qi jonesProfile.A1) (LaurentTerms.eval q qi jonesProfile.A0) ∧
        LaurentTerms.eval q qi jonesProfile.A3 = 1 ∧
        (∀ lam : R, Wall6End3.det3 (Wall6End3.sub (Wall6End3.scalar3 lam) (jonesCompanion3 q qi)) =
          (lam - 1) * (lam ^ 2 - (q + qi) * lam + 1)) ∧
        jonesProfile.HasValuationQuad (palindromicCompanionValuations 1)) ∧
      (gluonCompanion3 q qi = Wall6End3.companion3 (LaurentTerms.eval q qi gluonProfile.A2)
          (LaurentTerms.eval q qi gluonProfile.A1) (LaurentTerms.eval q qi gluonProfile.A0) ∧
        LaurentTerms.eval q qi gluonProfile.A3 = 1 ∧
        (∀ lam : R, Wall6End3.det3 (Wall6End3.sub (Wall6End3.scalar3 lam) (gluonCompanion3 q qi)) =
          (lam - 1) * (lam ^ 2 - (1 - q ^ 2 - qi ^ 2) * lam + 1)) ∧
        gluonProfile.HasValuationQuad (palindromicCompanionValuations 2)) ∧
      (fig8Companion3 q qi = Wall6End3.companion3 (LaurentTerms.eval q qi fig8Profile.A2)
          (LaurentTerms.eval q qi fig8Profile.A1) (LaurentTerms.eval q qi fig8Profile.A0) ∧
        LaurentTerms.eval q qi fig8Profile.A3 = 1 ∧
        (∀ lam : R, Wall6End3.det3 (Wall6End3.sub (Wall6End3.scalar3 lam) (fig8Companion3 q qi)) =
          (lam - 1) * (lam ^ 2 - ((1 - q ^ 2 - qi ^ 2) ^ 2 - 2) * lam + 1)) ∧
        fig8Profile.HasValuationQuad (palindromicCompanionValuations 4))) ∧
    (∀ (R : Type) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (q qi : R),
      q * qi = 1 → 1 < q → ∀ (alpha beta gamma : R) (m : Nat),
      (Wall6End3.mul (Wall6End3.stokesUnip3 alpha beta gamma)
          (Wall6End3.diag3 (qi ^ (m + 1)) 1 (q ^ (m + 1))) =
        Wall6End3.mul (Wall6End3.diag3 (qi ^ (m + 1)) 1 (q ^ (m + 1)))
          (Wall6End3.stokesUnip3 alpha beta gamma) ↔
        (alpha = 0 ∧ beta = 0 ∧ gamma = 0))) := by
  refine ⟨fun R _ W => W.c4_cubed_sub_c6_sq, ?_, fun R _ s => wall6ColourP4_times_32_sum_of_squares s,
    ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro R _
    obtain ⟨h1, -, h2, h3, h4, -, h5, h6, h7, -, h8, h9, h10, -, h11, h12⟩ :=
      klein_and_bring_elliptic_quotients_negative_rational_j R
    exact ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12⟩
  · intro R _ _ _ nJ dJ qT hnJ hdJ hqT0 hqT1 M s
    have h := split_tate_and_colour_curve_disjoint_from_negative_rational_j hnJ hdJ
    exact ⟨h.1, h.2.1 qT hqT0 hqT1 M, h.2.2 s⟩
  · intro R _ _ _ q1 qi1 q2 qi2 q3 nJ dJ hq1 hq12 hq23 hinv1 hinv2 hdJ
    obtain ⟨hA, -, -, -, hD, hP, -⟩ :=
      patch_variation_obstruction_and_aether_quadratic_extension (nJ := nJ)
        hq1 hq12 hq23 hinv1 hinv2 hdJ
    refine ⟨hA, fun X => ?_, hD, hP⟩
    dsimp [aetherQuadraticPoly]
    linear_combination -hinv1
  · intro R _ a2 a1 a0 lam
    obtain ⟨h1, -, -, h4, -⟩ := companion3_char_poly_and_cayley_hamilton a2 a1 a0 lam 0 0 0 0
    exact ⟨h1, h4⟩
  · intro V vAlpha r hr
    obtain ⟨h1, -, h3, ⟨p1, p2, p3, -, -, p6⟩, -⟩ :=
      rsz_newton_three_slope_sum_and_scalar_vs_companion_splitting V vAlpha r hr
    exact ⟨h1, h3, p1, p2, p3, by omega, by omega, p6⟩
  · intro R _ q qi hq
    obtain ⟨⟨j1, j2, -, j4, -⟩, ⟨g1, g2, -, g4, -⟩, ⟨f1, f2, -, f4, -⟩⟩ :=
      palindromic_companion_slope_realizations_r1_r2_r4 hq (0 : R)
    refine ⟨⟨j1, j2, fun lam => ?_, j4⟩, ⟨g1, g2, fun lam => ?_, g4⟩, ⟨f1, f2, fun lam => ?_, f4⟩⟩
    · exact (palindromic_companion_slope_realizations_r1_r2_r4 hq lam).1.2.2.1
    · exact (palindromic_companion_slope_realizations_r1_r2_r4 hq lam).2.1.2.2.1
    · exact (palindromic_companion_slope_realizations_r1_r2_r4 hq lam).2.2.2.2.1
  · intro R _ _ _ q qi hq hq1 alpha beta gamma m
    exact (gluon_and_fig8_companion3_unimodular_and_stokes_dichotomy hq hq1 alpha beta gamma 0
      m).2.2.2.2.2.2.2

end QOU.EightfoldWay.KleinBringRationalJDisjointnessAndRankThreeQDiffSlopes
