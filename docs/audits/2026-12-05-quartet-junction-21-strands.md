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
