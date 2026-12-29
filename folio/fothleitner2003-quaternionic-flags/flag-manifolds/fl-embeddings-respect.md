The source states as Lemma 5.5: *The embeddings $f_{r,r+1}\colon\mathrm{Sp}(2)\hookrightarrow\mathrm{Sp}(n)$ respect the multiplicative 4-vector fields $\kappa$.* This is false for every $n\ge3$ and is withdrawn.

**The printed argument.** Straightforward. $\square$

> **Erratum E5.2** *(accepted by the author, 2026-12-18)*. False for $n\ge3$ in the reading "$f=f_{r,r+1}$ is a map of $4$-vector fields", $f_*\kappa_{\mathrm{Sp}(2)}(A)=\kappa_{\mathrm{Sp}(n)}(f(A))$, which is the reading [Proposition 5.6](#conj:fl-leaves-in-cells) needs for $F_w$ to be a tetraplectomorphism. The check below finds the obstruction.

**Check (this edition, erratum E5.2).** Write $\kappa(x)=R_{x*}(\mathrm{Ad}_x\Lambda-\Lambda)$, which is $L_{x*}\Lambda-R_{x*}\Lambda$. Since $f$ is a group homomorphism, $f\circ R_A=R_{f(A)}\circ f$ and $f_*\mathrm{Ad}_A=\mathrm{Ad}_{f(A)}f_*$, so with $g=f(A)$ and $\Lambda'=\Lambda_n-f_*\Lambda_2$ (the sum over the positive roots $(p,q)\ne(r,r+1)$):
$$
\kappa_{\mathrm{Sp}(n)}(g)-f_*\kappa_{\mathrm{Sp}(2)}(A)=R_{g*}\bigl(\mathrm{Ad}_g\Lambda'-\Lambda'\bigr).
$$
So the lemma holds at $A$ exactly when $\mathrm{Ad}_g\Lambda'=\Lambda'$.

For each pair $p<q$ let $V_{pq}\subset\mathfrak{sp}_n$ be the matrices with entry $u\in\mathbb{H}$ at $(p,q)$, $-\bar u$ at $(q,p)$ and $0$ elsewhere; then $E^{p,q},S^{p,q}_i,S^{p,q}_j,S^{p,q}_k$ is the basis $u=1,i,j,k$ of $V_{pq}$ and its term of $\Lambda$ is the volume element $\omega_{pq}$ of $V_{pq}\cong\mathbb{H}$. Take $n=3$, $r=1$, so $\Lambda'=\omega_{13}+\omega_{23}$, and $A=\begin{pmatrix}c&-s\\ s&c\end{pmatrix}$ with $c=\cos\theta$, $s=\sin\theta$, which lies in $\mathrm{Sp}(2)$. Then $\mathrm{Ad}_g$ preserves $W=V_{13}\oplus V_{23}$ and acts on the third-column entries $(u,v)$ by $(u,v)\mapsto(cu-sv,\,su+cv)$. Identify $W=\mathbb{H}\otimes\mathbb{R}^2$ with basis $x\otimes e_a$. The coefficient of $1\otimes e_1\wedge i\otimes e_1\wedge j\otimes e_1\wedge k\otimes e_2$ in $\mathrm{Ad}_g(\omega_{13}+\omega_{23})$ is $c^3s$ from $\omega_{13}$ and $(-s)^3c$ from $\omega_{23}$, and it is $0$ in $\omega_{13}+\omega_{23}$. So
$$
\mathrm{Ad}_g\Lambda'-\Lambda'\ne0\quad\text{whenever}\quad c^3s-s^3c=\tfrac14\sin4\theta\ne0,
$$
for example at $\theta=\pi/7$. Hence $f_*\kappa_{\mathrm{Sp}(2)}\ne\kappa_{\mathrm{Sp}(3)}\circ f$. The same block $V_{p r}\oplus V_{p,r+1}$ or $V_{r q}\oplus V_{r+1,q}$ exists for every $n\ge3$ and every $r$, so the lemma fails for all $n\ge3$. The cause: in the Poisson case of \cite{lu1999} the corresponding term is the symplectic form $\omega_1+\omega_2$ on $\mathbb{C}^2$, which is $\mathrm{U}(2)$-invariant, while the sum of the two quaternionic line volumes on $\mathbb{H}^2$ is not $\mathrm{Sp}(2)$-invariant (it is not even invariant under the real rotations). The identity does hold for $A$ in the normaliser of the diagonal subgroup, $\Sigma_2$ and the Weyl element, since those permute the $V_{pq}$ other than $V_{r,r+1}$ and act on each of these with determinant $1$. A numerical check of the coordinates of $\mathrm{Ad}_g\Lambda'-\Lambda'$ in a basis of $\mathfrak{sp}_3$ gives the same non-zero answer.

**No repair by changing $\Lambda$ (this edition).** For $n=3$ the requirement that both $f_{1,2}$ and $f_{2,3}$ respect $\kappa$ is the pair of linear conditions $\mathrm{ad}_X(\Lambda-f_{r*}\Lambda_2)=0$ for $X\in f_{r*}\mathfrak{sp}_2$, $r=1,2$, on $\Lambda\in\bigwedge^4\mathfrak{sp}_3$. The homogeneous part has trivial kernel (the two copies of $\mathfrak{sp}_2$ generate $\mathfrak{sp}_3$, and $\bigwedge^4\mathfrak{sp}_3$ has no invariants since $H^4(\mathrm{Sp}(3);\mathbb{R})=0$), and the inhomogeneous system has no solution. So no choice of $\Lambda$ makes the lemma true.

**In Lean (this edition).** For every $n\ge3$ and every pair of rows, neighbouring or not, the formula for the difference and the counterexample are in [erratum E5.2, formalised](#rem:erratum-e5-2-lean).
