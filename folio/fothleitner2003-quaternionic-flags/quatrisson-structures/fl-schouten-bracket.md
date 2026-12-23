One can define a standard Poisson structure on a manifold by giving a bi-vector field whose Schouten bracket with itself is zero. However, in order to reflect the geometry of our situation we will make use of 4-vector fields, for which we recall the following \cite{vaisman1994}:

**Proposition 3.2.** *Denoting $\bigwedge^i\chi(M)$ the space of $i$-vector fields on $M$, there exists a unique bracket, called the* Schouten bracket:

$$
[\cdot,\cdot]\colon\textstyle\bigwedge^p\chi(M)\times\bigwedge^q\chi(M)\to\bigwedge^{p+q-1}\chi(M)
$$

*which extends the usual Lie bracket of vector fields and is an $\mathbb{R}$-linear operation satisfying the following identities:*

1. *(Anti-Symmetry)* $[P,Q]=(-1)^{pq}[Q,P]$;
2. *(Leibniz)* $[P,Q\wedge R]=[P,Q]\wedge R+(-1)^{pq+q}Q\wedge[P,R]$;
3. *(Jacobi)* $(-1)^{p(r-1)}[P,[Q,R]]+(-1)^{q(p-1)}[Q,[R,P]]+(-1)^{r(q-1)}[R,[P,Q]]=0$.

The paper recalls this result from \cite{vaisman1994} and gives no proof. Here $\bigwedge^{-1}\chi(M)=0$, so $[f,g]=0$ for two functions.

The proposition is a statement about vector fields and functions only, and it holds in the following generality. A *Lie–Rinehart algebra* over a commutative ring $K$ is a commutative $K$-algebra $A$ and a Lie ring $L$ that is an $A$-module, together with an $A$-linear map $\rho$ from $L$ to the $K$-linear derivations of $A$, such that
$$
\rho([x,y])=\rho(x)\rho(y)-\rho(y)\rho(x),\qquad [x,f\,y]=f\,[x,y]+\rho(x)(f)\,y\qquad(x,y\in L,\ f\in A).
$$
For a manifold, $K=\mathbb{R}$, $A=C^\infty(M)$, $L=\chi(M)$ and $\rho(x)(f)=x(f)$.

**General form.** *Let $(A,L)$ be a Lie–Rinehart algebra over $K$. On the exterior algebra $\bigwedge_A L$ there is exactly one $K$-bilinear bracket of degree $-1$ with $[x,y]$ the Lie bracket and $[x,f]=\rho(x)(f)$ for $x,y\in L$ and $f\in A$, that satisfies* (1) *and* (2)*. It also satisfies* (3)*. If only $0\in A$ acts as zero on $L$, the condition on $[x,f]$ follows from the others.*

On a manifold of positive dimension, a function $a$ with $a\,x=0$ for every vector field $x$ is zero, since at each point some vector field does not vanish. So the last sentence applies, and the bracket is unique as stated in the proposition. In dimension $0$ there are no nonzero vector fields and the bracket is zero.
