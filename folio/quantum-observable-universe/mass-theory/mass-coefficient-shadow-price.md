*Conjecture. Each coefficient of the QOU mass formula
is the shadow price (LP dual variable) of the corresponding
partition's Frobenius positivity constraint in a
partition-indexed operator-selection program.*

**Note (scope of the program).** The statement is about a program whose
Frobenius positivity constraints are indexed by **partitions** $\lambda \vdash n$
— one per Wedderburn block. It is **not** a claim about
[the operator-selection LP](#prop:operator-selection-lp) as that block states
it, which indexes its constraints by **NF basis element** ($d = n!$ of them, so
six against three partitions at $n = 3$). Two consequences follow, and neither
is a claim that the coefficients are wrong:

1. **The net-constraint dual of the NF-indexed LP carries no shadow price.** Since
   the NF basis contains the identity, its first Frobenius row *is* the
   objective vector, so that program minimises $t \cdot x$ subject to
   $t \cdot x \ge 0$ (item 1 of [the operator-selection LP](#prop:operator-selection-lp)), and $(y_0, y, w) = (0, e_1, 0)$
   is a dual-feasible certificate of value $0$ (item 3). Two facts constrain $y_0$ at
   dual-feasible points with no active box constraint ($w = 0$). If some feasible
   point has objective $0$, the optimal value is $0$ and every such point has
   $n_{\mathrm{target}}\, y_0 \le 0$ (item 4). If the Gram matrix has a radical
   vector $v$ with $\sum_j v_j \neq 0$, pairing the dual equality with $v$ gives
   $y_0 = 0$ at every such point, for every $n_{\mathrm{target}}$ (Lean
   `QOU.ParticleInteractions.y_0_eq_zero_of_radical`); at $H_3$ the $q$-antisymmetriser is such a vector,
   with $\sum_j v_j = -(q-1)(q^2-q+1) \neq 0$ for $q \neq 1$, by exact computation
   in $\mathbb{Q}(q)$. Whether a zero-objective feasible point exists for every
   $n$ and $q$ is open. Any quantity recovered by dividing by $y_0^\ast$ is
   undefined wherever $y_0^\ast = 0$ — see
   [the degeneracy of the program](#rem:operator-selection-lp-degeneracy).
2. **The per-partition Frobenius duals are a separate question and are not
   contradicted.** At $H_3$ the committed partition-indexed solve gives
   $y^\ast_{(3)} = y^\ast_{(2,1)} = 1$ and $y^\ast_{(1^3)} = 0$, so
   $c_\lambda = y^\ast_\lambda\, m_e$ is satisfiable on the nonzero blocks. The
   vanishing block is the $\mathrm{SU}(2)$ specialisation, not a failure of the
   pairing: every $\ell(\lambda) \ge 3$ weight vanishes identically, which is
   why a partition-indexed program must be posed on the two-row quotient.

**Note (closed-form shifted weight vs. LP dual).** The closed-form formula often paired with this
proposition evaluates
$y_\lambda = w_\lambda/d_\lambda - 1/[k]_q!$ in closed form and **solves no
program**. Its $1/[k]_q!$ term is $\min_\lambda (w_\lambda/d_\lambda)$, so it
subtracts a constant that zeroes exactly the two one-dimensional blocks
$(k)$ and $(1^k)$ at every level; it is not the dual variable of any
normalisation constraint, and it is not $y_0^\ast$, which is $0$.

**Evidence.** In the Wedderburn basis the Frobenius Gram matrix is block diagonal, $G = \bigoplus_\lambda (w_\lambda/d_\lambda)\, I_{d_\lambda^2}$ with $w_\lambda = \dim_q(\lambda)^2/[k]_q!$, so a Frobenius positivity constraint posed per block reads $\langle \Phi, \pi_\lambda\rangle_F = (w_\lambda/d_\lambda)\,\mathrm{tr}(\Phi_\lambda) \geq 0$, one constraint per partition. Its dual is $\max\, n_{\mathrm{target}}\, u_0$ subject to $u_0 + (w_\lambda/d_\lambda)\,u_\lambda \leq w_\lambda/d_\lambda$ and $u_\lambda \geq 0$, and at $H_3$ the solve gives the duals $(1, 1, 0)$ quoted above. What is not derived is the factorisation $u^\ast_\lambda = C_\lambda\, S_\lambda(Z, N, A)$ into a $q$-integer constant and a scaling function classified by the sign of the content sum, the linear independence of the scaling functions (orthogonality of the blocks does not give it), and the identification of each mass-formula coefficient with one $u^\ast_\lambda$.
