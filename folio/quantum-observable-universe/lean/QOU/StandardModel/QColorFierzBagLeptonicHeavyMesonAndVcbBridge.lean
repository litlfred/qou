import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Native QOU `q`-Color Fierz Bag Parameters, Heavy-Meson Leptonic LFU, and `|V_cb|` Quartic Sensitivity

Pure Stage-`T2` (`[CommRing R]` / `[IsStrictOrderedRing R]`, zero division-ring assumptions,
zero `ℝ`/`ℂ`/`ℚ`, zero global instances) algebraic formalization of:

1. **Generic-Rank `q`-Color Fierz Vacuum-Insertion Bag Identities (`B_q^bare(r_W) = (1 + 1/[r_W]_q)/2`):**
   - Exact cleared-denominator relations linking the bare unit-normalized Fierz contraction
     `B_bare = (1 + 1/[r_W]_q)/2` and the standard QCD VIA normalization
     `B_VIA = (3/4)(1 + 1/[r_W]_q)` (universal ratio `3 B_bare = 2 B_VIA` for all ranks and `q`).
   - Exact `SU(3)` (`r_W = 3`) quantum-color screening identity
     `q^4 + q^2 + 1 - 3 q^2 = (q^2 - 1)^2`: whenever `q^2 ≠ 1`, `[3]_q > 3` strictly,
     forcing strict quantum-color Fierz screening (`3 B_bare < 2` and `B_VIA < 1`) and
     strict chiral-limit lower bounds (`1/2 < B_bare`, `3/4 < B_VIA`).
   - Exact flavor-blindness of pure color-Fierz (`B_hat(B_s) = B_hat(B_d)`), isolating any
     `B_hat(B_s) ≠ B_hat(B_d)` cleanly as `m_s > m_d` chiral/cavity `SU(3)` breaking, plus the
     exact NLO non-factorizable `1/N_c` chiral-loop defect relation.
2. **Heavy-Meson Leptonic Helicity Suppression & Exact LFU Cancellation:**
   - Exact cancellation of `8 π, G_F^2, f_P^2, |V_{qq'}|^2, M_P^3` in the leptonic width ratio
     `Γ(P → ℓ_2 ν) / Γ(P → ℓ_1 ν)`.
   - Exact algebraic criterion `m_1 (M_P^2 - m_1^2) < m_2 (M_P^2 - m_2^2)` for helicity-lifted
     enhancement `Γ(P → ℓ_2 ν) > Γ(P → ℓ_1 ν)` (governing `D_s^+ → τ^+ ν` vs `D_s^+ → μ^+ ν`).
3. **Exact Quartic `|V_cb|^4` Sensitivity in `|ε_K|` & Exclusive–Inclusive Ordering:**
   - Exact quartic telescoping identity `v_2^4 - v_1^4 = (v_2 - v_1)(v_2 + v_1)(v_2^2 + v_1^2)`
     and strict monotonicity across exclusive, Unimodular-Cup QOU, and inclusive `|V_cb|`.
4. **Zero-Instance Conditional Bridge Premise, Concrete `ℤ` Non-Vacuity, and Capstone.**

Tier-1 pure algebra is separated cleanly from Tier-2 continuum NLO QCD RG factors (`C_RGI`),
non-factorizable `1/N_c` chiral loops, and meson/lepton kinematic inputs (`fake_retirements = 0`).
-/

namespace QOU.StandardModel.QColorFierzBagLeptonicHeavyMesonAndVcbBridge

section QColorFierzBagIdentities

variable {R : Type*} [CommRing R]

/-- **Generic-rank `q`-color Fierz universal cleared relations (`[CommRing R]`).**
Given cleared quantum dimension `dNum / dDen` (representing `[r_W]_q = dNum / dDen`),
the bare unit-normalized Fierz contraction `B_bare = (1 + dDen/dNum)/2` and the
standard QCD VIA bag factor `B_VIA = (3/4)(1 + dDen/dNum)` satisfy:
- universal rank- and `q`-independent cleared ratio `2 dNum (3 B_bare - 2 B_VIA) = 0`,
- exact deviations from classical `N_c = 3` (`2/3` and `1`) and the large-`N_c` chiral limit
  (`1/2` and `3/4`). -/
