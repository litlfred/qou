# Heat-equation gap sweep: preregistration (2026-12-03, written before any compute)

Basis: PR #11039 (merged): the corpus q-heat equation is dissipative, ∂ₜu = −Δ_q u, so on a mode with
x = ħ_q²λ the brane tower is the resolvent form x/(1+x) (alternating signs), bounded by 1.
No fitted numbers. Proton pin q₀ (qou_substrate). Exact / mpmath only.

## H1. E₀ tower factor (bean qou-y3bm) under the dissipative sign
The ruled E₀ tower factor is the all-plus Σ_{k≥0} ħ^{2k} = 1/(1−ħ²) (+0.9915 %). With λ₁ = 1 and the
dissipative sign there are two readings, both preregistered (choice of the sign of the n = 1 term is NOT
fixed by #11039):
- A: 1 + x/(1+x) = (1+2x)/(1+x), with x = ħ². Prediction: +0.972 % ± 0.002 %, i.e. within 0.02 % of the ruled factor.
- B: Σ_{k≥0}(−x)^k = 1/(1+x). Prediction: −0.972 % (opposite sign to the ruled factor).
Decision rule: neither reading is selected by its Q_β residual. The sweep only reports that the all-plus
series conflicts with the merged sign, and that a choice A/B is needed.

## H2. Spectral-determinant (zeta / heat-trace Mellin) binding assembly
B_N = ±log det(L_N + g·I) for the complete graph K_N with uniform bond weight w, ground weight g, r = w/g > 0.
Prediction: connected b3 has the OPPOSITE sign to b2 for every r > 0 (so this assembly, like Mayer and the
pairwise log, cannot give b2, b3 > 0 together). Also report b4 sign. Exact sympy.

## H3. Dissipative factors cannot supply a Q_β factor above 1
x/(1+x) and 1/(1+x) lie in [0,1] for x ≥ 0, so no dissipative-heat resummation reaches F_required > 1
(1.759 on z_D order-zero, 1.200 on the scored cell). Pure inequality; no compute.

## H4. Ideal-gas boundary correction
Kac/Weyl heat-trace expansion supplies a V-dependent boundary term of the form ∝ λ_T·|∂U|/V, which is a
different form from the conjectured ħ_q²⟨S^ex⟩/[2]_q. Prediction: partial (mechanism yes, stated form no).
