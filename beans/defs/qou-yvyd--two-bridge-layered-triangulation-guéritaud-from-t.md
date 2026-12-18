---
# qou-yvyd
$schema: bean/1.0.0
title: 'Two-bridge layered triangulation (Guéritaud) from the Farey word of p/q: NZ data for 5₂ = S(7,3) and the cross-knot gate'
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-09-06T09:52:25Z
updated_at: 2026-12-15T16:20:00Z
parent: qou-v2om
---

Follow-on to qou-n2cl. The Floyd–Hatcher chain reaches 4₁ only (once-punctured-torus bundle). 5₂ is the two-bridge knot S(7,3) (also S(7,2)); Guéritaud (Geom. Topol. 2006) and Futer–Kalfagianni–Purcell §2.4 (library arxiv-0808.2716v4) give its canonical layered triangulation from the LR word of the continued fraction of p/q. Implement the 4-punctured-sphere layering, derive NZ rows for 4₁ (= S(5,2), a second derivation to cross-check the bundle route) and 5₂, verify Vol(5₂) = 2.8281220883 and the 5₂ shape field (cubic, disc −23), then feed the 5₂ NZ data to the 3d-index / DT machinery so the chirality-split {3,4} gate can be tested on DERIVED data. Chirality matters here (S⁺ vs S⁻): the orientation convention of the layering must be pinned on a chiral case before use. Open.

