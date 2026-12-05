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
