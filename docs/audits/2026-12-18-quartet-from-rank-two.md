# Only a complete quartet closes, from fibre rank two (bean qou-h1e0)

Date 2026-12-18. Owner ruling 18:47Z (observability axiom 3(b): the vacuum ring R⟨τ(V)⟩/(τ(coev)) is Noetherian,
equivalently n = 2; PR 15560) and owner message 19:13Z ("work it"). Lean `QOU/Nuclear/QuartetFromRankTwo.lean`.

## Literature
- Zhang, Proc. AMS 126 (1998) 1645 (Noetherian only at n = 2; cited in PR 15560).
- Weyl character formula for SU(2) × SU(2): Fulton and Harris, Representation Theory (Springer GTM 129, 1991) §11.2.
- Wigner, Phys. Rev. 51 (1937) 106: SU(4) supermultiplets, the α-like quartet as the spin–isospin singlet.

## What changes
`QuartetSingletClosure` proved that only k = 4 reaches End(𝟙) given that loops route through Λᵏ V of an SU(4)
fundamental, and left that routing as a premise. With n = 2 per fibre the nucleon space is V_s ⊗ V_t (four labels),
and Pauli antisymmetry is the routing: k nucleons span Λᵏ(V_s ⊗ V_t). The Lean counts closures in each Λᵏ:
1, 0, 0, 0, 1 for k = 0..4, and Λᵏ = 0 for k > 4. So only the empty set and the complete quartet close.
`weight_zero_pair_not_closure` shows why the old weight-zero shortcut needed the SU(4) centre: the pair (+,+), (−,−)
has zero weight but lies in a triplet. The loop value [2] behind the ½ of `QuartetLoopHalf` is the n = 2 loop.

## What is cited, not proved
The Weyl multiplicity formula (enters only as the definition `closureCount`). The axiom itself lives in PR 15560.
Production is unchanged.
