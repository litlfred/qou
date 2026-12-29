Write $\epsilon$ and $\eta$ also for the transcriptions. The transcription of $V_0^{\otimes m}$ is $V^{\otimes m}$. In a basis $e_0, e_1$ of $V$ let $d_{ij} = \epsilon(e_i \otimes e_j)$ and $\eta(1) = \sum c_{ij}\,e_i \otimes e_j$. The snake identity says that the matrices $c$ and $d$ are inverse to each other. So the other snake identity holds in $V$ as well, and $\det c$ is a unit.

The plan is this. Independence is a statement about vectors in $V^{\otimes N}$. One proves more: there are linear forms on $V^{\otimes N}$ that read off the coefficients of the diagrams. If the matrix $c$ has a zero on the diagonal, the recursion for the diagrams gives these forms at once. In general a zero appears after a root of a quadratic polynomial is adjoined, and the forms come back to $R$. For spanning one enlarges $R$ until $V$ has a basis of isotropic vectors. In that basis the crossing is the standard one, and the proof for planar strands applies. The linear forms then show that the coefficients lie in $R$.

**The number of diagrams.** Let $a(N, k)$ be the number of noncrossing diagrams on $N$ upper ends in which $k$ ends are left open and pass down, none of them under an arc. The last end is open, or it is joined to another end. In the second case remove it: the end it was joined to becomes the last open end of a diagram on the other $N - 1$ ends. So $a(N + 1, k) = a(N, k - 1) + a(N, k + 1)$, where the first term is missing for $k = 0$. Induction gives $a(2l, 0) = \binom{2l}{l} - \binom{2l}{l+1} = \frac{1}{l+1}\binom{2l}{l}$, and $a(N, k) = 0$ if $N - k$ is odd.

