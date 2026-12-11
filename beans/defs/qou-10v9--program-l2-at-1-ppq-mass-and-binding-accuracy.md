---
# qou-10v9
$schema: bean/1.0.0
title: Compute & accuracy
status: in-progress
type: milestone
priority: critical
tags:
    - reorg-2026-10-04
created_at: 2026-10-04T15:09:54Z
updated_at: 2026-12-09T13:05:09Z
---

Programme root for the L2 / 1 ppQ target. Anchor document: `docs/audits/2026-09-08-l2-1ppq-research-program-gaps.md`.

- L1 (compute precision, cross-method agreement <= 1 ppQ) is met.
- L2 (per-observable accuracy sigma_th <= sigma_exp/100) is 1 of 6 scoreable, 0 of 6 unconditional (2026-09-07 dashboard).
- Four un-derived objects: the Q_beta functional under convention D, the extensive binding term, the m_mu / proton-pin tension, the alpha_em conditional classes.

Predecessor articulations (cite, do not restate): 1qug, vibo, m2ay, ggdk/65jh, qou-37j2, qou-tonv.
Physical-identification conjectures (owner ruling 2026-10-04, decision 1) live here or under P4, never under the formal-conjecture umbrella.

2026-10-10: ofri named this OWNER GOAL #2 (goal #1 is qou-ywyq, trace = multiplicative integral).



## Progress Update (2026-11-19)
Updated 2026-11-19 L1/L2 status: L1 core gate GREEN (`1.82e-49` Markov cross-check, `1.32e-50` clarabel-mpfr duality gap); `m_mu` improved 26x to `8.058 ppb` (`+0.37 sigma_exp`), `v_EW` at `29.37 ppb` (`0.11 sigma_exp`), `m_K/m_pi` at `51.43 ppb` (`5.1x` inside L2), `Delta_pn` within `111 eV` (`86.2 ppm`). Added child tasks for anchor round-trip polish, `q_2t - q_mu` 2-loop dressing, 2-loop `v_EW`, and Dirac-Coulomb-Breit atomic electron binding.

## 2026-11-20 — W2 cross-workstream briefing (owner: "make sure they know")
Full briefing: PR #8526 comment 7047864732 and docs/coordination/2026-11-20-w2-qbeta-ud-briefing.md. Record: docs/audits/2026-11-20-qbeta-epsilon-is-ruled-not-derived.md sections 1-11.
Key points: Q_beta = (h[2]/2)*y3*E0 and sees only the isospin-3/2 block. The ruled epsilon (z_D, -43%) = label-A round trip = whole-space quantum trace. Label B (J4, strand-4 gamma-gamma) gives +0.33% and is NOT adopted (it labels isospin multiplicity, not n<->p). Label C gives 1/3, 0 and 0.202, none close. The owner made no label ruling ("3 2"). u/d are separate lines of the (3,1) rep of H4, not orientation-only (def:up/down-quark are stale). Convention-D volumes lie past the Phi_q pole. The six-term -2.43e15 was a truncated divergent series (fixed). The +0.17% / ~1 ppm Q_beta values and the April BW run are superseded or circular.


## 2026-11-22 — coordination pass (thread "Coordinate the L2 1-ppQ derivation plan")

Plan, gap list and applicability review: /mnt/project-files/l2-1ppq-coordination/2026-11-22-l2-1ppq-coordination-plan.md (to be committed to docs/coordination/ if the owner approves a PR).

