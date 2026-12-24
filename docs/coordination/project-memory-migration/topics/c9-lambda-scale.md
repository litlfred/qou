---
name: c9-lambda-scale
description: 2026-12-03 C9-Λ (Λ=8G·m_e) worked: no forcing principle; one-temperature E₀ gives +11.7/+12.8%; PR #10922
metadata:
  type: project
  modified: 2026-12-03T23:30:00Z
---
- C9-Λ ⇔ Λ/m_e = 8G (7.3277); exact needs 7.3365 (ε_K/m_e = 0.7655).
- Preregistered (commit d4695b0ec) candidates: one-temperature E₀ +11.7/+12.8% (only forcing one → refutes 8G at scope a, given C9-F/H); S₃ q-volume −16.6/−3.9/+14.1% by normalisation; m_e Vol/ℏ_q² ×100; quantum pressure deg−d_X dimensionless, doesn't fix Λ.
- PR #10922 (branch claude/project-thread-uas2tq), docs only + probe; merge on tap. See [[nine-strand-qbeta-amplitude]].
- Round 2 (thread cmsg_011bkBLBMGfXd4kzKFRJBWKu9yybf7WfeSDWLdHP72s5wQ, PR #11124, branch claude/project-thread-cy5yaz): Lean NineStrandC9LambdaAnchor (anchor ⇒ Q/m_e = −2 ln q/ln Z_X; two anchors ⇒ equal logs; class NineStrandElectronAnchor C9-Λe, no instance). Electron anchor tr_D(σ1σ2σ1) −63.1%; vs E₀ ×3 disagree. Readings: 2π −14%, Hagedorn −84/−88%, no running coupling. Post-hoc β₀=12/5, g=h +0.0185% = coincidence (~8%), not proposed. Round 3 (B, core weight-space trace /3 = q³/3): −82.6 %, −84.7 % with q⁻¹. One temperature + CAL-1 excluded in every reading. Card answered B 2026-12-03 22:40Z: row rescored on ruled unit (−63.10 %), 8G backup; commit 8dfbcddac.
- CORRECTION: the electron anchor is not new; cal1_unique (PR #9718) derives it and the owner wired it 2026-11-27 (unit m_e/(−ln τ_e)=2.707 m_e). Ruled reading gives Q_β −63.1 %. Owner ruling 2026-12-03 "look lit first (always)" added to owner-rulings.md and evidence-gathering skill §0.
- Round 4 (commit 47a2fde93): transmutation readings (Efimov q-ladder 19.10 rungs, XXZ 47.3 vs 1.99) not integer; two-temp D1 = E₀ round 1; D2 circular. C = 4th calibration, D needs a core clock. Post-hoc Λ≈unit² (−0.10 %) not proposed.
- 8G question (commit d68a3e9bb): 8G = Vol(Borromean) = 2 ideal octahedra×4G (Thurston); Λ=m_e·8G not forced; no state with weight exp(−1/8G) (1520 cands, nearest tr_D(σ1⁻⁴) −1.1 %); coincidence p≈0.2–2 %.
- Round 6 (option A "derive the release rule", commit f42a8cde3): Wenzl 1988 (3.1) Markov multiplicativity forces R1 (−63.1 %); one charge-resolved functional forces R2 (+178.5 %); 7 unforced rules miss (+57.7 % to +268.5 %). Lean NineStrandReleaseRule (release_of_split_trace, release_eq_iff_shift). Needed shift = 0.2611 of R2's, post hoc only. Gap is in scale or core, not lepton bookkeeping.
- Round 7 (PR #11155, commit 515e85452+): pivot K^{±1} forces the core q² (Lean kWeight_unique). The one consistent functional R2 has no 2 ln q (release Λ·ln(t_L/t_Ω) = 1.5751Λ), so the gap is all in Λ (needs 0.972 m_e). Λ=m_e×R2 +2.88 % was seen while drafting (post hoc); 2 of 36 cells within 3 % ≈ chance (38 %). Readings only.
- Round 8 (d0b552100): R2 anchors. Electron charge sector u=1 per dim → Λ/m_e 1.273, +30.96 % (best principled). Normalised quantum trace of σ1σ2σ1 = τ_e exactly (independent route to ruled unit). Electron sector traces equal for all u. t_Ω anchor +4.29 % post hoc. Lean r2_anchor_release_ratio.
- Rounds 9–12 (PRs 11165–11167, 11749): tower limit +171 %; stat-dim clock best −26 %; entropy best −24 %; same-functional anchor: R1 forces Q_β=m_e, R2 degenerate. Post hoc only: ln3 −6.35 %, ln[3]_q −7.6 % (not proposed). Targets: R2 Λ=0.972 m_e (D 2.80), R1 7.3365 m_e (D 1.146).
