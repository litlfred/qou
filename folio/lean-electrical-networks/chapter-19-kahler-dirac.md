# Chapter 19. The Kähler–Dirac operator on the cubical lattice

*Draft for review. Part V of the reading order in [`structure.md`](structure.md). Every result below names the Lean declaration that proves it; nothing is re-formalised here.*

Chapter 18 built a Dirac operator `d + δ` from the coboundaries of a two-dimensional cell complex. This chapter does the same on the cubical complex of `ℤ³`, where a richer structure is visible: the cochains at a site carry two commuting actions of a Clifford algebra, and the Dirac operator is assembled from one of them. The idea is Kähler's [kahler1962]. A cochain has one component for each face type of a cube, that is, for each subset `S` of the three coordinate directions, and if the component of `S` is identified with the monomial `e_S` of the Clifford algebra `Cl₃`, then multiplying by a generator on the left and multiplying on the right give two Clifford actions on the same eight components. On the lattice, Becher and Joos [becher-joos1982] split the Kähler–Dirac operator into a naive Dirac term and a correction one order higher in the lattice spacing; Rabin [rabin1982] is the third reference the modules give. The chapter has three modules: the two Clifford actions on one cube, the Dirac operator in difference-operator form, and its identification as an odd Dirac operator in the sense of Chapter 18. No textbook covers this material in the order used here, so the ordering follows the import order of the modules and is flagged as a best-practice choice in [`structure.md`](structure.md). Everything is proved over an arbitrary commutative ring; no statement identifies any component with a physical particle.

## Two Clifford actions on the cochains of a cube

The eight components are indexed by `Fin 8`, each index read as a three-bit mask naming a subset `S ⊆ {0, 1, 2}`. Multiplying `e_S` by a generator `e_i` gives `± e_{S △ {i}}`, so both actions flip bit `i` of the index (`fl i`, an involution, `fl_fl`, and flips in different directions commute, `fl_comm`) and differ only in their signs. On the left the sign counts the elements of `S` below `i` (`σL`); on the right it counts those above `i` (`σR`).

> **Definition (left and right Kähler–Clifford multiplication).** On a cochain `c : Fin 8 → A` over a commutative ring `A`, `(Lop i c)(t) = σL i (fl i t) · c (fl i t)` and `(Rop i c)(t) = σR i (fl i t) · c (fl i t)`, for `i` one of the three directions.
> Lean: [`MathlibExt.Electrical.KahlerDirac.Lop`](../quantum-observable-universe/lean/ElectricalNetworks/KahlerDiracSpin.lean), `Rop`.

Every property of these operators reduces to a finite identity about signs, checked by `decide` over `ℤ` (`σL_clifford`, `σR_clifford`, `σ_comm`) and then cast into `A`. The three operator statements that result are the Clifford relations for each family and the commutation of the two families with each other.

> **Theorem (two commuting Clifford actions).** Over any commutative ring, both `Lop` and `Rop` satisfy the Clifford relations `γᵢγⱼ + γⱼγᵢ = 2δᵢⱼ` on every component, and every `Lop i` commutes with every `Rop j`.
> Lean: `Lop_clifford`, `Rop_clifford`, `Lop_Rop_comm`.

The module docstring goes further and reads the left action as a rotation action: each product `LᵢLⱼ` with `i ≠ j` squares to `−1`, so the rotation Casimir is `3/4` on every component, all eight components are spin one-half, and the cochains are four copies of the two-dimensional irreducible, `8 = 2 × 4`. Of this, the library proves the sign form of `(LᵢLⱼ)² = −1` for `i ≠ j` (`σL_pair_sq`). The Casimir value is not stated as an operator theorem, and the docstring says explicitly that the final step, that an irreducible with Casimir `3/4` has dimension two, is standard representation theory and is not formalised. The same docstring also states that the module does not show that a general odd Dirac operator on a three-dimensional complex factors through these actions.

## The Dirac operator in difference-operator form

On the lattice `ℤ³`, translation by the unit vector in direction `i` is an operator `sᵢ`, and the forward and backward differences are `aᵢ = sᵢ − 1` and `bᵢ = 1 − sᵢ⁻¹`. The second module abstracts this as far as it will go: `aᵢ` and `bᵢ` are arbitrary elements of a commutative ring `A` acting on a module `M`, and the commutativity of `A` is all that is used of the commuting translations. The lattice is recovered by taking `M` to be the functions on `ℤ³` and `A` the translation-invariant difference operators, a reading the module describes but does not construct.

> **Definition (coboundary, codifferential and Kähler–Dirac operator).** For `c : Fin 8 → M`, the coboundary is `(d c)(t) = Σ_{i ∈ t} σL i (fl i t) · aᵢ · c (fl i t)`, the codifferential is `(δ c)(t) = Σ_{i ∉ t} −σL i (fl i t) · bᵢ · c (fl i t)`, and the Kähler–Dirac operator is `D = d + δ`.
> Lean: [`dOp`](../quantum-observable-universe/lean/ElectricalNetworks/KahlerDiracLattice.lean), `δOp`, `kd`.

The coboundary raises the face type by one direction and the codifferential lowers it, each weighted by the left Clifford sign. The first facts are that both square to zero, `d ∘ d = 0` and `δ ∘ δ = 0` (`dOp_dOp`, `δOp_δOp`), for arbitrary `aᵢ` and `bᵢ`.

> **Theorem (`D² = −Δ`).** For any families `a` and `b` in a commutative ring acting on a module, `D (D c) = −Σᵢ (aᵢ bᵢ) · c` on each of the eight components.
> Lean: `kd_sq`.

