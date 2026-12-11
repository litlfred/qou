---
# qou-tpjl
$schema: bean/1.0.0
title: Jacobi triple product in Lean from the finite Rothe identity (F13)
status: completed
type: task
created_at: 2026-11-30T19:15:00Z
updated_at: 2026-12-07T13:45:00Z
parent: qou-mfx2
---

Source: owner evening paste 2026-11-30, claim register docs/external/2026-11-30-owner-paste-triage-steps-photon-charp.md (branch claude/mtower-paste-triage-2026-11-30), row P8. F10f T1 checked E(x)E(1/x)(q^-2;q^-2)_inf = theta(x) numerically (1e-66); F13 has the finite Rothe identity in Lean. First find the current Lean status of the triple product (paste says 'still a named hypothesis'; verify). Then prove it coefficientwise in Z[[p]][x,x^-1] by stabilisation, no Coev.

## 2026-12-07 — completed (thread "Fix the mass formula", https://claude.ai/code/session_01Qmmkt68amx48GFd2QTgNiV)

The work landed on main in PR #10870 (ef0d0df727, 2026-12-02): MathlibExt/JacobiTripleProduct.lean proves formal_jacobi_triple_product_symmetric in (R[x,x⁻¹])[[u]] and formal_jacobi_triple_product_gw over any CommRing R by bilateral Rothe stabilisation, with no sorry and no custom axiom; blocks mtower-jacobi-triple-product-rothe(.md, -proof.md). The bean was not closed at merge.
