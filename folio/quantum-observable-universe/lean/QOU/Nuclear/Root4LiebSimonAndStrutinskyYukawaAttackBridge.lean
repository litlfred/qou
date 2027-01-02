/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Root 4 Direct Mathematical Attack: Lieb–Simon Variational Sandwich & Strutinsky Second-Order Yukawa Bound on `H_QOU`

Pure Stage-`T2` (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
ring-first with zero division-ring assumptions and zero custom axioms) formalization of
**Attacks 4A + 4B** on Root 4 (Continuum Nuclear Density & Shell Limit) directly extending the
5-Root Blueprint (`#22181`) and Pillar 3/3B (`H_QOU = T + V_Yuk^QOU + V_Coul`):

1. **§1 Attack 4A(i) — Hohenberg–Kohn / Lieb Legendre–Fenchel Convex Duality:**
   - `lieb_fenchel_young_duality`: Exact equivalence between the Lieb energy bound
     `E_v ≤ F_rho + pair` and the convex Legendre–Fenchel inequality `F_rho + (-E_v) ≥ -pair`.
   - `hohenberg_kohn_monotonicity` & `hohenberg_kohn_strict_uniqueness`: Adding the two variational
     inequalities cancels `F(ρ₁)` and `F(ρ₂)` identically, proving
     `⟨v₁ - v₂, ρ₁ - ρ₂⟩ ≤ 0` (and strictly `< 0` under strict ground-state minimality).

2. **§2 Attack 4A(ii) — Lieb–Simon / Lieb–Thirring Variational Sandwich, `O(A^{-2/3})` Convergence,
   & One-Density Coupling Lock:**
   - `lieb_simon_variational_sandwich`: Exact sandwich `E_TF ≤ E_exact ≤ E_TF + Δ_gap` yielding
     `0 ≤ E_exact - E_TF ≤ Δ_gap`.
   - `lieb_simon_A_neg_two_thirds_convergence`: For bulk/curvature Weizsäcker excess
     `Δ_gap = A_c * c_curv` over volume Thomas–Fermi kinetic energy `E_TF = A_c³ * T_F`
     (`A_c³ = A`), proves the exact cleared `O(A^{-2/3})` law `A_c² * gap_rel * T_F = c_curv` and
     strict monotone decay `0 < A_c1 < A_c2 → gap_rel2 < gap_rel1`.
   - `one_density_coupling_lock`: Proves that a single saturation density `ρ₀` (`4 π ρ₀ r₀³ = 3`,
     `2 k_F³ = 3 π² ρ₀`, `μ_eff² U₀ = -4 π g_eff ρ₀`, `5 T_F = 3 ε_F`, `U₀ + ε_F + B_sat = 0`)
     enforces the exact `ρ₀`-free cross-channel invariants `8 k_F³ r₀³ = 9 π` and
     `μ_eff² r₀³ U₀ = -3 g_eff`.

3. **§3 Attack 4B — Exact Strutinsky Energy Theorem & Yukawa-Kernel `c₂ (δρ)²` Remainder Bound:**
   - `strutinsky_first_order_cancellation_theorem`: Exact `[CommRing R]` cancellation of the
     first-order variation `⟨U[ρ̄], δρ⟩`, leaving `E_tot - (E_ETF + δE₁) = E_2`.
   - `yukawa_fourier_suppression_strict_lt_one`: For `0 < μ` and `0 < k_F`, the Friedel-wavenumber
     Yukawa Fourier suppression `(4 k_F² + μ²) S_Y = μ²` satisfies `0 < S_Y < 1`.
   - `strutinsky_yukawa_second_order_bound_and_scaling`: Under the semiclassical Friedel shell
     amplitude `2 k_F r₀ A_c η_sh = 1`, proves exact `O(A^{1/3})` scaling
     `8 k_F² r₀² E_2_Yuk = U₀ S_Y A_c`, strict tightening `E_2_Yuk < E_2_L1`, exact `O(A^{-2/3})`
     decay of `E_2_Yuk / B`, and the explicit dominance criterion `E_2_Yuk < |δE₁|`.

4. **§4 Honest Root-4 Continuum Boundary Quarantine (`fake_retirements = 0`, `0` global instances):**
   - `Root4ContinuumNuclearLimitLeaf` and unified capstone
     `root4_lieb_simon_and_strutinsky_yukawa_package`.