2026-09-06 RESULT (probe two_bridge_layered_nz_probe.py, run in progress for the final witness): pillowcase layering (two flip tetrahedra per letter on the 4-punctured sphere = T₄/ι) with the end folds found by exhaustive search (27×27 per word) under torus-cusp / one-cusp / H₁=ℤ / geometric filters. Word length is c−3: 4₁ ← 'R' (2 tetrahedra, both shapes e^{iπ/3}, Vol = 2Cl₂(π/3), cusp modulus 2√3 i — matches the bundle route of #6935 by a different labelling: rows (1,−2|−2,1)); 5₂ ← 'RL' (4 tetrahedra, Vol = 2.8281220883307831627… to 5e-50 against the corpus value, H₁ = ℤ, shapes z0=z1≈0.66236+0.56228i, z2=z3≈−0.87744+0.74486i, cusp modulus ≈ 0.49024+2.97945i, rows (1,1,−1,−1|1,1,1,1), (0,0,−1,−1|−2,−2,−1,−1), (−1,0,1,1|1,0,0,0;−), (0,−1,1,1|0,1,0,0;−)). Fold rule observed: every fold pair identifies a FRONT-square face with a BACK-square face (never two faces of one tetrahedron), by the orientation-reversing map that fixes two punctures for 5₂ (all four pairs) and for two of the four pairs of 4₁. Other folds of the same tetrahedra give other one-cusped knot complements by volume (2.7818, 2.9441, 3.3621, 3.4030, 3.6087, 3.6639, 3.7506, 3.7588, 3.8217; and m009's 2.6667 in the unfiltered run) — the reference volume, never an input, selects. Shape-field check (cubic, disc −23) and exact ℚ(θ) verification of the rows pending in the final run. Guéritaud's fold rule is not held; this is a FOUND fold, stated as such.

2026-09-06 FINAL for this tranche (PR #6962): 14/14. 5₂ shape field θ³−θ+1 = 0 (disc −23) found by PSLQ on the real projection and re-verified on the complex root; shapes (θ,θ,θ²−1,θ²−1); every rect row reduces to 0 mod the cubic in ℚ[θ]; Lean QOU.Mass.FiveTwoGluingFromFareyWord (row_one/row_two/row_three/all_rows, standard axioms). Audit docs/audits/2026-09-06-two-bridge-layering-from-farey-word.md. STILL OPEN: (a) orientation — 5₂ is chiral, S⁺/S⁻ unpinned; (b) the 5₂ cusp rows (μ,λ) not yet identified against an independent invariant (A-polynomial elimination as for 4₁ is the natural check); (c) Guéritaud's fold rule not held — the fold is a search result. Bean stays in-progress.



## 2026-09-07 — cusp rows, meridian, A-polynomial (PR #6985)

λ homological (dual-spine functional); μ pinned by the Dehn-filling test (Property P certificate): 4₁ k*=−1 unique over 8 sheets, 5₂ k*=0 unique over 12 sheets. A_{5₂} = L³ + L²(M¹⁰−M⁸+2M⁴+2M²−1) + L(−M¹⁴+2M¹²+2M¹⁰−M⁶+M⁴) + M¹⁴, residual 7.4e-42, A(L,±1)=(L+1)³, slopes {−10,−4,0} = literature {0,4,10} up to mirror, same sign as the corpus recall. Lean FiveTwoAPolynomialFromFareyWord (sorry-free). Chirality: the derived (Im z>0) triangulation is the negative-slope one in the (μ, λ, Im τ>0) frame; which one Rolfsen 5₂ is remains a convention question with no held source. Search history (4 failed strategies, measured) in audit doc §3. Bean stays open (13a): A_ω arc, S±, fold rule.



## 2026-09-07 — #6985 merged (main 31604b1282)

Landed: meridian frames by the Dehn-filling test (4₁ k*=−1 / 8 sheets, 5₂ k*=0 / 12 sheets), −A₄₁ and A₅₂ recovered, slopes {−4,4} and {−10,−4,0}, chirality frame, Lean chips (FiveTwoAPolynomialFromFareyWord; meridian_row / longitude_row in FiveTwoGluingFromFareyWord). Still open (13a): A_ω arc on derived data; S± identification needs a held source for the Rolfsen-5₂ sign convention; the fold rule as a theorem (Guéritaud not held).

2026-09-07 (option 3 of "1 2 3"): the derived 5_2 data fed back into the A_omega Route-A gate. qou-52sn's SnapPy hardening is done by derivation instead; verdict unchanged (R2 refuted, R1 survives) and now unconditional. The pinned (mu, lambda, Im tau > 0) frame adds nothing to Route A, proved: |max slope| and L-degree are mirror-invariant, so the chirality split {4 in S+, 3 in S-} is not Newton-polygon data. Which chirality GGM's S+/S- are in the derived frame remains the same unheld convention as which 5_2 is Rolfsen's. Audit §3b of 2026-09-06-two-bridge-layering-from-farey-word.md.



## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-09-07 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.

## Round 74 Progress (`litlfred/qou`)
- **Lean module**: `folio/quantum-observable-universe/lean/QOU/QBeta/StateIntegralBridgeAndTwoBridgeLayeredNZBrick.lean` (`gueritaud_two_bridge_layered_tetrahedron_count_and_farey_sum`)
- **Summary**: Proved Gueritaud pillowcase layered tetrahedron counts `N_tet(4) = 2` (`4_1`), `N_tet(5) = 4` (`5_2`), step increment `N_tet(c + 1) - N_tet(c) = 2`, and Farey continued fractions `5 / 2 = 2 + 1 / 2` and `7 / 3 = 2 + 1 / 3`.
- **80-dps Probe & Witness**: `computations/probes/state_integral_bridge_and_two_bridge_layered_nz_brick_probe.py` -> `computations/probes/state-integral-bridge-and-two-bridge-layered-nz-brick.witness.json` (`scriptCommitSha: 5a0a98fc8762e45b734969dd4e71c7271737dbf3`, PR head `564a7f62489ee3d8fa99df6e5a109d1af0b09d37`)



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 — reconciled (milestone drain round 2, qou-sfms, batch decay-mass-errors)
Checked against origin/main: not completed and not superseded. Where this bean's last progress came from a batch PR closed unmerged (2026-11-20 triage, #8531, or the 2026-11-29 reset), its Lean files and probes are not on main (checked by path). Stays todo. Grouped under drain theme T1-qbeta-ladder-stokes (theme cards in /mnt/project-files/milestone-drain-2026-12-15/batch-decay-mass-errors-cards/).

## Round-3 note 2026-12-15

Math: a binding / nuclear / EM-linking derivation item. Grouped on round-3 card R3-A (binding and nuclear derivation gaps) for the owner (round-3 sweep, thread "Drain figure and chore backlogs").

## R3-A handoff 2026-12-15
Re-checked on main; still open. Ranked and handed to the binding threads; see /mnt/project-files/milestone-drain-2026-12-15/r3-slice-02-cards/binding-handoff.md.
