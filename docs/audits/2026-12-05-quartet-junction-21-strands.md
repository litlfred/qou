# Quartet junction at 21 strands: lowest-spin reading (2026-12-05)

Follow-up to `2026-12-05-quartet-junction-contact-weight.md` (PR #11857, #11871; issue #11856; beans `qou-h1e0`, `qou-brng`).
Preregistration: `computations/probes/quartet_junction_weight/PREREGISTRATION-21.md` (commit 99bdabd69), written before any odd-strand value.
(Correction to that file: the sector dimensions for m = 1..7 nucleons are 2, 5, 42, 132, 1430, 4862, 58 786, not the list written there.)

## Method

Reading S' = delta on the lowest total spin of the block's own strands (j = 1/2 for odd strand count), `J(a,b) = M(a)+M(b)-M(a+b)`,
same engine, words and junction as the committed 12/18-strand runs. A new sparse constructor
(`sparse_lowspin_engine.py`) builds each generator column directly from the path basis, so no dense d x d table exists.
Validated: agrees with the dense engine for m <= 4 (differences 1e-121 or smaller) and reproduces the committed `M0(2), M0(4), M0(6)` to all 20 recorded digits.
Timing at 85 digits, 4 cores: 18 strands (d = 4 862) 16 s; 21 strands (d = 58 786) 1 890 s. No AME value; Arb arithmetic.

## Result, J / b_pair (witness `junction-lowspin-21.witness.json`)

| a \ b | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---:|---:|---:|---:|---:|---:|
| 1 | -0.364 | 0.111 | 0.073 | -0.102 | -0.010 | -0.141 |
| 2 |  | 0.548 | 0.335 | 0.252 | 0.212 |  |
| 3 |  |  | 0.213 | **-0.00085** |  |  |

(a = 1 means a single 3-strand nucleon; the 21-strand tetramer + trimer point is J(3,4).)

## Against the preregistered predictions

- Q1 J(3,4) < J(2,4): **holds** (trivially, -0.00085 < 0.252).
- Q2 J(3,4) in [0.10, 0.25]: **fails**. The value is zero to within the size of the other entries (|J(3,4)| < 0.001 b).
- Q3 J(3,3) >= J(3,4), J(2,3) >= J(2,4): **hold**.
- Q4 no parity sawtooth: **fails**. Along a = 2 the series is smooth and decreasing (0.548, 0.335, 0.252, 0.212). Along a = 3 it drops from 0.213 to ~0 in one step, and every a = 1 entry is small or negative. The trimer doublet and the single nucleon behave differently from the even blocks.

## What this says about 24 strands

- The decision rule gave a bracket [2.9e-6, -8.5e-4] for J(4,4), which is empty (lower > upper). The rule assumed a positive smooth trend in a, and the data falsify that premise. So the rule's formal reading ("bracket below 0.25, constructor not needed") is not trusted.
- 21 strands is a different sector (j = 1/2, odd blocks) from 24 strands (j = 0, tetramer + tetramer). The a = 2 series is the only smooth one; it reaches 0.212 at J(2,5) and does not settle J(4,4). I do not extrapolate a weight, because 0.33 sits inside the range of numbers the odd/even sectors produce (J(2,3) = 0.335 at 15 strands is a coincidence of this kind, found after the audit's 0.33 was known, and carries no weight).
- So 21 strands does **not** replace the 24-strand run. It shows the lowest-spin reading is not a stable series across block parity, which makes the even-even point J(4,4) the only one on the same footing as J(2,2) and J(2,4).
- The sparse constructor the card asked about now exists, and it was needed at 21 strands already. Cost of J(4,4) with it: d = 208 012, about (208012/58786)^2 x 90/78 = 14.5x the 21-strand run, roughly 7.6 hours on 4 cores at 85 digits (lower precision would shorten it). Not run.

No Lean class added. Nothing wired. No empirical input.

## Addendum: exact transfer-matrix evaluation; J(4,4) at 24 strands (same day)

**Bottleneck.** Every cost in the engine was the column sweep: d^2 x word length ~ 3.5e9 x 78 Arb operations at 21 strands (1 890 s), and about 7.6 h estimated at 24. The sums being computed are `tr W` and `||W||_F^2` over the lowest-spin sector, and they have structure the sweep ignored.

**Exact form.** `W = J N`, with `N = prod_i N_i` (generators 3i, 3i+1) and `J = prod_i J_i` (generators 3i+2, 3i+3). Each generator changes one path label given its two neighbours, so each block is a small matrix on two labels with the neighbouring labels as fixed context, and the blocks of a layer commute. Then `tr W = tr(J N)` and `||W||_F^2 = tr(W^T W) = tr((J^T J)(N N^T))`, both sums over pairs of paths with local factors, evaluated by a sweep along the path with a 4-position state (`transfer_engine.py`). Cost is polynomial in n; the sector dimension d appears only as an integer (path count).

**Checks.** M(2..7) agree with the column engine to the 25 recorded digits (M(7) is the 21-strand 1 890 s run); the engine uses the same Arb entries. Time for M(1..12) together: under 1 s. M(12) is 36 strands, d = 477 638 700.

**Result (J / b_pair, lowest-spin reading, `junction-transfer-table.witness.json`).** Row a = 2 stays smooth and positive: 0.548, 0.335, 0.252, 0.212, 0.165, 0.144, 0.109, 0.092, 0.064 for b = 2..10. Every junction with both blocks >= 3 nucleons is small or negative: J(3,3) = 0.213, J(3,4) = -0.00085, **J(4,4) = -0.131**, J(4,5) = -0.192, J(6,6) = -0.461.

**Disclosure.** M(8) was printed before J(4,4) was formed, so -0.131 is an unregistered observation, not a prediction. It is nonetheless the quantity the earlier question was about: the 24-strand tetramer-tetramer junction in this reading is negative, far outside the audit's 0.25-0.45 neighbourhood, so this reading does not reproduce a contact weight near 0.33 at quartet size. Scope (a): the SU(2) lowest-spin projection of this functional only, not the SU(4) singlet; it excludes nothing else.

**Other candidates.** The same dense/column pattern (sums over all paths of a sector) is used by `tetrahedral_3d_simplicial_binding.py` (`eval_word_m1`) and the probes that call it (`strand_level_audit_probe.py`, `framing_spin_orbit_belt_scale_probe.py`, `tetrahedral_3d_electrical_stokes_binding_table_probe.py`, `alpha_qalpha_inheritance_probe.py`). Whether their words factor into commuting local layers is not checked here; the full-Markov-weight sum (all sectors) needs the same sweep with the sector label summed.

### Addendum 2: all-sector Markov weight, and the shared function

`transfer_engine.py markov` sums the same path-sum over every final spin label with the Markov weight `[j+1]_q`, as `eval_word_m1` does. It reproduces the committed dense-engine values `M1(1..5)` to 15 digits and the ratios `J12, J22, J13, J14, J23 / J11` to 11 digits (asserted in `junction_transfer_markov_probe.py`), and runs to 36 strands in about 2 s per size. Unprojected J(a,b)/b_pair: J(2,2) = 0.973, J(3,3) = 0.927, **J(4,4) = 0.864**, J(6,6) = 0.685 (witness `junction-transfer-markov.witness.json`). So the unprojected junction keeps the slow decline seen at 12 to 15 strands and stays far above 0.33 at quartet size; the 15-strand values 0.973 / 0.955 in the earlier addendum are the same series.

`eval_word_m1` inside `tetrahedral_3d_simplicial_binding.py` is **not changed**: its production words have n = 3 and 6 strands (sector dimension at most 5), `compute_k2_slot1_invariants` takes 0.02 s, and the four probes that use it (`framing_spin_orbit_belt_scale`, `electrical_stokes_binding_table`, `strand_level_audit`, `alpha_qalpha_inheritance`) all call that fixed-size function. There is no bottleneck to remove there, so the old path stays the only path for those words. The path-sum cost only bites on the long chain words of this directory, which now use the exact form.
