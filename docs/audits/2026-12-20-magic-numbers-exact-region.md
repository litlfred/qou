# Magic numbers: the exact (C, D) region, and the ribbon reading (2026-12-20)

This audit was opened because the owner asked to "work the magic numbers". It follows up
`conj:magic-numbers-from-q`, which PR #16141 restated in Lean as an open proposition, and
the 2026-12-04 audit
[`2026-12-04-spin-orbit-strength-from-twist.md`](2026-12-04-spin-orbit-strength-from-twist.md).
The probe is `computations/probes/magic_polygon/`. It was preregistered in
`PREREGISTRATION.md` before the first run, and Addendum 1 was written before the second part
ran. Nothing is wired, and no measured value is used. The target is the integer ladder
2, 8, 20, 28, 50, 82, 126. All arithmetic is exact (`fractions.Fraction`).

## Literature (read first)

- **Spin-orbit added by hand.** Mayer (1949) and Haxel, Jensen and Suess (1949) add l·s to
  the oscillator and fit its strength.
- **Nilsson modified oscillator.** It uses C = −2k and D = −kμ, with the shell centroid
  subtracted.
- **Raychev et al., J. Phys. G 24 (1998) 1931.** The u_q(3) ⊃ so_q(3) oscillator generates
  the l(l+1) term at order τ but no l·s. For metal clusters it gives 2, 8, 20, 40, 58, 92.
- **Manton, "Lightly bound Skyrmions, tetrahedra and magic numbers",
  [arXiv:1707.04073](https://arxiv.org/abs/1707.04073).** FCC truncated tetrahedra give
  A = 4·Tet(N). These are exactly the corpus's N44 closed layers A_n = 4·C(n+2,3). They
  reproduce only the oscillator closures 2·Tet(N+1) = 2, 8, 20, 40, 70, 112 per species, not
  28, 50, 82 or 126. This is prior art for N44's layer counts.
- **Cook's FCC lattice model ([arXiv:1101.4251](https://arxiv.org/abs/1101.4251)).** It maps
  lattice coordinates to (n, j, m, s, i). The paper marks 28, 50, 82 and 126 but does not
  derive them from the lattice.
- **Ding, Wang, Yao, Hergert, Liang, Bogner,
  [arXiv:2504.09148](https://arxiv.org/abs/2504.09148) (APS, 2025).** In this paper the
  magic numbers beyond 20 emerge from a transition from spin symmetry to pseudospin symmetry
  as the resolution scale is lowered (chiral EFT with SRG). This is the current mainstream
  account of where the l·s strength comes from.

A useful exact identity: the spin-orbit ladder is 2·Tet(N) + 2(N+1) for N ≥ 3, that is
28, 50, 82, 126. Each closure is the oscillator closure of the shell below plus the top-j
level j = N + ½, whose 2N+2 states come from shell N.

## Results

Levels (N, l, j) with N ≤ 8 have energy e = N + D·l(l+1) + C·ls. The "centroid" variant
subtracts the shell centroid D·N(N+3)/2. The **ordering criterion** says the Mayer–Jensen
groups are strictly ordered. It gives 197 strict linear inequalities (203 for centroid), so
the region is an open convex polygon with rational vertices.

| | plain | centroid |
|---|---|---|
| polygon vertices | 7 | 7 |
| twice the area | 465589/36590400 | 1965850597/116430279966 |
| MHO ²⁰⁸Pb point (−0.14, −0.024) | inside | inside |
| ribbon line C = 2D meets region for | D ∈ (−1/35, 0) | D ∈ (−1/28, 0) |
| binding pair at that end | 1p½ (N=5) below 0i11/2 (N=6) | same |
| μ = 2D/C over the closure | [−1/11, 19/26] | [−1/11, 19/27] |

The vertices are in the witness `magic-polygon.witness.json`.

Outcomes against the preregistered predictions, unedited:

- **P1 holds.** The region is non-empty in both conventions.
- **P2 holds.** The MHO ²⁰⁸Pb point lies inside the region.
- **P3 fails.** Under the ordering criterion, the ribbon reading R-J (C = −2t, D = −t)
  gives the ladder for every 0 < t < 1/35. At t = ln q₀ = 0.10434 it fails, because the
  0i11/2 level falls into the 82–126 shell. ln q₀ is 3.65 times the bound.
- **P4 fails as stated.** The closure reaches μ < 0 near the vertex (−11/60, 1/120).
- **P5 holds.** C ≤ 0 on the closure.
- **P6 holds on 0 < t ≤ 1/2, exactly.** Under the audit's gap criterion (the 7 largest
  gaps up to cumulative count 184 fall at the ladder), no t on the ribbon line works. The
  scan is exact: the outcome is constant between 1,123 rational breakpoints (level crossings
  and gap equalities), and every interval and every breakpoint was tested. The best is 5 of
  7, at t = 1/59: closures 2, 8, 20, 40, 70, 82, 126. This confirms the 2026-12-04 numeric
  scan.

### Ray scans (Addendum 2, centroid convention)

The same exact breakpoint scan, run along rays C = rD:

| ray | t giving 7 of 7 | comparison |
|---|---|---|
| C = 4D (Nilsson μ = ½) | one run, t ∈ [233/9048, 229/8740] ≈ [0.025752, 0.026201] | corpus point t = (q₀−1)/4 = 0.027495 fails: 2, 8, 20, 28, 50, 82, 164 |
| C = 2D | none (best 5 of 7) | |
| C = (35/6)D (MHO ²⁰⁸Pb ray, comparison only) | t ∈ [0.021589, 0.024785] | MHO point t = 0.024 passes |

- **P7 holds at the cut-off 184, but the verdict on the corpus point depends on the
  cut-off.** There is a 7-of-7 window on the μ = ½ ray at every cut-off tested. The corpus
  point C = −(q₀−1) lies outside it at 168 and 184, because 164 enters the top seven. At 140,
  the cut-off used by `framing_spin_orbit_dirac_scale_probe.py`, it lies inside: the window
  widens to t ∈ [0.02575, 0.02978]. That probe's merged finding (q₀ inside the 7-of-7 window
  43/39 < q < 19/17 under D = −(q−1)/4) and this one agree once the cut-off is fixed. The
  ladder closes at 126 and the next oscillator closure is 168, so 140 never sees whether a
  false closure appears between 126 and 168. 184 does, and that is why it is the stricter
  test. See the sensitivity table below.
