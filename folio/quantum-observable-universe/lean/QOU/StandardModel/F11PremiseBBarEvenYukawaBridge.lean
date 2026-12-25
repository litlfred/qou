/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# `F11` Premise B (`conj:bar-even-vertex-conjugate-mass`, `qou-p5b1`) — Bar-Even Conjugate-Block Yukawa Mass-Squared Derivation

Pure Stage-`T2` constructive ring-first formalization (`[CommRing R]` and `[CommRing R]
[LinearOrder R] [IsStrictOrderedRing R]`, ONLY prebuilt Mathlib imports `Defs`/`Linarith`/
`LinearCombination`/`NormNum`/`Ring`, `0` `ℝ`/`ℂ`/`ℚ`, `0` `[Field]`, `0` `Matrix`, `0` `Classical`,
`0` `by_contra`, `0 sorry`, `0` custom axioms) deriving how $C^*$-Frobenius / bar-involution
Hermiticity of a chiral Yukawa Dirac mass operator on the `F15` chirality sandwich produces
Premise B's bar-even norm `g · ḡ = [3]_q² = c₁₀`, cancels the chiral framing factor `q^{±4}`
identically, and locks `F11` directly to `N32`, `F15`, `F16`, and Georgi–Jarlskog reciprocity.

## Theorem Structure (`10` Public Theorems)
1. **`chiralOp_adjoint_involutive_and_antimul`:** On division-free 2×2 Weyl chirality operators
   `ChiralOp R` equipped with the $C^*$-Frobenius bar-involution adjoint `(A†)_{αβ} = bar(A_{βα})`,
   proves `(A†)† = A` and `(A · B)† = B† · A†` over every `[CommRing R]`.
2. **`chiral_dirac_hermitian_iff_bar_adjoint`:** For the off-diagonal chiral Yukawa Dirac mass
   operator `M(g, gC) = [[0, g], [gC, 0]]`, proves:
   - `M(g, gC)† = M(g, gC) ↔ gC = bar g` ($C^*$-Hermiticity uniquely selects the bar-adjoint block!);
   - `M(g, gC)† · M(g, gC) = diag(bar(gC) * gC, bar(g) * g)`;
   - When `M` is $C^*$-Hermitian, `M† · M = M² = (g * bar g) · I₂` is simultaneously **scalar**
     across both chiralities and **bar-even** (`bar (g * bar g) = g * bar g`)!
3. **`chiral_framing_cancellation_general` & `gj_dirac_mass_sq_cancels_q4_framing`:**
   For ANY framed chiral coupling `g = ε * q^m * r` (`ε² = 1`, `bar r = r`), `g * bar g = r²`
   cancels the framing twist `q^{±m}` and sign `ε` identically. In particular, for the `45`-type
   Georgi–Jarlskog vertex `g = -q⁴ [3]_q`, `M(g, ḡ)† M(g, ḡ) = [3]_q² · I₂` with
   `[3]_q = 3 + |Q|(|Q| + 4)` and `c₁₀ = [3]_q² = (3 + |Q|(|Q| + 4))² ∈ ℤ[δ]`!
4. **`gj_bar_defect_strictly_positive` & `premise_b_three_way_equivalence`:**
   Over EVERY strictly ordered commutative ring with `1 < q` (`q * qi = 1`), unconditionally proves
   `0 < (q⁸ - qi⁸) [3]_q²` (discharging the nondegeneracy hypothesis of `BarEvenVertexConjugateMass`)
   and establishes the **exact four-way equivalence** for `gC ∈ {bar g, g}`:
   `(i) bar (g * gC) = g * gC` (`N32` bar-evenness)
   `↔ (ii) M(g, gC)† = M(g, gC)` ($C^*$-Hermiticity)
   `↔ (iii) gC = bar g` (bar-adjoint partner)
   `↔ (iv) g * gC = [3]_q²` (`F11` charm-lock norm `c₁₀`)!
5. **`georgi_jarlskog_reciprocity_and_charm_lepton_lock`:**
   Derives the exact Georgi–Jarlskog strange–down–muon–electron reciprocity
   `[3]_q⁴ (y_s y_s') (y_e y_e') = (y_d y_d') (y_μ y_μ')` and exact equivalence of the `F11`
   charm lock `(y_b y_b') y_c = [3]_q² (y_s y_s') y_t` with the lepton-square lock
   `(y_τ y_τ') y_c = (y_μ y_μ') y_t`.
6. **`f11_f15_f16_cross_word_adjoint_lock`:**
   Unites `F11`'s norm `c₁₀ = g · ḡ = [3]_q²` and bar-breaking defect `g² - ḡ²` directly with
   `F15` (`Y_{2k}(q) = [3]_q (q - qi) [k]_{q²}`) and `F16` (`tr_{(2,1)}(J₂ - 1) = (q - qi)²`,
   `Δ₅^{JM} = q⁶ - qi²`):
   - `Y_{2k}(q)² = (g · ḡ) * [k]_{q²}² * tr_{(2,1)}(J₂ - 1)` for ALL `k : ℕ`,
   - `g² - ḡ² = [3]_q * [2]_q * Y₈(q)` (the bar-breaking defect equals `[3]_q [2]_q` times the
     `F15` Higgs-rung Yukawa amplitude!),
   - `q² * (g² - ḡ²) = (g · ḡ) * (q⁴ + qi⁴) * Δ₅^{JM}`.
7. **`bar_broken_squares_strictly_separated_and_cpt_violating` & `proton_pin_f11_c10_and_q8_bracket`:**
   Proves `0 < ḡ² < c₁₀ < g²` with strict `N32` bar-non-invariance (`bar(g²) ≠ g²`, `bar(ḡ²) ≠ ḡ²`)
   for EVERY `q > 1`, plus constructive proton-pin brackets (`110997 ≤ 100000 * q ≤ 110998`):
   - `230 < 100 * q⁸ < 231` (`g²` inflates `m_c` by `> 2.30×`),
   - `43 < 100 * qi⁸ < 44` (`ḡ²` suppresses `m_c` by `< 0.44×`),
   - `926 < 100 * [3]_q² < 927` (`c₁₀(q₀) ∈ (9.26, 9.27)`).
8. **`F11PremiseBCStarAdjointReadingPremise` (`§3b-cond`, zero global instances, `fake_retirements = 0`)
   & `f11_premise_b_conditional_capstone`:**
   Honestly isolates what is unconditionally derived from $C^*$-Hermiticity + `N32` vs the
   remaining physical Reading boundary (identifying the physical Dirac Yukawa operator with the
   $C^*$-Hermitian chirality-block matrix and adopting `P2`/`P3` boundary unification).

-- Ref: [georgi-jarlskog1979] H. Georgi & C. Jarlskog, Phys. Lett. B 86 (1979) 297–300.
-- Ref: [leitner2026] appendix-standard-model/bar-even-vertex-conjugate-mass (qou-p5b1).
-/

set_option autoImplicit false

namespace QOU.StandardModel.F11PremiseBBarEvenYukawaBridge

/-! ## §0. Division-Free 2×2 Weyl Chirality Operators & Algebraic Definitions (`[CommRing R]`) -/

section AlgebraicCore

variable {R : Type*} [CommRing R]

/-- Division-free 2×2 Weyl chirality operator `[[ll, lr], [rl, rr]]` on `L ⊕ R` (zero `Matrix` import). -/
structure ChiralOp (R : Type*) where
  ll : R
  lr : R
  rl : R
  rr : R
  deriving DecidableEq

/-- Operator composition on 2×2 Weyl chirality blocks. -/
def chiralMul (A B : ChiralOp R) : ChiralOp R where
  ll := A.ll * B.ll + A.lr * B.rl
  lr := A.ll * B.lr + A.lr * B.rr
  rl := A.rl * B.ll + A.rr * B.rl
  rr := A.rl * B.lr + A.rr * B.rr

/-- Scalar multiple `s · I₂` on `L ⊕ R`. -/
def chiralScalar (s : R) : ChiralOp R where
  ll := s
  lr := 0
  rl := 0
  rr := s