The same recursion describes the maps. For a diagram $D$ with $k$ open ends let $[D] \colon V^{\otimes k} \to V^{\otimes N}$ be its map. If the last end of $D'$ is open, then $[D'] = [D] \otimes \mathrm{id}$. If it is joined to the last open end of $D$, then $[D'] = ([D] \otimes \mathrm{id}) \circ (\mathrm{id}^{\otimes k} \otimes \eta)$.

**Step 1: dual forms, if $c_{11} = 0$.** Suppose that $V$ has a basis with $c_{11} = 0$. Then $c_{01}$ is a unit, because $\det c$ is one. *For all $N$ and $k$ there are linear forms $\psi_D$ on $V^{\otimes N}$, one for each diagram $D$ with $N$ ends and $k$ open ends, such that $\psi_D([D'](e_0^{\otimes k}))$ is $1$ for $D = D'$ and $0$ for $D \neq D'$.* One uses induction on $N$. For $N = 0$ this is clear. Every vector in $V^{\otimes (N+1)}$ is $x \otimes e_0 + y \otimes e_1$ with $x, y \in V^{\otimes N}$. For the vector of a diagram $D'$ with $N + 1$ ends there are two cases:

- if the last end of $D'$ is open, then $x = [D](e_0^{\otimes (k-1)})$ and $y = 0$, where $D$ is the diagram on the other ends;
- if the last end of $D'$ is joined, then $y = c_{01}\,[D](e_0^{\otimes (k+1)})$, because $c_{11} = 0$.

So for a diagram of the second kind the form $x \otimes e_0 + y \otimes e_1 \mapsto c_{01}^{-1}\,\psi_D(y)$ does what one wants: it vanishes on all diagrams of the first kind. For a diagram of the first kind start with $x \otimes e_0 + y \otimes e_1 \mapsto \psi_D(x)$. This has the right values on the diagrams of the first kind. Its values on the diagrams of the second kind are corrected to zero by subtracting a combination of the forms already found.

**Step 2: dual forms in general.** *For every $N$ there are linear forms $\psi_D \colon V^{\otimes N} \to R$, one for each noncrossing diagram $D$ on $N$ upper ends without open ends, with $\psi_D([D'](1)) = 1$ for $D = D'$ and $0$ for $D \neq D'$.* The vectors $[D](1)$ do not depend on a basis. In a new basis whose second coordinate form is $(x_0, x_1)$, the entry $c_{11}$ becomes $\sum c_{ij}\,x_i x_j$. So Step 1 applies if this quadratic form has a zero that is one of the two coordinate forms of a basis.

*If $c_{11}$ is a unit*, adjoin a root $t$ of $c_{00} + (c_{01} + c_{10})\,t + c_{11}\,t^2$. The leading coefficient is a unit, so the new ring $R[t]$ is free over $R$ with basis $1, t$. The form $(1, t)$ is a zero, and it is part of a basis. So Step 1 gives dual forms on $R[t] \otimes_R V^{\otimes N}$ with values in $R[t]$. Restrict them to $V^{\otimes N}$ and compose with the $R$-linear projection $R[t] \to R$ that sends $1$ to $1$ and $t$ to $0$. The values at the vectors $[D'](1)$ are $1$ and $0$, and they do not change. So one has dual forms over $R$.

*In general*, let $W$ be the free module of all families $(r_D)$ of elements of $R$, and let $U \subseteq W$ be the submodule of the families $\bigl(\psi([D](1))\bigr)_D$ for the linear forms $\psi$ on $V^{\otimes N}$. One has to show that $U = W$. The $r \in R$ with $rW \subseteq U$ are an ideal $I$. Suppose that $I \neq R$, and let $\mathfrak{p} \supseteq I$ be a maximal ideal. In $R/\mathfrak{p}$ the image of $c_{11}$ is zero or a unit. In both cases there are dual forms over $R/\mathfrak{p}$, by Step 1 or by the case just treated. Since $V^{\otimes N}$ is free, they lift to linear forms over $R$, and this shows $W = U + \mathfrak{p}W$. By Nakayama's lemma there is $r \in 1 + \mathfrak{p}$ with $rW \subseteq U$. Then $r \in I \subseteq \mathfrak{p}$, so $1 \in \mathfrak{p}$, a contradiction. So $I = R$ and $U = W$.

In particular the vectors $[D](1)$ are independent over $R$.

**Step 3: bending, and item 1.** For $f \colon V^{\otimes m} \to V^{\otimes n}$ with $m \ge 1$ put
$$
  f' = (f \otimes \mathrm{id}) \circ (\mathrm{id}^{\otimes (m-1)} \otimes \eta) \colon V^{\otimes (m-1)} \to V^{\otimes (n+1)}, \qquad
  f = (\mathrm{id}^{\otimes n} \otimes \epsilon) \circ (f' \otimes \mathrm{id}) .
$$
The two snake identities say that $f \mapsto f'$ is a bijection, and the second formula gives its inverse. By definition, the map of a diagram from $m$ to $n$ strands is obtained by the second formula from the map of the same diagram, read from $m - 1$ to $n + 1$ strands. So a relation between the diagrams from $m$ to $n$ strands gives the same relation from $m - 1$ to $n + 1$ strands, and in the end from $0$ to $m + n$ strands. There it is trivial by Step 2. This proves item 1. No braiding was used.

**Step 4: a basis of isotropic vectors.** From now on the situation is that of item 2 or 3. By the [theorem on the crossing](#thm:crossing-from-loop-value) there is a unit $a \in R$ with
$$
  \tau(\beta_{V_0,V_0}) = a \cdot \mathrm{id} + a^{-1} \cdot \eta \circ \epsilon, \qquad \delta = -(a^2 + a^{-2}), \qquad \delta^2 - 4 = (a^2 - a^{-2})^2 . \tag{1}
$$
So $a^2 - a^{-2}$ is not a zero divisor. Let $\mathcal{K}$ be the total ring of fractions of $R[X]$, which is $R[X]$ with all its non-zero-divisors inverted. Then $R \subset \mathcal{K}$, and an element of $R$ that is not a zero divisor in $R$ is a unit in $\mathcal{K}$.

*There is a basis $f_0, f_1$ of $\mathcal{K} \otimes_R V$ in which $\eta(1) = c'\,(f_0 \otimes f_1 - a^{-2} f_1 \otimes f_0)$ with a unit $c'$.* To see this, compare the form with the form in the other order. Let $\sigma$ be the endomorphism of $V$ with the matrix $\sigma_{ij} = \sum_k c_{ik}\,d_{jk}$. Since $c$ and $d$ are inverse to each other,
$$
  \epsilon(x \otimes y) = \epsilon(y \otimes \sigma x), \qquad \operatorname{tr}\sigma = \sum c_{ij}\,d_{ij} = \delta, \qquad \det \sigma = \det c \cdot \det d = 1 . \tag{2}
$$
So $\sigma^2 - \delta\sigma + 1 = (\sigma + a^2)(\sigma + a^{-2}) = 0$. For every vector $v$ this gives eigenvectors
$$
  f_0 = \sigma v + a^{-2} v, \quad \sigma f_0 = -a^2 f_0, \qquad f_1 = \sigma v + a^2 v, \quad \sigma f_1 = -a^{-2} f_1 .
$$
By (2), $\epsilon(f_0 \otimes f_0) = -a^2\,\epsilon(f_0 \otimes f_0)$. Now $(1 + a^2)(1 - a^{-2}) = a^2 - a^{-2}$ is a unit in $\mathcal{K}$, so $1 + a^2$ is one, and $\epsilon(f_0 \otimes f_0) = 0$. In the same way $\epsilon(f_1 \otimes f_1) = 0$, because $(1 + a^{-2})(a^2 - 1) = a^2 - a^{-2}$. Also $\epsilon(f_0 \otimes f_1) = \epsilon(f_1 \otimes \sigma f_0) = -a^2\,\epsilon(f_1 \otimes f_0)$.

One must choose $v$ so that $f_0, f_1$ is a basis. The determinant of $f_0$ and $f_1$ is $(a^2 - a^{-2})$ times the determinant $P$ of $\sigma v$ and $v$. Take $v = e_0 + X e_1$. Then
$$
  P = \sigma_{01} X^2 + (\sigma_{00} - \sigma_{11}) X - \sigma_{10} .
$$
Suppose that $P$ is a zero divisor in $R[X]$. By McCoy's theorem some $r \neq 0$ in $R$ kills all its coefficients. Then $r$ kills
$$
  (\sigma_{00} - \sigma_{11})^2 + 4\,\sigma_{01}\sigma_{10} = (\operatorname{tr}\sigma)^2 - 4 \det\sigma = \delta^2 - 4,
$$
which is not a zero divisor. This is a contradiction. So $P$ is a unit in $\mathcal{K}$, and $f_0, f_1$ is a basis. In it the matrix of $\epsilon$ has zeros on the diagonal, and the inverse matrix gives $\eta(1)$ in the form claimed.

**Step 5: the standard crossing appears.** Put $q = a^2$. In the basis $f_0, f_1$ the formula (1) and the form of $\eta(1)$ give that the crossing is $a^{-1} c_q$ with the [standard rank-two braiding](#thm:fusion-from-simple-fundamental-object) $c_q$, and its inverse is $a\,c_q^{-1}$. One now follows the [proof for planar strands](#thm:strands-are-planar). Let a further strand cross $V_0^{\otimes m}$. In the basis $e_0, e_1$ this gives operators $L_{ij}$ on $V^{\otimes m}$, one for each pair of states in which the strand enters and leaves, and by naturality $\tau(f)$ commutes with them. They are defined over $R$. Over $\mathcal{K}$ the operators for the basis $f_0, f_1$ are linear combinations of them, with the entries of the two base change matrices as coefficients. So $1 \otimes \tau(f)$ commutes with these too. There the operators are known: they contain the torus $K$, the raising operator $\mathcal{E}$ and the lowering operator $\mathcal{F}$, up to units and the factor $q^2 - 1$. This factor is $a^2(a^2 - a^{-2})$, a unit in $\mathcal{K}$. Hence $1 \otimes \tau(f)$ commutes with $K$, $\mathcal{E}$ and $\mathcal{F}$ over $\mathcal{K}$.

**Step 6: the conditions on $\delta$.** With (1), induction on $j$ gives
$$
  S_j(\delta)\,(a^2 - a^{-2}) = (-1)^j \bigl(a^{2(j+1)} - a^{-2(j+1)}\bigr), \qquad
  \bigl(S_j(\delta) - S_{j-1}(\delta)\bigr)(a^2 - 1) = (-1)^j \bigl(a^{2j+2} - a^{-2j}\bigr) .
$$
The right sides are units times $q^{2(j+1)} - 1$ and $q^{2j+1} - 1$. Also $a^2 - 1$ is not a zero divisor, since it divides $a^2 - a^{-2}$. So if $S_j(\delta)$ is not a zero divisor, neither is $q^{2(j+1)} - 1$, and if $S_j(\delta) - S_{j-1}(\delta)$ is not a zero divisor, neither is $q^{2j+1} - 1$. The conditions in items 2 and 3 therefore give over $\mathcal{K}$ exactly the conditions on $q$ in items 1 and 3 of the theorem on planar strands.

**Step 7: item 3, and item 2 from $0$ to $2l$ strands.** The steps in the proof for planar strands after the first use only that a map commutes with $K$, $\mathcal{E}$ and $\mathcal{F}$. For odd $m + n$ they give $1 \otimes \tau(f) = 0$ over $\mathcal{K}$. Since $R \subset \mathcal{K}$ and $V^{\otimes n}$ is free, $\tau(f) = 0$. This is item 3.

Let $m + n = 2l$. One shows by induction on $m$ that a linear map $g \colon V^{\otimes m} \to V^{\otimes n}$ is an $R$-linear combination of noncrossing diagrams if $1 \otimes g$ commutes with $K$, $\mathcal{E}$ and $\mathcal{F}$. Let first $m = 0$. The invariant vector $1 \otimes g(1)$ is a highest-weight vector of weight $0$. The argument for planar strands builds such a vector up from its last tensor factor: either the last strand passes, or it is joined to the last passing strand by a cup. These are the two cases of the recursion for diagrams above. Since $\eta$ is a unit times the cup, it follows that
$$
  1 \otimes g(1) = \sum_D t_D \otimes [D](1) \qquad \text{with } t_D \in \mathcal{K} .
$$
Now one applies the forms $\psi_D$ of Step 2. They are defined over $R$, so $t_D = \psi_D(g(1)) \in R$. Hence $g(1) = \sum_D \psi_D(g(1))\,[D](1)$ holds after the extension to $\mathcal{K}$, and so it holds in $V^{\otimes 2l}$.

**Step 8: item 2.** Let $m \ge 1$. The map $g'$ of Step 3 satisfies the same hypothesis, because $\eta$ commutes with $K$, $\mathcal{E}$ and $\mathcal{F}$. By induction $g'$ is a combination of diagrams, and bending back shows the same for $g$. With $g = \tau(f)$ and Step 5 this proves the first part of item 2.

Let $\mathbf{C}$ and $\tau$ be $R$-linear and $\tau$ injective on the maps from $V_0^{\otimes m}$ to $V_0^{\otimes n}$. If $\tau(f)$ is a combination of the transcriptions of diagrams, then $f$ is the same combination of the diagrams, by injectivity. The diagrams are independent, because their transcriptions are independent by item 1. So they are a basis.

**Item 4.** As in the proof of the [theorem on the crossing](#thm:crossing-from-loop-value), the fibre of $V_{\mathrm f}$ has rank two, the coform and the volume form satisfy the snake identity, and the crossing satisfies (1). The functor to the $R$-modules is linear and faithful. So items 2 and 3 apply, and a map with transcription zero is zero.

**The example.** In the Temperley–Lieb category the snake identity and the value $\delta$ of the loop are the rules for composing diagrams. The crossing gives $\epsilon \circ \beta = (a + a^{-1}\delta)\,\epsilon = -a^{-3}\,\epsilon$. The module $\rho(V_0) = R^2$ is free of rank two. The functor $\rho$ is monoidal because the tensor product of two words is their concatenation, and it is faithful because the maps of the diagrams [are a basis of the comodule maps](#prop:temperley-lieb-comodule-maps). Finally $\delta^2 - 4 = a^{-4}(a^4 - 1)^2$ is not a zero divisor.