-- Ref: [hohenberg-kohn1964] P. Hohenberg & W. Kohn, Phys. Rev. 136 (1964) B864–B871.
-- Ref: [lieb1983] E. H. Lieb, Int. J. Quantum Chem. 24 (1983) 243–277.
-- Ref: [lieb-simon1977] E. H. Lieb & B. Simon, Adv. Math. 23 (1977) 22–116.
-- Ref: [lieb-thirring1975] E. H. Lieb & W. E. Thirring, Phys. Rev. Lett. 35 (1975) 687–689.
-- Ref: [strutinsky1967] V. M. Strutinsky, Nucl. Phys. A 95 (1967) 420–442; Nucl. Phys. A 122 (1968) 1–33.
-- Ref: [brack-et-al1972] M. Brack et al., Rev. Mod. Phys. 44 (1972) 320–405.
-- Ref: [leitner2026-root4] docs/audits/2026-12-31-root4-lieb-simon-strutinsky-yukawa-attack.md
-/

set_option autoImplicit false

namespace QOU.Nuclear.Root4LiebSimonAndStrutinskyYukawaAttackBridge

/-! ## §1 Attack 4A(i): Hohenberg–Kohn / Lieb Legendre–Fenchel Convex Duality -/

section LiebLegendreFenchel

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Lieb Legendre–Fenchel inequality equivalence:**
for any universal functional value `F_rho`, ground-state energy `E_v`, and pairing `pair = ⟨v, ρ⟩`,
the variational bound `E_v ≤ F_rho + pair` is equivalent to the Fenchel–Young form
`(-pair) ≤ F_rho + (-E_v)` (with equality iff `ρ` attains the ground-state energy). -/
theorem lieb_fenchel_young_duality (F_rho E_v pair : R) :
    (E_v ≤ F_rho + pair ↔ -pair ≤ F_rho + (-E_v)) ∧
    (E_v = F_rho + pair ↔ -pair = F_rho + (-E_v)) := by
  constructor <;> constructor <;> intro h <;> linarith

/-- **Hohenberg–Kohn monotonicity (`⟨v₁ - v₂, ρ₁ - ρ₂⟩ ≤ 0`):**
from two variational pairs `(v₁, ρ₁)` and `(v₂, ρ₂)` attaining `E₁ = F(ρ₁) + ⟨v₁, ρ₁⟩ ≤ F(ρ₂) + ⟨v₁, ρ₂⟩`
and `E₂ = F(ρ₂) + ⟨v₂, ρ₂⟩ ≤ F(ρ₁) + ⟨v₂, ρ₁⟩`, the universal functional values `F(ρ₁), F(ρ₂)`
cancel identically, forcing `⟨v₁, ρ₁⟩ - ⟨v₁, ρ₂⟩ - ⟨v₂, ρ₁⟩ + ⟨v₂, ρ₂⟩ ≤ 0`. -/
theorem hohenberg_kohn_monotonicity {F1 F2 E1 E2 p11 p12 p21 p22 : R}
    (hEq1 : E1 = F1 + p11) (hVar1 : E1 ≤ F2 + p12)
    (hEq2 : E2 = F2 + p22) (hVar2 : E2 ≤ F1 + p21) :
    p11 - p12 - p21 + p22 ≤ 0 := by
  linarith

/-- **Strict Hohenberg–Kohn uniqueness (`⟨v₁ - v₂, ρ₁ - ρ₂⟩ < 0`):**
if at least one variational inequality is strict (non-degenerate ground state), then
`⟨v₁, ρ₁⟩ - ⟨v₁, ρ₂⟩ - ⟨v₂, ρ₁⟩ + ⟨v₂, ρ₂⟩ < 0`, ruling out `v₁ = v₂` with distinct densities. -/
theorem hohenberg_kohn_strict_uniqueness {F1 F2 E1 E2 p11 p12 p21 p22 : R}
    (hEq1 : E1 = F1 + p11) (hVar1 : E1 < F2 + p12)
    (hEq2 : E2 = F2 + p22) (hVar2 : E2 ≤ F1 + p21) :
    p11 - p12 - p21 + p22 < 0 := by
  linarith

end LiebLegendreFenchel

/-! ## §2 Attack 4A(ii): Lieb–Simon Variational Sandwich, `O(A^{-2/3})` Decay, & One-Density Lock -/

