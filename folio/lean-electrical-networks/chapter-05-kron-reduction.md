# Chapter 5. Kron reduction is a Schur complement

*Draft for review. Part II of the reading order in [`structure.md`](structure.md). Every result below names the Lean declaration that proves it; nothing is re-formalised here.*

Part I measured a network from the outside, through one number per pair of vertices. Part II asks what happens when some vertices are hidden altogether. Suppose only a set `S` of vertices is accessible, and the rest are buried inside a box. Every experiment done at `S` (set potentials there, read the currents that flow in) is answered by some network on `S` alone, and finding that network is called Kron reduction [kron1939]. This chapter proves that the reduced network exists, that it is a network in the honest sense of Chapter 1 (symmetric, nonnegative), that it keeps every effective resistance between kept vertices, and that its Laplacian is the Schur complement of the original Laplacian on the hidden block, which is how Curtis, Ingerman and Morrow [curtis-ingerman-morrow1998] describe the response matrix. The same elimination is then seen three more times: one vertex at a time as the star–mesh rule of Kennelly [kennelly1899], as a step of polynomial elimination in the ideal of Kirchhoff's equations, and over a ring that need not be commutative. The network modules work over an ordered field; the algebraic modules ask only for a commutative ring, or for a ring.

## Hiding vertices: the Dirichlet problem with a boundary

Kron reduction rests on a boundary value problem. Fix a connected network `N` on a finite set `V` and a nonempty set `S` of kept vertices. A function is *harmonic off `S`* when its Laplacian vanishes at every vertex outside `S` (`Network.HarmonicOff`): the hidden vertices are neither fed nor drained. The first result of [`Kron`](../quantum-observable-universe/lean/ElectricalNetworks/Kron.lean) is that the kept vertices control everything.

> **Theorem (Dirichlet problem).** On a network with the Liouville property, for a nonempty `S` and any boundary datum `f`, there is exactly one function that equals `f` on `S` and is harmonic off `S`.
> Lean: `Network.dirichlet_exists`, `Network.dirichlet_unique`.

Uniqueness is the energy argument of Chapter 1: the difference of two solutions vanishes on `S` and is harmonic elsewhere, so its energy is zero and it is constant, hence zero. Existence then costs nothing, because the operator sending `φ` to its values on `S` and its Laplacian off `S` is a linear endomorphism of a finite-dimensional space, and an injective one is surjective. The solution is named `hext f`, the harmonic extension, and `hext_unique` says that any function with the right boundary values and the right harmonicity is it. On a connected network the extension obeys the minimum principle, `hext_nonneg`: nonnegative boundary data have a nonnegative extension, and in the same way data at most `1` have an extension at most `1` (`hext_le_one`).

## The reduced network and its response

The reduced network is read off the extensions of indicators. Write `e_b` for the harmonic extension of the indicator of a kept vertex `b` (`Network.ebasis`). If one volt is applied at `b` and every other kept vertex is grounded, the current that the box draws at `a` is `−(Δ e_b)(a)`, and that is the conductance the reduced network must place between `a` and `b`.

> **Definition (Kron reduction).** For a connected network `N` with the Liouville property and a nonempty `S`, the network `kron` on `S` has conductance `−(Δ e_b)(a)` between distinct kept vertices `a` and `b`, and `0` on the diagonal.
> Lean: `Network.kron`, with conductances `Network.kronC`.

For this to be a network two facts are needed, and both are proved rather than assumed. Symmetry (`kronC_symm`) comes from the pairing `Σ_x e_a(x)(Δ e_b)(x) = (Δ e_b)(a)` (`pairing_ebasis`) and Green's symmetry. Nonnegativity (`kronC_nonneg`) comes from the minimum principle, since `e_b` vanishes at `a` and is nonnegative everywhere. The point of the definition is the next theorem, which says the reduced network answers every experiment at `S` exactly as the box does.

