# The figure-eight integers T_N as inverse torsions (bean qou-wdkt)

Lean: [`Fig8WadaKitano.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/MuonConditional/Fig8WadaKitano.lean),
using [`Fig8ExactTorsion.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/MuonConditional/Fig8ExactTorsion.lean)
and [`TwoTermTorsion.lean`](../../folio/quantum-observable-universe/lean/QOU/Algebra/TwoTermTorsion.lean).

## What is proved

Let R be a commutative ring and Φ a representation of the free group on x, z by n × n kernels
over R, with Φ(w) = 1 for a word w. Write A = Φ(∂w/∂x) and B = Φ(∂w/∂z). The twisted chain
complex of ⟨x, z | w⟩ is M → M × M → M with d₁ m = ((Φx − 1)m, (Φz − 1)m) and
d₂(u, v) = Au + Bv. Let τ be its torsion for a section of d₂.

1. **The two determinants agree** (`Kern.det_toEnd`). The cofactor determinant of a kernel is
   the determinant of the operator it defines. An alternating n-form on Rⁿ is fixed by its value
   on the standard basis. The Leibniz form takes the value 1 there, so it is the determinant
   form, and its value on the columns of the kernel is the Leibniz sum.
2. **Wada–Kitano for a word** (`kitano_word`): det A · τ = (−1)ⁿ det(Φ(z) − 1). The condition
   d₂d₁ = 0 is Fox's fundamental formula, so it is not a hypothesis.
3. **The figure-eight knot** (`plus_two_mul_tau` and five more): T_N · τ = 1, with

   | N | lift + | lift − | needed of det(Φ(z) − 1) |
   |---|---|---|---|
   | 2 | −2 | 6 | nothing: it equals ω, a unit |
   | 4 | 4 | 36 | non-zero-divisor |
   | 6 | −98 | 726 | non-zero-divisor |

   R is any commutative ring with a root of ω² + ω + 1. The last column holds in every domain
   of characteristic zero (`det_symZ_mem_four`, `det_symZ_mem_six`).
4. **The hypothesis can be met** (`exists_section`): d₂ has a section when det A is a unit.

The identity T_N · τ = 1 also shows that a section forces T_N to be a unit of R. So over ℤ[ω]
itself d₂ has no section for these six representations; over the field ℚ(ω) it has one.

## What is not proved

- That the presentation 2-complex has the torsion of the knot exterior. This is topology, cited
  from Kitano (Pacific J. Math. 174, 1996).
- Which of Park's spin structures the labels ± name (Geom. Topol. 23, 2019). `Fig8ExactTorsion`
  proves the meridian and longitude signs; matching them to Park's labels is cited.
- N = 8 and above.

## Literature

Wada (Topology 33, 1994) defines the quotient; Kitano identifies it with the torsion. The proofs
here use Milnor's definition of the torsion of a based complex. No measured value enters.
