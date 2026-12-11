---
# qou-tnjl
$schema: bean/1.0.0
title: 'GAP: state Ram 1991 Thm 4.14 (Hecke Frobenius formula) in Lean; exponent illegible in OCR'
status: todo
type: task
created_at: 2026-11-29T10:14:01Z
updated_at: 2026-11-29T10:14:01Z
parent: qou-5tog
---

Cited result ram1991-frobenius-formula#theorem:4.14 (p. 475). STATE-ONLY, blocked on reading the PDF: the exponent of q in q_r(x;q) is illegible in OCR (q^{r-l(lambda)} passes the r=2 check but is unconfirmed), and Ram's normalisation (g_i-q)(g_i+1)=0 differs from the corpus sigma^2=(q-q^{-1})sigma+1, so a rescaling of seminormalRep is needed. Ingredients present: seminormalRep (SeminormalRep.lean:1726), schur (Bialternant.lean:155), MvPolynomial monomials. Proof needs quantum Schur-Weyl duality; out of reach.

Done on branch claude/cited-results-lean-2026-11-28 (commit 34813a2a0fe): DeltaLambdaRStarOrderBounds.lean:45 no longer attributes the Wenzl-Ocneanu weights to this theorem. Full triage: /mnt/project-files/cited-results-lean-2026-11-28/triage-group0.md section 11.
