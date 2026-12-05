# Pairing scale from the strand network (bean `qou-r6r0`, issue #12121)

Probe `computations/probes/pairing_strand_scale/` (preregistration committed first, 5 trials, no others
scored); witness `pairing-scale.witness.json`. Diagnostic; nothing wired; no Lean class, so nothing here is
Conditional or Derived.

## Result
1. **Channel (exact, sympy).** At z_D = q³/(q²+1) the H₂ Markov weights are y₍₁,₁₎ = q²/(q²+1)² (0.2468 at q₀)
   and y₍₂₎ = 1 − y₍₁,₁₎, both positive. Like nucleons in one orbit are spatially symmetric, T=1 forces the spin
   singlet (shape (1,1)), which has nonzero weight, whereas the colour-singlet rectangle has weight 0 (PR 12113).
   So the pair channel exists in the algebra; the colour-singlet cannot be it. Reading, not a theorem.
2. **Scale trials (ratio to AME Δ₃ at odd centres, 2247 points; bands 17–56 / 57–150 / 151–400).**
   Target medians 1.051 / 0.943 / 0.721 MeV, slope −0.232.

| trial | formula | ratio, 3 bands | slope | pass |
|---|---|---|---|---|
| T1 | ε Ω_F/(2A) | 0.034 / 0.033 / 0.034 | −0.227 | no |
| T2 | y₍₁,₁₎ ε Ω_F/(2A) | 0.0083 / 0.0082 / 0.0084 | −0.227 | no |
| T3 | tanh(2 ln q) ε Ω_F/(2A) | 0.0069 / 0.0068 / 0.0070 | −0.227 | no |
| T4 | ε | 0.43 / 0.48 / 0.62 | 0 | no |
| T5 | y₍₁,₁₎ ε | 0.11 / 0.12 / 0.15 | 0 | no |

ε = ¼ · (b_pair·w_like) = 0.449 MeV (PR 12115 reading R-a). Prediction P1 held on shape (slope) and fell short
on size; P2 held (slopes 0, T4 closest at A > 150); P3 held (none passes). Scope-(a) negative for these five.
3. **What survives.** The seniority-with-contact-dilution shape Ω_F/A matches the data slope (−0.227 vs −0.232)
   and the needed strength is flat across bands: G_needed ≈ 29.7 · ε/A (29.66 / 30.25 / 29.38). The size is a
   missing factor ≈ 30 (≈ 7.4 in units of the full like edge ε_L). It is **not derived**; I did not search for a
   corpus constant equal to 30 (that would be selection against the target). Multipliers reported, not trials:
   W6 share ½ gives ×2, the qou-h1e0 deficit ×1.29; neither reaches 30. The weight/twist factors y₍₁,₁₎, tanh(2 ln q)
   make it worse (×0.25, ×0.21), so the singlet projection is not the source of the missing size.

## Caveats
Δ₃ at odd centres also carries level-spacing content (PR 11846); the light-band (A<17) was not scored. The
textbook Δ ≈ 12/√A and G ≈ 20–30/A were not verified from text. Ω_F uses the corpus oscillator shells; the 1/V
overlap for G is an assumption (hard contact), which is where a factor of order 10 could plausibly hide, but that
is a hypothesis for the next probe (oscillator-orbit overlap ∫|ψ|⁴), not a result.

## Next (not done)
Compute the δ-contact pair matrix element in the corpus oscillator orbit exactly (replaces the 1/V assumption);
if it supplies a factor near 30 without choice it is a candidate Reading with a Lean class, otherwise record
scope-(a) closed.

## Addendum: exact contact pair element in the oscillator orbit (preregistration 2, 4 trials)
Probe `orbit_probe.py`, witness `orbit-pair.witness.json`; preregistration `PREREGISTRATION_ORBIT.md` committed first.
Exact J(m,n) over Cartesian oscillator states of the Fermi shell, b from the radius-law ħω, v0 = ε·V_c.
Band-median A = 38 / 107 / 191. Ratio to the AME Δ₃ target:

| trial | ε = 0.449 MeV | ε_L = 1.7955 MeV (unbudgeted) | slope |
|---|---|---|---|
| D1 all pairs | 0.024 / 0.020 / 0.021 | 0.096 / 0.079 / 0.083 | −0.327 |
| D2 × y₍₁,₁₎ | 0.006 / 0.005 / 0.005 | 0.024 / 0.020 / 0.021 | −0.327 |
| D3 × tanh(2 ln q) | 0.005 / 0.004 / 0.004 | 0.020 / 0.016 / 0.017 | −0.327 |
| D4 diagonal only | 0.060 / 0.071 / 0.084 | 0.238 / 0.283 / 0.335 | −0.022 |

Verdicts: **P1 false** (D1/T1 ≈ 0.7, not 2–8: the exact overlap in the Fermi shell is not larger than the uniform
1/V; shells with k ≥ 3 spread the density). P2 held (every trial short by more than 3×). P3 held (D4 > D1).
No trial passes; scope-(a) negative. The slope is worse than the uniform-overlap version (−0.327 against data −0.232).
So the missing factor is not an overlap artefact: against the budgeted ε the needed strength is about ×40–50; against
the unbudgeted ε_L about ×10–12 (D1), and ×3–4 for diagonal-only D4 at ε_L. The ε budget is under question (PR 12122),
so the budget-independent statement is the ε_L column. Not claimed: that ~3–4 (D4, ε_L) is meaningful; D4 has the
wrong slope (−0.02) and the diagonal-only choice is not motivated beyond being the largest overlap.
