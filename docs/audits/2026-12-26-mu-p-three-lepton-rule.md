# Can one exact rule cover the electron, the muon and the tau? (2026-12-26)

Bean `qou-6gf9`. Owner, 2026-12-26 12:11Z: *"Keep siblings occupied"*. Follows [the word-difference audit](2026-12-26-mu-p-word-differences.md).
[Preregistration](../../computations/probes/mu_p_three_lepton_rule/PREREGISTRATION.md), [probe](../../computations/probes/mu_p_three_lepton_rule/probe.py),
[output](../../computations/probes/mu_p_three_lepton_rule/probe.out.txt). Nothing is wired and no pin moves.

## Result

**No rule in the seven classes tested covers all three leptons.** A rule here is one function F of the word or its connector, the same for all leptons, with `m_X/m_e = F(X)`.

**So `m_μ/m_e = Vol(4₁)/ħ²` is not a member of a lepton family law, neither exactly nor as a leading term.** At the proton pin, what F would have to add to `Vol(c)/ħ²` is

| lepton | `Vol(c)/ħ²` | needed on top, in m_e |
|---|---|---|
| electron | 0 | 1 |
| muon | 206.76833 | −4.4e-5 |
| tau | 304.5 | 3173 |

For the tau the "leading term" is under a tenth of the mass. If the law is right, it is a statement about the muon connector alone.

## The classes

Words: `e = σ₀σ₁σ₀`, `μ = σ₀⁴σ₁⁻¹`, `τ = σ₀⁶σ₁⁻¹`. Connector `c(X) = X e⁻¹`: trivial, conjugate to `σ₀σ₁⁻¹`, conjugate to `σ₀³σ₁⁻¹`. Measured: `m_τ/m_e = 3477.2`, `m_τ/m_μ = 16.82`.

| class | rule | outcome |
|---|---|---|
| A | `k·Vol(c)/ħⁿ` | electron gets 0 and needs 1, for every k and n |
| B | `1 + k·Vol(c)/ħⁿ` | k fixed by the muon: `m_τ/m_μ` = 1.47 for every n |
| B' | `1 + C·r(c)`, r additive on tetrahedra | `m_τ/m_μ` < 2 |
| C | unit on the electron, `Vol(c)/ħ^(n_X)` | tau at n = 2, 3, 4: 304, 3073, 31015. No whole number works |
| D | `exp(k·L(c))` | needs `L(τ)/L(μ)` = 1.529. Volume gives 1.473, log of the stretch factor 1.628, `log(tr/2)` 2.260 |
| E | multiplicative | the muon connector has exponent sum 0, so `m_μ = m_e` |
| F | positive sums of the H₃ characters of the connector | `m_μ ≤ m_e` |
| G | Ocneanu trace, every value of its parameter z | see below |

**A and B.** Class A is the law as derived in PRs #19809 and #19821 with its constant left free. Adding the electron as a unit repairs the electron and gives the muon one extra m_e when k = 1 and n = 2: 207.77. That is 23,000 times the gap, so the unit cannot be the missing correction.
The muon thread reports a further result, not yet in a PR: a linear readout that is summed over tetrahedra and respects the five-term relation is a multiple of the Bloch volume. For such readouts B' reduces to B.

**F.** The three characters of the muon connector, divided by their dimensions, are 1, 1 and `(1 + h²)/2`. A positive sum is a weighted mean of these, so it is at most its value on the trivial connector when `h² ≤ 1`.

**G.** The muon fixes z through a quadratic equation, so there are two values of z for each reading and nothing else to choose.

| reading | `m_τ/m_μ` at the two values of z | with the framing factor, or its inverse |
|---|---|---|
| closure of the word | 2.04, 1.09 | 2.13, 1.95; 215, 0.0055 |
| connector | 1.06, 1.03 | between 1.01 and 1.07 |

None is near 16.8. The value 215 comes from a z where the trace of a single crossing almost vanishes.

## What is and is not excluded

- **Excluded:** every rule in the table, for all values of its free constant. Classes A, B, B', E and F fail by proof. C, D and G fail by exact rational computation at the production q.
- **Not tested, because it cannot fail:** sums of the three characters with weights of any sign. Three free numbers fit three masses.
- **Not excluded:** rules that are not functions of these classes. Two are natural. One is the complete quantum invariant of the connector's bundle, which is not a sum over tetrahedra. The other is a rule on all three masses together.
- **Koide's relation `Q = 2/3`** is of the second kind. It is on main as an open premise, and with the muon it gives the tau within 0.43σ (`2026-12-26-charged-lepton-triad-koide-tau-audit`). It does not read the words, so it does not make the muon law part of a family.
- The electron word is `σ₀σ₁σ₀`, as in the muon law. The 2026-12-13 ruling reads the electron as `σ₀²` in B₂, which has no connector in B₃ without a further choice.

**How blind this was.** The preregistration says it: A and B' were already known to fail, several members of A, C and G were scored on 2026-12-15, and I had rough values for D and G before fixing the classes. New here are the whole classes, in particular all z in G and all k in D.

## Literature

- Kojima and McShane, *Normalized entropy versus volume for pseudo-Anosovs*, Geom. Topol. 22 (2018), [arXiv:1411.6350](https://arxiv.org/abs/1411.6350): compares the two lengths used in class D. Found by search, abstract level only.
- Asselmeyer-Maluga, *Braids, 3-manifolds, elementary particles*, [arXiv:1910.09966](https://arxiv.org/abs/1910.09966): particles from braids and 3-manifolds. Not read for a mass law.
- One search for a lepton mass law from hyperbolic volumes returned that paper and several unrefereed records that I did not open.
- Ocneanu trace: Jones 1987. Layered bundles: Guéritaud and Futer 2006. Both cited from memory.

## What this leaves for the muon gap

The gap cannot be read off as "the next term" of a lepton rule, because there is no rule in these classes for it to be the next term of. The question that remains is about one object: does the complete quantum invariant of the figure-eight bundle, at real q, have `Vol(4₁)/ħ²` as its exact value under some derived readout?
Several quantum volumes of that kind were scored on 2026-12-07 and again on 2026-12-26 (PR #19748), and none closes the gap.
