# n–p cell: upper bound over all positive trace readings (2026-12-23)

Written before the evaluation script. Follow-up to bean qou-np2o. No candidate is selected and nothing is wired.

Structure tested: `(m_n − m_p)/m_e = c · Σ_n x^n ψ_n(V³)`, with `c = q²(q + q⁻¹)`, `x = (1 − q⁻¹)²`, and each `ψ_n` a
normalised trace that is a non-negative mixture of the three block characters of `H₃(q)`.

Claim to be proved in Lean, without a value of q: `ψ(V³) = 1 − h⁴(1 − ψ(V)) ≤ 1`, so the cell is at most `c/(1 − x)`.

Evaluation: `c/(1 − x) · m_e` at the proton pin q₀, against CODATA 2022 `m_n − m_p`.
Hand estimate made before writing this file: about 1.2786 MeV, or −1.14 %.
Prediction: the bound lies below the measured value by more than 1 %. If it lies above, the structure is not excluded.
Decision rule: one evaluation, reported either way.