theorem qcolor_fierz_bare_and_via_universal_ratio
    (dNum dDen bBare bVia : R)
    (hBare : 2 * dNum * bBare = dNum + dDen)
    (hVia : 4 * dNum * bVia = 3 * (dNum + dDen)) :
    2 * dNum * (3 * bBare - 2 * bVia) = 0 ∧
    2 * dNum * (3 * bBare - 2) = 3 * dDen - dNum ∧
    4 * dNum * (bVia - 1) = 3 * dDen - dNum ∧
    2 * dNum * (2 * bBare - 1) = 2 * dDen ∧
    4 * dNum * (4 * bVia - 3) = 12 * dDen := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · linear_combination 3 * hBare - hVia
  · linear_combination 3 * hBare
  · linear_combination hVia
  · linear_combination 2 * hBare
  · linear_combination 4 * hVia

/-- **Exact `SU(3)` (`r_W = 3`) symmetric quantum-dimension identity (`[CommRing R]`).**
With cleared `[3]_q = (q^4 + q^2 + 1) / q^2`, the excess above classical `N_c = 3` is an exact
square `(q^2 - 1)^2`. -/
theorem su3_symmetric_quantum_dimension_excess_square (q : R) :
    (q ^ 4 + q ^ 2 + 1) - 3 * q ^ 2 = (q ^ 2 - 1) ^ 2 := by
  ring

/-- **Flavor-blindness of pure `q`-color Fierz & NLO chiral-loop defect (`[CommRing R]`).**
If `B_s` and `B_d` share the same color rank `[r_W]_q = dNum / dDen` and short-distance RGI
evolution factor `cRgi`, then any splitting `bHatS - bHatD` arises purely from `SU(3)`
light-quark flavor breaking `δ_s - δ_d`. -/
theorem qcolor_fierz_flavor_blindness_and_nlo_chiral_defect
    (cRgi bBare deltaS deltaD deltaChi bHatS bHatD bHatNlo : R)
    (hS : bHatS = cRgi * (bBare + deltaS))
    (hD : bHatD = cRgi * (bBare + deltaD))
    (hNlo : bHatNlo = cRgi * (bBare - deltaChi)) :
    bHatS - bHatD = cRgi * (deltaS - deltaD) ∧
    (deltaS = deltaD → bHatS = bHatD) ∧
    cRgi * bBare - bHatNlo = cRgi * deltaChi := by
  refine ⟨?_, ?_, ?_⟩
  · linear_combination hS - hD
  · intro hEq
    subst hEq
    linear_combination hS - hD
  · linear_combination -hNlo

end QColorFierzBagIdentities

section QColorFierzStrictScreening

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Unconditional `SU(3)` quantum-color Fierz screening (`[IsStrictOrderedRing R]`).**
For any `q` with `q ≠ 0` and `q^2 ≠ 1`, the symmetric `SU(3)` quantum dimension satisfies
`dNum = q^4 + q^2 + 1 > 3 q^2 = 3 dDen > 0`. Consequently:
1. Universal ratio `3 * bBare = 2 * bVia`,
2. Strict screening below classical `N_c = 3`: `3 * bBare < 2` and `bVia < 1`,
3. Strict chiral-limit lower bounds: `1 < 2 * bBare` and `3 < 4 * bVia`. -/
theorem su3_qcolor_fierz_strict_screening
    (q bBare bVia : R)
    (hq0 : q ≠ 0)
    (hq1 : q ^ 2 ≠ 1)
    (hBare : 2 * (q ^ 4 + q ^ 2 + 1) * bBare = (q ^ 4 + q ^ 2 + 1) + q ^ 2)
    (hVia : 4 * (q ^ 4 + q ^ 2 + 1) * bVia = 3 * ((q ^ 4 + q ^ 2 + 1) + q ^ 2)) :
    3 * q ^ 2 < q ^ 4 + q ^ 2 + 1 ∧
    3 * bBare = 2 * bVia ∧
    3 * bBare < 2 ∧
    bVia < 1 ∧
    1 < 2 * bBare ∧
    3 < 4 * bVia := by
  have hq2_pos : 0 < q ^ 2 := sq_pos_of_ne_zero hq0
  have hdiff_ne : q ^ 2 - 1 ≠ 0 := sub_ne_zero.mpr hq1
  have hsq_pos : 0 < (q ^ 2 - 1) ^ 2 := sq_pos_of_ne_zero hdiff_ne
  have hexcess : 3 * q ^ 2 < q ^ 4 + q ^ 2 + 1 := by
    have hid := su3_symmetric_quantum_dimension_excess_square q
    linarith
  have hd_pos : 0 < q ^ 4 + q ^ 2 + 1 := by linarith
  have hrat := qcolor_fierz_bare_and_via_universal_ratio
    (q ^ 4 + q ^ 2 + 1) (q ^ 2) bBare bVia hBare hVia
  refine ⟨hexcess, ?_, ?_, ?_, ?_, ?_⟩
  · nlinarith [hrat.1]
  · nlinarith [hrat.2.1]
  · nlinarith [hrat.2.2.1]
  · nlinarith [hrat.2.2.2.1]
  · nlinarith [hrat.2.2.2.2]

