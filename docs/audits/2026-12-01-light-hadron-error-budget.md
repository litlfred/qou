# Light-hadron error budget: where each residual comes from

**Date:** 2026-12-01 · **Branch:** `claude/light-hadron-error-budget-2026-12-01`
**Owner directive (verbatim):** *"Let's focus on small hadron masses. Detailed analysis of where is coming from"*.
Read as an error budget for every light hadron the model gives a number for.
**Probe:** [`computations/probes/light_hadron_error_budget/light_hadron_error_budget_probe.py`](../../computations/probes/light_hadron_error_budget/light_hadron_error_budget_probe.py)
→ [`light_hadron_error_budget_probe.out.json`](../../computations/probes/light_hadron_error_budget/light_hadron_error_budget_probe.out.json)
(mpmath, 80 dps, proton q₀ re-solved from m_p/m_e and checked against `Q_50_DIGIT_STR` to 1e-45; no float64 in any reported number).
**Scope split:** this is the budget only. The derivation work on the free neutron (C1–C3) is F10's
(session_01EucfRqdHx8qPSVGBwEEdwG); nothing here proposes or adopts a formula. No paper text is changed.

Measured values enter only as the three calibration inputs (m_e, m_p/m_e, m_π±) and at the
comparison boundary (CODATA 2022, PDG 2024, AME2020).

---

## 1. Executive summary: the gaps, ranked

| rank | row | residual | status | where the residual sits | could a small correction close it? |
|---|---|---:|---|---|---|
| 1 | Q_β(n), free neutron | −58.40 % | Conditional (C1–C3) | **81 % of the log-gap is already there at q = 1**: the cell equals (3/4)·m_e at q = 1, and the measurement needs 1.531·m_e. The other 19 % is the O(h) running of one link (h·E₀). | **No.** Q_β(q) ≤ (3/4)·m_e for every q ≥ 1 (proved, `QBetaErrorBudget.lean`). No pin, tower factor or ladder that tends to 1 at q = 1 can reach it. |
| 2 | Δm_np | −35.33 % | Conditional (C1–C3) | the same −0.456900 MeV as Q_β (Δm_np = m_e + Q_β). | Same as rank 1. |
| 3 | m_n | −486.29 ppm | Conditional (C1–C3) | the same −0.456900 MeV; m_p leg −2.7 eV, m_e leg 0. | Same as rank 1. |
| 4 | ²H, ³H nuclear masses (mass-table rows) | −161.7 ppm, +731.1 ppm | Q-CLT binding proxy | ²H: neutron leg −0.4569 MeV, binding leg +0.1535 MeV. ³H: neutron leg −0.9138, binding leg +2.9674 MeV. | Two independent gaps. For ³H the binding gap dominates; for ²H the neutron gap dominates and the binding gap partly cancels it. |
| 5 | GMO deviation ratio | pred/obs = 1.21 % | sign derived, magnitude open | −((q−1)/(q+1))² = −2.7168e-3 vs −0.22461 observed (isospin-averaged pseudoscalar octet). | No. The prediction is two orders of magnitude too small. |
| 6 | m_K±/m_π± | +51.428 ppb (0.002 σ) | **Selected** | the strong core alone is −101 553 ppb; the EM addend lifts it by +101 615 ppb. The residual is a 0.05 % mismatch inside the EM addend. | It is already inside 1σ (σ_exp = 26 333 ppb). Closing the last 51 ppb would be fitting. |
| 7 | m_K± | +51.428 ppb | Selected (dependent) | = (m_K/m_π)·m_π; same residual. | — |
| — | m_p, m_π± | 0 | Calibration pins | by construction. | — |
| — | π⁰, η, ρ, ω, Δ, Λ, Σ, Ξ, Ω⁻ | no number | Open | no mass formula exists (master atlas: *Open*). | — |

**What follows from the ranking.**

