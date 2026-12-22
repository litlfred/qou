---
# qou-nqnx
$schema: bean/1.0.0
title: 'Lead tracker: basis-free confinement level, ribbon twist jets, braided Cartan (PR 13853)'
status: in-progress
type: epic
priority: normal
created_at: 2026-12-12T16:24:24Z
updated_at: 2026-12-22T11:20:23Z
parent: qou-0uga
---

Tracker for the leads from thread 'Categorify GS confinement level without R'. Table lives in docs/audits/2026-12-12-basis-free-confinement-level-literature-and-statement.md §15. PR https://github.com/litlfred/qou/pull/13853, issue #13852. Update rows as results land.

2026-12-12: row 18 added. J^l vs I-adic is ill-posed at generic q (semisimple: I^2=I); well-posed variants listed in audit 15.1.

2026-12-12: row 18 negative. I-adic image of P_n in H_n(e^h): a_k=1,3,3,3.. (n=3), 1,6,12,12.. (n=4); not the Coxeter length series. Audit 15.2.

2026-12-12: row 3 kink lemma, positive half PROVED (T0KinkLemma, f8c457016, sorry-free). Negative curl open. Row 1/N30: Schur gives scalar twist only; value q^(8/3) for sl3 colour fundamental needs sl3 Casimir (PR 13751 has generators only).

2026-12-12: dual-cone candidate invariances proved (T2ConeInvariance, audit 15.4). Canonicity of Frobenius rows still open.

2026-12-12: rows order-independent n=3,4 (audit 15.5); Tor n=5 as predicted (15.6); associator parameter table from Brown (15.7), correction degree 3 not 4.

2026-12-12 N30: eightfold thread (PR 13751) proved classical sl3 Casimir 3C=8 on the fundamental; no quadratic q-Casimir found in U_q(sl3) (unverified); theta_W = q^(8/3) = t^8 (t^3=q) needs a fractional K exponent, i.e. adjoining t. So ColourTwistValue stays Conditional; the value must come from the weight formula q^(lambda,lambda+2rho) via the twist, not a quadratic q-Casimir.

N30 weight-formula route: T2WeightFormulaTwist.lean proved reduction; only θ_W=t^8 assumed (audit 15.8).

Jet orders 0-3 of axioms: T3JetOrderAxioms.lean, audit 16. Open: Haar order-by-order, measurability, volume.

N30: eightfold q-Casimir central but eigenvalue != q^(8/3); twist = u-element/ribbon, not discharged (audit 15.8a).

N30: eightfold PR 13751 UqSl3DrinfeldU.lean reports quantum partial trace of normalised Jimbo braiding on W⊗W = t^8 = q^(8/3) (t^3=q), explicit ribbon scalar, convention-dependent. Not yet verified or wired by this thread; WeightTwist can cite it once 13751 merges.

QUEUED (N-table thread request 21:40Z): concrete instance of TLRigid (PR 13920, T2TLRigid/T2TLFusionPieri) for U_q(sl2) fundamental at generic q: one algebra with TL tower, JW projectors p k = P_k⊗1, pm k = P_{k-1}, Wenzl recursion, PieriLink with unit c k; projectors nonzero at generic q; abstract/Module.End presentation (no Matrix, T4 ratchet). Not started; waits for 13920 merge.

2026-12-12: T2TLCategoryAlgebra.lean (PR 13910): PieriLinkCat/TLRigidCat over TL category algebra with local units; MvN, trace step, loop relation re-derived; Conditional, no instance. Open: non-vanishing model; port fusionRank lemmas.
