---
# qou-8kr1
$schema: bean/1.0.0
title: Derive light-nucleus fusion resonances from the collision landscape
status: in-progress
type: task
priority: normal
created_at: 2026-11-28T21:18:54Z
updated_at: 2026-12-27T08:17:46Z
parent: qou-v2om
---

Owner 2026-11-28 (thread Derive light-nucleus fusion resonances, not for paper). Branch claude/fusion-resonance-2026-11-28 (commits d5c5227de + audit). Audit docs/audits/2026-11-28-fusion-resonance-bond-landscape.md; Lean ToricConicOpt/FusionResonance.lean sorry-free; probe computations/probes/fusion_resonance/. Results: chain count gives Q=0 for every 2->2 reaction (Lean); T3 cap gives mass-5/8 gaps (Lean), signs 9/12, Spearman 0.55; d+t has no nuclear barrier; 64 keV d+t resonance NOT produced (excited level, not a local min); d+d mirror branches forced equal; Gamow energies from derived Form-B alpha agree to 1e-3 (A*m_p shortcut). Positions in keV need b in MeV (qou-91w7). No PR yet: owner asked to be asked first.

2026-11-28 follow-up (PR #10162, d5ceef82c): trace bond values b_XY=E0*L_XY as height. Q Spearman 0.72, signs 8/10; d+d mirror split 0.773 MeV vs AME 0.764 (from L_pp != L_nn, not Coulomb); 4He 17.35 vs 28.30 MeV; b_nn > b_pp makes 4n K4 outbind 4He and 5He ground state = 4H+p (mass-5 gap lost). Next would need many-body (>=3-row) trace terms in the height.


- **2026-12-01 (`merge-steward`):** Cross-linked to new Physics-Milestone (`qou-0uga`) Umbrella Epic **`qou-ijm3`** (*Quantum Electrical Networks, SU_q(2) Electrodynamics, Network Rerouting & Collisions*): Child A `qou-spgf` (`S14`), Child B `qou-aspu` (`S15`), Child C `qou-h8wz` (`S04`), Child D `qou-94jv` (`#10804`), Child E `qou-bb5h` (`#10153`).


- **2026-12-01T22:28Z (`merge-steward`):** Completed 6-PR collision/networks/scorecard/confinement wave + `qou-private#6`:
  1. **`litlfred/qou-private#6`** (`dc17d28b05a1` -> **`37f1a6428ecc9fd4c9a37a66182d19381f0485f3`**): 8 full-PDF/eprint archive files.
  2. **`PR #10821`** (`7778a7907a52` -> **`3ca236a3c0882847f2f7d7d82db540ad5f11dbf4`**): Child A `qou-spgf` `completed` (`ElectricalCollisionSaddle` + `FusionResonance` + Networks §4 + 3D visualizer).
  3. **`PR #10822`** (`16b6735abccf` -> **`f5e98e9b0446f520ca8384fb6cfc4b33e40c3de9`**): Child B `qou-aspu` `completed` (`BovierKramersResistanceAndCanonicalPenalty` + 5 L1 KG packages).
  4. **`PR #10823`** (`d5ec38cf65c4` -> **`7a0f9abd6b793dbfa8ed7ab21d29db369b817555`**): `ACCURACY.md` Category 6 §3.7a-c + `m_tau/m_e` `Derived` promotion.
  5. **`PR #10804`** (`749e4fd25a50` -> **`18df0a5863fc68a115f8e8324888c0c24a0f55d9`**): Child D `qou-94jv` `completed` (`whole_nucleus_weight_state_probe` $K_3/K_4$ loop routing + `owner-rulings.md` rescue; follow-up Child G `qou-rmkn` minted).
  6. **`PR #10824`** (`17e4fbc0312e` -> **`eabac6f6f8347f6492b4df4f7f048b43bcbb1878`**): `/en/beans/` & `/en/accuracy/` link fixes.
  7. **`PR #10825`** (`1b18de02c6bd` -> **`b592952fd42fb7beef15ee3a6f8338ed088acd8b`**): Child E `qou-bb5h` `completed` (`GammaGammaEndpointSelection.lean` & Hopf meson $\sigma_0^{\pm 2}$; superseded draft `#10153` closed). All 6 initial child beans (`A..F`) of `qou-ijm3` are now `completed`!

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22T16:47:02Z ("Complete the Standard Model and isotope results", round-5 lane F5)
**Missing before this can close:** trace terms of three or more rows in the collision height; without them the mass-5 gap is lost.



## 2026-12-27 08:12Z claimed
Claimed by 'Derive shell closures and magic numbers': the trace terms with three or more rows in the collision height. Not for the paper; ask the owner before any PR.



## 2026-12-27 08:17Z three-row question settled; resonance positions still open
1. Correction to the 12-22 note: in the ruled trace every partition with three or more rows has weight zero, already proved on main (ocneanuWeight_conventionD_eq_zero_of_three_rows, TwoRowCapDerived). So the exact three-row term in a height built from this trace is 0.
2. The mass-5 gap was lost for another reason: b_nn > b_pn > b_pp. The alpha beats pnnn exactly when 2 b_nn ≤ b_pn + b_pp. Re-running the dashboard bond values on main today gives the same values as November, and the condition fails (6.68 against 5.43 MeV). The diagnostic B_ext term is the same for all labels, so it cannot repair it.
3. In the four-label pair sum of qou-h7mh the gap comes back exactly: alpha 6 bonds, alpha plus nucleon 6, every other shape of five less; 4n 1.2 and 4H 2.8. That sum still rests on its hypothesis b = d a.
4. The 64 keV d+t level does not come back. Its spin-3/2 channel has only the shape (2,2,1), with 3.6 bonds against 4 apart, so it repels. Decay to alpha + n needs a force that couples spin to space, which the model lacks (the literature names the tensor force).
Points 2–4 are in Lean (QOU/Nuclear/FusionShapeCounts); comparisons are in the note only. Kept off batch 2, on its own local branch at d3eb1e8ee5, because the owner wants to be asked before any PR and this is not for the paper. Note and bundle: /mnt/project-files/fusion-three-row-2026-12-27/.