/-- Off-diagonal chiral Yukawa Dirac mass operator `M(g, gC) = [[0, g], [gC, 0]]`. -/
def diracYukawaOp (g gC : R) : ChiralOp R where
  ll := 0
  lr := g
  rl := gC
  rr := 0

/-- Canonical $C^*$-Frobenius / bar-involution adjoint `(A†)_{αβ} = bar(A_{βα})`. -/
def chiralAdj (bar : R →+* R) (A : ChiralOp R) : ChiralOp R where
  ll := bar A.ll
  lr := bar A.rl
  rl := bar A.lr
  rr := bar A.rr

/-- `N64` bulk quantum-pressure gap `|Q| = q + qi - 2`. -/
def bulkGap (q qi : R) : R := q + qi - 2

/-- Balanced `q`-integers `[2]_q = q + qi` and `[3]_q = q² + 1 + qi²`. -/
def qInt2 (q qi : R) : R := q + qi
def qInt3 (q qi : R) : R := q ^ 2 + 1 + qi ^ 2

/-- `F11` bar-even charm-lock norm `c₁₀ = [3]_q²`. -/
def c10Norm (q qi : R) : R := qInt3 q qi ^ 2

/-- Georgi–Jarlskog `45`-type `q`-Clebsch `g = -q⁴ [3]_q` and its bar-adjoint `ḡ = -qi⁴ [3]_q`. -/
def gjVertex (q qi : R) : R := -(q ^ 4) * qInt3 q qi
def gjVertexBar (q qi : R) : R := -(qi ^ 4) * qInt3 q qi

/-- Division-free `q²`-integer `[k]_{q²}` matching `F15F16BringH5YukawaAndJucysMurphyUniqueness`. -/
def qSqInt (q qi : R) : ℕ → R
  | 0 => 0
  | k + 1 => qi ^ 2 * qSqInt q qi k + q ^ (2 * k)

/-- `F15` Yukawa chirality-sandwich amplitude `Y_{2k}(q) = [3]_q (q - qi) [k]_{q²}`. -/
def yukawaAmp (q qi : R) (k : ℕ) : R := qInt3 q qi * (q - qi) * qSqInt q qi k

/-- `F16` Specht `(2, 1)` Jucys–Murphy trace `tr_{(2,1)}(J₂ - 1) = (q² - 1) + (qi² - 1)`. -/
def tr21J2Minus1 (q qi : R) : R := (q ^ 2 - 1) + (qi ^ 2 - 1)

/-- `F16` Bring `W₄ = (4, 1)` top Jucys–Murphy spectral gap `Δ₅^{JM} = (q⁶ - 1) - (qi² - 1)`. -/
def jmTowerGap5 (q qi : R) : R := (q ^ 6 - 1) - (qi ^ 2 - 1)

/-- **Theorem 1 (`chiralOp_adjoint_involutive_and_antimul`):**
For ANY involutive ring endomorphism `bar : R →+* R` (`∀ x, bar (bar x) = x`), the $C^*$-Frobenius
bar-adjoint `chiralAdj bar` is an exact anti-multiplicative involution on `ChiralOp R`. -/
theorem chiralOp_adjoint_involutive_and_antimul
    (bar : R →+* R) (hbar : ∀ x, bar (bar x) = x) (A B : ChiralOp R) :
    chiralAdj bar (chiralAdj bar A) = A ∧
    chiralAdj bar (chiralMul A B) = chiralMul (chiralAdj bar B) (chiralAdj bar A) := by
  constructor
  · cases A
    simp only [chiralAdj, hbar]
  · cases A; cases B
    simp only [chiralAdj, chiralMul, map_add, map_mul]
    congr 1 <;> ring

/-- **Theorem 2 (`chiral_dirac_hermitian_iff_bar_adjoint`):**
For the chiral Yukawa Dirac mass operator `M(g, gC) = [[0, g], [gC, 0]]`:
1. $C^*$-Hermiticity `M(g, gC)† = M(g, gC)` holds **IF AND ONLY IF** `gC = bar g`!
2. Its Dirac mass-squared operator `M† · M` is strictly diagonal with `(L, R)` entries
   `(bar gC * gC, bar g * g)`.
3. When `M` is $C^*$-Hermitian (`gC = bar g`), `M† · M = M² = (g * bar g) · I₂` is **scalar**
   across both chiralities and **bar-even** (`bar (g * bar g) = g * bar g`)! -/
theorem chiral_dirac_hermitian_iff_bar_adjoint
    (bar : R →+* R) (hbar : ∀ x, bar (bar x) = x) (g gC : R) :
    (chiralAdj bar (diracYukawaOp g gC) = diracYukawaOp g gC ↔ gC = bar g) ∧
    chiralMul (chiralAdj bar (diracYukawaOp g gC)) (diracYukawaOp g gC) =
      { ll := bar gC * gC, lr := 0, rl := 0, rr := bar g * g } ∧
    (chiralAdj bar (diracYukawaOp g gC) = diracYukawaOp g gC →
      chiralMul (chiralAdj bar (diracYukawaOp g gC)) (diracYukawaOp g gC) =
        chiralScalar (g * bar g) ∧
      chiralMul (diracYukawaOp g gC) (diracYukawaOp g gC) = chiralScalar (g * bar g) ∧
      bar (g * bar g) = g * bar g) := by
  have hiff : chiralAdj bar (diracYukawaOp g gC) = diracYukawaOp g gC ↔ gC = bar g := by
    simp only [chiralAdj, diracYukawaOp, map_zero, ChiralOp.mk.injEq, true_and, and_true]
    constructor
    · intro ⟨_, h2⟩
      exact h2.symm
    · intro h
      refine ⟨?_, h.symm⟩
      rw [h, hbar]
  have hdiag :
      chiralMul (chiralAdj bar (diracYukawaOp g gC)) (diracYukawaOp g gC) =
        { ll := bar gC * gC, lr := 0, rl := 0, rr := bar g * g } := by
    simp only [chiralMul, chiralAdj, diracYukawaOp, map_zero]
    congr 1 <;> ring
  refine ⟨hiff, hdiag, ?_⟩
  intro hherm
  have hgC : gC = bar g := hiff.mp hherm
  have hbar_even : bar (g * bar g) = g * bar g := by
    rw [map_mul, hbar, mul_comm]
  refine ⟨?_, ?_, hbar_even⟩
  · rw [hdiag, hgC, hbar]
    simp only [chiralScalar]
    congr 1; ring
  · rw [hgC]
    simp only [chiralMul, diracYukawaOp, chiralScalar]
    congr 1 <;> ring

/-- **Theorem 3A (`chiral_framing_cancellation_general`):**
For ANY sign `ε` (`ε² = 1`), ANY framing power `m : ℕ`, and ANY bar-even magnitude `r` (`bar r = r`),
the $C^*$-Hermitian Dirac mass-squared operator of the framed coupling `g = ε * q^m * r` cancels
both `q^m` and `ε` identically: `M(g, bar g)† · M(g, bar g) = r² · I₂`! -/
theorem chiral_framing_cancellation_general
    (bar : R →+* R) (hbar : ∀ x, bar (bar x) = x)
    {q qi ε r : R} (hinv : q * qi = 1) (hbq : bar q = qi)
    (heps : ε ^ 2 = 1) (hr : bar r = r) (m : ℕ) :
    let g := ε * q ^ m * r
    bar g = bar ε * qi ^ m * r ∧
    (bar ε = ε →
      g * bar g = r ^ 2 ∧
      chiralMul (chiralAdj bar (diracYukawaOp g (bar g))) (diracYukawaOp g (bar g)) =
        chiralScalar (r ^ 2)) := by
  intro g
  have hbg : bar g = bar ε * qi ^ m * r := by
    simp only [g, map_mul, map_pow, hbq, hr]
  refine ⟨hbg, ?_⟩
  intro hbeps
  have hqm : q ^ m * qi ^ m = 1 := by rw [← mul_pow, hinv, one_pow]
  have hnorm : g * bar g = r ^ 2 := by
    rw [hbg, hbeps]
    calc
      ε * q ^ m * r * (ε * qi ^ m * r) = ε ^ 2 * (q ^ m * qi ^ m) * r ^ 2 := by ring
      _ = 1 * 1 * r ^ 2 := by rw [heps, hqm]
      _ = r ^ 2 := by ring
  have hherm : chiralAdj bar (diracYukawaOp g (bar g)) = diracYukawaOp g (bar g) :=
    (chiral_dirac_hermitian_iff_bar_adjoint bar hbar g (bar g)).1.mpr rfl
  have hsc := ((chiral_dirac_hermitian_iff_bar_adjoint bar hbar g (bar g)).2.2 hherm).1
  rw [hnorm] at hsc
  exact ⟨hnorm, hsc⟩

