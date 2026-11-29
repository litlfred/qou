**Proof sketch.** The proof proceeds in the rigid :refterm[monoidal category]{#monoidal-category} underlying the quantum
observable universe.  Let $A$ denote the Frobenius--Hopf object
representing the gauge-bundle data of $(\mathbf{C}, \varTheta, G, \mathcal{S})$.

The tangent algebra $T(A) := \mathrm{Sym}_A(\Omega^1_{A/R})$ is an object of the
ambient category, and for $A = \mathcal{O}(G)$ it is the coordinate Hopf algebra of
the tangent group $TG$, with Hopf data $(\Delta', \varepsilon', S')$ for which the
structure map $A \to T(A)$ and the augmentation $T(A) \to A$ are Hopf maps.

*No Frobenius form at level $n \ge 1$.*
The statement does not ask for a Frobenius form on $T(A)$; it asserts that $\mathcal{O}(TG)$ has no nonzero integral. For the additive group this is a direct computation: if $\lambda\colon k[X] \to k$ satisfies $(\mathrm{id}\otimes\lambda)\Delta(p) = \lambda(p)\,1$, then applying it to $\Delta(X^n) = \sum_i \binom{n}{i} X^i \otimes X^{n-i}$ and comparing the coefficients of $X^i$, $1 \le i \le n$, gives $\binom{n}{i}\lambda(X^{n-i}) = 0$; in characteristic zero $\lambda(X^m) = 0$ for every $m \ge 0$, so $\lambda = 0$. The same computation, variable by variable, kills every integral on $\mathcal{O}(\mathrm{Lie}(G)) = \mathrm{Sym}(\mathrm{Lie}(G)^*)$.

*Geometric realisation.*
Applying the fibre functor $\tau\colon \mathbf{C} \to \mathrm{Vect}_k$
recovers the geometric data: $\tau(T(A))$ is the space of sections of the
tangent bundle $T\mathcal{S}$, the frame bundle $P'$ is the geometric counterpart of the Hopf
structure on $T(A)$, and the connection $A'$ is the image under $\tau$
of the comultiplication $\Delta'$.  $\square$

The step not carried out is the passage from the normal vector subgroup $\mathrm{Lie}(G) \subset TG$ to $TG$ itself: one needs that a commutative Hopf algebra with a nonzero integral, which is co-Frobenius by \cite{lin1977}, cannot have $\mathcal{O}(\mathrm{Lie}(G))$ as the coordinate algebra of a normal subgroup with $\dim G \ge 1$ in characteristic zero.
