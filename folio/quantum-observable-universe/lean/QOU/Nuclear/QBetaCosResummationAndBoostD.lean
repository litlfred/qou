/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith

/-!
# Convention-D $\mathfrak{Q}_\beta$ Cos-Resummation Contraction Obstructions & Figure-Eight Harmonic Boost/Winding Algebra

Beans `qou-zuva` (Epic `qou-wxhi`) and `qou-zuk4` (Epic `qou-avtq`).
Formalizes strictly over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`
(`0 sorry`, `0` custom `axiom`s, `0` `[Field]` binders, `0` `field_simp` calls, `0` transcendental
tokens) the division-free algebraic core underlying the 85-dps proton-pinned Convention-D
resolutions of `qou-zuva` and `qou-zuk4`:

1. **§1 — Convention-D Eigenphase Bar-Sum, 3-Irrep Wedderburn Contraction Obstruction, &
   $q$-Cosine Quadratic Comparison (`qou-zuva`):**
   - **Cleared Convention-D traced volume & eigenphase bar-even sum:** for $z_D(q) = q^3 / (q^2 + 1)$
     and $h(q) = (q^2 - 1) / q$, proves over `[CommRing R]` that
     $q(q^2 + 1)(z_D h + 1) = q(q^4 + 1)$ and that the cleared sum of $\alpha_D(q)$ with its
     bar image $\alpha_D(q^{-1})$ equals $(q^2 + 1)(q^2 - 1)^2$ (`> 0` for $q^2 \neq 1$).
   - **3-irrep Convention-D contraction obstruction:** in `TL_3(q)` Convention D, the antisymmetric
     3-row sector $(1, 1, 1)$ has weight $0$, while $(V_{(3)}, V_{(2, 1)})$ carry cleared trace
     weights $(q^4 + 1, 2 q^2)$ summing to $(q^2 + 1)^2$. Consequently, the full 3-irrep
     sector-weighted dressing factor $F_{\mathrm{3\text{-}irrep}}^D(q, c, c_{111})$ is independent
     of $c_{111}$ and satisfies $(q^2 + 1)^2 - F_{\mathrm{3\text{-}irrep}}^D = 2 q^2 (1 - c)$,
     strictly worsening the shortfall below $Q_{\mathrm{ref}}$ whenever $0 < Q_{\mathrm{base}} < Q_{\mathrm{ref}}$,
     $q \neq 0$, and $c < 1$.
   - **Quadratic $q$-cosine vs classical cosine comparison:** cleared by $2(q^2 + 1)$, the
     symmetric $q$-cosine quadratic truncation $1 - \alpha^2 / [2]_q$ exceeds the classical
     truncation $1 - \alpha^2 / 2$ by $\alpha^2 (q - 1)^2 > 0$ for $q \neq 1, \alpha \neq 0$, while
     still contracting strictly below $1$ whenever $0 < q$ and $\alpha \neq 0$.

2. **§2 — Corrected Figure-Eight Harmonic Imaginary-Volume Form, Phase-$\pi/4$ Null Diagonal,
   SP1 Fibre Exclusion, & Cusp Winding-Lattice Norm Form (`qou-zuk4`):**
   - **Real-boost positivity vs superseded bilinear silence:** on the scaled Neumann–Zagier
     quadratic form `imV41Scaled reU imU = reU^2 - imU^2` (`a_2 = i √3 / 4`), any non-zero real
     boost `u ≠ 0` (`imU = 0`) is strictly positive (`u^2 > 0`), whereas the superseded bilinear
     form `2 * reU * imU` vanishes identically.
   - **Null-diagonal inversion at phase $\pm \pi / 4$:** `imV41Scaled u u = 0` and
     `imV41Scaled u (-u) = 0` identically over `[CommRing R]`, whereas `2 * u * u > 0` for $u \neq 0$.
   - **Spin-dominance sign-flip criterion & SP1 smooth fibre exclusion:** `imV41Scaled reU imU < 0 ↔ reU^2 < imU^2`;
     the half-angle fibre ansatz `(2 * u, u)` (`imU = reU / 2`) evaluates to `3 * u^2 > 0` for all $u \neq 0$.
   - **Eisenstein cusp-torus winding-lattice norm form & Pell identity:** `cuspWindingNormForm m l = (2 * m + l)^2 - 3 * l^2`
     evaluates to `+4 > 0` on the meridian `(1, 0)` and `-2 < 0` on the longitude `(0, 1)` and
     slope `(-1, 1)`, and satisfies Brahmagupta–Pell multiplicativity over `[CommRing R]`.

-- Ref: [jones1985] V. F. R. Jones, Bull. Amer. Math. Soc. 12 (1985) 103–111
-- Ref: [wenzl1988] H. Wenzl, Invent. Math. 92 (1988) 349–383
-- Ref: [neumann-zagier1985] W. D. Neumann, D. Zagier, Topology 24 (1985) 307–332
-/

set_option autoImplicit false

namespace QOU.Nuclear.QBetaCosResummationAndBoostD

/-! ## §1. Convention-D Eigenphase Bar-Sum, 3-Irrep Contraction & $q$-Cosine Quadratic Order -/

section CosResummationConventionD

/-- Cleared-$2 q (q^2 + 1)$ numerator of the Convention-D eigenphase
$\alpha_D(q) = (z_D(q) - 1) h(q) / 2$ with $z_D(q) = q^3 / (q^2 + 1)$ and $h(q) = (q^2 - 1) / q$:
$2 q (q^2 + 1) \alpha_D(q) = (q^3 - q^2 - 1)(q^2 - 1)$. -/
def twoQ2p1AlphaDClear {R : Type*} [CommRing R] (q : R) : R :=
  (q ^ 3 - (q ^ 2 + 1)) * (q ^ 2 - 1)

/-- Cleared-$2 q^2 (q^2 + 1)$ numerator of the bar-transformed Convention-D eigenphase $\alpha_D(q^{-1})$:
$2 q^2 (q^2 + 1) \alpha_D(q^{-1}) = (1 - q - q^3)(1 - q^2)$. -/
def twoQ2Q2p1AlphaDBarClear {R : Type*} [CommRing R] (q : R) : R :=
  (1 - q - q ^ 3) * (1 - q ^ 2)

/-- **Division-Free Convention-D Traced Volume & Bar-Even Eigenphase Sum over `[CommRing R]`:**
1. Cleared traced volume: $q^3 (q^2 - 1) + q (q^2 + 1) = q (q^4 + 1)$
   (expressing $z_D(q) h(q) + 1 = (q^4 + 1)/(q^2 + 1)$);
2. Cleared bar-even sum:
   $q \cdot \mathrm{twoQ2p1AlphaDClear}(q) + \mathrm{twoQ2Q2p1AlphaDBarClear}(q) = (q^2 + 1)(q^2 - 1)^2$
   (expressing $2 q^2 (q^2 + 1)\bigl(\alpha_D(q) + \alpha_D(q^{-1})\bigr) = (q^2 + 1)(q^2 - 1)^2$,
   i.e. $\alpha_D(q) + \alpha_D(q^{-1}) = (q^2 - 1)^2 / (2 q^2)$ without division!). -/
theorem conventionD_tracedVolume_and_bar_even_sum {R : Type*} [CommRing R] (q : R) :
    q ^ 3 * (q ^ 2 - 1) + q * (q ^ 2 + 1) = q * (q ^ 4 + 1) ∧
      q * twoQ2p1AlphaDClear q + twoQ2Q2p1AlphaDBarClear q =
        (q ^ 2 + 1) * (q ^ 2 - 1) ^ 2 := by
  unfold twoQ2p1AlphaDClear twoQ2Q2p1AlphaDBarClear
  exact ⟨by ring, by ring⟩

/-- Cleared-$(q^2 + 1)^2$ 3-irrep Convention-D resummation factor on $H_3(q) \twoheadrightarrow \mathrm{TL}_3(q)$,
weighted by trace multiplicities $\bigl((q^2 + 1)^2 y_{(3)}^D,\; (q^2 + 1)^2 (2 y_{(2, 1)}^D),\; (q^2 + 1)^2 y_{(1, 1, 1)}^D\bigr)
= (q^4 + 1,\; 2 q^2,\; 0)$. -/
def tl3ThreeIrrepFactorClear {R : Type*} [CommRing R] (q c3 c21 c111 : R) : R :=
  (q ^ 4 + 1) * c3 + (2 * q ^ 2) * c21 + 0 * c111

/-- **3-Irrep Convention-D Contraction Obstruction Theorem over `[OrderedRing]`:**
1. Because $y_{(1, 1, 1)}^D = 0$ in `TL_3(q)`, `tl3ThreeIrrepFactorClear q c3 c21 c111` is
   identically independent of the antisymmetric sector value `c111`;
2. Setting $c_3 = 1$ on the trivial representation $V_{(3)}$,
   `(q^2 + 1)^2 - tl3ThreeIrrepFactorClear q 1 c c111 = 2 * q^2 * (1 - c)`;
3. Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, whenever $q \neq 0$, $c < 1$,
   and $0 < q_{\mathrm{base}} < q_{\mathrm{ref}}$ (as holds for both the ruled $z_D$ base
   `0.4447 MeV` and the scored $V^3$ base `0.3254 MeV` below CODATA `0.7823 MeV`), the 3-irrep
   Convention-D factor strictly shrinks $q_{\mathrm{base}}$ and strictly increases its shortfall
   below $q_{\mathrm{ref}}$. -/
theorem tl3_three_irrep_contraction_worsens_below_ref_base
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q c c111 c111' qBase qRef : R)
    (hq : q ≠ 0) (hc : c < 1) (hbase_pos : 0 < qBase) (hbelow : qBase < qRef) :
    tl3ThreeIrrepFactorClear q 1 c c111 = tl3ThreeIrrepFactorClear q 1 c c111' ∧
      (q ^ 2 + 1) ^ 2 - tl3ThreeIrrepFactorClear q 1 c c111 = 2 * q ^ 2 * (1 - c) ∧
      tl3ThreeIrrepFactorClear q 1 c c111 < (q ^ 2 + 1) ^ 2 ∧
      qBase * tl3ThreeIrrepFactorClear q 1 c c111 < qBase * (q ^ 2 + 1) ^ 2 ∧
      qRef * (q ^ 2 + 1) ^ 2 - qBase * (q ^ 2 + 1) ^ 2 <
        qRef * (q ^ 2 + 1) ^ 2 - qBase * tl3ThreeIrrepFactorClear q 1 c c111 := by
  have hindep : tl3ThreeIrrepFactorClear q 1 c c111 = tl3ThreeIrrepFactorClear q 1 c c111' := by
    unfold tl3ThreeIrrepFactorClear; ring
  have hgap : (q ^ 2 + 1) ^ 2 - tl3ThreeIrrepFactorClear q 1 c c111 = 2 * q ^ 2 * (1 - c) := by
    unfold tl3ThreeIrrepFactorClear; ring
  have hq2_pos : 0 < q ^ 2 := sq_pos_of_ne_zero hq
  have h2q2_pos : 0 < 2 * q ^ 2 := by linarith
  have h1mc_pos : 0 < 1 - c := sub_pos.mpr hc
  have hprod_pos : 0 < 2 * q ^ 2 * (1 - c) := mul_pos h2q2_pos h1mc_pos
  have hlt_fac : tl3ThreeIrrepFactorClear q 1 c c111 < (q ^ 2 + 1) ^ 2 := by linarith
  have hmul_lt : qBase * tl3ThreeIrrepFactorClear q 1 c c111 < qBase * (q ^ 2 + 1) ^ 2 :=
    mul_lt_mul_of_pos_left hlt_fac hbase_pos
  have _ := hbelow
  exact ⟨hindep, hgap, hlt_fac, hmul_lt, by linarith⟩

/-- Cleared-$2(q^2 + 1)$ quadratic classical cosine truncation $2(q^2 + 1)(1 - \alpha^2 / 2)$. -/
def quadClassicalCosClear {R : Type*} [CommRing R] (q α : R) : R :=
  2 * (q ^ 2 + 1) - α ^ 2 * (q ^ 2 + 1)

/-- Cleared-$2(q^2 + 1)$ quadratic symmetric $q$-cosine truncation $2(q^2 + 1)(1 - \alpha^2 / [2]_q)$
(since $[2]_q = (q^2 + 1) / q$). -/
def quadQCosClear {R : Type*} [CommRing R] (q α : R) : R :=
  2 * (q ^ 2 + 1) - α ^ 2 * (2 * q)

/-- **Quadratic $q$-Cosine vs Classical Cosine Ordering over `[OrderedRing]`:**
for every $q > 0$ with $q \neq 1$ and every non-zero phase $\alpha \neq 0$:
`quadClassicalCosClear q α < quadQCosClear q α < 2 * (q ^ 2 + 1)`
with exact positive separation `quadQCosClear q α - quadClassicalCosClear q α = α ^ 2 * (q - 1) ^ 2 > 0`. -/
theorem quad_qcos_gt_classical_and_lt_one
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q α : R) (hq_pos : 0 < q) (hq_ne : q ≠ 1) (hα : α ≠ 0) :
    quadQCosClear q α - quadClassicalCosClear q α = α ^ 2 * (q - 1) ^ 2 ∧
      quadClassicalCosClear q α < quadQCosClear q α ∧
      quadQCosClear q α < 2 * (q ^ 2 + 1) := by
  have hdiff : quadQCosClear q α - quadClassicalCosClear q α = α ^ 2 * (q - 1) ^ 2 := by
    unfold quadQCosClear quadClassicalCosClear; ring
  have hα2 : 0 < α ^ 2 := sq_pos_of_ne_zero hα
  have hqm1 : 0 < (q - 1) ^ 2 := sq_pos_of_ne_zero (sub_ne_zero.mpr hq_ne)
  have hpos_diff : 0 < α ^ 2 * (q - 1) ^ 2 := mul_pos hα2 hqm1
  have h2q_pos : 0 < 2 * q := by linarith
  have hdrop : 2 * (q ^ 2 + 1) - quadQCosClear q α = α ^ 2 * (2 * q) := by
    unfold quadQCosClear; ring
  have hdrop_pos : 0 < α ^ 2 * (2 * q) := mul_pos hα2 h2q_pos
  exact ⟨hdiff, by linarith, by linarith⟩

end CosResummationConventionD

/-! ## §2. Corrected Figure-Eight Harmonic Imaginary Volume & Cusp Winding Norm Form (`qou-zuk4`) -/

section FigureEightHarmonicBoostAndWinding

/-- Scaled Neumann–Zagier figure-eight leading imaginary-volume quadratic form
$(4 / \sqrt{3})\,\mathrm{Im}\,\mathfrak{V}_{4_1}(u) = (\mathrm{Re}\,u)^2 - (\mathrm{Im}\,u)^2$
(`FigureEightComplexVolume.imV₄₁`, $a_2 = i \sqrt{3} / 4$ purely imaginary). -/
def imV41Scaled {R : Type*} [CommRing R] (reU imU : R) : R :=
  reU ^ 2 - imU ^ 2

/-- Superseded wrong bilinear imaginary-volume form $2\,\mathrm{Re}(u)\,\mathrm{Im}(u)$
(which assumed a real $a_2$ and vanished on the real boost axis). -/
def supersededWrongImForm {R : Type*} [CommRing R] (reU imU : R) : R :=
  2 * reU * imU

/-- **Real-Boost Positivity vs Phase-$\pi/4$ Null-Diagonal Inversion & SP1 Exclusion Theorem:**
over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`:
1. On any non-zero real meridian boost `(u, 0)` (`u ≠ 0`), `supersededWrongImForm u 0 = 0` whereas
   `0 < imV41Scaled u 0 = u ^ 2`;
