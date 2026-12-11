# Hadron-table rows that still quote a fitted or selected anchor

**Date:** 2026-12-01 · **Branch:** `claude/hadron-fitted-anchor-inventory-2026-12-01`
**Asked by:** the M_tower lead after #10621: *"the hadron table rows that still quote a fitted anchor, each with its
derivation status; no new fitting (#10604)"*. Owner rule #10604, verbatim: *"formalize first.... only reduce fittings from
here on out.. do not add"*.
**Status:** inventory only. No label, number or content is changed here. The "reduce-only move" column lists what the rule
permits, for a card.

**Sources.** `computations/scorecard-epistemic-status.witness.json` (the per-row status registry that the generator
renders into `ACCURACY.md`); ACCURACY.md Tables 3.1a, 3.2a, 3.4a and their notes;
`appendix-knot-periodic-table/master-atlas-hadrons.md`; `skills/local/calibration-and-fitting.md`; owner-rulings;
the audits linked per row.

**Anchor kinds.**

- **CAL**: one of the three ruled calibrations (or its declared physical-layer proxy). Allowed by definition.
- **MEAS**: a measured value used as an anchor outside CAL-1/2/3. Declared, but it adds an input.
- **SEL**: an object (pair, branch, cell, word) chosen against the target. This is a fit under the fitting discipline even
  with no continuous parameter.
- **RULED**: a choice fixed by an owner ruling and not derived. Not a fit against data, but a free choice.
- **STRUCT**: an integer or factor read structurally, with no derivation on record.

---

## 1. Inventory

| # | row (table) | status | anchors it quotes (kind) | derivation status of each | reduce-only move (no new fitting) |
|---|---|---|---|---|---|
| 1 | m_p (3.1a) | Calibration (q₀ pin) | m_p/m_e (**CAL**, CAL-2 physical-layer pin, two-layer rule 2026-06-16); the **"2" and "12"** in m_p/m_e = 2(Vol(4₁)/ℏ_q²)F_Bor − 12 (**STRUCT**, #8967, #8809) | the integers are readings, not derived. The 2026-11-29 routes to derive the 12 came back as negatives (owner: keep all routes open). The muon cross-check wants 11.99955 (budget §2): diagnostic, not evidence. | none needed for the pin row. The STRUCT integers feed **every** q₀-dependent row, which is the one anchor in the hadron table that the rule cannot reduce by relabelling. Deriving the 12 is the reduction. |
| 2 | m_π± (3.1a) | Calibration | m_π± (**CAL**, CAL-3 proxy) | by definition | none |
| 3 | m_K±/m_π± (3.1a) | **Selected** | (i) fusion pair **(3,4)** (**SEL**, scan rank 1/78); (ii) EM addend **scale** (α/π)·m_π² (**SEL**, picked from four candidates by closeness to the residual); (iii) EM **form** 1 + log(1+ℏ_q) (**SEL**, jet matched to data, then named); (iv) α_em Form B (Conditional: the additive form, `bringZeroMode`) | (3,4): not derived. Channel choice, clasp words, label embeddings and dictionary indices are all excluded in Lean (`MesonTwelveDimChannels`, `MesonRatioSelectionStatus`, `MesonLabelEmbeddings`); the typed crossing is blind to strangeness (#10611). The EM scale and form are not derived, and the term is not Dashen's (`dashen_equal_em_lowers_ratio_real`). α arms move the row by ≤ 0.05 ppb. | (a) **Drop the "Beats 100× σ_exp: Yes (0.20x)" credit** on a Selected row, or annotate it. Accuracy on a selected row is not a precision win. (b) Optionally score the **core alone** (−101 553 ppb, still Selected on (3,4), no EM selection) beside the full row, so the EM selection is visible. Both only remove. |
| 4 | m_K± (3.1a) | Selected (dependent) | inherits row 3 × m_π pin | as row 3 | same as row 3. Already labelled "not an independent test". |
| 5 | m_n (3.1a) | Conditional; **calibration cross-check, fails ×2.404** (#10621) | Q_β via C1–C3: the weight-trace functional (**RULED** D1 = A, 2026-11-20), the element V³ (**RULED**, γγ selection rule; unique cost-minimal proved), E₀ = m_e/(q(q−1)) (**RULED/posited**, C3), the tower factor 1/(1−ℏ²) (**RULED** 2026-09-03; series not derived, `qou-y3bm`) | C1, C3 not derived. C2's uniqueness is proved (`frobeniusSelected_all_pos_unique`). The gap is 81 % at q = 1 (`QBetaErrorBudget.lean`). | (a) Score Q_β/m_e instead of absolute MeV (the 2026-08-11 absolute-mass excision; option F of #10603, not chosen on the B′ card, so it needs a fresh card). (b) Nothing to remove: the RULED choices are rulings, not fits. |
| 6 | Δm_np (3.1a) | Conditional; calibration cross-check | as row 5 | as row 5 | as row 5 |
| 7 | Free n → p e ν̄ Q_β (3.4a) | Conditional; calibration cross-check | as row 5 | as row 5 | as row 5 |
| 8 | 3D K_A plaquette exact, M3a (3.2a) | **Selected** | the ²H start value 2.265 MeV = **the grid cell nearest AME out of 6 models × 4 charts** (**SEL**; owner scope note 2026-11-25); model G2_intra_casimir with non-γγ V2 all-pairs Fierz bonds (**SEL**, not the ruled γγ bond); E_osc = m_e/(q₀−1)² chart (pre-registered, not tuned, but chosen as the cell) | not derived. The same model gives −89.9 % in the E₀ chart, and 0.08–1.4 keV with the ruled γγ bond. | **Remove the K_A rows from the binding headline** (ACCURACY §2 row "2. Binding Energy" quotes `7.13%` and "+1.8 % ²H, +3.65 % ⁴He" from the selected cell) and keep them as a scoped, Selected exhibit. Or report the whole 6 × 4 grid so the selection is visible. Either only removes. |
| 9 | Analytic Hoefsmit cumulant, M5a (3.2a) | Selected | starts from the same selected ²H cell (**SEL**) | as row 8 | as row 8 |
| 10 | Self-bound Jacobi variational, Hall–Post η₂ (3.2a) | Selected | same ²H start (**SEL**); the η₂ variational family (**SEL** of trial family) | not derived | as row 8 |
| 11 | Self-bound Jacobi variational, unrestricted η_A* (3.2a) | Selected | same ²H start (**SEL**) | not derived | as row 8 |
| 12 | Ruled trace pipeline (3.2a) | Conditional | γγ bond V(2)³ (**RULED**, cheapest-passing rule, not by binding); tower E₀ factor (**RULED**); p = n cell | not derived | none (no fit). Already Conditional. |
| 13 | Derived colour-fidelity tower, provisional (3.2a) | Conditional | MeV unit = measured Q_β(n) (**MEAS**, declared #10621); measure τ(P_k), vacuum form S, sign, stretch principle, bond premise P (**RULED**, all listed in the row note as relaxable) | not derived. Chart-free ratios fail by construction (B₃/B₂ = 2, B₄/B₂ = 3; `AmeBindingNotPairwise`). | **Replace the MEAS unit by a derived one** (m_e, CAL-1; or E₀^tower): this removes an input. It needs an owner re-ruling of the 2026-11-30 card. The choice between m_e and E₀ is itself a RULED choice and must not be made by binding accuracy. |
| 14 | 1D symbolic Hecke chain / Q-CLT (3.2a; also the ²H, ³H rest-mass rows of `mass-table-comprehensive`) | Unclassified | "zero-fit" per its witness; B = −α ln\|τ_M\| with the binding scale α (**RULED**/unclassified) | no corpus artefact classifies it | classify it (labelling only) |
| 15 | GMO deviation ratio (eightfold-way, not an ACCURACY row) | sign Derived, magnitude Open | none (q₀ only; −((q−1)/(q+1))² is (a,b,c)-independent) | parameter-free | none: no anchor |
| 16 | π⁰ from the typed crossing (#10598/#10611; audit-only, not scored) | not scored | antiquark rule R2 (**RULED-candidate**, textual support only); C-average (forced given two stated properties, `reynolds_unique`) | R2 not derived; the literal-flavour reading flips the sign | keep unscored (already) |
| 17 | π⁰, η, ρ, ω, Δ, Λ, Σ, Ξ, Ω⁻ (master atlas) | Open | no number, so no anchor | — | — |

**Master atlas hadron rows** (`master-atlas-hadrons.md`): the π±, K/π, K±, p, n and Δm_np rows render the same values and
statuses as rows 1–6 (π± "Calibration Pin", K/π and K± "Selected ((3,4) fusion pair scan-selected)", p "Calibration Pin
(Arm P)", n and Δm_np "Conditional (C1–C3, base only)"). They have not yet received the #10621 "calibration cross-check"
wording for n and Δm_np. That is a labelling sync, not a new decision.

---

## 2. Summary

- **Rows carrying a fit against the target (SEL): 6.** m_K/m_π and m_K (pair + EM scale + EM form), and the four K_A /
  variational rows of Table 3.2a (the ²H cell nearest AME). Every one is already labelled **Selected**. None is hidden.
- **Where a Selected row is still credited as a precision or accuracy win** (a reduce-only fix exists):
  1. m_K/m_π: "Beats 100× σ_exp: Yes (0.20x)" (Table 3.1a) and the assessment sentence "beating the 100× experimental
     precision target".
  2. The §2 summary row "2. Binding Energy" headline: `7.13%` (K_A), "+1.8 % ²H, +3.65 % ⁴He", from the selected cell.
     It says "(selected cell)" in bold, but it is still the headline number for A ≤ 4.
- **Measured anchor outside CAL-1/2/3: 1.** The colour-fidelity tower unit (declared in #10621). Reducible by a derived unit
  on an owner re-ruling.
- **STRUCT anchor upstream of everything: 1.** The "2" and "12" of the proton identity. This cannot be reduced by
  relabelling, only by a derivation.
- **RULED, not fitted:** C1–C3 and the tower factor (neutron rows); the γγ bond rule and E₀ (ruled pipeline); the
  colour-fidelity measure, vacuum, sign and stretch principle. These are free choices on the record, not fits.

## 3. Proposed card (reduce-only options)

*"Hadron table: remove the precision credit from selected rows?"*

- (a) Annotate or remove "Beats 100×: Yes" on m_K/m_π and m_K, and in the K/π assessment sentence. **(Recommended)**
- (b) Move the K_A selected-cell numbers out of the §2 binding headline (show the ruled pipeline and the tower there). Keep
  Table 3.2a as a scoped exhibit. **(Recommended)**
- (c) Sync the master-atlas n and Δm_np rows to the #10621 cross-check wording.
- (d) Re-rule the tower unit to a derived one (m_e or E₀): removes the measured anchor.
- (e) Leave as is.

Each option only removes a credit or an input; none adds a parameter, word or definition.
