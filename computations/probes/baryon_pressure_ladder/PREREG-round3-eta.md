# Preregistration, round 3: η (baryon-to-photon ratio) as a q-ILP count

- Date: 2026-12-15, before `eta_count_probe.py` first runs. Owner card tap: "Baryon-to-photon ratio η".
- Rules: no fitting; η's measured value (≈6.1e-10) appears only in the comparison section and the look-elsewhere test.

## Disclosure before computing

While planning I noticed two coincidences: 3^(−N_B(q₀)) = 3^(−20) ≈ 2.9e-10 and h⁽¹²⁾ = (h²)⁶ ≈ 6.9e-9 ≈ the corpus suppression f = η/δ_CP. Neither has a derivation. They are recorded here so they cannot later be presented as findings; S3 measures how easily such hits occur.

## Setup

- (2,1) block of H₃(q), rational form: T₀ = [[q,1],[0,−q⁻¹]], T₁ = [[−q⁻¹,0],[1,q]] (quadratic relation and braid relation checked symbolically; trace is basis-free, so this matches the Hoefsmit block). V = T₀T₁⁻¹.
- q-ILP feasibility (reading 3, convention D, y_(1³) = 0): the (3)-block trace is a positive power of q, so a word is feasible iff its (2,1) trace is ≥ 0.
- Photon letters: the non-identity monomials of the ruled photon representative 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹, i.e. A = {σ₀, σ₁, V}. Words of length ℓ in A are the length-ℓ terms of γ^ℓ, counted with equal weight (φ's set equal; that is a choice, recorded as such).
- Baryon-carrying word (reading): a pure braid (trivial permutation) that is feasible and is not the identity class.

## Steps

S1. For ℓ = 1…10 and q ∈ {q₀ (proton pin), q_N, φ, 1.05, 1.3}: count words of length ℓ in A (3^ℓ), the pure ones, and the feasible pure ones. Report the fraction F(ℓ, q) = feasible-pure / 3^ℓ and its decay rate −(1/ℓ) ln F. Signs evaluated exactly with rational brackets of q; any sign that differs across the bracket is reported as undecided.
S2. Same with letter weights from V alone (words V^k): fraction of k ≤ K with V^k confined and 3 | k (closed form from round 1: N_B / K).
S3. Look-elsewhere: for a set of 12 natural model constants a (h², P, ħ_q, δ_CP, 1/3, 1/2, 1/φ, 1/φ², 1/q₀, 1/e, 1/[3]_q, 1/(1+h²)) and integers 1 ≤ n ≤ 80, count how many a^n fall within a factor 2 of the comparison value 6.1e-10.

## Predictions

- F(ℓ, q) is O(10⁻²–10⁻¹) and decays at most geometrically in ℓ; no fixed-ℓ count gives ~10⁻⁹. A small number appears only by choosing ℓ, which is a free parameter, so no derived η results.
- S3 finds several hits, so a single a^n match is not evidence.
