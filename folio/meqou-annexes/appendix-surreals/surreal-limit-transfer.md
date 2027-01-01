**Proposition (archimedean specialisation).** There is an $\omega$-evaluation
$\mathrm{ev}_\omega : \mathbb{R}^{\mathbb{N}} \to \mathbf{No}$ of real
sequences, sending constants to their embedded reals, respecting
pointwise addition and multiplication, transferring eventual pointwise
domination to the surreal order, and evaluating every convergent
sequence infinitesimally close to its limit:

$$
  a_n \to L
  \quad\Longrightarrow\quad
  \mathrm{ev}_\omega(a) - L \in \mathfrak{m},
  \qquad
  \mathrm{st}\bigl(\mathrm{ev}_\omega(a)\bigr) = L .
$$

Here $\mathfrak{m}$ is the infinitesimal ideal of the finite valuation
ring ([valuation ring of finite surreals](#rem:valuation-ring-finite-surreals))
and $\mathrm{st}$ the [standard-part map](#meqou-foundations:def:surreal-standard-part-functor).

**Proof (cited).** Let $\mathcal{U}$ be a non-principal ultrafilter on $\mathbb{N}$ and ${}^*\mathbb{R} = \mathbb{R}^{\mathbb{N}}/\mathcal{U}$ the ultrapower, with $[a]$ the class of a sequence $a$. By Łoś's theorem ${}^*\mathbb{R}$ is a real-closed ordered field containing $\mathbb{R}$ as the classes of constant sequences \cite{robinson1966,goldblatt1998}. The map $a \mapsto [a]$ respects pointwise addition and multiplication. If $a_n \le b_n$ for all $n \ge N$, the set of such $n$ is cofinite, so it lies in $\mathcal{U}$ and $[a] \le [b]$. If $a_n \to L$, then for every real $r > 0$ the set $\{n : |a_n - L| < r\}$ is cofinite, so $|[a] - L| < r$; thus $[a] - L$ is infinitesimal.

It remains to embed ${}^*\mathbb{R}$ into $\mathbf{No}$ **over $\mathbb{R}$**, so that constants go to their embedded reals. Ehrlich's theorem that every real-closed ordered field is isomorphic to an initial subfield of $\mathbf{No}$ \cite[p. 1253]{ehrlich2001} gives some embedding, but not necessarily one fixing $\mathbb{R}$: an archimedean real-closed subfield of $\mathbf{No}$ need not be $\mathbb{R}$ (for example the real closure of $\mathbb{Q}(\pi + \varepsilon)$). The over-$\mathbb{R}$ embedding comes from saturation:
1. $\mathbf{No}$ is an $\eta_{\mathrm{On}}$-ordered real-closed field: for any sets $L < R$ of surreals there is an $x$ with $L < x < R$ \cite{conway1976,alling1987}. By Tarski's quantifier elimination for real-closed fields, a 1-type over a set $A$ is determined by the cut it makes in the real closure of $A$, so $\mathbf{No}$ is $\kappa$-saturated for every cardinal $\kappa$.
2. The theory of real-closed fields is model complete, so $\mathbb{R} \preceq \mathbf{No}$ and $\mathbb{R} \preceq {}^*\mathbb{R}$; hence ${}^*\mathbb{R}$ and $\mathbf{No}$ satisfy the same sentences with parameters from $\mathbb{R}$.
3. A $\kappa^+$-saturated model elementarily embeds, over any parameter set of size at most $\kappa$, every model of size at most $\kappa$ of its theory with those parameters \cite[§5.1]{chang-keisler1990}. With $\kappa = 2^{\aleph_0}$ this gives an elementary embedding $\iota : {}^*\mathbb{R} \to \mathbf{No}$ fixing $\mathbb{R}$ pointwise.

An ordered-field embedding over $\mathbb{R}$ keeps order and infinitesimals, so $\mathrm{ev}_\omega := \iota \circ [\,\cdot\,]$ has every listed property, including $\mathrm{ev}_\omega(r, r, \ldots) = r$. $\square$

This is the block-level home for the "move analytic $\to$ surreal"
operation: an analytic *limit statement* becomes a surreal
*equality up to an infinitesimal* — and, after $\mathrm{st}$, an exact
equality. Two consequences follow:

1. *Limits are computed by* $\mathrm{st} \circ \mathrm{ev}_\omega$.
2. *Limit comparison*: if $a_n \le b_n$ eventually and both converge,
   then $\lim a_n \le \lim b_n$.
   The eventual inequality is
   transferred to a single surreal inequality at $\omega$ and the
   archimedean conclusion recovered by the proved monotonicity of
   $\mathrm{st}$. The classical strict-inequality collapse is visible
   structurally: $\mathrm{ev}_\omega(a) < \mathrm{ev}_\omega(b)$ is
   compatible with equal standard parts, so only $\le$ survives the
   wall.

**Scope**

The evaluation is not canonical: it depends on the ultrafilter and
on the embedding. The Berarducci–Mantova interpretation of
transseries as germs of surreal functions \cite{berarducci-mantova2019} supplies a
canonical one for the definable-germ class (evaluation of the germ at
$\omega$). Neither construction is available from the axiomatised
surreal-field interface alone, so on that interface the properties
are carried as a hypothesis; the proposition is that $\mathbf{No}$
satisfies it.

**Relation to resummation**

For a *convergent* sequence, $\mathrm{st} \circ \mathrm{ev}_\omega$ is
ordinary summation. For a *divergent Gevrey-1* asymptotic series the
same composite, applied to the Berarducci–Mantova evaluation of the
associated transseries, is the median resummation — the identification
recorded in [st is median resummation](#rem:st-is-median-resummation).
The proposition is therefore the convergent-sector base case of the
resummation dictionary: it fixes the normalisation that any
median-resummation extension must restrict to.
