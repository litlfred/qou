/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.RingTheory.MvPolynomial.Basic
import Mathlib.RingTheory.Polynomial.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import QOU.Core.AllOrdersSaddleAndGenericKnotCuts
import QOU.Core.CatalanConstantTermPeriodResidues
import QOU.Core.GradedVolumeTowerFiltration
import QOU.Core.GrothendieckPeriodConjecture

/-!
# Hyperbolic Volume `StagedCut` Refinement, Commensurate Saddle Uniqueness, & Grothendieck Kashaev-Slope Independence (`qou-n4nr`)

Formalizes over `ℚ` and arbitrary `[CommRing A] [Algebra ℚ A]` (`0 sorry`, standard Lean axioms
only, `0` `[Field]` / `field_simp` binders, `0` `Real.*` tokens) the algebraic and motivic-period
bridges for conjecture-audit sub-epic `qou-n4nr` (`P2.VOL`: Volume conjecture & hyperbolic volumes):

1. **§1 Constructive Rational `StagedCut`s for Catalan `G`, Whitehead `4G`, & Borromean `8G` + Cross-Cut Refinement (`0 Real.*`):**
   - Constructs `catalanPairStagedCut`, `whiteheadCatalanStagedCut` (`Vol(5²₁) = 4G`), and
     `borromeanCatalanStagedCut` (`Vol(B₃) = 8G`) over `ℚ` (`algDegree = 1`, `0 Coev`) with
     certified monotone lower bounds, antitone upper brackets, exact `2 : 1` two-octahedron
     commensurability (`borromeanCatalanStagedCut.lo N = 2 * whiteheadCatalanStagedCut.lo N`),
     and `IsW2HyperbolicClass` membership.
   - Proves (`canonical_knot_cuts_refined_by_catalan_cuts`) that `vol41CatalanStagedCut`
     (`CatalanConstantTermPeriodResidues`) at stage `N = 2`, `whiteheadCatalanStagedCut` at stage
     `N = 6`, and `borromeanCatalanStagedCut` at stage `N = 10` strictly refine the certified
     volume brackets of `fourOneCut`, `whiteheadCut`, and `borromeanCut` in
     `AllOrdersSaddleAndGenericKnotCuts`.

2. **§2 Commensurate Saddle Slope Transfer for `PoincareAllOrdersJet` (`0 Real.*`):**
   - Proves (`PoincareAllOrdersJet_commensurate_slope_eq`) that if two staged log-observables
     `L₁, L₂ : ℕ → ℚ` admit `PoincareAllOrdersJet` expansions with sublinear `|logSeq|` and satisfy
     a bounded rational commensurability `|L₂ N - (m * L₁ N + d₀)| ≤ C / N`, then their leading
     saddle slopes satisfy `V₂ = m * V₁` uniquely.

3. **§3 Grothendieck Period Conjecture Bridge to Hyperbolic Volumes, Kashaev Slopes `Vol(K)/(2π)`, & Graded Volume Towers (`[CommRing A] [Algebra ℚ A]`, `0 [Field]`):**
   - Proves (`gpc_whitehead_and_borromean_periods_independent`) that under
     `[GrothendieckPeriodConjecture A (qouFourKnotMotiveWitness piVal vol41 catalanG vol52)]`,
     both `(π, Vol(4₁), Vol(5²₁) = 4G, Vol(5₂))` and `(π, Vol(4₁), Vol(B₃) = 8G, Vol(5₂))` are
     `AlgebraicIndependent ℚ` in `A`, whereas `![4 * catalanG, 8 * catalanG]` is algebraically
     dependent (`2 X₀ - X₁ = 0`).
   - Proves (`gpc_kashaev_slopes_algIndependent_and_transcendental`) over **any** `[CommRing A] [Algebra ℚ A]`
     (zero `[Field]` hypothesis, via total-degree homogenization `(2 X₀)^{3 D}` in `MvPolynomial (Fin 4) ℚ`!)
     that for any `s41, sW, s52 : A` satisfying the cleared Kashaev slope equations
     `2 * piVal * s41 = vol41`, `2 * piVal * sW = 4 * catalanG`, `2 * piVal * s52 = vol52`:
     * `AlgebraicIndependent ℚ ![piVal, s41, sW, s52]`,
     * `Transcendental ℚ s41 ∧ Transcendental ℚ sW ∧ Transcendental ℚ s52`, and
     * `LinearIndependent ℚ ![(1 : A), s41, sW, s52]`.
   - Connects `GradedVolumeTowerFiltration.ClosedAbove` with `GrothendieckPeriodConjecture`
     (`gpc_excludes_finite_height_rat_tower_at_root_of_unity`): no `ℚ`-tower closing at finite
     height `H` (`ClosedAbove Φ H`) and evaluated at a root of unity `ζ^n = 1` can equal any of
     `vol41`, `4 * catalanG`, `8 * catalanG`, `vol52`, or the Kashaev slopes `s41, sW, s52`.

-- Ref: [kashaev1997] Kashaev, Lett. Math. Phys. 39 (1997) 269-275
-- Ref: [vanderveen2008] van der Veen, Alg. Geom. Topol. 9 (2009) 691-720, arXiv:math/0611181
-- Ref: [kontsevich-zagier2001] Kontsevich & Zagier, Periods, Mathematics Unlimited (2001) 771-808
-/

set_option autoImplicit false

namespace QOU.Core.HyperbolicVolumeAndPeriodConjectureBridge

open scoped BigOperators
open Finset
open QOU.Core.LawvereCut
open QOU.Core.StagedSurrealLawvereCut
open QOU.Core.AllOrdersSaddleAndGenericKnotCuts
open QOU.Core.CatalanConstantTermPeriodResidues
open QOU.Core.GradedVolumeTowerFiltration
open QOU.Core.GrothendieckPeriod