> **Theorem (the reduced Laplacian is the response map).** For any potential `g` on `S`, the Laplacian of `g` in the reduced network, at a kept vertex `a`, equals the Laplacian in `N` of the harmonic extension of `g`, at `a`.
> Lean: `Network.kron_lap`.

From the response map the electrical facts follow. The reduced network has the Liouville property again (`kron_liouville`), and it has the same effective resistance between any two kept vertices as `N` (`kron_effRes`, which assumes `V` nonempty). The module docstring cites Dörfler and Bullo [dorfler-bullo2013] for this invariance, and it is what lets a tower of reductions be read as an inverse system. Finally `kron_ge` says that between distinct kept vertices the reduced conductance is at least the original one.

## Rayleigh's law, and resistances of a subnetwork

The same module holds Rayleigh's monotonicity law [rayleigh1877; lyons-peres2016, §2.4], which Chapter 2 cited ahead of time. It is proved from the unit current and Thomson's principle, with no use of reduction.

> **Theorem (Rayleigh monotonicity).** If `V` is nonempty, `N` and `N'` both have the Liouville property, and every conductance of `N'` is at least the corresponding conductance of `N`, then every effective resistance of `N'` is at most the corresponding one of `N`.
> Lean: [`Network.rayleigh`](../quantum-observable-universe/lean/ElectricalNetworks/Kron.lean).

