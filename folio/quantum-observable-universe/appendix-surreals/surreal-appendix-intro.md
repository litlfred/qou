This appendix develops Conway's surreal numbers $\mathbf{No}$ as a
realisation of the :refterm[Quantum Observable Universe]{#quantum-observable-universe} alongside $\mathbb{R}$
(or $\mathbb{C}$). $\mathbf{No}$ is the unique proper-class
real-closed field containing every ordered-field extension of
$\mathbb{R}$, including the hyperreals $^{*}\mathbb{R}$, the ordinals
$\mathrm{Ord}$, and all Hahn series $\mathbb{R}((t^{G}))$ \cite{conway1976,ehrlich2012}.

**How this appendix relates to the rest of the paper.** The paper is developed over a general commutative ring $R$, and its categorical results hold for every $R$ at once ([why not the real numbers](#prose:intro-why-not-the-reals)). Neither $\mathbb{R}$ nor $\mathbf{No}$ is the native ground field: both are realisations applied at the end. The surreal realisation is the one that keeps the algebraic structure of an error term, naming infinitesimal and infinite errors as genuine elements instead of collapsing them to a real bound, and the classical statements are recovered from it by taking standard parts. The axiomatic hypotheses are stratified into three levels: infinitesimals, standard parts, and limit transfer require only a non-archimedean ordered field extending $\mathbb{R}$ (such as the hyperreals $^{*}\mathbb{R}$); birthday bounds adjoin an ordinal-valued :refterm[birthday grading]{#birthday-grading}; and statements invoking Conway simplicity use the full surreal field structure modelled by $\mathbf{No}$. The claims here are either **remarks** interpreting existing blocks, **conjectures** pending further development, or **definitions** of new auxiliary structures.

**Motivation for the surreal lift**

Four distinct uses motivate the lift:

1. **An explicit ambient for $q \to 1$ limits.** Setting
   $q = 1 + \varepsilon$ for an infinitesimal $\varepsilon \in
   \mathbf{No}$ replaces the (classically broken) classical-limit
   functor ([classical limit functor](#def:classical-limit-functor))
   with the evaluation at a specific surreal, composed with
   Robinson's standard-part map \cite{robinson1966}. The classical
   regime becomes a quotient, not a limit.

2. **A grading source aligned with braid combinatorics.** Gonshor's
   sign-sequence presentation of $\mathbf{No}$ \cite{gonshor1986} assigns
   every surreal a function $\alpha \to \{+,-\}$ for some ordinal
   $\alpha$. The :refterm[Hecke]{#hecke-algebra} generator $\sigma$ has two eigenvalues
   ($q$ and $-q^{-1}$), so a braid word decorated with eigenspace
   choices produces a sign sequence and therefore a surreal number.
   The Hoefsmit seminormal form ([Hoefsmit seminormal
   form](#prop:hoefsmit-seminormal-form)) turns out to *be* the
   surreal $\{L \mid R\}$ construction in disguise
   ([Hoefsmit is surreal construction](#prop:hoefsmit-is-surreal-construction)).

3. **Named values for blow-ups and singularities.** The Möbius
   energy integral, renormalisation scales, and hyperbolic-volume
   divergences become honest elements of $\mathbf{No}$
   (infinite surreals like $\omega$, $\omega^2$) rather than
   informal symbols $\infty$. Counterterms become named negative
   surreals.

4. **Infinitesimal axioms.** Strict equalities in the QOU axioms
   (:refterm[Frobenius pairing]{#frobenius-pairing} $= \mathrm{id}$; [observability cohomology](#def:quantum-observable-universe) (the invariant states of the adjoint object, axiom 3)
   $= 0$; vacuum $= 0$) can be relaxed to hold *up to an
   infinitesimal*. The archimedean theory is recovered by taking
   standard-parts; the surreal theory is strictly stronger
   (carries information about the infinitesimal deviation).

**Lossiness of the lift**

A first-pass survey suggests that replacing $\mathbb{R}$ with
$\mathbf{No}$ must give up Lebesgue measure, Hilbert-space
completions, and hyperbolic geometry. But
an honest survey of the QOU development shows most of these
are *never actually used* in a load-bearing way (see
[analytic obstructions](#rem:analytic-obstructions)):

- **Lebesgue measure** enters only the Möbius energy integral
  (one block). Everywhere else, "integrals" are categorical
  (Frobenius counit) or reduce to rational/algebraic formulas.
- **Hilbert completion** appears in exactly one proof
  passage, where the only step invoking completion is the word
  "dense" — which can be replaced by "spans the algebraic
  direct limit" without loss.
- **Hausdorff dimension** is given by the rational formula
  $d_H(q) = (2q-1)^2/q^3$, so it transfers to $\mathbf{No}$
  exactly.
- **Spectral theorems** are never used; Hoefsmit's seminormal
  form diagonalises Hecke generators algebraically over
  $\mathbb{Q}(q^{1/2})$.

The only obstructions that genuinely bite are the Möbius
energy integral and the hyperbolic-volume side of the :refterm[Kashaev]{#kashaev-invariant}
comparison. This paper's mass-formula pipeline — Hoefsmit $\to$ :refterm[Markov trace]{#markov-trace} $\to$ Jones polynomial $\to$ categorical mass — transfers to $\mathbf{No}$ unchanged.

**Non-goals**

This appendix does **not**:

- claim a physical interpretation of non-archimedean values (the
  work is purely mathematical);
- replace any main-text proof (this paper's results stand on their own over $\mathbb{R}$);
- solve the Kashaev–Murakami–Murakami volume conjecture (though it offers a
  reformulation that separates the algebraic from the
  transcendental parts — see [Kashaev surreal
  reformulation](#conj:kashaev-surreal));
- construct a canonical Lebesgue-like measure on $\mathbf{No}$
  (it has none; the appendix sidesteps this rather than
  solving it).

**Structure of the appendix**

The [Archimedean specialisation](#sec:surreals-archimedean-algebraic) states the
algebraic core that survives unchanged and lists the analytic
obstructions; the [depth-correspondence status](#sec:surreal-b1-status)
shows what survives of calculus up to infinitesimals. The
[construction and grading](#sec:surreal-construction-grading) and
[standard-part](#sec:standard-part-classical-limits) sections construct
the birthday and sign-sequence gradings and the standard-part
functor. [Relaxing strict equalities](#sec:relaxing-strict-equalities)
relaxes the strict QOU axioms. The
[conjectural reformulations](#sec:surreal-speculative) give two:
the aether as a Hahn series, and Kashaev's conjecture as a
standard-part identity.
