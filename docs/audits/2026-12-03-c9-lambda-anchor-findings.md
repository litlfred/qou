# C9-Λ round 2: a scale is forced only by an anchor, and the anchors on record disagree

**Date:** 2026-12-03 · **Issue:** #10846 · **Preregistration:**
`docs/audits/2026-12-03-c9-lambda-anchor-preregistration.md` (commit 4c0326464, pushed before the
probe) · **Probe:** `computations/qbeta/qbeta_c9_lambda_anchor_probe.py` (mpmath, 70 dps, proton
q₀ = 1.10997858275138…; CODATA only at the comparison) · **Witness:**
`computations/qbeta/qbeta-c9-lambda-anchor.witness.json` · **Lean:**
`QOU/Nuclear/NineStrandC9LambdaAnchor.lean`. Round 1: `2026-12-03-c9-lambda-scale-principles.md`.

## 0. Correction (added after the literature-first pass, owner ruling 2026-12-03)

Round 2 presented A1a, the electron anchor, as a new candidate. **It is not new: the corpus
already derives it, and the owner has wired it.** `QOU.Transcendental.MassTheory.ElectronCategoricalEnergy.cal1_unique`
(PR #9718) proves that an energy additive over non-interacting parts and continuous on traces,
calibrated so the electron's convention-D weight `τ_e = q³(q⁴+1)/(q²+1)² = 0.691166` has energy
`m_e`, is `Φ(x) = m_e·ln x/ln τ_e`: a per-nat unit of `m_e/(−ln τ_e) = 2.707 m_e`, with no free
constant. Owner card 2026-11-27, *"Wire it, report the misses"*, made it the unit for log-of-trace
energies (`qbeta_e0.electron_log_unit`; audit `docs/audits/2026-11-27-electron-categorical-weight.md`
§6, which already states that 8G·m_e = 7.327 m_e per nat "was flagged as the scale question" and
that "the derived unit answers it: 2.707 m_e per nat").

The nine-strand KMS energy `F = −Λ·L(Z)` is a log-of-trace energy and is additive over split unions
(`kmsEnergy_split`), so it satisfies the hypotheses of `cal1_unique`. Read under the ruled unit,
`Λ = m_e/(−ln τ_e)` and **Q_β = 0.28869 MeV (−63.1 %)**. So C9-Λ = 8G is not only unforced: it
departs from a derived, wired unit. Keeping 8G needs a reason why the nine-strand release is not
read in the unit that every other log-of-trace energy uses, which is option D (two temperatures).
I missed this in round 2 because I did not search the corpus for the existing unit first.

## 1. What a forcing principle has to be (Lean, division-free)

The KMS state fixes the grading and the inverse temperature in modular units. Λ only turns
`F = −Λ·L(Z)` into an energy, and the only dimensionful input is `m_e`. So a principle can fix
Λ/m_e only as an **anchor**: some state `X` whose free energy at the same temperature is `m_e`.

* `anchor_release_ratio`: anchor `m_e = −Λ·L(Z_X)` plus release `Q = 2Λ·L(q)` give
  `Q·L(Z_X) = −2·m_e·L(q)`. Λ drops out; `Q_β/m_e = −2·L(q)/L(Z_X)`. Choosing the anchor is the
  whole content of C9-Λ. Exact agreement needs `L(Z_X)/L(q) = −1.30635`.
* `two_anchors_same_log`: one temperature with two anchors forces equal log-weights.
* `NineStrandElectronAnchor` (C9-Λe): the electron anchor as a compiled conjecture class, no
  instance; `qbeta_of_electron_anchor` is the conditional consequence.

C9-Λ = 8G is, in this language, the claim that some state has weight `exp(−1/(8G))`. No corpus
state is known with that weight.

## 2. Results (needed Λ/m_e = 7.336487)

| id | principle | Λ/m_e | Q_β (MeV) | error | status |
|---|---|---:|---:|---:|---|
| A1a | electron anchor: `m_e = −Λ ln tr_D(σ₁σ₂σ₁)`, convention-D Markov state, `tr 1 = 1` | 2.707279 | 0.288693 | −63.10 % | forced by one temperature + CAL-1 |
| A1b | same, mirror word | 1.004602 | 0.107127 | −86.31 % | chirality choice (≈ P3, Λ ≈ m_e) |
| A1c | same, divided by `tr(σ)³` | — | — | `Z = 3.005 > 1`, energy negative | normalisation choice |
| R2 | reading: modular period 2π, Λ = 2π·m_e | 6.283185 | 0.670014 | −14.36 % | reading |
| R3a | reading: Hagedorn, growth Vol/2π | 1.166244 | 0.124364 | −84.10 % | reading |
| R3b | reading: Hagedorn, 2π/Vol | 0.857454 | 0.091435 | −88.31 % | reading |
| C9-Λ | 8G (round 1) | 7.327725 | 0.781399 | −0.119 % | selected |

`tr_D(σ₁σ₂σ₁) = z(hz+1) = 0.691166`, checked against an independent Hecke/Markov evaluator.

**R1, dimensional transmutation (reading).** `Λ = m_e·exp(1/(β₀ g))` needs a coupling `g` and a
coefficient `β₀`. The corpus has no running coupling (q₀ is a fixed modulus; "running coupling",
"dimensional transmutation" and a derived `β₀` appear nowhere in `folio/`), so this cannot be
evaluated as a principle. The `β₀` each corpus coupling would need: `ln q` 4.8092, `h = q − q⁻¹`
2.40022, `ℏ_q` 5.0644, `(q^½ − q^−½)²` 46.049.

## 3. Findings

1. **No forcing principle reaches 8G, and the forced ones disagree with each other.** The two
   anchors that one temperature forces are the ruled binding scale E₀ (round 1, Λ/m_e = 8.19,
   +11.7 %) and the electron (A1a, Λ/m_e = 2.71, −63.1 %). They differ by a factor 3.03, so by
   `two_anchors_same_log` one temperature with both anchors is excluded at scope (a), given the
   electron word σ₀σ₁σ₀ and convention D. Either the binding chain and the core run at different
   temperatures, or the electron's rest energy is not a KMS free energy of its word in the Markov
   state. Neither is derived.
2. **The electron anchor misses by −63 %.** It is the one new candidate that is forced rather
   than chosen. Its mirror and framed variants are choices and do worse or give a negative energy.
3. **Physics readings do not force a value.** The modular period 2π is −14 %; Hagedorn readings
   are off by ×6–8; 8G itself appears from the volume conjecture only with the level unit 2π
   chosen.
4. **A post-hoc coincidence, not a candidate.** With `g = h`, the needed `β₀` is 2.400223, within
   9.3·10⁻⁵ of 12/5, which gives Q_β = 0.782479 MeV (+0.0185 %). This was found after the run, by
   scanning four couplings against rationals with denominator ≤ 12. The chance that one of four
   couplings lands that close to such a rational is roughly 8 %. 12/5 has no corpus origin. Under
   the anti-fit rule this is selection against the target and is not proposed.
5. **8G as an exact identity is excluded at the comparison.** If C9-F and C9-H were exact, the
   8G miss of 9.34·10⁻⁴ MeV is about 1700σ of CODATA 2022 Q_β (σ ≈ 5.6·10⁻⁷ MeV from m_n and m_p,
   correlations ignored). So the triple C9-F, C9-H, C9-Λ cannot be exact; at least one carries a
   relative correction near 10⁻³. This is a statement at the comparison boundary, not a proof input.

## 4. Preregistration check

A1a predicted about −63 %: −63.10 %. R2 predicted about −14 %: −14.36 %. R3 predicted far off:
−84 %, −88 %. R1 predicted no `g` needs an integer or corpus-fixed `β₀`: none needs an integer;
the 12/5 near-hit (§3.4) was not predicted and is reported as a coincidence. A1c was expected to be
a normalisation choice; it turned out to give a weight above 1 (negative energy), which I did not
anticipate.

## 5. Status

C9-Λ stays an open postulate. Nothing here changes the ACCURACY row, which stays Conditional on
C9-F, C9-H and C9-Λ; C9-Λe is a new compiled class with no instance and no row is wired to it.
Scope (a) throughout.

## 6. Round 3: the electron weighted by the core's rule

Preregistered in `2026-12-03-c9-lambda-round3-preregistration.md` (pushed before computing). The
electron word `σ₁σ₂σ₁` gets the matrix trace on the core's 3-dimensional `(2,1)` weight space,
divided by 3 so that `tr 1 = 1`. The trace is `1.367552` (equal to `q₀³`) on both `W_p` and `W_n`.

| id | weight | Λ/m_e | Q_β (MeV) | error |
|---|---|---:|---:|---:|
| B1 | `tr_{W_p}/3 = 0.455851` | 1.272928 | 0.135740 | −82.65 % |
| B2 | `tr_{W_n}/3` (same) | 1.272928 | 0.135740 | −82.65 % |
| B3 | B1 · `q⁻¹` (one down strand) | 1.123683 | 0.119825 | −84.68 % |

As predicted, none is within 1 %. With every electron weight on record (Markov state, round 2;
weight-space trace, round 3) the electron anchor misses by −63 % to −85 %, and all of them
disagree with the E₀ anchor. One temperature extended to CAL-1 is excluded at scope (a) in every
reading on record. What remains open for C9-Λ is a principle under which the core runs at its own
temperature (option D of the card) or a new corpus object supplying a scale (option C).

## 7. Round 4: dimensional transmutation and two temperatures (readings only)

Preregistered, with the literature pass first, in
`2026-12-03-c9-lambda-transmutation-two-temperature-preregistration.md` (pushed before computing).
Everything here is a reading. No row enters a proof or the ACCURACY table. Numbers come from the
`round4` block of `qbeta-c9-lambda-anchor.witness.json` (70 dps, proton pin).

The ruled unit is `m_e/(−ln τ_e) = 2.70727902561 m_e` (`cal1_unique`, wired 2026-11-27). The
needed scale is `Λ/m_e = 7.33648655`, i.e. `2.70991149488` ruled units.

| id | reading | test | value | verdict |
|---|---|---|---:|---|
| T1 | Efimov ladder, ratio `q` per rung | rungs to reach `Λ/m_e` | 19.0995 | not an integer |
| T1′ | same, from the ruled unit | rungs | 9.5544 | not an integer |
| T2 | Efimov ladder, ratio `q²` | rungs | 9.5498 | not an integer |
| T2′ | same, from the ruled unit | rungs | 4.7772 | not an integer |
| T3 | XXZ/TL correlation length `exp(π²/(2 ln q))` | exponent vs needed `ln(Λ/m_e)` | 47.295 vs 1.993 | off by 24× |
| D1 | core on the `E₀` clock, order 0 | `Q_β` | 0.87354 MeV | +11.66 % |
| D1′ | core on the `E₀` clock, tower | `Q_β` | 0.88220 MeV | +12.76 % |
| D2 | core-sector anchor | — | — | circular (only core energies on record are `Q_β` and `m_n − m_p`) |

Post-hoc, not proposed: `q¹⁹` gives −1.03 %, `q²⁰` +9.85 %. The integer 19 has no corpus origin.
Also post-hoc: the needed scale is 2.7099 ruled units, close to the ruled unit itself
(2.7073), so `Λ/m_e ≈ (ruled unit)² = 7.3294` (−0.10 %). Squaring a scale has no meaning in this
model, and the unit is within 0.4 % of `e`, so this is the kind of near-hit the look-elsewhere
count in §3.4 already warns about. Not a candidate.

**Preregistration check.** Predicted: C reduces to one more datum (the literature's answer for
every transmuted scale, Efimov's `L₃` and QCD's `Λ`), and D needs a core clock that is either
`E₀` (round 1) or circular. Both hold. No exponent is an integer, and the one route that gives a
number (D1) is round 1 again.

**What this means.** Dimensional transmutation does not remove the datum; it renames it. Here the
datum would be `Q_β` itself, which is the CAL-2 proxy, so fixing `Λ` that way is a fourth
calibration in disguise. Two temperatures needs a second clock for the core, and the corpus has
none besides `E₀`. Scope (a) throughout: these are the readings on record, not every reading.