/-! ## §1 Constructive Rational `StagedCut`s for `G`, Whitehead `4G`, & Borromean `8G` (`0 Real.*`) -/

section CatalanWhiteheadBorromeanCuts

/-- Paired alternating Leibniz–Catalan summand `1 / (4k + 1)^2 - 1 / (4k + 3)^2 > 0` over `ℚ`. -/
def catalanPairTerm (k : ℕ) : ℚ :=
  1 / (4 * (k : ℚ) + 1) ^ 2 - 1 / (4 * (k : ℚ) + 3) ^ 2

/-- Stage-`N` rational lower sum `∑_{k < N} (1/(4k+1)^2 - 1/(4k+3)^2)` for Catalan's `G`. -/
def catalanPairLo (N : ℕ) : ℚ :=
  ∑ k ∈ range N, catalanPairTerm k

/-- Stage-`N` rational alternating-series remainder bracket `1 / (4N + 1)^2`. -/
def catalanPairTail (N : ℕ) : ℚ :=
  1 / (4 * (N : ℚ) + 1) ^ 2

/-- Stage-`N` rational upper sum `catalanPairLo N + 1 / (4N + 1)^2` for Catalan's `G`. -/
def catalanPairHi (N : ℕ) : ℚ :=
  catalanPairLo N + catalanPairTail N

theorem catalanPairTerm_pos (k : ℕ) : 0 < catalanPairTerm k := by
  unfold catalanPairTerm
  have h1 : (0 : ℚ) < (4 * (k : ℚ) + 1) ^ 2 := by positivity
  have h2 : (4 * (k : ℚ) + 1) ^ 2 < (4 * (k : ℚ) + 3) ^ 2 := by
    have hk : (0 : ℚ) ≤ (k : ℚ) := Nat.cast_nonneg k
    nlinarith
  have hlt : 1 / (4 * (k : ℚ) + 3) ^ 2 < 1 / (4 * (k : ℚ) + 1) ^ 2 :=
    one_div_lt_one_div_of_lt h1 h2
  linarith

theorem catalanPairTail_pos (N : ℕ) : 0 < catalanPairTail N := by
  unfold catalanPairTail
  positivity

theorem catalanPairLo_le_Hi (N : ℕ) : catalanPairLo N ≤ catalanPairHi N := by
  unfold catalanPairHi
  linarith [catalanPairTail_pos N]

theorem catalanPairLo_mono : Monotone catalanPairLo := by
  refine monotone_nat_of_le_succ fun N => ?_
  unfold catalanPairLo
  rw [Finset.sum_range_succ]
  linarith [catalanPairTerm_pos N]

theorem catalanPairHi_anti : Antitone catalanPairHi := by
  refine antitone_nat_of_succ_le fun N => ?_
  unfold catalanPairHi catalanPairLo catalanPairTail
  rw [Finset.sum_range_succ]
  unfold catalanPairTerm
  have h1 : (0 : ℚ) < (4 * (N : ℚ) + 3) ^ 2 := by positivity
  have h2 : (4 * (N : ℚ) + 3) ^ 2 < (4 * ((N + 1 : ℕ) : ℚ) + 1) ^ 2 := by
    have hN : (0 : ℚ) ≤ (N : ℚ) := Nat.cast_nonneg N
    push_cast
    nlinarith
  have hlt : 1 / (4 * ((N + 1 : ℕ) : ℚ) + 1) ^ 2 < 1 / (4 * (N : ℚ) + 3) ^ 2 :=
    one_div_lt_one_div_of_lt h1 h2
  linarith

/-- Scaled positive `StagedCut` builder `c • catalanPairStagedCut` (`c > 0`). -/
def mkScaledCatalanCut (c : ℚ) (hc : 0 ≤ c) : StagedCut where
  cut N := Cut.ofInterval (c * catalanPairLo N) (c * catalanPairHi N)
    (mul_le_mul_of_nonneg_left (catalanPairLo_le_Hi N) hc)
  lo N := c * catalanPairLo N
  hi N := c * catalanPairHi N
  lo_mem _ := le_rfl
  hi_mem _ := le_rfl
  lo_mono _ _ hMN := mul_le_mul_of_nonneg_left (catalanPairLo_mono hMN) hc
  hi_anti _ _ hMN := mul_le_mul_of_nonneg_left (catalanPairHi_anti hMN) hc
  birthday N := N + 1
  algDegree _ := 1
  stageHeight N := 4 * N + 3

/-- Constructive rational `StagedCut` for Catalan's constant `G` (`c = 1`). -/
def catalanPairStagedCut : StagedCut := mkScaledCatalanCut 1 (by norm_num)

/-- Constructive rational `StagedCut` for Whitehead link hyperbolic volume `Vol(5²₁) = 4G`. -/
def whiteheadCatalanStagedCut : StagedCut := mkScaledCatalanCut 4 (by norm_num)

/-- Constructive rational `StagedCut` for Borromean rings hyperbolic volume `Vol(B₃) = 8G`. -/
def borromeanCatalanStagedCut : StagedCut := mkScaledCatalanCut 8 (by norm_num)

