# Scale factors and the q^k grading in the muon and proton laws (2026-12-26)

Bean `qou-6gf9`. Owner, 2026-12-26 10:53Z: *"Other scale factors? Something not accounted for on the q^k filtration?"*
[Preregistration](../../computations/probes/mu_p_scale_and_grading/PREREGISTRATION.md), [probe](../../computations/probes/mu_p_scale_and_grading/probe.py),
[output](../../computations/probes/mu_p_scale_and_grading/probe.out.txt). Diagnostic only: nothing is wired and no pin moves.
Follows [the proton-word audit](2026-12-26-mu-p-proton-word-shift.md) of the same day. The muon law's own expansion belongs to a sibling thread.

## Result

**No missing power of q and no shared scale closes the gap. The gradings the two laws do carry fit one rule, given in part 4.**

## 1–3. Gradings and scales

| missing factor | what closing the gap needs | reading |
|---|---|---|
| `q^k` on the muon carrier | `k = −2.0·10⁻⁶` | a grading is a whole or half number; one unit is 11 % |
| `q^k` on `F_Bor` | `k = +2.3·10⁻⁶` | same |
| `q^k` on the 6 | `k = −3.6·10⁻⁴` | same |
| one scale `λ` on both ratios (the electron unit) | `λ − 1 = −1.58·10⁻⁶`, with q moved by −75 ppb | leaves q 9.5σ from the α pin, so it moves the gap to α |
| any half-integer powers up to `q^±6` on all three slots at once | 13,750 combinations, none within 3σ | the laws as written are the closest; the next best misses by 27,000 ppb |

The scale `λ` cancels in `m_p/m_μ`, so that ratio alone fixes q, and this is what the fourth row tests. It is conditional on Form C, whose agreement with the
proton pin is 0.16σ. A wrong electron unit would have to be wrong in Form C as well.

The third row of gradings covers a filtration degree lost in any one slot or in several at once. A missing degree costs 11 % and the gap is 0.00002 %.

## 4. The gradings that are there

The proton law has the factor `q⁻³` in `F_Bor`; the muon law has none. The exponent sums (writhes) of the words are 3 for the electron `σ₀σ₁σ₀`,
`4 − 1 = 3` for the muon `σ₀⁴σ₁⁻¹`, and 0 for the proton `(σ₀σ₁⁻¹)³`. So both laws satisfy

  grading of the law for X = writhe(X) − writhe(electron): 0 for the muon, −3 for the proton.

Equivalently the factor is `χ(X)/χ(e)`, where `χ` is the trivial character, which sends each crossing to q.

**Status: a reading, not a derivation.** The rule was noticed after both exponents were known, and the sign convention is a choice. For the proton alone it is the known
`k = −ℓ(w₀)`, because the electron word is the lift of the longest element of S₃. What is new is that the same rule also gives 0 for the muon. A test is the tau: its two
recorded words have writhes 1 and 5, so a tau law of this shape would carry `q⁻²` or `q²`. No such law is on record. The rule does not change either number.

## 5. Fractional corrections: which trace weights are possible

The first audit left corrections with a fractional coefficient open. The proton word acts as the identity on both one-dimensional blocks of the three-strand Hecke algebra, so a
normalised trace moves the 6 only through its weight `p` on the two-dimensional block:

  `S = 6 (1 − (p/2) h⁴ [3])`, which needs `p = 0.0128`.

**A positive Markov trace cannot have such a weight.** Such a trace has one parameter `a = q^N`, and its weight on the column of k boxes is a positive multiple of
`∏_{j<k} (a q⁻ʲ − a⁻¹ qʲ)`. For `q > 1` the factors become negative as j grows. If no factor vanished, the first product to include a negative factor would be negative. So a factor
vanishes and `a = q^N` with N a whole number. For `a < 1` the same argument applies to rows and gives a negative whole N, with the same `[N]²`.

| N | 1 | 2 | 3 | 4 | infinity |
|---|---|---|---|---|---|
| `p` at the pin | 0 | 0.495 | 0.586 | 0.618 | 0.657 |

There is nothing between 0 and 0.495, and the gap needs 0.013. The regular trace of the group algebra gives 2/3. So in this class the correction is either absent or at least 38 times
too large. Lean: `rank_integral`, `four_le_qSeq_sq` (sorry-free, not in this PR). Wenzl's weight formula is an input.

**Preregistration score.** Predictions 1 to 3 held. Prediction 5 said "0 or at least 1/2"; the value at N = 2 is 0.495, because 1/2 is its limit at q = 1.

## Scope

- **(b):** part 5 for positive Markov traces. Parts 1 and 3 for half-integer gradings up to 6 in these three slots.
- **Conditional on Form C:** the shared scale.
- **Not covered:** traces that are not Markov traces; readings that are not traces; the choice `ħ = 1 − q⁻¹` inside the muon law (sibling thread).

## Literature

Wenzl, *Hecke algebras of type A_n and subfactors*, Invent. Math. 92 (1988) (weights and positivity), and Jones, Ann. of Math. 126 (1987), both cited from memory. Corpus:
`HeckeTemperleyLieb/OcneanuWeightHookContent.lean` (hook-content form of the weights), `2026-12-15-proton-normaliser-colour-singlet` and PR 11637 (earlier readings of `k = −3`),
`2026-12-23-mu-p-pin-premises` (Form C pin).
