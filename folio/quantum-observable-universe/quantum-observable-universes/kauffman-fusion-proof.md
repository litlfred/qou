Where enough elements are invertible, $V$ has a basis in which the crossing is a multiple of the standard rank-two braiding, and the [theorem on two fundamental strands](#thm:fusion-from-simple-fundamental-object) applies. The basis exists only after a localisation, so the coefficients $s$ and $t$ are first written down over $R$ itself, and then the result is checked locally.

**Setting.** Choose a basis $e_0, e_1$ of $V$ and write
$$
  p = \epsilon_{00}, \quad \ell = \epsilon_{01}, \quad m = \epsilon_{10}, \quad n = \epsilon_{11}, \qquad \epsilon_{ij} = \tau(\epsilon)(e_i \otimes e_j), \qquad D = pn - \ell m .
$$
Let $w = \tau(\eta)(1) = \sum w_{ij}\, e_i \otimes e_j$. By the snake identity $(w_{ij})$ is the inverse of the matrix $(\epsilon_{ij})$, so $D$ is a unit and
$$
  w_{00} = D^{-1} n, \qquad w_{01} = -D^{-1}\ell, \qquad w_{10} = -D^{-1} m, \qquad w_{11} = D^{-1} p .
$$
Let $E = \tau(e)$, the map $x \mapsto \epsilon(x)\,w$. By the [theorem on the Kauffman crossing](#thm:kauffman-crossing), $ab = 1$ and $\delta = -(a^2 + b^2)$, so $\delta^2 - 4 = (a^2 - b^2)^2$.

**Step 1: the equations.** Let $\Phi = \tau(f)$ and $B = \tau(\beta_{V_0,V_0}) = a + bE$. By naturality and the hexagon axiom, $\Phi$ slides past a third strand:
$$
  (B \otimes \mathrm{id})(\mathrm{id} \otimes B)(\Phi \otimes \mathrm{id}) = (\mathrm{id} \otimes \Phi)(B \otimes \mathrm{id})(\mathrm{id} \otimes B) . \tag{1}
$$
The inverse of the braiding is natural too, so (1) also holds with $B^{-1}$ in place of $B$. Here $B^{-1} = b + aE$, because $ab = 1$ and $E^2 = \delta E = -(a^2 + b^2)E$. Together these are linear equations for the $16$ entries of $\Phi$, with coefficients in $R$. They keep their form under every ring homomorphism $R \to L$.

**Step 2: a basis of eigenvectors.** Put $u = a^2 D$ and $v = b^2 D$. The formulas for $w$ turn $\delta = -(a^2 + b^2)$ into $u + v = \ell^2 + m^2 - 2pn$, and $uv = D^2$. Consider
$$
  x_0 = pn - \ell^2 + v, \qquad x_1 = pn - m^2 + v .
$$
Suppose that $x_0$ and $a^2 - b^2$ are units. The vectors
$$
  e_0' = x_0\, e_0 + p(\ell - m)\, e_1, \qquad e_1' = n(m - \ell)\, e_0 - x_0\, e_1
$$
have the determinant $-x_0^2 + pn(\ell - m)^2 = x_0\,(u - v)$, a unit, so they form a basis. The two relations between $u$ and $v$ give
$$
  \epsilon(e_0' \otimes e_0') = 0, \qquad \epsilon(e_1' \otimes e_1') = 0, \qquad \epsilon(e_1' \otimes e_0') = -b^2\, \epsilon(e_0' \otimes e_1') . \tag{2}
$$
These vectors are not a guess. The asymmetry of $\epsilon$ is the map $N$ with $\epsilon(y \otimes x) = \epsilon(x \otimes Ny)$, it has the eigenvalues $-a^2$ and $-b^2$, and $e_0'$ and $e_1'$ are eigenvectors for the two of them.

By (2), in the new basis $E$ is a unit multiple of the cup-cap for the standard braiding, and
$$
  B = a + bE = b\,c_{a^2} \qquad \text{in the basis } e_0', e_1' .
$$
If $x_1$ is a unit instead of $x_0$, the vectors $n(m - \ell)\,e_0 + x_1\,e_1$ and $-x_1\,e_0 + p(\ell - m)\,e_1$ do the same.

**Step 3: the result where these elements are units.** Now (1) and its companion are the equations for the standard braiding with $q = a^2$ and for its inverse, and $q^2 - 1 = a^2(a^2 - b^2)$ is a unit. The proof of the [theorem on two fundamental strands](#thm:fusion-from-simple-fundamental-object) shows that their common solutions are the combinations of the identity and the cup-cap. So $\Phi = s' + t'E$ for some $s', t'$.

**Step 4: coefficients over $R$.** Write $\Phi(ij, kl)$ for the coefficient of $e_i \otimes e_j$ in $\Phi(e_k \otimes e_l)$, so that $E(ij, kl) = w_{ij}\,\epsilon_{kl}$. Define
$$
  t = D^{-1}\bigl(n^2\,\Phi(11, 00) - 2mn\,\Phi(11, 01) - \ell m\,\Phi(01, 10)\bigr), \qquad s = \Phi(00, 00) - t\,w_{00}\,\epsilon_{00} .
$$
The expression for $t$ is a linear form in $\Phi$. It is $0$ at the identity, because it uses only entries off the diagonal. At $E$ it is $D^{-2}(n^2p^2 - 2\,mn\,p\ell + \ell^2m^2) = 1$. So if $\Phi = s' + t'E$ in some ring over $R$, then $t' = t$ and $s' = s$ there. In particular the pair in item 1 is unique.

**Step 5: from the localisations to $R$.** Let $\Psi = \Phi - s - tE$, a matrix over $R$. Let $L$ be the localisation of $R$ at $x_0\,(\delta^2 - 4)$. There $x_0$ and $a^2 - b^2$ are units, so $\Psi = 0$ in $L$ by Steps 3 and 4. Hence every entry $\psi$ of $\Psi$ is killed by a power of $x_0\,(\delta^2 - 4)$. Since $\delta^2 - 4$ is not a zero divisor, $\psi$ is killed by a power of $x_0$. In the same way it is killed by a power of $x_1$, and so by a power of
$$
  x_0 + x_1 = 2pn - \ell^2 - m^2 + 2v = v - u = -(a^2 - b^2)\,D .
$$
This element is not a zero divisor, because $D$ is a unit and $(a^2 - b^2)^2 = \delta^2 - 4$. So $\psi = 0$ and $\Phi = s + tE$. This proves item 1.

**Items 2 and 3.** If $\tau$ is $R$-linear and injective on $\operatorname{End}_{\mathbf{C}}(V_0 \otimes V_0)$, then $\tau(f) = \tau(s \cdot \mathrm{id} + t \cdot e)$ gives $f = s \cdot \mathrm{id} + t \cdot e$, and the pair is unique by item 1. This is item 2. If $\epsilon \circ \eta = \delta \cdot \mathrm{id}_{\mathbf{1}}$, then $e^2 = \delta e$. For a unit $\delta$ the element $\delta^{-1}e$ is an idempotent. So $\operatorname{End}_{\mathbf{C}}(V_0 \otimes V_0) = R\,\delta^{-1}e \oplus R\,(1 - \delta^{-1}e) \cong R \times R$, and $e = \delta \cdot \delta^{-1}e$ corresponds to $(\delta, 0)$. This is item 3.
