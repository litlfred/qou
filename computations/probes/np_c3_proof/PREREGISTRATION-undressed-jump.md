# Preregistration: the undressed K-jump reading of premise N (2026-12-14)

Owner card tap 19:50Z, *"Preregister and test it"*. Follows `2026-12-14-np-n-production-sector.md`: the production
identity is an isospin average, and N's remaining content is that the sector deviation sits at the electron scale
of C3, not at the hadronic scale `2m_μ[3]!/q³`. Reading U: *the muon anchor `Vol(4₁)/ℏ²` dresses only the symmetric
part of the nucleon functional; the K-jump is undressed (electron scale).* Committed and pushed before any number.
Nothing wired; CODATA is not used.

## Facts used (corpus)

On `V³`, `K^{⊗3}` is the scalar `q^{d−u}` on each sector, and the plain traces of the two nucleon sectors agree (`t`),
so `𝔪̂_uud = q⁻¹t/3`, `𝔪̂_udd = q t/3`; on `uuu`, `ddd` the word acts by 1. The production Markov trace is the
`(1,3,3,1)/[2]³`-weighted sum of the four per-state values (Q4 of the previous step). Hook split of `t`: the `(3)`
block contributes 1 and the `(2,1)` block `t − 1` (`NPHookProjection`).

## Checks (fixed list) and predictions

| id | check | prediction |
|---|---|---|
| U1 | **Parity.** Split the nucleon per-state values into bar-even and bar-odd parts (`q ↦ q⁻¹`). | `t` is bar-invariant; the pair mean `(𝔪̂_uud + 𝔪̂_udd)/2 = [2]t/6` is bar-even, and the K-jump `𝔪̂_udd − 𝔪̂_uud = h t/3` is exactly the bar-odd part. The production `tr_M(V³)` is bar-even. So U is well posed as "the bar-odd part is undressed". |
| U2 | **Block location.** Split the K-jump over the `(3)` and `(2,1)` blocks. | the jump sits in both blocks, in the ratio `1 : (t − 1)` (the K-weight multiplies the whole sector), so U cannot be read as "the `(3)` block is dressed, the hook block is not" or the other way round |
| U3 | **Consistency with the production identity.** Under U the dressed part of a nucleon is the pair mean `[2]t/6`, not `tr_M(V³) = (q³ + q⁻³ + [2]t)/[2]³`, which also averages over the `uuu`, `ddd` sectors. | the two agree at `q = 1` and differ at second order; at the proton pin the change of `m_p` is at least 1 MeV, so U is not compatible with the production identity and its `q₀` pin as they stand |

## Expected outcome

U1 and U2 hold; U3 shows a conflict. Then U does not derive N: making it consistent would change the production
identity (replacing the four-sector average by the nucleon-pair mean) and re-solve `q₀`. That is an owner decision
about a definition, not a derivation, and nothing is changed here.
