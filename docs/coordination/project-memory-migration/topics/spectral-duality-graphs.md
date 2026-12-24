---
name: spectral-duality-graphs
description: 2026-12-05 spectral duality / peak spectra of interaction graphs; PR 11988, issue 11987
---
- Issue 11987, PR 11988. Lean MathlibExt/Electrical/WeightedK4Spectrum.lean (sorry-free): weighted K4 (opposite pairs a,b,c) spectrum 0, 2(b+c), 2(a+c), 2(a+b); tree count 2(a+b)(a+c)(b+c); dual eigenvalue λ*=λ/(product of other two); triangle charpoly t³-2S t²+3τ t.
- Hinge pleat (1,2,2) nonzero spectrum 4,6; fig-8 Tait multigraph (2,1,1): 3,5.
- Verdict: collider "peak spectrum" picture is analogy only (peaks = S-matrix poles; network impedance↔scattering is the real bridge). L_V, L_F only Hodge-complementary, not isospectral except self-dual K4.
- Tait-edge weight now DERIVED (PR 12022 merged): v=-q^s[2]_q, Q=[2]^2, Potts/Kauffman split; Goeritz weight s is the q=i (d=0) limit; fig-8 5, Borromean 16. Open: q=A^2 vs Hecke σ convention; electrical reading only at q=i.
- Response-matrix route: PR 12006 (braid-move poles, gluing law) merged; PR 12016 (exact FCC cluster energy forms, order line<square<tetra, Lean BorderedInverse) merged; d still underived (qou-mbfv). Option 3 (PR 12025): K4 colour tower is Hecke matrices, no linear solves, so Schur route n/a; streaming patch no longer applies to main.
- TRAP: running precision-gates.sh rewrites ~6 audit witnesses; do `git add` by explicit path, never `-A`, and `git checkout -- computations` after. It slipped into 12016 and 12025 (revert PR 12030). Mixed mpf/f64 gate (--strict, ~100 s alone) is red on main from probes/shell_coulomb_attribution/deformed_well_probe.py (sdx10, 15684e56c), not ours.
- Doc: docs/audits/2026-12-05-spectral-duality-interaction-graphs.md. precision-gates not run (no mpmath).
