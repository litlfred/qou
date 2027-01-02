# Three choices that reached the accuracy page after the list was made (2027-01-02)

After Carl's "keep deriving.  formalize and close gaps" (2027-01-02 01:19:56Z). Main counts 49 choices; the list of the
thread "Derive the selected choices" had 46. The other three are below. Lean: `QOU/Nuclear/LateChoicesFree.lean`, no
`sorry`, ring-first. No measured value is used and no version is chosen by how close it lands.

Literature: the sources are those cited on the two definition pages (Mayer 1949; Haxel, Jensen and Suess 1949;
Schiavilla 1998; Baroni 2016; Slater 1930; Clementi and Raimondi 1963). No new search was made, because the question is
only what the model's own premises fix.

| Choice | What the model's premises say | Verdict |
|---|---|---|
| Framing Thomas–Dirac spin–orbit scale (`def:framing-spin-orbit-and-yukawa-mirror-coulomb`) | The pattern 0, 0, 0, +, +, +, +, + at 2, 8, 20, 28, 50, 82, 126, 184 holds for every positive scale (`magic_pattern_every_scale`). The formula squares a step in q, and the model has two: q − 1/q and 1 − 1/q. The two scales differ by the factor (q + 1)² (`two_steps`, `two_scales`). | free |
| Triton D-state and Δ(1232) exchange shift (`def:triton-axial-mec-and-zerofit-h2o-lvap-hypothesis`, item 1) | The reduced matrix element takes every value strictly between −3 and 3 under the theorem's premises (`triton_every_value`). Adding 3t to the D-state and 2t to the shift changes nothing (`d_state_exchange_trade`), so only their combination enters. | free |
| O–H bond scale (same definition, item 2) | Every positive multiple of an admissible bond energy is admissible, and the latent heat is multiplied by the same factor (`oh_scale_rescales`). | free |

"Free" means free of the premises written in those theorems. It does not say that no future rule can fix the number.

## A symbol corrected
`def:framing-spin-orbit-and-yukawa-mirror-coulomb` wrote the scale with ħ_q². In this model ħ_q = 1 − 1/q. The Lean
(`hSkeinUnit`), the proposition on the next page and the computation all use q − 1/q. The page now says so. This is
the same factor (q + 1)² as above, so the wrong symbol would give a scale about 4.5 times smaller. The page is
corrected here, on Carl's tap of 2027-01-02 09:05Z. No computed value changes.

## The nine-strand neutron row
The row "Free neutron, 9-strand amplitude" now lists both weightings of the leptons: graded by charge, and with the same
K as the quarks. `def:nine-strand-saddle-factorises` calls the grading a choice, and
`2027-01-02-nine-strand-choices.md` shows that it conflicts with one K on the whole saddle. Carl's tap of 2027-01-01
18:41Z: "Use a rule if one exists, else show all". Both values are in the witness that main already has; nothing was
recomputed. The row used to quote the second weighting in a different unit (Λ = 8G·m_e); it now uses the electron unit
of the row.
