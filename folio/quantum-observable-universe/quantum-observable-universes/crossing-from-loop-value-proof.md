Write $B = \tau(\beta_{V_0,V_0})$ and $A = B^{-1}$, and write $\epsilon$ for $\tau(\epsilon)$. The braiding lets a third strand slide past the form. This turns a crossing by a quarter turn, and the turn gives linear equations for the entries of $B$. In a basis of isotropic vectors, that is, vectors $v$ with $\epsilon(v \otimes v) = 0$, these equations can be solved at a glance. Such a basis need not exist over $R$. But it exists over a larger ring, and the result comes back to $R$.

**Step 1: the equations.** By the hexagon axiom and naturality, $\mathrm{id} \otimes \epsilon = (\epsilon \otimes \mathrm{id})(\mathrm{id} \otimes A)(A \otimes \mathrm{id})$ on $V^{\otimes 3}$. The inverse braiding gives the same with $B$ in place of $A$. Hence
$$
  (\mathrm{id} \otimes \epsilon)(B \otimes \mathrm{id}) = (\epsilon \otimes \mathrm{id})(\mathrm{id} \otimes A), \qquad
  (\mathrm{id} \otimes \epsilon)(A \otimes \mathrm{id}) = (\epsilon \otimes \mathrm{id})(\mathrm{id} \otimes B) . \tag{1}
$$
By the snake identity there is $v_0 \in V \otimes V$ with $\epsilon(v_0) = 1$. From $\epsilon \circ B = \lambda \epsilon$ one gets $\epsilon = \lambda\, \epsilon \circ A$, so $1 = \lambda\, \epsilon(A v_0)$. So $\lambda$ is a unit, and
$$
  \epsilon \circ B = \lambda\, \epsilon, \qquad \epsilon \circ A = \lambda^{-1} \epsilon . \tag{2}
$$
The relations (1) and (2) keep their form under every ring homomorphism $R \to T$, and they are symmetric under exchanging $(B, \lambda)$ with $(A, \lambda^{-1})$.

**Step 2: the result in an isotropic basis.** Suppose that $V$ has a basis $f_0, f_1$ with
$$
  \epsilon(f_0 \otimes f_0) = \epsilon(f_1 \otimes f_1) = 0, \qquad x = \epsilon(f_0 \otimes f_1), \quad y = \epsilon(f_1 \otimes f_0) \ \text{units}, \qquad x^2 - y^2 \ \text{not a zero divisor}.
$$
Let $B^{kl}_{ij}$ be the coefficient of $f_k \otimes f_l$ in $B(f_i \otimes f_j)$. Write $\bar\imath = 1 - i$ and $d_0 = x$, $d_1 = y$, so that $\epsilon(f_i \otimes f_{\bar\imath}) = d_i$. Applying (1) to $f_i \otimes f_j \otimes f_{\bar l}$ and comparing the coefficients of $f_k$ gives
$$
  d_l\, B^{kl}_{ij} = d_i\, A^{\bar\imath k}_{j \bar l}, \qquad d_l\, A^{kl}_{ij} = d_i\, B^{\bar\imath k}_{j \bar l} . \tag{3}
$$
This is the quarter turn.

*The crossing preserves the weight.* Give $f_0$ the weight $1$ and $f_1$ the weight $-1$, and add weights in tensor products. Using (3) four times leads back to the entry the argument started with, and the scalars collect to
$$
  B^{kl}_{ij} = \rho^{\,w}\, B^{kl}_{ij}, \qquad \rho = x\,y^{-1}, \quad w = \operatorname{wt}(f_i \otimes f_j) - \operatorname{wt}(f_k \otimes f_l) .
$$
If $w = \pm 2$, then the entry is killed by $\rho^2 - 1 = y^{-2}(x^2 - y^2)$, which is not a zero divisor, so it is zero. If $w = \pm 4$, the entry is $B^{00}_{11}$ or $B^{11}_{00}$. By (3), $x\,B^{00}_{11} = y\,A^{00}_{11}$ and $x\,A^{00}_{11} = y\,B^{00}_{11}$, so $(x^2 - y^2)\,B^{00}_{11} = 0$ and the entry is zero. For $B^{11}_{00}$ exchange $x$ and $y$. The same holds for $A$.