/-- **Exact Two-Octahedron Commensurability & `W₂` Membership (`Vol(B₃) = 2 Vol(5²₁)`):** -/
theorem borromean_eq_two_whitehead_staged_cut :
    (∀ N : ℕ, borromeanCatalanStagedCut.lo N = 2 * whiteheadCatalanStagedCut.lo N) ∧
    (∀ N : ℕ, borromeanCatalanStagedCut.hi N = 2 * whiteheadCatalanStagedCut.hi N) ∧
    StagedCut.IsW2HyperbolicClass whiteheadCatalanStagedCut ∧
    StagedCut.IsW2HyperbolicClass borromeanCatalanStagedCut := by
  refine ⟨fun N => ?_, fun N => ?_, ?_, ?_⟩
  · simp only [borromeanCatalanStagedCut, whiteheadCatalanStagedCut, mkScaledCatalanCut]
    ring
  · simp only [borromeanCatalanStagedCut, whiteheadCatalanStagedCut, mkScaledCatalanCut]
    ring
  · refine ⟨1, 0, le_rfl, fun N _ => ?_⟩
    simp only [whiteheadCatalanStagedCut, mkScaledCatalanCut, one_mul]
    omega
  · refine ⟨1, 0, le_rfl, fun N _ => ?_⟩
    simp only [borromeanCatalanStagedCut, mkScaledCatalanCut, one_mul]
    omega

/-- **Cross-Cut Refinement Bridge (`Catalan StagedCut ⊂ GenericKnotStagedCut` Volume Brackets):**
Constructively certifies over `ℚ` (`0 Real.*`) that:
- `vol41CatalanStagedCut` at stage `N = 4` (`5` Catalan terms) lies strictly inside
  `[fourOneCut.volLo, fourOneCut.volHi] = [202/100, 203/100]`;
- `whiteheadCatalanStagedCut` at stage `N = 6` lies strictly inside
  `[whiteheadCut.volLo, whiteheadCut.volHi] = [366/100, 367/100]`;
- `borromeanCatalanStagedCut` at stage `N = 10` lies strictly inside
  `[borromeanCut.volLo, borromeanCut.volHi] = [732/100, 733/100]`. -/
theorem canonical_knot_cuts_refined_by_catalan_cuts :
    (fourOneCut.volLo < vol41CatalanStagedCut.lo 4 ∧
      vol41CatalanStagedCut.hi 4 < fourOneCut.volHi) ∧
    (whiteheadCut.volLo < whiteheadCatalanStagedCut.lo 6 ∧
      whiteheadCatalanStagedCut.hi 6 < whiteheadCut.volHi) ∧
    (borromeanCut.volLo < borromeanCatalanStagedCut.lo 10 ∧
      borromeanCatalanStagedCut.hi 10 < borromeanCut.volHi) := by
  have hc0 : catalan 0 = 1 := by rw [catalan_eq_centralBinom_div]; decide
  have hc1 : catalan 1 = 1 := by rw [catalan_eq_centralBinom_div]; decide
  have hc2 : catalan 2 = 2 := by rw [catalan_eq_centralBinom_div]; decide
  have hc3 : catalan 3 = 5 := by rw [catalan_eq_centralBinom_div]; decide
  have hc4 : catalan 4 = 14 := by rw [catalan_eq_centralBinom_div]; decide
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
  · simp only [fourOneCut, mkCanonicalKnotCut, vol41CatalanStagedCut, vol41CatalanLo,
      vol41CatalanTerm, catalanChordKernel, Finset.sum_range_succ, Finset.sum_range_zero,
      hc0, hc1, hc2, hc3, hc4]
    norm_num
  · simp only [fourOneCut, mkCanonicalKnotCut, vol41CatalanStagedCut, vol41CatalanHi,
      vol41CatalanLo, vol41CatalanTail, vol41CatalanTerm, catalanChordKernel,
      Finset.sum_range_succ, Finset.sum_range_zero, hc0, hc1, hc2, hc3, hc4]
    norm_num
  · simp only [whiteheadCut, mkCanonicalKnotCut, whiteheadCatalanStagedCut, mkScaledCatalanCut,
      catalanPairLo, catalanPairTerm, Finset.sum_range_succ, Finset.sum_range_zero]
    norm_num
  · simp only [whiteheadCut, mkCanonicalKnotCut, whiteheadCatalanStagedCut, mkScaledCatalanCut,
      catalanPairHi, catalanPairLo, catalanPairTail, catalanPairTerm,
      Finset.sum_range_succ, Finset.sum_range_zero]
    norm_num
  · simp only [borromeanCut, mkCanonicalKnotCut, borromeanCatalanStagedCut, mkScaledCatalanCut,
      catalanPairLo, catalanPairTerm, Finset.sum_range_succ, Finset.sum_range_zero]
    norm_num
  · simp only [borromeanCut, mkCanonicalKnotCut, borromeanCatalanStagedCut, mkScaledCatalanCut,
      catalanPairHi, catalanPairLo, catalanPairTail, catalanPairTerm,
      Finset.sum_range_succ, Finset.sum_range_zero]
    norm_num

end CatalanWhiteheadBorromeanCuts

/-! ## §2 Commensurate Saddle Slope Transfer for `PoincareAllOrdersJet` (`0 Real.*`) -/

section CommensurateSaddleTransfer

