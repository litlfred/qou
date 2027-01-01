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

**Proof (cited).** Let $\mathcal{U}$ be a non-principal ultrafilter on $\mathbb{N}$ and ${}^*\mathbb{R} = \mathbb{R}^{\mathbb{N}}/\mathcal{U}$ the ultrapower, with $[a]$ the class of a sequence $a$. By Łoś's theorem ${}^*\mathbb{R}$ is a real-closed ordered field containing $\mathbb{R}$ as the classes of constant sequences \cite{robinson1966,goldblatt1998}. The map $a \mapsto [a]$ respects pointwise addition and multiplication. If $a_n \le b_n$ for all $n \ge N$, the set of such $n$ is cofinite, so it lies in $\mathcal{U}$ and $[a] \le [b]$. If $a_n \to L$, then for every real $r > 0$ the set $\{n : |a_n - L| < r\}$ is cofinite, so $|[a] - L| < r$; thus $[a] - L$ is infinitesimal. The field ${}^*\mathbb{R}$ has the cardinality of the continuum, and $\mathbf{No}$ contains a copy of every real-closed ordered field whose universe is a set, by an embedding that extends the canonical $\mathbb{R} \subset \mathbf{No}$ \cite{conway1976,ehrlich2012}. An ordered-field embedding $\iota$ over $\mathbb{R}$ keeps order and infinitesimals, so $\mathrm{ev}_\omega := \iota \circ [\,\cdot\,]$ has every listed property. $\square$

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
