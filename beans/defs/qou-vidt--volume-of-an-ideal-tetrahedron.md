---
# qou-vidt
$schema: bean/1.0.0
title: "Page: the volume of an ideal tetrahedron is the Bloch-Wigner function of its shape"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T14:25:00Z
updated_at: 2026-12-27T18:49:47Z
---

Milnor's volume formula is cited on about ten pages (`milnor1982`), and Lean on main proves it (`QOU.HyperbolicVolume.vol_idealTetrahedron`, `vol_idealTet`, `vol_idealTet_infty`, `vol_idealTet_le`, `vol_idealTet_eq_iff`, `vol_idealTet_eq_zero_of_det`). No page states it.

## Done when

- One page states and proves it: sum of Lobachevsky values, |D(cross-ratio)| for all vertices, zero for flat ones, the maximum v_3 at the regular one.
- The pages that cite Milnor for it link to that page.
- An agent other than the author reads and signs here. (Signed 2026-12-27.)
- The owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.

## Second reading, 2026-12-27 (thread "Prove cited formal-group results in Lean")

Read at 8d363308e8: the page, its proof page, the new Lean file with the definitions it uses, and the changes in the twelve linking pages. **Signed, no condition.** Text and Lean agree.

- **Steps 1 to 3.** Right, checked line by line: the integral over a period, the duplication formula with Λ(π/2) = 0, the affine form of the last condition, the density 1/(2(R² − |w−o|²)), the integral over F_θ with its two halves, and the sign when the centre lies outside the triangle.
- **Steps 4 and 5.** Right. The three arguments at 1/z are those at z̄ in another order. The inversion exchanges the first and the last coordinate of the vectors and multiplies the euclidean volume and t³ by the same factor. The cross-ratio comes out as stated, and it tends to the one for ∞ when d → ∞.
- **Steps 6 and 7.** Right. The equality case needs strict concavity on the open simplex only, which is what the linked theorem gives.
- **No circle.** Step 1 uses nothing from the paper. Kummer's identity uses step 1 and the law of sines, whose proof is elementary. The concavity theorem uses the derivative of Λ only. Step 7 uses these two. Nothing they use depends on steps 2 to 7.
- **Linking pages.** Each uses only what the theorem gives. The new first step of `gromov-thurston-volume-proof` is right; it uses item 4 for ideal simplices, and the next paragraph treats the others.

**Independent program.** For six random tetrahedra with four finite vertices I integrated dx dy dt/t³ over the set of the definition, by solving the linear system for the coefficients at 4 million random points w. All six agree with |D(z)| within about one standard error (for example 0.7752 ± 0.0013 and 0.77427). On a grid of shapes the largest value is 1.01491 near e^{iπ/3}, and Cl₂(π/3) = 1.01494.

**Lean:** the 693 project files behind `ideal_tetrahedron_volume` compiled at that commit: no errors, no `sorry`, only the three standard axioms.

Advice, not conditions.
1. `rivin-concavity-one-tetrahedron-proof` links to the new theorem, whose step 7 uses the concavity. Say there, as the proof of Kummer's identity does, that only step 1 is meant and that it does not use the concavity.
2. Step 1 states the Fourier series of −log|2 sin u| without a reason. One line would do: it is the real part of −log(1 − r e^{2iu}) for r → 1.
3. In item 3, "circle or line": say that a line contains ∞.

2026-12-27 15:10Z: the three suggestions are in (c2810739f7). The owner approved on a card at 15:05Z; PR 20827 is a draft until its checks pass.

Merged in #20827 on 2026-12-27 (18:49 UTC).
