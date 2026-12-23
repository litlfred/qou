Write $w = \tau(\eta)(1) = \sum w_{ij}\, e_i \otimes e_j$ and $\epsilon_{ij} = \tau(\epsilon)(e_i \otimes e_j)$ in a basis $e_0, e_1$ of $V$, and let $B = \tau(\beta_{V_0,V_0})$, so $B(x) = a\,x + b\,\epsilon(x)\,w$. The snake identity says that the matrix $(w_{ij})$ is a left inverse of $(\epsilon_{ij})$. Both are square matrices over a commutative ring, so it is also a right inverse, and the second snake identity holds:
$$
  (\mathrm{id} \otimes \epsilon)(w \otimes v) = v, \qquad (\epsilon \otimes \mathrm{id})(v \otimes w) = v \qquad (v \in V). \tag{1}
$$

**Item 1: sliding the cup.** As in the proof for the [standard braiding](#thm:vacuum-ring-sqrt-q), naturality of the braiding on $\eta$ and the hexagon axiom give $(B \otimes \mathrm{id})(\mathrm{id} \otimes B)(w \otimes v) = v \otimes w$ for all $v$. The left side is computed with (1). First $(\mathrm{id} \otimes B)(w \otimes v) = a\, w \otimes v + b\, v \otimes w$. Then $B \otimes \mathrm{id}$ sends $w \otimes v$ to $(a + b\delta)\, w \otimes v$ and $v \otimes w$ to $a\, v \otimes w + b\, w \otimes v$. So
$$
  (a^2 + ab\,\delta + b^2)\; w \otimes v \;=\; (1 - ab)\; v \otimes w . \tag{2}
$$
Take $v = e_1$ and compare the part of (2) in $e_0 \otimes V \otimes V$. The right side has none, so $\kappa = a^2 + ab\,\delta + b^2$ satisfies $\kappa\, w_{0j} = 0$ for both $j$. Since $\sum_j w_{0j}\,\epsilon_{j0} = 1$, this gives $\kappa = 0$. Now the right side of (2) vanishes for every $v$, so $(1 - ab)\, w = 0$, and in the same way $ab = 1$. With $ab = 1$ the equation $\kappa = 0$ reads $\delta = -(a^2 + b^2)$. Then $a^4 + \delta a^2 + 1 = 1 - a^2 b^2 = 0$. This proves item 1.

**Item 2: sliding an endomorphism.** Let $\varphi = \tau(f)$. Naturality gives
$$
  B\,(\varphi \otimes \mathrm{id}) = (\mathrm{id} \otimes \varphi)\,B . \tag{3}
$$
By item 1, $\delta^2 - 4 = (a^2 - b^2)^2$. The claim is that (3) forces
$$
  (\delta^2 - 4)\,\varphi_{01} = 0, \qquad (\delta^2 - 4)\,\varphi_{10} = 0, \qquad (\delta^2 - 4)\,(\varphi_{11} - \varphi_{00}) = 0 . \tag{4}
$$

*Why this holds.* The form $\epsilon$ is not symmetric, and its asymmetry is a map $N \colon V \to V$ with $\epsilon(y \otimes x) = \epsilon(x \otimes N y)$. Its determinant is $1$ and its trace is $\delta = -a^2 - b^2$, so its eigenvalues are $-a^2$ and $-b^2$. Where $a^2 - b^2$ is invertible they differ, and locally $V$ has a basis $e_0, e_1$ of eigenvectors, with $N e_1 = -b^2 e_1$, say. An eigenvector $y$ with value $\lambda$ satisfies $\epsilon(y \otimes y) = \lambda\,\epsilon(y \otimes y)$, and $1 - \lambda$ is invertible, because $1 + a^2$ divides $a^4 - 1 = a^2(a^2 - b^2)$. So $\epsilon_{00} = \epsilon_{11} = 0$ and $\epsilon_{10} = -b^2 \epsilon_{01}$. The two strands of the crossing are now told apart by the two eigenvalues, and (3) reduces to $(a^2 - 1)\,\varphi_{01} = 0$, $(a^2 - 1)\,\varphi_{10} = 0$ and $(1 - b^4)(\varphi_{11} - \varphi_{00}) = 0$, in which every coefficient is invertible. So $\varphi$ is a scalar there. This already proves item 2: when $\delta^2 - 4$ is not a zero divisor, $R$ embeds in its localisation at $\delta^2 - 4$, where $a^2 - b^2$ is invertible.

*The identity over $R$.* The second argument needs no hypothesis on $\delta$ and proves (4) over every commutative ring. In an arbitrary basis put
$$
  p = \epsilon_{00}, \quad \ell = \epsilon_{01}, \quad m = \epsilon_{10}, \quad n = \epsilon_{11}, \quad D = pn - \ell m, \quad u = a^2 D, \quad v = b^2 D ,
$$
and $y = \varphi_{01}$, $z = \varphi_{10}$, $t = \varphi_{11} - \varphi_{00}$. By (1), $D$ is a unit and
$$
  D \cdot (w_{ij}) = \begin{pmatrix} n & -\ell \\ -m & p \end{pmatrix} .
$$
Item 1 becomes $u + v = \ell^2 + m^2 - 2pn$ and $uv = D^2$. The coefficients of (3), multiplied by $aD$, are
$$
\begin{aligned}
  & p\ell\,y + mn\,z = 0, && 2\ell n\,y + n^2 t = 0, && p^2 t = 2pm\,z, \\
  & u\,y = \ell^2 y + n^2 z, && u\,y = -(\ell m + pn)\,y - mn\,t, && u\,z = p^2 y + m^2 z, \\
  & u\,z = p\ell\,t - (\ell m + pn)\,z, && u\,t = \ell^2 t - 2\ell n\,z, && u\,t = 2pm\,y + m^2 t .
\end{aligned}
$$
Each of $D(u - v)^2 y$, $D(u - v)^2 z$ and $D(u - v)^2 t$ is a combination of these equations and of the two relations between $u$ and $v$, with coefficients that are polynomials over $\mathbb{Z}$, written out in the formal proof. Since $D(u - v)^2 = D^3(\delta^2 - 4)$ and $D$ is a unit, this is (4).

If $\delta^2 - 4$ is not a zero divisor, (4) gives $\varphi = \varphi_{00} \cdot \mathrm{id}_V$, and the scalar is unique because $V$ is free of positive rank. If $\tau$ is $R$-linear and injective on $\operatorname{End}_{\mathbf{C}}(V_0)$, then $\tau(f) = \tau(s \cdot \mathrm{id}_{V_0})$ gives $f = s \cdot \mathrm{id}_{V_0}$, and $s$ is unique by the first part. This proves item 2.

**Item 3: the standard braiding.** The proof for the [standard braiding](#thm:vacuum-ring-sqrt-q) shows that $w_{00} = w_{11} = 0$ and $w_{01} = -q\,w_{10}$. By (1) then $\epsilon_{00} = \epsilon_{11} = 0$, $w_{10}\,\epsilon_{01} = 1$ and $w_{01}\,\epsilon_{10} = 1$. So the map $x \mapsto \epsilon(x)\,w$ kills $e_i \otimes e_i$, and
$$
  e_0 \otimes e_1 \mapsto e_1 \otimes e_0 - q\, e_0 \otimes e_1, \qquad e_1 \otimes e_0 \mapsto e_0 \otimes e_1 - q^{-1} e_1 \otimes e_0 .
$$
This is $c_q - q$. So $r\,c_q = r q + r\,(\eta \circ \epsilon)$ after transcription, which is item 3.