2. Along both $\pm \pi / 4$ diagonals `(u, u)` and `(u, -u)`, `imV41Scaled` vanishes identically,
   whereas `0 < supersededWrongImForm u u` for $u \neq 0$;
3. Negative sign (`imV41Scaled reU imU < 0`) holds **if and only if** `reU ^ 2 < imU ^ 2`
   (spin-dominance across the diagonal);
4. The smooth SP1 half-angle fibre ansatz `(2 * u, u)` (`imU = reU / 2`, cleared by $2$) satisfies
   `imV41Scaled (2 * u) u = 3 * u ^ 2 > 0` for every $u \neq 0$, so it cannot cross the diagonal. -/
theorem imV41Scaled_boost_diagonal_and_sp1_exclusion
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (u reU imU : R) (hu : u ≠ 0) :
    supersededWrongImForm u 0 = 0 ∧
      0 < imV41Scaled u 0 ∧
      imV41Scaled u u = 0 ∧
      imV41Scaled u (-u) = 0 ∧
      0 < supersededWrongImForm u u ∧
      (imV41Scaled reU imU < 0 ↔ reU ^ 2 < imU ^ 2) ∧
      imV41Scaled (2 * u) u = 3 * u ^ 2 ∧
      0 < imV41Scaled (2 * u) u := by
  have hu2 : 0 < u ^ 2 := sq_pos_of_ne_zero hu
  have hwrong0 : supersededWrongImForm u 0 = 0 := by unfold supersededWrongImForm; ring
  have hreal : imV41Scaled u 0 = u ^ 2 := by unfold imV41Scaled; ring
  have hdiag1 : imV41Scaled u u = 0 := by unfold imV41Scaled; ring
  have hdiag2 : imV41Scaled u (-u) = 0 := by unfold imV41Scaled; ring
  have hwrong_diag : supersededWrongImForm u u = 2 * u ^ 2 := by unfold supersededWrongImForm; ring
  have hsp1 : imV41Scaled (2 * u) u = 3 * u ^ 2 := by unfold imV41Scaled; ring
  refine ⟨hwrong0, by linarith, hdiag1, hdiag2, by linarith, ?_, hsp1, by linarith⟩
  unfold imV41Scaled
  exact sub_lt_zero