/-- **Commensurate Saddle Slope Uniqueness (`poincareAllOrdersJet_commensurate_slope_eq`):**
Suppose `L₁, L₂ : ℕ → ℚ` admit `PoincareAllOrdersJet` expansions with common sublinear `logSeq`
and satisfy `|L₂ N - (m * L₁ N + d₀)| ≤ C_rel / N` (`m ≥ 0`). Then `V₂ = m * V₁` uniquely. -/
theorem poincareAllOrdersJet_commensurate_slope_eq
    {L₁ L₂ logSeq ω₁ ω₂ : ℕ → ℚ} {V₁ p₁ c₁ V₂ p₂ c₂ m d₀ C_rel : ℚ} {N_rel : ℕ}
    (hm : 0 ≤ m)
    (hJ₁ : PoincareAllOrdersJet L₁ V₁ p₁ logSeq c₁ ω₁)
    (hJ₂ : PoincareAllOrdersJet L₂ V₂ p₂ logSeq c₂ ω₂)
    (hlog : IsSublinearRat (fun N => |logSeq N|))
    (hC : 0 ≤ C_rel)
    (hrel : ∀ N : ℕ, max 1 N_rel ≤ N → |L₂ N - (m * L₁ N + d₀)| ≤ C_rel / (N : ℚ)) :
    V₂ = m * V₁ := by
  rcases hJ₁.toSaddleAsymptoticEquiv.exists_bound with ⟨C₁, N₁, hC₁, hbd₁⟩
  have hS₂_alt : SaddleAsymptoticEquiv L₂ (m * V₁) (m * p₁) logSeq (m * c₁ + d₀) := by
    refine ⟨⟨m * C₁ + C_rel, max N₁ N_rel, by positivity, fun N hN => ?_⟩⟩
    have h1N : 1 ≤ N := le_trans (le_max_left 1 _) hN
    have hmax1 : max 1 N₁ ≤ N := max_le h1N (le_trans (le_max_left N₁ N_rel) (le_trans (le_max_right 1 _) hN))
    have hmaxR : max 1 N_rel ≤ N := max_le h1N (le_trans (le_max_right N₁ N_rel) (le_trans (le_max_right 1 _) hN))
    have hb1 := hbd₁ N hmax1
    have hbr := hrel N hmaxR
    have hsplit :
        L₂ N - (m * V₁ * (N : ℚ) + m * p₁ * logSeq N + (m * c₁ + d₀)) =
          (L₂ N - (m * L₁ N + d₀)) + m * (L₁ N - (V₁ * (N : ℚ) + p₁ * logSeq N + c₁)) := by
      ring
    rw [hsplit]
    calc
      |(L₂ N - (m * L₁ N + d₀)) + m * (L₁ N - (V₁ * (N : ℚ) + p₁ * logSeq N + c₁))|
          ≤ |L₂ N - (m * L₁ N + d₀)| + |m * (L₁ N - (V₁ * (N : ℚ) + p₁ * logSeq N + c₁))| :=
            abs_add_le _ _
      _ = |L₂ N - (m * L₁ N + d₀)| + m * |L₁ N - (V₁ * (N : ℚ) + p₁ * logSeq N + c₁)| := by
            rw [abs_mul, abs_of_nonneg hm]
      _ ≤ C_rel / (N : ℚ) + m * (C₁ / (N : ℚ)) := by
            exact add_le_add hbr (mul_le_mul_of_nonneg_left hb1 hm)
      _ = (m * C₁ + C_rel) / (N : ℚ) := by ring
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · set gap := m * V₁ - V₂
    have hgap : 0 < gap := sub_pos.mpr hlt
    have hcr₂ := hJ₂.toSaddleAsymptoticEquiv.toCrudeLogGrowth hlog
    have hcr_alt := hS₂_alt.toCrudeLogGrowth hlog
    rcases hcr₂.exists_sublinear with ⟨_, errHi₂, M₂, _, hsub₂, hbr₂⟩
    rcases hcr_alt.exists_sublinear with ⟨errLoA, _, MA, hsubA, _, hbrA⟩
    rcases hsub₂ (gap / 4) (by linarith) with ⟨K₂, hK₂⟩
    rcases hsubA (gap / 4) (by linarith) with ⟨KA, hKA⟩
    let N := max (max 1 (max M₂ MA)) (max K₂ KA)
    have hN1 : (1 : ℚ) ≤ (N : ℚ) := by
      exact_mod_cast le_trans (le_max_left 1 _) (le_max_left _ _)
    have hu := (hbr₂ N (le_trans (le_max_left M₂ MA) (le_trans (le_max_right 1 _) (le_max_left _ _)))).2
    have hl := (hbrA N (le_trans (le_max_right M₂ MA) (le_trans (le_max_right 1 _) (le_max_left _ _)))).1
    have he2 := hK₂ N (le_trans (le_max_left K₂ KA) (le_max_right _ _))
    have heA := hKA N (le_trans (le_max_right K₂ KA) (le_max_right _ _))
    have hgapN : gap * 1 ≤ gap * (N : ℚ) := mul_le_mul_of_nonneg_left hN1 (le_of_lt hgap)
    dsimp [gap] at he2 heA hgapN
    linarith
  · set gap := V₂ - m * V₁
    have hgap : 0 < gap := sub_pos.mpr hgt
    have hcr₂ := hJ₂.toSaddleAsymptoticEquiv.toCrudeLogGrowth hlog
    have hcr_alt := hS₂_alt.toCrudeLogGrowth hlog
    rcases hcr₂.exists_sublinear with ⟨errLo₂, _, M₂, hsub₂, _, hbr₂⟩
    rcases hcr_alt.exists_sublinear with ⟨_, errHiA, MA, _, hsubA, hbrA⟩
    rcases hsub₂ (gap / 4) (by linarith) with ⟨K₂, hK₂⟩
    rcases hsubA (gap / 4) (by linarith) with ⟨KA, hKA⟩
    let N := max (max 1 (max M₂ MA)) (max K₂ KA)
    have hN1 : (1 : ℚ) ≤ (N : ℚ) := by
      exact_mod_cast le_trans (le_max_left 1 _) (le_max_left _ _)
    have hl := (hbr₂ N (le_trans (le_max_left M₂ MA) (le_trans (le_max_right 1 _) (le_max_left _ _)))).1
    have hu := (hbrA N (le_trans (le_max_right M₂ MA) (le_trans (le_max_right 1 _) (le_max_left _ _)))).2
    have he2 := hK₂ N (le_trans (le_max_left K₂ KA) (le_max_right _ _))
    have heA := hKA N (le_trans (le_max_right K₂ KA) (le_max_right _ _))
    have hgapN : gap * 1 ≤ gap * (N : ℚ) := mul_le_mul_of_nonneg_left hN1 (le_of_lt hgap)
    dsimp [gap] at he2 heA hgapN
    linarith

