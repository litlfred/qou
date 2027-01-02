# Chapter 11. The Ihara zeta function

*Draft for review. Part III of the reading order in [`structure.md`](structure.md). Every result below names the Lean declaration that proves it; nothing is re-formalised here.*

A finite graph has closed walks of every length, and most of them are wasteful: they step along an edge and straight back. The Ihara zeta function counts only the walks that never do this, and packs the count into a single power series. Its striking property is that the reciprocal of this series, an infinite product over prime walks, is a polynomial, and that this polynomial is a determinant built from the adjacency and degree operators of the graph. This chapter follows the library from that determinant formula, due to Ihara [ihara1966] and Bass [bass1992], through the count of closed walks by traces, to Newton's identities and the Euler product. The whole development works over an arbitrary commutative ring; the rational numbers enter in one place, to write an exponential, and nowhere else. The declarations live in the namespace `IharaBass`, and every operator is a `Module.End` on functions, so the formulas below are statements about linear maps rather than about matrices.

## Graphs with a reversal

The first decision, as in every chapter, is what a graph is. The library chooses a form in which the non-backtracking condition is easy to state, because every edge comes with its reverse attached.

> **Definition (graph).** A graph on a finite vertex set `V` has a finite set `E` of directed edges, start and end maps `s t : E → V`, and a reversal `rev : E → E` with `rev (rev e) = e` and `s (rev e) = t e`.
> Lean: [`IharaBass.Graph`](../quantum-observable-universe/lean/ElectricalNetworks/IharaBass/Basic.lean).

Loops and multiple edges are allowed, and the reversal may have fixed points; only the statements about `det(1 + uJ)` and Bass's form below ask it not to. On such a graph the module defines a short list of operators over a commutative ring `R`. The adjacency operator sums a function over the ends of the edges leaving a vertex, `(A y) v = Σ_{s e = v} y (t e)` (`Graph.adj`); the degree operator multiplies by the number of edges leaving a vertex (`Graph.deg`); the reversal acts on edge functions by `J x = x ∘ rev` (`Graph.flip`). The operator that carries the whole chapter acts on edges.

> **Definition (Hashimoto operator).** The non-backtracking edge operator is `B = pullT ∘ startSum − J`. Applied to an edge function `x`, it gives `(B x) e = Σ x f`, the sum over the edges `f` with `s f = t e` and `f ≠ rev e`.
> Lean: `Graph.hashimoto`, with the formula `Graph.hashimoto_apply`.

The module docstring calls `det(1 − uB)` the reciprocal of the Ihara zeta function `Z(u)`, and the library works with that determinant throughout; it defines no separate zeta object. Since `det(1 − uB)` is a polynomial in `u` with coefficients in `R`, nothing in its study requires convergence, which is why the results below hold over any commutative ring.

## The determinant formula

The Ihara–Bass formula moves the determinant of `1 − uB`, an operator on edges, to a determinant of an operator on vertices. The edge space is usually much larger, so the formula is a genuine reduction, and it is the reason the reciprocal zeta function is a polynomial of controlled degree.

> **Theorem (Ihara–Bass formula).** For every `u ∈ R` such that `c = 1 − u²` is a non-zero-divisor,
> `c^|V| · det(1 − uB) = det(1 + uJ) · det(c − uA + u²D)`.
> Lean: `Graph.ihara_bass`.

The module docstring sketches the proof, which is short and explains both the hypothesis and the shape of the answer. Since `J² = 1`, the product `(1 − uJ)(1 + uJ)` is the scalar `c`. Multiplying `1 − uB` on the left by `1 − uJ` therefore gives `c − XY`, where `Y` sums over the edges leaving a vertex and `X = u(1 − uJ) ∘ pullT` lifts a vertex function to edges. The Weinstein–Aronszajn identity then exchanges `XY` on the edges for `YX` on the vertices, and `YX = u(A − uD)` because `J ∘ pullT = pullS`. The last step cancels `det(1 − uJ)`, which is allowed because it divides the non-zero-divisor `c^|E|`; that cancellation is the only use of the hypothesis on `c`.

The hypothesis can always be met by passing to the polynomial ring. In `R[u]` the element `1 − u²` is a unit times a monic polynomial, hence a non-zero-divisor (`Graph.isRegular_one_sub_X_sq`), and the formula holds for the indeterminate with no hypothesis at all.

> **Theorem (Ihara–Bass in `R[u]`).** With `u` the indeterminate of `R[u]`, the identity of `ihara_bass` holds unconditionally.
> Lean: `Graph.ihara_bass_polynomial`.

