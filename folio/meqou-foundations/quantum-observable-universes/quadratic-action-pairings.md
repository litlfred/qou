Let $R$ be a commutative ring and $W$ an $R$-module. A *quadratic action* on $W$ is a symmetric $R$-bilinear form $\beta$ on $W$; its *value* is $S(e) = \beta(e, e)$ and its *variation* at $e$ is the linear form $\delta S_e(h) = 2\,\beta(e, h)$.

1. $S(e + h) = S(e) + \delta S_e(h) + S(h)$ for all $e, h \in W$.
2. $S(r e) = r^2\,S(e)$, $\delta S_e(e) = 2\,S(e)$, and $\delta S_e(h) = S(e + h) - S(e) - S(h)$.
3. For an $R$-linear $\varepsilon \colon W \to R$, $\beta(x, y) = \varepsilon(x)\,\varepsilon(y)$ is a quadratic action with $S(e) = \varepsilon(e)^2$ and $\delta S_e(h) = 2\,\varepsilon(e)\,\varepsilon(h)$.
4. The value at one field does not determine the variation there: on $W = \mathbb{Z}$ with $\beta(x, y) = xy$, $S(1) = S(-1)$ but $\delta S_1 \ne \delta S_{-1}$.

Now let $\mathbf{C}$ be a preadditive $R$-linear monoidal category, $V$ and $V^{\vee}$ objects, and $P = \mathrm{Hom}(V^{\vee} \otimes V, \emptystrand)$ the $R$-module of pairings, which contains the [Frobenius pairing](#def:frobenius-pairing) $\int_A \circ \mu$ when $V = V^{\vee} = A$. For a co-pairing $\eta \colon \emptystrand \to V^{\vee} \otimes V$ let $c_\eta(T) = T \circ \eta \in \mathrm{End}(\emptystrand)$.

5. $c_\eta$ is $R$-linear, and $c_\eta(G) = c_\eta(T)$ if and only if $G - T \in \ker c_\eta$.
6. If $c_\eta(G) = c_\eta(T)$ implied $G = T$ for every co-pairing $\eta$ and all $G, T$, then $P$ would have at most one element.

Part 1 is what makes $\delta S$ the variational derivative of $S$: it is the first-order term of $S$ at $e$, with remainder exactly $S(h)$, so for a quadratic action the derivative is algebraic and needs no limit, as in the abelian gauge case of [the variational equations](#prop:variational-equations). Part 3, applied to $\varepsilon \circ c_\eta$ for an $R$-linear $\varepsilon \colon \mathrm{End}(\emptystrand) \to R$, gives a quadratic action on the pairings built from a single scalar reading, whose variation is nonetheless a bilinear form on $P$. Parts 4 to 6 say that a scalar does not carry that bilinear form: an equation between contractions is an equation between pairings only up to the kernel of the contraction.
