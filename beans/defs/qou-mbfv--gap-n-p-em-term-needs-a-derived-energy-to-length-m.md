---
# qou-mbfv
$schema: bean/1.0.0
title: 'GAP: n-p EM term needs a derived energy-to-length map'
status: todo
type: task
priority: normal
created_at: 2026-11-27T20:11:35Z
updated_at: 2026-12-05T09:55:00Z
parent: qou-myts
targets:
    - 'def:mass-identity'
---

The n−p EM term needs a derived energy-to-length map. All representations are covered and give n−p = −1/3 (Coulomb and magnetic), and the one-scale ratio is off by 27–44 (#9654). Audit addendum on litlfred/qou#9654. Filed for the n−p thread, which cannot reach the beans store.



2026-11-27 (thread "Close the n−p EM length gap", PR #9717): two-scale class proved in Lean (NucleonSplitTwoScale: ħc cancels; Casimir route gives EM² = 2f²α²Q²·M·E₁/q; flavour/EM ratio depends on E₀/M, outside #9654's one-scale class). Probe on main's radius routes, nothing re-tuned: Casimir C mass-formula unit r = 1.345 fm, EM n−p = −0.186 MeV, flavour/|EM| = 4.71 (lit 1.95–3.22); trace unit r = 11.28 fm, ratio 39.5. Open: electron weight w_e picks the row; magnetic channel needs a strand mass; A=3 gap E₁ not derived. Scope (a).



2026-11-27 follow-up (PR #9727): in the derived log-chart unit (#9718) the flavour cell is 2 ln q·|c| = 0.289 MeV and is fixed (k=2 forced in convention D; unit fixed). The overall-scale gap reduces to the mass-formula chart's electron weight, which is still hand-placed (electron-weight thread, #9725 does not settle it). The mass-formula-chart split row (E0 unit) is already in the audit and must be labelled conditional on the hand-placed ℏ_q² unit. Blocked on that chart.



2026-11-27 (after #9733, electron-weight thread): the mass-formula chart's electron weight is now derived, w_e = 3 + 4q²(q²−1)/((q⁴+1)(q²+1)) = 3.2035 at q₀. In that chart the n−p flavour cell is 2/w_e m_e = 0.319 MeV (Lean np_cell_energy_reading), 4.05× short of 1.293. The log chart gave 0.289 MeV (4.5× short). So with both derived units the cell is ~0.3 MeV: the chart is NOT the lever. The ~4× shortfall is in the cell itself (k = 2, forced in convention D for one block). Caveat from #9733: at current q₀ the mass chart gives m_μ/m_e = 64.7 (q₀ was defined with the hand-placed weight); q₀' = 1.0595 reported for comparison only, not adopted, and deriving q₀ is forbidden. Still open; next lever must change the cell, not the unit.



2026-11-27T22:05Z correction (from the electron-weight thread, checked by #9767): on the mass chart the n−p cell is m_n − m_p = −2/w_e m_e = −0.319 MeV, because w_e > 0 (CAL-1). That is the opposite sign to the log chart's +0.289 MeV, with the same size. So the mass chart misses the sign as well as the size. My earlier note above, giving +0.319, is wrong on the sign.



2026-11-27T22:30Z PR #9777 (audit §8): q-NS (q² from the #9752 Haar budget) and combinatorial factors (f^(2,1) = 2, Molien sum = 1, #9747 writhe ratio ≤ 1) neither supply the cell's ~4× nor fix its sign. Common factors cancel in τ_p/τ_n. A factor on E keeps the sign, and the largest derived one is q₀² = 1.232. A factor on the ratio would need q∂log g < −2 to flip the sign. Scope (a). The open part is the scale E or a second nucleon element (route 2), plus the orientation question in #9767.



2026-11-27T22:35Z PR #9777 §9: reading the split in the nucleon's own chart gives L_p = +1.201 and w_p = +0.925, so m_n < m_p in both charts (−163 / −2029 MeV). Scope (a). Route 2 within γγ words is closed (scope b, NucleonFlavourTypedLetters / NucleonDownQuarkStrand). Remaining: interface word #7876, a derivation of E, and the #9767 orientation. A next-lever card is with Carl.



2026-11-27T22:25Z From the electron-weight thread: PR #9789 uses the framing-corrected mass (def:mass-identity), U_e = 3 − D[4]/[4] = 2.4846. The cell becomes +2/U_e m_e = +0.411 MeV with the neutron above the proton (right sign), 3.15× short of 1.293. This may resolve the #9767 orientation; the size gap stays at ~3×. Not wired.

## 2026-11-28 — Coulomb length reduces to cell radius c (PR #9866)
Unit CAL-3 λ̄_π, A^(1/3) derived (#9859); only c selected. Arms c=1 and c³=3/2 recorded, none adopted (owner card). Next lever: derived p-shell shape (A≥5) replacing the imported ball.

2026-11-28: owner ruling. c stays open with two labelled arms (c = 1, c³ = 3/2); neither is adopted. Recorded in owner-rulings.md (PR #9905).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.


## 2026-12-03 — EM energy unit length class (PR #11060, issue #11059)
The pion length class λ̄_π in α·ħc/(c·λ̄) is not forced by the word. GAP 1(a) of the 2026-07-13 audit predates the Hopf electron: Δ = σ₀σ₁σ₀ is a cyclic rotation of σ₀²σ₁ (Markov stabilisation of π⁺ = σ₀²); exact D traces equal q³(q⁴+1)/(q²+1)². Fork {m_e, m_π} closed only by data (m_e arm ×270 off). Surviving route: module (colour) data, a reading. Lean trace_aba_eq_aab / aba_isConj_aab. Scope (a). Audit docs/audits/2026-12-03-em-energy-unit-scale-class.md.


## 2026-12-03 — EM energy unit and magnetic sign (PR #11056, issue #11053)
The EM unit is not open: α·m_π (nucleus) and α·m_N (#10923) are one unit, since only α·ħc⟨1/r⟩ is physical; the open number is the cell c (ruled q₀², Conditional). H-cell at c=q₀²: Coulomb EM(n−p) = −0.3700 MeV. Magnetic term EXCLUDED as a source of missing EM (scope b, sign): same −1/3 charge-spin factor but the opposite operator sign, so it raises m_n−m_p (Lean NucleonEMMagneticSign.magnetic_opposes_coulomb, sorry-free). Arm (Gaussian, m_N/3): +0.0101 MeV, total −0.3599. Left: self-energy r ≥ 0.58, or H-cell wrong. Audit docs/audits/2026-12-03-np-em-unit-and-magnetic-sign.md.

## 2026-12-04 — PR #11173 (issue #11172)
Coulomb law S (radius from the shared q-Hankel lattice, one length): 0p orbital is smaller than 0s (0.954), radius shrinks, p-shell splits +41..+56 %. Scope (a) negative; brackets the truth with the volume law. n–p strong part vs literature: 2.12 cells (Cottingham) to 2.86 (lattice); ×2 stays a Reading; literature mechanism is one-body. Audit docs/audits/2026-12-04-coulomb-same-lattice-radius-and-np-unit-literature.md.


## 2026-12-04 — PR #11270 (issue #11257)
Literature: the model's EM objects match only the elastic Born term of the Cottingham sum (GLR elastic 0.75 MeV, subtraction −0.17(16)); no model object for inelastic or subtraction pieces. Strong/EM split is a scheme convention (strong 1.87–3.5 MeV), so compare totals. Ledger: EM length is Conditional, model −0.36…−0.72 MeV. Bean stays open.



2026-12-04T16:00Z Correction to the 15:55Z note: the sign is NOT settled. EnergyScaleOrientation.lean (#9767), log_chart_np_delta_opposite / mass_chart_np_delta_opposite: in either chart, n−p and Δ−N take opposite signs for any electron unit. The [4]/q³ reading gives n−p +0.805 m_e but Δ−N −0.166 m_e. Orientation open; no thread is deriving E.



2026-12-04T15:55Z #9767 and #9789 are merged; #9777 is merged. My next-lever card was closed on its recommendation (wait for the orientation). Under ruling A (the framing-corrected trace, def:mass-identity), #9789 gives the cell as +2/U_e m_e = +0.411 MeV, the right sign. Size remains 3.15× short of 1.293. The open lever is a derivation of the scale E. Conjecture still open; the bean stays open.


## 2026-12-05 — n–p sign is one label bit (M6, PR #11677)
Lean `QOU/Nuclear/NPSplittingSignOrientation.lean`, audit `docs/audits/2026-12-05-np-splitting-sign-is-one-label-bit.md`. Convention D cannot fix which flavour sits on the `K = q` line: `K` and `K⁻¹` give the same `z_D` (scope b). In the refined labelled trace and in the pair skein with `μ_a = μ·w_a`, `m_n − m_p` carries the factor `w_d − w_u`. On the γγ base (`1 < q ≤ 23/20`), `m_n > m_p` ⟺ `d`/`e⁻` on `K = q` ⟺ the β⁻ vertex is a positive crossing. The corpus label gives `m_n < m_p` together with a negative-crossing β⁻, and these are one bit, not two. It is a row of the C / isospin-order bit (qou-pm7s), not a new bit. μ_u, μ_d reduce to one scale plus the bit, with ratio q^{∓2} = 1.232 at q₀ (literature ≈ 2.2, comparison only), so the reading is not adopted. Value of the bit: owner's card.
## 2026-12-05 — housekeeping check (thread "Tidy binding and beta beans")
Blocked; no change. Owning thread "Derive the n–p break" is blocked. Open levers unchanged since 2026-12-04: a derivation of the energy scale E (cell +0.411 MeV under def:mass-identity, 3.15× short) and the #9767 orientation (n−p and Δ−N take opposite signs for any electron unit). The cell c stays on the owner's two labelled arms. Stays todo.

## 2026-12-22 drain lane D3: re-measured, unchanged

Checked on main 34df18fb90d: every PR this item cites is closed (merged or superseded), and nothing landed since its last entry that settles the open part. Status stays todo; no claim taken.
