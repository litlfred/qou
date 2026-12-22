# Attack B: a real-q readout R_q of the Bloch class 2[ζ₆] of 4₁ (2026-12-18)

Preregistration: [`attackB-prereg.md`](attackB-prereg.md) (written before any evaluation at q₀).
Scripts: `attackB/series.py` (sympy, exact expansions), `attackB/evaluate.py` (mpmath 60 dps,
exact objects and q₀ comparison), output `attackB/evaluate.out.txt`. Lean draft (scratch, not in
the repo): `attackB/MuonReadoutRealQ.lean`, also at `/home/claude/scratch-readout/`;
`scripts/lean-verify.sh` with `LEAN_VERIFY_NO_SORRY=1`: exit 0, sorry-free, any commutative ring.
No measured value enters a derivation; q₀ is the proton pin, used as given. Nothing wired.

**Verdict: all preregistered candidates fail (scope a).** Every derived first correction is
O(ħ) or O(ħ²) with a coefficient of 10⁻²–10⁻¹. At q₀ that gives |δ| ≥ 3.5 × 10⁻⁴, which is
1,650× or more the needed −2.112 × 10⁻⁷. The exponentially small part, measured for Faddeev, is
below 5 × 10⁻¹⁴.

## Literature (read first; prior art to track)

- Faddeev 1995; Faddeev–Kashaev 1994 (Φ_b, pentagon). Semiclassical expansion
  log Φ_b(w/2πb) ~ Σₙ (2πib²)^{2n−1} B_{2n}(½)/(2n)! · Li_{2−2n}(−e^w):
  Andersen–Kashaev, *A TQFT from quantum Teichmüller theory* (CMP 2014, arXiv:1109.6295).
- The 4₁ state integral and its series Φ̂(h) = 1 + 11h/(72√−3) + 697h²/(2(72√−3)²) +
  724351h³/(30(72√−3)³) + …: Andersen–Kashaev (as above); Garoufalidis–Kashaev, *From state
  integrals to q-series* and *Evaluation of state integrals at rational points* (arXiv IDs not
  re-verified here); Garoufalidis–Zagier 2111.06645 (held); Dimofte–Garoufalidis 1202.6268
  (held; one-loop invariant 3^{−1/4}). Corpus: the rungs 11/72, 697/10368 and 724351/11197440 are
  certified in the 2026-11-28 audit.
- The cyclic quantum dilogarithm: Kashaev 1995 (the 6j-symbol and the volume conjecture);
  Faddeev–Kashaev–Volkov 2001 (*Strongly coupled quantum discrete Liouville theory I*).
  Bloch–Wigner D: Zagier, *The dilogarithm function*.
- Corpus: #14375 (chart search; the Schwarzian formula, B₂-cancelling shift rules), #14384 and
  #14627 (cone telescope, Bloch class), and 2026-11-29 route 1 (the identity −log(x; q⁻¹)_∞ =
  Li₂^J/ħ_q).
- **Prior art to add, if any of this is written up:** Andersen–Kashaev 2014 for the Φ_b
  expansion; Garoufalidis–Kashaev for the 4₁ state integral at real b;
  Faddeev–Kashaev–Volkov 2001 for the cyclic dilogarithm.

## Results (δ := R_q(2[ζ])/V − 1; V = 2D(ζ₆); ħ is the semiclassical parameter)

| cand. | exact expansion of δ (closed form) | first correction, sign | δ(q₀) ρ1: ħ = ħ_q | ρ2: ħ = log q | /target |
|---|---|---|---|---|---|
| B1 Faddeev Φ_b, b real | (√3/V)(ħ²/24 − 7ħ⁴/2880 + 341ħ⁶/483840 − 5461ħ⁸/11059200 + …) | **+√3ħ²/(24V)**, + | +3.4883e-4 (exact Φ_b) | +3.8682e-4 | −1652, −1832 |
| B2 AK state integral, full | −(log 3/4V)ħ + (11√3/216V)ħ² + ħ³/(54V) + 1081√3ħ⁴/(174960V) | **−(log 3)ħ/(4V)**, − | −1.2970e-2 | −1.3634e-2 | +6.1e4, +6.5e4 |
| B2 AK, one-loop normalised | (11√3/216V)ħ² + ħ³/(54V) + … | **+11ħ²/(72√3·V)**, + | +4.3597e-4 | +4.8406e-4 | −2064, −2292 |
| B3a cone, classical F, N = ∞ | 0, exactly, at every q (double telescope) | none | 0 | 0 | 0 |
| B3b cone, finite N | (F(p^{2N}) − 2F(p^N))/V ≈ −(2√3/V)p^N(1 + N log q) | −, size O(1)·p^N | N = 10: −1.04 | N = 60: −2.36e-2 | +4.9e6, +1.1e5 |
| B3c Jackson F_q (Q_J) | (π/(3V) − ½)ħ_q + (√3/(12V) − 1/12)ħ_q² + … | **(π/(3V) − ½)ħ_q**, + | +1.4485e-3 (fixed q₀) | n/a | −6858 |
| B4 cyclic D_N | no power series in ħ: see below | **−(5ħ/3V)·log\|2 sin(πN/6)\|**, depends on N mod 6 | undefined (N = 63.41) | undefined (N = 60.22) | — |

