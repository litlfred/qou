---
name: network-dispersal-beta-decay
description: 2026-12-03 network-dispersal/threshold β-decay test (PR #10926): dispersal alone 21.5 orders short; weak link closes it
metadata:
  type: project
  modified: 2026-12-03T13:26:14.259Z
---
- Owner idea (2026-12-03): energy disperses through a graph and decays once a threshold is crossed.
- PR #10926 (probe computations/qbeta/qbeta_network_dispersal_threshold_probe.py): KMS Metropolis chain on {0,1}^9. Max first-passage time 1567.6 ħ/Λ, 21.5 orders of magnitude short of τ_n.
- Pre-registered weak-link test, leak rate Γ = 1/τ_n_bare (corpus, 959.71 s):
  - A (leak open from every configuration) reproduces τ exactly, so the network adds nothing;
  - B (leak open only at the threshold state u=0) is 1/π(u=0) = 1375× too long.
- The 1e24 is the weak coupling: (G_F m_e²)⁻² ≈ 1e23. Internal attraction sets Q and binding, not the wait.
- Open: which internal configurations couple to the leptons must give the (1+3g_A²) structure.
- PR #10901: accuracy row says C9-F/C9-H are "reduced to two premises" (vacuum Ω, Born-normalised lepton state). C9-Λ is owned by the dedicated thread "Derive C9-Λ energy scale".
Related: [[nine-strand-qbeta-amplitude]]