end QColorFierzStrictScreening

section HeavyMesonLeptonicLFU

variable {R : Type*} [CommRing R]

/-- **Cleared heavy-meson leptonic LFU cancellation (`[CommRing R]`).**
Given two leptonic channels `P → ℓ_1 ν` and `P → ℓ_2 ν` of the same pseudoscalar meson `P`
with cleared widths `8 π Γ_i M_P^3 = G_F^2 f_P^2 |V|^2 m_i^2 (M_P^2 - m_i^2)^2`, the common
electroweak, CKM, and hadronic prefactor `G_F^2 f_P^2 |V|^2` cancels in the cross-product. -/
theorem leptonic_heavy_meson_lfu_cleared_ring
    (piVal gF2 fP2 v2 mP m1 m2 g1 g2 : R)
    (h1 : 8 * piVal * g1 * mP ^ 3 = gF2 * fP2 * v2 * m1 ^ 2 * (mP ^ 2 - m1 ^ 2) ^ 2)
    (h2 : 8 * piVal * g2 * mP ^ 3 = gF2 * fP2 * v2 * m2 ^ 2 * (mP ^ 2 - m2 ^ 2) ^ 2) :
    8 * piVal * mP ^ 3 * (g2 * m1 ^ 2 * (mP ^ 2 - m1 ^ 2) ^ 2 -
      g1 * m2 ^ 2 * (mP ^ 2 - m2 ^ 2) ^ 2) = 0 := by
  linear_combination
    (m1 ^ 2 * (mP ^ 2 - m1 ^ 2) ^ 2) * h2 - (m2 ^ 2 * (mP ^ 2 - m2 ^ 2) ^ 2) * h1

end HeavyMesonLeptonicLFU

section HeavyMesonLeptonicLFUOrdered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Exact LFU cancellation & helicity-lifted enhancement criterion (`[IsStrictOrderedRing R]`).**
For positive `π, G_F^2, f_P^2, |V|^2, M_P` and `0 < m_1, m_2 < M_P`:
1. `Γ_2 m_1^2 (M_P^2 - m_1^2)^2 = Γ_1 m_2^2 (M_P^2 - m_2^2)^2` (exact cancellation of
   `8 π, G_F^2, f_P^2, |V_{qq'}|^2, M_P^3`),
2. Both partial widths are strictly positive (`0 < Γ_1`, `0 < Γ_2`),
3. Helicity enhancement `Γ_1 < Γ_2` holds **if and only if**
   `m_1 (M_P^2 - m_1^2) < m_2 (M_P^2 - m_2^2)` (governing `D_s^+ → τ^+ ν` over `D_s^+ → μ^+ ν`). -/