On the lattice `aᵢ bᵢ = sᵢ − 2 + sᵢ⁻¹` is the second difference in direction `i`, so the theorem reads `D² = −Δ` with `Δ` the lattice Laplacian, the same pattern as the Hodge theorem of Chapter 18. The relation between `d` and `δ` is also recorded, in a transposed form: for cochains valued in `A` itself, `Σ_t (d c)(t) e(t) = Σ_t c(t) (δ' e)(t)`, where `δ'` is the codifferential `δOp` taken with the family `−a` in place of `b` (`dOp_transpose`). Under the `ℓ²` pairing on the lattice the adjoint of `sᵢ − 1` is `sᵢ⁻¹ − 1 = −(1 − sᵢ⁻¹)`, so this is `δ = d†`; the docstring notes that the summation by parts which would make that reading a theorem about functions on `ℤ³` is not formalised.

## The Becher–Joos splitting

The second structural result writes `D` in terms of Clifford multiplications. It needs a twisted version of the left action, `Gᵢ`, whose sign is `σL` multiplied by `−1` when bit `i` of the source index is set (`σG`, `Gop`), together with the left action on a module (`LopM`).

> **Theorem (the Becher–Joos decomposition).** For any `a`, `b` and cochain `c`, on every component `2 · D c = Σᵢ Gᵢ((aᵢ + bᵢ) · c) + Σᵢ Lᵢ((aᵢ − bᵢ) · c)`.
> Lean: `kd_split`.

On the lattice `aᵢ + bᵢ = sᵢ − sᵢ⁻¹`, a central difference, and `aᵢ − bᵢ = sᵢ − 2 + sᵢ⁻¹`, a second difference, so, as the module docstring reads it, the first sum is a naive Dirac operator and the second a term one order higher in the lattice spacing, which is the decomposition of [becher-joos1982]. The theorem itself is stated with a factor `2` on the left and needs no division. The twisted generators form a Clifford algebra of the opposite sign, `GᵢGⱼ + GⱼGᵢ = −2δᵢⱼ` (`Gop_clifford`). The module also twists the right action by the same grade sign (`σT`, `Top`), proves that it too satisfies `−2δᵢⱼ` relations (`Top_clifford`), and proves that `Gᵢ` and `Top j` commute (`Gop_Top_comm`), so the spin and taste actions remain commuting after the twist. The module docstring names this last result `Gop_Rop_comm`, but the declaration in the file is `Gop_Top_comm`, and it concerns the twisted right action `Top`, not `Rop`.

## The Kähler–Dirac operator is an odd Dirac operator

The third module connects this operator to the generic odd Dirac operator of a pair from `MathlibExt.CategoryTheory.OddDirac`, the module that the bridge of Chapter 18 also imports. The grading is by the parity of the face type: the even components are `0, 3, 5, 6` and the odd ones `1, 2, 4, 7` (`evenIx`, `oddIx`, with the sign `gsign`).

> **Theorem (the parity split is a biproduct).** In the category of `A`-modules, the eight components `Fin 8 → M` split as a biproduct of two copies of `Fin 4 → M`, the even and the odd components, and the projections and inclusions satisfy `fst ≫ inl + snd ≫ inr = 𝟙`.
> Lean: [`parityBicone`](../quantum-observable-universe/lean/ElectricalNetworks/KahlerDiracOddPair.lean), `parityBicone_total`.

With `D` packaged as an `A`-linear map (`kdLinear`), a direct check shows that its even-to-even and odd-to-odd blocks vanish (`kd_even_even`, `kd_odd_odd`), because `d` and `δ` each change the face type by exactly one direction. The generic lemma that an endomorphism with zero diagonal blocks is the odd Dirac operator of its off-diagonal blocks then applies.

> **Theorem (Kähler–Dirac is an odd Dirac operator).** For any `a` and `b`, the Kähler–Dirac operator equals the odd Dirac operator, on the parity bicone, of its even-to-odd and odd-to-even blocks. It anticommutes with the grade sign: `D (gradeOp c) = −gradeOp (D c)`, where `gradeOp` multiplies the component of `S` by `(−1)^{|S|}`.
> Lean: `kd_eq_oddDirac`, `kd_anticomm_grade` (via `gsign_fl`, which says that flipping one bit reverses the grade sign).

The module declares the ring `A` and the module `M` in one common universe, a restriction of its variable declaration rather than of the mathematics. It cites [connes1994] for odd operators on graded spaces and, like the rest of the chapter, involves no measured value.

## The modules of this chapter

[`KahlerDiracSpin`](../quantum-observable-universe/lean/ElectricalNetworks/KahlerDiracSpin.lean) defines the left and right Kähler–Clifford multiplications on the eight cochain components of a cube and proves, from finite sign identities, that each satisfies the Clifford relations and that the two commute, with the spin one-half reading left partly informal as its docstring states. [`KahlerDiracLattice`](../quantum-observable-universe/lean/ElectricalNetworks/KahlerDiracLattice.lean) writes the coboundary, codifferential and Kähler–Dirac operator with arbitrary commuting differences and proves `d² = δ² = 0`, `D² = −Δ`, the transposition relation between `d` and `δ`, and the Becher–Joos splitting with its twisted Clifford actions. [`KahlerDiracOddPair`](../quantum-observable-universe/lean/ElectricalNetworks/KahlerDiracOddPair.lean) splits the cochains by grade parity as a biproduct of modules and shows that the Kähler–Dirac operator is the generic odd Dirac operator of that split and anticommutes with the grade sign.
