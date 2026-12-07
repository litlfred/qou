# Relabelling-averaged connected channel: word spread halves, the runaway at A = 5, 6 stays (2026-12-05)

Bean `qou-3q7t`. Requested by ofri (thread "Explore braided averaging for constants": average over several
outcomes braided together, divided-power weights). Preregistration (committed before any number, `cf2427791`):
[`computations/probes/braided_averaging/PREREGISTRATION.md`](../../computations/probes/braided_averaging/PREREGISTRATION.md).
Probe: `computations/probes/braided_averaging/braided_averaging_probe.py` (mpmath 50 dps, proton pin, convention D).
Zero fitted parameters; AME enters only §4's comparison. Nothing wired. **No Lean** (see §5).

## 1. Literature and corpus first

Already covered by earlier averaging work: centre average E_Z on the mass chart and its q-ballot divided-power
form (`2026-12-04-mass-tower-unknowns-ledger.md`, `CentreAveragingRing.lean`); Euler divided-power slot
(`2026-12-04-mtower-slot-divided-powers.md`); C1 twist = Bernoulli(ρ_D) (`2026-12-04-markov-lens-probes.md`);
per-state normalisation (`SectorStateNormalisation.lean`). The corpus has no relabelling average of the
connected projection of #11772. Cuspidal/Coxeter support as the standard "connected" notion:
Geck–Pfeiffer (2000), as cited in `2026-12-05-a3-connected-channel.md` §2.

## 2. Rule (preregistered)

The Ocneanu trace is a trace, so conjugating the whole word changes nothing. Only the projection
`P_conn` ("keep T_w of full standard support") depends on how the A identical strands are labelled.
So average over the A! labellings:

`C̄_A(W) = Σ_v μ(v) tr_D(P_conn(T_v W T_v⁻¹)) / tr_D(T_c)`,
primary `μ(v) = q^{2ℓ(v)}/[A]_{q²}!` (q-divided-power denominator); arm (u) uniform `1/A!`.
`B = E⁺(A)·C̄_A`, same `E⁺(A)` as #11772. Words: `c^(A+1)` (primary), `Δ²σ₁`, chain `σ₁³σ₂³⋯`.

## 3. Result (MeV; single = #11772 rule, avg = primary weight)

| A | word | B single | B avg (primary) | B avg (uniform) |
|---|---|---|---|---|
| 2 | all three | 2.22376 | 2.22376 | 2.22376 |
| 3 | `c^(A+1)` | 7.427 | 7.943 | 7.951 |
| 3 | `Δ²σ₁` | 2.764 | 5.230 | 5.266 |
| 3 | chain | 5.010 | 6.649 | 6.672 |
| 4 | `c^(A+1)` | 28.195 | 31.859 | 31.941 |
| 4 | `Δ²σ₁` | 13.601 | 18.995 | 19.173 |
| 4 | chain | 9.433 | 17.373 | 17.574 |
| 5 | `c^(A+1)` | 124.6 | 143.7 | 144.3 |
| 5 | `Δ²σ₁` | 72.6 | 86.3 | 87.0 |
| 5 | chain | 16.1 | 41.0 | 42.0 |
| 6 | `c^(A+1)` | 643.6 | 737.7 | 741.3 |
| 6 | `Δ²σ₁` | 427.5 | 460.8 | 463.2 |
| 6 | chain | 26.0 | 90.4 | 93.5 |

## 4. Predictions against outcome

* **P0 holds.** A = 2 is unchanged (the only relabelling conjugates σ³ by σ).
* **P1 holds.** Max/min over the three words: A = 3 from 2.69 to 1.52; A = 4 from 2.99 to 1.83; A = 5 from
  7.7 to 3.5; A = 6 from 24.7 to 8.2. The word choice matters less, because the labelling dependence of
  `P_conn` was a large part of it. It does not vanish.
* **P2 holds (scope (a) negative).** The runaway persists and gets larger: `c^(A+1)` gives 143.7 MeV at
  A = 5 and 737.7 MeV at A = 6 (AME ~27 and ~30 MeV). Averaging raises `C_A` by 10–15 % for the preregistered
  word, so it also moves ⁴He from −0.36 % to +12.6 % against AME 28.296 MeV, and A = 3 to 7.94 MeV
  (T 8.482, ³He 7.718). The A ≤ 4 near-agreement of #11772 was therefore not robust under relabelling,
  which supports reading it as coincidence.
* **P3 holds.** Primary and uniform weights differ by under 4 % everywhere (q₀ is near 1).

Scope: this word family with this scale, with the relabelling average, alone. It does not exclude a
saturating scale or a different (e.g. bounded-degree) word, and the chain word at A = 5, 6 (41 and 90 MeV)
is also far from saturation.

## 5. What this does and does not establish

* It removes one free choice (labelling) from the #11772 rule, not the word choice, and it does not
  bring binding to saturation. The average is not Markov: it does not factor on split words.
* No Lean: the claim "tr is conjugation invariant, only P_conn is not" is true in any Hecke algebra but
  the corpus has no `H_n(q)` word trace in Lean to state it over, and the numbers are exact only
  numerically here. A Lean statement would need that carrier; not started.
* No Conditional row is proposed (no compiled class, and the result is negative).

## 6. Next

Averaging over *words* (rather than labellings) is the remaining reading of the owner's idea: a sum
over the outcome set weighted by the divided-power denominator. Not tried; it needs a rule for which words
are outcomes, which the γγ/SDP selection (`qou-ales`) would have to supply.
