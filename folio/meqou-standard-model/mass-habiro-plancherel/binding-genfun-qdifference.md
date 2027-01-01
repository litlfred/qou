Let $G(x;q)=\sum_{n\geq 0} B_n(K)\,x^n$ be the generating function of the
body-order binding terms
([Binding many-body series equals the jet-order filtration: $B(K)=\sum_n m_e\,a_D^{(n)}$](#conj:binding-manybody-eq-jet-filtration)).
Suppose $G$ satisfies a fibre-level $q$-difference equation

$$
G(qx;q) \;=\; R(q,x)\,G(x;q),
\qquad R(q,x)=\sum_{j=0}^{d} r_j(q)\,x^j\in\mathbb{Q}(q)[x]\ \text{of depth }d .
$$

Then the body terms satisfy the **linear $q$-recurrence**

$$
(q^n - r_0)\,B_n \;=\; \sum_{j=1}^{\min(n,d)} r_j\,B_{n-j}, \qquad n \ge 0,
$$

whose coefficients depend on the position through $q^n$; conversely, the
recurrence for all $n$ implies the $q$-difference equation. Every term $B_n$ with $q^n \neq r_0$ is fixed by
$R$ and the earlier terms, so whatever growth the $B_n$ show is an output of $R$,
not a fitted constant.

The coefficients are not constant in $n$: for $R = 1 - x$ the solution
$B_n = 1/(q;q)_n$ gives $1, -1, 1/3, -1/21, 1/315$ at $q = 2$, which satisfies no
constant-coefficient recurrence of depth $1$ or $2$. If moreover $R$ depends
smoothly on $q$ near $q = 1$ with $R(q,x) = 1 + (q-1)\,\rho(x) + O((q-1)^2)$, then
in the **confluent limit** $q \to 1$ the $q$-difference equation passes to the
linear (Dirac-type) differential equation $x\,\partial_x G = \rho(x)\,G$: the fibre
$q$-shift becomes the derivation $x\,\partial_x$. At a fixed $q_0 \neq 1$ the
realised relation remains a $q_0$-difference equation.

The recurrence and its confluent limit are the standard passage from a $q$-holonomic
generating function to a $q$-recursive coefficient sequence (coefficients
polynomial in $q^n$) and its
confluent (differential) limit; they hold for *any* such $R$. What is
**open** is the existence and identity of the kernel $R$ for the binding
$G$. By the precision-floor obstruction (the $c_k$ information bound, which
makes term data unmeasurable beyond low order), $R$ **cannot** be fixed by
fitting the $B_n$; it must be derived from the fibre root-of-unity
singularity structure of the Seiberg--Witten differential
([The Seiberg–Witten period is an algebraic residue sum](#meqou-geometry-and-mass:prop:sw-period-residue-sum)). This is the
same $q$-difference machinery as the $\mathfrak{Q}_\beta$ precision ladder, applied to
the binding series.

> **Scope of the rank-1 hypothesis: unsatisfiable on both
> proposed carriers; the proposition survives only in rank $2$.** The
> supposition above is a *first-order* (rank-1) $q$-difference relation. Two
> carriers have been proposed for $G$, and neither admits one.
>
> The **raw** carrier (the ordinary generating function of the raw body terms
> $B_n = I(n)/n$) was excluded by the confluent/Gevrey growth argument
> (proved).
> That exclusion explicitly re-targeted the conjecture at the
> **$q$-Borel / Gevrey-normalized** carrier $b_n = f_n/[n]_q!$, predicting depth
> $d = 2$. The normalized carrier provably satisfies
> $[m+2]_q\,b_{m+2} = b_{m+1} + b_m$, i.e. the operator
> $L_{\mathcal{K}} = (q^2x-1)\sigma^2 - (q-1)\sigma - (q-1)$.
>
> A scalar kernel is a first-order right factor $\sigma - a$ of
> $L_{\mathcal{K}}$, i.e. a solution $a\in K(x)$ of the $q$-Riccati equation
> $(q^2x-1)\,a(qx)\,a(x) - (q-1)\,a(x) - (q-1) = 0$. Writing $a = P/Q$ and
> clearing denominators, the three terms have degrees $1+2p$, $p+u$ and $2u$
> with $p = \deg P$, $u = \deg Q$. The first is odd-shaped and the third even,
> so $1+2p = 2u$ is impossible over $\mathbb{Z}$; a two-line case split then
> gives that the maximum is attained **exactly once** for every $(p,u)$, and a
> lone top-degree term cannot cancel. Hence no rational $a$ exists,
> $\mathcal{K}$ is irreducible of rank $2$, and **no nonzero solution of
> $L_{\mathcal{K}}$ obeys any scalar relation $G(qx) = R(q,x)G(x)$ with
> $R \in K(x)$**, and a fortiori none with $R\in\mathbb{Q}(q)[x,x^{-1}]$ of any
> depth $d$; the depth never enters the argument, only the degrees do.
> This exclusion is proved.
>
> **Structural exclusion via Newton slopes.** The parity is the
> Newton-slope invariant: $L_{\mathcal{K}}$ is pure isoclinic of slope
> $\tfrac12$ at infinity, every rank-1 $q$-difference module has *integer*
> slope, and Newton slopes are additive on sub- and quotient modules.
> Independently corroborated by the van der Put--Reversat classification of
> pure modules \cite{vanderput-reversat2007,vanderput2006}: a pure module of
> non-integral slope $d/r$, $\gcd(d,r)=1$, and rank $r$ is $E(r,d,b)$ in
> Bugeaud's notation \cite{bugeaud2011}, and it is irreducible.
>
> **Scope of this exclusion.** Here $\sigma$ shifts the index $m$ and $x = q^m$
> is the *sequence* variable, so the exclusion is about solutions of
> $L_{\mathcal{K}}$ as functions of $q^m$. It is not a statement about the
> generating function $G(x) = \sum_m b_m x^m$ of the proposition, whose $x$ is a
> formal variable. That $G$ does satisfy a scalar relation of depth $2$: with
> the Jackson integer $[m]_q = (q^m-1)/(q-1)$ one has
> $G(qx) - G(x) = (q-1)\sum_m [m]_q\, b_m x^m$, and the recurrence together with
> $b_0 = b_1 = 1$ turns the right side into $(q-1)(x + x^2)\,G(x)$, so
> $$G(qx) = \bigl(1 + (q-1)x + (q-1)x^2\bigr)\,G(x).$$
>
> **What survives.** The recurrence and its confluent limit are unaffected and the depth-$2$
> prediction stands, yet *depth $2$ means rank $2$*: the kernel is a rank-$2$
> endomorphism $A(q,x)$ acting on $(G, \sigma G)$, whose $\tau$-image is a first-order
> two-component system, which is what "Dirac-type" already asks for. Restated
> in rank $2$ the proposition is intact; restated in rank $1$ it is vacuous.
> The exclusion is over $K(x)$: after a degree-$2$ **ramified** base change
> (adjoining $q^{1/2}$, $x^{1/2}$) the slope becomes the integer $1$ and a
> scalar kernel does exist on the double cover, relating half-shifts (that is,
> even and odd body orders separately). That ramification is the missing
> structure, not a gap in the argument.

**Geometric target of the kernel module (literature).** Fix $q\in\mathbb{C}$
with $0<|q|<1$ and let $K=\mathbb{C}(\{z\})$ be the field of germs of
meromorphic functions at $0$, with $\varphi(z)=qz$. Van der Put and Reversat
show that a $q$-difference module $M$ over $K$ induces functorially a vector
bundle $v(M)$ on the Tate curve $\mathbb{C}^{*}/q^{\mathbb{Z}}$, for all slopes,
and recover Atiyah's classification of indecomposable bundles on that curve as
a corollary \cite[Introduction, §2]{vanderput-reversat2007}. Two points of
convention apply before this is used here. First, the kernel module
$\mathcal{K}$ above is stated over $K(x)$ with $q$ an indeterminate and its
slope is read at $x=\infty$, so the functor applies only after $q$ is
specialised to a complex number with $|q|\neq 1$ and the module is passed to
germs at a point; for $|q|>1$, as at the :refterm[aether]{#meqou-annexes:aether} value $q_0$, one replaces
$(q,\Phi)$ by $(q^{-1},\Phi^{-1})$, which leaves the lattice $q^{\mathbb{Z}}$,
and so the curve, unchanged. Second, the Tate curve $\mathbb{C}^{*}/q^{\mathbb{Z}}$
is not the Descartes elliptic curve $\mathcal{E}_q$ of
[the Descartes elliptic curve](#meqou-geometry-and-mass:prop:descartes-elliptic-curve); the symbol
$\mathcal{E}_q$ keeps that meaning, and the bundle $v(\mathcal{K})$ itself is
not constructed in this paper.