theorem leptonic_heavy_meson_lfu_and_helicity_criterion
    (piVal gF2 fP2 v2 mP m1 m2 g1 g2 : R)
    (hpi : 0 < piVal) (hGF : 0 < gF2) (hfP : 0 < fP2) (hV : 0 < v2)
    (hm1 : 0 < m1) (hm2 : 0 < m2) (h1P : m1 < mP) (h2P : m2 < mP)
    (h1 : 8 * piVal * g1 * mP ^ 3 = gF2 * fP2 * v2 * m1 ^ 2 * (mP ^ 2 - m1 ^ 2) ^ 2)
    (h2 : 8 * piVal * g2 * mP ^ 3 = gF2 * fP2 * v2 * m2 ^ 2 * (mP ^ 2 - m2 ^ 2) ^ 2) :
    g2 * m1 ^ 2 * (mP ^ 2 - m1 ^ 2) ^ 2 = g1 * m2 ^ 2 * (mP ^ 2 - m2 ^ 2) ^ 2 ∧
    0 < g1 ∧
    0 < g2 ∧
    (g1 < g2 ↔ m1 * (mP ^ 2 - m1 ^ 2) < m2 * (mP ^ 2 - m2 ^ 2)) := by
  have hmP : 0 < mP := lt_trans hm1 h1P
  have hpre : 0 < 8 * piVal * mP ^ 3 := by positivity
  have hdyn : 0 < gF2 * fP2 * v2 := by positivity
  have hps1 : 0 < mP ^ 2 - m1 ^ 2 := by
    have hfac : mP ^ 2 - m1 ^ 2 = (mP - m1) * (mP + m1) := by ring
    rw [hfac]
    exact mul_pos (sub_pos.mpr h1P) (add_pos hmP hm1)
  have hps2 : 0 < mP ^ 2 - m2 ^ 2 := by
    have hfac : mP ^ 2 - m2 ^ 2 = (mP - m2) * (mP + m2) := by ring
    rw [hfac]
    exact mul_pos (sub_pos.mpr h2P) (add_pos hmP hm2)
  have ha1 : 0 < m1 * (mP ^ 2 - m1 ^ 2) := mul_pos hm1 hps1
  have ha2 : 0 < m2 * (mP ^ 2 - m2 ^ 2) := mul_pos hm2 hps2
  have hlfu_cl := leptonic_heavy_meson_lfu_cleared_ring piVal gF2 fP2 v2 mP m1 m2 g1 g2 h1 h2
  have hlfu : g2 * m1 ^ 2 * (mP ^ 2 - m1 ^ 2) ^ 2 = g1 * m2 ^ 2 * (mP ^ 2 - m2 ^ 2) ^ 2 := by
    have h0 : g2 * m1 ^ 2 * (mP ^ 2 - m1 ^ 2) ^ 2 - g1 * m2 ^ 2 * (mP ^ 2 - m2 ^ 2) ^ 2 = 0 :=
      (mul_eq_zero.mp hlfu_cl).resolve_left (ne_of_gt hpre)
    exact sub_eq_zero.mp h0
  have hg1_pos : 0 < g1 := by
    have hmul : 0 < (8 * piVal * mP ^ 3) * g1 := by
      have heq : (8 * piVal * mP ^ 3) * g1 = gF2 * fP2 * v2 * (m1 * (mP ^ 2 - m1 ^ 2)) ^ 2 := by
        linear_combination h1
      rw [heq]
      exact mul_pos hdyn (sq_pos_of_pos ha1)
    exact pos_of_mul_pos_right hmul (le_of_lt hpre)
  have hg2_pos : 0 < g2 := by
    have hmul : 0 < (8 * piVal * mP ^ 3) * g2 := by
      have heq : (8 * piVal * mP ^ 3) * g2 = gF2 * fP2 * v2 * (m2 * (mP ^ 2 - m2 ^ 2)) ^ 2 := by
        linear_combination h2
      rw [heq]
      exact mul_pos hdyn (sq_pos_of_pos ha2)
    exact pos_of_mul_pos_right hmul (le_of_lt hpre)
  have hiff : g1 < g2 ↔ m1 * (mP ^ 2 - m1 ^ 2) < m2 * (mP ^ 2 - m2 ^ 2) := by
    have hdiff : (8 * piVal * mP ^ 3) * (g2 - g1) =
        (gF2 * fP2 * v2 * (m2 * (mP ^ 2 - m2 ^ 2) + m1 * (mP ^ 2 - m1 ^ 2))) *
          (m2 * (mP ^ 2 - m2 ^ 2) - m1 * (mP ^ 2 - m1 ^ 2)) := by
      linear_combination h2 - h1
    have hsum : 0 < m2 * (mP ^ 2 - m2 ^ 2) + m1 * (mP ^ 2 - m1 ^ 2) := add_pos ha2 ha1
    have hfac_pos : 0 < gF2 * fP2 * v2 * (m2 * (mP ^ 2 - m2 ^ 2) + m1 * (mP ^ 2 - m1 ^ 2)) :=
      mul_pos hdyn hsum
    constructor
    · intro hlt
      have hlhs : 0 < (8 * piVal * mP ^ 3) * (g2 - g1) := mul_pos hpre (sub_pos.mpr hlt)
      rw [hdiff] at hlhs
      exact sub_pos.mp (pos_of_mul_pos_right hlhs (le_of_lt hfac_pos))
    · intro hlt
      have hrhs : 0 < (gF2 * fP2 * v2 * (m2 * (mP ^ 2 - m2 ^ 2) + m1 * (mP ^ 2 - m1 ^ 2))) *
          (m2 * (mP ^ 2 - m2 ^ 2) - m1 * (mP ^ 2 - m1 ^ 2)) :=
        mul_pos hfac_pos (sub_pos.mpr hlt)
      rw [← hdiff] at hrhs
      exact sub_pos.mp (pos_of_mul_pos_right hrhs (le_of_lt hpre))
  exact ⟨hlfu, hg1_pos, hg2_pos, hiff⟩

