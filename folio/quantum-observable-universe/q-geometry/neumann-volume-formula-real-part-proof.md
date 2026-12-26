The volume is a sum of Bloch–Wigner dilogarithms. The core lengths come from the cusp holonomies. One identity links the two: Neumann's symplectic lemma, which says that the gluing equations preserve the symplectic form. Apply the lemma to the log-parameters, corrected by the solution $c$, and pair them with their complex conjugates. That turns the core lengths into a sum over tetrahedra. What is left is an identity inside each tetrahedron. Apart from the volume step, the algebra holds over any commutative ring in which $48$ is cancellable, with an element $\varpi$ standing for $\pi i$ and satisfying $\bar\varpi = -\varpi$.

**Step 1: the volume as a sum over tetrahedra.** The tetrahedra tile a fundamental domain, so $\operatorname{Vol}(\mathbb{H}^3/\Gamma) = \sum_\nu D(z_\nu)$ by Thurston additivity (Proposition \ref{prop:thurston-volume-additivity}). Since $\operatorname{Im} z_\nu > 0$, Kummer's identity (Theorem \ref{thm:kummer-bloch-wigner-identity}) gives $D(z_\nu) = \operatorname{Im} \mathrm{Li}_2(z_\nu) + \log\lvert z_\nu \rvert \arg(1 - z_\nu)$. Write $a_\nu = \operatorname{Log} z_\nu$ and $b_\nu = \operatorname{Log}(1 - z_\nu)$. Then $\log\lvert z_\nu\rvert \arg(1 - z_\nu) = \operatorname{Re} a_\nu \operatorname{Im} b_\nu$.

**Step 2: the symplectic lemma** \cite[Lemma 3.2]{neumann-cspaper}, \cite[Corollary 2.4]{neumann-zagier1985}. Call $x$, a function on the edge pairs, a *tangent direction* if it sums to $0$ in every tetrahedron and round every edge. For tangent directions $x$ and $y$,
$$
  2 \sum_\nu \bigl(x_{\nu 1} y_{\nu 0} - x_{\nu 0} y_{\nu 1}\bigr)
  \;=\; \sum_j \bigl(x(m_j)\, y(l_j) - x(l_j)\, y(m_j)\bigr),
$$
where $x(C)$ is the signed sum of $x$ along the curve $C$. The reason is Riemann's bilinear relation on the vertex links. A tangent direction is a closed cochain on the triangulated vertex-link surfaces, and closedness is exactly the two sum conditions. Choose a potential $u$ of $x$ round each vertex of the links, which exists because $x$ sums to $0$ round every vertex. Riemann's bilinear relation on the links, for the symplectic basis $l_j, m_j$, says that the period side $\sum_j (x(m_j)y(l_j) - x(l_j)y(m_j))$ equals a sum of two terms. One is an area term over the triangles. The four vertex triangles of tetrahedron $\nu$ contribute a fixed multiple of $x_{\nu1}y_{\nu0} - x_{\nu0}y_{\nu1}$ to it, which gives the left side. The other is a term over the polygons round the vertices, built from $u$ and $y$. That second term is zero. Each edge of the gluing gives a vertex of the links at each of its two ends. Seen from the two ends, the tetrahedra round the edge follow each other in opposite directions, so the polygon terms of the two ends cancel. This cancellation is the heart of Neumann's lemma. The numerical factors are cleared in the Lean by carrying a factor $48$ and cancelling it at the end.

**Step 3: the core lengths.** Put $x = (\text{log-parameters}) - \varpi\,\eta(c)$, where $\eta(c)$ places $c'_\nu, -c''_\nu, c''_\nu - c'_\nu + 1$ on the three edge pairs. Then $x$ is a tangent direction. In a tetrahedron its sum is $\varpi - \varpi \cdot 1 = 0$, and round an edge it is $2\varpi - \varpi \cdot 2 = 0$. Its complex conjugate $\bar x$ is also a tangent direction. Because $\eta(c)$ has zero sums along the cusp curves, the periods of $x$ are $x(m_j) = u_j$ and $x(l_j) = v_j$. At a filled cusp, the algebraic form of Neumann's Lemma 3.1, which here follows from the definition $\lambda_j = r u_j + s v_j$, is
$$
  2\varpi\,(\lambda_j + \bar\lambda_j) = u_j \bar v_j - v_j \bar u_j .
