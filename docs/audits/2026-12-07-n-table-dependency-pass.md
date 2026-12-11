# N-table dependency pass: which links can now be proved, which choices derived (2026-12-07)

Owner, 2026-12-07 13:46Z: *"Go through N tabel. Are their dependencies between them we can now prove? Can we derive any?"* Milestone `qou-nt00`. Register read as on PR #12869: **22** counted active choices (27 IDs; N37, N45 are conventions; N1/N2, N12/N15, N35/N36 count once). Earlier passes this builds on: [dependency and consolidation](2026-12-05-named-choices-dependency-and-consolidation.md), [N29/N1/N2/N3 attack](2026-12-05-n29-n1-n2-n3-attack.md), [linkage table](2026-12-06-named-choice-linkage-table.md), [states and electroweak](2026-12-05-states-and-electroweak-attack-N13-N12-N15.md). No register row, number, q₀ or scored row is changed here; every register edit below waits for the owner's card.

## 0. Literature first

- Check-`R` matrix of `V ⊗ V` for `U_q(sl₂)` and its weight symmetry: Kassel, *Quantum Groups*, VIII.1 and VIII.2 (the flip `e₁ ↔ e₂` with tensor reversal carries `R` to `R` and `K` to `K⁻¹`; the Weyl-group symmetry of the quantum trace). The pivotal trace is the Reshetikhin–Turaev invariant (Turaev, *Quantum Invariants*, I.1–I.2), whose value for `sl₂` does not depend on orientation reversal of all components.
- Temperley–Lieb quotient of the Hecke algebra, `e = q − σ` with `e² = [2]e`: Kassel–Turaev, *Braid Groups*, §4.1; Jones 1987.
- Nothing in the literature selects the braid-word choices (N1, N2, N5, N8, N9, N26) or the mass-tower principles (N18, N20, N24); this matches the 2026-12-05 finding.

## 1. New this pass: two derivations, proved in Lean

| Row | Verdict | Proof | What changes if adopted |
|---|---|---|---|
| **N32** (antiparticle read at `q⁻¹`) | **Derived given Route A** (`def:antiparticle`, owner 2026-12-05: antiparticle = dual weights, word unchanged). The plain mass of an antiparticle is its particle's because the word is the same; the weighted and sector traces are equal because dual weights leave them unchanged | `QOU.StandardModel.AntiparticleDualWeightTrace`: `trace_dual_weight` (`tr(K⁻¹⊗³ρ(β)) = tr(K⊗³ρ(β))` for every three-strand word) and `trace_dual_sector` (sector `3−k` with dual weights equals sector `k` with particle weights). Over any `CommRing`, `q·qi = 1`, sorry-free. Proof: `Ψ` = strand reversal with line swap carries `K` to `K⁻¹` and `σ₀ ↔ σ₁`; the swapped word is conjugate by `Δ = σ₀σ₁σ₀`, which commutes with `K` and the sectors. An exact sympy check on 7 words and all four sectors agreed before the Lean proof; the Lean file is the record | N32 retires as derived (count 22 → 21). The q⁻¹ readout of `def:antiparticle-mass-readout` survives only as a statement about the **mirror** (time reversal), where `mass3_mirror` already proves it; that block was written before Route A and still says "antiparticle = every crossing reversed" (bean `qou-nt10` sweep) |
| **N11** (two-nucleon bond) | **Derived given N36 and the 2026-12-07 bond ruling** (option D, `e = q − σ`). The cup–cap is `[2]` times the projector onto the `−q⁻¹` channel of the crossing, which is exactly the channel N36 assigns to every matter strand pair | `QOU.StandardModel.BondWordFermiChannel`: `sigma_mul_e` (`σe = −q⁻¹e`), `e_mul_of_fermi` (every `−q⁻¹` vector is in the image of `e`), `fermi_idempotent` (`p = e/[2]` idempotent in that channel). Any ring over a `CommRing`, sorry-free | N11 merges into the N35/N36 row (count 22 → 21): the bond acts on a matter pair, which N36 already puts in the Fermi channel. Caveat: N11's row still cites the two-photon hadron table, which the 2026-12-07 ruling replaced; the row is stale either way |

