---
# qou-8w53
title: 'GAP: d = 4 for the gauge field is chosen; Bring''s 4 and the vacuum-algebra 4 are different formulas'
status: todo
type: task
created_at: 2026-12-26T12:28:15Z
updated_at: 2026-12-26T12:28:15Z
parent: qou-8lxd
---

**Finding (2026-12-26, thread "Attack the α_s conditional"), from main at 2026-12-26.** The open bean qou-4rhd needs a spin-one gluon and d = 4: the gauge-loop numerator 11 holds iff d = 4 (branch `claude/gauge-loop-eleven-dimension-2026-12-26`). Question: where does the 4 come from? Two places on main give a 4. They are different formulas, and neither is shown to be the dimension of the space the gauge field lives on.

**Source A: Bring's lattice (N64).** The lattice is A₄* on the zero-sum hyperplane W₄ = {Σx_i = 0} ⊂ R⁵, and W₄ has dimension 5 − 1. By the N34 clause (owner, 2026-12-25), the five coordinates are the weights of **5** = W ⊕ V, with S₅ the Weyl group. So this 4 is rank W + rank V − 1 = 3 + 2 − 1: the Cartan of sl₅, i.e. A₄* is the SU(5) weight lattice. Proved on main: S₅ isotropy (the unique invariant quadratic form), the lattice uniqueness {A₄, A₄*}, and the H₅(q) isotropy. **Chosen:** that this lattice carries the 4D gauge, fermion and Hodge actions. The N64 row says *"The lattice adopted here is Bring's A₄* lattice"*.

**Source B: growth of the vacuum algebra (N63 row, Lean `MathlibExt.SlotFockTrace.conv_succ_eq_choose`).** The degree-k rank of Vac(V) ⊗ Vac(V̄) is Σ_{i+j=k}(i+1)(j+1) = C(k+3,3), so its GK dimension is 4. This 4 is 2·rank V, with rank V = 2 derived from the observability axiom 3(b) (Noetherian iff n = 2). **Chosen / unproved:** that GK dimension is spacetime dimension. The N63 row states it only as "matching". No theorem relates the GK dimension to the base of a gauge bundle or to a heat-kernel spectral dimension. Also, the count holds for any two rank-2 PBW algebras, so it does not use that the second factor is the conjugate.

**Are they the same 4?** Not provably. A = rank V + rank W − 1, B = 2·rank V. They agree iff rank W = rank V + 1, which is a coincidence of the derived ranks (2, 3). No map on main relates W₄ to Vac ⊗ Vac̄. A third count, the 2-spinor dimension of V ⊗ V̄, is (rank V)² = 4. It agrees with B iff rank V = 2: 2n = n² iff n = 2 for n > 0. That is the closest structural tie, and it is still not on main as a statement about the gauge field.

**Tension noticed.** The Bring chapter calls z = x₀/x₁ ∈ P¹ "the spacetime ratio", with x₂, x₃, x₄ the colour coordinates (`color-elliptic`, `color-tube-coordinates`, `color-bundles`). N64 puts 4D spacetime on all of W₄, which contains the colour directions. These two readings of Bring's coordinates do not agree, and neither is derived.

**Verdict:** d = 4 for the space the gluon lives on is an identification someone chose: N64's "adopted" lattice, with B as supporting arithmetic. It is not forced on main.

**One statement that would close it (proposed, not proved):** the gauge fluctuation operator of the model (the q-Laplacian / heat-kernel generator of N64) acts on Vac(V) ⊗ Vac(V̄), and its heat trace has small-t growth t^{−d/2} with d = GKdim(Vac(V) ⊗ Vac(V̄)) = 2·rank V. Equivalently: spectral dimension = GK dimension for that operator. With rank V = 2 from 3(b), this gives d = 4 from the axiom. Two halves are missing: (i) the gluon's operator lives on Vac ⊗ Vac̄ (an identification today), and (ii) spectral dimension = growth dimension for it (a theorem to prove; Weyl-law type).

No Lean added: the arithmetic coincidences are trivial and would add nothing. Open gap: keep todo, never close.