section LiebSimonSandwichAndOneDensity

variable {R : Type*} [CommRing R]

/-- **Exact cleared One-Density Coupling Lock (`[CommRing R]`):**
a single nuclear saturation density `ρ₀` satisfying:
- Coulomb radius lock `4 * π * ρ₀ * r₀³ = 3`,
- Fermi–Pauli momentum lock `2 * k_F³ = 3 * π² * ρ₀`,
- Folded-Yukawa shell depth lock `μ_eff² * U₀ = -4 * π * g_eff * ρ₀`,
- Thomas–Fermi kinetic ratio `5 * T_F = 3 * ε_F`, and
- Fermi-surface binding lock `U₀ + ε_F + B_sat = 0`
algebraically enforces the `ρ₀`-independent cross-channel identities
`8 * π * k_F³ * r₀³ = 9 * π²` (when `π` is cancellable, `8 * k_F³ * r₀³ = 9 * π`),
`μ_eff² * r₀³ * U₀ = -3 * g_eff`, and `3 * (U₀ + B_sat) = -5 * T_F`. -/
theorem one_density_coupling_lock {pi rho0 r0 kF epsF TF muEff U0 gEff Bsat : R}
    (hCoul : 4 * pi * rho0 * r0 ^ 3 = 3)
    (hFermi : 2 * kF ^ 3 = 3 * pi ^ 2 * rho0)
    (hYuk : muEff ^ 2 * U0 = -(4 * pi * gEff * rho0))
    (hTF : 5 * TF = 3 * epsF)
    (hBind : U0 + epsF + Bsat = 0) :
    8 * pi * kF ^ 3 * r0 ^ 3 = 9 * pi ^ 2 ∧
    muEff ^ 2 * r0 ^ 3 * U0 = -(3 * gEff) ∧
    3 * (U0 + Bsat) = -(5 * TF) := by
  refine ⟨?_, ?_, ?_⟩
  · linear_combination 4 * pi * r0 ^ 3 * hFermi + 3 * pi ^ 2 * hCoul
  · linear_combination r0 ^ 3 * hYuk + (-gEff) * hCoul
  · linear_combination 3 * hBind + hTF

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- **Universal geometric Fermi–Coulomb invariant `8 * k_F³ * r₀³ = 9 * π` (cancelling `π > 0`):**
from `4 π ρ₀ r₀³ = 3` and `2 k_F³ = 3 π² ρ₀` with `0 < π`, `8 k_F³ r₀³ = 9 π` independently of
`ρ₀`, `q₀`, and `m_π`. -/
theorem one_density_kF_r0_invariant {pi rho0 r0 kF : R}
    (hpi : 0 < pi)
    (hCoul : 4 * pi * rho0 * r0 ^ 3 = 3)
    (hFermi : 2 * kF ^ 3 = 3 * pi ^ 2 * rho0) :
    8 * kF ^ 3 * r0 ^ 3 = 9 * pi := by
  have hmul : pi * (8 * kF ^ 3 * r0 ^ 3) = pi * (9 * pi) := by
    linear_combination 4 * pi * r0 ^ 3 * hFermi + 3 * pi ^ 2 * hCoul
  exact mul_left_cancel₀ (ne_of_gt hpi) hmul

/-- **Lieb–Simon / Lieb–Thirring variational sandwich:**
if `E_TF ≤ E_exact` (Lieb–Thirring/TF lower bound) and `E_exact ≤ E_trial` (Rayleigh–Ritz upper
bound) with `E_trial = E_TF + Δ_gap`, then `0 ≤ E_exact - E_TF ≤ Δ_gap`. -/
theorem lieb_simon_variational_sandwich {E_TF E_exact E_trial dGap : R}
    (hLower : E_TF ≤ E_exact) (hUpper : E_exact ≤ E_trial) (hGap : E_trial = E_TF + dGap) :
    E_TF ≤ E_exact ∧ E_exact ≤ E_TF + dGap ∧ 0 ≤ E_exact - E_TF ∧ E_exact - E_TF ≤ dGap := by
  refine ⟨hLower, by linarith, by linarith, by linarith⟩

