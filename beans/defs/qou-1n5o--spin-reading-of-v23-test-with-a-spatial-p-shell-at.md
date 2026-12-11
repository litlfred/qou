---
# qou-1n5o
$schema: bean/1.0.0
title: 'Spin reading of V(2)^3: test with a spatial p-shell at A = 6, 8'
status: completed
type: task
created_at: 2026-12-03T22:43:42Z
updated_at: 2026-12-04T01:45:00Z
---

Alternative (option B) kept from owner card 2026-12-03 ~22:41Z, which chose A (record negative). The spin reading (audit docs/audits/2026-12-03-spin-reading-14c.md, PR #11125) gives 14N T=0 / 14C T=1 but on the site model spin x isospin the ground spin is S = A/2 at A = 6, 8 (comparison 6Li 1+, 8Be 0+). In the s-shell (A<=4) Pauli blocking prevents the alignment. Open: does a spatial s+p shell with full antisymmetry block it for A = 6, 8? Preregister first. Scope: Reading only; the size stays ~220x short (order h^3), so this cannot close gap A by itself. Not authorised to run without an owner ask.

## 2026-12-04 result (issue #11181, PR #11188)

Run on the user's "work the gaps" dispatch. 0p shell, full antisymmetry, contact force with the V(2)^3 weights; preregistered, 7/7 pass. Spin reading: 6Li (L,S,T)=(0,1,0), 8Be (0,0,0), 14N (0,1,0), 14C (0,0,1); T=|T_z| and S<=1 for A=5..16. The site-model alignment was an artefact: the shell blocks it. Flavour control keeps the wrong isospin sign. Size unchanged: 14N gap 0.019 MeV, 122x short of 2.313 (comparison). The question this bean asked is answered (yes, the shell blocks it). Still open elsewhere: gap A (an order-h^0 channel difference); whether the owner revisits the 2026-12-03 ruling. Audit docs/audits/2026-12-04-pshell-exchange-sign.md.