*The entries that remain.* Put $a = B^{00}_{00}$ and $b = A^{00}_{00}$. A quarter turn gives $B^{00}_{00} = A^{10}_{01} = B^{11}_{11}$ and $B^{00}_{00} = A^{01}_{10}$, and the same with $A$ and $B$ exchanged:
$$
  B^{00}_{00} = B^{11}_{11} = a, \qquad B^{10}_{01} = B^{01}_{10} = b, \qquad A^{00}_{00} = A^{11}_{11} = b, \qquad A^{10}_{01} = A^{01}_{10} = a .
$$
Since $BA = \mathrm{id}$ and weights are preserved, $ab = 1$. Now evaluate (2) on $f_0 \otimes f_1$ and on $f_1 \otimes f_0$:
$$
  B^{01}_{01} = \lambda - b\rho^{-1}, \quad B^{10}_{10} = \lambda - b\rho, \qquad A^{01}_{01} = \lambda^{-1} - a\rho^{-1}, \quad A^{10}_{10} = \lambda^{-1} - a\rho .
$$
The quarter turn also gives $B^{01}_{01} = \rho\,A^{10}_{10}$ and $B^{10}_{10} = \rho^{-1} A^{01}_{01}$. The difference of these two equations is
$$
  (\rho - \rho^{-1})\,b = (\rho - \rho^{-1})\bigl(\lambda^{-1} - a(\rho + \rho^{-1})\bigr) .
$$
Here $\rho - \rho^{-1} = \rho^{-1}(\rho^2 - 1)$ is not a zero divisor, so $b = \lambda^{-1} - a(\rho + \rho^{-1})$. Exchanging $B$ and $A$ gives $a = \lambda - b(\rho + \rho^{-1})$. Hence $B^{01}_{01} = a + b\rho$ and $B^{10}_{10} = a + b\rho^{-1}$.

*Comparison with the cup-cap.* The snake identity gives $\tau(\eta)(1) = y^{-1} f_0 \otimes f_1 + x^{-1} f_1 \otimes f_0$. So $\tau(e)$ kills $f_i \otimes f_i$ and
$$
  f_0 \otimes f_1 \mapsto \rho\, f_0 \otimes f_1 + f_1 \otimes f_0, \qquad f_1 \otimes f_0 \mapsto f_0 \otimes f_1 + \rho^{-1} f_1 \otimes f_0 .
$$
Therefore $B = a \cdot \mathrm{id} + b \cdot \tau(e)$ with $ab = 1$.

**Step 3: an isotropic basis over a larger ring.** Choose a basis $e_0, e_1$ of $V$ and write
$$
  p = \epsilon(e_0 \otimes e_0), \quad \ell = \epsilon(e_0 \otimes e_1), \quad m = \epsilon(e_1 \otimes e_0), \quad n = \epsilon(e_1 \otimes e_1), \qquad D = pn - \ell m .
$$
Let $w_{ij}$ be the coefficients of $\tau(\eta)(1)$. The snake identity says that $(w_{ij})$ is the inverse of the matrix of $\epsilon$. So $D$ is a unit, and $\delta = \sum w_{ij}\,\epsilon(e_i \otimes e_j)$ gives $D\delta = 2pn - \ell^2 - m^2$. The quadratic form $v \mapsto \epsilon(v \otimes v)$ takes the value $p\alpha^2 + (\ell + m)\alpha\beta + n\beta^2$ at $\alpha e_0 + \beta e_1$. Its discriminant is
$$
  \Delta = (\ell + m)^2 - 4pn = -(\delta + 2)\,D .
$$
It divides $-(\delta^2 - 4)D$, so it is not a zero divisor in $R$.

An isotropic vector is a root of a quadratic polynomial, but the leading coefficient $p$ may be a zero divisor. So one first moves the basis by a variable. In $R[X]$ put
$$
  Q = \epsilon\bigl((e_0 + Xe_1) \otimes (e_0 + Xe_1)\bigr) = p + (\ell + m)X + nX^2, \qquad P = \ell + m + 2nX .
