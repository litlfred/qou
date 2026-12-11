---
name: shell-knot-and-dirac-ls
description: 2026-12-05 shell-gap knot tests and Dirac l.s two-field; premise (q0-1)/2 is half of kappa=q-1; PR 12145, issue 12124
metadata:
  type: project
---
- PR 12145 (closes 12124), beans qou-jn4w, qou-brng; thread "Derive nuclear shell gaps at N=50, 82, 126". Probes under computations/probes/{shell_knot_volume,shell_knot_per_edge_row,shell_knot_uncapped,dirac_ls_reduction_factor,two_field_dirac_ls,factor_half_candidates}; 4 audits docs/audits/2026-12-05-*. Scope (a), nothing wired; handed to merge steward.
- Fold-chain knot volume, contact-gain edge-row rules (capped saturates: 377/384 gains capped; uncapped 1/8 vs control 4/8): no knot marks closures. Production tet weight has no volume.
- Dirac oscillator exact (sympy): l.s/hbarOmega = -2 independent of q. Corpus two-field operator (well separate from Reeb cross term) gives kappa = q-1 = 0.110 kinetic-normalized, q^-2(q-1) = 0.0893 raw; premise (q0-1)/2 = 0.055 is exactly half. Factor 2 underived: one-orientation Reeb non-Hermitian; averaging gives 0/l-dependent; Hermitian symmetrization hits by construction (b -> b/2).
- Owner 20:46Z: the 1/2 is a reading choice; asked to consolidate. Coordinator asked to route four choices (orientation weight 1 vs 1/2, normalization, shared well scale, radial D=-(q-1)/4) to "Consolidate named choices".
- RMF kappa, mu numbers are in nucl-th/0502014 Fig 6 only.
- 2026-12-05 evening, owner asked if forward-only time orientation explains the 1/2: time-step average (7 candidates) only matches by construction; reading-3 2-dim block traces identical forward vs reversed; knot-operator ILP on H3/H4/H5 (all two-row blocks, lengths 2-4) REFUTES forward-only (backward letters strictly cheaper). Cheap-backward = trace asymmetry at z_D (bar-symmetrised cost ties them) but mixed words still beat forward-only. Probes forward_only_reading3/, audits forward-only-*.md, PR 12145 parts 6-7. H3 has no 3-dim block; (1^3) y=0. Corpus ILP has no contact/port term.
- PR 12145 MERGED 2026-12-05 21:08Z (parts 8-10 included): Thomas half is inside the exact Dirac reduction (vector k/4m^2), tensor/Reeb coupling gives -f with no 1/2 (thomas_half_dirac); real q != 1 gives an arrow, cost gap linear in h=q-1/q, sign fixed by sign(h), backward cheaper, but not a unique selector; odd/even = tanh(lambda/2) and premise = tanh(lambda/2)(q+1)/2 exactly (q_arrow_half). The 1/2 stays an underived reading choice; tanh(lambda/2)=0.0521 is a named alternative. Lit: no one-sided nuclear spin-orbit found (only PT Rashba 1509.07500).
