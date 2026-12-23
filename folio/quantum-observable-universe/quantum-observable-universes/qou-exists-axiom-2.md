Let $R$ be a commutative ring. The Lie algebra $\mathfrak{sl}_2(R)$ of traceless $2 \times 2$ matrices acts on itself by $y \cdot x = [y, x]$. For a unit $q \in R$ and $n \ge 0$ let $V_{n/2}$ be the type-1 module of $U_q(\mathfrak{sl}_2)$ of highest weight $q^n$, free over $R$ with basis $v_0, \dots, v_n$ and
$$
K v_i = q^{n-2i} v_i, \qquad E v_{i} = [n-i+1]\, v_{i-1}, \qquad F v_i = [i+1]\, v_{i+1},
$$
where $v_{-1} = v_{n+1} = 0$ and $[m] = q^{m-1} + q^{m-3} + \dots + q^{1-m}$. Write $\mathbf{1} = V_0$ for the trivial module.

1. The invariant vectors of $\mathfrak{sl}_2(R)$ are the matrices $\mathrm{diag}(a, -a)$ with $2a = 0$. So $\mathrm{Hom}(\mathbf{1}, \mathfrak{sl}_2(R)) = 0$ exactly when $2$ is not a zero divisor in $R$; in particular this holds over an integral domain in which $2 \ne 0$.
2. As an $\mathfrak{sl}_2$-module, the adjoint module is $V_1$ at $q = 1$, with $H$ acting on $v_i$ by the weight $2 - 2i$: the basis $v_0 = E$, $v_1 = -H$, $v_2 = -F$ of $\mathfrak{sl}_2(R)$ identifies the two.
3. For every unit $q$, the maps $\mathbf{1} \to V_1$ are $1 \mapsto a v_1$ with $(q + q^{-1})\, a = 0$. So $\mathrm{Hom}(\mathbf{1}, V_1) = 0$ exactly when $q + q^{-1}$ is not a zero divisor in $R$.
4. Let $R$ be a field and $q$ not a root of unity. The modules $V_{n/2}$ are simple, and every simple finite-dimensional module on which the eigenvalues of $K$ are powers of $q$ is isomorphic to exactly one of them, the one of the same dimension. Moreover $\mathrm{Hom}(\mathbf{1}, V_{n/2}) = 0$ for every $n \ge 1$.

**Remark.** Part 4 needs a field: if $I$ is a proper non-zero ideal of $R$, then $I\, V_{n/2}$ is a proper non-zero submodule, so no $V_{n/2}$ is simple. None of the statements concerns the adjoint coaction of $\mathcal{O}_q(G)$ on itself. That coaction fixes the unit element, so it always has non-zero invariants, the class functions. The bracket argument for part 1 is step (3) of the proof of the [fibre-adjoint involution](#prop:fiber-adjoint-involution).