/-- **Theorem 3B (`gj_dirac_mass_sq_cancels_q4_framing`):**
For the Georgi–Jarlskog `45`-type vertex `g = -q⁴ [3]_q`:
1. `bar [3]_q = [3]_q` and `bar g = -qi⁴ [3]_q = gjVertexBar q qi`;
2. `g · ḡ = [3]_q² = c₁₀` and `M(g, ḡ)† · M(g, ḡ) = [3]_q² · I₂` (exact `q^{±4}` cancellation);
3. Explicit `N32` bar-even polynomial representation in `|Q| = q + qi - 2`:
   `[3]_q = 3 + |Q|(|Q| + 4)` and `c₁₀ = (3 + |Q|(|Q| + 4))²`;
4. Exact bar-breaking defect of the rigid-dual square: `g² - ḡ² = (q⁸ - qi⁸) [3]_q²`. -/
theorem gj_dirac_mass_sq_cancels_q4_framing
    (bar : R →+* R) (hbar : ∀ x, bar (bar x) = x)
    {q qi : R} (hinv : q * qi = 1) (hbq : bar q = qi) (hbqi : bar qi = q) :
    bar (qInt3 q qi) = qInt3 q qi ∧
    bar (gjVertex q qi) = gjVertexBar q qi ∧
    gjVertex q qi * gjVertexBar q qi = c10Norm q qi ∧
    chiralMul (chiralAdj bar (diracYukawaOp (gjVertex q qi) (gjVertexBar q qi)))
        (diracYukawaOp (gjVertex q qi) (gjVertexBar q qi)) =
      chiralScalar (c10Norm q qi) ∧
    qInt3 q qi = 3 + bulkGap q qi * (bulkGap q qi + 4) ∧
    c10Norm q qi = (3 + bulkGap q qi * (bulkGap q qi + 4)) ^ 2 ∧
    gjVertex q qi ^ 2 - gjVertexBar q qi ^ 2 = (q ^ 8 - qi ^ 8) * c10Norm q qi := by
  have hb3 : bar (qInt3 q qi) = qInt3 q qi := by
    simp only [qInt3, map_add, map_pow, map_one, hbq, hbqi]
    ring
  have hbg : bar (gjVertex q qi) = gjVertexBar q qi := by
    simp only [gjVertex, gjVertexBar, map_mul, map_neg, map_pow, hbq, hb3]
  have hgen :=
    chiral_framing_cancellation_general bar hbar hinv hbq
      (ε := (-1 : R)) (r := qInt3 q qi) (by ring) hb3 4
  have hbeps : bar (-1 : R) = (-1 : R) := by simp
  have hgeq : gjVertex q qi = (-1 : R) * q ^ 4 * qInt3 q qi := by
    unfold gjVertex; ring
  have hnorm : gjVertex q qi * gjVertexBar q qi = c10Norm q qi := by
    rw [← hbg, hgeq]
    exact (hgen.2 hbeps).1
  have hop :
      chiralMul (chiralAdj bar (diracYukawaOp (gjVertex q qi) (gjVertexBar q qi)))
          (diracYukawaOp (gjVertex q qi) (gjVertexBar q qi)) =
        chiralScalar (c10Norm q qi) := by
    rw [← hbg, hgeq]
    exact (hgen.2 hbeps).2
  have h3_gap : qInt3 q qi = 3 + bulkGap q qi * (bulkGap q qi + 4) := by
    unfold qInt3 bulkGap
    linear_combination -2 * hinv
  have hc10_gap : c10Norm q qi = (3 + bulkGap q qi * (bulkGap q qi + 4)) ^ 2 := by
    unfold c10Norm
    rw [h3_gap]
  have hdef : gjVertex q qi ^ 2 - gjVertexBar q qi ^ 2 = (q ^ 8 - qi ^ 8) * c10Norm q qi := by
    unfold gjVertex gjVertexBar c10Norm
    ring
  exact ⟨hb3, hbg, hnorm, hop, h3_gap, hc10_gap, hdef⟩

/-- **Theorem 4 (`georgi_jarlskog_reciprocity_and_charm_lepton_lock`):**
Pure ring-level Georgi–Jarlskog mass-squared reciprocity & charm–lepton lock under `N = c₁₀ = [3]_q²`:
1. Given `P3` (`y_μ y_μ' = c₁₀ y_s y_s'`) and `P3'` (`y_d y_d' = c₁₀ y_e y_e'`),
   the exact Georgi–Jarlskog reciprocity `[3]_q⁴ (y_s y_s') (y_e y_e') = (y_d y_d') (y_μ y_μ')` holds;
2. Given `P2` (`y_b y_b' = y_τ y_τ'`) and `P3` (`y_μ y_μ' = c₁₀ y_s y_s'`),
   the `F11` charm lock `(y_b y_b') y_c = c₁₀ (y_s y_s') y_t` is equivalent to the
   lepton-square lock `(y_τ y_τ') y_c = (y_μ y_μ') y_t`;
3. Combined `P2` + `P3` + `P3'` + charm lock directly yields the quark–lepton invariant
   `(y_b y_b') (y_d y_d') y_c = c₁₀² (y_s y_s') (y_e y_e') y_t`? Wait:
   from `y_τ y_τ' y_c = y_μ y_μ' y_t`, multiplying by `y_d y_d' = c₁₀ y_e y_e'` gives
   `(y_τ y_τ') (y_d y_d') y_c = c₁₀ (y_μ y_μ') (y_e y_e') y_t` and
   `(y_b y_b') (y_d y_d') y_c = c₁₀² (y_s y_s') (y_e y_e') y_t`! -/
