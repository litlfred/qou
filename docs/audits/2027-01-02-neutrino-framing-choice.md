# The charged-lepton framing in the neutrino mixing matrix (2027-01-02)

Thread "Derive the selected choices". Part of row 32 of the list of choices (neutrino mixing version, F10).
Lean: `QOU/StandardModel/NeutrinoFramingFree.lean` (compiles, no sorry).
Table: `computations/standard_model/neutrino_framing_versions.py` and its witness `neutrino-framing-versions.witness.json`.

## The question

F10 is the mixing matrix U_e† U_TBM, with U_e the Cayley factor of two nearest-neighbour steps:

- first step z₁₂ = vᵏ · h/[2] · e^(−2πi/5), with v = q^(1/2) and k the framing of the charged lepton;
- second step z₂₃ = ε · n · h/(2[2][3]), with multiple n = 1 or 2 and sign ε.

A version is a triple (k, n, ε). Main keeps two: (0, 2, +1) and (1, 1, −1). The others were removed
because their reactor angle lies further from the measured one. That is a choice by the miss, which the
project does not allow. Is there a reason inside the model instead?

## Literature

- Charged-lepton corrections to tribimaximal mixing, U = U_e† U_ν: Marzocca, Petcov, Romanino and Sevilla,
  *Nonzero |U_e3| from charged lepton corrections and the atmospheric neutrino mixing angle*, JHEP 05 (2013) 073,
  arXiv:1302.0423. They ask which minimal forms of U_e can give the required corrections, so the angles of U_e
  are adjusted to data there, not derived (read: abstract).
- Same set-up with U_e taken to have the form of the quark mixing matrix: Gollu, Deepthi and Mohanta,
  Mod. Phys. Lett. A (2013), arXiv:1303.3393. That is an assumption too; it is the analogue of the rule
  "leptons are framed like quarks" below (read: abstract).
- Corpus: `2026-12-25-f10-z5-charge-rule-freedom.md` (the charge rule fixes the shape and leaves both sizes and
  both phases free); `2026-12-25-f9-f10-discrete-bits-miss-audit.md` (the pair is reduced by data).

No source found derives the framing.

## What is proved

1. **Every version is a mixing matrix of the same shape** (`version_is_mixing_matrix`): the columns are
   orthogonal with the right lengths for every k, n and ε. So neither unitarity nor the shape removes any.
2. **The choice is visible** (`reactor_lt_of_framing`, `reactor_lt_of_step`): the weight |U_e3|² is strictly
   increasing in |z₁₂| and in z₂₃. The framing is not a change of phase that could be absorbed.
3. **One rule would fix the framing** (`mirror_rule_iff_unframed`): if a step has to change sign under
   q ↦ q⁻¹, then k = 0, and only k = 0. The reason is short: h/[2] changes sign already, so vᵏ must equal v⁻ᵏ.
   The same rule says nothing about n or ε, since both versions of the second step change sign.
4. **The quark mixing matrix breaks that rule** (`mirror_rule_excludes_common_framing`): F9 uses a step framed
   with k = 1. So "steps change sign in the mirror" gives k = 0, and "leptons are framed like quarks" gives
   k = 1. Both are natural; the model states neither.

**Verdict.** Not derived. The framing k is free, and so are the multiple n and the sign ε (the sign is also
proved free by the thread "Derive electroweak and electromagnetic choices"). The smallest missing premise
for k is one of the two rules in items 3 and 4. Adopting the first one would also change the quark mixing
matrix, so it is not a small step. Nothing found fixes n.

## All versions

At q₀, with no version removed and nothing measured in the table. The two that main keeps are marked.

| k | n | ε | sin²θ₁₃ | sin²θ₁₂ | sin²θ₂₃ | on main |
|---|---|---|---|---|---|---|
| −1 | 1 | + | 0.019748 | 0.30002 | 0.52441 | |
| −1 | 1 | − | 0.018444 | 0.29913 | 0.45618 | |
| −1 | 2 | + | 0.020381 | 0.30049 | 0.55844 | |
| −1 | 2 | − | 0.017778 | 0.29872 | 0.42233 | |
| 0 | 1 | + | 0.021873 | 0.29863 | 0.52334 | |
| 0 | 1 | − | 0.020429 | 0.29773 | 0.45511 | |
| 0 | 2 | + | 0.022575 | 0.29912 | 0.55738 | version A |
| 0 | 2 | − | 0.019691 | 0.29731 | 0.42128 | |
| 1 | 1 | + | 0.024222 | 0.29722 | 0.52216 | |
| 1 | 1 | − | 0.022622 | 0.29630 | 0.45393 | version B |
| 1 | 2 | + | 0.024999 | 0.29771 | 0.55620 | |
| 1 | 2 | − | 0.021805 | 0.29588 | 0.42011 | |

The sign of ε decides the octant in all twelve: θ₂₃ > 45° for ε = +1 and θ₂₃ < 45° for ε = −1. The five rows
that the witness `f9-f10-bring-discrete-bits.witness.json` also computes, (0, 2, ±), (1, 1, ±) and (1, 2, +),
agree with it. That witness never listed (0, 1, ±) and (1, 2, −), so main's reduction to two did not consider
them, and a reduction by the reactor angle was not even complete.

The framing could be any whole number; the table stops at |k| = 1, the range main uses for quarks.

## What this changes (owner card tap 2027-01-02 16:52:48Z, "PR: Lean, note, and show all 12")

- The DUNE and Hyper-Kamiokande page lists all twelve versions. It said that a value of sin²θ₂₃ between 0.475 and
  0.535 excludes the model. The three versions (k, 1, +) lie in that gap, so that test was too strong and is replaced.
- The same page said the solar survival values are computed on "the same frozen mixing matrix". They are computed on
  the separate Hodge-dual two-sector matrix (witness `neutrino-msw-dune-hyperk-juno`), which is none of the twelve.
  The page now says so.
- The JUNO page, the chapter introduction and the accuracy page name version A as one of twelve. No computed number
  moves.