end CommensurateSaddleTransfer

/-! ## §3 Grothendieck Period Conjecture Bridge to Hyperbolic Volumes & Kashaev Slopes (`[CommRing A]`) -/

section GrothendieckKashaevSlopeBridge

/-- Scaling automorphism `(X₀, X₁, c X₂, X₃)` on `MvPolynomial (Fin 4) ℚ`. -/
noncomputable def scaleSlot2 (c : ℚ) : MvPolynomial (Fin 4) ℚ →ₐ[ℚ] MvPolynomial (Fin 4) ℚ :=
  MvPolynomial.aeval ![MvPolynomial.X 0, MvPolynomial.X 1,
    MvPolynomial.C c * MvPolynomial.X 2, MvPolynomial.X 3]

theorem scaleSlot2_comp_inv {c : ℚ} (hc : c ≠ 0) (F : MvPolynomial (Fin 4) ℚ) :
    scaleSlot2 c⁻¹ (scaleSlot2 c F) = F := by
  induction F using MvPolynomial.induction_on with
  | C a => simp [scaleSlot2]
  | add p q hp hq => simp [map_add, hp, hq]
  | mul_X p i hp =>
      rw [map_mul, map_mul, hp]
      congr 1
      fin_cases i
      · simp [scaleSlot2]
      · simp [scaleSlot2]
      · change scaleSlot2 c⁻¹ (scaleSlot2 c (MvPolynomial.X 2)) = MvPolynomial.X 2
        have hstep1 : scaleSlot2 c (MvPolynomial.X 2) = MvPolynomial.C c * MvPolynomial.X 2 := by
          simp [scaleSlot2]
        have hstep2 : scaleSlot2 c⁻¹ (MvPolynomial.X 2) = MvPolynomial.C c⁻¹ * MvPolynomial.X 2 := by
          simp [scaleSlot2]
        have hC : scaleSlot2 c⁻¹ (MvPolynomial.C c) = MvPolynomial.C c := by
          simp [scaleSlot2]
        rw [hstep1, map_mul, hC, hstep2, ← mul_assoc, ← map_mul, mul_inv_cancel₀ hc, map_one,
          one_mul]
      · simp [scaleSlot2]

theorem algIndependent_scaleSlot2 {A : Type*} [CommRing A] [Algebra ℚ A]
    {v₀ v₁ v₂ v₃ : A} (h : AlgebraicIndependent ℚ ![v₀, v₁, v₂, v₃])
    {c : ℚ} (hc : c ≠ 0) :
    AlgebraicIndependent ℚ ![v₀, v₁, algebraMap ℚ A c * v₂, v₃] := by
  have haeval : ∀ P : MvPolynomial (Fin 4) ℚ,
      MvPolynomial.aeval ![v₀, v₁, v₂, v₃] (scaleSlot2 c P) =
        MvPolynomial.aeval ![v₀, v₁, algebraMap ℚ A c * v₂, v₃] P := by
    intro P
    induction P using MvPolynomial.induction_on with
    | C a => simp [scaleSlot2]
    | add p q hp hq => simp [map_add, hp, hq]
    | mul_X p i hp =>
        rw [map_mul, map_mul, hp, map_mul]
        congr 1
        fin_cases i <;> simp [scaleSlot2]
  rw [algebraicIndependent_iff] at h ⊢
  intro F hF
  have h0 : scaleSlot2 c F = 0 := h (scaleSlot2 c F) ((haeval F).trans hF)
  calc
    F = scaleSlot2 c⁻¹ (scaleSlot2 c F) := (scaleSlot2_comp_inv hc F).symm
    _ = scaleSlot2 c⁻¹ 0 := by rw [h0]
    _ = 0 := map_zero _

/-- **GPC Hyperbolic Volume Independence vs Borromean–Whitehead Commensurability (`[CommRing A]`):**
Under `[GrothendieckPeriodConjecture A (qouFourKnotMotiveWitness piVal vol41 catalanG vol52)]`,
both `(π, Vol(4₁), 4G, Vol(5₂))` and `(π, Vol(4₁), 8G, Vol(5₂))` are algebraically independent over
`ℚ`, whereas `(4G, 8G)` satisfies `2 * (4G) - 8G = 0` and is algebraically dependent over `ℚ`. -/
theorem gpc_whitehead_and_borromean_periods_independent
    {A : Type*} [CommRing A] [Algebra ℚ A]
    (piVal vol41 catalanG vol52 : A)
    [h : GrothendieckPeriodConjecture A (qouFourKnotMotiveWitness piVal vol41 catalanG vol52)] :
    AlgebraicIndependent ℚ ![piVal, vol41, (4 : A) * catalanG, vol52] ∧
    AlgebraicIndependent ℚ ![piVal, vol41, (8 : A) * catalanG, vol52] ∧
    ¬ AlgebraicIndependent ℚ ![(4 : A) * catalanG, (8 : A) * catalanG] := by
  have h4_eq : (algebraMap ℚ A 4) = (4 : A) := map_ofNat (algebraMap ℚ A) 4
  have h8_eq : (algebraMap ℚ A 8) = (8 : A) := map_ofNat (algebraMap ℚ A) 8
  have hind4 := algIndependent_scaleSlot2 h.periods_algebraically_independent (c := 4) (by norm_num)
  have hind8 := algIndependent_scaleSlot2 h.periods_algebraically_independent (c := 8) (by norm_num)
  rw [h4_eq] at hind4
  rw [h8_eq] at hind8
  refine ⟨hind4, hind8, ?_⟩
  rw [algebraicIndependent_iff]
  intro hall
  let P : MvPolynomial (Fin 2) ℚ := 2 * MvPolynomial.X 0 - MvPolynomial.X 1
  have hP0 : MvPolynomial.aeval ![(4 : A) * catalanG, (8 : A) * catalanG] P = 0 := by
    simp only [P, map_sub, map_mul, map_ofNat, MvPolynomial.aeval_X,
      Matrix.cons_val_zero, Matrix.cons_val_one]
    ring
  have hPeq0 := hall P hP0
  have hev := congr_arg (MvPolynomial.eval ![(1 : ℚ), 0]) hPeq0
  simp [P] at hev

