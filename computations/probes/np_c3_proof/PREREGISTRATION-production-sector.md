# Preregistration: can the production identity, resolved by sector, carry the n–p split? (2026-12-14)

Owner 19:48Z, *"continue"*. What is left of premise N after the braid pull-back (PR #14352): why the label-blind
production mass and the per-state sector functional add together. Committed and pushed before any number.
Nothing wired. CODATA appears only as a comparison column; no step uses it.

## Literature and corpus first

* Production identity (`computations/canonical_mass.py`, owner 2026-06-24): `m_p/m_e = 2((Vol(4₁)/ℏ_q²)·F_Bor − 6)`,
  `F_Bor = |tr_M(β_Bor)|·[3]_q!/q³`, `β_Bor = V³`; at the proton pin `|tr_M| = 0.99856216383678726595`
  (`m-p-substrate-identity-50dps.witness.json`). The `−12` is a selected integer (owner 2026-11-18).
* `def:sector-labelled-mass`: the four shares `Tr_s(K^{⊗3}β)/[2]³` sum to the mass; the per-state `𝔪̂_s` divides by
  `dim W_s` instead. On `V³` the per-state value of either nucleon sector is 1 at `q = 1`, like `tr_M`.

## Steps (fixed list) and predictions

| id | step | prediction |
|---|---|---|
| Q1 | identification: `Tr(K^{⊗3}V³)/[2]³` at `q₀` against the witness `|tr_M|` | equal to all printed digits (the share normalisation is the Markov trace) |
| Q2 | sector-resolved production identity, per state: `m_s/m_e = 2((Vol/ℏ²)·|𝔪̂_s|·[3]!/q³ − 6)` for `s = uud, udd`; the split `Δ_Q2 = m_udd − m_uud` | the split is of order `10²` MeV (about `2·(Vol/ℏ²)·([3]!/q³)·ε·m_e`), two orders above the C3 cell; so the production identity at its own (hadronic) scale cannot be the carrier of the isospin dependence |
| Q3 | scale ratio: hadronic sector scale `2(Vol/ℏ²)[3]!/q³` over the C3 unit `[2]²/m_rw·T` (both per unit `ε`, in units of `m_e`) | a large ratio (`≳ 10²`), exact symbolic form recorded |
| Q4 | the label-blind production value as an average: is `tr_M(V³)` the `(1,3,3,1)/[2]³`-weighted sum of the four per-state sector values? | holds exactly (by the share definition) — so the production mass is the dimension-weighted mean over all four sectors, `uuu` and `ddd` included, not over the nucleon pair |

## What the outcome would mean

If Q2 and Q3 hold, N's remaining content is sharpened to a statement about scale: the isospin-dependent part of a
nucleon's mass enters at the electron scale of C3, not at the hadronic scale of the production identity. That is a
reading about where the sector deviation sits, for the owner. It is not derived here. Expected: Q1–Q4 hold.
