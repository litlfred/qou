---
# qou-ijqk
title: 'Conjecture: rank-2 fibre forces colour as a Deligne factor (flavour ⊠ Sp(A2))'
status: todo
type: task
created_at: 2026-12-18T19:23:54Z
updated_at: 2026-12-19T03:40:00Z
parent: qou-nt12
---


## Conjecture (open — do NOT complete while open; AGENTS.md rule 13a)

Owner ruling 2026-12-18 (Carl): the Noetherian-vacuum observability axiom is equivalent to fibre rank
n = 2, so each strand carries the 2-dim V of U_q(sl2). Result A12 (`a12-spider-functor.md`, obstruction O2,
outside the repo at /mnt/project-files/alpha-s-conditional-2026-12-18/) says the SU(3) colour junction
ε ∈ (W^{⊗3})^* cannot live on V-strands. Intended reading: colour enters as a separate Deligne factor,
flavour ⊠ Sp(A2)_p.

**Lean carrier (no instance):**
`QOU.StandardModel.RankTwoColourJunction.RankTwoColourIsDeligneFactor` in
`folio/quantum-observable-universe/lean/QOU/StandardModel/RankTwoColourJunction.lean`.
Field `product_form`: every invertible crossing S on U⊗U (U = V⊗W, V = R²) satisfying Yang–Baxter and
commuting with the fibre gauge family Gf (on V⊗V) and colour gauge family Gc (on W⊗W) equals
c • (X ⊗ Y) (transported by `tensorTensorTensorComm`) for a unit c. Claimed only for the intended families
(U_q(gl2) via Jimbo coproduct, U_p(gl3)); false for degenerate (e.g. empty) families.

**Proved in the same file (sorry-free, std 3 axioms):** `no_K_invariant_odd_tensor`,
`no_trivalent_vertex_rank_two` — the K-weight part of O2: for q not a root of unity and R a domain, the
K-invariant subspace of V^{⊗n} is 0 for odd n. Only K-invariance is used; a U_q(sl2)-invariant is K-invariant.

**Evidence, not proof:** A12 O1 (braided ⇒ quadratic crossing) and A2 Theorem A (nine product lines of the
equivariant commutant). Ref: [kuperberg1996spiders].

**Next honest step:** prove `product_form` from the commutant decomposition
End_{Gf×Gc}(U⊗U) = End_{Gf}(V⊗V) ⊗ End_{Gc}(W⊗W) plus Yang–Baxter (rank-one-tensor argument), at least
for W = R³ with the U_p(gl3) generators; or find a counterexample (a sum of two product terms solving YB).