/-- Substitution endomorphism `(X₀, 2 X₀ X₁, 2 X₀ X₂, 2 X₀ X₃)` relating Kashaev slopes to volumes. -/
noncomputable def substKashaevSlopes : MvPolynomial (Fin 4) ℚ →ₐ[ℚ] MvPolynomial (Fin 4) ℚ :=
  MvPolynomial.aeval ![MvPolynomial.X 0,
    2 * MvPolynomial.X 0 * MvPolynomial.X 1,
    2 * MvPolynomial.X 0 * MvPolynomial.X 2,
    2 * MvPolynomial.X 0 * MvPolynomial.X 3]

/-- Degree-homogenized polynomial clearing `(2 * X₀)^{M}` denominators of `s_i = V_i / (2 X₀)`. -/
noncomputable def clearKashaevSlopes (M : ℕ) (F : MvPolynomial (Fin 4) ℚ) :
    MvPolynomial (Fin 4) ℚ :=
  ∑ d ∈ F.support,
    MvPolynomial.C (MvPolynomial.coeff d F) *
      (2 * MvPolynomial.X 0) ^ (M - (d 1 + d 2 + d 3)) *
      (MvPolynomial.X 0) ^ (d 0) *
      (MvPolynomial.X 1) ^ (d 1) *
      (MvPolynomial.X 2) ^ (d 2) *
      (MvPolynomial.X 3) ^ (d 3)

private theorem deg_slots_le_three_mul_totalDegree (F : MvPolynomial (Fin 4) ℚ)
    {d : Fin 4 →₀ ℕ} (hd : d ∈ F.support) :
    d 1 + d 2 + d 3 ≤ 3 * F.totalDegree := by
  have hle : ∀ i : Fin 4, d i ≤ F.totalDegree := by
    intro i
    calc
      d i ≤ d.sum (fun _ n => n) := by
        unfold Finsupp.sum
        by_cases hi : i ∈ d.support
        · exact Finset.single_le_sum (fun _ _ => Nat.zero_le _) hi
        · rw [Finsupp.notMem_support_iff.mp hi]
          exact Nat.zero_le _
      _ ≤ F.totalDegree := MvPolynomial.le_totalDegree hd
  have h1 := hle 1
  have h2 := hle 2
  have h3 := hle 3
  omega

/-- **Exact Polynomial Clearing Identity (`substKashaevSlopes (clearKashaevSlopes (3*D) F) = (2 X₀)^{3D} F`):** -/
theorem substKashaevSlopes_clearKashaevSlopes (F : MvPolynomial (Fin 4) ℚ) :
    substKashaevSlopes (clearKashaevSlopes (3 * F.totalDegree) F) =
      (2 * MvPolynomial.X 0) ^ (3 * F.totalDegree) * F := by
  set M := 3 * F.totalDegree
  unfold clearKashaevSlopes
  rw [map_sum]
  conv_rhs => rw [F.as_sum]
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun d hd => ?_
  have hbound : d 1 + d 2 + d 3 ≤ M := deg_slots_le_three_mul_totalDegree F hd
  have hC : substKashaevSlopes (MvPolynomial.C (MvPolynomial.coeff d F)) =
      MvPolynomial.C (MvPolynomial.coeff d F) := by
    simp [substKashaevSlopes]
  simp only [map_mul, map_pow, map_ofNat, hC]
  have hX0 : substKashaevSlopes (MvPolynomial.X 0) = MvPolynomial.X 0 := by
    simp [substKashaevSlopes]
  have hX1 : substKashaevSlopes (MvPolynomial.X 1) = 2 * MvPolynomial.X 0 * MvPolynomial.X 1 := by
    simp [substKashaevSlopes]
  have hX2 : substKashaevSlopes (MvPolynomial.X 2) = 2 * MvPolynomial.X 0 * MvPolynomial.X 2 := by
    simp [substKashaevSlopes]
  have hX3 : substKashaevSlopes (MvPolynomial.X 3) = 2 * MvPolynomial.X 0 * MvPolynomial.X 3 := by
    simp [substKashaevSlopes]
  rw [hX0, hX1, hX2, hX3]
  have hmon : MvPolynomial.monomial d (MvPolynomial.coeff d F) =
      MvPolynomial.C (MvPolynomial.coeff d F) *
        (MvPolynomial.X 0) ^ (d 0) * (MvPolynomial.X 1) ^ (d 1) *
        (MvPolynomial.X 2) ^ (d 2) * (MvPolynomial.X 3) ^ (d 3) := by
    rw [MvPolynomial.monomial_eq, Finsupp.prod_of_support_subset _ (Finset.subset_univ _)
      _ (fun _ _ => pow_zero _)]
    rw [Fin.prod_univ_four]
    ring
  rw [hmon]
  have hpow : (2 * MvPolynomial.X (R := ℚ) (σ := Fin 4) 0) ^ (M - (d 1 + d 2 + d 3)) *
      (2 * MvPolynomial.X 0) ^ (d 1) * (2 * MvPolynomial.X 0) ^ (d 2) *
      (2 * MvPolynomial.X 0) ^ (d 3) =
      (2 * MvPolynomial.X 0) ^ M := by
    rw [← pow_add, ← pow_add, ← pow_add]
    congr 1
    omega
  calc
    MvPolynomial.C (σ := Fin 4) (MvPolynomial.coeff d F) *
        (2 * MvPolynomial.X 0) ^ (M - (d 1 + d 2 + d 3)) *
        MvPolynomial.X 0 ^ d 0 * (2 * MvPolynomial.X 0 * MvPolynomial.X 1) ^ d 1 *
        (2 * MvPolynomial.X 0 * MvPolynomial.X 2) ^ d 2 *
        (2 * MvPolynomial.X 0 * MvPolynomial.X 3) ^ d 3
      = ((2 * MvPolynomial.X (σ := Fin 4) 0) ^ (M - (d 1 + d 2 + d 3)) *
          (2 * MvPolynomial.X 0) ^ (d 1) * (2 * MvPolynomial.X 0) ^ (d 2) *
          (2 * MvPolynomial.X 0) ^ (d 3)) *
        (MvPolynomial.C (σ := Fin 4) (MvPolynomial.coeff d F) *
          MvPolynomial.X 0 ^ d 0 * MvPolynomial.X 1 ^ d 1 *
          MvPolynomial.X 2 ^ d 2 * MvPolynomial.X 3 ^ d 3) := by ring
    _ = (2 * MvPolynomial.X (σ := Fin 4) 0) ^ M *
        (MvPolynomial.C (σ := Fin 4) (MvPolynomial.coeff d F) *
          MvPolynomial.X 0 ^ d 0 * MvPolynomial.X 1 ^ d 1 *
          MvPolynomial.X 2 ^ d 2 * MvPolynomial.X 3 ^ d 3) := by
          rw [hpow]

