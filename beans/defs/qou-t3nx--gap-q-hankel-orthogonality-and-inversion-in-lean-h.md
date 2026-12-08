---
# qou-t3nx
$schema: bean/1.0.0
title: 'GAP: q-Hankel orthogonality and inversion in Lean (Hahn-Exton, base p^2, p = 1/q0)'
status: completed
type: task
priority: normal
created_at: 2026-11-27T21:59:36Z
updated_at: 2026-11-29T10:35:25Z
parent: qou-rtxm
---

Thread 'Audit the q-Bessel special-function dictionary' 2026-11-27. The Coulomb shape factor f = 0.520011 (PR #9665) rests on q-Hankel orthogonality on p^Z checked numerically only. State the base p^2 explicitly against the sphere side's q^2 Haar convention.



2026-11-27: Algebraic half proved, sorry-free, in PR #9796 (QOU/Nuclear/QHankelGreenIdentity.lean). The Hahn-Exton formal q-difference equation, its symmetric lattice form t(F_{k+1}+F_{k-1})-(1+t^2)F_k = -Q^k F_k with weight Q^k = p^{2k}, the discrete Green identity, and (Q^n - Q^m)*window sum = boundary Casoratians. Base: Q = p^2 = q0^-2, the inverse of the sphere side's q^2. Still OPEN, so the bean stays open: the boundary Casoratians tend to 0 at +-infinity (orthogonality), the normalisation, and inversion. All three are analytic and go in QOU/Transcendental/.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.



## 2026-11-29 — closed after merge of #10284 (Stability drain check)
QHankelOrthogonalityAndInversionReal.lean: orthogonality, unit normalisation, inversion+Plancherel, base p^2 vs q^2 (0<p<1, 0<t<=1). Checked on main by reading files (sorry/admit/axiom grep clean); not compiled in this check. Session: https://claude.ai/code/session_01Qmmkt8PtLJPsYmWHkqQQp4
