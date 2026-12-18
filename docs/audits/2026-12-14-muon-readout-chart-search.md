# The muon readout across charts: the first correction depends on the chart only through its Schwarzian (2026-12-14)

Thread "Search for a chart with no one-loop term" (attack 3 of 3 on the muon relation).
Preregistration: [`computations/probes/muon_readout_chart_search/PREREGISTRATION.md`](../../computations/probes/muon_readout_chart_search/PREREGISTRATION.md),
written before the probe ran; script `probe.py` and output `probe.out.txt` beside it.
Lean: [`QOU/MassTheory/MuonReadoutSchwarzian.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/MuonReadoutSchwarzian.lean)
(sorry-free; axioms propext, Classical.choice, Quot.sound; any commutative ring).
Owner card 2026-12-14 20:02Z: *"Audit, probe and Lean lemma"*. Nothing is wired; no paper block
changes; no measured value enters a proof or a criterion.

## Literature and corpus (read first)

- 2026-12-07 audit `2026-12-07-muon-relation-quantum-volume.md`: Q_J, Q_S, the Dirac chart and
  the energy readouts E_n at q₀. No hit. Not repeated here.
- 2026-11-29 audit `2026-11-29-closing-the-muon-carrier-gap.md`, route 1 (report C1): in the
  ħ_q chart the Jackson pair (shift 0) and the Faddeev pair (shift ½) have κ = 0; one shift
  fixing order ħ⁰ exists only at s ≈ 1.028 or −0.028 and was not chosen.
- 2026-12-06 audit `2026-12-06-muon-identity-correction-scope-a-negative.md`: the Kashaev
  ħ-readout carries the one-loop term (3/2)ħ/Vol, +7.3 % at q₀.
- Euler–Maclaurin expansion of the q-Pochhammer (standard; the form used in route 1 of the
  11-29 audit, report C1, with the argument B_m(1 − s)): −log(x e^{−st}; e^{−t})_∞ = Li₂(x)/t + Σ_{m≥1} B_m(1 − s) Li_{2−m}(x) t^{m−1}/m!.
- Schwarzian derivative and its invariance under Möbius maps: standard (e.g. Ovsienko–Tabachnikov,
  *Projective Differential Geometry Old and New*, 2005, ch. 1).

## Setup

t = log q, V = Vol(4₁) = 2Cl₂(π/3) = (3√3/2)·L with L = L(χ₋₃, 2). The object is the phase
Θ_s(t) = −2 Σ_{k≥0} arg(1 − ζ₆ e^{−(k+s)t}) (Θ_0 = Q_J/ħ_q), and mixtures Θ_μ = Σ wᵢ Θ_{sᵢ}
with Σ wᵢ = 1. A chart is u(t) = t + O(t²); t = u + βu² + γu³ + …; S_u = 6(γ − β²) is the
Schwarzian of t(u) at 0. The readout is R_u = −dΘ/du.

## Results

1. **The one-loop term of the readout does not depend on the chart.** If Θ = V/t − κ log t + …,
   then in every chart the readout carries the same κ/u, because log t = log u + βu + ….
   Changing the chart cannot remove Kashaev's 3/2 term; only a different object can. Every
   Θ_μ has κ = 0. (Elementary; not formalised, because it involves log.)
2. **Schwarzian formula.** R_u = V/u² − e₁ + O(u), with
   e₁ = (√3/2)·Σ wᵢ B₂(sᵢ) − (V/6)·S_u. Lean: `chart_expansion` (the expansion of u·Θ, exact
   remainder) and `six_mul_firstCorrection` (6e₁ = 6f₁ − V·S). Checked symbolically for 32
   object–chart pairs by the probe (exact sympy algebra).
3. **Möbius charts in q all have S = ½** (`schwarzian_mobius_q`: 12·S = 6 for every
   u = (q − 1)/(1 + c(q − 1)); c = 1 is ħ_q, c = 0 is q − 1). Charts that are Möbius in t have S = 0.

| chart | S | Jackson s=0 | Faddeev s=½ | Simpson | Gauss–Legendre-2 |
|---|---|---|---|---|---|
| t = log q | 0 | √3/12 | −√3/24 | **0** | **0** |
| ħ_q, q − 1, 2(q−1)/(q+1) | ½ | √3(2 − 3L)/24 | −√3(1 + 3L)/24 | −√3L/8 | −√3L/8 |
| 2 sinh(t/2) | −¼ | √3(4 + 3L)/48 | √3(3L − 2)/48 | √3L/16 | √3L/16 |
| sinh t | −1 | √3(1 + 3L)/12 | √3(6L − 1)/24 | √3L/4 | √3L/4 |
| tanh t | 2 | √3(1 − 6L)/12 | −√3(1 + 12L)/24 | −√3L/2 | −√3L/2 |

Simpson is weights ⅙, ⅔, ⅙ on shifts 0, ½, 1 (`simpson_bernoulliTwo`). Gauss–Legendre-2 is
equal weights at ½ ± √3/6 (`gaussLegendre_bernoulliTwo`).

## Verdict: null in the relation's chart (scope a, with a conditional family-wide part)

- **Hits exist only where S = 0**, for example t = log q, with any shift rule that integrates
  B₂ to zero. There the leading term is V/(log q)², not V/ħ_q².
- **In ħ_q (S = ½)**, e₁ = 0 needs Σ wᵢ B₂(sᵢ) = L/4 = 0.19533. On [0, 1], B₂ ≤ ⅙
  (`bernoulliTwo_le_one`), so no positive mixture of shifts in [0, 1] reaches it. This is
  unconditional. With rational shifts and weights outside that range it would force L ∈ ℚ,
  and the irrationality of L(χ₋₃, 2) is open. So the family-wide exclusion is conditional, as in
  route 2 of the 11-29 audit. A real shift chosen to hit it would be a fit, and was not chosen.

## Numeric check (disclosed, not in the repo)

The preregistered numeric check N1/N2 (mpmath, 40 digits, direct sums) was run once and agreed
with the exact e₁, e₂, e₃ to the next order (differences 10⁻⁹ to 10⁻¹³ at t = 0.003). It set a
working precision, which the exact-compute ratchet counts as non-exact, so it was removed from
`probe.py` (owner card 2026-12-14 21:30Z, verbatim option: *"Make the probe exact"*). Its script and
output stay in the project folder `muon-relation-2026-12-14/attack3-chart-search/`. The comparison
row below comes from that run.

## Comparison row only (q₀ = proton pin, as given; not a criterion)

| | value at q₀ | against V/ħ_q² |
|---|---|---|
| V/ħ_q² (carrier) | 206.768326370674 | 0 |
| V/t² | 186.450430663977 | −9.83 % |
| Simpson readout, t chart | 186.450470184973 | −9.83 % |

The Simpson readout is +2.12 × 10⁻⁷ above V/t², which is close in size to the muon gap
(2.112 × 10⁻⁷). It is measured against a different leading term, so the match is a coincidence
of size and not a test. Nothing is built on it.

## Not covered

Garoufalidis–Zagier descendants and the rational-point series Φ_α (open item of route 2), and
objects other than shifted q-Pochhammer phases, except through result 1.
