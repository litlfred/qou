# The muon gap: every route tried and why it failed (2026-12-26)

Bean `qou-6gf9`. Read this before trying anything new on the gap. It collects results and adds none.

**The gap.** At the proton value of q₀, `Vol(4₁)/ħ_q²` is 211 ppb above the measured `m_μ/m_e` (9.5σ). A correction must be −2.11e-7 ± 0.22e-7 on the muon. On the proton it may be at most 0.67 % of that (3σ, conditional on Form C for α).
Factors in the table are the size of the effect divided by the size needed. PR numbers are given where the audit is not yet on main.

## On the muon side

| route | outcome | source |
|---|---|---|
| higher loops of 4₁ (Kashaev, state integral) | 1.9e3 to 3.5e5 times too large | `2026-12-06-muon-identity-correction-scope-a-negative`, `2026-12-23-muon-series-collapse` |
| the loops cancel in some chart | impossible in ħ_q (Lean) | `2026-12-23-muon-series-collapse` |
| a quantum volume in place of `Vol(4₁)` | 159 to 6859 times today's residual | `2026-12-07-muon-relation-quantum-volume` |
| another chart, or shifted dilogarithms | no hit in ħ_q | `2026-12-14-muon-readout-chart-search` |
| twisted torsion | 1e4 to 1e6 times too large | `2026-12-18-muon-conditional-six-step` |
| exponentially small sectors | 6e4 times too small, others 1900 times too large | `2026-12-26-muon-nonperturbative-sectors` |
| A-polynomial, Jones value at q₀ | 1.6e5 times too large | `2026-12-26-muon-figure-eight-ye-closure-audit` |
| descendants of the q-series, 3D index | never exact; closest 451 times too large | PR #19848 |
| q-dependent volume, incomplete structures, Dehn fillings | 2.2e4 times too large or more | PR #19813 |
| cutoff of the state count | 1.6e4 times too strong or 1e14 times too weak; hits the proton too | PR #19768 |
| a relation among the muon states | must have degree 147 to 176; none known | PR #19812 |
| a small offset from a ruled word | 33 times too large at best | PR #19812 |
| positive dressings of the muon | wrong sign | `2026-12-05-mu-p-positive-dressing-no-go` |
| the next term of a general lepton rule | no such rule in seven classes | PR #19836 |
| mixing with the tau (the law as a diagonal entry) | no non-zero map joins the two words (Lean) | `2026-12-28-muon-five-leads` |
| a premise that needs an arithmetic connector | fixes ratios only, and makes the proton three muons | `2026-12-28-muon-five-leads` |
| the five-fold turn of the muon's strip | does not select one block | `2026-12-28-muon-five-leads` |

## On the proton side, or shared

| route | outcome | source |
|---|---|---|
| a correction to the 6 from the Borromean trace | right sign, 38 times too large | PR #19742, Lean #19749 |
| another constant than 12 | needs 11.999552; no simple fraction | `2026-12-23-mu-p-pin-premises` |
| electromagnetic term in the proton law | the ruled term is zero | `2026-12-23-mu-p-pin-premises` |
| a shared scale, or a missing power of q | moves the gap to α; no half-integer grading works | PR #19754 |
| writhe, framing, ribbon twist | 0 on the muon, or far too large | PR #19755 |
| any difference between the two words | none has the right size and spares the proton | PR #19829 |

## On the measurement side

| route | outcome | source |
|---|---|---|
| muonium hyperfine theory | 916 Hz short; no term or input supplies it | PR #19827 |
| a force between electron and muon in the model's own muonium | the pairings on main have no energy | `2026-12-28-muon-five-leads` |
| other measurements | moment ratio 2.1σ, 1S–2S 0.3σ: they neither confirm nor remove the gap | `2026-12-26-muon-nonperturbative-sectors` |

## Near misses not to be rediscovered

| coincidence | why it is not a result |
|---|---|
| `α² m_e/m_μ` = 2.6e-7 | the tabulated mass is that of a free muon; the proton would feel 11 % of it |
| ħ⁴ term of the Faddeev readout, 0.946 times the need | depends on a chart that nothing forces |
| Simpson readout, +2.12e-7 | measured against `V/(log q)²`, another leading term |
| `−2w²`, `−h⁴/8`, `−h⁴/9` | 16 small fractions fit within 1σ |

## What is not excluded

- Six routes that fail only because they move the proton. That limit assumes Form C for α, which has underived terms. The list is in `2026-12-28-muon-five-leads`.
- A premise that singles out the muon and is not a function of its word, its trace, its volume or the invariants of 4₁. None is known.
- A change in the measured value. A better muon to proton moment ratio (MuSEUM) tests this without bound-state theory.
- Failure of the muon law itself: it holds only as a leading term by definition.
