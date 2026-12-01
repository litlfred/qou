# Is Q_β(n) a calibration or a prediction? Decision memo

**Date:** 2026-12-01 · **Branch:** `claude/qbeta-calibration-or-prediction-2026-12-01`
**Asked by:** the owner, verbatim: *"explore two queions - pros/cons/options/reocmmendations/derivation paths/"*, relayed by
the M_tower lead. This memo is the Q_β question from
[`2026-12-01-light-hadron-error-budget.md`](2026-12-01-light-hadron-error-budget.md) §7.
**Status:** decision memo. No content, number or label is changed. It comes back as a card.

---

## 0. Short answer

**It is already ruled a calibration proxy.** The owner ruled on 2026-06-26 that *"Q_β is the proxy for CAL-2 (𝔇_β), not
'derived, not a calibration'"*, and that, since the CAL-2 modulus is overdetermined, *"Q_β reproduced from q₀ is a …
cross-check, not a fourth input"* (`skills/local/calibration-and-fitting.md` CAL table). Nothing since has reversed that.
The inconsistency is in the labels downstream of the ruling:

1. `ACCURACY.md` calls m_p/m_e "calibration input 2". It scores Q_β as a −58.40 % *prediction* and m_n as an absolute-MeV
   prediction.
2. The colour-fidelity tower uses the **measured** Q_β(n) as its MeV unit (card 2026-11-30, labelled CAL-2).

Under the 2026-06-26 reading both are coherent. CAL-2 is one modulus. In the physical layer it is pinned by m_p/m_e
(2026-06-16 two-layer rule; 2026-11-28 "swap everything back to the proton pin"). The free-neutron row is then the
**CAL-2 consistency cross-check**, and it currently fails by ×2.404. The tower unit, however, is a *second* physical-layer
anchor of the same modulus: it consumes the measured ratio Q_β/m_e = 1.5310, which the cross-check says the model gets as
0.6369. The 2026-06-16 rule says the proton substitution is "not a fourth calibration / second-q₀-pin". The tower unit
quietly is one.

**Recommendation (§5):** keep the ruled label (option A). Rename the scored row from "prediction" to "CAL-2 cross-check".
State in the tower row that its MeV scale is a measured anchor and is therefore not a test (option B′). Put derivation
effort on the q = 1 counting factor (§4, path P3 first, pre-registered).

---

## 1. Current state: where Q_β enters

| place | what Q_β is there | value | source |
|---|---|---:|---|
| canonical CAL table | proxy of CAL-2 = 𝔇_β (the β-decay width, h²); the modulus is "overdetermined", so a reproduced Q_β is a cross-check | — | `calibration-and-fitting.md` lines ~118–132; owner 2026-06-26 |
| physical-layer q₀ pin | not Q_β: q₀ is solved from m_p/m_e through the proton identity (two-layer rule 2026-06-16; proton pin restored 2026-11-28) | q₀ = 1.1099785827513808 | `ACCURACY.md` header; owner-rulings rows 2026-11-28 |
| ACCURACY Table 3.4a, free n → p e ν̄ | scored as a Conditional (C1–C3) prediction | 0.325434 vs 0.782334 MeV, −58.40 % | `per_observable_100x_status.py::_qbeta_ruled_base` |
| ACCURACY Table 3.1a, m_n and Δm_np | m_p + m_e + Q_β and m_e + Q_β, the same gap seen twice more | −486.29 ppm, −35.33 % | `m-p-substrate-identity-50dps.witness.json` |
| colour-fidelity tower (provisional) | the MeV binding unit, **measured** value | 0.78233 MeV | owner card 2026-11-30 ~22:45Z ("CAL-2, recorded as a calibration choice") |
| older binding code | `E_0_CALIBRATION_MEV = Q_β CODATA` | 0.78233 MeV | `hecke_core`, `binding_3A_tower`, triton phase-3 witness |
| substrate-identity witness description | "CAL-3 (Q_β) is NOT used as input — Q_β becomes a DERIVED quantity" | — | `m-p-substrate-identity-50dps.witness.json` (mislabels CAL-3) |