Both together: 22 → 20.

## 2. Already proved, waiting for a decision (from earlier passes; re-read on main)

| Row | Proved link | Lean / source | What is left |
|---|---|---|---|
| N1/N2 | N2 ⇔ "the two photons of a bound state commute" (exchange) | `TwoPhotonExchange.exchange_forces_neutral` | Restatement, no count change; the extraction of the ten equations from the matrix equation is sympy, not Lean |
| N29 | ζ is a gauge; no trace row can see it | `ChargeStepRootGauge`; #12483 (associator: traces gauge-blind) | Owner kept the row with a note on 2026-12-05 |
| N44 | bulk branch is N13 (`z_D/τ(e) = q²`) | PR 12494; row already says so | Only the few-cell end is a choice |
| N24 | subtraction derived from N18 (`unknot_mass_zero`) | `NamedChoiceReductions` | The overall sign stays |
| N30 | given N34 the singlet reading is the antisymmetriser cut, `tr = 1/[3]³` | `ColourWeightFromTrace.tr_singlet` (applied 2026-12-07) | "Hadrons are read on the colour singlet" stays a choice |
| N15 | same V₁ layer as N13; the categorical reading forces `1/[2]_q`, not `½` | 2026-12-05 audit | Owner call: adopting it moves the electroweak tree by −0.54 % |
| N18 | factorisation over one-row and one-column cables is a theorem | `CableSymmetriser.colour_cable_chain` (applied 2026-12-07) | Mixed-shape cables and slot levels |

## 3. Dependency map after this pass

Edges are "proved to follow from" (solid) or "stated in terms of" (dashed, the register's Rests-on column).

```mermaid
graph LR
  N1N2[N1/N2 photon] -->|TwoPhotonExponent| N3x[N3 retired]
  N9[N9 quark strand] --> N4x[N4 retired]
  N37[N37 conv] --> N4x
  N42[N42] --> N4x
  RA[Route A: dual weights] -->|trace_dual_weight| N32[N32]
  N35N36[N35/N36 Fermi channel] -->|BondWordFermiChannel| N11[N11 bond]
  N13[N13 Markov] -->|z_D/τ(e)=q²| N44b[N44 bulk branch]
  N18[N18] -->|unknot_mass_zero| N24s[N24 subtraction]
  N34[N34 rank-3 W] -->|tr_singlet| N30[N30 singlet cut]
  N20[N20] --> N25x[N25 retired]
  N28[N28] --> N27x[N27 retired]
  N13 -.same V₁ layer.-> N12N15[N12/N15]
  N29[N29] -.gauge, trace-blind.-> TR[every trace row]
```

## 4. Genuine choices (no route found this pass)

N1/N2 (shape of the photon), N5 (lepton ladder), N8 (neutrino word, framing ruled 2026-12-07), N9 (quark strand), N12 (W, Z, Higgs links), N13 (Markov centre state), N20 (totality), N26 (meson = fewest crossings: the same minimality type as the retired N3, but the two-photon route does not reach a two-strand word), N28 (Palatini), N31 (annular label), N33 (β functional), N34 (axiom datum), N42 (neutral line), N43 (spin-orbit premise; the universal-factor search was closed 2026-12-07).

## 5. Not done

No claim is made for words on more than three strands in `trace_dual_weight`; the argument is general (`Ψ` and `Δ` exist on every `n`), but the Lean proof is the three-strand case. The two-strand case is immediate (the flip of `σ₀` is `σ₀`). The N26 minimality was not attacked.

## 6. Applied (owner card 2026-12-07 14:28Z, option A)

N32 retired as derived; N11 merged into N35/N36; `def:antiparticle-mass-readout` now says N32 is derived and the q⁻¹ readout concerns the mirror. Register 22 → 20 (ratchet baseline 25 IDs).
