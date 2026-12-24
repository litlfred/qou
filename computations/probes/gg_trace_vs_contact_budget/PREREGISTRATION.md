# Pre-registration: is the contact count the wrong part? γγ Markov-trace bond vs contact budget (²H)

Written and committed before any number in this directory is computed. Owner question 2026-12-05 15:08 ET: "Are we using the right weights and braiding?" Coordinator instruction: replace the contact count with a Markov trace on a γγ-selected word, start with ²H (and ³H), compare with the contact-budget row, nothing wired.

## Literature and corpus first
- Corpus: `docs/audits/2026-11-15-gg-rule-rescopes-old-letter-binding.md` (γγ covers bond letters; old-letter numbers superseded; Lean b₃ results are generic-weight and stand). `computations/probes/h2_gg_atom/` (PR 7741): γγ nucleon V³ or V⁶; only V³ bonds pass reading 3 at s = 4, 5 with the T_w0 electron. PR 12113: colour-singlet Ocneanu weight is exactly 0 at z_D.
- This probe adds no Hecke trials. It reads committed witnesses (stage 1). Stage 2 (³H, nine strands) is a new compute and is NOT run here; it is named as the next step.

## Question and scope
Scope (a): a diagnostic on one construction, not an exclusion. Nothing is wired, no fit.
The contact budget gives ²H one edge, with bond weight b_pair/2 (reading R-b, Conditional). The γγ route gives ²H a trace ratio ρ = tr(x K)/tr(x) for the bond letter K = V³. Dimensionless comparison only, because the map from a trace ratio to MeV is the open normaliser (bean qou-brng).

## Quantities, fixed before computing
- Q1: −ln ρ for every committed (m ∈ {3,6}, electron T_w0, order ∈ {pe, ep}, K = V³, s ∈ {4,5}) row that passes reading 3. At most 8 rows, read from `h2-gg-atom.witness.json`; no new trials.
- Q2: the implied normaliser α = B_AME(²H)/(−ln ρ) for each row, and α/b_pair (b_pair from the production evaluator, q₀ proton pin).
- Q3: a flag: does −ln ρ differ between orders pe and ep (order dependence)?

## Outcomes
- (i) |−ln ρ| ≤ 1e-3 for the rows: the γγ bond is weak, and a Markov trace ratio alone cannot supply a deuteron-size bond at any natural normaliser; the weights or the normaliser are what is wrong, not the contact count.
- (ii) −ln ρ between 1e-3 and 0.3: α is large and must be derived; report α/b_pair.
- (iii) larger: the γγ bond is a candidate source of the full contact weight.
- Order dependence (Q3) is reported, not used to choose a row.

## Not decided here
Whether the cap, the weights or the braiding is wrong. This probe only separates the trace weight of the bond from the contact count.

---
# Addendum 2 (2026-12-05, before the ²H/³H nucleus run): CORRECTION and the α-free test

**Correction to the section above.** The rows read by stage 1 come from `h2_gg_atom`, whose "atom" is nucleon (strands 0–2) + electron (3–5), and whose bond joins two such atoms: that is the **H₂ molecule**, not the deuteron. Comparing its bond trace ratio with the deuteron binding of 2.2246 MeV was a category error of mine. The "α ≈ 853 MeV" numbers in `results.md` are therefore about the H₂ bond and carry no information about nuclear normalisation. This is recorded here before any new number is computed; `results.md` is corrected in the same commit as the results below.

## New test (nuclei, no electron)
²H = nucleon block on strands 0–2 + nucleon block on strands 3–5 (6 strands). ³H = three blocks on strands 0–2, 3–5, 6–8 (9 strands). γγ nucleon block = Vᵐ, V = σ₀σ₁⁻¹, m ∈ {3, 6} (the only m that passed reading 3 on three strands, `h2_gg_atom`). γγ words carry no flavour, so p and n are the same word (stated before computing; ³H and ³He are not separated here).
Bond letter Kₛ = Vˢ-type vertex `σₛσₛ₊₁⁻¹` cubed (V³ at site s) on the junction, s ∈ {1, 2} for the junction at strands 2|3 and s ∈ {4, 5} for the junction at 5|6.
Trace: convention D Markov trace, z_D = q³/(q²+1), proton pin, mpmath 40 dps, same code as `h2_gg_atom` (`kct`, `base`), exact in that arithmetic, no float.

**Trials (all, fixed now):** ²H: 2 values of m × 2 sites = 4 rows. ³H: 2 values of m × (2 × 2 site pairs) = 8 rows. Calibrations: C1 the bare block reproduces the committed `h3_nucleon` characters (V³ χ_(2,1) at level 3 = 1.9942, V⁶ = 1.9768); C2 ratio with K = none is exactly 1 on 6 and 9 strands. Total 12 + 2 checks. Reading 3 is reported per row, not used to select.

**Quantity.** ρ₂ = tr(x K)/tr(x) for ²H; ρ₃ = tr(x K K′)/tr(x) for ³H; R = ln ρ₃ / ln ρ₂ with the same m and the same site of the first bond. Also the additivity defect ln ρ₃ − (ln ρ₂(s) + ln ρ₂(s′)).
**Targets, from the corpus and not tuned:** AME B(³H)/B(²H) = 3.81; contact budget (PR 12115) 6.0/1.14 = 5.3; a two-bond chain with additive bonds 2.
**Outcomes:** (i) R within 10 % of 3.81 for some row; (ii) R near 2 (additive, no cross term); (iii) R elsewhere. Rows are all reported; no row is chosen by the result. Scope (a) per row: one construction (γγ nucleon, V³ bond). A negative here does not exclude γγ bonds in general.
