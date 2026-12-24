---
# qou-1tp7
$schema: bean/1.0.0
title: 'chi-minus-six-chain: steps 4 and 5 do not follow as written'
status: completed
type: bug
priority: normal
tags:
    - proof-gap
created_at: 2026-12-22T15:58:04Z
updated_at: 2026-12-22T22:27:00Z
parent: qou-rtxm
---

folio/quantum-observable-universe/brings-surface/chi-minus-six-chain.md. Found while correcting item 3 of thm:qu-to-qou.

* Step 4 says nontrivial obstructions need H²(M₀, ℂ^*) ≠ 0, "which requires g ≥ 1". False: for constant coefficients H²(S², ℂ^*) = ℂ^*, and for μₙ the group is ℤ/n at every genus. The Hopf bundle has nonzero obstructions at genus 0.
* Step 5 infers |χ| = 6 from six branch points of a degree-2 quotient of genus 1. Riemann–Hurwitz there reads −6 = 2·0 − 6, so it is consistent with Bring's curve, but it assumes the curve, so it does not derive χ = −6.

## Done when

The block states which steps are assumptions, or gives an argument for them. Content change: needs the owner's approval.

- 2026-12-22 claimed by thread "Work the backlog, lane 3 of 3 (evening)": drafting the corrected steps for an owner card.

- 2026-12-22 (lane 3): corrected text drafted on a local branch (`chain-local`, patch /mnt/project-files/backlog-lanes-2026-12-22-lane3/chi-chain.patch): Step 4 says the obstructions exclude only g = 1; Step 5 takes the genus from the S5 base symmetry (owner ruling 2026-12-03) plus least genus, with the Lean bound g >= 4. Owner card out.

- 2026-12-22T22:19:36Z: merged in PR #17443 (38b616907a). Closed by thread "Work the backlog, lane 3 of 3 (evening)".
