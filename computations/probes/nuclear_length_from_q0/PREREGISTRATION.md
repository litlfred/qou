# Preregistration: test of the Planck-step reading of the nuclear length (2026-12-07)

Owner card tap 2026-12-07 17:10:51Z ("Do all of these"). Written and committed **before** the test code below runs. (The scripts were later moved from mpmath to exact rationals for the strangler gate; the outputs did not change.)
Not blind: the reading `d·m_p·ħ_q = ħc` (equivalently `2m_π = 3ħ_q m_p`) was found after looking at m_N/m_π,
and the first grid (480 readings, `probe.py`) was also seen. Measured values are comparison only; no proof uses them.

Reading under test (Lean class `PlanckStepNuclearLength`, no instance): the FCC spacing d = (3/2)λ̄_π is one
discrete Planck step t_P(q₀) = 1/ħ_q of proton Compton lengths.

## Tests and predictions

**D1. Corpus and literature (derivation).** Search the corpus (blocks, Lean, audits) for any statement that a
lattice spacing or bound-state size equals a Reeb / Planck step times a Compton length, or that m_π is ħ_q times
a baryon mass. Prediction: none found. If found, the reading is a corpus consequence and is reported as such.

**T1. Exactness.** Pass if |(3/2)ħ_q·m_p − m_π±| ≤ 3σ(m_π±) (PDG σ = 0.00018 MeV). Prediction: **fails**
(the miss seen is 0.122 MeV). A fail means the reading is at most a leading-order relation, never an identity.

**T2. Look-elsewhere on an expanded grid (not yet run).** Target r = m_p/m_π± (the proton pin's own mass).
Readings: c·X(q₀) with c = a/b, 1 ≤ a, b ≤ 6, gcd 1; X in {q^j ħ_q^k [n]_q^l : j ∈ {−2..2}, k ∈ {−2..2},
n ∈ {2,3,4}, l ∈ {−1,0,1}}, excluding X = 1. Count readings with |c·X/r − 1| ≤ 8.74·10⁻⁴ (the reading's own miss).
Prediction: **at least 3 other readings** (distinct values) besides c = 2/3, X = 1/ħ_q, so the match is not
exceptional at this grid size. If 0 to 2 other hits, the reading is rarer than predicted and the hazard is
smaller than I expect; either way it stays a conjecture.

**T3. Impact on scored rows (analytic).** Replacing λ̄_π by (2/3)λ̄_p/ħ_q lengthens every nuclear length by
0.087 %: a 1/R term falls by 0.087 %, a 1/R² term by 0.17 %. Prediction: no binding, Q_β or mirror headline
moves by more than 0.1 percentage point, so the scored rows cannot test the reading.

Nothing is wired whatever the outcome.