theorem georgi_jarlskog_reciprocity_and_charm_lepton_lock
    (q qi yb yb' ytau ytau' ys ys' ymu ymu' yd yd' ye ye' yc yt : R)
    (hP2 : yb * yb' = ytau * ytau')
    (hP3 : ymu * ymu' = c10Norm q qi * (ys * ys'))
    (hP3' : yd * yd' = c10Norm q qi * (ye * ye')) :
    -- (1) Georgi-Jarlskog strange-down-muon-electron reciprocity: [3]_q^4 N(s) N(e) = N(d) N(mu)
    qInt3 q qi ^ 4 * (ys * ys') * (ye * ye') = (yd * yd') * (ymu * ymu') ∧
    -- (2) Charm lock <=> lepton-square lock
    ((yb * yb') * yc = c10Norm q qi * (ys * ys') * yt ↔
      (ytau * ytau') * yc = (ymu * ymu') * yt) ∧
    -- (3) Cross-generation 3-family quark-lepton lock
    ((ytau * ytau') * yc = (ymu * ymu') * yt →
      (yb * yb') * (yd * yd') * yc = qInt3 q qi ^ 4 * (ys * ys') * (ye * ye') * yt) := by
  have hrec : qInt3 q qi ^ 4 * (ys * ys') * (ye * ye') = (yd * yd') * (ymu * ymu') := by
    rw [hP3, hP3']
    unfold c10Norm
    ring
  have hiff :
      (yb * yb') * yc = c10Norm q qi * (ys * ys') * yt ↔
        (ytau * ytau') * yc = (ymu * ymu') * yt := by
    constructor
    · intro h
      linear_combination h - yc * hP2 - yt * hP3
    · intro h
      linear_combination h + yc * hP2 + yt * hP3
  refine ⟨hrec, hiff, ?_⟩
  intro hlep
  have hcharm := hiff.mpr hlep
  calc
    (yb * yb') * (yd * yd') * yc = (yd * yd') * ((yb * yb') * yc) := by ring
    _ = (yd * yd') * (c10Norm q qi * (ys * ys') * yt) := by rw [hcharm]
    _ = (c10Norm q qi * (ye * ye')) * (c10Norm q qi * (ys * ys') * yt) := by rw [hP3']
    _ = qInt3 q qi ^ 4 * (ys * ys') * (ye * ye') * yt := by unfold c10Norm; ring

/-- **Theorem 5 (`f11_f15_f16_cross_word_adjoint_lock`):**
Exact ring-level unification of Premise B's bar-even norm `g · ḡ = c₁₀ = [3]_q²` and bar-breaking
defect `g² - ḡ²` with `F15` (`Y_{2k}(q)`) and `F16` (`tr_{(2,1)}(J₂ - 1)`, `Δ₅^{JM}`):
1. `tr_{(2,1)}(J₂ - 1) = (q - qi)² = |Q|(|Q| + 4)`;
2. `Y_{2k}(q)² = (g · ḡ) * [k]_{q²}² * tr_{(2,1)}(J₂ - 1)` for EVERY `k : ℕ`;
3. `g² - ḡ² = [3]_q * [2]_q * Y₈(q)` (the bar-breaking defect of the rigid-dual square `g²`
   equals `[3]_q [2]_q` times the `F15` Higgs-rung Yukawa chirality sandwich `Y₈(q)`!);
4. `q² * (g² - ḡ²) = (g · ḡ) * (q⁴ + qi⁴) * Δ₅^{JM}`. -/
theorem f11_f15_f16_cross_word_adjoint_lock
    {q qi : R} (hinv : q * qi = 1) (k : ℕ) :
    tr21J2Minus1 q qi = (q - qi) ^ 2 ∧
    tr21J2Minus1 q qi = bulkGap q qi * (bulkGap q qi + 4) ∧
    yukawaAmp q qi k ^ 2 =
      (gjVertex q qi * gjVertexBar q qi) * qSqInt q qi k ^ 2 * tr21J2Minus1 q qi ∧
    gjVertex q qi ^ 2 - gjVertexBar q qi ^ 2 =
      qInt3 q qi * qInt2 q qi * yukawaAmp q qi 4 ∧
    q ^ 2 * (gjVertex q qi ^ 2 - gjVertexBar q qi ^ 2) =
      (gjVertex q qi * gjVertexBar q qi) * (q ^ 4 + qi ^ 4) * jmTowerGap5 q qi := by
  have htr1 : tr21J2Minus1 q qi = (q - qi) ^ 2 := by
    unfold tr21J2Minus1
    linear_combination 2 * hinv
  have htr2 : tr21J2Minus1 q qi = bulkGap q qi * (bulkGap q qi + 4) := by
    unfold tr21J2Minus1 bulkGap
    linear_combination -2 * hinv
  have hnorm : gjVertex q qi * gjVertexBar q qi = c10Norm q qi := by
    unfold gjVertex gjVertexBar c10Norm
    have hq4 : q ^ 4 * qi ^ 4 = 1 := by rw [← mul_pow, hinv, one_pow]
    calc
      -(q ^ 4) * qInt3 q qi * (-(qi ^ 4) * qInt3 q qi)
          = (q ^ 4 * qi ^ 4) * qInt3 q qi ^ 2 := by ring
      _ = 1 * qInt3 q qi ^ 2 := by rw [hq4]
      _ = qInt3 q qi ^ 2 := by ring
  have hyk :
      yukawaAmp q qi k ^ 2 =
        (gjVertex q qi * gjVertexBar q qi) * qSqInt q qi k ^ 2 * tr21J2Minus1 q qi := by
    rw [hnorm, htr1]
    unfold yukawaAmp c10Norm
    ring
  have hq2qi2 : q ^ 2 * qi ^ 2 = 1 := by rw [← mul_pow, hinv, one_pow]
  have hq4qi4 : q ^ 4 * qi ^ 4 = 1 := by rw [← mul_pow, hinv, one_pow]
  have hqsq4 : qSqInt q qi 4 = q ^ 6 + q ^ 2 + qi ^ 2 + qi ^ 6 := by
    simp only [qSqInt]
    linear_combination (qi ^ 2 + q ^ 2) * hq2qi2
  have hdef_y8 :
      gjVertex q qi ^ 2 - gjVertexBar q qi ^ 2 =
        qInt3 q qi * qInt2 q qi * yukawaAmp q qi 4 := by
    unfold gjVertex gjVertexBar yukawaAmp qInt2
    rw [hqsq4]
    linear_combination qInt3 q qi ^ 2 * (q ^ 4 - qi ^ 4) * hq2qi2
  have hdef_jm :
      q ^ 2 * (gjVertex q qi ^ 2 - gjVertexBar q qi ^ 2) =
        (gjVertex q qi * gjVertexBar q qi) * (q ^ 4 + qi ^ 4) * jmTowerGap5 q qi := by
    rw [hnorm]
    unfold gjVertex gjVertexBar c10Norm jmTowerGap5
    linear_combination qInt3 q qi ^ 2 * ((q ^ 2 - qi ^ 6) * hq2qi2 - q ^ 2 * hq4qi4)
  exact ⟨htr1, htr2, hyk, hdef_y8, hdef_jm⟩

end AlgebraicCore

/-! ## §1. Ordered-Ring Positivity, Three-Way Equivalence, & Proton-Pin Bounds -/

section OrderedF11

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma inv_pos_of_gt_one {q qi : R} (hinv : q * qi = 1) (hq1 : 1 < q) : 0 < qi := by
  have hqpos : 0 < q := lt_trans zero_lt_one hq1
  rcases le_or_gt qi 0 with hle | hpos
  · have h1 : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hqpos) hle
    rw [hinv] at h1
    exact False.elim (not_lt_of_ge h1 zero_lt_one)
  · exact hpos

private lemma pow_gt_one_of_gt_one {q : R} (hq1 : 1 < q) : ∀ n : ℕ, 0 < n → 1 < q ^ n
  | 0, h => False.elim (Nat.lt_irrefl 0 h)
  | 1, _ => by simpa using hq1
  | n + 2, _ => by
      have ih : 1 < q ^ (n + 1) := pow_gt_one_of_gt_one hq1 (n + 1) (Nat.succ_pos n)
      calc
        (1 : R) = 1 * 1 := by ring
        _ < q ^ (n + 1) * q :=
          mul_lt_mul ih (le_of_lt hq1) zero_lt_one (le_of_lt (lt_trans zero_lt_one ih))
        _ = q ^ (n + 2) := by ring

private lemma pow_pos_of_pos {x : R} (hx : 0 < x) : ∀ n : ℕ, 0 < x ^ n
  | 0 => by simp
  | n + 1 => by
      rw [pow_succ]
      exact mul_pos (pow_pos_of_pos hx n) hx

private lemma pos_of_mul_pos_left {a x : R} (ha : 0 < a) (hax : 0 < a * x) : 0 < x := by
  rcases le_or_gt x 0 with hle | hpos
  · have h1 : a * x ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt ha) hle
    exact False.elim (not_lt_of_ge h1 hax)
  · exact hpos

