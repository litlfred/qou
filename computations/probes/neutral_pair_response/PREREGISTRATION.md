# Trace count against measured polarizabilities: preregistration (bean qou-zf5a), 2026-12-27

Written before any measured value was looked up for this item. I know the rough size of the alkane values from general reading, so this is not a blind test.

**Rule under test.** The second-order answer of a neutral body to an outside charge is proportional to its number of charged strands (`neutral_count` in `QOU/Observations/NeutralPairResponse.lean`). A neutral molecule with `Z` electrons has `2Z` charged strands. The rule has no free number.

| Test | Prediction | Pass |
|---|---|---|
| T1 alkanes, `α(CₙH₂ₙ₊₂)/α(CH₄)` | `(4n + 1)/5` | within 10 %, the bar of `PREREGISTRATION_blocked_zfm0.md` |
| T2 alkanes, `C₆` ratio to CH₄ | `((4n + 1)/5)²` | within 10 % |
| T3 control, `α(Ne)/α(CH₄)` (10 electrons each) | `1` | within 10 % |
| T4 sign | attraction | the linked bodies must have the lower `Φ₁` |

T3 is the test that can tell a derived response from a count of electrons. If T1 passes and T3 fails, T1 is not evidence for the rule.

T4 is already decided by the algebra: the trace rises, so `Φ₁ = log tr` rises, which is repulsion. T4 fails.