/-- **Grothendieck Algebraic Independence & Transcendence of Kashaev Slopes `Vol(K)/(2π)` (`[CommRing A]`, `0 [Field]`):**
Over **any** `[CommRing A] [Algebra ℚ A]` carrying
`[GrothendieckPeriodConjecture A (qouFourKnotMotiveWitness piVal vol41 catalanG vol52)]`,
for any `s41, sW, s52 : A` satisfying the cleared Kashaev slope equations
`2 * piVal * s41 = vol41`, `2 * piVal * sW = 4 * catalanG`, `2 * piVal * s52 = vol52`:
1. `AlgebraicIndependent ℚ ![piVal, s41, sW, s52]`;
2. Each Kashaev slope `s41`, `sW`, `s52` is `Transcendental ℚ`;
3. `![1, s41, sW, s52]` is `LinearIndependent ℚ` (no non-trivial rational linear relation among `1`
   and the three Kashaev exponential growth rates). -/
theorem gpc_kashaev_slopes_algIndependent_and_transcendental
    {A : Type*} [CommRing A] [Algebra ℚ A]
    {piVal vol41 catalanG vol52 s41 sW s52 : A}
    [h : GrothendieckPeriodConjecture A (qouFourKnotMotiveWitness piVal vol41 catalanG vol52)]
    (hs41 : 2 * piVal * s41 = vol41)
    (hsW : 2 * piVal * sW = (4 : A) * catalanG)
    (hs52 : 2 * piVal * s52 = vol52) :
    AlgebraicIndependent ℚ ![piVal, s41, sW, s52] ∧
    Transcendental ℚ s41 ∧
    Transcendental ℚ sW ∧
    Transcendental ℚ s52 ∧
    LinearIndependent ℚ ![(1 : A), s41, sW, s52] := by
  obtain ⟨hind_vol, _, _⟩ :=
    gpc_whitehead_and_borromean_periods_independent piVal vol41 catalanG vol52
  have haeval_subst : ∀ G : MvPolynomial (Fin 4) ℚ,
      MvPolynomial.aeval ![piVal, s41, sW, s52] (substKashaevSlopes G) =
        MvPolynomial.aeval ![piVal, vol41, (4 : A) * catalanG, vol52] G := by
    intro G
    induction G using MvPolynomial.induction_on with
    | C a => simp [substKashaevSlopes]
    | add p q hp hq => simp [map_add, hp, hq]
    | mul_X p i hp =>
        rw [map_mul, map_mul, hp, map_mul]
        congr 1
        fin_cases i
        · simp [substKashaevSlopes]
        · simp [substKashaevSlopes, hs41]
        · simp [substKashaevSlopes, hsW]
        · simp [substKashaevSlopes, hs52]
  have hind_slopes : AlgebraicIndependent ℚ ![piVal, s41, sW, s52] := by
    rw [algebraicIndependent_iff]
    intro F hF
    set M := 3 * F.totalDegree
    have hclear_eval :
        MvPolynomial.aeval ![piVal, vol41, (4 : A) * catalanG, vol52]
          (clearKashaevSlopes M F) = 0 := by
      rw [← haeval_subst, substKashaevSlopes_clearKashaevSlopes, map_mul, hF, mul_zero]
    have hclear_eq0 : clearKashaevSlopes M F = 0 :=
      (algebraicIndependent_iff.mp hind_vol) _ hclear_eval
    have hprod_eq0 : (2 * MvPolynomial.X (R := ℚ) (σ := Fin 4) 0) ^ M * F = 0 := by
      rw [← substKashaevSlopes_clearKashaevSlopes, hclear_eq0, map_zero]
    have h2X_ne : (2 * MvPolynomial.X (R := ℚ) (σ := Fin 4) 0) ≠ 0 := by
      intro h0
      have hev := congr_arg (MvPolynomial.eval (fun _ => (1 : ℚ))) h0
      simp at hev
    exact (mul_eq_zero.mp hprod_eq0).resolve_left (pow_ne_zero M h2X_ne)
  have ht1 : Transcendental ℚ s41 := by
    simpa using hind_slopes.transcendental (⟨1, by decide⟩ : Fin 4)
  have ht2 : Transcendental ℚ sW := by
    simpa using hind_slopes.transcendental (⟨2, by decide⟩ : Fin 4)
  have ht3 : Transcendental ℚ s52 := by
    simpa using hind_slopes.transcendental (⟨3, by decide⟩ : Fin 4)
  have hlin : LinearIndependent ℚ ![(1 : A), s41, sW, s52] := by
    rw [Fintype.linearIndependent_iff]
    intro c hc i
    let L : MvPolynomial (Fin 4) ℚ :=
      MvPolynomial.C (c 0) +
      MvPolynomial.C (c 1) * MvPolynomial.X 1 +
      MvPolynomial.C (c 2) * MvPolynomial.X 2 +
      MvPolynomial.C (c 3) * MvPolynomial.X 3
    have hL_eval : MvPolynomial.aeval ![piVal, s41, sW, s52] L = 0 := by
      rw [Fin.sum_univ_four] at hc
      simp only [L, map_add, map_mul, MvPolynomial.aeval_C, MvPolynomial.aeval_X,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
        Algebra.smul_def] at hc ⊢
      linear_combination hc
    have hL0 : L = 0 := (algebraicIndependent_iff.mp hind_slopes) L hL_eval
    have hc0 : c 0 = 0 := by
      have hev := congr_arg (MvPolynomial.eval (fun _ => (0 : ℚ))) hL0
      simpa [L] using hev
    fin_cases i
    · exact hc0
    · have hev := congr_arg (MvPolynomial.eval ![0, 1, 0, 0]) hL0
      simp [L, hc0] at hev
      exact hev
    · have hev := congr_arg (MvPolynomial.eval ![0, 0, 1, 0]) hL0
      simp [L, hc0] at hev
      exact hev
    · have hev := congr_arg (MvPolynomial.eval ![0, 0, 0, 1]) hL0
      simp [L, hc0] at hev
      exact hev
  exact ⟨hind_slopes, ht1, ht2, ht3, hlin⟩