1. **There is one big nucleon gap, not three.** Q_β, m_n and Δm_np are one number, −0.456900 MeV,
   seen three ways. This was already shown on 2026-11-21 (`docs/audits/2026-11-21-qbeta-np-error-budget.md`,
   Lean `QOU/QBeta/QBetaErrorBudget.lean`). This probe reproduces that budget from q₀ and splits it link by link (§3).
2. **The neutron gap is in the identification, not in any correction.** The missing factor 2.404
   splits as 2.041 (needed at q = 1) × 1.178 (O(h)). The ACCURACY.md wording "the gap sits in the C1
   trace normalisation |tr V³|/[2]³" is right, and the split shows why: at q = 1 the trace counts
   at most 3 fixed points out of [2]³ = 8, which gives 3/8 × 2 = 3/4. The measurement needs 1.531.
3. **The kaon row has the opposite profile.** A large, scan-selected core is cancelled by a
   large chosen addend, and the difference lands inside 1σ. Its budget is dominated by two
   selections, the (3,4) pair and the EM form, not by any computed error. Its accuracy is not
   evidence of derivation (calibration-and-fitting: the ranking rule).
4. **The q₀ pin is not a significant error source for any hadron row.** The input σ on m_p/m_e
   moves q₀ by 0.00083 ppb. Switching to the held muon pin (equivalently, 12 → 11.99955 in the
   proton identity) moves Q_β by −19.5 ppb and m_K/m_π by +4.59 ppb. That is negligible against
   −58 %, and 11× smaller than the kaon's own residual.
5. **Tonight's mass tower does not touch the hadron rows. It does raise one labelling question
   (§7).** Its binding unit is the *measured* Q_β(n) (CAL-2, owner card 2026-11-30 ~22:45Z). The
   free-neutron row scores the *model's* Q_β, which is 0.416 × measured. So Q_β(n) is a calibration
   in one table and a −58 % prediction in another, while the ACCURACY.md header names m_p/m_e as
   input 2. No number is wrong. What is open is the label, and §7 states it as a question.

---

## 2. Common trunk: the q₀ pin

Every row except the two pins and the GMO ratio passes through q₀.

