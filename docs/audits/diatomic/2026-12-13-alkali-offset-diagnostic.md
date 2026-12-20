# Alkali dimers under the period rule: a post-hoc diagnostic (issue 13793; bean qou-f6am)

NOT preregistered; computed after seeing the held-out failure (qspiral-heldout findings: Li2 -53 %, Na2 -45 %). Scope (a), diagnostic only, nothing wired. Computed inline, values from `library/nist-webbook-{lithium-dimer,disodium}`.

Rule: rho = base (1 + (pbar-1)/r), base = (q-1)^2/(q alpha) = 1.4933, r = sqrt([3]_q) = 1.7352. What effective (pbar-1) does each alkali dimer need?
| molecule | rho (a0) | needed (pbar-1) | mean period pbar-1 | excess |
|---|---|---|---|---|
| Li2 | 5.051 | 4.13 | 1 | 3.13 |
| Na2 | 5.818 | 5.03 | 2 | 3.03 |

The period step is reproduced (needed values differ by 0.89, expected 1), and the miss is an offset of about 3.1 shells, roughly constant. This is two points and was found after the fact, so it is a pattern to test, not a result. Test it needs: K2, Rb2, Cs2 r_e from NIST sheets (the K2 sheet in the library has no constants section, per the held-out findings); the offset-3 reading predicts K2 near 3.6 A against a recalled 3.9 A (-9 %), recalled, not from the library. No reason from the corpus for an offset of 3 is claimed.

Also settled: the unexplained piece of the rule (why a shell step is 1/sqrt([3]_q)) has no new derivation here; held-out tests (13 molecules in the p-block/H family, 3 of 5 on the first held-out set) leave it a Conditional rule with c in 0.50 to 0.65.