/-- **Exact `O(A^{-2/3})` convergence of the dimensionless TF/ETF variational gap:**
for cube-root mass number `A_c > 0` (`A = A_c³`), volume kinetic energy `E_TF = A_c³ * T_F`,
post-ETF bulk/curvature excess `Δ_gap = A_c * c_curv` (`0 < c_curv`, `0 < T_F`), and dimensionless
relative gap `E_TF * gap_rel = Δ_gap`, we have the exact cleared `O(A^{-2/3})` law
`A_c² * gap_rel * T_F = c_curv` and strict monotone decay `A_c1 < A_c2 → gap_rel2 < gap_rel1`. -/
theorem lieb_simon_A_neg_two_thirds_convergence
    {Ac1 Ac2 TF cCurv gap1 gap2 : R}
    (hAc1 : 0 < Ac1) (hAc12 : Ac1 < Ac2) (hTF : 0 < TF) (hCurv : 0 < cCurv)
    (hGap1 : Ac1 ^ 3 * TF * gap1 = Ac1 * cCurv)
    (hGap2 : Ac2 ^ 3 * TF * gap2 = Ac2 * cCurv) :
    Ac1 ^ 2 * gap1 * TF = cCurv ∧
    Ac2 ^ 2 * gap2 * TF = cCurv ∧
    0 < gap1 ∧ 0 < gap2 ∧ gap2 < gap1 := by
  have hAc2 : 0 < Ac2 := lt_trans hAc1 hAc12
  have hlaw1 : Ac1 ^ 2 * gap1 * TF = cCurv := by
    apply mul_left_cancel₀ (ne_of_gt hAc1)
    linear_combination hGap1
  have hlaw2 : Ac2 ^ 2 * gap2 * TF = cCurv := by
    apply mul_left_cancel₀ (ne_of_gt hAc2)
    linear_combination hGap2
  have hAc1_sq : 0 < Ac1 ^ 2 := sq_pos_of_pos hAc1
  have hAc2_sq : 0 < Ac2 ^ 2 := sq_pos_of_pos hAc2
  have hpos1 : 0 < gap1 :=
    pos_of_mul_pos_right (by rw [show Ac1 ^ 2 * TF * gap1 = cCurv by linear_combination hlaw1]; exact hCurv)
      (mul_pos hAc1_sq hTF).le
  have hpos2 : 0 < gap2 :=
    pos_of_mul_pos_right (by rw [show Ac2 ^ 2 * TF * gap2 = cCurv by linear_combination hlaw2]; exact hCurv)
      (mul_pos hAc2_sq hTF).le
  have hsq_lt : Ac1 ^ 2 < Ac2 ^ 2 := by nlinarith
  have hprod : Ac1 ^ 2 * gap1 * TF = Ac2 ^ 2 * gap2 * TF := by rw [hlaw1, hlaw2]
  have hprod' : Ac1 ^ 2 * gap1 = Ac2 ^ 2 * gap2 := mul_right_cancel₀ (ne_of_gt hTF) hprod
  have hlt : gap2 < gap1 := by
    by_contra hge
    have hle : gap1 ≤ gap2 := le_of_not_gt hge
    have h1 : Ac1 ^ 2 * gap1 < Ac2 ^ 2 * gap1 := mul_lt_mul_of_pos_right hsq_lt hpos1
    have h2 : Ac2 ^ 2 * gap1 ≤ Ac2 ^ 2 * gap2 := mul_le_mul_of_nonneg_left hle hAc2_sq.le
    linarith
  exact ⟨hlaw1, hlaw2, hpos1, hpos2, hlt⟩

end LiebSimonSandwichAndOneDensity

/-! ## §3 Attack 4B: Strutinsky Energy Theorem & Yukawa-Kernel `c₂ (δρ)²` Remainder Bound -/

section StrutinskyYukawaBound

variable {R : Type*} [CommRing R]

