# PREREG: one partition function per lepton generation (2026-12-15, written before any run)

Owner, verbatim: "each generation has derivable paritition function for scales?"; then "all" (all
three options of the card: cone sum of each connector, tetrahedron state sum, Hecke level 2g).

Generation g has word ℓ_g = σ0^(2g) σ1^-1 (μ: g = 2, τ: g = 3), connector monodromy M_k = R^k L with
k = 2g − 3 (prop:lepton-connector-monodromy). p = q^-1, ħ = 1 − p. q0 = production (proton pin), as
in the trace-weight PREREG; a robustness scan over 1 < q ≤ 2 is also reported. The only test that is
not circular under CAL-2 is the ratio m_τ/m_μ (measured 16.82, input table only).

## A. Cone sum of each connector
A1 (full cone). M_k has non-negative entries, so it maps ℕ² into itself for every k; the cone sum
over ℕ² is C(p) = 1/ħ² for every generation. Prediction before running: A1 gives the same scale for
all generations (ratio = Vol ratio only). Reported as a structural fact.
A2 (fundamental domain of the monodromy on the cone). Z_k(p) = Σ_{γ ∈ ℕ² \ M_k ℕ²} p^{|γ|₁}
= C(p) − 1/((1 − p^{k+2})(1 − p^{k+1})) (M_k ℕ² is spanned by the columns (k+1, 1), (k, 1)).
Rule A2: m_g/m_e = Vol(connector_g) · Z_k(p). Ratio test τ/μ = Vol_τ Z_3 / (Vol_μ Z_1).

## B. Tetrahedron state sum (leading order)
The quantum-dilogarithm state sum on the 2g − 2 layered tetrahedra has leading asymptotics
exp(Vol_g / ħ-type step) (Kashaev; Andersen–Kashaev). Rule B at leading order is the volume rule
m_g/m_e = Vol_g/ħ² with the exact census volumes (m004, m023). The one-loop term is not computed
here (out of scope; stated, not assumed). Ratio τ/μ = Vol(m023)/Vol(m004).

## C. Hecke level 2g partition weights
Z^C_n(q) = Σ_{λ ⊢ n} dim_q(λ)² / [n]_q!, dim_q(λ) = [n]_q! / Π_{boxes} [hook]_q (Plancherel; equals 1 at
q = 1). Two readings, both reported: C-all (every λ ⊢ n), C-2row (λ with at most two rows, the
convention-D mass channel). Rule C: m_g/m_e = (Vol(4₁)/ħ²) · Z^C_{2g}/Z^C_4. Ratio τ/μ = Z^C_6/Z^C_4.

## Pass criterion (fixed now)
A rule passes if its ratio m_τ/m_μ at q0 is within 1 % of 16.82 with no per-generation choice. A pass
is at most Selected. Exact arithmetic (sympy rationals / exact polynomials), evalf only at the end.
