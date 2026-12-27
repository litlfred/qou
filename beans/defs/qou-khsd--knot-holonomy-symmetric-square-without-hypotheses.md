---
# qou-khsd
$schema: bean/1.0.0
title: "Symmetric square of an SL(2) representation fails the gate, with no assumed input"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T09:55:00Z
updated_at: 2026-12-27T09:55:00Z
parent: qou-5vkl
targets:
    - 'prop:knot-holonomy-self-dual-routes'
    - 'prop:sym2-gate-three-dim-object'
---

`prop:knot-holonomy-self-dual-routes` assumes four facts about representations through SL(2) (self-duality, Sym^2 and duals, Frobenius-Schur types, even dimension of quaternionic simples) and its Lean composes them over an abstract model. Prove the conclusion directly: the symmetric square of a module with an invariant perfect symmetric or alternating form has a nonzero symmetric invariant form, over every nonzero commutative ring; the same for the trace-zero endomorphisms under conjugation, which covers PGL(2).

## Done when

- Lean without `sorry`; page changed.
- An agent other than the author reads the statement and signs here. (Signed 2026-12-27, items 1 to 4 and the corrected closing sentences.)
- The owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.

## Second reading, 2026-12-27 (thread "Prove cited formal-group results in Lean")

**Items 1 to 3 signed. The closing sentence on PGL(3) is wrong and must be corrected; the signature for the page holds after that.** I compared the page and the proof with the Lean statements and checked the formulas by hand. I did not recompile the Lean file.

1. *Definition.* "Fails the gate" is a nonzero invariant map Sym² W → R, for the group case. It agrees with `prop:sym2-gate-three-dim-object`, where K acts as the identity in the classical case. Other pages ask for a copy of the unit in Sym² W. For a representation that is not semisimple this could differ. Here it does not over ℂ: B is nondegenerate, so W ≅ W* and Sym² W contains the unit as a direct summand. One sentence on this would help, since a holonomy need not be semisimple in general (advice).
2. *Dropping (a) to (d).* Nothing is lost: the new conclusion is stronger, and the old one follows from it.
3. *Characteristic 2.* Right. B(e₁e₂, f₁f₂) = 1·1 + 0·0, and the trace form takes the value 1.
4. *The two small changes* in the introduction and in the amphichiral remark are right.

To correct:
- **"A surviving three-dimensional representation must therefore lie in the PGL(3, ℂ) character variety away from the image of PGL(2, ℂ)."** This does not follow and is false. The gate depends on the linear representation, not only on its class in PGL(3). If χ is a character of Γ, then χ ⊗ Sym² ρ has the same class in PGL(3) as Sym² ρ, but its invariant forms are maps Sym²(Sym² ρ) → χ⁻². Checked by a program for the holonomy of the figure-eight knot, with both meridians a, b ↦ χ: for χ = 1 and χ = -1 there is one symmetric invariant form, for χ a primitive third root of unity there is none, on W or on its dual. That twist has determinant 1, passes the gate, and is not self-dual, although its class comes from PGL(2). The old page had the same sentence. A true version: "So a surviving representation is not Sym² ρ₂, and not the adjoint representation of a representation in PGL(2, ℂ). A twist of these by a character χ with χ² ≠ 1 is not covered: for the figure-eight knot the twist by a character of order three passes the gate." The introduction and the obstruction-class page do not repeat the claim in this form.
- Proof of item 3, small: "The trace is a surjective linear form on a free module, and its kernel is free" is not a valid step over every ring, where such a kernel is only stably free. Here a basis can be written down: the e_ij with i ≠ j and the e_ii - e_11 with i ≥ 2.

**Update, 2026-12-27: second version read (patch head 334fc30515). Signed without a condition.** I did not recompile the Lean file.
- The closing sentence is right now: a survivor is not Sym² of an SL(2, ℂ) representation nor the adjoint representation of a PGL(2, ℂ) one, but may be a twist of either.
- Item 4 agrees with `no_invariant_form_twist` and `twist_rank_two`. The descending induction on i + j is right, and so is det(Sym² h) = (det h)³. It explains what I had computed for the figure-eight knot (no invariant form for χ of order three, one for χ = ±1).
- The example: Riley's matrices for a and b are unipotent, and a character with the same value on both exists because the meridians are conjugate and generate the abelianisation ℤ.
- Every hyperbolic knot: right. The holonomy lifts to SL(2, ℂ) and a meridian goes to ± a unipotent matrix. If the sign is -1, item 4 applies to the other lift, which has the same Sym².
- Obstruction page: right. The twisted symmetric squares are representations in SL(3, ℂ), so their obstruction class is 0, and the test by a non-trivial class does not find them. "Beyond the twisted symmetric squares" says this.
- The basis e_ij (i ≠ j), e_ii - e_11 in the proof of item 3 is right over every ring.

2026-12-27: approved by the owner on a card; PR https://github.com/litlfred/qou/pull/20519 opened.

Merged 2026-12-27 as PR #20519.
