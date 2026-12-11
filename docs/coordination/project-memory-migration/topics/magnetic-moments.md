---
name: magnetic-moments
description: 2026-12-03 magnetic-moment work: PR #10951 (ready, not merged); shared-G negative; rank-projection, strand mass, lepton g follow-ups
metadata:
  type: project
  modified: 2026-12-03T15:00:00Z
---
Thread "Define magnetic moments, find accuracy gaps" (2026-12-03). Issue #10950, PR #10951 (branch claude/project-thread-e35kzd), marked ready 2026-12-03; merge only on user tap.
- Added: Lean NucleonMagneticMoment.lean (both_close_iff; class SharedSpinIsospinElement, no instance); 4 eightfold-way blocks; Conditional ACCURACY row mu_p/mu_n = -1.49292 (user tapped "Conditional row").
- Negative: shared G cannot close ratio and g_A (needs magnetic/axial factor 1.05223, not searched).
- User said "All" to follow-ups: (A) rank-one q-adjoint projection, pre-registered: no closure; S'=0.896 not spin-odd; secondary arm ratio -0.22% is post-hoc, not selected (g_A -5.2%). (B) no derived m_p/m_q in corpus (only hard-coded 311.10/312.39 MeV). (C) LeptonPhotonResponse.lean: trace response to photon affine, phi01 coeff tr(e s0 s1^-1); no g read off, normalising channel is an open choice for the author.
Related: q-CG PRs #10904, #10937.
- #10951 MERGED 2026-12-03 (merge commit, user tap; rebase blocked by sync merges, force-push denied).
- PR #10977 (open): lepton charge channel via centre projection of H_n(q). Electron n=3: vertex F2=0 all q; muon/tau n=3 vertex F2 ∝ q^6−1 (post-hoc); n=4 vertex a(1)=±3/5 → centre split not tower-stable, no assignment. Suggested next: whole-tower magnetic/axial split.
- 2026-12-03: PR #10982 (generator emits mu_p/mu_n row, witness magnetic-moment-definition.witness.json; status mu_p_mu_n in scorecard_epistemic_status.py) handed to merge thread.
- Test D (mirror covariance) zero on p; test E (chiral Ř⊗Ř, 3 strands): G_A'=0.7905, g_A −53%, no classical limit (G→7/9 as q→1). Both on #10977.
- #10977 rebase-merged (b40b080). Test F (braid mixing, issue #10993, PR #10994 open): axial = isovector magnetic matrix; no N–Δ, no 1st-order exchange; only a vector/axial strand distinction could split rows (needs author consent; card posted).
- 2026-12-03: PR #10999 (issue #10998). Test G: edge changes C1-C5 cannot separate g_A from mu ratio (A == M_V on 3 strands). H provisional: magnetic-only exchange current M_V + kappa*1/2 sum[X,[X,M_V]] needs kappa=0.750093 at q0; kappa free; post-hoc near 3/4 and d, NOT adopted.
- 2026-12-03: #10999 merged on tap. PR #11004 (issue #11003) kappa derivation I: BCH-of-log route fails (-8pi^2/3 at q=1). Full chiral conjugation (kappa=1) shift = <E> exactly, gives mu_p/mu_n -0.43% -- a READING, not derivation (needs proof vector current conjugated by one crossing, axial not). #10994 witnesses stamped (c3056be65) for merge thread.
