# Preregistration: is −∂_ħ log J_k(4₁) a Casimir expectation over the coloured channels? (2026-12-07)

Owner, 2026-12-07 08:12Z: "do testable version: check whether −∂_ħ log J_N(4₁) equals the Casimir-weighted expectation over the coloured channels". Written before the probe was run; nothing was computed for 4₁ before this file.

**Objects.** `β = σ₀σ₁⁻¹σ₀σ₁⁻¹ ∈ B₃` (closure 4₁, writhe 0). `J_k(q) = Σ_J [J+1] t_J(q)`, the colour-k Hecke cable trace with channels `J` and channel traces `t_J` from the production engine (`mtower_fusion_engine.channel_traces_hecke`, the same normalisation as `J_hecke`). Casimir of channel `J`: `C_J = J(J+2)/4`. Channel expectation `⟨C⟩_k = Σ_J C_J [J+1] t_J / J_k` (a signed weighting if some `t_J < 0`).

**Claim tested.** There is one constant `κ` with `−∂_ħ log J_k(e^ħ) = κ ⟨C⟩_k` for all `k` and `q`. (The reason to expect it: in a ribbon category `∂_ħ` of a twist `θ_J = q^{c_J}` inserts the Casimir; the reason to doubt it: the R-matrix entries and the 6j changes of basis also depend on `q`.)

**Test.** `k = 1, …, 5`, `q ∈ {1.05, 1.11, 1.3}`, derivative by `mpmath.diff` at 90 dps through the engine. Report the ratio `ρ(k, q) = −∂_ħ log J_k / ⟨C⟩_k` and its relative spread over the 15 points. Also report the same with `ħ_q = 1 − q⁻¹` as the variable.

**Pass:** relative spread of `ρ` ≤ 1e−20 in either variable (then `κ` is reported and a Lean statement is attempted). **Prediction:** fail (writhe 0, so no twist carries the q-dependence; the derivative should see the 6j data). If it fails, report how far, and whether `ρ` tends to a limit as `q → 1` or as `k` grows.
