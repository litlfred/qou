# Results: a feasible set where q² + 1 separates (issue #21641, bean qou-0fgy)

Preregistration: `PREREGISTRATION.md`, committed before the first run. Producer:
`phi4_separation_probe.py`. Witness: `phi4-separation.witness.json`. Exact integers; run time 0.8 s.

## Outcome: no test available in this family

| set | size | selected (fewest crossings) | ∞ | Φ₄: actions, selected | Φ₄ status | Φ₈ |
|---|---|---|---|---|---|---|
| S(3,1) | 54 | σ₁σ₂, σ₂σ₁ | holds | {2}, uninformative | — | uninformative |
| S(3,2) | 170 | σ₁, σ₂ | holds | {1, 2}, selected at 1 | cone undetermined | disagrees |
| S(3,3) | 30 | σ₁², σ₂² | holds | {1, 2}, selected at 1 | cancelling | disagrees |
| S(4,1) | 86 | four 3-crossing words | holds | {3}, uninformative | — | uninformative |
| S(4,2) | 70 | four 2-crossing words | holds | {2, 3}, selected at 2 | cancelling | disagrees |
| S(4,3) | 187 | σ₁, σ₂, σ₃ | holds | {1, 2, 3}, selected at 1 | cone undetermined | disagrees |
| S(4,4) | 20 | σ₁², σ₂², σ₃² | holds | {1, 2}, selected at 1 | cancelling | disagrees |

Φ₄ separates on 5 of the 7 sets. On each of those 5, the selected words attain the minimum action
there, so the numbers agree with the conjecture. But Φ₄ is never non-cancelling, so per the
preregistration T2 has no test: **no test available**, not a pass. All other Φ_n (n ≤ 12) are
uninformative on every set.

## Why Φ₄ cannot be a test here (checked after the run, not preregistered)

The two "cone undetermined" cells are in fact cancelling under any cone. Take each initial coefficient
in ℚ(i) and divide it by the first one. On all seven sets, every quotient is a nonzero rational, and
both signs occur. Suppose a cone contains u·a and −u·b with a, b positive rationals. Adding the first
element nb times and the second na times (with n making both counts integers) gives 0, so no cone can
contain both. Hence Φ₄ cancels on every separating set in this family, whatever cone is chosen. The
preregistered criterion only said "rational and of one sign", which was coarser than this.

## Pattern at Φ₈ (descriptive)

Φ₈ separates on the same 5 sets, and on all 5 the selected words do **not** attain the minimum. The
same happened for the gluon set in the first run. Φ₈ is cone undetermined everywhere, so this is not a
counterexample. Still, it is consistent: wherever Φ₈ separates, it goes against fewest crossings.

## Scope

Scope (a): this constructed family of positive 3- and 4-braid sets. The restated conjecture is
untouched, because no set here has a non-cancelling cyclotomic place where words differ.
