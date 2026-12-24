# The muon-proton q₀ gap: which premise fails? (2026-12-23)

Thread "Explain the muon and proton q0 gap" (owner, 2026-12-23: *"Launch siblings"*). Work items `qou-6gf9`, `qou-q0pl`, `qou-694w`.
Preregistration (committed first, 511e5733ea), probe and output: [`computations/probes/mu_p_pin_premises/`](../../computations/probes/mu_p_pin_premises/).
Diagnostic only: no correction is proposed, q₀ is not re-pinned, no scored row moves. CODATA 2022 is on the comparison side only.

## Result

No derived correction closes the gap. The gap rules out the joint claim that both mass laws are exact at one q₀ with the constant 12.
Of the premises, the exactness of the muon relation is the likeliest to fail. That last step is Conditional on the Form C formula for α.

The premises: (P1) m_μ/m_e = Vol(4₁)/ħ_q² exactly; (P2) the proton law has the same carrier with coefficient 2; (P3) F_Bor with normaliser
[3]_q!/q³; (P4) the constant is 12; (P5) one common q₀; (P6) no electromagnetic term in the proton law.

## A. The electromagnetic term does not close the gap

| term added to the proton law | gap left (ppb of q₀) | m_μ | 1/α, Form C |
|---|---|---|---|
| all three quark pairs, derived weight (ruled 2026-11-20 16:44) | 11.614 | +211.21 ppb | −0.024 ppb |
| adjacent pairs only, derived weight | 7.039 | +128.01 ppb | +31.24 ppb |
| adjacent pairs only, weight 1/3 (superseded) | 0.443 | +8.06 ppb | +76.31 ppb |

The ruled term is zero as an operator: Q₁₂ + Q₂₃ + Q₁₃ = 0 on the proton weight space (Lean `QPairP_eq_sum`).
Only the last row nearly closes the gap. It drops one quark pair, so it is not a function of the braid (Lean `QAdjp_not_comm_A₁`),
and it uses a weight that the derived quantum trace replaced.

**Correction to a record of 2026-12-22.** The owner ruled that the proton pin uses the two-term trace, "the same trace as the scoreboard
and the β-decay routes". That trace is the first row, so the two-term pin equals the one-term pin and Form C stays at −0.024 ppb.
The +76.31 ppb in `computations/probes/q0pl_formc_two_term_pin/RESULT.md` was evaluated at the third row. Production was never affected:
`per_observable_100x_status.py` asserts that the two pins coincide.

## B. If the muon relation is exact, the constant is not 12, nor any simple fraction

Keeping P1, P2, P3, P5 and P6, the constant must be 11.999552 ± 0.000047, so 12 is 9.49σ away. The simplest rationals in the 1σ, 2σ and
3σ windows are 24251/2021, 22139/1845 and 20375/1698. No rational of denominator below 1698 survives at 3σ. So replacing the 12 by another
count, index or low-loop rational invariant cannot save an exact muon relation.

## C. The integer 12 is unlikely to be chance within a natural family

The 12 was found by matching, so the gap could have been the miss of a coincidence. In a family of 6318 laws fixed beforehand (9 prefactors, 9 braid
words, 6 q-integer products, 13 powers of q), 26 distinct laws come within 20 m_e of the proton. Only the published one has a constant
as close to an integer. About 0.023 such hits are expected by chance. The family was itself chosen after the law was known, so this is
moderate evidence that the constant is 12, and not a derivation of it.

## D. The proton and α agree; the muon is the outlier

| source | q₀ relative to the proton pin (ppb) |
|---|---|
| proton law, constant 12 | 0 ± 0.0008 |
| 1/α, Form C | +0.0035 ± 0.0224 |
| muon relation | +11.614 ± 1.223 |

Proton and α agree at 0.16σ. The muon differs from each by 9.49σ. **Conditional:** Form C contains chosen pieces, so it is not an independent proof.
It fits what is already on main: the muon relation is derived only as a leading term (ruling 2026-12-14).

## Why this gives no correction

The next derived term of that same series is +7.3 %, about 3.5 × 10⁵ times the needed −2.11 × 10⁻⁷ and of the opposite sign. So the series
does not explain why the muon relation holds to 2 × 10⁻⁷. The open question is whether, and why, its higher terms cancel, not which small term to add.

## Literature

- Corpus, read and not redone: `2026-11-20-two-term-qed-covariance`, `-derivation`, `2026-11-20-alpha-em-two-term-q0-pull` (which already put the
  residual on the muon side using Form B), `2026-12-06-muon-identity-correction-scope-a-negative`, `2026-12-07-muon-relation-quantum-volume`,
  `2026-12-14-type-b-pole-split-muon-clause`, `2026-12-18-muon-conditional-six-step`, `2026-12-18-proton-twelve-history-and-arithmetic-readings`.
- Outside: *Precision Muon Physics* (arXiv:2611.23043), read through an automated summary, not checked against the PDF. It gives the mass ratio as
  206.768281(4) from the muonium hyperfine splitting and 206.768277(24) from the magnetic moments. The model value 206.768326 is about 2σ from the
  second, so the 9.5σ rests on the hyperfine route. No newer value that would remove the gap was found.

## Scope

A is structural for the ruled term and a measurement for the other two. B is exact arithmetic given the premises and CODATA. C holds for the stated family only.
D is Conditional on Form C. All predictions A1, A2, B1, B2, C1 and D1 held. The first run stopped in part C on a sign error in the 2×2 Hecke
matrices, caught by the braid-relation check; it was fixed before any part C number was printed.
