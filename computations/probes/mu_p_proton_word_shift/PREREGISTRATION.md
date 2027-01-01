# Preregistration: can the proton word itself correct the 6?

Bean `qou-6gf9`. Written before `probe.py` was written or run (2026-12-26).

**Question.** If the muon relation is exact, the 6 in `m_p/m_e = 2(M F_Bor - 6)` must become `S(q)` with `S(1) = 6`,
no linear term in `w = q + 1/q - 2`, and `S - 6 = -2.24e-4` at the muon pin (audit 2026-12-05). Is there a principle
that forces the missing linear term, and does it give the size?

**What was already known when this was written.** The needed value (2026-12-05), and leading-order sizes worked out by
hand for the classes below. So this is not a blind test. The safeguard is that each class is tested as a whole and no
member is selected.

Variable: `x = h^2 = (q - 1/q)^2 = w(w + 4)`. Every trace of a braid closure with a fixed number of strands has one parity
in `q`, so a normalised one is a function of `q^2`; if it is also bar-even it is a function of `x`.

| class | reason it is a candidate | why no linear term |
|---|---|---|
| A. `S = m tau + (6 - m)`, `tau` = trace of the proton word over the trace of three unlinked strands, any gauge group and colours, integer `m >= 1` | the constant is read on the same word as the pole term | the word is Brunnian: zero linking numbers, unknotted components |
| B. `S` in `Z[x]`, coefficients at most `H` in size | any integral, bar-even signed lift | imposed, not explained |
| C. `S = sum of quantum dimensions` of genuine representations | 6 counts states | zero Dynkin index |
| D. `S` invariant under a rescaling `x -> zeta x` | generalises the Wick pairing | invariance |

**Pass:** a class member forced by its reason lands within 10.5 % (1 sigma of the muon ratio) of the needed shift.
**Predictions.** A fails, too large by more than 30 at `m = 6` and more than 5 at `m = 1`. B fails unless the `x^2` term vanishes
too. C gives only the constant 6. D forces `zeta = -1`, the pairing already tested on 2026-12-11.
**Also reported:** what an 11.6 ppb move of the proton pin does to the agreement with Form C for alpha.
