# Retired strange ratio `m_s/m̂ = 27.1965` in the Dec 25 bridges: relabel and current-ρ rows

Date: 2026-12-25. Named choice N40, beans `qou-mk34`, `qou-mkem`. Docs and docstrings only: no production value, scored row, paper statement or Lean statement changes.

## Finding

Five audits and one Lean module merged on 2026-12-25 take `m_s/m̂ = 27.1965` from the strong-CP / η′ bridge (`#18962`) and call it the "zero-fit QOU Stage-3F" quark-mass ratio:

- `2026-12-25-gmor-condensate-gmo-octet-and-banks-casher-bridge.md`
- `2026-12-25-qcd-axion-mass-theta-potential-and-ksvz-dfsz-bridge.md`
- `2026-12-25-witten-veneziano-u1a-and-topological-susceptibility-bridge.md`
- `2026-12-25-strangler-f23-part5-bk-and-topological-closure.md`
- `2026-12-25-strangler-f23-proton-gluon-and-sigma-s.md`
- `QOU.StandardModel.N40KaonPionGMORAndProtonTwelveBridge` (Pillar 3 docstrings)

That value is the chiral premise P7, `ρ = 3[3]²`. Three facts:

1. **It is retired.** The owner retired `ρ = 3[3]²` on 2026-12-18 in favour of `ρ = 2[3]_q[4]_q − 1` (see `2026-12-23-pion-kaon-mass-laws.md` §3 and `prop:strange-ratio-from-kaon-pion-core`). The paper's chiral ledger now uses the latter.
2. **It was not zero-fit.** P7's companion `ε_EM = [2]_q` was the closest of four arms (quark-mass thread, 2026-12-18), and the current ratio rests on the Selected core N40.
3. **It mixes conventions.** `27.1965 = 3(q₀ + 1 + q₀⁻¹)²`, which is `3[3]²` in the half-step convention `[n]_{q^{1/2}}`. With the balanced `[3]_{q₀} = q₀² + 1 + q₀⁻²` used by N40, `3[3]²` is `27.7924`. In the half-step convention N40's core would be `12.1257`, not `12.5087`. Any comparison of the two ratios must fix one convention first.

The current value is `ρ = 2[3]_{q₀}[4]_{q₀} − 1 = 24.0173` (balanced convention, proton pin `q₀ = 1.1099785827513808076`). It is a leading-order meson-scheme ratio; next-order chiral corrections move `m_s/m̂` by about 10 % \cite{leutwyler2009-light, kaplan-manohar1986}.

## What changed

Each audit gets a relabel note under its title. Inline labels now say "retired P7 (Stage-3F)". Rows with the current ρ are added next to the original rows, and the original numbers are kept. The Lean module's docstrings call `rho_QOU > 27` a retired-P7 hypothesis instead of a zero-fit derivation. Its theorems are unchanged (they take `rho_QOU` as a hypothesis) and still compile (lean-direct, exit 0).

## How the current-ρ rows were computed

`computations/probes/retired_rho_relabel_2026_12_25/current_rho_rows.py` (mpmath, 85 digits) reads the committed witnesses of the probes. It modifies none of them, and every input except `ρ` keeps its witnessed 85-digit value. `ρ = 2[3]_{q₀}[4]_{q₀} − 1` is computed from the witnessed `q₀`. The script uses these formulas:

- `χ₃ = χ₂ · I₂ / (I₂ + 2/ρ)` with `I₂ = (1 + z)²/z`. This is an exact identity of the Leutwyler–Smilga formula that the probes use.
- `m_a f_a ∝ χ₃^{1/2}`, and the photon-coupling slopes are `∝ χ₃^{-1/2}`.
- The screening ratio `χ_YM/χ₃` is `∝ I₂ + 2/ρ`.
- In σ_s, each kaon channel is `∝ f_s(K) = ρ/(1 + ρ)` and the η₈ channel is `∝ f_s(η₈) = 4ρ/(2 + 4ρ)`. This is linear in each channel, as in the probe.

Before computing each new value, the script reproduces the old value from the witness with the same formula, to 10⁻³⁰ relative accuracy. All 19 checks pass (`reproduces_old: true` in `current_rho_rows.json`). Quantities that do not depend on ρ, namely χ₂, `ΔV(π)` and B_K, are left unchanged.

Every arm, including those not shown in the audits, is listed in `current_rho_rows.json`. Shifts:

| Quantity | old (P7) | current ρ |
| --- | --- | --- |
| `χ₃^{1/4}`, `f_π^ħ + m_{π⁰}`, z = 1/2 | 76.600 | 76.559 MeV |
| `χ₃^{1/4}`, doublet z = 0.4779 | 77.596 | 77.555 MeV |
| `m_a f_a`, bracket midpoint | 5.7055 | 5.6994 |
| σ_s, R_Bor, LO f_π, degenerate | 36.783 | 36.616 MeV |

`z = 1/2` (the Stage-3F `m_u/m_d`) came with the same premise. Its status is not changed here and should be checked by the quark-mass thread.

## Effect

Every shift is below 0.5 %, so no pull or verdict in these audits changes sign. What does change is the label: these rows depend on N40 (Selected) or on the retired P7. They are not a zero-fit chain.
