# Light-nuclei cluster term: saturation budget redistributed variationally (rule S6), negative

**Date:** 2026-12-13. **Scope (a)** negative. Nothing is wired; no Conditional row; no Lean class
(none is needed for a negative). Preregistration, committed before the run:
`computations/probes/light_nuclei_saturation_budget/PREREGISTRATION.md`. Probe
`saturation_budget_probe.py`, output `probe.out.txt`, witness `saturation-budget.witness.json`.
Follows PR #14202 Addendum F (bean `qou-6ldx`).

## Literature first

Saturation of nuclear forces (Heisenberg 1932, Wigner 1933): each nucleon has a fixed bonding
capacity, so one with few neighbours concentrates it. The alpha-cluster model (Wefelmeier 1937,
Hafstad and Teller 1938) and Wigner SU(4) (1937) give the same picture for an N = Z quartet: all six
pairs fully bound. Myers and Swiatecki's congruence energy (1997, about −10 exp(−4.2|I|) MeV) is its
phenomenological trace; comparison context only. Corpus read first: the W6 budget
(`2026-12-05-port-cap-is-the-valence-budget.md`), the cluster-coefficient negative
(`2026-12-13-strong-deficit-cluster-term-and-first-cycles.md`), the alpha-multiple excess
(`2026-12-06-alpha-multiple-excess-16o-20ne.md`). Saturation and the alpha model are named from
memory; neither is ingested in `library/`.

## Rule

Production gives every contact share 1/2, so an FCC bulk nucleon (12 contacts) carries load 6. S6
keeps load ≤ 6 per nucleon and chooses the occupancy x_e ∈ [0, 1] to maximise Σ w_e x_e on the
production complex, placement and weights. Cells, Coulomb and shell are production's. The 6 is
production's own bulk load. HiGHS proposes, and a half-integral primal is certified exactly
(rational arithmetic, no tolerance) against a snapped dual: 20 of 24 rows certified; C13, N13,
Si28, S32 carry the HiGHS value, labelled. The probes are exact where possible and hold the rest
(`exact_held.py`): production's outputs enter as the exact rationals of their floats, y2 is an
exact sympy expression, and the measured inputs (CODATA m_e, AME2020 B) sit in one labelled table.

## Result

Production reproduced exactly (primary set, with shell: 17.79 % for A ≤ 16, 5.76 % for A ≥ 40).

| | A ≤ 16 | A ≥ 40 |
|---|---|---|
| production | 17.79 % | 5.76 % |
| S6 | 15.10 % | 16.66 % |

**Fails the criterion.** Five primary rows are worse by more than 2 points (O16, Ca40, Sn120, Pb208,
U238). He4 reaches −6.28 % (the forecast, same as F1). Every other nucleus is over-bound by 10 to
38 %, because mean degree is below 12 almost everywhere (3.0 at He4, 9.4 at U238), so the LP pushes
occupancy above 1/2 through the whole nucleus, not only at the surface. The forecast expected
heavy over-binding of "a few points"; it is 15 to 20 points.

## What the deficit actually looks like (the more useful finding)

Needed gain = AME − production (MeV), and production error with shell / before shell:

