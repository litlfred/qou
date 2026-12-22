---
# qou-tjpl
$schema: bean/1.0.0
title: Formalise weibel1994 in Lean (prop:spectral-sequence-collapse, provedIn)
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - provedin-citation
created_at: 2026-12-11T14:40:00Z
updated_at: 2026-12-22T18:35:32Z
parent: qou-pcit
---

`prop:spectral-sequence-collapse` (`folio/quantum-observable-universe/mass-endomorphism/spectral-sequence-collapse.ts`) is provedIn **weibel1994**: §9.2 (HH^k(A, M) = 0 for k >= 1 on separable algebras), §9.1 (HH^0(A, A) = Z(A)), and §5.5 (bounded-filtration spectral-sequence limit page).

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- No lean.ref.
- Block caveat: The statement said the GB spectral sequence collapses at $E_1$, and the proof's practical consequence said all differentials vanish. Vanishing of $\mathrm{HH}^k$ for $k \geq 1$ only fixes the limit page ($E_\infty$ concentrated in total degree 0); it does not force $d_r = 0$. Also: the statement now requires $R$ a field with $H_n(R,q)$ semisimple and separable; the vanishing theorem is Hochschild's for separable algebras, not Whitehead's lemma; and the Lean docstring's `Σ w_λ = 1` was corrected to the classical weights only.

Beans the block already names: qou-6qbv (completed), qou-cq5g (completed); none of them is an open bean for this formalisation.

## Done when

Lean proves the statement weibel1994 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"): claimed. Hochschild vanishing in the coordinates of the filtered complex, combined with `gb_spectral_sequence_converges`.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"): Proved on local branch lane2-markov-weights: `QOU.BraidKnot.FirstPage.PermLength.hecke_limit_page`, standard axioms. The statement is corrected: total degree 0 is the graded centre, spread over (p,-p). Close when its PR merges. Patch in /mnt/project-files/limit-page-2026-12-22/.


## 2026-12-22, backlog lane 2 (evening)

PR 17382 merged into main at 2026-12-22T18:32:48Z (54dfa23a97). On main, `lean.ref` of prop:spectral-sequence-collapse is `QOU.BraidKnot.FirstPage.PermLength.hecke_limit_page`, validation leanok: sorry-free, axioms propext, Classical.choice, Quot.sound. Closed.