/-- Cleared Eisenstein cusp-torus winding-lattice quadratic norm form
$G(m, \ell) = (2 m + \ell)^2 - 3 \ell^2$ for geodesic winding $u_{m, \ell} = c (m + \ell \omega)$
at figure-eight cusp shape $\omega = (1 + i \sqrt{3}) / 2$. -/
def cuspWindingNormForm {R : Type*} [CommRing R] (m l : R) : R :=
  (2 * m + l) ^ 2 - 3 * l ^ 2

/-- **Cusp Winding-Lattice Arithmetic Sign Flip & Brahmagupta–Pell Multiplicativity:**
1. Over any `[CommRing R]`, meridian `(1, 0)` evaluates to `+4`, longitude `(0, 1)` and slope
   `(-1, 1)` evaluate to `-2`, the fundamental Pell unit `(2, 1)` satisfies `2^2 - 3 * 1^2 = 1`,
   and the norm form $x^2 - 3 y^2$ is multiplicative:
   `(x₁^2 - 3 y₁^2)(x₂^2 - 3 y₂^2) = (x₁ x₂ + 3 y₁ y₂)^2 - 3 (x₁ y₂ + x₂ y₁)^2`;
2. Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
   `0 < cuspWindingNormForm (1 : R) 0` (boost-dominated) while
   `cuspWindingNormForm (0 : R) 1 < 0` and `cuspWindingNormForm (-1 : R) 1 < 0` (spin-dominated). -/