- **P8 holds.** No t on the centroid ribbon ray works.
- **P9 holds.** The MHO ray has a window, and the MHO point is inside it.

### Exploratory, not preregistered: which strength falls in the μ = ½ window

These candidates were chosen after the window was seen, so look-elsewhere applies. This
is a lead, not evidence. Write s for the spin-orbit strength, with C = −s and D = −s/4.
The window is s ∈ [0.10301, 0.10480].

| s | value | 7 of 7? |
|---|---|---|
| q₀ − 1 | 0.109979 | no (164 in place of 126) |
| 1 − 1/q₀ | 0.099082 | no (40 in place of 28) |
| ln q₀ | 0.104341 | yes |
| (q₀ − q₀⁻¹)/2 | 0.104530 | yes |
| q₀^½ − q₀^−½ | 0.104388 | yes |

At the cut-off 140 the window is wider and q₀ − 1 passes as well (table below). So the
split below holds only at the stricter cut-offs 168 and 184.

The three that pass are odd under q ↔ 1/q, and agree with ln q₀ up to O(ln³ q₀). The two
that fail are not odd, and differ from ln q₀ at O(ln² q₀). So the window cannot tell apart
any strength that is bar-odd to second order. μ = ½ itself (D = C/4) is still a named
choice, not derived.

### Cut-off sensitivity (added after reconciling with the 2026-12 framing probe)

The gap criterion counts closures up to a cumulative cut-off. Here are the results at three
cut-offs, as the number of 7-of-7 runs (best hits):

| cut-off | ribbon C = 2D, plain | ribbon C = 2D, centroid | μ = ½ ray, C = 4D | corpus point C = −(q₀−1), D = C/4 |
|---|---|---|---|---|
| 140 | 0 (5) | 0 (6) | 1 (7), t ∈ [0.02575, 0.02978] | passes |
| 168 | 0 (5) | 0 (5) | 1 (7), t ∈ [0.02575, 0.02620] | fails (164) |
| 184 | 0 (5) | 0 (5) | 1 (7), t ∈ [0.02575, 0.02620] | fails (164) |

The single-ribbon exclusion holds at every cut-off. Whether the corpus point passes on the
μ = ½ ray, and the bar-odd split above, depend on it.

## What this means for the conjecture

1. **Ordering is cheap, gaps are not.** The ladder as an ordering holds arbitrarily close to
   (C, D) = (0, 0), so any small enough derived (C, D) with C < 0 "has" the magic numbers.
   A shell-structure statement therefore has to be about gap sizes, and the Lean
   `magic_numbers_from_q`, which uses local peaks of δ²Φ, is a gap-type statement. That is
   correct, and it should stay that way.
2. **The single-ribbon reading is now excluded exactly**, under the gap criterion and for
   every strength in (0, ½]. Getting the large gaps at 28, 50, 82 and 126 needs l·s strength
   that is independent of the orbit-orbit term. That is the pseudospin and relativistic
   source of the literature, and the open work item `qou-frso` (claimed by another thread
   since 2026-12-13).
3. **The FCC route (N44) gives only the oscillator closures.** This is Manton's 2017 result,
   and it should be cited wherever the corpus counts closed tetrahedral layers.

## Next

- A preregistered probe for a second, derived l·s source, scored with the exact gap scan,
  so that each candidate gets a yes or no instead of a numeric best-of.
- Any change to the conjecture block or its Lean goes to an owner card first.