| nuclide | A | mean deg | prod % | prod % preshell | needed MeV | S6 gain MeV |
|---|---|---|---|---|---|---|
| He4 | 4 | 3.0 | −28.7 | −28.7 | 8.13 | 6.35 |
| Li6 | 6 | 3.7 | +1.6 | +1.6 | −0.52 | 11.56 |
| Li7 | 7 | 4.0 | −5.6 | −5.6 | 2.21 | 14.50 |
| Be9 | 9 | 4.7 | −14.1 | −14.1 | 8.19 | 20.68 |
| B10 | 10 | 5.0 | −12.0 | −12.0 | 7.77 | 24.27 |
| B11 | 11 | 5.1 | −19.3 | −19.3 | 14.72 | 25.41 |
| C12 | 12 | 5.3 | −20.4 | −20.4 | 18.78 | 28.17 |
| N14 | 14 | 5.6 | −20.1 | −20.1 | 21.02 | 32.90 |
| O16 | 16 | 6.0 | −7.8 | −16.5 | 9.93 | 38.11 |
| Ne20 | 20 | 6.3 | −11.9 | −11.8 | 19.09 | 46.81 |
| Mg24 | 24 | 6.6 | −13.8 | −11.3 | 27.43 | 56.17 |
| Si28 | 28 | 6.9 | −10.7 | −9.8 | 25.38 | 65.45 |
| S32 | 32 | 7.1 | −10.9 | −10.1 | 29.60 | 75.46 |
| Ar36 | 36 | 7.3 | −9.5 | −10.0 | 29.20 | 83.75 |
| Ca40 | 40 | 7.5 | −7.6 | −10.7 | 26.16 | 90.30 |
| Ca48 | 48 | 7.5 | −12.3 | −13.0 | 51.01 | 97.11 |
| Fe56 | 56 | 7.9 | −12.0 | −11.1 | 59.08 | 117.37 |
| Ni58 | 58 | 8.0 | −11.2 | −10.7 | 56.75 | 121.27 |
| Zr90 | 90 | 8.4 | −6.5 | −7.1 | 50.69 | 175.04 |
| Sn120 | 120 | 8.9 | −6.2 | −6.3 | 63.00 | 216.91 |
| Pb208 | 208 | 9.2 | −2.9 | −3.6 | 48.27 | 324.22 |
| U238 | 238 | 9.4 | −0.04 | +0.16 | 0.65 | 365.06 |

1. **The target shape in the brief is a sampling artefact.** "+20 points at A = 12 falling to 0 by
   A = 40" comes from the ten-nuclide set. Before the shell term, the deficit is a near-flat
   10 to 14 % from A = 9 to A = 58 (Ca40 is −10.7 % preshell; the shell term moves it to −7.6 %),
   falling only past A ≈ 90 to 0 at U238. On top sit larger light spikes at He4, B11, C12, N14
   (19 to 29 %), while Li6 and Li7 have no deficit at all.
2. So two pieces are needed, not one: a roughly **extensive 10 to 12 % term** that switches off in
   the heaviest nuclei, and a **light, non-monotone piece** (He4, C12, N14 large; Li6 zero). A
   single cluster term that vanishes by A = 40 cannot be the whole answer, and an extensive term
   like S6 or F2 overshoots by a factor of 2 to 7 in MeV (S6 gain / needed: 0.8 at He4, 1.5 at C12,
   3.5 at Ca40, 6.7 at Pb208).
3. Li6 is bound right (+1.6 %) while He4 is −28.7 %: the light piece is not a function of A or of
   coordination (both nuclei have mean degree 3 to 4). It looks like the N = Z, even-even quartet
   structure (He4, C12, N14 odd-odd but N = Z, Be9/B11 near), consistent with the Wigner/congruence
   picture, but this probe does not derive it.

## Verdict