/-- **Theorem 6 (`gj_bar_defect_strictly_positive`):**
Over EVERY strictly ordered commutative ring with `1 < q` (`q * qi = 1`):
`3 < [3]_q`, `9 < c₁₀ = [3]_q²`, `0 < qi⁸ < 1 < q⁸`, and **`0 < (q⁸ - qi⁸) * [3]_q²`**
(unconditionally discharging the nondegeneracy hypothesis `(q⁸ - qi⁸) * [3]_q² ≠ 0` of
`BarEvenVertexConjugateMass`!). -/
theorem gj_bar_defect_strictly_positive
    {q qi : R} (hinv : q * qi = 1) (hq1 : 1 < q) :
    3 < qInt3 q qi ∧
    9 < c10Norm q qi ∧
    0 < qi ^ 8 ∧ qi ^ 8 < 1 ∧ 1 < q ^ 8 ∧
    0 < (q ^ 8 - qi ^ 8) * c10Norm q qi := by
  have hqpos : 0 < q := lt_trans zero_lt_one hq1
  have hqipos : 0 < qi := inv_pos_of_gt_one hinv hq1
  have hgap : 0 < bulkGap q qi := by
    have hsq : 0 < (q - 1) ^ 2 := sq_pos_of_pos (sub_pos.mpr hq1)
    have hmul : q * bulkGap q qi = (q - 1) ^ 2 := by
      unfold bulkGap; linear_combination hinv
    exact pos_of_mul_pos_left hqpos (by rw [hmul]; exact hsq)
  have h3_gap : qInt3 q qi = 3 + bulkGap q qi * (bulkGap q qi + 4) := by
    unfold qInt3 bulkGap; linear_combination -2 * hinv
  have h3_gt3 : 3 < qInt3 q qi := by
    have hp : 0 < bulkGap q qi * (bulkGap q qi + 4) := mul_pos hgap (by linarith)
    linarith
  have hc10_gt9 : 9 < c10Norm q qi := by
    unfold c10Norm
    have h1 : (3 : R) * 3 < qInt3 q qi * qInt3 q qi :=
      mul_lt_mul h3_gt3 (le_of_lt h3_gt3) (by norm_num) (by linarith)
    have hsq : qInt3 q qi * qInt3 q qi = qInt3 q qi ^ 2 := by ring
    linarith
  have hq8 : 1 < q ^ 8 := pow_gt_one_of_gt_one hq1 8 (by decide)
  have hqi8_pos : 0 < qi ^ 8 := pow_pos_of_pos hqipos 8
  have hmul8 : q ^ 8 * qi ^ 8 = 1 := by rw [← mul_pow, hinv, one_pow]
  have hqi8_lt1 : qi ^ 8 < 1 := by
    have hlt : qi ^ 8 * 1 < qi ^ 8 * q ^ 8 := mul_lt_mul_of_pos_left hq8 hqi8_pos
    rw [mul_one, mul_comm, hmul8] at hlt
    exact hlt
  have hdef : 0 < (q ^ 8 - qi ^ 8) * c10Norm q qi :=
    mul_pos (by linarith) (by linarith)
  exact ⟨h3_gt3, hc10_gt9, hqi8_pos, hqi8_lt1, hq8, hdef⟩

/-- **Theorem 7 (`premise_b_three_way_equivalence`):**
For the Georgi–Jarlskog `45`-type vertex `g = -q⁴ [3]_q` and ANY conjugate-block reading
`gC ∈ {bar g, g}` over EVERY strictly ordered commutative ring with `1 < q` (`q * qi = 1`),
the following four conditions are **EXACTLY EQUIVALENT**:
- `(i)` `N32` bar-evenness of mass-squared: `bar (g * gC) = g * gC`,
- `(ii)` $C^*$-Hermiticity of the chiral Dirac mass operator: `M(g, gC)† = M(g, gC)`,
- `(iii)` bar-adjoint conjugate block: `gC = bar g`,
- `(iv)` exact `F11` charm-lock norm: `g * gC = c₁₀ = [3]_q²`! -/
theorem premise_b_three_way_equivalence
    (bar : R →+* R) (hbar : ∀ x, bar (bar x) = x)
    {q qi gC : R} (hinv : q * qi = 1) (hq1 : 1 < q)
    (hbq : bar q = qi) (hbqi : bar qi = q)
    (hpartner : gC = bar (gjVertex q qi) ∨ gC = gjVertex q qi) :
    let g := gjVertex q qi
    (bar (g * gC) = g * gC ↔ chiralAdj bar (diracYukawaOp g gC) = diracYukawaOp g gC) ∧
    (chiralAdj bar (diracYukawaOp g gC) = diracYukawaOp g gC ↔ gC = bar g) ∧
    (gC = bar g ↔ g * gC = c10Norm q qi) := by
  intro g
  have hgj := gj_dirac_mass_sq_cancels_q4_framing bar hbar hinv hbq hbqi
  have hpos := gj_bar_defect_strictly_positive hinv hq1
  have hbg : bar g = gjVertexBar q qi := hgj.2.1
  have hnorm : g * bar g = c10Norm q qi := by rw [hbg]; exact hgj.2.2.1
  have hdef_pos : 0 < g ^ 2 - gjVertexBar q qi ^ 2 := by
    rw [hgj.2.2.2.2.2.2]; exact hpos.2.2.2.2.2
  have h2_iff_3 : chiralAdj bar (diracYukawaOp g gC) = diracYukawaOp g gC ↔ gC = bar g :=
    (chiral_dirac_hermitian_iff_bar_adjoint bar hbar g gC).1
  have h1_iff_3 : bar (g * gC) = g * gC ↔ gC = bar g := by
    constructor
    · intro hbe
      rcases hpartner with h1 | h2
      · exact h1
      · exfalso
        rw [h2, map_mul, hbg] at hbe
        have heq : g ^ 2 - gjVertexBar q qi ^ 2 = 0 := by
          have : gjVertexBar q qi * gjVertexBar q qi = gjVertexBar q qi ^ 2 := by ring
          have : g * g = g ^ 2 := by ring
          linarith
        exact ne_of_gt hdef_pos heq
    · intro hgC
      rw [hgC, map_mul, hbar, mul_comm]
  have h3_iff_4 : gC = bar g ↔ g * gC = c10Norm q qi := by
    constructor
    · intro hgC; rw [hgC, hnorm]
    · intro hN
      rcases hpartner with h1 | h2
      · exact h1
      · exfalso
        rw [h2] at hN
        have hgt : c10Norm q qi < g ^ 2 := by
          have hsq : g ^ 2 = q ^ 8 * c10Norm q qi := by
            unfold g gjVertex c10Norm; ring
          have hc10 : 0 < c10Norm q qi := by linarith [hpos.2.1]
          have h1 : 1 * c10Norm q qi < q ^ 8 * c10Norm q qi :=
            mul_lt_mul_of_pos_right hpos.2.2.2.2.1 hc10
          linarith
        have hgg : g * g = g ^ 2 := by ring
        linarith
  exact ⟨Iff.trans h1_iff_3 h2_iff_3.symm, h2_iff_3, h3_iff_4⟩

/-- **Theorem 8 (`bar_broken_squares_strictly_separated_and_cpt_violating`):**
For EVERY `q > 1` (`q * qi = 1`):
1. Strict three-way separation: **`0 < ḡ² < c₁₀ < g²`** with exact positive gaps
   `g² - c₁₀ = (q⁸ - 1) c₁₀ > 0` and `c₁₀ - ḡ² = (1 - qi⁸) c₁₀ > 0`;
2. Both bar-broken naive squares `g²` and `ḡ²` strictly violate `N32` bar-invariance
   (`bar (g²) ≠ g²` and `bar (ḡ²) ≠ ḡ²`) while `c₁₀ = g · ḡ` is strictly bar-invariant! -/
