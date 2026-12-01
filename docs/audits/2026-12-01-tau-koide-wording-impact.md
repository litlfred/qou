# τ lepton: blocks whose wording rests on the Koide weight — proposed Conditional wording (F3c-impact, 2026-12-01)

Lead task (F3c-impact): list every block whose wording assumes the untwisted trace (X = 1, Koide Q = 2/3), and
give each a proposed Conditional wording. **No content edits are made by this note**; the list goes to the owner
on a card first.

## The condition, as it now stands

The τ value is Conditional on the generation weight being the **fibre-side** state. That is the dimension state of
the paper's fibre functor τ, which is the ordinary trace on the open strands. Koide's Q depends only on the
dimension d assigned to V₁, as Q = d²/(3(d² − 2)), and Q = 2/3 exactly when d = 2
(`KoideFibreDimension.koide_two_thirds_iff`). The paper's τ has dim τ(V₁) = 2 (`prop:spin-labels`), but as a
hypothesis (`lem:su2-emergence-dagger-unitarity`). The closed-link (pivotal) weight gives
Q(q) = [2]_q²/(3[2]_{q²}) (`KoideQVersion.koide_pivotal`), which is 1.07 % below 2/3 at q₀. The owner has ruled
"Wait for F12": the row stays Conditional until F12n settles whether dim τ(V) = 2 is forced.

## Finding

All ten blocks already mark the τ value **conditional**, so none asserts X = 1 outright. They name the condition in
superseded or vague terms instead: "topological protection of the classical q → 1 equipartition", "a Koide
hypothesis", or bare "singlet–doublet equipartition". None of them states the sharpened condition. The proposed
change is to wording only. No status and no value changes.

**Short form** (tables): *conditional: generation weight = fibre trace (Q = 2/3 ⇔ dim τ(V₁) = 2)*.

**Long form** (prose): *conditional on the generation weight being the fibre-side (open-strand) trace. Koide's Q
depends only on the dimension of V₁, and is 2/3 exactly when dim τ(V₁) = 2. The closed-link quantum dimension
gives instead Q(q) = [2]_q²/(3[2]_{q²}).*

| # | Block (file) | Current wording (excerpt) | Proposed |
|---|---|---|---|
| 1 | `prose:sm-params-lepton-masses` (`appendix-standard-model/sm-params-lepton-masses.md`, line 9) | "Conditional on topological protection of the classical q → 1 singlet–doublet Koide equipartition (Q = 2/3)" | Long form. This is the one **superseded** statement: the hypothesis was narrowed away from "q → 1 protection". |
| 2 | same block, table row (line 5) | "conditional on 1:1 Koide singlet–doublet equipartition (Q = 2/3)" | Short form |
| 3 | `conj:lepton-mass-tower-canonical` (`mass-theory/lepton-mass-tower-canonical.md`, line 27) | "the conditional Q = 2/3 Koide singlet–doublet equipartition resolvent (for m_τ)" | Long form, first clause |
| 4 | `rem:m-tau-knot-prediction` (`observations/m-tau-knot-prediction.md`, line 3) | "the conditional 1:1 Koide singlet–doublet equipartition resolvent gives m_τ/m_e ≈ 3477.4423" | Short form, inline |
| 5 | `observations/terminal-resolution-cz.md` (lines 21, 23) | "(conditional Koide Q = 2/3 resolvent)"; "the tau row is conditional on 1:1 Koide singlet–doublet equipartition" | Short form (table); long form, first clause (prose) |
| 6 | `predicted-spectra/topology-geometry-boundary.md` (line 13) | "the conditional Q = 2/3 Koide resolvent predicts m_τ/m_e ≈ 3477.4423" | Short form, inline |
| 7 | `introduction/intro-overview-key-results.md` (line 23) | "(conditional on a Koide hypothesis)" | "(conditional on the generation weight being the fibre trace, which gives Koide's 2/3 exactly when dim τ(V₁) = 2)" |
| 8 | `introduction/intro-sm-26-parameters.md` (line 5) | "quadratic Koide resolvent under singlet–doublet equipartition gives m_τ/m_e" | Short form |
| 9 | `observations/mass-comparison-table-table1-data.md` (line 6) | "(Conditional on Q = 2/3 equipartition, +0.44σ_exp)" | Short form |
| 10 | `observations/building-block-knots-table7-data.md` (line 7) | "conditional Koide Q=2/3 resolvent" | Short form |
| 11 | `appendix-knot-periodic-table/master-atlas-particles.md` (line 9) | "*Conditional (singlet–doublet equipartition)*" | Short form |

Outside the paper: the ACCURACY τ row already names the reduction (#10623) and needs no change. Its status text
could later cite `koide_two_thirds_iff` once F12n reports.

## Recommendation

Apply the wording change with the next owner-approved content pass. The change in row 1 corrects a superseded
statement; rows 2–11 sharpen vague ones. Nothing changes status or value. If F12n finds that dim τ(V) = 2 is
forced, the same blocks change once more, from "conditional" to whatever status the owner then rules.
