# Closed-loop reading L: results (run after PREREGISTRATION-loop-half.md, commit 38992a6721)

Δ(q₀) = 2([2] − 1)/[2]² = 0.4999853, 0.0029 % below ½. Cell per complete quartet Δ·(4 + 2w)·b.
Bulk share u_b = 2/[2]² on every contact (two-ended projector share). Each cell: mean |error| % / signed median %.

| band | QL-H | QL-L2 | (H4 / L4, classical ½, for reference) |
|---|---|---|---|
| all | 2.919 / −1.90 | **2.008** / −0.04 | 2.582 / 2.087 |
| A ≤ 20 | 13.99 / +5.48 | 13.99 / +5.51 | 14.24 / 14.24 |
| 21–40 | 5.72 / +2.51 | 5.87 / +2.95 | |
| 41–60 | 3.04 / −1.85 | 2.61 / −0.93 | |
| 61–100 | 1.26 / −0.38 | 1.38 / +0.86 | |
| 101–150 | 2.00 / −1.66 | 1.30 / +0.04 | |
| 151–300 | 2.70 / −2.66 | 0.94 / −0.42 | |

Prediction 1 (Δ within 0.1 % of ½): **hit** (0.0029 %).
Prediction 2 (mean within 1 point of H4/L4, signed medians within ±3 % from A = 41): **hit** for both.

Reading: the classical ½ of the quartet cell is the q = 1 value of the closed-loop increment u_Q − u_b = [2]u_b − u_b,
and the q-form keeps the classical result (Lean `QuartetLoopHalf`: (q²+1)²(1 − 2Δ) = (q − 1)⁴). The whole row moves only
through the bulk share 2/[2]² (−1.1 % on edges), which lowers law H more than L2. Not derived: why the loop closes only
in complete quartets.
