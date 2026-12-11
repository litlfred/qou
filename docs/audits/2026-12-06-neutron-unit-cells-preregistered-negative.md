# Neutron-mass energy-unit cells: 80 corpus-named variants, none within 1 % (2026-12-06)

Scope (a). Follows `2026-12-06-neutron-mass-offset-decomposition.md` (PR 12419). Owner choice 2026-12-06 "Lumped Q, chase the unit". Nothing wired; no row changes.
Preregistration: `computations/probes/neutron_unit_cells/PREREGISTRATION.md` (written before the run). Probe and `result.json` beside it.

## Literature and corpus first
Every candidate is an alternative the corpus already names: tower (ruled 1/(1-h^2), bar-pairing q/(q^2-q+1), one-step, none, 1/(1+h^2)), unit (class m_e/f, order-zero, m_e/(h z), m_e/(h z^2) from the 2026-12-04 card), per-state ([2]^3/3, [2]^3/[3], [2]^2/[3], none). No outside source fixes any of them; the sqrt(5) flag audit found none either.

## Result (proton q0, target Q = 0.78233341 MeV)
* 80 cells, product of the three families, scored in absolute Q = |eps(V^3)| E0 s.
* **0 within 1 %.** Null expectation 0.999 hits (log-span 1.602). **0 single-change cells within 1 %.**
* Closest: bar tower x m_e/(h z) x [2]^3/[3] gives Q = 0.81161 MeV (+3.74 %), three factors changed from the ruling, so it cannot count as a derivation even if it were nearer.
* Closest with two changes: bar tower x m_e/(h z), ruled per-state, Q = 0.82344 (+5.25 %).
* The Markov cell (-486 ppm label, per-state s = 1) sits at the low end of the grid; its best cells are listed in `result.json` and are all far from target.
* The reference cell reproduces the scored Q to 1e-25 (assert in the probe).

## Reading
Scope (a) negative: no combination of the corpus-named tower, unit and per-state alternatives reproduces the needed factor 0.824947, so the +177 ppm is not a choice among these named options. This constrains combinations, not ingredients. The missing factor lies outside this named set (an energy unit not yet named, or a term of the EM size recorded in PR 12419).

## Not done
The tower series itself (qou-y3bm) is open and was not rederived here; the candidates only vary its closed form. Deriving the unit from first principles would need a new object, which is not attempted without a preregistered candidate.

## Backup arm: split strong/EM bookkeeping (owner standing rule 2026-12-06), side by side
Preregistered in the addendum before the run: Q = Q_cell + Delta_EM with the derived closed form Delta_EM = m_e eps_flavour(V^3)/(3(q^2-1)) = -0.056506 MeV, added to each of the 80 cells, same 1 % rule.
* **2 cells within 1 %** against a null of 1.0. Rule: notable only if hits exceed 2x the null, so **not notable** (flag only).
* Best, single change: unit m_e/(h_A z) (the 2-braid Hopf alternative of the 2026-12-04 card, which the owner did not adopt) with the ruled tower and per-state factor, plus Delta_EM: Q = 0.784159 MeV, +0.233 % on Q. Second: same unit, no tower, Q = 0.775906 (-0.82 %), two changes.
* Reading: this is a selection among 80 cells after a first null; it is a flag, not a derivation. It is conditional on EMInsertionAddsToQ, on a unit the owner has not adopted, and nothing is wired. Worth a derivation attempt only if the 2-braid Hopf unit gets an independent reason (the card's own reason was that the electron does not interact, which is the owner's open objection).
