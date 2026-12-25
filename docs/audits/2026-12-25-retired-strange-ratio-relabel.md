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

Only the three-flavour topological susceptibility depends on `ρ`. As in the probes (`qcd_axion_mass_theta_potential_and_ksvz_dfsz_probe.py` line 374), that dependence is `χ₃ = f² m_π² / ((1 + z)²/z + 2/ρ)`. At fixed `z` and fixed `f, m_π`, changing `ρ` from 27.1965 to 24.0173 multiplies `χ₃` by

- `0.997876` at `z = 1/2`, so `χ₃^{1/4}` gets `× 0.999469` and `m_a f_a ∝ χ₃^{1/2}` gets `× 0.998937`;
- `0.997908` at `z = 0.4779`, so `χ₃^{1/4}` gets `× 0.999477`.

Two-flavour quantities, the photon-coupling slopes and `ΔV(π)` are left blank in the new rows. The σ_s audit gets the new `f_s(K) = ρ/(1 + ρ) = 0.960028` and `f_s(η₈) = 4ρ/(2 + 4ρ) = 0.979606`. Each σ_s arm then moves down by between 0.24 % and 0.47 %, given that σ_s is a positive combination of the `f_s` terms. None of the probes was re-run. The rescaled numbers are mpmath at 30 digits, not certified arb balls.

`z = 1/2` (the Stage-3F `m_u/m_d`) came with the same premise. Its status is not changed here and should be checked by the quark-mass thread.

## Effect

Every shift is below 0.5 %, so no pull or verdict in these audits changes sign. What does change is the label: these rows depend on N40 (Selected) or on the retired P7. They are not a zero-fit chain.
