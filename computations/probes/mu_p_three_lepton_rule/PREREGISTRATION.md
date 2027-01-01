# Preregistration: can one exact rule cover the electron, the muon and the tau? (2026-12-26)

Bean `qou-6gf9`. Owner, 2026-12-26 12:11Z: *"Keep siblings occupied"*. Coordinator's brief: state a class of rules, fit nothing, use PRs #19809 and #19821 as given.

**Words.** `e = s0 s1 s0`, `mu = s0^4 s1^-1`, `tau = s0^6 s1^-1`. Connector `c(X) = X e^-1`: trivial for e, conjugate to `s0 s1^-1` for mu, to `s0^3 s1^-1` for tau (Lean `connector_conj`).

**What a rule is.** One function F of the word or connector, the same for all three, with `m_X/m_e = F(X)`. So `F(e) = 1` is forced.
A rule covers all three if it gives the muon 206.77 and the tau 3477 at the production q. To allow for a leading-order rule, a tau within 1 % counts as covered.

**Classes, each with its reason.** A free constant is allowed only where shown. It is fixed by the muon, and the tau is then the test.

| class | rule | reason | free constant |
|---|---|---|---|
| A | `k Vol(c)/hbar^n`, n a whole number | the muon law as derived in #19809 and #19821 (there k = 1, n = 2) | k |
| B | `1 + k Vol(c)/hbar^n` | the same, with the electron as unit added (the difference reading) | k |
| B' | `1 + C r(c)`, r additive on tetrahedra, largest on the regular one | B for any readout of the Bloch class | C |
| C | `[c trivial] + Vol(c)/hbar^(n_X)`, n_X a whole number chosen by the word | generations as extra vacuum directions | n_X |
| D | `exp(k L(c))`, L = volume, log of the stretch factor, or log(tr/2) | functions with F(e) = 1 and no unit put in by hand | k |
| E | multiplicative, `F(XY) = F(X) F(Y)` | characters | u |
| F | positive sums of the three characters of H_3, on the connector | partition functions | three weights >= 0 |
| G | Ocneanu trace with parameter z, on the word or the connector, with or without the framing factor | the paper's traces, all z at once | z |

A sum of the three characters with weights of any sign has three free numbers for three masses. It fits any data, so it is not a rule and is not tested.

**Already known when this was written.** Class A fails for the electron, and B' for the tau (Lean `tau_le_two_mu`). Many single members of A, C and G were scored on 2026-12-15. I had also worked out rough values for D and G by hand while choosing the classes.
So this is a proof that whole classes fail, and not a blind test. The only new blind items are the exact roots in G with the framing factor.

**Koide.** `Q = 2/3` relates the three masses and is not a function of a word. It is outside the class and is noted, not tested.
