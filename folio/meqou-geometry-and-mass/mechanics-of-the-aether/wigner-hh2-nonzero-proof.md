The idea is to test the deformation against the centre. A trivial deformation is isomorphic to $\mathcal{U}[\varepsilon]$, so it keeps a lift of every central element. The shift deformation moves the Casimir in a way that no central element can follow, and the reason is a grading derivation that cannot be inner.

**Step 1: the deformation is flat.** Let $\mathcal{U}_\varepsilon$ be generated over $k[\varepsilon]/(\varepsilon^2)$ by $E, F, K^{\pm 1}$ with the relations of $\mathcal{U}$, except $EF - FE = \varphi(K) + \varepsilon$. Order the monomials as $F^a K^b E^c$. The only ambiguity of the rewriting system is the overlap of the $K$–$E$ and $E$–$F$ rules with $K$ and $F$, and it resolves because conjugation by $K$ fixes $\varphi(K) + \varepsilon$: both $\varphi(K)$ and the scalar $\varepsilon$ commute with $K$. By the diamond lemma \cite{bergman1978} the monomials $F^a K^b E^c$ are a basis of $\mathcal{U}_\varepsilon$ over $k[\varepsilon]/(\varepsilon^2)$. So $\mathcal{U}_\varepsilon$ is a flat first-order deformation of $\mathcal{U}$, and it defines a class in $HH^2(\mathcal{U}, \mathcal{U})$ \cite{gerstenhaber1964}. The class is zero exactly when there is an isomorphism $\mathcal{U}[\varepsilon] \cong \mathcal{U}_\varepsilon$ that is the identity modulo $\varepsilon$.

**Step 2: a trivial class would make $\delta$ inner.** Put $g(K) = (qK + q^{-1}K^{-1})/(q - q^{-1})^2$ and $C = FE + g(K)$. One checks $g(K) - g(q^{-2}K) = \varphi(K)$, and this is what makes $C$ central in $\mathcal{U}$. In $\mathcal{U}_\varepsilon$ the same element is no longer central. The extra $\varepsilon$ in $EF - FE$ gives
$$
[E, C] = \varepsilon E, \qquad [F, C] = -\varepsilon F, \qquad [K, C] = 0 .
$$
Suppose the class were zero. The isomorphism $\mathcal{U}[\varepsilon] \cong \mathcal{U}_\varepsilon$ sends the central element $C$ of $\mathcal{U}[\varepsilon]$ to a central element of $\mathcal{U}_\varepsilon$ of the form $C + \varepsilon C'$ with $C' \in \mathcal{U}$. Commuting it with $E$, $F$ and $K$ and reading off the coefficient of $\varepsilon$ gives
$$
[C', E] = E, \qquad [C', F] = -F, \qquad [C', K] = 0 .
$$
So $\delta = [C', -]$ would be an inner derivation of $\mathcal{U}$.

**Step 3: $\delta$ is not inner.** Suppose $C' \in \mathcal{U}$ satisfies the three equations. Since $C'$ commutes with $K$, it lies in the weight-zero part of $\mathcal{U}$, which is spanned by the products $K^m (FE)^b$. Take the simple module $V_n$ of dimension $n$, with weight vectors $v_0, \dots, v_{n-1}$, $K v_j = q^{n-1-2j} v_j$ and $E v_j = c_j v_{j-1}$ with $c_j \neq 0$ for $1 \le j \le n-1$. Both $K$ and $FE$ act diagonally, so $C'$ acts by scalars $C' v_j = f_j v_j$. Apply $[C', E] = E$ to $v_j$. The left side is $c_j (f_{j-1} - f_j) v_{j-1}$ and the right side is $c_j v_{j-1}$, so $f_{j-1} - f_j = 1$, and therefore
$$
f_j = f_0 - j \qquad (0 \le j \le n-1).
$$
Now look at how $f_j$ depends on $j$. On $v_j$ the element $K$ acts by $q^{n-1}$ times $q^{-2j}$, and $FE$ acts by a Laurent polynomial in $q^{j}$ whose exponents lie in $\{-2, 0, 2\}$, with coefficients that depend on $n$. So there is a finite set $S$ of integers, fixed by $C'$ and independent of $n$, such that
$$
f_j = a_0 + \sum_{s \in S,\, s \neq 0} a_s\, (q^{s})^j
$$
for all $j$, with coefficients $a_s$ that may depend on $n$. Since $q$ is not a root of unity, $q^s \neq 1$ for $s \neq 0$.

The two descriptions of $f_j$ cannot agree once $n$ is large. The operator $h(j) \mapsto h(j+1) - u\, h(j)$ with $u = q^s$ kills the term $a_s (q^s)^j$, multiplies every other exponential term by the non-zero number $q^t - u$, and sends an affine function of slope $\beta \neq 0$ to an affine function of slope $\beta(1 - u) \neq 0$. Each application shortens the window of $j$ by one. Removing all the terms with $s \neq 0$ in turn leaves a constant on one side and an affine function of non-zero slope on the other, over a window of at least two values of $j$, which is impossible. This needs a window of $|S| + 2$ consecutive values, so it applies to every $V_n$ with $n \ge |S| + 2$. The Lean statement `exp_sum_ne_affine` is exactly this step, over any integral domain. Hence no $C'$ exists and $\delta$ is not inner, which proves item 2.

**Conclusion.** By step 2 a trivial class would make $\delta$ inner, and by step 3 it is not. So the shift deformation is a non-zero class in $HH^2(\mathcal{U}, \mathcal{U})$, which proves item 1. The argument says nothing about other classes. For instance, the deformations $EF - FE = \varphi(K) + \varepsilon \psi(K)$ with $\psi$ without constant term keep a central lift of the Casimir, so this test cannot tell whether they are trivial, and the bound $\dim \le 1$ is not reached this way.