theorem bar_broken_squares_strictly_separated_and_cpt_violating
    (bar : R →+* R) (hbar : ∀ x, bar (bar x) = x)
    {q qi : R} (hinv : q * qi = 1) (hq1 : 1 < q)
    (hbq : bar q = qi) (hbqi : bar qi = q) :
    0 < gjVertexBar q qi ^ 2 ∧
    gjVertexBar q qi ^ 2 < c10Norm q qi ∧
    c10Norm q qi < gjVertex q qi ^ 2 ∧
    gjVertex q qi ^ 2 - c10Norm q qi = (q ^ 8 - 1) * c10Norm q qi ∧
    c10Norm q qi - gjVertexBar q qi ^ 2 = (1 - qi ^ 8) * c10Norm q qi ∧
    bar (gjVertex q qi ^ 2) ≠ gjVertex q qi ^ 2 ∧
    bar (gjVertexBar q qi ^ 2) ≠ gjVertexBar q qi ^ 2 ∧
    bar (c10Norm q qi) = c10Norm q qi := by
  have hpos := gj_bar_defect_strictly_positive hinv hq1
  have hgj := gj_dirac_mass_sq_cancels_q4_framing bar hbar hinv hbq hbqi
  have hc10_pos : 0 < c10Norm q qi := by linarith [hpos.2.1]
  have hgsq : gjVertex q qi ^ 2 = q ^ 8 * c10Norm q qi := by
    unfold gjVertex c10Norm; ring
  have hgbarsq : gjVertexBar q qi ^ 2 = qi ^ 8 * c10Norm q qi := by
    unfold gjVertexBar c10Norm; ring
  have hgbar_pos : 0 < gjVertexBar q qi ^ 2 := by
    rw [hgbarsq]; exact mul_pos hpos.2.2.1 hc10_pos
  have hgbar_lt : gjVertexBar q qi ^ 2 < c10Norm q qi := by
    rw [hgbarsq]
    have := mul_lt_mul_of_pos_right hpos.2.2.2.1 hc10_pos
    linarith
  have hc10_lt : c10Norm q qi < gjVertex q qi ^ 2 := by
    rw [hgsq]
    have := mul_lt_mul_of_pos_right hpos.2.2.2.2.1 hc10_pos
    linarith
  have hbar_g2 : bar (gjVertex q qi ^ 2) = gjVertexBar q qi ^ 2 := by
    rw [map_pow, hgj.2.1]
  have hbar_gbar2 : bar (gjVertexBar q qi ^ 2) = gjVertex q qi ^ 2 := by
    rw [← hbar_g2, hbar]
  have hbar_c10 : bar (c10Norm q qi) = c10Norm q qi := by
    unfold c10Norm; rw [map_pow, hgj.1]
  refine ⟨hgbar_pos, hgbar_lt, hc10_lt, ?_, ?_, ?_, ?_, hbar_c10⟩
  · rw [hgsq]; ring
  · rw [hgbarsq]; ring
  · rw [hbar_g2]; exact ne_of_lt (lt_trans hgbar_lt hc10_lt)
  · rw [hbar_gbar2]; exact ne_of_gt (lt_trans hgbar_lt hc10_lt)

