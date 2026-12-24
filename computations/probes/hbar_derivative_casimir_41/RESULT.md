# Result (run after PREREGISTRATION.md was committed)

**Fail, as predicted.** `ρ(k, q) = −∂_ħ log J_k(4₁) / ⟨C⟩_k` ranges from −0.18 to −3.86 (`ħ = log q`) and from −0.19 to −5.02 (`ħ_q`); relative spread 3.20 and 3.38, against the pass threshold 1e−20 (`probe.out.txt`). `ρ` is not constant in `k` or in `q`: it grows in magnitude with both, and its sign is opposite to the naive twist reading. Several channel weights `[J+1] t_J` are negative, so `⟨C⟩_k` is a signed average, not an expectation.

Reading: on the writhe-zero word of 4₁ the `q`-dependence of `J_k` is not carried by twists, so `∂_ħ` does not reduce to a Casimir insertion. The thermodynamic reading `mass = −∂_ħ log Z` stays an assumption (`HbarDerivativeCarrier`); it is not the channel Casimir expectation.