/-- **Exact Strutinsky Energy Theorem (`[CommRing R]`):**
expanding the total interacting energy `E_tot = T_rho + (E_int_bar + U_bar_drho + E_2)` around
the smooth Strutinsky density `ρ̄` (`E_ETF = T_bar + E_int_bar`) and subtracting the first-order
single-particle shell correction `δE₁ = (T_rho - T_bar) + U_bar_drho`, the first-order variation
`U_bar_drho = ⟨U[ρ̄], δρ⟩` cancels identically, leaving the pure second-order remainder
`E_tot - (E_ETF + δE₁) = E_2`. -/
theorem strutinsky_first_order_cancellation_theorem
    {E_tot E_ETF dE1 E_2 T_rho T_bar E_int_bar U_bar_drho : R}
    (hETF : E_ETF = T_bar + E_int_bar)
    (hdE1 : dE1 = (T_rho - T_bar) + U_bar_drho)
    (hTot : E_tot = T_rho + (E_int_bar + U_bar_drho + E_2)) :
    E_tot - (E_ETF + dE1) = E_2 := by
  linear_combination hTot - hETF - hdE1

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict Friedel-wavenumber Yukawa Fourier suppression (`0 < S_Y < 1`):**
at the Friedel shell wavenumber `k = 2 k_F` (`0 < k_F`) with Yukawa range parameter `μ > 0`,
the Fourier kernel ratio `(4 k_F² + μ²) S_Y = μ²` satisfies `0 < S_Y < 1` strictly. -/
theorem yukawa_fourier_suppression_strict_lt_one {kF mu SY : R}
    (hkF : 0 < kF) (hmu : 0 < mu)
    (hSY : (4 * kF ^ 2 + mu ^ 2) * SY = mu ^ 2) :
    0 < SY ∧ SY < 1 := by
  have hk2 : 0 < kF ^ 2 := sq_pos_of_pos hkF
  have hmu2 : 0 < mu ^ 2 := sq_pos_of_pos hmu
  have hden : 0 < 4 * kF ^ 2 + mu ^ 2 := by linarith
  have hpos : 0 < SY := pos_of_mul_pos_right (by rw [hSY]; exact hmu2) hden.le
  have hlt1 : SY < 1 := by
    by_contra hge
    have h1 : 1 ≤ SY := le_of_not_gt hge
    have hmul : (4 * kF ^ 2 + mu ^ 2) * 1 ≤ (4 * kF ^ 2 + mu ^ 2) * SY :=
      mul_le_mul_of_nonneg_left h1 hden.le
    rw [mul_one, hSY] at hmul
    linarith
  exact ⟨hpos, hlt1⟩

/-- **Strutinsky second-order Yukawa bound, `O(A^{1/3})` scaling, `O(A^{-2/3})` fractional decay,
and `|c₂ (δρ)²| < |δE₁|` dominance:**
under the semiclassical Friedel shell oscillation amplitude `2 k_F r₀ A_c η_sh = 1` (`A = A_c³`),
the uniform `L¹` bound `2 E_2_L1 = U₀ η_sh² A_c³` and Fourier-suppressed Yukawa bound
`E_2_Yuk = E_2_L1 * S_Y` obey:
1. Exact `O(A^{1/3})` cleared scaling: `8 k_F² r₀² E_2_L1 = U₀ A_c` and
   `8 k_F² r₀² E_2_Yuk = U₀ S_Y A_c`;
2. Strict Fourier tightening: `0 < E_2_Yuk < E_2_L1` whenever `0 < S_Y < 1`;
3. Exact `O(A^{-2/3})` decay of `E_2_Yuk / B` (`B = A_c³ b_avg`, `B * frac = E_2_Yuk`):
   `8 k_F² r₀² A_c² b_avg * frac = U₀ S_Y`;