| link | formula | status | value at q₀ |
|---|---|---|---|
| inputs | m_e, m_p/m_e (CODATA 2022) | Calibration (1, 2) | 0.51099895069 MeV, 1836.152673426 |
| proton identity | m_p/m_e = 2·(Vol(4₁)/ℏ_q²)·F_Bor(q) − 12, F_Bor = \|tr_M(V³)\|·[3]_q!/q³ | **"2" and "12" are structural readings, not derivations** (#8967, #8809); tr_M convention D is derived (`FibreDimensionForcesTL`, `MarkovTraceTLUniqueness`) | q₀ = 1.10997858275138080759166909561… |
| ℏ_q | (q−1)/q | definition | 0.0990817160442585 |
| h | q − q⁻¹ | definition | 0.2090602987956393 |

**Exact sensitivities** (probe §0):

- dq₀/d(m_p/m_e) = −2.879047721e-5. With σ(m_p/m_e) = 3.2e-8 this gives σ(q₀) = 9.21e-13 (0.00083 ppb).
- dq₀/d(integer 12) = −2.879047721e-5, the same lever (the integer enters additively).
- **Muon consistency:** the held muon pin m_μ/m_e = Vol(4₁)/ℏ_q² sits at q_μ = q₀·(1 + 11.611809 ppb). The proton
  identity would agree with it if the integer were **11.9995523222** instead of 12. This is a diagnostic. It is
  not evidence for a non-integer: *an integer that "would need to be" X is evidence of nothing.*

---

## 3. Free neutron Q_β, m_n, Δm_np (one gap)

### 3.1 Formula chain

| # | link | formula | status | value at q₀ |
|---|---|---|---|---|
| 0 | q₀ | §2 | Calibration (via m_p/m_e) | 1.1099785827513808 |
| 1 | decay functional | ε = ε_n(M_n) − ε_p(M_p), T³ weight-trace split of the U_q(sl₂) trace, normalised by [2]³ | **Conjecture C1** (`DecayFunctionalIsWeightTrace`) | — |
| 2 | nucleon element | M_p = M_n = V³ = (σ₀σ₁⁻¹)³ (γγ base) | **Conjecture C2**; uniqueness of V³ as cost-minimal Frobenius-feasible word is proved (`frobeniusSelected_all_pos_unique`), the identification is not | — |
| 3 | closed form | ε(V³) = (q²−1)P(q)/(q⁴(q²+1)³) = −h·(3 − h⁴[3])/[2]³ | Proved (`FlavourWeightSplit`, `FlavourSplitWordShare`); the factorisation is re-checked in the probe to 1e-70 | −0.07698053460 |
| 4 | scale | Q_β = \|ε\|·E₀ | **Conjecture C3** (`DecayEnergyScale`) | — |
| 5 | E₀ order zero | m_e/(q(q−1)) | posited (C3) | 4.18598136329 MeV |
| 6 | tower | 1/(1 − ℏ_q²) | canonical by 2026-09-03 ruling; series not derived (bean `qou-y3bm`) | 1.00991451914 |
| 7 | Q_β | \|ε\|·E₀·tower | Conditional (C1–C3) | **0.3254339287346917 MeV** (CODATA 0.78233355931; −58.4022 %) |
| 8 | m_n | m_p + m_e + Q_β | Conditional | 939.108522306749 MeV (−486.288 ppm) |
| 9 | Δm_np | m_e + Q_β | Conditional | 0.836432879425 MeV (−35.327 %) |

### 3.2 Residual decomposition

Q_β = (3/4)·m_e · A₁·A₂·A₃·A₄, with every Aᵢ → 1 as q → 1 (checked to 1e-70):

| link | factor | value at q₀ | share of the log-gap ln 2.40397 = 0.87712 |
|---|---|---:|---:|
| **q = 1 value: 3/4·m_e vs 1.5310·m_e** (counting 3/8 × the factor 2 from h·E₀ → 2) | needs ×2.041318 | — | **81.36 %** |
| A₁ = (q+1)/(2q²), the O(h) running of h·E₀/m_e (C3 scale × the h of C1) | ×0.856286 | 0.856286019 | 17.69 % |
| A₂ = 8/[2]³, the O(h) part of the [2]³ normalisation (C1) | ×0.983831 | 0.983831208 | 1.86 % |
| A₃ = 1 − h⁴[3]/3, word share of tr_W(V³) (C2) | ×0.998062 | 0.998061938 | 0.22 % |
| A₄ = 1/(1 − ℏ_q²), tower | ×1.009915 | 1.009914519 | −1.12 % (the right direction, too small) |
| q₀ input (σ from m_p/m_e) | — | σ = 4.5e-13 MeV | 0 |
| m_e input | — | σ = 1.0e-10 MeV | 0 |
| q₀ pin choice (muon pin instead) | — | −19.52 ppb | 0 |

**On m_n:** δm_n = −0.456899633 MeV = Q_β leg −0.456899631 + m_p leg −2.7e-9 (round-trip slop) + m_e leg 0.
**On Δm_np:** δ = Q_β leg, entirely.

**Exact sensitivities:** ∂ln Q_β/∂ln q = −1.68078; ∂Q_β/∂m_e = Q_β/m_e (Q_β ∝ m_e exactly).

### 3.3 What would have to change

- **No pin closes it.** Q_β(q) decreases monotonically from (3/4)·m_e on (1, 1.573). The first q > 1 with
  Q_β = Q_β^CODATA is q = 2.00436, past the zero of ε at q = 1.57334. At that q the proton identity gives
  m_p/m_e = 75.8 instead of 1836. Ruled out.
- **No O(h) correction closes it.** Every lever that tends to 1 at q = 1 (tower, c_k ladder, cosh
  resummation, the γγ tower, the word share) can supply at most the 1.178. 2.041 must come from a link
  that survives q = 1: the 3/8 counting (C1's [2]³ normalisation on a trace of at most 3 fixed points), the
  factor 2 in h·E₀ (C3 with C1's h), or C1 itself (that a nucleon-only trace difference *is* Q_β).
- **A normalisation exponent is numerology.** [2]^k with k = 1.7444 instead of 3 would close it. That is
  a non-integer, and an integer that "would need to be" a non-integer is evidence of nothing. It is recorded
  only so nobody tries it.
- **Unscored alternatives already in the corpus.** These are listed and not ranked by accuracy
  (calibration-and-fitting: a more accurate route is worth less if it is less derived):
  - flavour-split X route m_n = m_p(1 + X/(1 − X/2)): −1.759 ppm. Secondary ratio, not the production route
    (`m-p-substrate-identity-50dps.witness.json`).
  - the order-zero E₀ instead of the tower: −489.69 ppm, i.e. the tower link moves m_n by 3.4 ppm.
  - α_bind·2 ln q₀ (Borromean–Catalan KMS log, 2026-11-28 audit): 0.78140 MeV. That audit records it as
    *not* promoted, because its observable assignment (Q_β vs Δm_np) is unsettled. F10's front.

### 3.4 Tower contact

None on the scored row. The colour-fidelity tower's own single-nucleon masses give
m_n − m_p = −0.2441 MeV (code slot sum, n *lighter*) or +0.3208 MeV (Σf(R_k) swap), both in units of the
**measured** Q_β. Read as a prediction of Δm_np, that would be circular, because Δm_np = m_e + Q_β and the
unit is Q_β itself. In units of the unit they are −0.312 and +0.410 Q_β^CODATA. Not scored anywhere, and
this audit recommends it stay that way.

---

## 4. m_K±/m_π± and m_K± (Selected)

### 4.1 Formula chain

| # | link | formula | status | value at q₀ |
|---|---|---|---|---|
| 0 | q₀ | §2 | Calibration | — |
| 1 | strong core | (m_K/m_π)² ⊃ [3]_q[4]_q | the identity [3][4] = [2]+[4]+[6] is proved (`meson_qCG_3x4`) and is one instance of a family-wide identity (`qCG_unnormalised_general`). **The pair (3,4) is scan-selected.** No corpus definition forces it (`scanPair_four_not_dictionary_index`). | √core = 3.5367592327 |
| 2 | squaring | ratio² (GMOR-type 2-body mass²) | motivated, 0 parameters | — |
| 3 | EM scale | (α/π) on the ratio² | **selected** from four candidates by closeness to the residual (2026-05-28 audit) | — |
| 4 | EM factor | 1 + log(1 + ℏ_q) | **selected** (form chosen; truncation de-fitted 2026-08-22) | 1.09447502757 |
| 5 | α_em | Form-B Schwinger fixed point (scored), or CS tower | derived, conditional on the Witten-κ Gram `sorry` (`qou-aemx`) | 1/α = 137.035999127 (Form B) |
| 6 | ratio | √([3][4] + (α/π)(1 + log(1+ℏ_q))) | Selected | **3.5371186208535** (PDG 3.5371184389; +51.428 ppb) |
| 7 | m_K | ratio × m_π± (pin) | Selected, dependent | 493.677025389 MeV (+51.428 ppb) |

### 4.2 Residual decomposition (ppb on the ratio)

| link | contribution |
|---|---:|
| strong core alone vs PDG | **−101 553.36** |
| EM addend lift (scale × factor × α) | **+101 615.10** |
| net (Form-B α; the scored row) | **+51.428** |
| α arm: CS tower instead of Form B | +0.0475 (→ +51.475, the 2026-11-20 audit's number) |
| α arm: CODATA α instead of Form B | −0.00004 |
| q₀ input σ | 0.00033 |
| q₀ pin choice (muon pin) | +4.588 |
| experimental σ (PDG m_K, the reference) | 26 333 |

**Exact sensitivities:** ∂ln R/∂ln q = 0.39511 (α following q), 0.39580 (α fixed); ∂R/∂(1/α) = −741.41 ppb per unit;
∂ln R/∂ln(EM addend) = 1.01600e-4.

### 4.3 What would have to change

- The EM addend would need to shrink by **0.0506 %** relative, or 1/α to rise by 0.069. Either is a fit,
  and the row is already at 0.002σ. **Do not close it.**
- The real gaps are the two selections. (i) Derive (3,4) from a Hecke/Wedderburn definition of K and π.
  Among {[a][b] : 1 ≤ a ≤ b ≤ 12} the nearest is (3,4) at 203.10 ppm on the ratio², then (2,6) at 26 742 ppm,
  so the look-elsewhere chance in that family is about 0.5 %. (ii) Derive the EM scale and form. Dropping the
  substrate factor misses by 33×, so the scale question is the one that matters.
- Critical-distance note, carried from the 2026-11-20 audit: the "EM" addend is about 4 % of the measured
  π± EM self-energy splitting, and under Dashen's theorem it has the wrong sign structure to be the leading
  chiral EM correction. What object it is has not been said.

### 4.4 Tower contact

None.

---

## 5. Pins: m_p and m_π±

| row | chain | residual | budget |
|---|---|---:|---|
| m_p | m_e·[2(Vol(4₁)/ℏ_q₀²)F_Bor − 12] | 0 (−0.003 ppb round trip) | input σ 2.9e-7 MeV. The structural "2" and "12" carry no error here (they define q₀) but feed every other row through q₀ (§2). The bare categorical Borromean tower gives 965.38 MeV (+2.89 %); that is the honest un-pinned value. |
| m_π± | calibration input 3 | 0 | input σ 1.8e-4 MeV; propagates only into m_K (σ 6.4e-4 MeV) |

Tower contact: the tower's single-nucleon masses (2.54 / 2.30 MeV × the unit) are not the m_p route. None.

---

## 6. Other light hadrons

### 6.1 Rows that exist

**GMO deviation ratio (meson octet), Derived sign, Open magnitude.**
Chain: rational quantum Casimir d_q(I,Y) = [I][I+1] − [Y/2]² in M(I,Y) = a + bY + c·d_q gives
(4M_K − 3M_η − M_π)/(M_π − M_η) = −((q−1)/(q+1))², independent of (a, b, c). The only link is q₀.
Value −2.71682e-3 against −0.224615 (isospin-averaged PDG masses, M = m²), a ratio of 1.2095 %. That matches
the paper's 1.21 %. The baryon octet's 0.82 % is quoted from the paper and not recomputed here.
Residual: 98.8 % of the deviation is outside the model. The paper attributes it to η–η′ mixing and
higher-order SU(3)_f breaking, neither of which is modelled. No link in the chain is adjustable, so there is
nothing to tune and nothing to flag.

**Light nuclei (²H, ³H): nuclear-mass rows of `mass-table-comprehensive.witness.json`.**
m(Z,N) = Z·m_p + N·m_n − B. The residual splits exactly (reconstructed to 3e-7 MeV, which is witness rounding):

| nucleus | m_pred (MeV) | m_AME (MeV) | δ (MeV) | neutron leg N·δm_n | binding leg −δB | B_pred / B_AME (method) |
|---|---:|---:|---:|---:|---:|---|
| ²H | 1875.309605 | 1875.612945 | −0.303340 | −0.456900 | +0.153513 | 2.071007 / 2.224520 (−α ln\|τ_M\|, Q-CLT) |
| ³H | 2810.974743 | 2808.921137 | +2.053606 | −0.913799 | +2.967405 | 5.514391 / 8.481796 (same) |

³He and ⁴He are not in that witness (ACCURACY.md §3.2 note). Their binding lives on the dashboard-low and Table 3.2a.

**Mass-tower (provisional colour-fidelity) binding, F3b probe.** Binding in units of Q_β^CODATA = 0.78233 MeV:

| nucleus | B_AME | B_code | B_code/B_AME | if the unit were the model's Q_β (×0.41598) |
|---|---:|---:|---:|---:|
| ²H | 2.224 | 1.168 | 0.525 | 0.218 |
| ³H | 8.481 | 2.999 | 0.354 | 0.147 |
| ³He | 7.719 | 2.561 | 0.332 | 0.138 |
| ⁴He | 28.296 | 4.933 | 0.174 | 0.073 |
| ⁶Li | 31.992 | 10.951 | 0.342 | 0.142 |
| ⁷Li | 39.242 | 15.234 | 0.388 | 0.161 |

The unit is a ruled calibration choice, so the binding budget has no input-propagation leg from Q_β.
The deficit is in the tower functional itself (F3/F10/F12 fronts). The chart-free ratios (⁴He/²H, ³He/²H)
remain the headline test because they do not see the unit.

### 6.2 Rows that do not exist

π⁰ (EM splitting m_π± − m_π⁰), η, η′, ρ, ω, K⁰, Δ(1232), Λ, Σ, Ξ, Ω⁻: the master atlas
(`appendix-knot-periodic-table/master-atlas-hadrons.md`) marks each one *Open*, with no formula and no number.
The eightfold-open-problems table states why: the baryon-octet weight formulas give m_Λ = m_Σ⁰ (excluded at
77 MeV), the S^(2,1) diquark split has no scale, and the clasp-meson invariants have no absolute mass scale.
None of these rows has a residual to budget. Each needs a mass scale that is not a pin, which is a
derivation task and not a budget item.

---

## 7. Open question for the owner (via the lead; card, no change made)

**Is Q_β(n) a calibration input or a prediction?** Three records disagree:

- `ACCURACY.md` header: the inputs are m_e, m_p/m_e, m_π. Q_β is scored as a −58.40 % *prediction*.
- `skills/local/calibration-and-fitting.md` CAL table: CAL-2 = 𝔇_β, "modulus pinned most precisely by m_μ/m_e".
- Owner card 2026-11-30 (~22:45Z): the colour-fidelity binding unit is Q_β(n) = 0.78233 MeV, "(CAL-2), recorded as a calibration choice".

No number depends on the answer. The label does. If Q_β(n) is CAL-2, the neutron rows are tests of whether
the model reproduces its own calibration, and they fail by 2.4×. If it is not, the tower binding has a fourth
input. Suggested card options: (a) Q_β(n) is the CAL-2 numerical proxy everywhere, and m_p/m_e is the q₀ pin
(a separate role), stated once in ACCURACY.md; (b) the tower unit is relabelled as a measured-unit choice
outside CAL-1/2/3; (c) leave as is, with this audit as the record.

---

## 8. Corpus-grep record (what this builds on)

- `docs/audits/2026-11-21-qbeta-np-error-budget.md` + `QOU/QBeta/QBetaErrorBudget.lean`: the (3/4)·m_e bound and
  the 2.041 × 1.178 split. This probe reproduces it and adds the per-link log shares.
- `docs/audits/2026-11-28-qbeta-mn-dnp-c1c3-haar-schwinger-audit.md`: C2 unbounded-k discharge; the KMS-log route (not promoted).
- `docs/audits/2026-11-20-qbeta-flavour-weight-split.md`: the D1 = A cell.
- `docs/audits/2026-11-20-mk-mpi-derivation-status.md` + `QOU/BraidKnot/MesonFusionIndexSelection.lean`: what is selected in m_K/m_π.
- `folio/.../lean/QOU/Nuclear/DecayConjectures.lean`: the C1–C3 statements quoted in §3.1.
- `computations/probes/mtower/f3b_low_hadron_impact_probe.out.txt`: the tower rows in §6.1.
- `folio/.../eightfold-way/meson-mass-splitting.md`, `eightfold-open-problems.md`, `master-atlas-hadrons.md`: GMO and the open rows.

**New in this audit:** the per-link log-share table (§3.2); the observation that the first q closing Q_β lies past
the zero of ε (q = 2.004, m_p/m_e = 75.8); the per-row pin and α-arm sensitivities on one page (§2, §4.2); the exact
two-leg split of the ²H/³H mass residuals (§6.1); the tower's n − p in units of its own unit (§3.4); and the Q_β labelling question (§7).
