# Attack C preregistration: which cone? (2026-12-18)

Written BEFORE any evaluation at q₀. Status at writing: symbolic definitions fixed below; no
script has evaluated any candidate at q₀ = 1.1099785827513808076 or at any other numerical p.
(The size ħ_q ≈ 0.1 is known from the brief; that is all that is known numerically.)

## Conventions (from the corpus)
p = q⁻¹, ħ = ħ_q = 1 − p. Baseline cone sum C(p) = Σ_{γ∈ℕ²} p^{|γ|₁} = 1/(1−p)² (#14627, #14384).
RL = [[2,1],[1,1]] acting on column vectors (`ConnectorVol41Chain.coe_RL`).
Observation recorded before evaluation: the RL-invariant integer quadratic form is
Q(x,y) = x² − xy − y² (check: Q(2x+y, x+y) = Q(x,y)). The brief's x² + xy − y² is NOT RL-invariant
(it maps to 5x²+5xy+y²); it is the invariant form of LR = [[1,1],[1,2]] and equals −Q(y,x).
Candidate (ii) is therefore graded by Q (both forms are reported; they differ by the swap x↔y and a sign).

## Closed list of candidates (no additions after evaluation)
(i-a)  Full golden cone K = {(x,y) ∈ ℤ²: x > 0, Q(x,y) > 0} ∪ {0} (closed cone between the
       expanding and contracting eigenlines of RL, the sector containing (1,0)), graded by |γ|₁.
(i-b±) K modulo ⟨RL⟩, graded by |γ|₁, on the Hirzebruch–Zagier fundamental domain built from the
       Klein sail of K (vertices A_k = RLᵏ(1,0), A_{k−1}+A_{k+1} = 3A_k, minus continued fraction [[3̄]]).
       A₀ = (1,0) is the unique sail vertex of least |·|₁. Two half-open unimodular domains:
       (i-b+) {mA₀ + nA₁ : m ≥ 1, n ≥ 0}, A₁ = (2,1);  (i-b−) {mA₋₁ + nA₀ : m ≥ 1, n ≥ 0}, A₋₁ = (1,−1).
       Both reported; the difference measures the choice-dependence (|·|₁ is not RL-invariant).
(i-c)  K∖{0} modulo ⟨RL⟩ graded by the invariant form Q (Hecke/Shintani: the partial zeta of the
       totally positive cone of ℤ[φ] modulo totally positive units).
(ii)   ℕ² graded by Q (and by x²+xy−y²), Σ_{γ∈ℕ²} p^{Q(γ)}; its convergent repair is (i-c).
(iii)  Markov partition of RL (Adler–Weiss two-rectangle partition, transition matrix with
       multiplicities = RL): (iii-a) word count W(p) = 1ᵀ(I − p·RL)⁻¹1; (iii-b) Artin–Mazur zeta
       ζ_AM(p) = exp Σ_n |Fix(RLⁿ)| pⁿ/n.

For each: exact generating function in p, expansion around p = 1 (ħ → 0), and the correction
relative to C = 1/ħ², i.e. δ = G(p)/C(p) − 1 = ħ²G − 1 (Vol cancels: Vol multiplies both).
Where the leading order is not 1/ħ², δ is O(1) and that is recorded as a fail of the leading term;
the correction relative to the candidate's own leading term is also reported (secondary).

## Pass criterion (comparison only)
δ(q₀) ∈ [−2.323e-7, −1.901e-7] (i.e. −2.112e-7 ± 10 %). An O(ħ) or O(ħ²) correction (≳1e-2 relative)
is a NEGATIVE unless it cancels for a structural reason stated before evaluation (none is claimed).
No parameter is fitted; no candidate is chosen by the size of its miss; a pass by a candidate
whose leading term is not 1/ħ² does not count.
