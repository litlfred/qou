# E₀ energy scale: preregistration (2026-12-04)

Issue #11264. Beans `qou-b7w0`, `qou-y3bm`. Written and committed before any test below was run.

Background: PR #11213 proved that E₀ = m_e/(q(q−1)) is the CAL-1 unit of a linear chart only if the
electron weight is e_E = q(q−1), and that no existing pipeline has that weight. This file tests the
two readings that remain: the "q-Planck" reading in `rem:energy-scale-planck`, and a resolvent reading.

## T1. Is the q-Planck reading dimensionally consistent?

Give each named constant the dimension its name claims: c_q a speed [L T⁻¹], ℏ_q an action
[M L² T⁻¹], G_q Newton's constant [M⁻¹ L³ T⁻²], t_P a time [T], m_e a mass [M].

- T1a. Is E₀ = m_e c_q² ℏ_q an energy [M L² T⁻²]? Prediction: no.
- T1b. Is t_P = 1/ℏ_q dimensionally consistent? Prediction: no.
- T1c. The corpus has two Planck times: t_P = q/(q−1) (information theory, `discrete-planck-step`,
  used for E₀) and t_P² = q(q−1)² (from the Planck triple of (ℏ_q, c_q, G_q),
  `gravitational-coupling-routes`). Do they agree at q₀? Prediction: no.
- T1d. Which monomials m_e c^a ℏ^b G^c are energies? Prediction: only a = 2, b = c = 0, that is
  m_e c_q² = m_e/(q−1)².

Pass/fail: if T1a–T1c all come out "no", the Planck reading does not derive E₀ (scope b, relative
to the stated dimension assignment). If any is "yes", report it as a positive lead.

## T2. Resolvent reading

E₀/m_e = 1/(q(q−1)) = Σ_{k≥2} q^{−k}. Among the geometric series Σ_{k≥k₀} λ^k with λ an eigenvalue
of σ (q, −q⁻¹) or of σ⁻¹ (q⁻¹, −q) and k₀ ∈ {0, 1, 2}, which converge at q₀ and equal 1/(q(q−1))
as rational functions? Prediction: exactly one, λ = q⁻¹ with k₀ = 2 (k ≥ 2 is the range of powers
σ^k that the Hecke relation rewrites).

Label whatever the outcome: Reading. Even a unique match does not say why m_e is the weight per
rewritten word.

## T3. Natural electron weights that vanish to first order at q = 1

Candidates: ℏ_q = (q−1)/q, h = q − q⁻¹, u = q + q⁻¹ − 2 (order 2), s² = (q^{1/2} − q^{−1/2})²
(order 2), q(q−1) itself. For each, Λ = m_e/w at the proton q₀, compared with E₀ and with the
historical cross-check 4.155 MeV. Prediction: none other than q(q−1) itself is within 1 % of E₀.

## What a positive result would need

A principle inside the axioms that forces e_E = q(q−1). A numerical match to E₀ alone does not
count.

## Hard rules

No measured value enters a proof; the 4.155 MeV figure is a comparison only. Labels Derived /
Conditional / Reading are stated per result.
