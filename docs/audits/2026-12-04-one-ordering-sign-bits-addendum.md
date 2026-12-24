# Sign-bit ledger addendum (qou-pm7s), 2026-12-04

Findings only; **no bit is adopted** (owner ruling "record both, adopt none" stands). Companion to
`2026-12-04-one-ordering-sign-bits.md` (PR 11357). Details: `2026-12-04-braided-literature-gaps.md`.

| Sign | What it is | Status | Evidence |
|---|---|---|---|
| Kazhdan–Wenzl `sl₂` sign | `q ↦ −q` (loop value `δ ↦ −δ`) | Not an open bit: fixed by `q₀ > 0` (positivity of every quantum dimension). Fusion rules cannot see it; at odd root-of-unity level modularity also fixes it | Derived: `TLSignTwist.lean` (`signTwistEquiv`, `positivity_fixes_sign`, `sMatrix_neg_det_eq_zero_of_odd`) |
| χ (time) | `q ↦ q⁻¹` | Open as a convention, but no trace observable sees it alone: convention-D trace of the mirror word at `q` = trace of the word at `q⁻¹`. χ is the orientation of the N5 words relative to the pin `q₀ > 1`. Positivity cannot fix it | Derived: `ConventionDMirror.lean` (`zD_inv`, `conventionD_mirror`), `TLSignTwist.positivity_blind_to_inversion` |
| C (complex) | complex conjugation / `ι ↦ −ι` | Open as a convention: the choice of `√−1`, i.e. the orientation of the one archimedean step. Invisible to every trace at real `q₀`; Bring is reflexible; Dirac is `γ ↦ −γ` symmetric | Derived (trace part): `ConjugationInvisible.lean`; corpus: `BringReflectionParity`, `OneOrderingSignBits` |

Colour weights `[k+1]/[2]^k`, the electron ring mass `[4]/q³` and the energy unit `U = m_e/f` are
blind to the Kazhdan–Wenzl sign (`colourWeight_sign_blind`, `electronUnit_sign_blind`); the
Markov parameter `z = q³/(q²+1)` is odd in `q`.
