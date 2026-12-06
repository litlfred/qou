# Weak-vertex factor on the neutron Q (scope a, preregistered, conditional)

Probe: `computations/probes/neutron_vertex_factor/` (PREREGISTRATION.md, probe.py, result.json).
Lean: `QOU/Nuclear/OneSidedVertexNormalisation.lean` (sorry-free, class `TwoVertexOneSided`, no instance).

## Literature first
The chirality pieces are already in the corpus: the one-sided vertex `W_L = q⁻¹J`, `W_R = qJ`
(`weak_left`), `o = h/[2] = tanh(ln q)` and `(1+o)/(1−o) = q²`
(`2026-12-05-chirality-audit-beta-binding-mass.md`). The charged current in the Standard Model is
purely left-handed (V−A; Feynman and Gell-Mann 1958, Sudarshan and Marshak 1958), which is the
only external reason a one-sided weight, rather than a symmetric average, might sit at a weak vertex.

## Result
Needed multiplier on the scored Q: F_req = 0.824947 (scored Q 0.948344 against 0.782333 MeV).
Nine preregistered candidates, null 0.41 hits within 1 %, observed 2.

| candidate | multiplier | off F_req |
|---|---|---|
| lead 1/(1+2o) | 0.827864 | +0.354 % |
| (1+o)^-2 | 0.820522 | −0.536 % |
| (1−o)^2 | 0.802881 | −2.675 % |
| the other six | | 8.6 % to far |

Q for (1+o)^-2 is 0.778138 MeV; m_n offset −4.5 ppm, against +176.7 ppm for the scored cell.

## What can be derived
`(1+o) = 2q²/(q²+1)` and `(1+o)/(1−o) = q²` are proved (Lean). The exponent is not derived.
Framework in which (1+o)^-2 could hold: the scored Q uses the symmetric average ([2]/2) at each of
two weak vertices (the quark current and the lepton current), and the one-sided right-handed weight
replaces it at both. Then Q_total = Q_scored·(1+o)^-2. This is the class `TwoVertexOneSided`.
`1/(1+2o)` is the first-order form of (1+o)^-2 (`1+2o` against `(1+o)²=1+2o+o²`); it has no
framework of its own, and the 2 there is the vertex count, not a derived constant.

## Standing and flags
- Better than the scored cell (+176.7 ppm) by a factor of about 40 in |offset|. Not an independent
  prediction: the exponent 2 was chosen after the first null (selection against the target, a flag).
- One-sided, handed weight is a definite sign choice: (1−o)^2 is the left-handed twin and misses by 2.7 %.
- The Markov-cell comparison: the current Markov cell reads about −460 ppm (the label −486 is stale).
- Not Derived. The vertex count k = 2 and the replace-the-average step are unproved; the R2 of the
  earlier G2-twist test was below 0.04, so this does not rest on isospin.
- Backups tried and reported: all nine, including both handednesses and k = 1, 2.

Recommendation (judgement): carry (1+o)^-2 as a labelled Conditional comparison column next to the
scored cell, with the class as its only open input, and keep the scored row unchanged.
