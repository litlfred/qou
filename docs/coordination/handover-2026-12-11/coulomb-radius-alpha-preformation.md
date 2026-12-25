---
thread: Derive the Coulomb radius and α preformation
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMV55e8SNScAzxkqEbwfPZKp
state: review_ready
updated: 2026-12-11T14:20Z
---
# Derive the Coulomb radius and α preformation

## Goal and state
Derive the nuclear radius coefficient c(A) shared by Coulomb and α decay, and the α preformation factor, with no fitting.
Merged: #11341 (one-radius probes, quasi-spin preformation ratios, capacity radius negative) and #11344 (production cell
c = q₀²). Law H (2026-12-05, other thread) explains the two lengths as two moments of one density, with surface width σ
anchored at c(3) = q₀². New today (#13432): σ is not derived from the bond-range class (best −31 %). The α radial ratio
closed the Po −0.21 dex only at the touching radius (a variant), and an out-of-sample Rn/Ra test then showed it overshoots (N2 failed). Quasi-spin alone fits Po/Rn/Ra steps within 0.21 dex.

## Open PRs and branches
- qou#13432 probes: law-H surface width from bond range (negative) and α radial ratio (touching-radius lead) — open, not merged
  reset; cd ~/space_cats/qou && git fetch && git switch claude/coulomb-alpha-diffuse-and-kappa-2026-12-11 && git pull

## Next derivation step
Explain why the N=126→128 step is Po-specific (−0.21 dex) while Rn/Ra fit quasi-spin alone; absolute κ still open. Then σ from a q-native surface (needs a radial-node rule for q-Bessel shells, #11336 D10).

## Waiting on Carl (cards and taps)
- PR #13432 keep-for-merge card cmsg_01CLiYvjTLE97k3bqmy2GDQML2kFeCaNefkNhSTk3NncoW — open.
- Earlier: Past taps: c = q₀² confirmed (cmsg_01CLiYvjTLE97k3bqmy2GDQMJcNmbfZWuGfSUc7ALsKiAh); wire c = q₀² into
  production (card cmsg_01CLiYvjTLE97k3bqmy2GDQMLDPTGFZSRsuJdLx6uir7H1, tapped 2026-12-04 16:06:34Z); allow arXiv (card
  cmsg_01CLiYvjTLE97k3bqmy2GDQMD2gGY37RFSuHEqthsLkveR, tapped 16:49:24Z). Environment "qou" (arxiv.org, export.arxiv.org)
  exists; Carl still has to select it in Project settings.

## Beans
- qou-usft Coulomb radius — open (σ anchor not derived)
- qou-q0gw α preformation — open (absolute κ not derived; radial ratio lead)
- qou-fcct one radius law — law H Reading

## Notes for the next session
Audits: docs/audits/2026-12-04-coulomb-alpha-one-radius-and-quasispin-preformation.md, 2026-12-05-one-radius-law-two-moments.md,
2026-12-11-surface-sigma-and-alpha-radial-ratio.md. Post-hoc √(σ_B1σ_B3) ≈ 0.639 is numerology; don't present it as a result.

## Update 2026-12-11 (Th test)
Preregistered Th test passed: quasi-spin ratio 5 gives +0.026 dex for 218Th/216Th (T1, T2 held). Residual over Po, Rn, Ra, Th: −0.209, −0.116, −0.031, +0.026 dex, monotone in Z. Next: derive that proton-number trend (pn correlation), absolute κ, σ. Audit §4 of docs/audits/2026-12-11-surface-sigma-and-alpha-radial-ratio.md.
