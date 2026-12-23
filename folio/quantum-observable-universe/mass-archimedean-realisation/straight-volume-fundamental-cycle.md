Let $n \ge 1$, and let $W$ be a real vector space of dimension $n + 1$ with a volume form $\omega \ne 0$, that is, an alternating form in $n + 1$ arguments. A *geometry* of dimension $n$ on a Hausdorff space $Y$ is a map $L \colon Y \to W$ that induces the topology of $Y$ and has its image in a hyperplane $\{\varphi = 1\}$, for a linear form $\varphi$. Suppose that the image contains a neighbourhood in the hyperplane of each of its points. The *hull* of points $v_0, \dots, v_r$ of $Y$ is the set of $y$ for which some positive multiple of $L(y)$ is a combination of the $L(v_i)$ with coefficients $\ge 0$. For $n + 1$ points it is a *geodesic simplex*, and its *orientation* is the sign of $\omega(L(v_0), \dots, L(v_n))$. For $y \in Y$, the *degree* $\deg(v; y)$ is the orientation of $v = (v_0, \dots, v_n)$ if $y$ is in the hull, and $0$ if it is not.

Euclidean space, placed at height $1$ in $\mathbb{R} \times \mathbb{R}^n$, is an example. So is hyperbolic space, when each point of the hyperboloid in $\mathbb{R} \times \mathbb{R}^n$ is moved along its ray from the origin to height $1$.

Let $\nu$ be a Borel measure on $Y$, and suppose that $L^{-1}(H)$ has measure zero for each linear hyperplane $H \subset W$ and that geodesic simplices have finite measure. The *signed volume* $\operatorname{vol}(v)$ of $v = (v_0, \dots, v_n)$ is the measure of the hull times the orientation. Suppose that $Y$ is second countable.

Let $p \colon Y \to M$ be a surjective covering onto a compact Hausdorff space such that any two points of a fibre are related by a homeomorphism $f$ of $Y$ with $p f = p$ that preserves $\nu$ and the degree: $\deg(f v; f y) = \deg(v; y)$. For instance, $M$ is a closed oriented hyperbolic manifold $\Gamma \backslash \mathbb{H}^n$.

A *small positive simplex* around $x \in Y$ is a continuous map $\tau \colon \Delta^n \to Y$ that maps each face of $\Delta^n$ into the hull of the vertices of that face, such that $x$ is in the hull of all vertices but in no hull of a face, the vertices have orientation $+1$, and the image and the hull of $\tau$ lie in an open set on which $p$ is injective.

1. *Volume.* There is a Borel measure on $M$ that gives $p(S)$ the measure $\nu(S)$ for each measurable $S \subseteq Y$ on which $p$ is injective and whose image is measurable. In particular, $\operatorname{Vol}(M)$ is the volume of any measurable set that contains one point of each fibre.
2. *Orientation.* $M$ is an $n$-manifold, with a unique orientation whose class at each point $y$ is that of $p \circ \tau$ for every small positive simplex $\tau$ around a point over $y$.
3. *Counting.* Let $z = \sum_\sigma a_\sigma \sigma$ be a real singular cycle in the fundamental class $[M]$ of this orientation. For each $\sigma \colon \Delta^n \to M$ choose a lift $\tilde\sigma \colon \Delta^n \to Y$, with vertices $\tilde\sigma_0, \dots, \tilde\sigma_n$. Then
$$
\sum_\sigma a_\sigma \operatorname{vol}(\tilde\sigma_0, \dots, \tilde\sigma_n) \;=\; \operatorname{Vol}(M) < \infty .
$$
4. *Simplicial volume.* If every geodesic simplex of $Y$ has volume at most $v$, then $\operatorname{Vol}(M) \le v \, \lVert M \rVert$, where $\lVert M \rVert$ is the infimum of $\sum_\sigma \lvert a_\sigma \rvert$ over the real cycles in $[M]$ \cite{gromov1982}.

For $Y = \mathbb{H}^3$ every geodesic simplex has at most the volume $v_3 \approx 1.01494$ of the regular ideal tetrahedron, and item 4 is the lower bound $\lVert M \rVert \ge \operatorname{Vol}(M)/v_3$ of Gromov and Thurston \cite{gromov1982, thurston1978}. [Equality holds](#thm:gromov-thurston-volume).
