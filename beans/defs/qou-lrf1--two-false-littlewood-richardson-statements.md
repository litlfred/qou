---
# qou-lrf1
$schema: bean/1.0.0
title: Correct two false Littlewood-Richardson statements, and settle n = 2 in the neutrality conjecture
status: completed
type: task
priority: normal
parent: qou-59vq
created_at: 2026-12-23T08:55:00Z
updated_at: 2026-12-24T14:54:24Z
---

Left over from qou-hcl7.

- `crystal-r-matrix-sub-lemma`: corrected on main by another change (seen 2026-12-23).
- `observations/diagrammatic-double-magic-lr-fusion-context.md`: content sums are not additive along fusion, and a product of self-conjugate partitions has other terms too: (1)(1) = (2) + (1,1), content sums 1 and -1.
- `mass-endomorphism/categorical-neutrality-saturated-shells`: no partition of 2 has content sum zero, so at n = 2 the conjecture forces Phi_2 = 0. Whether 2 stays in its range is the owner's decision.
- 2026-12-23: owner tapped "Move it out, merge when green". The conjecture, its context page and its dependants moved to fsh-guts in PR 18195 (issue 18194), so the second item goes with them.
- `observations/double-magic-delta-i-bound`: false as written for 48Ni (Z = 28, N = 20, delta i = -1), and possibly other proton-rich nuclei. The Lean class uses |delta i| <= 1. Owner's decision.
- 2026-12-23: owner tapped "Correct both, merge when green". PR 18233 (issue 18228): neutrality starts at n = 8; the shell-index bound uses {-1, 0, 1} and lists 48Ni.
- Still unsupported: `homological-shell-condensation-interpretation` says that a proof of either shell conjecture implies the other under the aether axioms. No proof is given.

## Done when

The statements are corrected on main (needs the owner's card).

2026-12-23 13:41Z: PRs 18195 and 18233 merged. Left: the unproved equivalence on the homological page.

2026-12-23: owner tapped "Correct pages, retire empty Lean". PR 18361 (issue 18357) corrects the shell-condensation pages and retires ShellCondensationConjecture.
Still to check: `mass-endomorphism/categorical-neutrality-saturated-shells-interpretation` says that numerical verification at k = 3..10 confirms the shell pattern at n = 8, but Phi_n is not defined in the corpus (class note, bean qou-dx7g). Also `predicted-spectra/hopf-link-non-magic`, which sorts magic and non-magic nuclei by E_infinity slots.

2026-12-24: PR #18562 merged; it corrects the two pages listed under "Still to check". PR #18361 is still open.

## Closed 2026-12-24T14:54:24Z (post-merge bean hygiene pass #4, qou-bstl)

Completed via merged PRs #18195, #18233, #18562, and final PR #18361 (`ae665d8871`, merged 2026-12-24T14:23:25Z): all listed pages corrected and empty `ShellCondensationConjecture` retired on `origin/main`.