- ρ2 re-expanded in ħ_q (exact): B1 δ = (√3/V)(ħ_q²/24 + ħ_q³/24 + 103ħ_q⁴/2880 + …). The
  first coefficient is the same under both rules.
- The Faddeev numerics use the exact Φ_b, from its integral representation on ℝ + iπb/2. It
  matches the series to 5 × 10⁻¹⁴ at ħ_q, so the exponentially small part is below that.
- The AK series was checked against the exact Kashaev invariant ⟨4₁⟩_N at N = 200 and 400: it
  agrees to O(h⁴).
- B4 in detail. The 4₁ shape ζ₆ sits on the singular locus of the cyclic dilogarithm: ζω^k = 1
  at k = 5N/6. So the Euler–Maclaurin series (regular part −√3ħ²/(12V) + √3ħ⁴/(360V) − …) is not
  the asymptotics. Found numerically at N up to 483, error O(ħ⁴), and not proved:
  δ_N = −(5ħ/3V)log|2 sin(πN/6)| + ħ²(−√3/(12V) − Cl₂(2π·frac(5N/6))/(2π²V)) + O(ħ⁴).
  It diverges for 6 | N. Under ρ1 or ρ2, N is not an integer, so the readout is undefined.
  Rounding N is not a preregistered rule; for the record, N = 63 gives −5.7e-2 and N = 60
  diverges.
- B3b: the N at which the finite cone would hit the target is N = 181.09. That is a fit and was
  not chosen; no corpus rule gives it.
- B3c, fixed q₀: δ = +1.45e-3. This differs from the 2026-12-07 figure of +0.0186 %, which
  re-pinned q₀ through the proton relation.

## Structural reading

All four objects are q-Pochhammer or Φ_b readouts of the same Li₂ data. Their corrections are
Bernoulli polynomials at the shift s times Im Li_{2−m}(ζ₆): Im Li₁ = π/3, Im Li₀ = √3/2,
Im Li₋₂ = −√3. The Lean draft proves the ring identities Li₀(ζ) = ζ² and (1 − ζ)³ = −1 from
ζ² − ζ + 1 = 0, and 2·B₂(½) + B₂(0) = 0. The one-loop data (log 3, or B₁) give O(ħ). The
symmetric shift s = ½ (Faddeev) removes O(ħ) but leaves B₂(½)·√3/2 at O(ħ²). Getting to the
target size 10⁻⁷ needs the ħ² term removed by a derived reason, and none of the objects
supplies one. The exponentially small sector (B3a exactly, B1 below 5 × 10⁻¹⁴) is far too small.
At ħ ≈ 0.1, the scale 2 × 10⁻⁷ is the ħ⁴ scale.

**Disclosed coincidence, not scored:** B1's *second* correction −7√3ħ⁴/(2880V) is
−1.999 × 10⁻⁷ at ħ_q (0.946 × target) and −2.46 × 10⁻⁷ at log q. It is not B1's first
correction: the +√3ħ²/(24V) term is present, so B1 fails. Keeping only the ħ⁴ term would mean
dropping the ħ² term after seeing the numbers, which is a fit. This parallels the #14375 Simpson
coincidence of +2.12e-7 in the t chart. Both say the same thing: the gap has the size of an
ħ⁴ Bernoulli term. Opening a lead here would need a preregistered, derived mechanism that
cancels the B₂ term (Im Li₀) in the Faddeev readout before any evaluation.

## Not covered

Garoufalidis–Zagier descendants and the rational-point series Φ_α. Twisted or descendant
state integrals. Readouts of Φ_b at complex b (real q needs b² ∈ iℝ, which is outside the
brief's "b real").
