Let a nearly Kähler manifold be homogeneous, in the weak sense that some automorphism carries any given point to any other. This page shows that a Lie algebra belongs to each point, without the theorem that the automorphisms form a Lie group. It then shows that two such manifolds with the same algebra are related by a finite covering, if one of them is compact and simply connected.

*Notation.* The definitions are those of [the page of the four models](#prop:four-homogeneous-nearly-kahler-models). A strict nearly Kähler six-manifold $X$ is *homogeneous* if for all points $x, y$ there is an automorphism that carries $x$ to $y$. We say that $X$ is a *finite quotient* of $Y$, up to homothety, if there is a surjective map $p : Y \to X$ that is a homothety near each point, always with the same scale and the same sign of $J$, and a finite set $F$ of automorphisms of $Y$ with $p \circ f = p$ for $f \in F$, such that any two points of $Y$ with the same image are related by an element of $F$.

Let $X$ be homogeneous and $x \in X$. In a chart around $x$, let $\mathcal{F}$ be the space of the pairs $(y, A)$ of a point $y$ and an invertible linear map $A$ of the tangent space at $x$ to the tangent space at $y$. An isometry between open sets that preserves $J$ acts on $\mathcal{F}$; a smooth function on $\mathcal{F}$ is called *invariant* if all these local automorphisms preserve it. The Levi-Civita connection identifies the tangent space of $\mathcal{F}$ at $(x, 1)$ with $T_x X \oplus \mathrm{End}(T_x X)$. Let $\mathfrak{a}_x$ be the space of the vectors $(v, B)$ in it that annihilate all invariant functions. These are the *infinitesimal automorphisms* at $x$: $v$ is the value, and $B$ the derivative.

1. *The space $\mathfrak{a}_x$ is a Lie algebra with the bracket*
$$
  [(v, B), (v', B')] = \big(B v' - B' v ,\; [B, B'] - R(v, v')\big) ,
$$
*where $R(v, v') = [\nabla_v, \nabla_{v'}] - \nabla_{[v, v']}$ is the curvature at $x$. The projection $\mathfrak{a}_x \to T_x X$ is onto.*

2. *Let $\mathfrak{g} \subseteq \mathfrak{a}_x$ be a subalgebra for which $\mathfrak{g} \to T_x X$ is onto, and let $\mathfrak{h}$ be the kernel. Then $\mathfrak{h}$ has a complement $\mathfrak{m} \cong T_x X$ for which $(\mathfrak{g}, \mathfrak{h}, \mathfrak{m}, g_x, J_x)$ is [a nearly Kähler pair](#prop:nearly-kahler-pairs-of-dimension-six).*

3. *Let $Y$ be a second homogeneous strict nearly Kähler six-manifold, compact and simply connected, and $o \in Y$. Let $\mathfrak{l}$ be a real Lie algebra of finite dimension with homomorphisms $\mathfrak{l} \to \mathfrak{a}_o$ and $\mathfrak{l} \to \mathfrak{a}_x$, and let $\mathfrak{l} \to T_o Y$ be onto. Let $U : T_o Y \to T_x X$ be a linear map that carries the value in $T_o Y$ of each element of $\mathfrak{l}$ to its value in $T_x X$, with*
$$
  g_x(U v, U w) = c\, g_o(v, w) , \quad c > 0 , \qquad U J_o = \pm J_x U .
$$
*Then $X$ is a finite quotient of $Y$, up to homothety. In particular $X$ is compact.*

4. *Let $Y$ be as in item 3. If the isotropy algebras of $\mathfrak{a}_x$ and $\mathfrak{a}_o$ have the same dimension, and it is at least $2$, then $X$ is a finite quotient of $Y$, up to homothety.*

**Earlier work.** To find the symmetries of a geometric structure from the functions that they preserve on the space of frames is the method of Cartan. That the infinitesimal data at one point determine a homogeneous Riemannian space is a theorem of Singer \cite{singer1960}. In the work of Butruille \cite{butruille2010} a homogeneous space is $G/H$ for a Lie group $G$, and its universal covering is compact by the theorem of Myers. Here neither the group nor the compactness of $X$ is assumed. The compactness of $X$ follows from that of $Y$. Items 3 and 4 use the theorem of Ado, which is a classical fact that we do not prove.
