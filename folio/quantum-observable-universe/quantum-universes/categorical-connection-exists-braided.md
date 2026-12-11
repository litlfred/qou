*Let $(\mathbf{C}, A, \tau)$ be a quantum universe whose category $\mathbf{C}$ is preadditive, with $\otimes$ additive in each variable, and suppose the multiplication $\mu \colon A \otimes A \to A$ has a kernel (for instance, $\mathbf{C}$ abelian). Put $\Omega^1_{u}(A) = \ker\bigl(\mu \colon A \otimes A \to A\bigr)$ and let $d \colon A \to \Omega^1_{u}(A)$ be the morphism $1 \otimes \mathrm{id}_A - \mathrm{id}_A \otimes 1$ (composed with the unitors, and corestricted to the kernel, through which it factors by unitality). Then:*

1. *$\Omega^1_u(A)$ is an $A$-bimodule object, with left action $a \cdot (x \otimes y) = ax \otimes y$ and right action $(x \otimes y) \cdot b = x \otimes yb$ restricted to the kernel;*
2. *$d$ satisfies the Leibniz rule $d(ab) = a\,db + da\,b$, that is $d \circ \mu = \lambda \circ (\mathrm{id}_A \otimes d) + \rho \circ (d \otimes \mathrm{id}_A)$ with $\lambda, \rho$ the two actions: the bimodule form of the Leibniz triangle of [categorical connections](#def:categorical-connection);*
3. *$(\Omega^1_u(A), d)$ is universal: every morphism $\delta \colon A \to M$ into an $A$-bimodule object that satisfies the Leibniz rule factors uniquely as $\delta = \varphi \circ d$ with $\varphi$ a bimodule morphism;*
4. *$d = 0$ only when $\Omega^1_u(A) = 0$.*

*In particular every such quantum universe admits a categorical connection in the bimodule sense, $\nabla_0 = d$, and it is not the zero morphism when $\Omega^1_u(A) \neq 0$.*

No braiding, no abelian structure and no exactness of $\otimes$ enter: only additivity of $\otimes$ on morphisms and the kernel of $\mu$. For the category of vector spaces this is the universal first-order differential calculus of an algebra \cite{beggs-majid2020}, and for a commutative algebra its quotient by the commutator relations is the module of Kähler differentials of [the commutative case](#prop:categorical-connection-exists).
