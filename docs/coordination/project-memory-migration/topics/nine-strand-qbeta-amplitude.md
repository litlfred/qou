---
name: nine-strand-qbeta-amplitude
description: 2026-12-02 9-strand Q_β KMS amplitude: PR #10848 / issue #10846, C9-F narrowed (uniform K-weight cancels q²), C9-H/C9-Λ open
metadata:
  type: project
  modified: 2026-12-03T11:30:00Z
---
- Owner 2026-12-02: "promote 9 strand w/ conjectures", "work conjectures"; card: PR, score beside T³ split.
- Branch claude/project-thread-096pzr, PR #10848, commits e8bd7133b, 9978e6da5, 0db31d918. Files: QOU/Nuclear/NineStrandBetaAmplitude.lean, Transcendental/.../NineStrandBetaAmplitudeReal.lean, computations/qbeta/qbeta_nine_strand_kms_amplitude_probe.py, audit docs/audits/2026-12-02-nine-strand-qbeta-amplitude.md.
- Release 2Λ ln q₀, Λ=8G·m_e → Q_β 0.7814 MeV (−0.119 %). Conditional on C9-F, C9-H, C9-Λ.
- C9-F worked 2026-12-02: uniform K-weighting cancels quark q² (Lean uniform_release_eq_lepton_ratio); release = Λ ln(t_L/t_Ω) = 1.5751Λ → 5.90 MeV (+654 %). So 0.7814 needs the lepton sector traced without K-weight (underived). C9-F narrowed, open.
- PR #10848 MERGED 2026-12-02 (owner tap). Round 2 on branch claude/nine-strand-conjectures-2026-12-02 (a4724cd9f, no PR yet, card pending): C9-H iff γγ sector massless pre-split; R1 = LeptonClosure postulate; closure of V0²V1 not split (lk=1) → R1 + closure-invariant rest energy refutes C9-H (Q_β 0.2704 log reading).
- Accuracy thread (#10847) owns the scorecard row and republish; told to label the row conditional.
- Side idea (not started): Lawvere/Stern–Brocot/Eudoxus cuts.
- 2026-12-03 check of merged PR #10880 (claims C9-F/C9-H discharged): NOT discharged. bflp theorem assumes NineStrandEnergyBalance with E_Ω=0 (= C9-H); stinespring theorem swaps Ω to identity 1₆ (model change); W_L proved non-isometric so Z_L=1 is a normalisation; C9-F grades leptons by lepton number vs quarks by up-count. C9-Λ still open (E₀ gives +11.7/+12.8 %). Report /mnt/project-files/nine-strand-c9/2026-12-03-c9h-verification.md; issue #10846 comment. ACCURACY.md row 228 wording 'discharged' unsupported; fix awaits owner.
