*Let $\mathbf{C}$ be a braided monoidal category, linear over a commutative ring $k$, with a twist $\theta$ (a natural automorphism of the identity functor with $\theta_{X \otimes Y} = \beta_{Y,X} \circ \beta_{X,Y} \circ (\theta_X \otimes \theta_Y)$), and let $V$ be an object with $\theta_V = c\, \mathrm{id}_V$, $c \in k$.*

1. ***(Symmetric powers.)*** *Let $a \geq 1$ and let $\iota \colon Z \to V^{\otimes a}$ be a monomorphism such that, for each pair of neighbouring factors, the crossing $f$ of that pair satisfies $f \circ \iota = u\, \iota$ with the same $u \in k$. Then*

$$
\theta_Z = c^{\,a}\, u^{\,a(a-1)}\; \mathrm{id}_Z .
$$

2. ***(The value of $c$.)*** *If $\eta \colon \mathbf{1} \to V \otimes V$ satisfies $\beta_{V,V} \circ \eta = v\, \eta$, then $c^2 v^2\, \eta = \eta$. In particular let $u$ be a unit, and let the braiding have the Kauffman form $\beta_{V,V} = u\, \mathrm{id} + u^{-1}\, \eta \circ \epsilon$ with $\epsilon \circ \eta = -(u^2 + u^{-2})$. Then $v = -u^{-3}$ and $c^2\, \eta = u^6\, \eta$.*

3. ***(The case of $\mathfrak{sl}_2$.)*** *If $c = u^3$, then $\theta_Z = u^{a(a+2)}\, \mathrm{id}_Z$.*

4. ***(The case of $\mathfrak{sl}_3$.)*** *If $u = t^2$ and $c = t^8$, then $\theta_Z = t^{2a(a+3)}\, \mathrm{id}_Z$, and the exponent $2a(a+3)$ is $3\,(\lambda, \lambda + 2\rho)$ for $\lambda = a\, \omega_1$.*

No field, no semisimplicity and no condition on roots of unity is used. For the modules of $U_q(\mathfrak{sl}_2)$ take $u^2 = q$. The braiding of the two-dimensional module $V$ has the Kauffman form, and the simple module $V_a$ is the $a$-th symmetric power of $V$, on which each crossing acts by $u$. The choice $c = u^3$ among the solutions of item 2 is the standard ribbon structure, and item 3 is the value $u^{a(a+2)} = q^{\,2j(j+1)}$ for $a = 2j$, which is usually read off from the universal $R$-matrix \cite{kassel1995}.