**Adjacent finding, not the question asked.** `ACCURACY.md` still scores absolute m_n (and the A ≥ 2 rest masses) in MeV.
The owner ruling of 2026-08-11 (bean `qou-exam`) excised absolute masses as predictions: *"Report ratios …, binding, decay
Q-values (Q_β), and splittings (Δ_pn); do not present m_p ≈ 938.27 MeV as a framework prediction."* The m_n row carries no
content beyond Q_β/m_e anyway. It belongs on a separate card.

---

## 2. Options

| | option | what changes (labels only unless stated) |
|---|---|---|
| **A** | **CAL-2 proxy everywhere** (the 2026-06-26 ruling, applied consistently) | The ACCURACY header says: CAL-2 = 𝔇_β, proxy Q_β, pinned in the physical layer by m_p/m_e. The free-neutron row is relabelled "CAL-2 cross-check (overdetermined modulus), Conditional on C1–C3", and so are m_n and Δm_np. The tower unit stays Q_β(n) with its current label. |
| **B** | **Relabel the tower unit as a measured-unit choice outside CAL-1/2/3** | The tower's MeV binding is marked "measured unit (Q_β^exp)", like an empirical literal (cf. E_OH in the water row). Only the chart-free ratios (⁴He/²H, ³He/²H) count as tests. The Q_β row stays a prediction. |
| **B′** | **A + B together** | Use A's labels for the free-neutron rows, and state in the tower row that its unit is a second physical-layer anchor of CAL-2, so MeV binding is not a test. |
| **C** | **Leave as is** | No change. This memo and the budget audit are the record. |
| **D** | **Pin q₀ on Q_β** (make Q_β the numerical CAL-2 carrier, as the canonical table literally says) | **Not available.** Under C1–C3, Q_β(q) ≤ (3/4)·m_e for every q ≥ 1 (`QBetaErrorBudget.lean`). The first q with Q_β = Q_β^exp is q = 2.004, past the zero of ε, where the proton identity gives m_p/m_e = 75.8. The current functional cannot carry CAL-2. That is itself evidence against C1. |
| **E** | **Derived unit in the tower** | Express binding in the model's own scale: m_e (CAL-1), E₀^tower = 4.2275 MeV, or the model's Q_β = 0.3254 MeV. The owner already keeps E₀ and m_e as labelled backups (2026-12-01 ~00:03Z). The MeV binding becomes a genuine prediction and drops by ×0.416 (model Q_β), ×0.653 (m_e) or ×5.40 (E₀^tower). |
| **F** | **Score the dimensionless cross-check** | Replace the absolute m_n row with Q_β/m_e (model 0.63686 vs 1.53099) or Δm_np/m_e, per the 2026-08-11 excision. Same gap, honest units. Compatible with A. |

---

## 3. Pros and cons, including the anti-fit consequences

