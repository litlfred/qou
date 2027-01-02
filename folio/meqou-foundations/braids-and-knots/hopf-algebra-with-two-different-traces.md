A diagram on a plane has two ways to close a strand: to the left and to the right. On a sphere the two closed diagrams are the same, because one can move the strand around the back. So a theory for diagrams on a sphere must give the same value to both. Barrett and Westbury gave an example where the two values are different, although every other condition holds. So this condition does not follow from the other ones. Here we state their example over commutative rings.

*The condition.* Let $F$ be a commutative ring and $A$ a Hopf algebra over $F$ with the coproduct $\Delta$, the counit $\varepsilon$ and the antipode $\gamma$. Let $w \in A$ be a unit with
$$
  \gamma^2(a) = w\,a\,w^{-1} \ (a \in A) , \qquad \Delta(w) = w \otimes w , \qquad \gamma(w) = w^{-1} , \qquad \varepsilon(w) = 1 . \tag{1}
$$
The algebra is *spherical* \cite{barrett1993} if also
$$
  \mathrm{tr}(\theta\,w) = \mathrm{tr}(\theta\,w^{-1}) \tag{2}
$$
for every $A$-module $V$ that is finitely generated and projective over $F$, and every endomorphism $\theta$ of the $A$-module $V$. The two sides are the two traces of $\theta$.

*The algebra.* Let $r \ge 2$, and let $s \in F$ be a root of the cyclotomic polynomial $\Phi_{2r}$. Let $B$ be the algebra with the generators $X$, $K$ and the relations
$$
  K X = s\,X K , \qquad K^{4r} = 1 , \qquad X^r = 0 .
$$

**Statement.** *$B$ is a finitely generated $F$-module, and it is a Hopf algebra with*
$$
\begin{aligned}
  \Delta(K) &= K \otimes K , & \varepsilon(K) &= 1 , & \gamma(K) &= K^{-1} , \\
  \Delta(X) &= X \otimes K + K^{-1} \otimes X , & \varepsilon(X) &= 0 , & \gamma(X) &= -s\,X .
\end{aligned}
$$
*The element $w = K^2$ satisfies (1). If $4r \ne 0$ in $F$, then (2) is false for it: let $V$ be the free module of rank $4r$ with the basis $v_i$, $i \in \mathbb{Z}/4r$, and let $X v_i = 0$ and $K v_i = v_{i+1}$. For the endomorphism $\theta = K^{-2}$ of $V$ the two traces are $4r$ and $0$.*

If $F$ is an integral domain of characteristic zero, such as $\mathbb{C}$, then $s$ is a root of $\Phi_{2r}$ if and only if it is a primitive $2r$-th root of unity. There can also be modules of rank $1$ for which (2) is false: let $X = 0$ and $K = \zeta$, where $\zeta \in F$ with $\zeta^{4r} = 1$ and $\zeta^4 \ne 1$. Over $\mathbb{C}$ such $\zeta$ exist for every $r \ge 2$. The two traces of the identity are $\zeta^2$ and $\zeta^{-2}$.

**Earlier work.** This is Example 3.5 in the preprint \cite{barrett-westbury1993} of \cite{barrett1993}, over $\mathbb{C}$ and with the modules of rank $1$. The algebra $B$ is a quotient of the quantum group of the upper triangular matrices in $\mathfrak{sl}_2$. What the two closures mean for a general category is explained in the glossary under [pivotal category](#meqou-annexes:rem:glossary-pivotal-category).