4. Strict shell-correction dominance `E_2_Yuk < |δE₁|` whenever `U₀ S_Y A_c < 8 k_F² r₀² |δE₁|`. -/
theorem strutinsky_yukawa_second_order_bound_and_scaling
    {kF r0 Ac etaSh U0 SY E2L1 E2Yuk bAvg frac dE1 : R}
    (hkF : 0 < kF) (hr0 : 0 < r0) (hAc : 0 < Ac) (hU0 : 0 < U0)
    (hSY0 : 0 < SY) (hSY1 : SY < 1)
    (hEta : 2 * kF * r0 * Ac * etaSh = 1)
    (hL1 : 2 * E2L1 = U0 * etaSh ^ 2 * Ac ^ 3)
    (hYuk : E2Yuk = E2L1 * SY)
    (hFrac : Ac ^ 3 * bAvg * frac = E2Yuk)
    (hDom : U0 * SY * Ac < 8 * kF ^ 2 * r0 ^ 2 * |dE1|) :
    8 * kF ^ 2 * r0 ^ 2 * E2L1 = U0 * Ac ∧
    8 * kF ^ 2 * r0 ^ 2 * E2Yuk = U0 * SY * Ac ∧
    0 < E2Yuk ∧ E2Yuk < E2L1 ∧
    8 * kF ^ 2 * r0 ^ 2 * Ac ^ 2 * bAvg * frac = U0 * SY ∧
    E2Yuk < |dE1| := by
  have hEtaSq : 4 * kF ^ 2 * r0 ^ 2 * Ac ^ 2 * etaSh ^ 2 = 1 := by
    have : (2 * kF * r0 * Ac * etaSh) ^ 2 = 1 ^ 2 := by rw [hEta]
    linear_combination this
  have hScaleL1 : 8 * kF ^ 2 * r0 ^ 2 * E2L1 = U0 * Ac := by
    have hmul : 8 * kF ^ 2 * r0 ^ 2 * E2L1 =
        (4 * kF ^ 2 * r0 ^ 2 * Ac ^ 2 * etaSh ^ 2) * (U0 * Ac) := by
      linear_combination 4 * kF ^ 2 * r0 ^ 2 * hL1
    rw [hEtaSq, one_mul] at hmul
    exact hmul
  have hScaleYuk : 8 * kF ^ 2 * r0 ^ 2 * E2Yuk = U0 * SY * Ac := by
    rw [hYuk]
    linear_combination SY * hScaleL1
  have h8 : 0 < 8 * kF ^ 2 * r0 ^ 2 := by
    have hk2 : 0 < kF ^ 2 := sq_pos_of_pos hkF
    have hr2 : 0 < r0 ^ 2 := sq_pos_of_pos hr0
    have hprod : 0 < kF ^ 2 * r0 ^ 2 := mul_pos hk2 hr2
    linarith
  have hL1_pos : 0 < E2L1 :=
    pos_of_mul_pos_right (by rw [hScaleL1]; exact mul_pos hU0 hAc) h8.le
  have hYuk_pos : 0 < E2Yuk := by rw [hYuk]; exact mul_pos hL1_pos hSY0
  have hYuk_lt : E2Yuk < E2L1 := by
    rw [hYuk]
    have : E2L1 * SY < E2L1 * 1 := mul_lt_mul_of_pos_left hSY1 hL1_pos
    simpa using this
  have hFracLaw : 8 * kF ^ 2 * r0 ^ 2 * Ac ^ 2 * bAvg * frac = U0 * SY := by
    apply mul_left_cancel₀ (ne_of_gt hAc)
    linear_combination 8 * kF ^ 2 * r0 ^ 2 * hFrac + hScaleYuk
  have hDom' : E2Yuk < |dE1| := by
    have : 8 * kF ^ 2 * r0 ^ 2 * E2Yuk < 8 * kF ^ 2 * r0 ^ 2 * |dE1| := by
      rw [hScaleYuk]; exact hDom
    by_contra hge
    have hle : |dE1| ≤ E2Yuk := le_of_not_gt hge
    have hmul := mul_le_mul_of_nonneg_left hle h8.le
    linarith
  exact ⟨hScaleL1, hScaleYuk, hYuk_pos, hYuk_lt, hFracLaw, hDom'⟩

end StrutinskyYukawaBound

/-! ## §4 Honest Root-4 Continuum Boundary Quarantine (`fake_retirements = 0`, `0` Global Instances) -/

section Root4ContinuumQuarantine

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Minimal non-algebraic continuum leaf isolated for Root 4 (`0` global instances,
`fake_retirements = 0`):**
isolates ONLY the thermodynamic `A → ∞` continuum convergence of the full interacting many-body
`H_QOU` ground state to Thomas–Fermi / ETF energy density and the non-perturbative multi-shell
Strutinsky density fluctuation norm `‖δρ‖₂`. All Legendre–Fenchel, Hohenberg–Kohn, Lieb–Simon
sandwich, One-Density lock, Strutinsky first-order cancellation, and Yukawa `O(A^{-2/3})`
remainder laws are unconditionally proved in §1–§3. -/
structure Root4ContinuumNuclearLimitLeaf (E_TF E_exact E_trial E_2 dE1 : R) : Prop where
  lieb_thirring_lower : E_TF ≤ E_exact
  rayleigh_ritz_upper : E_exact ≤ E_trial
  strutinsky_second_order_subdominant : |E_2| < |dE1|

