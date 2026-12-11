**Definition 3.1.1.** Choose a set of algebra generators for $A$: $A = k(x_i \mid i\in\Lambda)$ for some index set $\Lambda$.

**3.1.1.1** Let $\alpha$ be a finite length word on the set $\Lambda$, i.e. an ordered expression $\alpha = \alpha_1\alpha_2\cdots\alpha_n$, $\alpha_i \in \Lambda$. Then a *monomial* in $A$ is the ordered product $x_\alpha := x_{\alpha_1}\cdot x_{\alpha_2}\cdots x_{\alpha_n}$.

**3.1.1.2** We say that $A$ has a *monomial basis* $\mathcal{B}$ sub-ordinate to $\Lambda$ if $\mathcal{B}$ is a subset of all words of finite length in $\Lambda$ such that $A$ has a $k$-module basis $A = k\langle x_\beta \mid \beta\in\mathcal{B}\rangle$. We identify $\beta$ with $x_\beta$ to simplify notation.

**3.1.1.3** Assume that $\mathcal{B}$ is well ordered by $<$. Let $f \in A$; then we may write $f$ uniquely as the finite sum $f = c_1b_1 + c_2b_2\cdots + c_nb_n$ for $c_i\in k_0$ and $b_i\in\mathcal{B}$ such that $b_1 > b_2 > \dots > b_n$. Then the *leading* (or head) *monomial* of $f$ with respect to $\mathcal{B}$ and $<$ is defined as $\mathrm{LM}(f) := \mathrm{LM}_<(f) := b_1$, i.e. the largest basis element appearing. The *leading coefficient* is $\mathrm{LC}(f) := \mathrm{LC}_<(f) := c_1$, while the *leading term* is $\mathrm{LT}(f) := \mathrm{LT}_<(f) := \mathrm{LC}(f)\,\mathrm{LM}(f)$.

**3.1.1.4** A *monomial ordering* for a basis $\mathcal{B}$ of an algebra $B$ is a well ordering $<$ on $\mathcal{B}$ such that for $b, b', r, s \in\mathcal{B}$ we have:

(a) if $b < b'$ then $r\cdot b\cdot s < r\cdot b'\cdot s$ whenever $r\cdot b\cdot s \ne 0$ and $\mathrm{LM}(r\cdot b'\cdot s) \ne 0$;

(b) if $b' = \mathrm{LM}(r\cdot b\cdot s) \ne 0$ with $r$ or $s \ne 1$ then $b < \mathrm{LM}(b')$.

**3.1.1.5** If $\mathcal{B}$ admits a monomial ordering $<$, then the pair $(\mathcal{B}, <)$ is an *admissible system*.

**3.1.1.6** If $(\mathcal{B}, <)$ is an admissible system, and $0 \ne f\in A$, then we say that $\beta\in\mathcal{B}$ *divides* $f$, and write $\beta\mid f$, if there are $u, v\in\mathcal{B}$ and $\lambda\in k_0$ such that $\lambda\,\mathrm{LT}(u\cdot\beta\cdot v) = \mathrm{LT}(f)$.

**3.1.1.7** Suppose that $A$ has an admissible system $(\mathcal{B}, <)$ and let $I$ be a (two-sided) ideal in $A$. Suppose that $I$ has a set of generators $G = \{g_\gamma \mid \gamma\in\Gamma\}$ for some index set $\Gamma$. Then we say that $G$ is a *Gröbner–Shirshov basis* with respect to $(\mathcal{B}, <)$ if for every $h\in I$ we have a representation

$$
h = \sum_{j\in J}\lambda_j\, u_j\cdot g_{\gamma_j}\cdot v_j
$$

for $J$ an index set, $\gamma_j\in\Gamma$, $\lambda_j\in k_0$ and $u_j, v_j\in\mathcal{B}$ such that $\mathrm{LM}(u_j\cdot g_{\gamma_j}\cdot v_j) \le \mathrm{LM}(f)$ whenever $u_j\cdot g_{\gamma_j}\cdot v_j \ne 0$.

**3.1.1.8** We call a subset $G \subseteq A$ *unital* if: (a) for all $\gamma\in\Gamma$ we have $\mathrm{LC}(g_\gamma)\in k^\times$; (b) for all $\gamma\in\Gamma$ and for all $\alpha, \beta\in\mathcal{B}$ we have $\mathrm{LC}(\alpha\cdot g_\gamma\cdot\beta)\in k^\times$ whenever $\alpha\cdot g_\gamma\cdot\beta \ne 0$.

**3.1.1.9** For $f, f'\in A$ we say that an *S-polynomial* is constructible about $f$ and $f'$ if there is some $u, u', v, v'\in\mathcal{B}$, $\lambda, \lambda'\in k_0$ such that $\lambda\,\mathrm{LT}(u\cdot\mathrm{LT}(f)\cdot v) = \lambda'\,\mathrm{LT}(u'\cdot\mathrm{LT}(f')\cdot v')$. In which case we write $S := S(f, f') := \lambda u\cdot f\cdot v - \lambda' u'\cdot f'\cdot v'$. We say that $S$ is an S-polynomial about $f$ and $f'$. The choices of $u, u', v, v'$ are not in general unique.

> **Erratum E3.1.** In 3.1.1.7 the bound is printed $\mathrm{LM}(u_j\cdot g_{\gamma_j}\cdot v_j) \le \mathrm{LM}(f)$; there is no $f$ in this definition, and it should be $\le \mathrm{LM}(h)$. In 3.1.1.4 "a basis $\mathcal{B}$ of an algebra $B$" should be "of the algebra $A$". In 3.1.1.3 a "$+$" is missing before $\cdots$. Typographical: "an $k$-module".

> **Erratum E3.2 (settled).** In 3.1.1.4(b), $b'$ is already a basis monomial, so $\mathrm{LM}(b') = b'$ and the condition reads $b < b'$; this is presumably what is meant. In (a) the hypothesis "$\mathrm{LM}(r\cdot b'\cdot s) \ne 0$" is presumably "$r\cdot b'\cdot s \ne 0$", and the conclusion compares leading monomials, $\mathrm{LM}(r\cdot b\cdot s) < \mathrm{LM}(r\cdot b'\cdot s)$, since $r\cdot b\cdot s$ need not be a basis element. The definition of a quasi-zero above ("for all $b, c$ not both $1$, $bac = 0$") is also as printed and may be meant with "there exist". Compare with \cite{leitnerpawloski2004}. **Settled 2026-11-29 (delegated by the author):** The readings given above are adopted: $b < b'$ in (b), and in (a) the hypothesis $r\cdot b'\cdot s \ne 0$ with the conclusion comparing leading monomials. The definition of a quasi-zero is kept as printed.