$$
*$Q$ is not a zero divisor in $R[X]$.* Suppose that $gQ = 0$ with $g \neq 0$ of least possible degree, and let $r$ be the leading coefficient of $g$. If some coefficient of $Q$ does not kill $g$, let $c_i$ be the one with the largest $i$. In $gQ = 0$ only the coefficients $c_0, \dots, c_i$ matter, so $r c_i = 0$. Then $c_i g$ is not zero, it has a smaller degree than $g$, and $c_i g Q = 0$. This contradicts the choice of $g$. So $p$, $\ell + m$ and $n$ all kill $g$, and they kill $r$. Then $r\Delta = 0$ and $r = 0$, a contradiction. This is McCoy's theorem in the case at hand.

Also $\delta^2 - 4$ is not a zero divisor in $R[X]$. So $R \subset R[X] \subset S$, where $S$ is the localisation of $R[X]$ at the powers of $(\delta^2 - 4)\,Q$. Let
$$
  T = S[t]\big/\bigl(t^2 + Q^{-1}P\,t + Q^{-1}n\bigr) .
$$
It is free over $S$ with basis $1, t$, so $R \subset S \subset T$. In $T$ the element $\delta^2 - 4$ is a unit, and $Qt^2 + Pt + n = 0$. Put $t' = -P - Qt$. This is $Q$ times the second root, and $t'^2 + P\,t' + Qn = 0$. The vectors
$$
  f_0 = t\,(e_0 + Xe_1) + e_1, \qquad f_1 = t'(e_0 + Xe_1) + Q\,e_1
$$
in $T \otimes_R V$ are isotropic: in the basis $e_0 + Xe_1, e_1$ the quadratic form is $Q\alpha^2 + P\alpha\beta + n\beta^2$, and its values at $f_0$ and $f_1$ are $Qt^2 + Pt + n = 0$ and $Q\,(t'^2 + P\,t' + Qn) = 0$. Their determinant is $h = Qt - t' = 2Qt + P$, and
$$
  h^2 = 4Q\,(Qt^2 + Pt) + P^2 = P^2 - 4Qn = \Delta .
$$
Now $\Delta = -(\delta + 2)D$ is a unit in $T$. So $h$ is a unit, and $f_0, f_1$ is a basis. The determinant of $\epsilon$ in this basis is $-xy = D h^2$, so $x$ and $y$ are units. The loop value does not depend on the basis. By the formula for $\tau(\eta)(1)$ in Step 2 it is $\delta = xy^{-1} + yx^{-1}$. So
$$
  (x^2 - y^2)^2 = x^2y^2\,(\delta^2 - 4)
$$
is a unit, and Step 2 applies over $T$. There are $a, b \in T$ with $ab = 1$ and $B = a \cdot \mathrm{id} + b \cdot \tau(e)$ on $T \otimes_R (V \otimes V)$.

**Step 4: back to $R$.** One returns to the basis $e_0, e_1$ and write $\epsilon_{ij} = \epsilon(e_i \otimes e_j)$ and $B^{kl}_{ij} \in R$ for the entries in it. Then $\tau(e)$ has the entries $w_{kl}\,\epsilon_{ij}$. Off the diagonal the identity has no entries, so
$$
  B^{01}_{10} = b\,w_{01}\epsilon_{10}, \qquad B^{00}_{11} = b\,w_{00}\epsilon_{11} .
$$
The matrices $(w_{ij})$ and $(\epsilon_{ij})$ are inverse to each other, and $D(w_{ij}) = \begin{pmatrix} n & -\ell \\ -m & p \end{pmatrix}$. So $w_{00}\epsilon_{00} + w_{01}\epsilon_{10} = 1$ and $w_{00}\epsilon_{00} = w_{11}\epsilon_{11}$. Squaring the first of these and multiplying by $b$ gives
$$
  b = b\,(w_{00}\epsilon_{00})(w_{11}\epsilon_{11}) + (2w_{00}\epsilon_{00} + w_{01}\epsilon_{10})\, b\,w_{01}\epsilon_{10}
    = w_{11}\epsilon_{00}\,B^{00}_{11} + (2w_{00}\epsilon_{00} + w_{01}\epsilon_{10})\,B^{01}_{10} .
