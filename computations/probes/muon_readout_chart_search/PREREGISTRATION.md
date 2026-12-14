# Preregistration: a real-q chart in which the readout has no first correction (attack 3, 2026-12-14)

Written before any script was run. No measured value enters a criterion; q₀ appears only in
comparison rows at the end, labelled as such.

## Disclosure

While writing this file I did the order-t¹ algebra below by hand (Euler–Maclaurin and the
Schwarzian identity). So H2–H4 are symbolic statements I already believe; the probe checks
them at high precision and on the full series. No q₀ number was computed before this file.

## Not repeated (already on record)

- 12-07 audit: Q_J, Q_S, Dirac chart, energy readouts E_n, at q₀. No hit.
- 11-29 report C1: in the ħ_q chart, the Jackson pair (shift 0) and the Faddeev pair (shift ½)
  have κ = 0 and order-ħ⁰ terms (Vol − √3)/12 and Vol/12 + √3/24; a single shift fixing ħ⁰
  exists only at s ≈ 1.028 or −0.028 and was not chosen. The Nahm sum has Vol as a frequency.
- 12-06 audit: Kashaev ħ-readout, one-loop term (3/2)ħ/Vol = +7.3 % at q₀.

New here: the chart is allowed to vary, and the object is allowed to be any mixture of shifted
tetrahedron products. The question is structural (does the first correction vanish as an
identity?), not numerical.

## Definitions

t = log q, p = q⁻¹, ζ = e^{iπ/3}, V = Vol(4₁) = 2 Im Li₂(ζ) = 2Cl₂(π/3) = (3√3/2)·L,
L = L(χ₋₃, 2).

Object. For a shift s ∈ ℝ, Θ_s(t) = −2 Σ_{k≥0} arg(1 − ζ e^{−(k+s)t}) (the phase of the base-p
q-Pochhammer at the 4₁ shape; Θ_0 = Q_J/ħ_q of the 12-07 audit). For a finite signed measure
μ = Σ w_i δ_{s_i} with Σ w_i = 1, Θ_μ = Σ w_i Θ_{s_i}.

Chart. A real-analytic u(t) = t + O(t²). Write t = u + βu² + γu³ + O(u⁴) and
S_u = 6(γ − β²), the Schwarzian derivative of t(u) at u = 0.

Expansion. Θ(u) = V/u − κ log u + e₀ + e₁u + O(u²).
Readout. R_u = −dΘ/du = V/u² + κ/u − e₁ + O(u).
"One-loop correction to the readout" = κ/u (the term of order 1/u).
"First correction" = the first nonzero term after V/u².

## Hypotheses (symbolic)

H1 (chart invariance of κ). κ is the same in every chart u = t + O(t²). So no chart removes a
nonzero one-loop term; Kashaev's 3/2 cannot be charted away.

H2 (κ = 0 for the whole family). Every Θ_μ has κ = 0, so its readout's one-loop term vanishes
in every chart; the first correction is −e₁.

H3 (Schwarzian formula). e₁(u) = f₁ − (V/6)·S_u, with f₁ = (√3/2)·Σ w_i B₂(s_i) the t-chart
coefficient. Every Möbius chart in q (q − 1, 1 − q⁻¹ = ħ_q, 2(q − 1)/(q + 1), …) has S_u = ½;
every Möbius chart in t (t, t/(1 + βt)) has S_u = 0; sinh t, 2 sinh(t/2), tanh t,
2 tanh(t/2) have S_u = −1, −¼, 2, ½ (to be checked).

H4 (consequences, stated in advance).
 (a) In the relation's own chart ħ_q, e₁ = 0 iff Σ w_i B₂(s_i) = L/4 = 0.1953…; no positive
     μ supported on [0, 1] reaches it (there B₂ ≤ 1/6), and with rational s_i, w_i it needs
     L ∈ ℚ (open).
 (b) In the t chart, e₁ = 0 iff Σ w_i B₂(s_i) = 0: Simpson weights (⅙, ⅔, ⅙ on 0, ½, 1,
     equivalently ⅓ Jackson + ⅔ Faddeev) and the two-point Gauss–Legendre nodes ½ ± √3/6 hit.
 (c) A hit in the t chart changes the leading term to V/t², which at q₀ differs from V/ħ_q²
     by the K4b factor (ħ_q/t)² ≈ 0.90; it does not keep the relation.

## Numerical checks (mpmath, 60 dps; products summed directly, no nsum)

N1: for each (μ, chart) in the table below, (R_u − V/u²) at u = 10⁻², 10⁻³ agrees with the
predicted −e₁ to the next order (relative error ≤ 2u·|e₂/e₁| or ≤ 10⁻⁴ absolute when e₁ = 0).
N2: Simpson in the t chart: (R_t − V/t²)/t² tends to the predicted t² coefficient.
Family: μ ∈ {Jackson δ₀, Faddeev δ_½, Simpson, Gauss–Legendre-2}; charts ∈ {t, ħ_q, q − 1,
2 sinh(t/2), sinh t, 2 tanh(t/2), tanh t}.

Pass criterion for a "hit": e₁ = 0 as an exact symbolic identity (not numerically near 0).
Null result: no hit in the ħ_q chart. Reported either way.

## Comparison row only (not a criterion)

At q₀ = 1.10997858275138080759 (proton pin, as given), each hit's readout against V/ħ_q².


## Amendment after the run (2026-12-14 21:30Z)

The numeric checks N1/N2 and the comparison row were run once, as preregistered, and then removed from `probe.py` by owner card (verbatim option: *"Make the probe exact"*), because the exact-compute ratchet counts a working precision as non-exact. Their output is quoted in the audit. The exact symbolic part is unchanged.
