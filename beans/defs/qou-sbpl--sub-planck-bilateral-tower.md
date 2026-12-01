---
# qou-sbpl
title: 'Sub-Planck bilateral tower: Doob walk, Martin boundary, gravity notes (from owner paste)'
status: todo
type: task
created_at: 2026-11-30T21:58:00Z
updated_at: 2026-11-30T21:58:00Z
parent: qou-dk7p
---

Source: owner paste 2026-11-30 ~21:55Z; claim register docs/external/2026-11-30-owner-paste-triage-steps-photon-charp.md rows P16-P22 (PR #10528). Verified: far commutation in H_Z(q); Doob weights p_up/p_down sum to 1 (Chebyshev). REFUTED: the paste's Borel-Cantelli step (p_down -> 1/(1+q^2) ~ 0.448, so down steps recur and K_d grows linearly), so 'Martin boundary = discrete Podles shells' is not established; cite Biane/Gorin exactly before any use. Hierarchy: dual nome e^{-pi^2/ln q0} = 8.318e-42 vs alpha_G off by 1.3-1.8x, numerology flag, no derivation. Nordstrom caution for any gravity block: scalar q(x) with conformally flat cones gives zero light bending; spin-2 needs anisotropic shear. Not started; needs an owner go.

## 2026-11-30 ~22:35Z — the paste's author concedes P18; corrected claim (unverified)
The 2-row TL walk on total spin j_d alone has a trivial one-point boundary (j_d/d → h/(2[2])). The claimed discrete boundary needs the Cartan weight m_d as well: r_d = j_d − m_d is said to converge a.s. to r_∞ ∈ ℕ, because flips of r carry probability ∝ q^{−2d}, which is summable. Cited: Biane (J. Funct. Anal. 1991); Gorin (Adv. Math. 2012, arXiv:1002.2684). Verify the exact theorem statements, and the arXiv id, from the sources (export.arxiv.org) before any use. Also noted: weight-1 functions (ln, arctan) are Hurwitz-integral, while weight-2 ones (Li₂, Ti₂) have 1/p poles; F3c's Lean ti2_not_integral is an instance.
