# Preregistration: is the q⁻² of the β cell derivable? (pass 9B)

Written 2026-12-07, before any computation for this pass. Context:
`docs/audits/2026-12-07-neutron-static-reading.md`, passes 1–8. The needed factor relative to the
per-state cell is q⁻²·(1 + κP), κ ≈ 1.50298. The strand part ([2]/2)³ has a reading (passes 5–8).
The q⁻² has none. F_req = 0.824946708 is a comparison target only; it never enters Lean.

Notation: H₃(q) with T² = hT + 1, h = q − q⁻¹, P = [2] − 2, ħ = 1 − q⁻¹, bar: q ↦ q⁻¹, T ↦ T⁻¹.
V = σ₀σ₁⁻¹ = T₀T₁⁻¹ (the photon vertex word). "Handed" means bar ratio F(q)/F(q⁻¹) ≠ ±1.
q⁻² has bar ratio q⁻⁴.

## Structural prediction, fixed now

S0. V is conjugate in B₃ to V̄ = σ₀⁻¹σ₁ (conjugate by σ₀ to σ₁σ₀⁻¹ = V⁻¹, and V⁻¹ = ΔVΔ⁻¹).
    Prediction: **every class function of V is bar-invariant**: χ_λ(V) for λ = trivial, sign,
    2-dim; det on each irreducible; qtr(V); the eigenvalue set on V^{⊗3} blocks. Hence **no
    spectral datum of V alone can produce q⁻²**. A q⁻² can only enter through a handed object
    that is not a class function of V (a single crossing, a one-sided vertex, a Dirac
    coefficient, a framing), and each such object carries a chirality bit that bar flips.

## Candidate mechanisms, fixed now (M1–M7) and one control (C)

For each: the exact value, whether it equals q⁻² symbolically, and which choices remain from
the list (c1) handedness, q^{−k} vs q^{+k}; (c2) which component / eigenvalue / line;
(c3) the power (count of applications); (c4) overall sign.

M1. Hecke eigenvalue ratio λ₋/λ₊ = (−q⁻¹)/q, and its square. Predict: −q⁻² and q⁻⁴; not q⁻²
    as a positive factor without (c4); orientation λ₋/λ₊ vs λ₊/λ₋ is (c1).
M2. One-sided vertex W_L = q⁻¹J applied at both vertices of the pair (J² = 1). Predict: exactly
    q⁻², with (c1) open (W_R gives q²) and (c3) fixed only by "two vertices" (pass 4 virtual pair).
M3. Normalisation of Hecke eigenprojectors P± = (T + q⁻¹)/[2], (q − T)/[2]; and of the
    eigenprojectors of V on the 2-dim rep. Predict: normalisers [2] and λ₊ − λ₋ (with
    (λ₊ − λ₋)² = (1+h²)² − 4); both bar-invariant; no q⁻².
M4. Spin-1/2 block data of V: det, trace, det/trace, trace/[2], trace/qdim. Predict:
    bar-invariant (S0); no q⁻².
M5. Framing correction of V's closure: a^{w(V)} with a = q⁻², w(V) = 0. Predict: 1.
M6. Dirac weight: X² weight of 𝒟² = (q⁻¹)². Predict: exactly q⁻², with (c2) open (X² vs the full
    𝒟² whose weights sum to 1, or Y² = ħ²) and (c1) open (𝒟̄ has q). Also test whether V's split
    V = raise − h·lower can be matched to 𝒟's split (q⁻¹, ħ) by one scalar c:
    c·(1, −h) = (q⁻¹, ħ). Predict: no.
M7. Eigenvalues of V on V^{⊗3} = V₃/₂ ⊕ 2V₁/₂ (2-dim H₃ rep for the spin-1/2 multiplicity
    space, trivial for spin-3/2). Products/ratios of eigenvalues across blocks. Predict:
    unimodular e^{±iθ} and 1; bar-invariant; no q⁻².

C (control, excluded by the photon ruling). The old σ₀σ₁ form on the sign character gives
    (−q⁻¹)² = q⁻². Recorded only to show where a q⁻² "would" come from with the wrong photon.
    Not a candidate.

Pass rule: a mechanism **derives** q⁻² only if it equals q⁻² symbolically and no choice in
(c1)–(c4) remains open. It **narrows** if it equals q⁻² with exactly one named binary choice.
Otherwise it **fails**.

## Decoy family, fixed now

D = { q^a · [2]^b · ħ^c · (1+ħ)^d : a ∈ {−4..4}, b ∈ {−2..2}, c ∈ {−1,0,1}, d ∈ {−2..2} },
each multiplied by ([2]/2)³, deduplicated by exact (sympy) equality. N ≈ 675 before dedup.
Score |F/F_req − 1| at q₀ (mpmath, 50 dps). Threshold 0.01 %.
Predictions: q⁻²([2]/2)³ itself is a hit (+0.0056 %, known). Number of other hits within
0.01 %: 0 to 3. Chance estimate: (hits within ±10 %) × 10⁻³. If the other-hit count
exceeds 3, the q⁻² hit is not distinctive in this family.

## Verdict rule

- Derived: some mechanism passes with no open choice.
- Narrowed: every q⁻²-producing mechanism reduces to the same single binary choice (chirality
  bit), and S0 holds.
- Still a choice: otherwise.

Predicted verdict: **narrowed, not derived.** S0 holds; M2 and M6 give q⁻² exactly, with one
chirality bit open each, and they are the same monomial (identity, not independent support).
