# Does the complete quantum invariant of the figure-eight bundle give the muon law? (2026-12-26)

Bean `qou-6gf9`. Owner, 2026-12-26 12:11Z: *"Keep siblings occupied"*. Follows [the three-lepton audit](2026-12-26-mu-p-three-lepton-rule.md), which left this route open.
[Preregistration](../../computations/probes/mu_p_complete_invariant/PREREGISTRATION.md), [exact probe](../../computations/probes/mu_p_complete_invariant/probe.py),
[output](../../computations/probes/mu_p_complete_invariant/probe.out.txt). The numerical run uses logarithms, so it is kept in the project folder (`muon-proton-side-2026-12-26/descendants_41.py`). Nothing is wired and no pin moves.

## Result

**No version found gives the muon law with the measured correction.** Almost all were already scored. The one family left, the descendants of the two q-series of 4₁, fails for every whole number m at first order, and for |m| ≤ 60 at q₀.
The closest is 451 times too large.

Notation: `t = log q₀`, `V = Vol(4₁)`, D = readout/law − 1. The gap needs D = −2.11e-7 ± 0.22e-7.

## What was already covered

| version | status |
|---|---|
| Kashaev, coloured Jones at roots of unity, Turaev–Viro | no value at real q. Kashaev's series scored: +7.3 % (2026-12-06) |
| Andersen–Kashaev state integral | −4.10e-4, 1942 times the need (2026-12-23, 2026-12-26) |
| trivial sector | 3.5e-12, too small (2026-12-26) |
| geometric sector at real q | +4.71e-4 or +1.38e-3 (2026-12-26) |
| the q-series `G⁰` alone | −83 % (2026-12-26) |
| quantum-dilogarithm volumes, all charts tried | first correction of order ħ or ħ² (2026-12-07, 12-14, 12-18) |
| twisted torsion growth | 10⁴ to 10⁶ times too large (2026-12-18) |
| Jones polynomial and A-polynomial at q₀ | 3.3 % (2026-12-26) |

**The rotated 3D index adds nothing.** It equals `G⁰G¹` (arXiv:2007.10190, eq. 80). Up to a constant phase, the geometric sector is `W = ½(|τ|^{-1/2} G⁰ + i |τ|^{1/2} G¹)`, so `G⁰G¹ = 2 Im W²`. Its oscillation therefore has the phase `2 arg W`, which is the row "geometric sector".

## The family that was left

For each whole number m the pair `(G⁰_m, G¹_m)` solves `y_{m+1} − (2 − q^m) y_m + y_{m−1} = 0` (same paper, eqs. 11 and 13). Only m = 0 had been scored.

**At first order, exactly.** Put `q = e^{−t}` and `y_m = ζ^m (1 + t p(m) + …) y_0` with `ζ = e^{iπ/3}`. The recursion gives `p(m) = m²/(2√−3) + m/6`. The rate of the phase is then

  `V/t² + s₁(m) + …`, with `s₁(m) = (11 − 36 m²)/(72√3)`.

- Against `V/t²` the first correction vanishes only if `36 m² = 11`. No whole number does this.
- With the derivative taken in ħ_q, against `V/ħ_q²`, it vanishes only if `36 m² = 11 + 6√3·V`, which is between 0 and 36. No whole number does this either.

So the law is not exact for any member of the family.

**At q₀.**

| m | D against `V/t²` | D against `V/ħ_q²` |
|---|---|---|
| 0 | +4.71e-4 | +1.38e-3 |
| 1 | −1.00e-3 | **−9.53e-5** |
| −1 | −1.14e-3 | −2.38e-4 |
| 2 | −5.17e-3 | −4.26e-3 |
| −2 | −6.31e-3 | −5.41e-3 |

For larger |m|, up to 60, D is further away. The m = 1 value in the law's own chart has the right sign and is 451 times too large. Nothing singles out m = 1, and it is the best of 242 tries.

Sums of descendants with coefficients in ℚ(q) are not tested: two of them span the whole family, so free coefficients fit anything.

## Corrections to the preregistration

- **A factor of 2.** The readout was written with `G¹` in the normalisation of the 2026-12-26 probe, while the formula used was the paper's, which is twice as large. The preregistered check at m = 0 failed on the first run and caught it. The corrected readout is `½(τ^{-1/2}G⁰ + τ^{1/2}G¹)`, and both m = 0 values then agree. The first output is kept (`descendants_41.first-run.out.txt`).
- **A sign.** The condition for the second reading was written as `s₁ = V/12`. It is `s₁ = −V/12`.

## What is left

- The L²-Alexander torsion of 4₁ is a real-parameter invariant whose value at 1 is exactly `e^{V/6π}` (Dubois–Friedl–Lück). It is not a quantum invariant, and nothing links its parameter to q. Its values near 1 are not known, so it is not scored.
- A readout that is not the rate of a phase or of a logarithm would be a new premise. None has been derived.
- So if `m_μ/m_e = V/ħ_q²` is right, it is a statement about the leading term by definition, as in PR #19821 where the volume is a residue. The complete invariant does not supply the 211 ppb.

## Literature

- Garoufalidis, Gu, Mariño, *The resurgent structure of quantum knot invariants*, [arXiv:2007.10190](https://arxiv.org/abs/2007.10190): eqs. (11), (13), (38), (72), (80), read.
- Garoufalidis, Gu, Mariño, Wheeler, [arXiv:2111.04763](https://arxiv.org/abs/2111.04763): used through the 2026-12-26 audit.
- Dubois, Friedl, Lück, *The L²-Alexander torsion of 3-manifolds*, [arXiv:1410.6918](https://arxiv.org/abs/1410.6918): Theorems 1.1 and 1.3. Liu, [arXiv:1509.08866](https://arxiv.org/abs/1509.08866): Theorem 1.2.