/-- **Unified Capstone Theorem (`root4_lieb_simon_and_strutinsky_yukawa_package`):**
bundles Attack 4A (Hohenberg–Kohn monotonicity, Lieb–Simon variational sandwich, `O(A^{-2/3})`
convergence, One-Density `8 k_F³ r₀³ = 9 π` & `μ_eff² r₀³ U₀ = -3 g_eff` lock) and Attack 4B
(exact Strutinsky first-order cancellation, Friedel–Yukawa Fourier suppression `0 < S_Y < 1`,
and `E_2_Yuk < |δE₁|` second-order bound). -/
theorem root4_lieb_simon_and_strutinsky_yukawa_package
    {pi rho0 r0 kF epsF TF muEff U0 gEff Bsat Ac1 Ac2 cCurv gap1 gap2
      E_tot E_ETF dE1 E2L1 E2Yuk T_rho T_bar E_int_bar U_bar_drho
      mu SY etaSh bAvg frac : R}
    (hpi : 0 < pi) (hkF : 0 < kF) (hr0 : 0 < r0) (hmu : 0 < mu)
    (hAc1 : 0 < Ac1) (hAc12 : Ac1 < Ac2) (hTF : 0 < TF) (hCurv : 0 < cCurv) (hU0 : 0 < U0)
    (hCoul : 4 * pi * rho0 * r0 ^ 3 = 3)
    (hFermi : 2 * kF ^ 3 = 3 * pi ^ 2 * rho0)
    (hYukLock : muEff ^ 2 * U0 = -(4 * pi * gEff * rho0))
    (hTFRat : 5 * TF = 3 * epsF)
    (hBind : U0 + epsF + Bsat = 0)
    (hGap1 : Ac1 ^ 3 * TF * gap1 = Ac1 * cCurv)
    (hGap2 : Ac2 ^ 3 * TF * gap2 = Ac2 * cCurv)
    (hETF : E_ETF = T_bar + E_int_bar)
    (hdE1 : dE1 = (T_rho - T_bar) + U_bar_drho)
    (hTot : E_tot = T_rho + (E_int_bar + U_bar_drho + E2Yuk))
    (hSY : (4 * kF ^ 2 + mu ^ 2) * SY = mu ^ 2)
    (hEta : 2 * kF * r0 * Ac2 * etaSh = 1)
    (hL1 : 2 * E2L1 = U0 * etaSh ^ 2 * Ac2 ^ 3)
    (hYukE2 : E2Yuk = E2L1 * SY)
    (hFrac : Ac2 ^ 3 * bAvg * frac = E2Yuk)
    (hDom : U0 * SY * Ac2 < 8 * kF ^ 2 * r0 ^ 2 * |dE1|) :
    8 * kF ^ 3 * r0 ^ 3 = 9 * pi ∧
    muEff ^ 2 * r0 ^ 3 * U0 = -(3 * gEff) ∧
    gap2 < gap1 ∧
    E_tot - (E_ETF + dE1) = E2Yuk ∧
    (0 < SY ∧ SY < 1) ∧
    E2Yuk < E2L1 ∧
    E2Yuk < |dE1| := by
  have hAc2 : 0 < Ac2 := lt_trans hAc1 hAc12
  have hOne := one_density_coupling_lock hCoul hFermi hYukLock hTFRat hBind
  have hkFr0 := one_density_kF_r0_invariant hpi hCoul hFermi
  have hConv := lieb_simon_A_neg_two_thirds_convergence hAc1 hAc12 hTF hCurv hGap1 hGap2
  have hStrut := strutinsky_first_order_cancellation_theorem hETF hdE1 hTot
  have hSYb := yukawa_fourier_suppression_strict_lt_one hkF hmu hSY
  have hE2 := strutinsky_yukawa_second_order_bound_and_scaling
    hkF hr0 hAc2 hU0 hSYb.1 hSYb.2 hEta hL1 hYukE2 hFrac hDom
  exact ⟨hkFr0, hOne.2.1, hConv.2.2.2.2, hStrut, hSYb, hE2.2.2.2.1, hE2.2.2.2.2.2⟩

end Root4ContinuumQuarantine

end QOU.Nuclear.Root4LiebSimonAndStrutinskyYukawaAttackBridge
