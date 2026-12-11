# N-table drain check: #13288 and #13315 (2026-12-11)

Independent check, requested in the Dec 11 merged-PR review (sibling S-B), of whether each N-table
retirement in #13288 (Wave 1) and #13315 (Wave 2) is a derivation or a relabel. Owner card answer
(14:48Z): *"Reinstate, keep N13 cited"*: N5, N8, N15, N43, N44 return as counted choices; N13 stays a
cited premise. No measured value enters any statement checked.

## Literature first

Ocneanu–Jones trace: Jones, Ann. of Math. 126 (1987) §5–6 (cited premise for N13). Tracial states on full
matrix algebras (N33): Goodman–de la Harpe–Jones (1989) ch. 2. Ribbon axioms used by N30: Turaev (1994) ch. I.

## Verdicts

Rule used: a discharge is a derivation if the Lean theorem proves the content of the choice from earlier rows
or axioms; it is a relabel if the choice reappears as a hypothesis, a structure field, an ansatz, or a new
selection criterion. Read from the Lean statements on main.

| Row | PR | Verdict | Why |
|---|---|---|---|
| N2 → N1 | 13288 | Derivation | H₃ computation over a domain: exchange equations force f0=f1=p0=p1=0 (`hecke_exchange_forces_neutral_unconditional`). |
| N8 → N26+N37 | 13288 | **Relabel** | `decide` enumeration of two-strand words of length ≤ 2. The rule "neutrino = minimal chiral single-component closure" is new; it is not in N26 (N26 asks for pure braids, and σ₀^{±1} is not pure). |
| N15 | 13288 | **Relabel** | Lean proves only 4D²q² = (1+q²)² ⇔ 2D = ±[2]. No Haar functional appears; the choice "dressing = Haar RMS" is not derived. |
| N30 → N34 | 13288 | Mostly derivation | Colour factors (λ³q⁴ = −1, m = λ⁴, m³q¹⁶ = 1) follow from ribbon axioms on N34's datum (`meson_factor_forced`). Residual: the multiplicative/singlet reading of the colour factor, and the cube-root convention s = κ⁻¹ (unique only over an ordered field). |
| N33 → N13 | 13288 | Derivation | Tracial state on a full unit algebra has equal weights 1/dim. Standard. |
| N42 → N12+N34 | 13288 | Derivation (given N12) | Vacuum stabiliser forces a neutral V-line, then 6y_Q = ±1. |
| N48 | 13288 | New premise | Combinatorics is real; "two bipyramid apexes with the same spin–isospin state is forbidden" is a new physical premise, not in N46. |
| N49 → N47 | 13288 | Derivation (definitional) | Contact = touching at the N47 spacing; six `decide` checks. |
| N13 → cited premise | 13315 | **Relabel** | The Markov/loop-contraction identity is a hypothesis (`hloop`). Moving a choice to a cited premise is honest only if it is still counted. |
| N5 → N26+N1 | 13315 | **Relabel** | Parity by `omega`, a group identity, S₃ order 3. The genus window g−1 < 3 (three generations) is chosen, and the connector conjugacies are structure fields of `ArtinB3Target`. |
| N43 → N46+N47 | 13315 | **Relabel** | Hypotheses ha, hd, hmu, hCompton, hTD carry the content; conclusions are linear arithmetic; clause (d) evaluates the Otsuka formula. |
| N44 | 13315 | **Relabel** | The multiplicative ansatz s_k = z_D α^k and the target (q+q⁻¹)s₄ = 1 are hypotheses; uniqueness of α is a quartic root argument. |

Summary: of 12 retirements, 5 are derivations (N2, N33, N42, N49, mostly N30), 1 adds a new premise (N48),
and 6 are relabels (N8, N15, N13, N5, N43, N44). After the owner's answer the four counted rows come back (N15 shares a row with N12; N13 stays cited): 16 → 20 on main of Dec 11, which already holds N50–N54 from the nuclear constants audit.
No measured value enters any of these Lean statements, but N43 carries nuclear physical quantities
(m_N, m_π, ħc) as variables in a "retirement".