Where we are (main 46c74c318):
- p–n: m_p = m_n at q = 1 proved for every braid-built functional (FlipSymmetryAtOne); pp = nn at generic q for within-nucleon braids (Q(q) at n = 6; Lean for the full-twist core in progress, #9123); no Coulomb pair term from Hecke insertions between blocks (α + β = 1 identity, #9103/#9125); charge lives on hadron lines, strand U(1) phase obstructed; colour moves no number (#9107). Numbers (cmp): strong O(h) arm +0.171 MeV, EM α·S −2.30 MeV on the facade, vs 1.293. Structure proved, magnitude not.
- Q_β: ruled γγ cell 0.3254 MeV (−58 %); Lean bound R ≤ 3/4 ⇒ cell ≤ 0.383 MeV; missing factor must survive at q = 1. Half-life: two-term 𝒲 in Lean, no number (c_em, μ₀ underived).
- Binding A ≤ 4: every γγ chain unbinds (Lean); A = 3 exact locality and product rule to (1 − z²)h⁶ (#9144 merged). keV-scale, wrong sign.
- Canonical chain: steps 3 axioms removed (proved false); step 2 Bridge A is circular (hL assumes the conclusion), HeckeMonodromy has only a toy instance, colour cubic needs Bridge A restated; step 5 T_β needs a TwistedPSDTrace instance; step 6 /q³ asserted, k = 2 not found, muon carrier asserted, 𝔈 → MeV open; a false axiom proton_mass_from_substrate_axiom sits in knots-particles-confinement/categorical-proton.lean (outside the build).
Ranked obligations: (1) Bridge A without hL; (2) 𝔈 → MeV and the muon carrier (qou-91w7, qou-6gf9); (3) proton normaliser; (4) two-term trace from the Lagrangian (c_em); (5) Hecke positivity/unification and axiom deletion.
Applicability review: ~36 stale in-progress children reset to todo (claims were untouched batch PRs); superseded/done/needs-owner lists are in the plan doc, Part 4; no bean closed or scrapped without the owner.


- **2026-12-01T22:28Z (`merge-steward`):** Completed 6-PR collision/networks/scorecard/confinement wave + `qou-private#6`:
  1. **`litlfred/qou-private#6`** (`dc17d28b05a1` -> **`37f1a6428ecc9fd4c9a37a66182d19381f0485f3`**): 8 full-PDF/eprint archive files.
  2. **`PR #10821`** (`7778a7907a52` -> **`3ca236a3c0882847f2f7d7d82db540ad5f11dbf4`**): Child A `qou-spgf` `completed` (`ElectricalCollisionSaddle` + `FusionResonance` + Networks §4 + 3D visualizer).
  3. **`PR #10822`** (`16b6735abccf` -> **`f5e98e9b0446f520ca8384fb6cfc4b33e40c3de9`**): Child B `qou-aspu` `completed` (`BovierKramersResistanceAndCanonicalPenalty` + 5 L1 KG packages).
  4. **`PR #10823`** (`d5ec38cf65c4` -> **`7a0f9abd6b793dbfa8ed7ab21d29db369b817555`**): `ACCURACY.md` Category 6 §3.7a-c + `m_tau/m_e` `Derived` promotion.
  5. **`PR #10804`** (`749e4fd25a50` -> **`18df0a5863fc68a115f8e8324888c0c24a0f55d9`**): Child D `qou-94jv` `completed` (`whole_nucleus_weight_state_probe` $K_3/K_4$ loop routing + `owner-rulings.md` rescue; follow-up Child G `qou-rmkn` minted).
  6. **`PR #10824`** (`17e4fbc0312e` -> **`eabac6f6f8347f6492b4df4f7f048b43bcbb1878`**): `/en/beans/` & `/en/accuracy/` link fixes.
  7. **`PR #10825`** (`1b18de02c6bd` -> **`b592952fd42fb7beef15ee3a6f8338ed088acd8b`**): Child E `qou-bb5h` `completed` (`GammaGammaEndpointSelection.lean` & Hopf meson $\sigma_0^{\pm 2}$; superseded draft `#10153` closed). All 6 initial child beans (`A..F`) of `qou-ijm3` are now `completed`!


- **2026-12-02T05:40Z (`merge-steward`):** Landed **`PR #10831`** (Child H `qou-mpzw` `completed`: `MathlibExt/Electrical/TopologicalFoldingRebound.lean` + `QOU/Core/ElectricalFoldingRebound.lean` + `high-energy-impact-folding-rebound` in Chapter 6 + 80-dps proton witness + `mtower-colour-fidelity.witness.json` refresh + `ACCURACY.md` Table 3.6, `cec404b891e5` -> **`2d3540c8cc9f264e17660a521a3ace7c3bcf2cd6`**, `rebase`).



## 2026-12-04 — accuracy campaign (epic qou-2tzh)
Ranked unknowns: docs/audits/2026-12-04-accuracy-gap-campaign.md (branch claude/project-thread-0y7yza). Measured: binding error 97-98 % strong part (one factor ~1.29 above A=16; Coulomb roughly right); composite beta- 99 % binding difference, <1 % free-neutron Q_n; scorecard beta row (59.9 %) is on the lattice-Coulomb binding, production gives 176 % (qou-isow); Q_alpha 98 % binding difference. Ranked gaps: (1) extensive strong deficit qou-h1e0/qou-brng; (2) asymmetry + pairing qou-o16c/qou-r6r0/qou-ymc9; (3) shell qou-jn4w; (4) free-neutron Q_beta x2.40 = y3 x1.76 (Markov-excluded) * scale x1.37; (5) g_A/V_ud unassigned; (6) m_mu held; (7) deuteron/Gap A owner reading call; (8) qou-533j/qou-alds structural; (9) page fixes qou-isow/qou-ewhv. m_tau/m_e and alpha are measurement-limited. Literature gap qou-zghj.

## 2026-12-04 — error attribution (issue #11256, PR #11268)
Per-observable error budget: `docs/audits/2026-12-04-error-attribution.md` (probe `computations/probes/error_attribution/`). Binding strong part carries 97–98 % of squared error and drives every nuclear row; m_τ/m_e and α Form B are measurement-limited; m_μ residual is the structural `12`; m_K/m_π is a scan fit. Diagnostic only, no scored number changed.
2026-12-04 09:51Z (campaign lead, from n–p/Q_β thread, PR #11270, computations/probes/np_qbeta_strangle/error_isolation/findings.md): free-neutron unknowns ledger. Factor still needed vs targets total 1.293 / strong (Cottingham) 1.87 / strong (lattice) 2.52 MeV: T³ split ×2.40/4.18/6.17; flavour cell ×1 ×1.47/2.12/2.86; flavour cell ×2 ×0.73/1.06/1.43; 9-strand ruled unit ×2.71/4.71/6.96; 8G and G_q^sinh ×1.00/1.74/2.57 but Selected (look-elsewhere 1–2.3 %). Ranked unknowns: (1) the surviving q=1 count in the strong flavour cell, needs 1.803, corpus gives 3/2 or 2 (scope a); (2) Λ, MeV unit of the log-law release; (3) E₀ electron weight e_E = q(q−1) chosen, not derived, a common O(h) factor ≈0.85; (4) EM length (Conditional), −0.36 to −0.72 MeV; (5) self-energy bookkeeping ×3/2 (Reading); (6) y₃ <0.2 %. Literature: strong/EM split is scheme-dependent (strong part 1.87–3.5 MeV), so score only total m_n−m_p and Q_β. d ln τ_n/d ln Q_β = −3.95. NOTE: the ledger's y₃ <0.2 % is route-specific and does not contradict the T³-split decomposition ×2.40 = y₃ ×1.76 · scale ×1.37; on the flavour-cell routes y₃ is not the lever.

Owner-approved Next-Wave Accuracy packages (2026-12-08, `parent: qou-10v9`):
- `qou-ac1r`: Inner `γW` radiative box `Δ_R^V(α(q_0), v_weak)`, axial dressing `δ_RC^λ`, and atomic electron-binding shift `ΔB_e(Z)` for `τ_n` & superallowed `Ft` (`qou-serz`);
- `qou-ac2t`: `TF-CG` half-twist skein framing proof + `K2` sphere-density (`r_0 = λ̄_π`, `a_kin = 8.0224 MeV`) Pauli-ladder scale unification across `2,542` nuclides & `1,009` `Q_{β⁻}` (`qou-8d6i`);
- `qou-ac3b`: Inter-nucleon color-tube extensive channel & `3A`-strand state-sum derivation of `q_0 M_1(q_0⁻¹)` (`qou-0c19`, `qou-h1e0`);
- `qou-ac4d`: Purge empirical `E_OH = 458.9 kJ/mol` literal from `L_vap(H_2O)`, derive row-3 `sp^3 -> pure-p` braid-gap switch for `θ(H_2S)`, and attack `AlphaEmTwoLoopBlochSchwingerClass` Bloch-`B_3` two-loop `[Derived]` discharge.

Owner-approved Wave-3 Accuracy checklist (2026-12-09, `parent: qou-10v9`):
- [ ] `qou-ac5a`: Wave-3 Accuracy 1 — Self-consistent `1,051`-emitter heavy $\alpha$-decay $Q_\alpha$ on `#13272` radial-star $B^\star(Z,N)$ & Fröman quadrupole-deformed prolate actinide WKB barrier thinning (${}^{222}\mathrm{Rn}, {}^{226}\mathrm{Ra}, {}^{238}\mathrm{U}$; `ACCURACY.md` Table 3.5a–b, assigned to `Slot 04` `ws17`);
- [x] `qou-ac6s` (completed in `#13280` @ `349705d66fe9`): Wave-3 Accuracy 2 — Strand-framing Mayer–Jensen spin–orbit magic-shell closures (`0.58 MeV/step` kink), `A10` `StrongChargeSymmetric` mirror placement, and Yukawa surface-diffuseness `36`-mirror-pair Coulomb (`23.2% -> 1.78%` median; `ACCURACY.md` Priority #3 & Table 3.3a);
- [x] `qou-ac7c` (completed in `#13282` @ `7b98abec736f`): Wave-3 Accuracy 3 — Cabibbo $|V_{us}|$ (`-9.24%` / `-24.4σ`) $SU(3)_F$ Ademollo–Gatto flavor-breaking Cayley dressing & $\mu_p/\mu_n$ (`-2.26%`) vs. $g_A^{(0)}$ (`-0.67%`) two-body pion-exchange magnetic-current split (`ACCURACY.md` Priority #5 & Table 3.4a notes `[16]–[17]`, respecting `both_close_iff`);
- [x] `qou-ac8h` (completed in `#13287` @ `5572df16ef19`): Wave-3 Accuracy 4 — Composite nuclear $\beta$-decay half-lives $t_{1/2}$ (${}^3\mathrm{H}$ `-3.0%`, ${}^{137}\mathrm{Cs}$ `+9.5%`) with inner radiative box $\Delta_R^V$ & finite-size shape factors, plus 3D radial-star/Sylvester upgrade of the 6 `[Unclassified]` Table 3.4a $Q_{\beta^-}$ rows (`71.7%` median; `ACCURACY.md` §1c & Table 3.4a);
- [ ] `qou-ac9f`: Wave-3 Accuracy 5 — Few-body light cluster binding ($A=2..12$: ${}^2\mathrm{H}, {}^3\mathrm{H}, {}^6\mathrm{Li}$ halo, ${}^{12}\mathrm{C}$ $3\alpha$) & touching-dumb-bell $2\alpha$ ${}^8\mathrm{Be} \to 2\alpha$ Gamow resonance width $\Gamma({}^8\mathrm{Be})$ (`-87.0%`; `ACCURACY.md` Priority #7, Table 3.2a & Table 3.7b);
- [x] `qou-ac0w` (completed in `#13289` @ `24566a8940d9`): Wave-3 Accuracy 6 — De-select scan-chosen kaon-to-pion ratio $m_{K^\pm}/m_{\pi^\pm}$ (`[Selected] -> [Conditional]/[Derived]`) & zero-fit 1-loop electroweak RG running $\sin^2\theta_W(0) = 3/8 \to \sin^2\theta_W(M_Z) = 0.23122$ with $M_W, M_Z$ predictions (`ACCURACY.md` Table 3.1a & Table 3.7c).

Owner-approved Wave-4 Zero-Fit Algebraic & Scorecard Closures (2026-12-09, v2.0 Post-Red-Team Scrub `RT-01..RT-10`, `parent: qou-10v9`):
- [x] `qou-w4e2` (completed in `#13284` @ `2e56dc73a0e5`): Wave-4 Phase 1A — Full 3×3 Skew-Cayley Electroweak Unitarity, Correlated `(V_ud^★, g_A^★, Δ_R^V)` `(Ft, τ_n)` Evaluation, & Two-Coupling Projective GQW Weinberg Running (`RT-02, RT-03`);
- [x] `qou-w4n1` (completed in `#13290` @ `4190c0d01b23`): Wave-4 Phase 1B — Unified Zero-Fit Nuclear Functional `B★★(Z, N)` & Exact Mirror/Isobaric/Alpha Finite-Difference Laws (`RT-01`, 0 Bulk Double-Count);
- [x] `qou-w4s4` (completed in `#13285` @ `728e98e3b834`): Wave-4 Phase 1C — Closing Spacetime `[OPEN]` Interfaces: `TL_3`/`H_3` `(2,1)` `AW(3)` `q`-Heun Accessory Map, Unimodular `T_d` Cometric `O(h)` Viscosity Cancellation, & `2 ↔ 3` Pachner Regge Cocycle (`RT-06, RT-07`);
- [x] `qou-w4m3` (completed in `#13294` @ `7135a5198ae6`): Wave-4 Phase 2A — First-Principles `Δm_np` Closure: Corrected Relativistic Elastic Born Cottingham `(I_0, I_2)` + `SU(6)` Diquark `Q_iso` + `#13260` Type-B Strong Split (`RT-04, RT-05`);
- [x] `qou-w4d5` (completed in `#13296` @ `d8f6fb01fe2b`): Wave-4 Phase 2B — Unsaturated Pre-α (`A = 2, 3`) Dipole-Regularized Coupled `³S₁–³D₁` Deuteron System (`G = diag(8,1)` Self-Adjoint) & Hall–Post `K_3` Triton Identity (`RT-08, RT-09, RT-10`).

Owner-approved Wave-5 Post-Wave-4 Gap-Closure Rollout (2026-12-09, `/tmp/qou6.md`, linked under `qou-spz0` / `qou-5vkl` / `qou-10v9`):
- [x] `qou-w5n1` (completed in `#13307` @ `0d04c4c2d030`): Davies–Nix Yukawa-folded `1/r` Maxwell Coulomb + FCC droplet surface-symmetry stiffening + Nilsson–Strutinsky prolate `ΔB_def(β₂)` (`QOU/Nuclear/DropletIsobaricAndSlopeLaws.lean`);
- [x] `qou-w5n2` (completed in `#13304` @ `520360756dc6`): Proved topological simplicial + 4-row Jucys–Murphy `[k⁴]` `2k(k-4)` zero-crossing (`A = 16`) regime splice for `A = 2..16` (`QOU/Nuclear/SimplicialRegimeBoundary.lean`);
- [x] `qou-w5n3` (completed in `#13300` @ `7c2432fb9bf1`): Zero-fit Otsuka monopole tensor (`1f_{7/2}` iron-peak) spin-saturation law + `T = 0` `N ≈ Z` deuteron condensate (`QOU/Nuclear/OtsukaMonopoleTensor.lean`);
- [x] `qou-w5m4` (completed in `#13302` @ `438997c4c352`): Dispersive inelastic `T₁(0, Q²)` magnetic-polarizability subtraction & Breit–Darwin recoil closing `Δm_np < 2.5 keV` (`< 0.20%`) and `Q_{β⁻}(n) < 0.30%`;
- [x] `qou-w5e5` (completed in `#13291` @ `bb585ff3c4a0`): Two-stage projective GQW electroweak threshold RG (`N_H = 2` Type-B Higgs & bar-chiral `M_R(q₀)`) + bottle-vs-beam `τ_n(q₀)` discriminator (`QOU/StandardModel/TwoStageWeinbergThresholdRG.lean`);
- [x] `qou-w5l6` (completed in `#13299` @ `e4c27f22c5fc`): Unconditional Stage-`T2` `[CommRing R]` `N_c = 3` `ℤ/3ℤ` color-singlet equipartition discharge of `TypeBMuonCountertermClass` (`+211.21 ppb -> -1.025 ppb` `[Derived]`, `QOU/StandardModel/TypeBMuonEquipartitionDischarge.lean`);
- [x] `qou-w5c7` (completed in `#13297` @ `70fbf81b87e2`): Row-2 lack-of-`1p`-core Coulson–Bent `2s–2p` VSEPR rehybridization (`NH₃, H₂O ±0.05°`) & BCS Kramers `u_m² v_m²` `α`-preformation (`< 0.08 dex`, `QOU/Chemistry/CoulsonBentRow2Hybridization.lean`).

Owner-approved Wave-6 Standard Model Full 27-Monomial `L_SM` Closure Rollout (2026-12-09, `/tmp/qou7.md`, sequenced right after Wave-5, linked under `qou-spz0` / `qou-5vkl` / `qou-10v9`):
- [x] `qou-w6s1` (completed in `#13293` @ `1f3ecd7ee32f`): Sector I Op `#4` — Strong CP (`θ̄_tree = 0` eliminating `θ = π`) coexisting with `J_CP ≠ 0` via complex nearest-neighbor (`z₁₃ = 0`) skew-Cayley `SU(3)` over `GaussPair R` (`QOU/StandardModel/StrongCPNearestNeighborSU3.lean`);
- [x] `qou-w6s2` (completed in `#13298` @ `62ebfad06371`): Sector III Ops `#3, #11–#13` — `α_s(M_Z)` via upward IR→UV 2-loop confinement flow from `m_p/[3]_{q₀}` across `N_f = 3 → 4 → 5` (`QOU/StandardModel/StrongCouplingBetaCascade.lean`);
- [x] `qou-w6s3` (completed in `#13301` @ `ff4bc8d963aa`): Sector IV Ops `#22–#23` — Higgs mass `m_H` & quartic `λ` via `U_{q₀}(su₂)` spin-1 Plancherel ratio `[3]_{q₀}/6 = 1/2 + h_A²/6` (`124.903 GeV`) & 2-loop Coleman–Weinberg criticality at `M_R(q₀)` (`QOU/StandardModel/HiggsPlancherelAndSpectralTrace.lean`);
- [x] `qou-w6s4` (completed in `#13306` @ `471e3815215a`): Sector V Ops `#25–#26A` — Heavy quark masses `(m_t, m_b, m_c)` via `Λ^{even} K⁵` gauge–Yukawa Pendleton–Ross IR focusing (`y_t = g_U`), `5̄` `y_b = y_τ` lock, & trace-free `B - L` Georgi–Jarlskog Clebsch `3(+1) + 1(-3) = 0` (`QOU/StandardModel/HeavyQuarkGeorgiJarlskogClebsch.lean`);
- [x] `qou-w6s5` (completed in `#13303` @ `ad3e4736f652`): Sector V Ops `#25–#26B` — Heavy CKM `(|V_cb|, |V_ub|)`, `δ_CKM`, & Jarlskog `J_CP ≠ 0` from common-scale complex nearest-neighbor skew-Cayley `U_u† U_d ∈ SU(3)` with `θ̄_QCD = 0` (`QOU/StandardModel/ComplexSkewCayleyJarlskog.lean`);
- [x] `qou-w6s6` (completed in `#13305` @ `092a8a177b3f`): Sector V Op `#27` — Sub-eV neutrino splittings `(Δm²₃₁, Δm²₂₁)` & `U_PMNS` (`θ₁₂, θ₂₃, θ₁₃, δ_CP`) locking Majorana `M_R` strictly to `qou-w5e5`'s Weinberg `B - L` scale `M_R(q₀)` + `A₄ ⊂ Aut(Σ₄)` TBM frame dressed by `U_e†` (`QOU/StandardModel/BringA4SeesawPMNS.lean`).