end HeavyMesonLeptonicLFUOrdered

section VcbQuarticSensitivity

variable {R : Type*} [CommRing R]

/-- **Exact quartic `|V_cb|^4` telescoping difference (`[CommRing R]`).** -/
theorem vcb_quartic_telescoping_identity (v1 v2 : R) :
    v2 ^ 4 - v1 ^ 4 = (v2 - v1) * (v2 + v1) * (v2 ^ 2 + v1 ^ 2) := by
  ring

end VcbQuarticSensitivity

section VcbQuarticOrdered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Exclusive–QOU–Inclusive `|V_cb|` quartic bracket in `|ε_K|` (`[IsStrictOrderedRing R]`).**
When `0 < vExcl < vQou < vIncl` and the short-distance top-dominated `|ε_K|` scales as
`ε_i = cEps * v_i^4` with `cEps > 0`, then `ε_Excl < ε_Qou < ε_Incl` strictly and
`ε_Incl * vQou^4 = ε_Qou * vIncl^4`. -/
theorem vcb_quartic_bracket_and_epsilon_k_scaling
    (cEps vExcl vQou vIncl epsExcl epsQou epsIncl : R)
    (hc : 0 < cEps)
    (hv0 : 0 < vExcl) (hv1 : vExcl < vQou) (hv2 : vQou < vIncl)
    (hE : epsExcl = cEps * vExcl ^ 4)
    (hQ : epsQou = cEps * vQou ^ 4)
    (hI : epsIncl = cEps * vIncl ^ 4) :
    vExcl ^ 4 < vQou ^ 4 ∧
    vQou ^ 4 < vIncl ^ 4 ∧
    epsExcl < epsQou ∧
    epsQou < epsIncl ∧
    epsIncl * vQou ^ 4 = epsQou * vIncl ^ 4 := by
  have hvQ : 0 < vQou := lt_trans hv0 hv1
  have hvI : 0 < vIncl := lt_trans hvQ hv2
  have h1 : vExcl ^ 4 < vQou ^ 4 := by
    have ht := vcb_quartic_telescoping_identity vExcl vQou
    have hpos : 0 < (vQou - vExcl) * (vQou + vExcl) * (vQou ^ 2 + vExcl ^ 2) :=
      mul_pos (mul_pos (sub_pos.mpr hv1) (add_pos hvQ hv0))
        (add_pos (sq_pos_of_pos hvQ) (sq_pos_of_pos hv0))
    linarith
  have h2 : vQou ^ 4 < vIncl ^ 4 := by
    have ht := vcb_quartic_telescoping_identity vQou vIncl
    have hpos : 0 < (vIncl - vQou) * (vIncl + vQou) * (vIncl ^ 2 + vQou ^ 2) :=
      mul_pos (mul_pos (sub_pos.mpr hv2) (add_pos hvI hvQ))
        (add_pos (sq_pos_of_pos hvI) (sq_pos_of_pos hvQ))
    linarith
  refine ⟨h1, h2, ?_, ?_, ?_⟩
  · rw [hE, hQ]; exact mul_lt_mul_of_pos_left h1 hc
  · rw [hQ, hI]; exact mul_lt_mul_of_pos_left h2 hc
  · linear_combination (vQou ^ 4) * hI - (vIncl ^ 4) * hQ

end VcbQuarticOrdered

section ConditionalPremiseAndCapstone