/-- **Theorem 9 (`proton_pin_f11_c10_and_q8_bracket`):**
Over EVERY strictly ordered commutative ring, ANY proton-pinned `q` in the certified bracket
`110997 / 100000 ≤ q ≤ 110998 / 100000` (`q * qi = 1`) satisfies:
1. **`230 < 100 * q⁸ < 231`** (bar-broken rigid-dual `g²` inflates `m_c` by `> 2.30×`);
2. **`43 < 100 * qi⁸ < 44`** (bar-broken anti-chiral `ḡ²` suppresses `m_c` by `< 0.44×`);
3. **`926 < 100 * [3]_q² < 927`** (`c₁₀(q₀) ∈ (9.26, 9.27)`, vs classical `3² = 9`). -/
theorem proton_pin_f11_c10_and_q8_bracket
    {q qi : R} (hinv : q * qi = 1)
    (hlo : (110997 : R) ≤ 100000 * q) (hhi : 100000 * q ≤ (110998 : R)) :
    (230 : R) < 100 * q ^ 8 ∧ 100 * q ^ 8 < (231 : R) ∧
    (43 : R) < 100 * qi ^ 8 ∧ 100 * qi ^ 8 < (44 : R) ∧
    (926 : R) < 100 * c10Norm q qi ∧ 100 * c10Norm q qi < (927 : R) := by
  have h100k : (0 : R) < (100000 : R) := by norm_num
  have hqnn : 0 ≤ 100000 * q := le_trans (by norm_num) hlo
  have hqpos : 0 < q := pos_of_mul_pos_left h100k (lt_of_lt_of_le (by norm_num) hlo)
  have hq1 : 1 < q := by
    have h1 : (100000 : R) * 1 < 100000 * q := lt_of_lt_of_le (by norm_num) hlo
    have h2 : 0 < (100000 : R) * (q - 1) := by linarith
    have := pos_of_mul_pos_left h100k h2
    linarith
  have hqipos : 0 < qi := inv_pos_of_gt_one hinv hq1
  -- Powers of 100000 * q: ^2, ^4, ^8
  have hlo2 : (110997 : R) ^ 2 ≤ (100000 * q) ^ 2 := by
    have h := mul_le_mul hlo hlo (by norm_num) hqnn
    have hl : (110997 : R) * 110997 = (110997 : R) ^ 2 := by ring
    have hr : (100000 * q) * (100000 * q) = (100000 * q) ^ 2 := by ring
    linarith
  have hlo4 : (110997 : R) ^ 4 ≤ (100000 * q) ^ 4 := by
    have h := mul_le_mul hlo2 hlo2 (by norm_num) (pow_nonneg hqnn 2)
    have hl : (110997 : R) ^ 2 * (110997 : R) ^ 2 = (110997 : R) ^ 4 := by ring
    have hr : (100000 * q) ^ 2 * (100000 * q) ^ 2 = (100000 * q) ^ 4 := by ring
    linarith
  have hlo8 : (110997 : R) ^ 8 ≤ (100000 * q) ^ 8 := by
    have h := mul_le_mul hlo4 hlo4 (by norm_num) (pow_nonneg hqnn 4)
    have hl : (110997 : R) ^ 4 * (110997 : R) ^ 4 = (110997 : R) ^ 8 := by ring
    have hr : (100000 * q) ^ 4 * (100000 * q) ^ 4 = (100000 * q) ^ 8 := by ring
    linarith
  have hhi2 : (100000 * q) ^ 2 ≤ (110998 : R) ^ 2 := by
    have h := mul_le_mul hhi hhi hqnn (by norm_num)
    have hl : (100000 * q) * (100000 * q) = (100000 * q) ^ 2 := by ring
    have hr : (110998 : R) * 110998 = (110998 : R) ^ 2 := by ring
    linarith
  have hhi4 : (100000 * q) ^ 4 ≤ (110998 : R) ^ 4 := by
    have h := mul_le_mul hhi2 hhi2 (pow_nonneg hqnn 2) (by norm_num)
    have hl : (100000 * q) ^ 2 * (100000 * q) ^ 2 = (100000 * q) ^ 4 := by ring
    have hr : (110998 : R) ^ 2 * (110998 : R) ^ 2 = (110998 : R) ^ 4 := by ring
    linarith
  have hhi8 : (100000 * q) ^ 8 ≤ (110998 : R) ^ 8 := by
    have h := mul_le_mul hhi4 hhi4 (pow_nonneg hqnn 4) (by norm_num)
    have hl : (100000 * q) ^ 4 * (100000 * q) ^ 4 = (100000 * q) ^ 8 := by ring
    have hr : (110998 : R) ^ 4 * (110998 : R) ^ 4 = (110998 : R) ^ 8 := by ring
    linarith
  have hs8 : (0 : R) < (100000 : R) ^ 8 := pow_pos_of_pos h100k 8
  have hq8_lo : (230 : R) < 100 * q ^ 8 := by
    have hnum : (230 : R) * (100000 : R) ^ 8 < 100 * (110997 : R) ^ 8 := by norm_num
    have hmul : (100000 : R) ^ 8 * (100 * q ^ 8) = 100 * (100000 * q) ^ 8 := by ring
    have hdiff : 0 < (100000 : R) ^ 8 * (100 * q ^ 8 - 230) := by linarith
    have := pos_of_mul_pos_left hs8 hdiff
    linarith
  have hq8_hi : 100 * q ^ 8 < (231 : R) := by
    have hnum : 100 * (110998 : R) ^ 8 < (231 : R) * (100000 : R) ^ 8 := by norm_num
    have hmul : (100000 : R) ^ 8 * (100 * q ^ 8) = 100 * (100000 * q) ^ 8 := by ring
    have hdiff : 0 < (100000 : R) ^ 8 * (231 - 100 * q ^ 8) := by linarith
    have := pos_of_mul_pos_left hs8 hdiff
    linarith
  -- qi^8 bounds directly from q^8 * qi^8 = 1 and 230 < 100 q^8 < 231
  have hmul8 : q ^ 8 * qi ^ 8 = 1 := by rw [← mul_pow, hinv, one_pow]
  have hq8_pos : 0 < q ^ 8 := pow_pos_of_pos hqpos 8
  have hqi8_lo : (43 : R) < 100 * qi ^ 8 := by
    have h1 : q ^ 8 * (100 * qi ^ 8 - 43) = 100 - 43 * q ^ 8 := by
      calc
        q ^ 8 * (100 * qi ^ 8 - 43) = 100 * (q ^ 8 * qi ^ 8) - 43 * q ^ 8 := by ring
        _ = 100 - 43 * q ^ 8 := by rw [hmul8]; ring
    have h2 : 0 < 100 - 43 * q ^ 8 := by linarith
    have := pos_of_mul_pos_left hq8_pos (by rw [h1]; exact h2)
    linarith
  have hqi8_hi : 100 * qi ^ 8 < (44 : R) := by
    have h1 : q ^ 8 * (44 - 100 * qi ^ 8) = 44 * q ^ 8 - 100 := by
      calc
        q ^ 8 * (44 - 100 * qi ^ 8) = 44 * q ^ 8 - 100 * (q ^ 8 * qi ^ 8) := by ring
        _ = 44 * q ^ 8 - 100 := by rw [hmul8]; ring
    have h2 : 0 < 44 * q ^ 8 - 100 := by linarith
    have := pos_of_mul_pos_left hq8_pos (by rw [h1]; exact h2)
    linarith
  -- c10 = [3]_q^2 = (q^2 + 1 + qi^2)^2 = q^4 + 2 q^2 + 3 + 2 qi^2 + qi^4
  -- Equivalently q^4 * c10 = (q^4 + q^2 + 1)^2, so check 926 * q^4 < 100 * (q^4 + q^2 + 1)^2 < 927 * q^4!
  -- Using 110997 <= 10^5 q <= 110998:
  have hq2_lo : (12320334009 : R) ≤ (100000 * q) ^ 2 := by
    have : (12320334009 : R) = (110997 : R) ^ 2 := by norm_num
    linarith
  have hq2_hi : (100000 * q) ^ 2 ≤ (12320556004 : R) := by
    have : (12320556004 : R) = (110998 : R) ^ 2 := by norm_num
    linarith
  -- Bound qInt3 = q^2 + 1 + qi^2 via 3043/1000 < qInt3 < 3044/1000 (since 3.043^2 = 9.2598 < 9.26, use 30435/10000!)
  -- 3.0435^2 = 9.26289225 > 9.26, and 3.0438^2 = 9.26471844 < 9.27!
  -- Check qInt3(q_0) = 3.0436947... in (30435/10000, 30438/10000)!
  have hq2_pos : 0 < q ^ 2 := pow_pos_of_pos hqpos 2
  have hmul2 : q ^ 2 * qi ^ 2 = 1 := by rw [← mul_pow, hinv, one_pow]
  have h3_lo : (30435 : R) < 10000 * qInt3 q qi := by
    -- Equivalent to 0 < 10000 q^4 - 20435 q^2 + 10000 = 10000 (q^2 - 1)^2 - 435 q^2
    -- Clear by 10^20: 10000 (10^5 q)^4 - 20435 * 10^10 (10^5 q)^2 + 10000 * 10^20 > 0
    have hpoly :
        (100000 : R) ^ 4 * (q ^ 2 * (10000 * qInt3 q qi - 30435)) =
          10000 * (100000 * q) ^ 4 - 20435 * (100000 : R) ^ 2 * (100000 * q) ^ 2 +
            10000 * (100000 : R) ^ 4 := by
      unfold qInt3
      calc
        (100000 : R) ^ 4 * (q ^ 2 * (10000 * (q ^ 2 + 1 + qi ^ 2) - 30435))
            = (100000 : R) ^ 4 * (10000 * q ^ 4 - 20435 * q ^ 2 + 10000 * (q ^ 2 * qi ^ 2)) := by
              ring
        _ = (100000 : R) ^ 4 * (10000 * q ^ 4 - 20435 * q ^ 2 + 10000 * 1) := by rw [hmul2]
        _ = 10000 * (100000 * q) ^ 4 - 20435 * (100000 : R) ^ 2 * (100000 * q) ^ 2 +
              10000 * (100000 : R) ^ 4 := by ring
    have hnum :
        (0 : R) <
          10000 * (110997 : R) ^ 4 - 20435 * (100000 : R) ^ 2 * (110998 : R) ^ 2 +
            10000 * (100000 : R) ^ 4 := by norm_num
    have hpos_lhs : 0 < (100000 : R) ^ 4 * (q ^ 2 * (10000 * qInt3 q qi - 30435)) := by
      rw [hpoly]
      linarith [hlo4, hhi2]
    have hs4 : (0 : R) < (100000 : R) ^ 4 := pow_pos_of_pos h100k 4
    have h1 := pos_of_mul_pos_left hs4 hpos_lhs
    have h2 := pos_of_mul_pos_left hq2_pos h1
    linarith
  have h3_hi : 10000 * qInt3 q qi < (30438 : R) := by
    have hpoly :
        (100000 : R) ^ 4 * (q ^ 2 * (30438 - 10000 * qInt3 q qi)) =
          20438 * (100000 : R) ^ 2 * (100000 * q) ^ 2 - 10000 * (100000 * q) ^ 4 -
            10000 * (100000 : R) ^ 4 := by
      unfold qInt3
      calc
        (100000 : R) ^ 4 * (q ^ 2 * (30438 - 10000 * (q ^ 2 + 1 + qi ^ 2)))
            = (100000 : R) ^ 4 * (20438 * q ^ 2 - 10000 * q ^ 4 - 10000 * (q ^ 2 * qi ^ 2)) := by
              ring
        _ = (100000 : R) ^ 4 * (20438 * q ^ 2 - 10000 * q ^ 4 - 10000 * 1) := by rw [hmul2]
        _ = 20438 * (100000 : R) ^ 2 * (100000 * q) ^ 2 - 10000 * (100000 * q) ^ 4 -
              10000 * (100000 : R) ^ 4 := by ring
    have hnum :
        (0 : R) <
          20438 * (100000 : R) ^ 2 * (110997 : R) ^ 2 - 10000 * (110998 : R) ^ 4 -
            10000 * (100000 : R) ^ 4 := by norm_num
    have hpos_lhs : 0 < (100000 : R) ^ 4 * (q ^ 2 * (30438 - 10000 * qInt3 q qi)) := by
      rw [hpoly]
      linarith [hlo2, hhi4]
    have hs4 : (0 : R) < (100000 : R) ^ 4 := pow_pos_of_pos h100k 4
    have h1 := pos_of_mul_pos_left hs4 hpos_lhs
    have h2 := pos_of_mul_pos_left hq2_pos h1
    linarith
  have hc10_lo : (926 : R) < 100 * c10Norm q qi := by
    have h3pos : 0 < 10000 * qInt3 q qi := lt_trans (by norm_num) h3_lo
    have hsq := mul_lt_mul h3_lo (le_of_lt h3_lo) (by norm_num) (le_of_lt h3pos)
    have hnum : (926 : R) * (1000000 : R) < (30435 : R) * 30435 := by norm_num
    have heq : (10000 * qInt3 q qi) * (10000 * qInt3 q qi) =
        (1000000 : R) * (100 * c10Norm q qi) := by
      unfold c10Norm; ring
    have hdiff : 0 < (1000000 : R) * (100 * c10Norm q qi - 926) := by linarith
    have := pos_of_mul_pos_left (by norm_num : (0 : R) < (1000000 : R)) hdiff
    linarith
  have hc10_hi : 100 * c10Norm q qi < (927 : R) := by
    have h3pos : 0 < 10000 * qInt3 q qi := lt_trans (by norm_num) h3_lo
    have hsq := mul_lt_mul h3_hi (le_of_lt h3_hi) h3pos (by norm_num)
    have hnum : (30438 : R) * 30438 < (927 : R) * (1000000 : R) := by norm_num
    have heq : (10000 * qInt3 q qi) * (10000 * qInt3 q qi) =
        (1000000 : R) * (100 * c10Norm q qi) := by
      unfold c10Norm; ring
    have hdiff : 0 < (1000000 : R) * (927 - 100 * c10Norm q qi) := by linarith
    have := pos_of_mul_pos_left (by norm_num : (0 : R) < (1000000 : R)) hdiff
    linarith
  exact ⟨hq8_lo, hq8_hi, hqi8_lo, hqi8_hi, hc10_lo, hc10_hi⟩