| option | pros | cons and anti-fit consequences |
|---|---|---|
| **A** | Matches the standing 2026-06-26 ruling, so nothing is newly decided. The −58 % keeps its meaning: it is a falsification of (proton identity + C1–C3) as a pair, which is the most useful negative in the hadron sector. | **If Q_β is a calibration, the −58 % is no longer a prediction.** It becomes a *consistency* test, which is weaker. It can be passed by changing either side (the proton identity's "2" and "12", or C1–C3), so a pass would not say which was right. Leaves the tower's second anchor implicit. |
| **B** | Honest about the tower: the MeV scale is measured, so only chart-free ratios test the tower. Keeps CAL-1/2/3 at three. | **Anything measured in Q_β units cannot test Q_β, nor anything whose error is a common scale.** On its own it also keeps calling the −58 % a "prediction" while Q_β is ruled a calibration proxy, so the contradiction with 2026-06-26 stays. |
| **B′** | Both contradictions resolved. Each table says what it tests. The count stays three canonical inputs plus one *declared* physical-layer anchor for the tower scale. | Two label edits (ACCURACY header and free-neutron rows, tower row note). The tower's absolute binding stops being a headline. It never was a test, but it reads like one now. |
| **C** | No churn tonight. | Three records keep disagreeing. A reader of ACCURACY.md sees a −58 % "prediction" of a quantity the skill calls a calibration, and a tower that is exact in MeV because it used that quantity's measured value. The second is the kind of quiet extra input the fitting discipline is written against. |
| **D** | Would make the canonical table literally true. | Impossible under C1–C3 (§2). Adopting it would require replacing C1, which is a derivation, not a label. |
| **E** | Most honest tower: every MeV is derived. Exposes the scale error that B′ hides. | The tower's absolute binding gets much worse (×0.416 to ×0.653 for the natural units). That is the ranking rule working as intended, but it is a visible regression on a provisional row. The choice among the units is itself a selection: E₀ vs m_e vs model Q_β must be fixed by a derivation, not by which looks best. |
| **F** | Implements an existing ruling (2026-08-11). Removes a double count (m_e enters m_n twice). | Changes a scored row's form, so it needs a card. Number for number it is the same gap. |

**The anti-fit core in one line.** The model has one dimensionless CAL-2 number to spend. m_p/m_e already spends it on q₀.
Every additional use of a measured CAL-2 quantity (Q_β^exp as the tower unit) is either declared as an extra anchor (B, B′)
or it is a hidden fourth input.

---

## 4. Derivation paths that would make Q_β a genuine prediction

What has to be explained (light-hadron budget §3.2, reproducing `QBetaErrorBudget.lean`):
Q_β = (3/4)·m_e·A₁A₂A₃A₄, with every Aᵢ → 1 at q = 1. The measurement needs Q_β/m_e = 1.5310, so **×2.0413 is needed
at q = 1**. That is 81.4 % of the log-gap. The O(h) links supply only ×1.178 of the rest.

The 3/4 is (3/8) × 2:

- **3/8:** the weight-space trace of a braid word at q = 1 counts fixed points (at most 3), divided by [2]³ = 8 (C1).
- **2:** the q → 1 limit of h·E₀/m_e = (q+1)/q² (C1's h times C3's scale).

No lever that tends to 1 at q = 1 can close it: not the c_k ladder, cosh resummation, the γγ tower, the tower factor or the
pin. A fix must change one of C1, C3, or the identification itself.

| path | idea | what is already known | what would need proving | risk |
|---|---|---|---|---|
| **P1: normalisation (C1)** | Replace [2]³ with another normalisation. | The corpus normalisations give q = 1 coefficients of 0, 1/2, 3/4 or 1, never the value needed (2026-11-21). Per-sector normalisation gives 0. [2]^k needs k = 1.744, a non-integer. | Nothing promising. | **Closed.** A non-integer exponent is numerology. |
| **P2: put the lepton in the word (C1, C2)** | Make β-decay the transition word n ν → p e on four strands, or the six-strand γγ lepton pair, instead of a nucleon-only trace difference. | Four-strand: −0.354 MeV, wrong sign, \|Δ\| ≤ 0.354 for every compliant variant (2026-11-27). Six-strand γγ lepton normalisations f_L < 1 shrink Q_β (2026-11-28). | A functional on the decay word whose q = 1 value is not capped by the fixed-point count. Every trace-at-q = 1 is a count, so this needs a non-trace functional. | High: the pre-registered variants are already negatives. |
| **P3: KMS free energy (replaces C3 and the identification)** | Replace the linear weight Z by the free energy F = −Λ ln Z. The proved ratio Z_n/Z_p = q⁻² (convention-D ratio ε_p/ε_n = q², and the O_q(SU(2)) Haar KMS norm ratio, `kms_spectator_cancellation_and_free_energy_sign`) gives F(n) − F(p) = 2Λ ln q > 0. The spectator 3/8 cancels and the sign comes out right. | With Λ = α_bind = 8G·m_e (`WedderburnMassFormula.alpha_bind`): 2Λ ln q₀ = 0.78140 MeV. The q = 1 slope is 16G·m_e = 14.66 m_e per unit (q−1), so it is **not** capped by 3/4. The 2026-11-28 audit recorded it and did **not** promote it, because it is unsettled whether F(n) − F(p) is Q_β or Δm_np (as Δm_np it is −39.58 %). | (i) That the decay energy is a KMS free-energy difference (a definition: card). (ii) That the temperature/energy unit Λ is m_e·Vol(B₃), currently a definition in the binding chain, not derived for decay. (iii) **The observable assignment, fixed before comparing**: kinematics says a two-nucleon difference with no electron is Δm_np, which would make this a −39.6 % miss, not −0.12 %. | **Highest payoff, highest fit risk.** −0.12 % is not evidence: the route was found after the target was known, and the assignment that makes it agree is the one in question. Must be pre-registered with (iii) settled by derivation, not by residual. |
| **P4: scale (C3)** | Derive E₀ instead of positing m_e/(q(q−1)). | The ×2.404 needed is O(1) at q = 1, so a new scale would have to differ from the current one already in the classical limit. The candidates that come to mind (powers of ℏ_q, Vol/ℏ²) are numerology unless forced. | A definition of the decay energy unit from the calibration cohomology (owner 2026-11-22: "𝔈 … needs scaling (coming from CAL123 hopefully)"). | Medium. Any "×2.4" scale picked to fit is a fit. |
| **P5: accept the cross-check reading (no derivation)** | Under option A the row is a consistency test of an overdetermined modulus, and its failure says that C1–C3 plus the proton identity are inconsistent. | — | That the "2" and "12" of the proton identity are not where the error is. The budget says they can't carry it: q₀ moves Q_β by only 19.5 ppb per muon-pin shift, and no q closes it. | Low. This is the honest current state, not a fix. |

**Ordering:** P3 first (pre-register (i)–(iii), F10's front, so hand over rather than duplicate), then P2's non-trace variant,
then P4. P1 is closed.

---

## 5. Recommendation

1. **Labels: option B′ (A + B).** Keep the 2026-06-26 ruling.
   - Relabel the free-neutron Q_β, m_n and Δm_np rows as "CAL-2 cross-check (overdetermined modulus; Conditional on C1–C3);
     fails ×2.404".
   - State once in the ACCURACY header that CAL-2 is pinned in the physical layer by m_p/m_e.
   - Note in the tower row that its MeV unit is the measured CAL-2 proxy, a declared second physical-layer anchor, so only
     the chart-free ratios test it.

   No number changes.
2. **Separate card: option F.** Score Q_β/m_e (or Δm_np/m_e) instead of absolute m_n, per the 2026-08-11 excision.
3. **Keep option E as the labelled backup** already ruled (E₀, m_e). Do not switch to it without a derivation of which unit
   is the right one.
4. **Derivation:** hand P3 to F10 with its three proof obligations. The observable assignment (Q_β vs Δm_np) must be decided
   by kinematics before anyone compares it with CODATA.

Card wording proposal: *"Q_β(n): calibration or prediction? (A) CAL-2 proxy everywhere, −58 % relabelled as the CAL-2
cross-check (Recommended, with B); (B) also mark the tower's Q_β unit as a declared measured anchor; (C) leave as is;
(E) switch the tower to a derived unit (m_e or E₀)."*

---

## 7. Under the owner rule of 2026-12-01: "formalize first.... only reduce fittings from here on out.. do not add"

The rule (owner-rulings #10604) changes how §2–§5 rank. An option that relabels or removes an input is allowed. An option
that adds a definition, scale or identification is reported as a choice and not adopted.

| option / path | adds or reduces fitting? | verdict under the rule |
|---|---|---|
| A (CAL-2 proxy everywhere, relabel the −58 % row as the cross-check) | relabel only; reduces overclaiming | **allowed** |
| B′ (A + declare the tower's Q_β unit a measured anchor) | relabel only; exposes an existing measured input | **allowed**, recommended |
| C (leave) | neutral | allowed, but keeps a hidden input |
| D (pin q₀ on Q_β) | impossible under C1–C3 | — |
| E (derived tower unit: m_e or E₀) | **reduces fitting**: removes a measured anchor (Q_β^exp) in favour of CAL-1 or a q₀-derived scale | allowed, and now favoured over the ruled Q_β unit. But *which* derived unit is a choice between two existing objects. Picking it by binding accuracy would be selection. The 2026-11-30 card ruled the Q_β unit before this rule; it needs an owner re-ruling. |
| F (score Q_β/m_e instead of m_n) | implements the 2026-08-11 excision; removes a double count of m_e | **allowed** |
| P1 normalisation | — | closed (negative) |
| P2 lepton in the word | adds a word and a functional | each variant is a choice; the pre-registered ones are negatives |
| P3 KMS free energy | **adds** the identification "decay energy = KMS free-energy difference" and uses an existing scale (α_bind = 8G·m_e, already defined in `WedderburnMassFormula`) in a new role | **a choice, not adoptable as is.** Formalise-first work that *is* allowed: prove in Lean what the existing objects imply. Is the KMS ratio Z_n/Z_p = q⁻² already a theorem? (Yes: `kms_spectator_cancellation_and_free_energy_sign`.) Does any existing definition force F = −Λ ln Z? (Not found.) Does any existing definition force Λ = α_bind on the decay channel? (Not found: α_bind is defined for binding.) Until one does, P3 is reported, not used. |
| P4 derive the scale | adds a scale unless forced | allowed only as a derivation from CAL-1/2/3 (owner 2026-11-22); no candidate is forced today |

**Revised recommendation:**
1. Labels: **B′ + F**. Both only reduce.
2. Put to the owner whether **E replaces the ruled Q_β unit**, since E now reduces fitting where the 2026-11-30 unit adds an anchor.
3. Derivation: formalise-first on P3's three premises (search for an existing definition that forces each). Report any premise
   not forced as a choice. No new functional is adopted.

---

## 6. Corpus-grep record

- `skills/local/calibration-and-fitting.md`: the CAL table, the 2026-06-26 ruling, the two-layer rule of 2026-06-16, the
  2026-08-11 absolute-mass excision, and the retired 0.17 % Form A (z = 1, inadmissible) cross-check.
- `docs/coordination/owner-rulings.md`: 2026-11-28 (CAL-2 relation kept as a calibration; swap back to the proton pin),
  2026-11-29 (CAL-2 carrier of record), 2026-11-30 ~22:45Z (tower unit Q_β(n)), 2026-12-01 ~00:03Z (E₀ and m_e as backups).
- `docs/audits/2026-11-21-qbeta-np-error-budget.md` + `QOU/QBeta/QBetaErrorBudget.lean`: the (3/4)·m_e bound.
- `docs/audits/2026-11-27-nucleon-split-four-strand.md`: P2, four-strand negative.
- `docs/audits/2026-11-28-qbeta-mn-dnp-c1c3-haar-schwinger-audit.md`: P2 six-strand normalisations; P3's KMS ratio, sign and
  α_bind route, not promoted.
- `folio/.../lean/QOU/Nuclear/DecayConjectures.lean`: C1–C3.
- `folio/.../lean/QOU/Confinement/WedderburnMassFormula.lean`: `alpha_bind = m_e·8·catalan_G`.
- `computations/m-p-substrate-identity-50dps.witness.json`: the "CAL-3 (Q_β)" mislabel.

Numbers recomputed here (mpmath, 40 dps, proton q₀): Q_β^exp/m_e = 1.530988583; Q_β^model/m_e = 0.636858311;
α_bind = 3.744459660 MeV; 2α_bind ln q₀ = 0.781399236 MeV (−0.1194 % vs Q_β, −39.582 % vs Δm_np); q = 1 slope 16G = 14.655.