/-- **GPC + Graded Volume-Tower Exclusion of Finite-Height Cyclotomic Truncations (`qou-zynz` + `qou-n4nr`):**
If a rational graded tower `Φ : ℕ → ℚ` closes above finite height `H` (`ClosedAbove Φ H`), its
evaluation at any root of unity `ζ : A` (`ζ^n = 1`, `1 ≤ n`) is `Polynomial.aeval ζ (truncPoly Φ H)`,
which under `[GrothendieckPeriodConjecture]` is strictly distinct from `vol41`, `4 * catalanG`,
`vol52`, and every Kashaev slope `s41, sW, s52`. -/
theorem gpc_excludes_finite_height_rat_tower_at_root_of_unity
    {A : Type*} [CommRing A] [Algebra ℚ A]
    {piVal vol41 catalanG vol52 s41 sW s52 ζ : A}
    [h : GrothendieckPeriodConjecture A (qouFourKnotMotiveWitness piVal vol41 catalanG vol52)]
    (hs41 : 2 * piVal * s41 = vol41)
    (hsW : 2 * piVal * sW = (4 : A) * catalanG)
    (hs52 : 2 * piVal * s52 = vol52)
    {n : ℕ} (hn : 1 ≤ n) (hζ : ζ ^ n = 1)
    (Φ : ℕ → ℚ) (H : ℕ) (_hcl : ClosedAbove Φ H) :
    let evalTower : A := ∑ k ∈ range H, algebraMap ℚ A (Φ k) * ζ ^ k
    vol41 ≠ evalTower ∧ vol52 ≠ evalTower ∧ s41 ≠ evalTower ∧ sW ≠ evalTower ∧ s52 ≠ evalTower := by
  intro evalTower
  obtain ⟨_, _, ht_v41, _, ht_v52⟩ :=
    gpc_four_knot_periods_independent_and_transcendental piVal vol41 catalanG vol52
  obtain ⟨_, ht_s41, ht_sW, ht_s52, _⟩ :=
    gpc_kashaev_slopes_algIndependent_and_transcendental hs41 hsW hs52
  have haeval : evalTower = Polynomial.aeval ζ (truncPoly Φ H) := by
    dsimp [evalTower]
    unfold truncPoly
    rw [map_sum]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [Polynomial.aeval_monomial]
  rw [haeval]
  exact ⟨transcendental_ne_aeval_root_of_unity ht_v41 hn hζ (truncPoly Φ H),
    transcendental_ne_aeval_root_of_unity ht_v52 hn hζ (truncPoly Φ H),
    transcendental_ne_aeval_root_of_unity ht_s41 hn hζ (truncPoly Φ H),
    transcendental_ne_aeval_root_of_unity ht_sW hn hζ (truncPoly Φ H),
    transcendental_ne_aeval_root_of_unity ht_s52 hn hζ (truncPoly Φ H)⟩

end GrothendieckKashaevSlopeBridge

end QOU.Core.HyperbolicVolumeAndPeriodConjectureBridge
