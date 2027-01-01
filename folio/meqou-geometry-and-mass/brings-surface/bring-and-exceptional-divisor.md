Several blow-ups appear in this chapter, and each has its own :refterm[exceptional divisor]{#meqou-foundations:exceptional-divisor}. This remark says how :refterm[Bring's surface]{#meqou-foundations:brings-surface} $\mathcal{B}$ is related to them.

**A point of the curve.** Blowing up a point of a smooth curve changes nothing: the exceptional divisor is one point, not a sphere. The branch points of the colour projection are smooth points of the [colour cubic](#prop:color-elliptic), so the curve needs no resolution.

**A point of the plane.** The colour cubic is a curve in the plane with coordinates $(X, z)$. Blowing up that plane at a branch point $z_c$ gives a sphere $\mathcal{S}_c \cong \mathbb{P}^1(\mathbb{C})$, whose points are the directions in the plane at that point. Near the branch point the curve is $z - z_c = c\,(X - X_c)^2 + \cdots$ with $c \neq 0$ ([intrinsic resolution](#rem:brings-intrinsic-resolution)), so it meets $\mathcal{S}_c$ in one point, the direction along which $z$ does not change to first order. There are six such spheres, one for each branch point.

**The vertex of the cone.** The affine cone $C(\mathcal{B})$ has one singular point, its vertex. Blowing up the vertex replaces it by the set of lines of the cone, which is $\mathcal{B}$ itself. So $\mathcal{B}$ is the exceptional divisor of its own cone, with self-intersection $-6$, the Euler number of [the link](#rem:bring-cone-link-unit-tangent-bundle).

**The two together.** The equation $\sum x_i^2 = 0$ on $\sum x_i = 0$ defines the cone of $2 \times 2$ matrices of determinant $0$. Blowing up its vertex gives $\mathbb{P}^1 \times \mathbb{P}^1$, and $\mathcal{B}$ lies in it as a curve of bidegree $(3,3)$. Each line $\{a\} \times \mathbb{P}^1$ is a sphere that meets $\mathcal{B}$ in three points, counted with multiplicity, and sending a point of $\mathcal{B}$ to the line through it is a map $\mathcal{B} \to \mathbb{P}^1$ of degree $3$. Pulled back along this map, the lines form the product $\mathcal{B} \times \mathbb{P}^1$, with $\mathcal{B}$ as the base and a sphere as each fibre.

These three points are not the three colours over $z = x_0/x_1$. The coordinates $x_0$ and $x_1$ have no common zero on $\mathcal{B}$, so $z$ has degree $6$ there, and the colour cubic is a quotient of $\mathcal{B}$ of genus one.

**Two pullback covers over $\mathbb{P}^1_R = \mathbb{P}(V)$ and the $V, W$-sector fibre action.** Over any commutative ring $R$, two distinct projective-line covers act on Bring's curve $\mathcal{B}_R$, with complementary symmetry and Euler-number behaviour on the Archimedean ($R = \mathbb{C}$) circle-bundle side:

```tex
\[
\begin{tikzcd}[row sep=2.6em, column sep=2.4em]
  S^3\;\bigl(e = -1\bigr)
    \ar[d, "\text{Hopf } S^1"']
  & S\bigl(\pi_3^*\mathcal{O}(-1)\bigr)\;\bigl(e = -3\bigr)
    \ar[l, "{\tilde{\pi}_3}"']
    \ar[d, "S^1"']
  & UT(\Sigma_4) = L(\mathcal{B})\;\bigl(e = -6\bigr)
    \ar[r, "{\tilde{z}_\sigma}"]
    \ar[d, "S^1"]
  & S^3\;\bigl(e = -1\bigr)
    \ar[d, "\text{Hopf } S^1"]
  \\
  \mathbb{P}(V) \cong \mathbb{P}^1_R
  & \mathcal{B}_R
    \ar[l, "{\pi_3\;(\deg 3,\; A_5)}"]
    \ar[r, equals]
  & \mathcal{B}_R
    \ar[r, "{z_\sigma\;(\deg 6,\; S_3)}"']
  & \mathbb{P}(R^2_\sigma) \cong \mathbb{P}^1_R
\end{tikzcd}
\]
```

1. **Cover A (degree-$3$ Segre ruling $\pi_3 \colon \mathcal{B}_R \to \mathbb{P}(V)$).** Pulling back the Hopf circle bundle ($e = -1$) along a degree-$3$ Segre ruling gives the circle bundle $S(\pi_3^*\mathcal{O}(-1))$ of Euler number $e = 3(-1) = -3$, i.e., minus the degree of the $g^1_3$ line bundle $L = \pi_3^*\mathcal{O}_{\mathbb{P}^1}(1)$. Because Bring's curve has bidegree $(3,3)$ in $\mathbb{P}^1 \times \mathbb{P}^1$, its two Segre rulings define two *distinct* $g^1_3$ pencils $L$ and $L'$ satisfying $L \otimes L' \cong K_{\mathcal{B}}$ ($g^1_3 + (g^1_3)' = K_{\mathcal{B}}$, not $2 g^1_3 = K_{\mathcal{B}}$); accordingly $L^{-1}$ is not a spin line bundle $K_{\mathcal{B}}^{-1/2}$, and $S(\pi_3^*\mathcal{O}(-1))$ is not a $2:1$ spin double cover of $UT(\Sigma_4)$ (rather, the two distinct $g^1_3$ circle bundles have Euler numbers summing to $-3 + (-3) = -6 = e(UT(\Sigma_4))$). This cover preserves the full binary icosahedral symmetry $2I \cong \mathrm{SL}_2(\mathbb{F}_5) \subset \mathrm{SU}(2)$ through the four-dimensional canonical representation $W_4 = H^0(\mathcal{B}, K) \cong V \otimes V'$, where $2I$ acts on the base $\mathbb{P}(V)$ via the spinor $V$ and on the three-point fibre via the Galois-conjugate spinor $V' = \sigma(V)$.
2. **Cover B (degree-$6$ pair projections $z_\sigma \colon \mathcal{B}_R \to \mathbb{P}(R^2_\sigma)$).** Choosing any pair of coordinates $(x_i, x_j)$ among the five defines an $A_5$-orbit of $\binom{5}{2} = 10$ degree-$6$ pair projections whose remaining three colour coordinates are the roots of the Newton cubic $6\prod_k(X - x_k)$ in the pair coordinates. Each $z_\sigma$ is a regular $S_3$-cover pulling back the Hopf circle bundle ($e = -1$) directly to the cone link $L(\mathcal{B}) = UT(\Sigma_4)$ with Euler number $e = 6(-1) = -6$; it splits $W_4$ into the two-dimensional pair doublet $V_{\mathrm{pair}}$ ($\mathrm{SL}_2(R)$ / $\mathrm{SU}(2)$ base with $S^1$ Hopf fibre) and the three-colour fibre $W_{\mathrm{col}}$ ($S_3$ / $B_3$ pure braid monodromy, with Hopf fibre loops acting as $\Delta^{\pm 2}$), breaking $A_5$ to the pair stabilizer while $A_5$ acts transitively on the $10$ splits.

*Chart transition.* On the Archimedean specialization, the algebraic contact chart $z = v_1 / v_2$ on $\mathbb{P}(V)$ links to the compact $\mathrm{SU}(2)$ Hopf direction via $\theta = \arctan z$ ($d\theta = dz/(1 + z^2)$) and to the split $\mathrm{SL}_2(\mathbb{R})$ / $\mathbb{P}^1 \setminus \{\pm 1, \infty\}$ chart via $\eta = \operatorname{arctanh} z$ ($d\eta = dz/(1 - z^2)$).

That the sphere $\mathcal{S}_p$ of [the state bundle](#meqou-foundations:ex:c-quantum-universe) is one of these lines, or is locally identified with $\mathbb{P}(R^2_\sigma)$ or $S(\pi_3^*\mathcal{O}(-1))$ as physical spacetime, is not adopted here and remains strictly an interpretive reading.
