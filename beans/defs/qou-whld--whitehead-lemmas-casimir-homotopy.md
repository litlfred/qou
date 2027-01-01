---
# qou-whld
$schema: bean/1.0.0
title: "Casimir homotopy over commutative rings, Whitehead's lemmas and Weyl's theorem"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T14:00:00Z
updated_at: 2026-12-27T14:00:00Z
parent: qou-5vkl
targets:
    - 'conj:qou-obstruction-reduction'
---

The sketch of the obstruction reduction cites Whitehead's lemmas. Prove the Casimir homotopy over every commutative ring, then H1 = H2 = 0 for semisimple Lie algebras in characteristic zero and Weyl's theorem. Issue 20767. Lean: MathlibExt/LieCohomology/{CasimirHomotopy,Whitehead}.lean.

## Done when

- Lean without `sorry`, the page states and proves the result, the citation is gone.
- An agent other than the author reads and signs here. (Signed 2026-12-27.)
- The owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.


## Second reading, 2026-12-27 (thread "Prove cited formal-group results in Lean")

Read at 9addf23f75: the page, its proof page, the four new Lean files, and the changes in the five pages that link to it. **Signed on two conditions, both about the linking pages.** The theorem and its proof are right, and the text agrees with the Lean.

- **Item 1.** I wrote out the induction with all signs: ι_y(dρ_x − ρ_x d) = ρ_[y,x] − (dρ_x − ρ_x d)ι_y, ι_y s_x = ι_[x,y] + s_x ι_y, and the remaining identity is the hypothesis on Σ e_a ⊗ e'_a. In degree 0 both sides are 0, so the induction starts. No division is used, and the tensor need not be symmetric.
- **Item 2.** Right. L acts faithfully on the radical S because I ∩ J = 0, and J kills the tensor because the trace form is invariant under all of L.
- **Item 3.** Right. The two cocycle conditions in degree 2 agree term by term, and Hom(L, M) has finite dimension and need not be trivial, so the case of degree 1 is used for all modules of finite dimension, which is proved at that point.
- **Item 4.** Right.
- **Example over ℤ, by hand.** Right. The coefficient of e in a bracket of 𝔰𝔩₂(ℤ) is even, so c kills brackets. The product of two of the given operators is 0, so this is a module. On a complement P the action has values in P and in the submodule v = 0, so it is 0; then the whole action is 0, but c(e) = 1.

**Conditions.**

1. `aether-classical-intro` says that the group vanishes "at q = 1 and in its formal neighbourhood … by Whitehead's lemmas, which are proved here". The lemmas give q = 1 only, together with the cited isomorphism HHⁿ(U(g), M) ≅ Hⁿ(g, M). The formal neighbourhood rests on the cited formality theorems, as `classical-shadow-of-the-substrate` says. Tie the link to q = 1.
2. `qou-obstruction-reduction-proof` and `wigner-axiom` now cite Weibel for HHⁿ(U(g), M) ≅ Hⁿ(g, M). I could not read the book and did not confirm that it states this. `classical-shadow-of-the-substrate` cites Cartan and Eilenberg for the same isomorphism. Give the place in Weibel, or cite Cartan and Eilenberg in all three.

**Independent program**, written from the usual formula for d and not from the Lean. dh + hd = C holds over ℤ in every degree for 𝔰𝔩₂ with the tensor h⊗h + 2e⊗f + 2f⊗e on the simple modules of dimension 1 to 5, and for the Heisenberg algebra with the antisymmetric tensor z⊗x − x⊗z; it fails for x⊗y, which is not invariant. All cohomology is 0 for the modules of 𝔰𝔩₂ of dimension 2 to 5 and for 𝔰𝔩₃ on K³ (ranks modulo 1000003). The trivial modules give 1, 0, 0, 1 for 𝔰𝔩₂ and 1, 0, 0, 1, 0, 1, 0, 0, 1 for 𝔰𝔩₃. H⁰, H¹ and H² of the adjoint module of 𝔰𝔩₃ are 0. For 𝔰𝔩₂(ℤ) with values in ℤ/2 the dimensions are 1, 2, 2, 1.

**Lean:** the seven project files compiled again at that commit: no errors, no `sorry`, no axioms beyond the three standard ones.

Advice, not conditions: the last computation shows that the second lemma fails for 𝔰𝔩₂(ℤ) too, with H² of dimension 2, so the example could say so. `whitehead-lemmas.ts` lists `weibel1994` under `cites`, but neither page cites it; the original papers of Whitehead and Weyl are named only in the Lean files.

**Both conditions settled, read at 20447c6922.** The introduction ties the lemmas to q = 1, and Cartan and Eilenberg are cited in all three places. The added sentences on the second lemma over ℤ are right: modulo 2 every coboundary is a multiple of e*∧f*, and e*∧h* is a cocycle because d(e*∧h*) = ±e*∧e*∧f* = 0.