theorem cuspWindingNormForm_sign_flip_and_pell
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (x₁ y₁ x₂ y₂ : R) :
    cuspWindingNormForm (1 : R) 0 = 4 ∧
      cuspWindingNormForm (0 : R) 1 = -2 ∧
      cuspWindingNormForm (-1 : R) 1 = -2 ∧
      (2 : R) ^ 2 - 3 * (1 : R) ^ 2 = 1 ∧
      (x₁ ^ 2 - 3 * y₁ ^ 2) * (x₂ ^ 2 - 3 * y₂ ^ 2) =
        (x₁ * x₂ + 3 * y₁ * y₂) ^ 2 - 3 * (x₁ * y₂ + x₂ * y₁) ^ 2 ∧
      0 < cuspWindingNormForm (1 : R) 0 ∧
      cuspWindingNormForm (0 : R) 1 < 0 ∧
      cuspWindingNormForm (-1 : R) 1 < 0 := by
  have hm : cuspWindingNormForm (1 : R) 0 = 4 := by unfold cuspWindingNormForm; ring
  have hl : cuspWindingNormForm (0 : R) 1 = -2 := by unfold cuspWindingNormForm; ring
  have hsl : cuspWindingNormForm (-1 : R) 1 = -2 := by unfold cuspWindingNormForm; ring
  refine ⟨hm, hl, hsl, by ring, by ring, by linarith, by linarith, by linarith⟩

end FigureEightHarmonicBoostAndWinding

end QOU.Nuclear.QBetaCosResummationAndBoostD