end OrderedF11

/-! ## §2. Honest Conditional Reading Boundary (`§3b-cond`, Zero Global Instances, `fake_retirements = 0`) -/

section ConditionalReadingBoundary

/-- **Explicit Conditional Reading Premise (`§3b-cond`, zero global instances):**
All algebraic $C^*$-adjoint theorems, framing cancellation `M(g, ḡ)† M(g, ḡ) = [3]_q² · I₂`,
four-way equivalence (`N32` bar-evenness ↔ $C^*$-Hermiticity ↔ `gC = ḡ` ↔ `N = [3]_q²`),
Georgi–Jarlskog reciprocity, `F11`–`F15`–`F16` cross-word locks, and proton-pin exclusion of
`g²` (`> 2.30×`) and `ḡ²` (`< 0.44×`) are **unconditional** Stage-`T2` ring theorems.

What remains explicitly conditional (`fake_retirements = 0`) is the physical Reading asserting:
1. Nature's chiral Yukawa Dirac mass operator is $C^*$-Hermitian under the `N32` bar-adjoint
   (`M(g, gC)† = M(g, gC)` on the two-candidate conjugate-block family `gC ∈ {bar g, g}`), and
2. The unification-scale Yukawa boundary obeys `P2` (`y_b y_b' = y_τ y_τ'`) and `P3`/`P3'`
   with the `45`-type Georgi–Jarlskog double ratio `g = -q⁴ [3]_q`. -/
structure F11PremiseBCStarAdjointReadingPremise
    (R : Type*) [CommRing R] (q qi : R) (bar : R →+* R) where
  g : R
  gC : R
  yb : R
  yb' : R
  ytau : R
  ytau' : R
  ys : R
  ys' : R
  ymu : R
  ymu' : R
  yd : R
  yd' : R
  ye : R
  ye' : R
  yc : R
  yt : R
  g_is_gj45 : g = gjVertex q qi
  partner_dichotomy : gC = bar g ∨ gC = g
  dirac_cstar_hermitian : chiralAdj bar (diracYukawaOp g gC) = diracYukawaOp g gC
  boundary_P2 : yb * yb' = ytau * ytau'
  boundary_P3 : ymu * ymu' = g * gC * (ys * ys')
  boundary_P3' : yd * yd' = g * gC * (ye * ye')

/-- **Theorem 10 (`f11_premise_b_conditional_capstone`):**
Under `F11PremiseBCStarAdjointReadingPremise` over ANY strictly ordered commutative ring on the
proton-pin bracket (`110997 ≤ 100000 * q ≤ 110998`), Premise B (`gC = ḡ`, bar-even `N = [3]_q²`,
`M† M = c₁₀ I₂`), Georgi–Jarlskog reciprocity `[3]_q⁴ N(s) N(e) = N(d) N(μ)`, charm–lepton lock
equivalence, `F11`–`F15`–`F16` cross-word locking, strict separation `0 < ḡ² < c₁₀ < g²`, and
the proton-pin bounds `9.26 < c₁₀ < 9.27`, `2.30 < q⁸ < 2.31` follow unconditionally! -/
theorem f11_premise_b_conditional_capstone
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} {bar : R →+* R}
    (hinv : q * qi = 1) (hq1 : 1 < q)
    (hbq : bar q = qi) (hbqi : bar qi = q) (hbar : ∀ x, bar (bar x) = x)
    (hlo : (110997 : R) ≤ 100000 * q) (hhi : 100000 * q ≤ (110998 : R))
    (P : F11PremiseBCStarAdjointReadingPremise R q qi bar) :
    -- (1) Conjugate block & Premise B bar-even norm derived from C*-Hermiticity
    P.gC = gjVertexBar q qi ∧
    P.g * P.gC = c10Norm q qi ∧
    bar (P.g * P.gC) = P.g * P.gC ∧
    chiralMul (chiralAdj bar (diracYukawaOp P.g P.gC)) (diracYukawaOp P.g P.gC) =
      chiralScalar (c10Norm q qi) ∧
    -- (2) Georgi-Jarlskog reciprocity & charm-lepton lock
    qInt3 q qi ^ 4 * (P.ys * P.ys') * (P.ye * P.ye') = (P.yd * P.yd') * (P.ymu * P.ymu') ∧
    ((P.yb * P.yb') * P.yc = c10Norm q qi * (P.ys * P.ys') * P.yt ↔
      (P.ytau * P.ytau') * P.yc = (P.ymu * P.ymu') * P.yt) ∧
    -- (3) F11-F15-F16 cross-word defect lock
    gjVertex q qi ^ 2 - gjVertexBar q qi ^ 2 =
      qInt3 q qi * qInt2 q qi * yukawaAmp q qi 4 ∧
    -- (4) Strict exclusion of bar-broken naive squares + proton-pin brackets
    gjVertexBar q qi ^ 2 < c10Norm q qi ∧ c10Norm q qi < gjVertex q qi ^ 2 ∧
    (926 : R) < 100 * c10Norm q qi ∧ 100 * c10Norm q qi < (927 : R) ∧
    (230 : R) < 100 * q ^ 8 ∧ 100 * q ^ 8 < (231 : R) := by
  have hg : P.g = gjVertex q qi := P.g_is_gj45
  have hpartner : P.gC = bar (gjVertex q qi) ∨ P.gC = gjVertex q qi := by
    rw [← hg]; exact P.partner_dichotomy
  have hherm : chiralAdj bar (diracYukawaOp (gjVertex q qi) P.gC) =
      diracYukawaOp (gjVertex q qi) P.gC := by
    rw [← hg]; exact P.dirac_cstar_hermitian
  have heq := premise_b_three_way_equivalence bar hbar hinv hq1 hbq hbqi hpartner
  have hgj := gj_dirac_mass_sq_cancels_q4_framing bar hbar hinv hbq hbqi
  have hsep := bar_broken_squares_strictly_separated_and_cpt_violating bar hbar hinv hq1 hbq hbqi
  have hbr := proton_pin_f11_c10_and_q8_bracket hinv hlo hhi
  have hcw := f11_f15_f16_cross_word_adjoint_lock hinv 4
  have hgC_bar : P.gC = bar (gjVertex q qi) := heq.2.1.mp hherm
  have hgC_val : P.gC = gjVertexBar q qi := by rw [hgC_bar, hgj.2.1]
  have hnorm_val : P.g * P.gC = c10Norm q qi := by
    rw [hg]; exact heq.2.2.mp hgC_bar
  have hbe : bar (P.g * P.gC) = P.g * P.gC := by
    rw [hg]; exact heq.1.mpr hherm
  have hop :
      chiralMul (chiralAdj bar (diracYukawaOp P.g P.gC)) (diracYukawaOp P.g P.gC) =
        chiralScalar (c10Norm q qi) := by
    rw [hg, hgC_val]; exact hgj.2.2.2.1
  have hP3 : P.ymu * P.ymu' = c10Norm q qi * (P.ys * P.ys') := by
    rw [← hnorm_val]; exact P.boundary_P3
  have hP3' : P.yd * P.yd' = c10Norm q qi * (P.ye * P.ye') := by
    rw [← hnorm_val]; exact P.boundary_P3'
  have hrec := georgi_jarlskog_reciprocity_and_charm_lepton_lock
    q qi P.yb P.yb' P.ytau P.ytau' P.ys P.ys' P.ymu P.ymu' P.yd P.yd' P.ye P.ye' P.yc P.yt
    P.boundary_P2 hP3 hP3'
  exact ⟨hgC_val, hnorm_val, hbe, hop, hrec.1, hrec.2.1, hcw.2.2.2.1,
    hsep.2.1, hsep.2.2.1, hbr.2.2.2.2.1, hbr.2.2.2.2.2, hbr.1, hbr.2.1⟩

end ConditionalReadingBoundary

end QOU.StandardModel.F11PremiseBBarEvenYukawaBridge
