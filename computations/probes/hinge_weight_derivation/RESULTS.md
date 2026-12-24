# Results: the hinge weight as the Markov-trace connected part (candidate #6)

Preregistration: `PREREGISTRATION.md`, pushed in 3f777a5d0e before any hinge trace. Script: `hinge_trace.py`.
Witness: `hinge_trace.json`. Every polynomial was re-verified at a fresh prime (all true). The muon and proton pins
agree to 10⁻⁷ or better.

| | R (bond units, muon pin) |
|---|---|
| K2 | 1 |
| K4 | 5.7747172 (the route-C value, reproduced) |
| H (u, v = 0, 1) | 10.5410691 |
| H_alt (u, v = 2, 3), sensitivity only | 10.5494969 |

| | c_h = R(H) − 2R(K4) + R(K2) | w_hinge^M = c_h·b_pair | ÷ production w_hinge | Δ(a_vol, a_surf), MeV |
|---|---|---|---|---|
| **H (primary)** | **−0.008365** | −0.0191 MeV | −0.053 | (−0.569, −1.795) |
| H_alt | +0.0000625 | +0.00014 MeV | +0.0004 | (−0.540, −1.704) |

Demand: (+0.320, +0.879).

* **P1 held**: c_h ≠ 0, but only barely. It is −0.0084 bond units, and its sign flips with the nucleon order.
* **P2 failed**: the primary c_h is negative.
* **Fail**: both orders move the pair by about (−0.55, −1.75) MeV. That is the "no hinge" result (#2), with the wrong
  sign and about twice the demand's size.

**What it means.**
* The exact Markov trace is almost exactly additive over two tetrahedra that share only an edge. Its connected part is
  under 1 % of one bond, and its sign depends on the nucleon order.
* So the strand cycles that a shared edge closes give no hinge of production's size, which is 0.158 bond units.
* With #5, which showed that fresh bonds don't saturate, the trace offers no hinge term at all.

## Verdict

**No candidate survives.** The six in `CANDIDATES.md` are:
1. shelling: overshoots 22-fold;
2. no hinge: the wrong sign;
3. Turaev–Viro with fixed labels: zero, the same as #2;
4. Turaev–Viro with a summed label: overshoots 60-fold;
5. the vacuum-ring cap: no cap;
6. the Markov-trace connected part: about zero, the same as #2.

The seventh, Kenyon, is not posed. The hinge stays an underived gluing correction. The bulk volume-and-surface demand it
was the lead for stays open, and no hinge-based fix exists in the corpus. Nothing is wired.
