*Let $K$ be a linearly ordered commutative ring that is Archimedean and in which every positive element is a unit. Let $p, t \in K$ be units with $0 < p < 1$ and $0 < t \le 1$, and put $Q = p^2$. For $w \in K$ and $n \in \mathbb{N}$ let*

$$
e_k(w) \;=\; \frac{(-1)^k\, Q^{k(k-1)/2}\, w^k}{(Q;Q)_k},
\qquad
E_n(w) \;=\; \sum_{k<n} e_k(w),
\qquad
\Phi_n(b, z) \;=\; \sum_{j<n} e_j(z)\, E_n(b\,Q^j),
$$

*be the partial sums of Euler's $q$-exponential and of the Hahn–Exton double sum, at stage $n$; here $(Q;Q)_k = \prod_{j=1}^{k}(1 - Q^j)$ is positive, hence a unit. For $k, m, s \in \mathbb{Z}$ define the lattice state, the symmetric kernel and, for a finitely supported $c : \mathbb{Z} \to K$, the transform*

$$
G_n(k) \;=\; t^k\, \Phi_n\bigl(Q t^2,\; Q^{k+1}\bigr),
\qquad
\mathsf{K}_n(m, k) \;=\; p^{m+k}\, G_n(m + k),
\qquad
(\mathcal{H}_n c)(k) \;=\; \sum_{s} \mathsf{K}_n(k, s)\, c(s).
$$

*Call a double sequence $f(M, n)$ in $K$* window-small *if for every $\eta > 0$ there is an $M_0$ such that for every $M \ge M_0$ there is an $n_0$ with $|f(M, n)| \le \eta$ for all $n \ge n_0$. In words, the error becomes as small as we like once the window is wide enough and then the stage is large enough. Then the following three double sequences are window-small, for all $m, s \in \mathbb{Z}$ and every finitely supported $c$.*

1. *(Orthonormality of the kernel.)*
$$
  \sum_{k=-M}^{M-1} \mathsf{K}_n(m, k)\, \mathsf{K}_n(k, s) \;-\; \delta_{ms}\, E_n(Q)^2 .
$$
2. *(Inversion.)*
$$
  \sum_{k=-M}^{M-1} \mathsf{K}_n(m, k)\, (\mathcal{H}_n c)(k) \;-\; c(m)\, E_n(Q)^2 .
$$
3. *(Plancherel.)*
$$
  \sum_{k=-M}^{M-1} (\mathcal{H}_n c)(k)^2 \;-\; \Bigl(\sum_{s} c(s)^2\Bigr)\, E_n(Q)^2 .
$$

These are the orthogonality relations, the inversion formula and the Plancherel identity of the $q$-Hankel transform on the Jackson lattice $p^{\mathbb{Z}}$, due to Koornwinder and Swarttouw \cite[Prop. 2.6 and §3]{koornwinderswarttouw1992}. They are stated here on cuts: no infinite series and no real number occurs, and every limit is replaced by a window-small error. The factor $E_n(Q)^2$ appears because the kernel is not normalised.

To connect this with the classical statement, work over $\mathbb{R}$ and take $t = p^\nu$ with $\nu \ge 0$. By Euler's identity $E_n(w) \to (w; Q)_\infty$. Hence $\Phi_n(b, z) \to (b;Q)_\infty\, {}_1\varphi_1(0; b; Q, z)$, and with $x = p^k$,
$$
\frac{G_n(k)}{E_n(Q)} \;\longrightarrow\; \frac{(Q^{\nu+1}; Q)_\infty}{(Q; Q)_\infty}\, x^\nu\, {}_1\varphi_1\bigl(0; Q^{\nu+1}; Q, Q x^2\bigr) \;=\; J^{(3)}_\nu(p^k; p^2),
$$
the Hahn–Exton (Jackson's third) $q$-Bessel function of [the connection-formula remark](#rem:hahn-exton-connection-prior-art), whose coefficients are those of [the second-order $q$-difference lemma](#lem:hahn-exton-second-order-qdifference). Dividing parts 1–3 by $E_n(Q)^2$, which tends to $(Q;Q)_\infty^2 > 0$, letting first the stage $n \to \infty$ at a fixed window and then the window $M \to \infty$, gives the classical relations for the kernel $p^{m+k} J^{(3)}_\nu(p^{m+k}; p^2)$; for part 1 this is \cite[Prop. 2.6, (2.11)]{koornwinderswarttouw1992} with base $p^2$ and $z = p^{\nu+1}$. This reading is classical and is not part of the formal statement. The theorem itself holds for every unit $t$ with $0 < t \le 1$, which in that reading means $\nu \ge 0$; the cited paper also treats $-1 < \nu < 0$.