/-- **Zero-instance conditional bridge premise (`§3b-cond`, `fake_retirements = 0`).**
Quarantines Tier-2 continuum inputs (NLO QCD RGI factors, leptonic decay prefactors, and
exclusive/inclusive `|V_cb|` benchmarks) cleanly from the Tier-1 algebraic theorems above. -/
structure QColorFierzLeptonicVcbPremise (R : Type*) [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] where
  q : R
  bBare : R
  bVia : R
  piVal : R
  gF2 : R
  fP2 : R
  v2 : R
  mP : R
  m1 : R
  m2 : R
  g1 : R
  g2 : R
  cEps : R
  vExcl : R
  vQou : R
  vIncl : R
  epsExcl : R
  epsQou : R
  epsIncl : R
  hq0 : q ≠ 0
  hq1 : q ^ 2 ≠ 1
  hBare : 2 * (q ^ 4 + q ^ 2 + 1) * bBare = (q ^ 4 + q ^ 2 + 1) + q ^ 2
  hVia : 4 * (q ^ 4 + q ^ 2 + 1) * bVia = 3 * ((q ^ 4 + q ^ 2 + 1) + q ^ 2)
  hpi : 0 < piVal
  hGF : 0 < gF2
  hfP : 0 < fP2
  hV : 0 < v2
  hm1 : 0 < m1
  hm2 : 0 < m2
  h1P : m1 < mP
  h2P : m2 < mP
  hg1 : 8 * piVal * g1 * mP ^ 3 = gF2 * fP2 * v2 * m1 ^ 2 * (mP ^ 2 - m1 ^ 2) ^ 2
  hg2 : 8 * piVal * g2 * mP ^ 3 = gF2 * fP2 * v2 * m2 ^ 2 * (mP ^ 2 - m2 ^ 2) ^ 2
  hc : 0 < cEps
  hv0 : 0 < vExcl
  hv1 : vExcl < vQou
  hv2 : vQou < vIncl
  hE : epsExcl = cEps * vExcl ^ 4
  hQ : epsQou = cEps * vQou ^ 4
  hI : epsIncl = cEps * vIncl ^ 4

/-- **Bundled Tier-1 capstone theorem.** -/
theorem qcolor_fierz_leptonic_vcb_capstone
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (P : QColorFierzLeptonicVcbPremise R) :
    (3 * P.q ^ 2 < P.q ^ 4 + P.q ^ 2 + 1 ∧
      3 * P.bBare = 2 * P.bVia ∧
      3 * P.bBare < 2 ∧ P.bVia < 1 ∧ 1 < 2 * P.bBare ∧ 3 < 4 * P.bVia) ∧
    (P.g2 * P.m1 ^ 2 * (P.mP ^ 2 - P.m1 ^ 2) ^ 2 =
      P.g1 * P.m2 ^ 2 * (P.mP ^ 2 - P.m2 ^ 2) ^ 2 ∧
      0 < P.g1 ∧ 0 < P.g2 ∧
      (P.g1 < P.g2 ↔ P.m1 * (P.mP ^ 2 - P.m1 ^ 2) < P.m2 * (P.mP ^ 2 - P.m2 ^ 2))) ∧
    (P.vExcl ^ 4 < P.vQou ^ 4 ∧ P.vQou ^ 4 < P.vIncl ^ 4 ∧
      P.epsExcl < P.epsQou ∧ P.epsQou < P.epsIncl ∧
      P.epsIncl * P.vQou ^ 4 = P.epsQou * P.vIncl ^ 4) :=
  ⟨su3_qcolor_fierz_strict_screening P.q P.bBare P.bVia P.hq0 P.hq1 P.hBare P.hVia,
   leptonic_heavy_meson_lfu_and_helicity_criterion P.piVal P.gF2 P.fP2 P.v2 P.mP
     P.m1 P.m2 P.g1 P.g2 P.hpi P.hGF P.hfP P.hV P.hm1 P.hm2 P.h1P P.h2P P.hg1 P.hg2,
   vcb_quartic_bracket_and_epsilon_k_scaling P.cEps P.vExcl P.vQou P.vIncl
     P.epsExcl P.epsQou P.epsIncl P.hc P.hv0 P.hv1 P.hv2 P.hE P.hQ P.hI⟩

/-- **Non-vacuity over `ℤ` for the cleared `q`-color Fierz, LFU, and quartic `|V_cb|` theorems.**
Concrete integer witness (`q = 2 ⇒ dNum = 21, dDen = 4, 21 - 12 = 9 = 3^2`, plus exact integer
leptonic helicity enhancement `D_s`-like `mP = 10, m1 = 1, m2 = 9`:
`1 * (100 - 1) = 99 < 9 * (100 - 81) = 171`). -/
theorem qcolor_fierz_and_lfu_int_nonvacuous :
    (3 * (2 : ℤ) ^ 2 < (2 : ℤ) ^ 4 + (2 : ℤ) ^ 2 + 1) ∧
    ((1 : ℤ) * ((10 : ℤ) ^ 2 - (1 : ℤ) ^ 2) < (9 : ℤ) * ((10 : ℤ) ^ 2 - (9 : ℤ) ^ 2)) ∧
    ((398 : ℤ) ^ 4 < (416 : ℤ) ^ 4 ∧ (416 : ℤ) ^ 4 < (422 : ℤ) ^ 4) := by
  decide

end ConditionalPremiseAndCapstone

end QOU.StandardModel.QColorFierzBagLeptonicHeavyMesonAndVcbBridge
