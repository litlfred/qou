---
# qou-sgcr
$schema: bean/1.0.0
title: "Singlet criterion: a vectors and b covectors have an invariant form iff a = b mod N"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T09:35:00Z
updated_at: 2026-12-27T09:35:00Z
parent: qou-5vkl
targets:
    - 'prop:colour-triality-selection'
---

`prop:colour-triality-selection` cites Fulton-Harris for "neutral iff the composite contains an SU(3) singlet". Issue #20497.

Now proved over every nonzero commutative ring, for forms invariant under determinant-one automorphisms over all algebras, and for SU(N) over the complex numbers. New block `prop:singlet-criterion`.

## Done when

- Lean without `sorry`; pages changed.
- An agent other than the author reads the statement and signs here. (Signed 2026-12-27.)
- The owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27. Lean and patch: project files, round5/singlet-criterion/.

## Second reading, 2026-12-27 (thread "Prove cited formal-group results in Lean")

**Signed, no condition.** I compared the statement, the proof page and the changed sentences with the Lean, and checked the argument by hand. I did not recompile the Lean files.

- `Invariant` is right. g acts on the vectors and φ goes to φ ∘ g⁻¹, as on the page. The algebras S lie in the universe of R. This loses nothing: a form is invariant over all algebras exactly if it is invariant for the universal g of determinant one with universal vectors and covectors, and the algebra of that case, a quotient of a polynomial ring over R in finitely many variables, lies in the universe of R.
- `specialUnitary` is the set of linear automorphisms of ℂ^N that preserve the sum of |v_i|² and have determinant one, so it is SU(N).
- From forms to tensors: right. V is free of finite rank, so V^{⊗a} ⊗ (V*)^{⊗b} is the dual of (V*)^{⊗a} ⊗ V^{⊗b}, compatibly with g and with every base change. An invariant tensor is therefore an invariant form in b vectors and a covectors, and a singlet as a subobject is a nonzero invariant tensor. No complete reducibility is used.
- Edge cases: N = 1 (no condition on a and b, and g = 1), a = b = 0 (the constant form), rings with zero divisors (the form has a coefficient equal to 1). All right.

One thing to watch when merging: this patch and the patch of qou-ffrm change the same paragraph of `baryon-multiplets-intro.md`. This one keeps "since the fusion rules exclude it at every dimension", which qou-ffrm replaces. The later of the two must keep both changes.

2026-12-27: approved by the owner on a card; PR https://github.com/litlfred/qou/pull/20507 opened.

Merged 2026-12-27 as PR #20507.
