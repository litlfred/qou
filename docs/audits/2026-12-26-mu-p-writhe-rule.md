# Where the writhe rule can and cannot come from, and the tau (2026-12-26)

Bean `qou-6gf9`. Owner, 2026-12-26 10:52Z: *"Work derivation"*. Follows part 4 of [the grading audit](2026-12-26-mu-p-scale-and-grading.md).
[Preregistration](../../computations/probes/mu_p_writhe_rule/PREREGISTRATION.md), [probe](../../computations/probes/mu_p_writhe_rule/probe.py),
[output](../../computations/probes/mu_p_writhe_rule/probe.out.txt). Nothing is wired and no pin moves.

**The rule.** The law for X carries `q^(w(X) − w(e))`, where `w` is the exponent sum of the braid word: 0 for the muon, −3 for the proton.

## Result

1. **Framing and the ribbon twist do not give the rule.** They contradict the muon law.
2. **Half of it follows from one assumption.** If the factor multiplies when words are stacked, the muon must carry no power of q. The proton's `q⁻³` then fixes the base as q, so
   the proton is an input there and not a test.
3. **The tau does not test it.** The muon law read word for word on the tau word fails by a factor of 9, with or without the grading.

## The four sources

| source | factor for the muon | factor for the proton | verdict |
|---|---|---|---|
| multiplicative factor `u^w` | 1, for every `u` | `u⁻³` | consistent; `u = q` is read off the proton |
| ribbon twist, `θ` to the self-writhe | `θ⁻²` | `θ⁻¹` | excluded: the muon law has no factor, so `θ² = 1` |
| link normalisation for sl_N, `u = q^(±N)` | 1 | `q^(∓3N)` | excluded for N ≥ 2; N = 1 gives the size |
| factor unchanged when a strand is added | 1 | 1 | excluded: it forces `u = 1` |

*Why the first row.* The two crossings are conjugate, since `aba = bab`. A multiplicative map to a commutative group therefore gives them one value `u`, and gives each word `u` to its
exponent sum. The electron and muon words both have exponent sum 3. Lean: `WritheFactor.lean` (sorry-free, not in this PR).

*Why the second row fails.* Framing sees only crossings of a component with itself. For the electron, muon and proton words these sum to 1, −1 and 0. The total writhe also counts crossings
between different components, twice the linking number. The electron and muon agree in total writhe only because the linking number rises by one (1 to 2) while the self-writhe falls by two.

*What the last row means.* The rule is a property of the chosen braid word, not of the particle's link. The words `σ₀²σ₁⁻¹` and `σ₀σ₁σ₀` both close to the Hopf link, with writhes 1 and 3. With the
first as the electron, the muon law would carry `q²`, which is wrong by 23 %. So the rule needs the ruled electron word, and a derivation has to explain why that word is preferred.

**What is left.** In the only surviving row the base is `u = q`, the value of a crossing in the trivial representation. For the proton this is the known statement that the normaliser is the Schur element of the sign block
(`ProtonQ3SchurElement.lean`), because `q³` is the trivial character of the electron word. What is missing is a reason for a mass ratio to carry that character as a factor.

## The tau, predicted before comparison

The preregistered law is `m_τ/m_e = Vol(T)/ħ² · q^(w(τ) − w(e))`, with T the punctured-torus bundle of `τ e⁻¹`. For the ruled word `σ₀⁶σ₁⁻¹` the grading is `q²`, the trace is 5 and the volume is 2.9891.

| | value |
|---|---|
| predicted, with `q²` | 375 |
| predicted, without a grading | 305 |
| measured | 3477 |
| volume the law would need | 27.7; this family stays below 3.6639 |

The other recorded word `σ₀²σ₁⁻¹σ₀σ₁⁻¹` has ratio trace 2, so its bundle is not hyperbolic and the law gives nothing.

**So no tau law of this shape exists on record, and the natural one is false.** The rule has no independent test at present. The failure also counts against reading `Vol/ħ²` as a general lepton law: it
works for the muon and not for the tau.

## Scope

Row 1 is a theorem given multiplicativity, which is an assumption about the mass laws. Rows 2 to 4 are exclusions of these sources for the ruled words. The tau statement is one preregistered law, not a class.

## Literature

Standard facts cited from memory: the abelianisation of the braid group is ℤ, by exponent sum; Markov's theorem; the ribbon twist acts by framing (Reshetikhin–Turaev 1990). The volume bound is that of the Whitehead link, of
which these bundles are fillings; the volumes are from SnapPy. Corpus: PR 11637 (`k = −ℓ(w₀)`), `2026-06-03-m-tau-knot-prediction-falsification` (an earlier tau knot formula, also false), and the owner rulings
of 2026-11-29 and 2026-12-04 on the tau word.