The remaining factor `det(1 + uJ)` depends only on how the reversal pairs the edges. When `rev` has no fixed points, the edges split into pairs `{e, rev e}`, the set `E` has even size, and in a basis adapted to the pairs `1 + uJ` is a block matrix whose determinant is `(1 − u²)^{|E|/2}`, one factor for each undirected edge (`Graph.det_one_add_smul_flip`). Substituting this gives Bass's form of the theorem.

> **Theorem (Bass's form).** If the reversal has no fixed points, then in `R[u]`,
> `(1 − u²)^|V| · det(1 − uB) = (1 − u²)^{|E|/2} · det((1 − u²) − uA + u²D)`.
> Lean: `Graph.ihara_bass_free`.

The docstring adds the familiar consequence `Z(u)⁻¹ = (1 − u²)^{|E|/2 − |V|} det(1 − uA + u²(D − 1))` once `1 − u²` may be inverted; the library states the cleared form above and does not state the inverted one. The conjunction `Graph.ihara_bass_statement` collects `ihara_bass` with, when the reversal has no fixed points, the evenness of `|E|`, the formula for `det(1 + uJ)` and Bass's form; it does not include `ihara_bass_polynomial`. The docstring of the module also cites Kotani and Sunada [kotani-sunada2000].

## The coordinate facts behind it

All the linear algebra of the formula lives in one small module, [`SylvesterBridge`](../quantum-observable-universe/lean/ElectricalNetworks/IharaBass/SylvesterBridge.lean), and it is the only place where the development touches coordinates. Mathlib proves the Weinstein–Aronszajn identity for matrices, and the module reads off the linear-map form through `LinearMap.toMatrix'`.

> **Theorem (Weinstein–Aronszajn with a scalar).** For linear maps `X : R^κ → R^ι` and `Y : R^ι → R^κ` between coordinate spaces and any scalar `c`,
> `c^|κ| · det(c − XY) = c^|ι| · det(c − YX)`.
> Lean: `IharaBass.det_smul_sub_comp_comm`.

The module also holds the smaller coordinate facts the chapter needs. The determinant of the scalar `c • 1` on `R^n` is `c^n` (`det_smul_one`), with no rank condition. An involution that swaps the two halves of `O ⊕ O` gives `det(1 + uJ) = (1 − u²)^|O|`, by factoring the block map into a unipotent lower part and an upper part (`det_one_add_smul_funLeft_swap`); this is the computation behind Bass's form. The trace is the sum of the diagonal entries (`trace_eq_sum_diag`). Finally, the predicate `Intertwines φ f f'` says that `f'` is the image of `f` under a ring map `φ`, and for such a pair the determinant commutes with the change of ring (`det_intertwines`) and the coefficient of `Y` in `det(1 + Y g)` is the trace of `g` (`coeff_det_one_add_X_smul_one_of_intertwines`). These two facts carry the Newton identities of the next sections.

## Traces count walks

The determinant formula says nothing yet about walks. The bridge is the trace of a power of `B`, which counts closed walks in the usual way, except that the walks are now forced to avoid backtracking. In the module [`WalkCount`](../quantum-observable-universe/lean/ElectricalNetworks/IharaBass/WalkCount.lean), an edge `f` may follow `e` when `s f = t e` and `f ≠ rev e` (`Graph.Follows`), and a non-backtracking walk of length `n` is a tuple `w : Fin (n + 1) → E` in which each edge may follow the one before it (`Graph.IsNBWalk`).

> **Theorem (traces count closed non-backtracking walks).** Over any commutative ring, `tr(Bⁿ)` is the number of tuples `w : Fin (n + 1) → E` with `w 0 = w n` that are non-backtracking walks.
> Lean: `Graph.trace_hashimoto_pow`.

The condition `w 0 = w n` deserves a word, because it is what makes the count the right one. The last edge of the tuple is the first edge again, so the turn from the next-to-last edge back to the first is also required to be non-backtracking. For `n ≥ 1` these tuples are therefore exactly the based closed non-backtracking walks without a tail. The proof expands `(Bⁿ x) e` as a sum over walks starting at `e` (`Graph.hashimoto_pow_apply`) and reads the trace off the diagonal. The module [`Newton`](../quantum-observable-universe/lean/ElectricalNetworks/IharaBass/Newton.lean) names this number `N_k = Graph.walkCount k`.

## Newton's identities without logarithms

Over the complex numbers one would take the logarithm of `det(1 − uK)` and read off the traces of the powers of `K`. That route needs division by integers, and the library avoids it. The module [`KernelNewton`](../quantum-observable-universe/lean/ElectricalNetworks/IharaBass/KernelNewton.lean) works with an operator given by a kernel, `(K x) i = Σ_j b i j · x j` (`IharaBass.kerEnd`); the docstring observes that every endomorphism of `ι → R` has this form.

> **Theorem (Newton's identities for `det(1 − uK)`).** Write `P(u) = det(1 − uK)` in `R[u]` and `c_m` for its coefficients. Then `u^{m+1}` divides `P′ + P · Σ_{k ≤ m} tr(K^{k+1}) u^k`, and in coefficients `m · c_m + Σ_{k < m} c_{m − (k+1)} · tr(K^{k+1}) = 0`.
> Lean: `IharaBass.kernel_newton_dvd`, `IharaBass.kernel_newton`.

As the module docstring sketches it, the proof replaces the logarithm by Taylor's formula. Shifting `u` to `u + Y` gives `P(u + Y) = P(u) + Y P′(u) + O(Y²)`, and modulo `u^{m+1}` the operator `1 − uK` has the truncated geometric series as an inverse. Composing with that inverse turns the shifted operator into `1 − Y KU`, whose determinant has `−tr(KU)` as its coefficient of `Y`. Everything happens in quotient rings of polynomial rings, and the transfer between them is the `Intertwines` calculus of the previous module, extended here with lemmas for sums, products, powers and scalar multiples and with the trace analogue `trace_intertwines`.

The Hashimoto operator is the kernel operator whose kernel is `1` when `f` may follow `e` and `0` otherwise (`Graph.hashimoto_eq_kerEnd`). Combining this with the walk count gives the identities for the graph.

> **Theorem (Newton's identities for the Ihara determinant).** With `c_m` the coefficients of `det(1 − uB)` and `N_k` the number of closed non-backtracking walks of length `k`, for every `m`, `m · c_m + Σ_{k < m} c_{m − (k+1)} · N_{k+1} = 0`, over any commutative ring.
> Lean: `Graph.ihara_newton`, with the congruence form `Graph.ihara_newton_dvd`.

Since `c_0 = 1`, the identities determine each coefficient of `det(1 − uB)` from the earlier ones and the walk counts whenever `m` can be cancelled in `R`. Over a ring where it cannot, the identities still hold, and they are all the library asserts at this stage.

## The Euler product

The Ihara zeta function is defined as a product over prime walks, and the last three modules show that `det(1 − uB)` is that product. The general machinery comes first, in [`PeriodicOrbits`](../quantum-observable-universe/lean/ElectricalNetworks/IharaBass/PeriodicOrbits.lean), for any map `T : Ω → Ω` with weights `φ : Ω → R`. A periodic orbit `c` has a length `|c|` and a weight `w(c)`, the product of `φ` over its points (`PeriodicOrbits.orbitWt`), and the weighted count of points of period `k` is `Z k = Σ_{T^k x = x} φ(x) φ(T x) ⋯ φ(T^{k−1} x)`.

> **Theorem (Newton's recursion for the orbit product).** Let `S` be a finite set of periodic orbits that contains every orbit of length at most `N`, and suppose each set of points of a given nonzero period is finite. Then for `m ≤ N` the coefficients `q_m` of `∏_{c ∈ S} (1 − w(c) u^{|c|})` satisfy `m q_m + Σ_{k < m} q_{m − (k+1)} Z(k+1) = 0`.
> Lean: `PeriodicOrbits.euler_newton`.

Two lemmas make this work. Sorting the points of period `n` by their orbits gives `Z n = Σ_{|c| ∣ n} |c| · w(c)^{n/|c|}` (`periodic_sum_eq`), and the logarithmic derivative of the product is written without a division (`X_mul_derivative_prod`). Because the statement only concerns coefficients up to `N`, nothing has to converge. A recursion of this form determines its solution only when integers can be cancelled, and the module records exactly that: if no positive integer is a zero divisor in `R`, two sequences with the same constant term that satisfy the same recursion up to `N` agree up to `N` (`coeff_eq_of_newton`).

The module [`EulerProduct`](../quantum-observable-universe/lean/ElectricalNetworks/IharaBass/EulerProduct.lean) applies this to the shift on sequences `ℕ → ι`. A periodic sequence is a closed walk, and a periodic orbit of the shift is a primitive closed walk up to rotation, of which there are finitely many of each bounded length (`IharaBass.finite_orbits`). The trace of a power of `K` is the weighted count of closed walks (`trace_kerEnd_pow`), so both `det(1 − uK)` and the orbit product satisfy the same recursion.

> **Theorem (Euler product for `det(1 − uK)`).** If `S` is a finite set of periodic orbits of the shift containing all those of length at most `N`, then for `m ≤ N` the coefficient of `u^m` in `det(1 − uK)` equals that in `∏_{c ∈ S} (1 − w(c) u^{|c|})`.
> Lean: `IharaBass.det_kernel_eq_prod`.

The proof avoids the zero-divisor hypothesis of `coeff_eq_of_newton` with a familiar device. It first takes the generic weights, the variables of the polynomial ring `ℤ[b_{ij}]`, which has characteristic zero; there the recursion determines the coefficients. A ring map from that polynomial ring to `R`, under which the determinant commutes by `detPoly_map`, then gives the theorem for every commutative ring. For the Hashimoto kernel only the orbits in which each edge may follow the previous one have nonzero weight, and those have weight one (`Graph.orbitWt_of_mem`). The set `Graph.primes` of such orbits is the set of primitive closed non-backtracking tailless walks up to rotation.

> **Theorem (Ihara–Bass Euler product).** For the Hashimoto operator of a finite graph and a finite set `S` of primes containing all primes of length at most `N`, the coefficients of `u^m` for `m ≤ N` agree in `det(1 − uB)` and in `∏_{P ∈ S} (1 − u^{|P|})`.
> Lean: `Graph.ihara_euler_product`.

No walk of the graph is excluded, and loops and multiple edges are allowed. This is the sense in which `det(1 − uB)⁻¹` is the Ihara zeta function: its reciprocal agrees with the product over primes to every order.

## The exponential form

The last form trades the product for an exponential, and it is the one place where division is needed. Over a commutative `ℚ`-algebra, the module [`ExpForm`](../quantum-observable-universe/lean/ElectricalNetworks/IharaBass/ExpForm.lean) defines `logSeries z = Σ_k z_k u^k / k` in `R⟦u⟧` (`IharaBass.logSeries`), whose `k = 0` term vanishes because `1/0 = 0` in `ℚ`, and substitutes its negative into the exponential series.

> **Theorem (exponential form).** Over a commutative `ℚ`-algebra, in `R⟦u⟧`, `det(1 − uK) = exp(−Σ_{k ≥ 1} tr(K^k) u^k / k)`, and for a graph `det(1 − uB) = exp(−Σ_{k ≥ 1} N_k u^k / k)`.
> Lean: `IharaBass.detPoly_eq_exp`, `IharaBass.Graph.ihara_exp`.

The argument is the one already used twice: both sides have constant term `1` and satisfy Newton's recursion, the exponential by the chain rule for power series (`newton_exp`), and over a `ℚ`-algebra the recursion has only one such solution (`eq_exp_of_newton`). The docstring is explicit that the rationals serve only to write the statement; the same information over every commutative ring is `kernel_newton`.

The four forms are gathered into one declaration in [`EulerStatements`](../quantum-observable-universe/lean/ElectricalNetworks/IharaBass/EulerStatements.lean): finiteness of the primitive walks of bounded length, the Euler product for a kernel, the Euler product for a graph, and, under an `Algebra ℚ R` instance, both exponential forms (`IharaBass.euler_product`).

## The modules of this chapter

[`SylvesterBridge`](../quantum-observable-universe/lean/ElectricalNetworks/IharaBass/SylvesterBridge.lean) holds the Weinstein–Aronszajn identity for linear maps and every other fact about coordinates, including the change-of-ring lemmas for the determinant. [`Basic`](../quantum-observable-universe/lean/ElectricalNetworks/IharaBass/Basic.lean) defines a graph with a reversal and its operators and proves the Ihara–Bass formula, unconditionally in `R[u]` and in Bass's form when the reversal has no fixed points. [`WalkCount`](../quantum-observable-universe/lean/ElectricalNetworks/IharaBass/WalkCount.lean) shows that the traces of the powers of the Hashimoto operator count closed non-backtracking walks. [`KernelNewton`](../quantum-observable-universe/lean/ElectricalNetworks/IharaBass/KernelNewton.lean) proves Newton's identities for `det(1 − uK)` without logarithms, and [`Newton`](../quantum-observable-universe/lean/ElectricalNetworks/IharaBass/Newton.lean) specialises them to the Hashimoto operator. [`PeriodicOrbits`](../quantum-observable-universe/lean/ElectricalNetworks/IharaBass/PeriodicOrbits.lean) proves Newton's recursion for a product over the periodic orbits of any map, [`EulerProduct`](../quantum-observable-universe/lean/ElectricalNetworks/IharaBass/EulerProduct.lean) uses it with generic weights to prove the Euler product of `det(1 − uK)` and of the Ihara determinant over every commutative ring, and [`ExpForm`](../quantum-observable-universe/lean/ElectricalNetworks/IharaBass/ExpForm.lean) gives the exponential form over a `ℚ`-algebra. [`EulerStatements`](../quantum-observable-universe/lean/ElectricalNetworks/IharaBass/EulerStatements.lean) collects the Euler product results in a single statement.