$$
To check it, use $2\varpi = p u_j + q v_j$ and its conjugate $-2\varpi = p \bar u_j + q \bar v_j$:
$$
  (p u_j + q v_j)(r \bar u_j + s \bar v_j) - (p \bar u_j + q \bar v_j)(r u_j + s v_j) = (ps - qr)(u_j \bar v_j - v_j \bar u_j) ,
$$
and $ps - qr = 1$. At a complete cusp both sides are $0$. Now apply Step 2 to $x$ and $\bar x$. With $X_\nu = a_\nu - \varpi c'_\nu$ and $Y_\nu = b_\nu - \varpi c''_\nu$, and $\varpi = \pi i$, taking imaginary parts gives
$$
  \frac{\pi}{2} \sum_j \operatorname{Re} \lambda_j \;=\; \frac12 \sum_\nu \operatorname{Im}\bigl(X_\nu \overline{Y_\nu}\bigr).
$$

**Step 4: removing the conjugate of $c$.** The difference $\eta(c) - \overline{\eta(c)}$ sums to $1 - 1 = 0$ in each tetrahedron and to $2 - 2 = 0$ round each edge, so it is a tangent direction. Its periods on all $l_j$ and $m_j$ are zero. Step 2 pairs it with $x$, and the right side vanishes, so
$$
  \sum_\nu \Bigl((c'_\nu - \overline{c'_\nu})\, Y_\nu - (c''_\nu - \overline{c''_\nu})\, X_\nu\Bigr) = 0 .
$$

**Step 5: one tetrahedron at a time.** Expanding $R$ shows that the right side of the proposition, minus $\alpha_0(c)$, is $\sum_\nu \operatorname{Im}\bigl(R(z_\nu) - \frac{i\pi}{2}(c'_\nu b_\nu - c''_\nu a_\nu)\bigr)$, and $\operatorname{Im} R(z_\nu) = \tfrac12 \operatorname{Im}(a_\nu b_\nu) + \operatorname{Im}\mathrm{Li}_2(z_\nu)$. The terms $\operatorname{Im}\mathrm{Li}_2(z_\nu)$ appear on both sides of the formula and cancel. After substituting Steps 1 and 3, it remains to show that the sum over $\nu$ of
$$
  \operatorname{Re} a_\nu \operatorname{Im} b_\nu + \tfrac12 \operatorname{Im}(X_\nu \overline{Y_\nu}) - \tfrac{\pi^2}{2}\operatorname{Im}(\overline{c'_\nu} c''_\nu) - \tfrac12 \operatorname{Im}(a_\nu b_\nu) + \operatorname{Im}\Bigl(\tfrac{i\pi}{2}(c'_\nu b_\nu - c''_\nu a_\nu)\Bigr)
$$
is zero. For each $\nu$ this expression equals
$$
  \frac{\pi}{2} \operatorname{Re}\Bigl((c'_\nu - \overline{c'_\nu})\, Y_\nu - (c''_\nu - \overline{c''_\nu})\, X_\nu\Bigr),
$$
a polynomial identity in $a_\nu, b_\nu, c'_\nu, c''_\nu$ and their conjugates. To check it, expand both sides in real and imaginary parts: the terms in $a_\nu$ and $b_\nu$ alone cancel against $\operatorname{Re} a_\nu \operatorname{Im} b_\nu - \tfrac12 \operatorname{Im}(a_\nu b_\nu)$, and the terms that involve $c$ match term by term. Summing over $\nu$ gives zero by Step 4, which proves the formula. ∎