$$
The right side lies in $R$, so $b \in R$, and $a = B^{00}_{00} - b\,w_{00}\epsilon_{00} \in R$. The equations $ab = 1$ and $B = a \cdot \mathrm{id} + b \cdot \tau(e)$ hold in $T$, so they hold in $R$. The two formulas also show that $a$ and $b$ are determined by $B$.

The [theorem on the Kauffman crossing](#thm:kauffman-crossing) gives $\delta = -(a^2 + b^2)$. Finally
$$
  \lambda\,\epsilon = \epsilon \circ B = (a + b\delta)\,\epsilon ,
$$
and evaluating at $v_0$ gives $\lambda = a + b\delta = a - a^2 b - b^3 = -b^3$. This proves item 1.

**Item 2.** Two-strand chirality compares two different maps, so $R \neq 0$. The free fibre of $V_{\mathrm f}$ has rank two: condition 3(b) bounds the rank [by two](#prop:transcription-fibre-rank-two), rank zero is impossible because the exterior square is isomorphic to $\mathbf{1}$, and two-strand chirality excludes rank one. The coform and the volume form satisfy the snake identity. The volume constraint says that $\pi \circ \beta = -s^{-1}\pi$ for the quotient $\pi$ onto the exterior square, and the volume form is $\pi$ followed by an isomorphism. So the volume form is an eigenvector of the crossing with $\lambda = -s^{-1}$, and item 1 applies. The functor to the $R$-modules is monoidal, faithful and $R$-linear, so the equation $\tau(\beta) = a \cdot \mathrm{id} + a^{-1} \cdot \tau(e)$ holds before $\tau$ is applied. From $-s^{-1} = -a^{-3}$ one gets $s = a^3$. The endomorphisms are given by item 2 of the [theorem on the Kauffman crossing](#thm:kauffman-crossing) and item 2 of the [theorem on two strands](#thm:kauffman-fusion).

**The example.** Graded maps give all the data: $\epsilon$ and $\eta$ have degree $0$. One checks the snake identity on the basis: $(\mathrm{id} \otimes \epsilon)(\eta(1) \otimes e_0) = -e_0\,\epsilon(e_1 \otimes e_0) = e_0$ and $(\mathrm{id} \otimes \epsilon)(\eta(1) \otimes e_1) = t^{-1} e_1\,\epsilon(e_0 \otimes e_1) = e_1$. The loop value is $\epsilon(\eta(1)) = -t^{-1} - t$. The crossing is
$$
  e_i \otimes e_i \mapsto q\, e_i \otimes e_i, \qquad e_0 \otimes e_1 \mapsto q^{-1} e_1 \otimes e_0, \qquad e_1 \otimes e_0 \mapsto q^{-1} e_0 \otimes e_1 .
$$
Suppose that it is $a \cdot \mathrm{id} + b \cdot e$. Since $e$ kills $e_0 \otimes e_0$, one gets $a = q$. Since $e(e_0 \otimes e_1) = e_1 \otimes e_0 - t\, e_0 \otimes e_1$ and $e(e_1 \otimes e_0) = e_0 \otimes e_1 - t^{-1} e_1 \otimes e_0$, one gets $b = q^{-1}$ and $0 = q - q^{-1}t = q - q^{-1}t^{-1}$. So $q^2 = t = t^{-1}$ and $q^4 = 1$, which was excluded.

The crossing followed by the form has the values $-q^{-1}$ at $e_0 \otimes e_1$ and $q^{-1}t$ at $e_1 \otimes e_0$. It equals $\lambda\epsilon$ if and only if $\lambda t = -q^{-1}$ and $\lambda = -q^{-1}t$. Such a $\lambda$ exists if and only if $t^2 = 1$.
