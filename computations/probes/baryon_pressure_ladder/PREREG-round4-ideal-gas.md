# Preregistration, round 4: η from the quantum ideal gas law (PV = NT)

- Date: 2026-12-15, before `eta_ideal_gas_probe.py` first runs. Owner: "do we get from PV=R=NT?".
- Rules: no fitting. The measured η ≈ 6.1e-10 appears only in the comparison line.

## Corpus inputs (all existing)

- `prop:quantum-ideal-gas-law`: P_q V_q = N T_q for non-interacting knots, T_q = ħ_q = (q − 1)/q, β_q = q/(q − 1) (`def:quantum-temperature`). So for two species at one T_q, N_B/N_γ = P_B/P_γ.
- Single-particle weight (`quantum-ideal-gas-law-proof`, `hydrogen-partition-function`): e^{−β_q 𝔖_q(K)}, with 𝔖_q(K) = tr_M(ρ(β)) and the excess action 𝔖^ex = tr_M − 1 measured from the vacuum.
- tr_M: the production Markov trace, computed as the normalised weighted trace on V^{⊗3} with site weight diag(1, q²) (`exclusion-forces-convention-d`); check tr_M(σ) = q³/(q² + 1).
- Photon: the ruled representative 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁V, so 𝔖^ex(γ) = (φ₀ + φ₁)·tr_M(σ) + φ₀₁·tr_M(V), linear in the photon parameters.

## The one choice, stated

The photon is a continuous family, so counting photons needs a measure on (φ₀, φ₁, φ₀₁). Choice A: Lebesgue measure on φ ≥ 0 (the ideal-gas choice: a flat measure on each "momentum" coordinate). Then the photon count is ∫ e^{−β 𝔖^ex} dφ = 1/(β tr σ)² · 1/(β tr V), finite iff tr V > 0. The baryon V³ is a single species with weight e^{−β 𝔖^ex(V³)}. This choice is a reading, and the result depends on it.

## Candidates (exactly two; no others will be reported as candidates)

E1 (equilibrium): η_eq(q) = e^{−β 𝔖^ex(V³)} · (β tr σ)² (β tr V).
E2 (frozen asymmetry at baryon emergence): η_fr = δ_CP(q_N) · η_eq(q_N), with δ_CP = (q² − 1)/(q² + 1) (`cp-violation-evidence`), at q_N where V³ first passes the q-ILP test.

Evaluate E1 at q_N, q_D, q₀ and E2 at q_N, exact in Q(q) then mpmath. Also report the q at which E1 equals 6.1e-10, clearly as a comparison solve, not a prediction.

## Predictions

- Standard physics says equilibrium baryons are exponentially suppressed (the annihilation problem). Expect E1 to be either O(1) (if β 𝔖^ex(V³) is O(1), because β_q ≤ 3 near q_N) or exponentially small only at q near 1. Expect neither E1 nor E2 at q_N to be ~1e-9, and so expect a negative.
- If E1 or E2 lands within a factor 10 of η, the look-elsewhere count from round 3 (10 hits per 960 tries within a factor 2) means it is still a reading unless the construction had no choices; this one has choice A.