Scope (a): S6, alone, over-binds every nucleus except He4. It does not exclude a saturation
mechanism (the budget may be shared with faces, which this rule leaves at production values; see the
W6 audit's open question). Next honest step: a preregistered N = Z quartet term restricted to
complete pnpn tetrahedra, tested against the flat-plus-spike shape above, not the light-only shape.

---

## Addendum A: the flat piece (C2) and the spikes (Q6). Both fail their bars; Q6 is close

Preregistered in `PREREGISTRATION.md` Addendum A (commit `5de77c23a`, before any number). Probe
`cellpair_quartet_probe.py`, output `cellpair_quartet.out.txt`, witness `cellpair-quartet.witness.json`.
Same production base (reproduced exactly), shell applied after.

| mean \|error\| % | flat A 17–58 (10 nuclei) | spikes He4, B11, C12, N14 | primary A ≤ 16 | primary A ≥ 40 |
|---|---|---|---|---|
| production | 11.11 | 22.13 | 17.79 | 5.76 |
| C2, octahedron-diagonal pairs | 8.28 | 20.84 | 16.38 | 4.62 |
| Q6, saturation-limited quartets | 8.75 | 11.19 | 8.33 | 4.98 |

**C2 (flat piece): fail, narrowly on both clauses.** The flat band improves by 2.83 points (bar 3)
and U238 goes from −0.04 % to +5.09 % (bar: no heavy primary worse by more than 2). P-C1 failed
(2.8, not 4 to 9 points), P-C2 held in direction, P-C3 held. C2 is about 0.39 MeV per nucleon at
A = 238 and closes Sn120 (−6.2 → −2.3 %) and Pb208 (−2.9 → +1.9 %). The heaviest row it breaks is
the one production gets right, so it shifts the heavy fall-off instead of removing the flat piece.
This is the cell-pair cut-off from the 2026-12-07 audit, now preregistered on a second base: scope
(a), not sufficient alone.

**Q6 (spikes): fail on the Li6 clause only.** The spike mean drops 22.1 → 11.2 % (bar −5 points:
held). No heavy primary moves at all: the saturation limit deg ≤ 9 leaves no eligible quartet from
Fe56 up (P-Q4 failed, which is the useful direction). He4 → −6.28 % (P-Q1 held). But Li6 goes
+1.6 → +21.5 % and Li7 −5.6 → +10.6 % (P-Q3 held, bar clause failed). Every quartet adds the same
6.35 MeV (half the 4a + 2b of one tetrahedron), and Li6 has no deficit to absorb it.

What the Li6 failure says: Li6 and He4 both have one promotable quartet and mean degree 3 to 4, yet
production misses He4 by −28.7 % and Li6 by +1.6 %. So production already binds Li6's extra deuteron
pair about 6 MeV too strongly (AME: α + d is bound by only 1.47 MeV). The spike is not missing from
He4 alone; the light pattern needs a quartet bonus **and** a correction that removes binding from
non-quartet nucleons in light nuclei. That is a separate, unpreregistered observation.

Verdict: both scope (a). Nothing wired, no Lean class (none needed for a negative). Q6 is the first
structural rule in this arc that halves the spike error without touching heavy nuclei.

---

## Addendum B: saturated quartets drop their outside bonds (Q6s, Q6s+). Both fail

Owner card 2026-12-13 23:53Z ("Q6 plus non-quartet correction"). Preregistered in Addendum B
(commit `91307c021`) before any number. Probe `saturated_quartet_probe.py`, output
`saturated_quartet.out.txt`, witness `saturated-quartet.witness.json`. The probe rebuilds the
production strong part term by term and asserts it equals `strong_contact_budget_mev` to 1e-30.

| mean \|error\| % | spikes | flat 17–58 | primary A ≤ 16 | primary A ≥ 40 | Li6 | Li7 |
|---|---|---|---|---|---|---|
| production | 22.13 | 11.11 | 17.79 | 5.76 | +1.6 | −5.6 |
| Q6 | 11.19 | 8.75 | 8.33 | 4.98 | +21.5 | +10.6 |
| Q6s (outside bonds 1/2 → 0) | 23.76 | 15.75 | 21.53 | 8.82 | +8.8 | −5.0 |
| Q6s+ (and coupled cells removed) | 48.80 | 29.42 | 51.21 | 17.15 | −27.2 | −41.3 |

Both fail the bar. P-B1 held (He4 −6.28 %, no outside neighbour), P-B2 held for Q6s (Li6 +8.8 %,
outside the predicted ±8 %, so P-B2 failed narrowly), P-B3 held (Ca40 −22.9 %, Ar36 −21.9 %),
P-B4 held (no quartet from Fe56 up, nothing moves). The forecast "Q6s fails narrowly on Li6" was
right on Li6 and wrong about the cost: everywhere else it loses far more than Q6 gains.

Why: a promoted quartet member in C12 to Ar36 has degree up to 9, so it loses up to 6 outside bonds
at share 1/2 (3 bond units) to gain 3 × 1/2 inside. The port lemma used here is exact only when the
quartet is isolated (degree 3, He4). Inside production's contact budget a nucleon carries load up to
6 > 3 ports, so "a quartet member has used its 3 ports" and "every contact keeps share 1/2" are two
incompatible readings; mixing them costs binding. **Scope (a):** Wigner-saturation bookkeeping,
alone, does not supply the non-quartet correction. The Li6 over-binding (production +1.6 % while
He4 is −28.7 %) needs a different source; candidates not tested here: the deuteron-pair share
(production 2H is exactly half the unbudgeted pair, `2026-12-05-light-nuclei-twist-test.md`) and the
alpha–d separation, which AME puts at 1.47 MeV.

---

## Addendum C: C2 on complete octahedra, C2 + Q6 combined, load-conserving quartets D. All fail

Run as backups of the card's other options. Preregistered in Addendum C (commit `bb9f186eb`) before
any number. Probe `addendum_c_probe.py`, output `addendum_c.out.txt`, witness `addendum-c.witness.json`.

| mean \|error\| % | spikes | flat 17–58 | primary A ≤ 16 | primary A ≥ 40 | Li6 | U238 | bar |
|---|---|---|---|---|---|---|---|
| production | 22.13 | 11.11 | 17.79 | 5.76 | +1.6 | −0.04 | — |
| C2 | 20.84 | 8.28 | 16.38 | 4.62 | +2.8 | +5.09 | fail (U238, flat −2.83) |
| C2o (complete octahedra only) | 21.07 | 9.17 | 16.46 | 4.51 | +1.6 | +4.26 | fail (U238, flat −1.94) |
| Q6 | 11.19 | 8.75 | 8.33 | 4.98 | +21.5 | −0.04 | fail (Li6) |
| C2 + Q6 | **9.91** | **6.88** | **7.67** | 4.89 | +22.6 | +5.09 | fail (Li6, U238) |
| C2o + Q6 | 10.14 | 7.66 | 7.75 | 4.77 | +21.5 | +4.26 | fail (Li6, U238) |
| D (load-conserving quartets) | 20.28 | 12.89 | 16.98 | 6.90 | +8.8 | −0.04 | fail (Li6, spikes) |

All forecasts held. Readings:

1. **Restricting C2 to complete octahedra does not fix its heavy end.** It removes 15 % of the U238
   diagonals (414 of 488 survive) and moves U238 only +5.09 → +4.26 %. Complete octahedra grow with the
   volume, so the cell-pair reading stays extensive; the fall-off production gets right at U238 is
   not a surface effect of C2.
2. **C2 + Q6 is the best combination found in this arc and still fails.** It brings the spikes to
   9.9 %, the flat band to 6.9 % and the light primaries to 7.7 %, from 22.1, 11.1 and 17.8. The two
   failures are the same as its parts: Li6 (+22.6 %) from Q6 and U238 (+5.1 %) from C2.
3. **D (Q6's gain paid for by conserving each quartet member's load) loses the gain.** Li6 moves
   +21.5 → +8.8 % (identical to Q6s, as predicted: its members have degree ≤ 6, so outside share 0),
   but C12 to Ar36 end below production (C12 −24.9 %, Ca40 −13.4 %). With load conserved, a quartet
   only re-weights bonds that are nearly equal in weight, so there is no net gain except where degree
   is below 6.

Scope (a) for all six arms. Nothing wired, no Lean class. With Addenda A to C, every derived
correction for Li6 (Q6s, Q6s+, D) also removes the spike gain, because each one is tied to the
quartet's own bonds. The Li6 excess looks like it belongs to the two nucleons outside the quartet
(production's α–d binding, compared with AME's measured 1.47 MeV separation, comparison only), and
no rule here acts on them alone.