The argument takes the unit current of `N` from `a` to `b` and offers it to `N'` as a trial flow. It is supported on the edges of `N'`, because an edge missing from `N'` has conductance zero in `N` too, and its energy in `N'` is no larger, because each term `θ²/c` shrinks when `c` grows. Thomson's principle in `N'` bounds `R_{N'}(a, b)` by that energy, which is `R_N(a, b)`. Rayleigh's law and Kron reduction then combine into the step that compares a whole network with a piece of it. The subnetwork induced on `S` is `Network.restrict`, which keeps the conductances between kept vertices and drops self-loops.

> **Theorem (resistance in the whole network is at most resistance in an induced subnetwork).** If `V` is nonempty, `S` is nonempty, `N` is connected and `restrict N S` has the Liouville property, then for kept vertices `a` and `b`, `R_N(a, b) ≤ R_{restrict N S}(a, b)`.
> Lean: `Network.effRes_le_restrict`.

The proof replaces `R_N` by the resistance of the Kron reduction onto `S`, which is equal by `kron_effRes`, and applies Rayleigh's law, since by `kron_ge` the reduction has at least the conductances of the restriction. The module docstring calls this the free-exhaustion step, and Chapter 3, on infinite networks, is where exhaustions are taken.

## The Laplacian as a matrix, and its Schur complement

The harmonic-extension definition hides the classical formula, and [`KronSchur`](../quantum-observable-universe/lean/ElectricalNetworks/KronSchur.lean) brings it out. The Laplacian matrix `lapM` has the degree `Σ_z c x z` minus `c x x` on the diagonal and `−c x y` off it, and `lap_eq_sum_lapM` says the Laplacian acts by it. Write `U` for the hidden vertices, the complement of `S`.

> **Theorem (Kron reduction is the Schur complement).** Let `M` be any array with `Σ_{v ∈ U} M u v · L v w = δ_{uw}` for `u, w ∈ U`, a left inverse of the hidden block `L_UU` of the Laplacian matrix `L`. Then for kept `a` and `b`, the Laplacian matrix of the Kron reduction satisfies `L_S(a, b) = L(a, b) − Σ_{u, v ∈ U} L(a, u) M(u, v) L(v, b)`.
> Lean: `Network.kron_schur`.

The hypotheses are those of `kron`, and only a left inverse is required. The proof writes the response to the indicator of `b` in coordinates (`lap_hext_split`): harmonicity on `U` reads `L_UU h_U = −L_U b`, so `h_U = −M L_U b`, and substituting into `(Δh)(a)` gives the formula. In matrix notation the conclusion is `L_SS − L_SU L_UU⁻¹ L_US`, the Schur complement of `L_UU`.

A companion module states the inverse of a bordered matrix in Schur-complement form, as pure algebra over a commutative ring. In [`BorderedInverse`](../quantum-observable-universe/lean/ElectricalNetworks/BorderedInverse.lean) a square matrix `M` is bordered by one column `c`, its transpose, and a corner `g`, giving `bordered M c g` on `n ⊕ Unit`. The Schur complement is the scalar `k = g − cᵀ M⁻¹ c` (`schur`).

> **Theorem (inverse of a bordered matrix).** Over a commutative ring, if `M` is symmetric, `det M` is a unit and `k` is a unit, then `bordered M c g` has the two-sided inverse `[[M⁻¹ + k⁻¹ u uᵀ, −k⁻¹ u], [−k⁻¹ uᵀ, k⁻¹]]` with `u = M⁻¹ c`.
> Lean: `BorderedInverse.bordered_mul_borderedInv`, `borderedInv_mul_bordered`, `bordered_inv_eq`.

Here `k⁻¹` is `Ring.inverse k`, and symmetry of `M` is used so that the lower-left block is the transpose of the upper-right one. The proof is a direct block multiplication with `Matrix.fromBlocks_multiply`; the docstring says plainly that it does not call Mathlib's Schur-complement API.

## Reducing in stages

Hiding a large set of vertices can be done all at once or in stages, and [`KronTrans`](../quantum-observable-universe/lean/ElectricalNetworks/KronTrans.lean) proves the two agree. It first closes a gap in Chapter 1, where connectedness implied the Liouville property: for a finite network the converse holds too (`connected_of_liouville`), because the indicator of the set reachable from a vertex is harmonic. Hence the Kron reduction of a connected network is connected (`kron_connected`) and can be reduced again.

> **Theorem (Kron reduction is transitive).** For a connected network `N`, a nonempty `S` and a nonempty `S' ⊆ S`, reducing `N` onto `S` and then onto `S'` gives the same conductances as reducing `N` onto `S'` directly.
> Lean: `Network.kron_trans`.

The proof is that the harmonic extension from `S'` in the reduced network is the restriction of the harmonic extension from `S'` in `N` (`hext_restrict`, `kron_lap_restrict`). The docstring draws the consequence used later: a tower of Kron reductions is an inverse system of networks, not only of effective resistances, and a refinement that inserts many vertices can be undone one vertex at a time.

## One vertex at a time: star–mesh

Eliminating a single vertex `u` has a closed form, which [`StarMesh`](../quantum-observable-universe/lean/ElectricalNetworks/StarMesh.lean) proves. Let `d_u = Σ_{y ≠ u} c(u, y)` be the degree of `u`.

> **Theorem (star–mesh elimination).** For a connected network `N` with the Liouville property, a vertex `u` whose complement is nonempty and whose degree `d_u` is positive, the Kron reduction onto `V ∖ {u}` has conductance `c(a, b) + c(a, u) c(u, b) / d_u` between distinct `a` and `b`.
> Lean: `Network.kron_erase`.

The proof guesses the extension of the indicator of `b`: it is the indicator on `V ∖ {u}`, with value `c(u, b)/d_u` at `u`, and `hext_unique` confirms it. For a vertex of degree three, with no edges among its neighbours, this is Kennelly's transform of a star into a triangle [kennelly1899]. The same module adds `liouville_of_green`, a shortcut for explicit graphs: if for every `z` some `g` has `Δg = 1_z − 1/|V|`, the network has the Liouville property, with no path argument.

The star–mesh formula is a polynomial in the conductances and in an inverse of `d_u`, so the module restates it over any commutative ring as `starMesh c u dinv a b = c a b + c a u · c u b · dinv`, with `dinv` supplied by the caller. Elimination then commutes with every ring homomorphism (`starMesh_map`, `degree_map`), and a homomorphism carries an inverse of the degree to an inverse of the degree (`map_inv_degree`). Over a power series ring `A⟦t⟧` the degree is a unit as soon as its constant term is a unit of `A` (`isUnit_degree_of_constantCoeff`). The module docstring reads these together as saying that eliminating a vertex commutes with truncating in `t`, so the truncation levels of a network over `A⟦t⟧` form an inverse system compatible with elimination; the truncation maps themselves do not appear in a Lean statement.

## Elimination in the ideal of Kirchhoff's equations

[`KronGroebnerElimination`](../quantum-observable-universe/lean/ElectricalNetworks/KronGroebnerElimination.lean) reads one-vertex Kron reduction as a step of polynomial elimination, citing Buchberger [buchberger2006]. In a polynomial ring over a commutative ring `R`, with variables `φ₀` for a hidden vertex, `φ_i` for `n` kept terminals and `I_i` for the currents injected there, the current law gives a polynomial `f₀ = d₀ φ₀ − Σ_j c_{0j} φ_j` at the hidden vertex and a polynomial `f_i` at each terminal. They generate `kclIdeal`. The cleared combination `S_i = d₀ f_i + c_{i0} f₀`, which the module calls the Buchberger `S`-polynomial, cancels `φ₀`.

> **Theorem (division-free elimination).** Over any commutative ring, `S_i` lies in the ideal, every monomial containing `φ₀` has coefficient `0` in it, and `S_i = Σ_{j ≠ i} (d₀ c_{ij} + c_{i0} c_{0j})(φ_i − φ_j) − d₀ I_i`.
> Lean: `KronGroebnerElimination.buchberger_kcl_spoly_mem_ideal`, `buchberger_kcl_spoly_eliminates_phi0`, `buchberger_kcl_spoly_eq_cleared_kron`.

These do not assume `c_{i0} = c_{0i}`, so they cover non-reciprocal networks as well as resistor networks. Over a field with `d₀ ≠ 0`, dividing by `d₀` gives the current-law polynomial of the network with conductances `c_{ij} + c_{i0} c_{0j}/d₀` (`buchberger_kcl_elimination_eq_kron_schur`), which is the star–mesh rule. The module then specialises. With two terminals and no direct edge, the eliminated conductance is `c₁c₂/(c₁ + c₂)`, so resistances add (`buchberger_degree2_series_resistance`, assuming `c₁, c₂ ≠ 0`). With three, Kennelly's map back from triangle to star, `y_a = s/y`, `y_b = s/z`, `y_c = s/x` with `s = xy + yz + zx`, is undone by elimination in the sense that eliminating the centre returns the triangle conductance `x` between the first two terminals (`kennelly_delta_to_star_exact`, assuming `x`, `y`, `z` and `s` nonzero); `ohm_kcl_series_elimination`, `ohm_kcl_quadratic_elimination` and `kennelly_cleared_spoly` are cleared versions over a ring. The many-vertex case is a matrix statement.

> **Theorem (block elimination is the Dirichlet-to-Neumann map).** Over a commutative ring, if `M L_UU = 1`, `L_UU φ_U + L_UB φ_B = 0` and `I_B = L_BB φ_B + L_BU φ_U`, then `I_B = (L_BB − L_BU M L_UB) φ_B`.
> Lean: `KronGroebnerElimination.block_kcl_elimination_eq_dirichlet_to_neumann`.

The items are collected as one conjunction over a field, `kron_groebner_elimination_package`, and in full generality, rings where the statement allows, as `kron_groebner_elimination_full`. The polynomial statements eliminate the single variable `φ₀`, and the module does not prove that the generators form a Gröbner basis.

## Elimination without commutativity

The last module, [`NonabelianKron`](../quantum-observable-universe/lean/ElectricalNetworks/NonabelianKron.lean), drops commutativity. An array `L : V → V → R` with entries in any ring is eliminated at `u`, given an element `p` meant to invert the pivot `L u u`, by `elim L u p a b = L a b − L a u · p · L u b`. The order of the three factors now matters. Elimination commutes with ring homomorphisms (`elim_map`) and with a vertex gauge `L a b ↦ g a · L a b · h b`, given one-sided inverses at `u` (`elim_gauge`). The main theorem is that the order of eliminating two vertices does not matter.

> **Theorem (order independence).** In any ring, if `L u u`, `L v v` and the second pivot `elim L u p v v` have two-sided inverses `p`, `p'`, `q`, then the other second pivot has the two-sided inverse `p + p · L u v · q · L v u · p`, and eliminating `u` then `v` gives the same array as eliminating `v` then `u`.
> Lean: `elim_comm'`, from `elim_comm` (four inverses assumed) and `pivot_swap_mul_inv`, `pivot_swap_inv_mul`.

Behind it are the four block-inverse identities `schur_inv₁₁` to `schur_inv₂₂`, Banachiewicz's formula [banachiewicz1937] computed in both orders, and the statement is the quotient formula of Crabtree and Haynsworth [crabtree-haynsworth1969] in entrywise form. The docstring is explicit that the induction extending this to the order independence of a full Kron reduction over `R` is not formalised. For commutative scalar conductances the module links back: with the Laplacian `lapOf c`, elimination gives minus the star–mesh conductances off the diagonal (`elim_lapOf`) and the star–mesh degree on it when `dinv` inverts `d_u` (`elim_lapOf_diag`); over an ordered field this is the Kron reduction onto `V ∖ {u}` (`Network.kron_erase_eq_elim`); and when `a` and `b` are not joined, eliminating the centre joins them with `c(a, u) c(u, b) · dinv` (`elim_star_center`).

The module ends with the electrical relation of Lam and Pylyavskyy [lam-pylyavskyy2015]. In an algebra over a commutative ring, if `e² = f² = 0`, `efe = e`, `fef = f` and `S = a + c + abc` is a unit, then `(1 + ae)(1 + bf)(1 + ce) = (1 + (bc/S) f)(1 + S e)(1 + (ab/S) f)` (`electrical_braid`), and `electrical_braid_matrix` realises the hypotheses with the two elementary `2 × 2` matrices. The docstring states two limits honestly: this identity is proved by direct computation, not derived from `elim_comm` or `elim_star_center`, and the bridge to the Temperley–Lieb form of the relation is open.

## The modules of this chapter

[`BorderedInverse`](../quantum-observable-universe/lean/ElectricalNetworks/BorderedInverse.lean) inverts a bordered symmetric matrix through its scalar Schur complement over a commutative ring. [`Kron`](../quantum-observable-universe/lean/ElectricalNetworks/Kron.lean) solves the Dirichlet problem, defines Kron reduction through harmonic extension and proves it is a network with the response map as Laplacian and the same effective resistances, and it also holds Rayleigh's monotonicity law and the comparison with an induced subnetwork. [`KronSchur`](../quantum-observable-universe/lean/ElectricalNetworks/KronSchur.lean) identifies the reduced Laplacian with the Schur complement of the hidden block, and [`KronTrans`](../quantum-observable-universe/lean/ElectricalNetworks/KronTrans.lean) shows that reduction in stages agrees with reduction at once, after proving that Liouville and connected are equivalent on a finite network. [`StarMesh`](../quantum-observable-universe/lean/ElectricalNetworks/StarMesh.lean) gives the one-vertex formula and its compatibility with ring homomorphisms and power-series truncation. [`KronGroebnerElimination`](../quantum-observable-universe/lean/ElectricalNetworks/KronGroebnerElimination.lean) reads elimination in the ideal of the current law over a commutative ring, and [`NonabelianKron`](../quantum-observable-universe/lean/ElectricalNetworks/NonabelianKron.lean) carries one-vertex elimination and its order independence to rings that need not be commutative. Chapter 6 uses the response map to define local moves that leave a network's response unchanged.
