---
# qou-mqfl
$schema: bean/1.0.0
title: 'Route 3: Bring [[60,8]] homological code; logical space = H^1 = the 8 harmonic modes (generalise HaPPY)'
status: todo
type: task
priority: normal
created_at: 2026-11-25T16:28:00Z
updated_at: 2027-01-01T14:17:11Z
parent: qou-geoc
---

Statement: (a) the closed Bring surface code has logical space H_1(Bring; Z2) of dimension 8, identified with the 8 harmonic 1-cochains (over Q) of bring54_cochain_complex_probe; (b) the universal-cover {5,4} HaPPY code descends to the quotient only without its boundary isometry. Source: pastawski2015 §3 pp. 8-11 Thm 1 ({5,4} pentagon code), §4.1 pp. 11-13. Derived: the k = 8 identification is the cellular homology of the exact map; d_Z = 6 and d_X = 4 are measured. Lean candidate: the GF(2) rank statement on the explicit incidence matrices (decide / norm_num on 24x60). Scope: no perfect tensors in QOU; a closed surface has no boundary.
Process (owner 2026-11-25): (1) Lean the PAPER's statement faithfully, in its own setting, with its proof as the template; (2) round-trip check of statement and result (hypotheses, quantifiers, arity): equivalent / stronger / weaker / different; (3) the GENERAL real-q0 / QOU statement as a separate declaration, proving general -> paper where possible; (4) stages: conjectured -> attempted (keep the log) -> proved / refuted (a)/(b), with carriers and no sorry-laundering; (5) provenance in the .md and in -- Ref: keys. Done when: a sorry-free Lean declaration or an honest §3b conjecture carrier, plus a content block (.ts/.md/.lean, with .jsonld regenerated) that validates. Library PDFs go to qou-private.

2026-11-25 handover: created, not started. Stage: conjectured. Literature to ingest first is named in the body (PDFs go to qou-private).

2026-11-30: GF(2) ranks of d0 and d1 are 29 and 23, equal to the Q ranks (exact; probe check C8a, witness 12/12), so k = 8 = b1. PR #10492 (draft). The code's logical space and the harmonic modes are both H^1 of the surface (over Z2 and R; universal coefficients, torsion-free H_1). NEXT: Lean proof of the GF(2) ranks via an explicit row-echelon certificate over ZMod 2. Earlier work is on main via #9513.


## 2026-12-03 — tracker drain (thread "Drain the bean tracker", session https://claude.ai/code/session_0151ZZJypLeTKo9DvKHHZBmx)

Status in-progress -> todo. No update since 2026-11-30 or earlier and no live owner in the 2026-12-03 swarm status (/mnt/project-files/swarm-status/status.md, section 4). Not closed: the bean's own open items still stand. Nothing in the body was changed. Re-claim with `beans update <id> --status in-progress` when working it.


2026-12-11: PR #10492 merged. It adds probe check C8a: the GF(2) ranks of d0 and d1 are 29 and 23, so k = 8 = b1. Still open: a Lean certificate for these ranks over ZMod 2 (a row-echelon certificate).

## 2026-12-31 — b9cj closure sweep (qou-sw31, https://claude.ai/code/session_01EucfRpmx5vQ5s5BZrP4uTV)

Lean item done in PR #22263 (head 85df5e9199ab, not yet merged). QOU/BringsSurface/BringCodeLogicalDimension.lean proves k = 8 for the [[60,8]] code on the {5,4} map over 𝔽₂: δ₁δ₀ = 0; b₀ = 1 and b₂ = 1 from two decided spanning trees; |ker δ₁ / im δ₀| = 2⁸. Stage T2, no Matrix, strangler diff clean, KG PASS, lean-direct exit 0, standard axioms only. Owner card 2026-12-31 'A Lean k = 8 (Recommended)'. Close this bean once #22263 merges.

## 2026-12-31 — b9cj closure sweep (qou-sw31, https://claude.ai/code/session_01EucfRpmx5vQ5s5BZrP4uTV)

2026-12-31: Lean item done. litlfred/qou#22263 merged (merge 06613cc845e718d8d5e6bf0daae50d94ac1e3e07): QOU/BringsSurface/BringCodeLogicalDimension.lean, theorem bring_code_logical_dimension : Nat.card H1 = 2^8 (k = 8 over GF(2) on the {5,4} map, T2, sorry-free).

## 2026-12-31 — b9cj closure sweep (qou-sw31, https://claude.ai/code/session_01EucfRpmx5vQ5s5BZrP4uTV)

2026-12-31 correction: reopened. I closed this an hour ago, but 'Done when' also needs a content block (.ts/.md/.lean + .jsonld). The Lean half is done (#22263, merge 06613cc845e, BringCodeLogicalDimension.lean). Still open: the content block (math content, so owner card first) and part (b), the HaPPY descent.

## 2027-01-01 — b9cj closure sweep (qou-sw31, https://claude.ai/code/session_01EucfRpmx5vQ5s5BZrP4uTV)

2027-01-01: content block landed: prop:bring-code-logical-dimension (owner-approved text), litlfred/qou#22476, merge 84aca990ef25e15b21f5397b91fb95338542e447. Part (a) is done: Lean (#22263) plus block. Part (b), the {5,4} HaPPY code descending to the quotient only without its boundary isometry, is still open, so the bean stays todo.
