Let $R$ be a commutative ring, $q \in R$ a unit, $d \geq 1$ and $V = R^d$. Let $K$ be the diagonal matrix $\mathrm{diag}(q^{1-d}, q^{3-d}, \dots, q^{d-1})$ and $[d]$ its trace, let $\rho$ be the action of the Hecke algebra $H_n(R, q)$ on $V^{\otimes n}$ through Jimbo's braiding, and let $\operatorname{qtr}_n(x) = \operatorname{Tr}(K^{\otimes n}\rho(x))$ be the quantum trace, as in [the theorem on closed braids](#meqou-foundations:thm:braid-closure-quantum-trace).

**Statement**

*For $n \geq 1$ put $W = V^{\otimes n}$ and $W' = \mathrm{Hom}_R(W, R)$, with the caps $\epsilon(\varphi \otimes w) = \varphi(w)$ and $\epsilon'(w \otimes \varphi) = \varphi(K^{\otimes n} w)$. These make $W'$ a two-sided dual of $W$. Let $A = W \otimes W'$ be the Frobenius algebra of [the closed-trace theorem](#thm:mass-is-closed-trace), with the integral $\int_A = \epsilon'$, and let $\varrho_x \colon R \to A$ be the cycle that names $\rho(x)$.*

1. *For every $x \in H_n(R, q)$, $\mathfrak{m}(\varrho_x) = \operatorname{qtr}_n(x)$.*
2. *For a braid word $\beta$ on $n$ strands, $\mathfrak{m}(\varrho_\beta)$ is the state sum of the closure of $\beta$.*
3. *If $z\,[d] = q^d$ and $\mathrm{tr}$ is a Markov trace with parameter $z$, then $\mathfrak{m}(\varrho_x) = [d]^n\, \mathrm{tr}(x)$.*
4. *An operator on $V$ that commutes with the generators $E_1, \dots, E_{d-1}$ and $F_1, \dots, F_{d-1}$ of $U_q(\mathfrak{gl}_d)$ is a scalar.*

So the mass of a closed braid is a linear function of the operator by which the braid acts, and it is the trace that closes the strands. The Markov trace is not chosen as an integral: it is the counit of $A$ read on the cycles $\varrho_x$, up to the factor $[d]^n$. For $n = 1$ and $d = 2$ the algebra $A$, after the two basis vectors of $V$ are exchanged, is the one in [the proposition on the Nakayama twist](#meqou-standard-model:prop:higgs-frobenius-nakayama), where $K = \mathrm{diag}(q, q^{-1})$. By item 4, closing a strand with an operator inserted that commutes with the quantum group is a scalar multiple of closing it with nothing inserted. So by item 4 of the closed-trace theorem, if normalised integrals on all numbers of strands are compatible with adding a strand in this way, $[d]^n$ times the one on $n$ strands takes the value $\mathfrak{m}(\varrho_x)$ on $\varrho_x$.

The mass is an element of $R$, linear in the operator, and no absolute value is taken. It is unchanged when $\beta$ is conjugated, and $q^{-d\,w(\beta)}\,\mathfrak{m}(\varrho_\beta)$, with $w(\beta)$ the exponent sum, is unchanged also when a strand is added with one crossing. For $d = 2$, dividing this number by $[2]$ once for each component of the closure gives the mass of the braid class in [the definition of mass](#def:mass-identity).
