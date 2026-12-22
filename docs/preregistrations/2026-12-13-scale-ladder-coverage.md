# Preregistration: how much discriminating power do the threshold menus behind the neutrino and heavy-quark numbers have? (S7, S8)

Written and committed BEFORE `computations/probes/sm_closure/scale_ladder_coverage_probe.py` first runs.
Beans: `qou-qydm` (neutrino masses), `qou-b1k4` (m_b, m_t). Follows the predecessor note
`docs/audits/2026-12-13-neutrino-seesaw-exponent-sensitivity.md`.

## Question

The conditional neutrino seesaw (`bring-a4-seesaw-pmns-comparison`) and the heavy-quark comparison
(`heavy-quark-pendleton-ross-georgi-jarlskog-comparison`) both read their scale off the Sweedler ladder
`M^(k) = M_Z(q0) (q0^2 - 1)^(-k)`. Provenance traced before this run (read only, nothing computed):

- `k = 14` ("7-hop") is one of four `M_R` candidates in `weinberg_two_stage_chiral_threshold_probe.py`
  (`k = 12, 14, 15` and a Markov-pole scale). Its stated origin, `NeutrinoUnknotSweedlerMassLift`, contains
  `k = 8` and `k = 12` only; `k = 14` first appears as one grid point of the Family-A sweep `k in {8,...,16}`
  of the `sm8w` neutrino probe.
- The two-stage probe evaluates 96 cells (4 `M_R` x 4-5 `M_U` x scalar content x `N_H`). The cell quoted in
  the paper, `(k = 14, Lambda_EWB, triplet, N_H = 2)`, is the cell closest to the measured `sin^2 theta_W(M_Z)`.
  The seesaw then "locks" `M_R` to that cell.
- The seesaw has 5 arms; the quoted one (`S1`) uses `m_D3 = sqrt(q0) m_tau(q0)`; the bare arm `S2` differs by
  the factor `q0` in `m_nu3`.

## Method (exact; formal part first)

1. **Lean (formalize-first).** `QOU/StandardModel/ScaleLadderCoverage.lean`, over an ordered commutative
   ring, no division: if consecutive rungs of a decreasing ladder differ by at most `W^2`, every target between
   the first and last rung is within a factor `W` of some rung. This is a pure covering statement; no
   physical input.
2. **Probe** (mpmath, values read from the committed witnesses; measured values only as comparison columns):
   a. the single-step and even-step Sweedler ratios at `q0`, and the window `W` each ladder covers;
   b. the 96-cell `sin^2 theta_W(M_Z)` table of `weinberg-two-stage-chiral-threshold.witness.json`: the
      spread of the cells, how many lie within 0.1 %, 0.5 %, 1 % of the comparison value, and the expected
      best-of-96 distance under a flat density over the occupied range;
   c. the seesaw arms of `seesaw-pmns-weinberg-lock.witness.json`, as a table.

## Predictions (stated before running)

- P1 (Lean). The covering lemma compiles with no `sorry` and no axiom beyond Lean's core three.
- P2. Single-step Sweedler ratio `1/(q0^2-1)` is below 5, so the single-step ladder covers every target in
  its span to within a factor `W = sqrt(1/(q0^2-1)) < 2.1`; the even-step ratio `(q0^2-1)^(-2)` is below 25,
  so the even ladder covers to within a factor 5. Consequence: "some `k` lands within a factor 2 of the
  measured scale" carries no information for either neutrino or heavy-quark scales.
- P3. In the 96-cell table more than 5 cells lie within 1 % of the comparison `sin^2 theta_W`, and the
  observed best distance (336 ppm) is within a factor 3 of the flat-density best-of-96 expectation. If so,
  the `k = 14` cell is what a best-of-96 search returns by chance, and `k = 14` is selected against
  `sin^2 theta_W`, not derived.
- P4. Given `k = 14` fixed by P3 (i.e. by `sin^2 theta_W`, not by neutrino data), the neutrino `Delta m^2_31`
  is a single second comparison per arm. P4 records each arm's deviation and makes no claim of a hit.

## Falsifiers

P2 fails if either ratio exceeds its bound. P3 fails if at most 5 cells lie within 1 %, or if the observed
best distance is more than 3 times smaller than the flat-density expectation (that would make the `k = 14`
cell a genuine outlier worth a derivation hunt).

## Scope

Scope-(a) diagnostic plus one scope-(b) covering lemma about ladders (pure mathematics). Nothing is wired,
nothing changes status, no exponent is chosen. Measured values never enter the Lean file.
