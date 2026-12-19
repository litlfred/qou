---
# qou-sz2a
$schema: bean/1.0.0
title: 'Explicit Spec(Z[1/S]), Spec(Z[q,q^-1]), (p,q-1) Habiro-prime intersection and Q^* adelic product bridge'
status: todo
type: task
priority: high
parent: qou-spz0
created_at: 2026-12-08T19:02:38Z
updated_at: 2026-12-19T14:40:00Z
---

Unify `AdelicSubstrate.lean`, `MotivicSubstrate.lean`, and `AdelicMassPlaces.lean` via `Localization.Away` for `S = empty`, `{3}` (`4_1`), and `{2,3,5}` (Bring's surface over `Z[1/30]`); prove `(p, q-1) = (Phi_{p^r}(q), p)` transverse Habiro-prime intersection and unconditional `ProductFormula` over `Q^*`.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: math: gist formalisation. Verdict: open; math, goes on theme card G. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-19 drain (thread "Close Lean backing gaps and formalise gists")

Habiro-prime part done on branch claude/project-thread-byavpu, file `QOU/Core/HabiroPrimeCyclotomicIdeal.lean` (sorry-free). The claimed equality (p, q-1) = (Phi_{p^r}(q), p) is FALSE in Z[q] unless p^r = 2: proved `span_p_cyclotomic_eq` ((p, Phi_{p^r}) = (p, (q-1)^{p^r - p^{r-1}})), `sub_one_not_mem_span_p_pow`, and `span_p_cyclotomic_eq_span_p_sub_one_iff` (equal iff p^r - p^{r-1} = 1, iff p = 2, r = 1). The two ideals have the same radical (p, q-1), so the intersection is not transverse once phi(p^r) >= 2; any prose that says transverse needs correcting. Still open: the Localization.Away unification of the three adelic files and the unconditional ProductFormula over Q^*. Stays todo.

## 2026-12-19 — bean hygiene (qou-w3yy)

Front matter carried `id: qou-sz2a`, which beans does not read, in place of the `# qou-sz2a` line; replaced (no other change).
