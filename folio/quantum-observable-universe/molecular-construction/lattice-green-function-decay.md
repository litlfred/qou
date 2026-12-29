Let $d \geq 3$, and let $w$ be a finitely supported function on $\mathbb{Z}^d$ with $w(y) \geq 0$ and $w(-y) = w(y)$, whose support generates $\mathbb{Z}^d$. Its Laplacian is $(Lf)(x) = \sum_y w(y)\,\bigl(f(x) - f(x+y)\bigr)$. Put
$$\psi(\theta) = \sum_y w(y)\,\bigl(1 - \cos(y\cdot\theta)\bigr), \qquad G(x) = \frac{1}{(2\pi)^d}\int_{[-\pi,\pi]^d} \frac{\cos(x\cdot\theta)}{\psi(\theta)}\,d\theta,$$
and let $\mathcal{Q}(\theta) = \sum_y w(y)\,(y\cdot\theta)^2$.

1. *$G$ is the Green function of $L$: it is the only function on $\mathbb{Z}^d$ with $LG = \delta_0$ that tends to zero at infinity.*
2. *The form $\mathcal{Q}$ is positive definite, so $\mathcal{Q}(\theta) = |A\theta|^2$ for some $A \in \mathrm{GL}_d(\mathbb{R})$. With the length $|x|_w = |(A^{\mathsf T})^{-1}x|$,*
$$|x|_w^{\,d-2}\;G(x) \;\longrightarrow\; \frac{\Gamma\!\left(\tfrac d2 - 1\right)}{2\,\pi^{d/2}\,|\det A|} \qquad (x \to \infty).$$
3. *If $\mathcal{Q}(\theta) = c\,|\theta|^2$, then $|x|^{d-2}\,G(x) \to \Gamma(\tfrac d2 - 1)\,/\,(2c\,\pi^{d/2})$ for the Euclidean length. For the nearest-neighbour Laplacian of $\mathbb{Z}^d$ with unit weights, $c = 2$; in three dimensions the limit is $1/(4\pi)$.*
4. *On the face-centred cubic lattice, placed so that its twelve nearest neighbours are the vectors $(\pm1, \pm1, 0)$ and their permutations, these vectors generate only the sublattice of index $2$ of points with even coordinate sum, so write each point as $X(n) = n_0(0,1,1) + n_1(1,0,1) + n_2(1,1,0)$ with $n \in \mathbb{Z}^3$. Let $w$ give weight $1$ to the twelve nearest-neighbour vectors written in these coordinates $n$; its support generates $\mathbb{Z}^3$. Then its Green function satisfies $|X(n)|\,G(n) \to 1/(8\pi)$, where $|X(n)|$ is the Euclidean length of the position.*

So the Green function of every such Laplacian decays with the power $2 - d$, whatever the range and the weights. The weights enter only through the length $|\cdot|_w$ and the constant. For the simple cubic lattice in three dimensions the result goes back to the study of the lattice integrals by Watson \cite{watson1939-triple} and Joyce \cite{joyce1998}.
