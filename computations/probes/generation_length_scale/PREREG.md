# PREREG: a separate length scale per lepton generation (2026-12-15, written before any run)

Owner, verbatim: "try... separate length scale. or q factor in length scale?"; "keep pushing".

Setting as in the earlier PREREGs: generation g (μ: 2, τ: 3), connector volume Vol_g from the census
(m004 = 2.029883, m023 = 2.989120; periods, not measurements), ħ_x = 1 − x⁻¹, q0 = production
(proton pin). Only test that is not circular under CAL-2: m_τ/m_μ (measured 16.82, input table).
Every candidate below has its per-generation scale fixed by a structural count, chosen now; none has
a free parameter.

## S1: one Jackson direction per generation (separate length scale = one more power of ħ)
m_g/m_e = Vol_g / ħ_q^g. Reading: generation g has a g-dimensional cone (one Jackson integration,
one factor 1/ħ = 1 + c_q, per direction). Ratio τ/μ = (Vol_τ/Vol_μ)/ħ_q.

## S2: one Jackson direction per layer pair
m_g/m_e = Vol_g / ħ_q^(2g−2): one 1/ħ per tetrahedron of the connector's layering (2g − 2 of them).

## S3: q factor in the length scale, through the twist
The generation step is the twist σ0², eigenvalue q². Generation g sits at step parameter
q_g = q^(2g−3) (the connector's R-letter count k = 2g − 3): m_g/m_e = Vol_g / ħ_{q_g}².

## S4: q factor in the length scale, through the CAL-2 length
Each generation carries the CAL-2 length ratio once per generation step:
m_g/m_e = (Vol_g/ħ_q²)·ℓ(q)^(g−2), with ℓ(q) = L-β/λ_C = 2q³(q²+1)/((q+1)(q⁴+1)) (owner ruling
2026-12-14), and also with ℓ(q)^-(g−2) (both orientations reported).

## Diagnostic (not a candidate)
The step q_τ that the volume rule would need for the τ: Vol_τ/ħ_{q_τ}² = measured m_τ/m_e. Reported
only to show the size of the gap; it is a fit and is never a result.

## Pass criterion
|ratio/16.82 − 1| < 1 % at q0, with a scan over 1 < q ≤ 2 reported. A pass is at most Selected.
Exact sympy; evalf only in the printout.
