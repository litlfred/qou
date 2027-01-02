This appendix develops Conway's surreal numbers $\mathbf{No}$ as a
realisation of the :refterm[Quantum Observable Universe]{#meqou-foundations:quantum-observable-universe} alongside $\mathbb{R}$
(or $\mathbb{C}$). $\mathbf{No}$ is the unique proper-class
real-closed field containing every ordered-field extension of
$\mathbb{R}$, including the hyperreals $^{*}\mathbb{R}$, the ordinals
$\mathrm{Ord}$, and all Hahn series $\mathbb{R}((t^{G}))$ \cite{conway1976,ehrlich2012}.

**How this appendix relates to the rest of the paper.** The paper is developed over a general commutative ring $R$, and its categorical results hold for every $R$ at once ([why not the real numbers](#meqou-foundations:prose:intro-why-not-the-reals)). Neither $\mathbb{R}$ nor $\mathbf{No}$ is the native ground field: both are realisations applied at the end. The surreal realisation is the one that keeps the algebraic structure of an error term, naming infinitesimal and infinite errors as genuine elements instead of collapsing them to a real bound, and the classical statements are recovered from it by taking standard parts. The axiomatic hypotheses are stratified into three levels: infinitesimals, standard parts, and limit transfer require only a non-archimedean ordered field extending $\mathbb{R}$ (such as the hyperreals $^{*}\mathbb{R}$); birthday bounds adjoin an ordinal-valued :refterm[birthday grading]{#meqou-foundations:birthday-grading}; and statements invoking Conway simplicity use the full surreal field structure modelled by $\mathbf{No}$. Each block states its status. The proved results are mostly algebraic statements over a commutative ring or an ordered field (limit transfer at the hyperreals, rational cuts, divided-power identities, sign rules for transseries); beside them stand conjectures, which say so in their titles or statements, and remarks that interpret blocks of the main text.

**Motivation for the surreal lift**

Four distinct uses motivate the lift:

1. **An explicit ambient for $q \to 1$ limits.** Setting
   $q = 1 + \varepsilon$ for an infinitesimal $\varepsilon \in
   \mathbf{No}$ offers a replacement for the classical-limit
   functor ([classical limit functor](#meqou-foundations:def:classical-limit-functor)),
   which carries an obstruction: the evaluation at a specific surreal,
   composed with Robinson's standard-part map \cite{robinson1966}.
   The classical regime becomes a quotient, not a limit. For
   sequences this is proved at the hyperreals
   ([limit transfer](#meqou-geometry-and-mass:thm:hyperreal-standard-part-transfer)), and for
   structure constants rational in $q$ and regular at $q = 1$
   ([standard part at $q = 1 + \varepsilon$](#prop:classical-limit-stpart));
   for the functor it is a
   [reading](#rem:classical-limit-functor-question).

2. **A grading source aligned with braid combinatorics.** Gonshor's
   sign-sequence presentation of $\mathbf{No}$ \cite{gonshor1986} assigns
   every surreal a function $\alpha \to \{+,-\}$ for some ordinal
   $\alpha$. The :refterm[Hecke]{#hecke-algebra} generator $\sigma$ has two eigenvalues
   ($q$ and $-q^{-1}$), so a braid word decorated with eigenspace
   choices produces a sign sequence and therefore a surreal number.
   The Hoefsmit seminormal form ([Hoefsmit seminormal
   form](#meqou-foundations:prop:hoefsmit-seminormal-form)) turns out to *be* the
   surreal $\{L \mid R\}$ construction in disguise
   ([Hoefsmit is surreal construction](#meqou-geometry-and-mass:prop:hoefsmit-conway-sign-embedding)).

3. **Named values for blow-ups and singularities.** The Möbius
   energy integral, renormalisation scales, and hyperbolic-volume
   divergences become elements of $\mathbf{No}$
   (infinite surreals like $\omega$, $\omega^2$) rather than
   informal symbols $\infty$. Counterterms become named negative
   surreals.

4. **Infinitesimal axioms.** Strict equalities in the QOU axioms
   (:refterm[Frobenius pairing]{#meqou-foundations:frobenius-pairing} $= \mathrm{id}$; [observability cohomology](#meqou-foundations:def:quantum-observable-universe) (the invariant states of the adjoint object, axiom N1)
   $= 0$; vacuum $= 0$) can be relaxed to hold *up to an
   infinitesimal*. The archimedean theory is recovered by taking
   standard parts, and the surreal theory would carry, in addition,
   the size of the infinitesimal deviation. For the first two the
   relaxed axiom is proved to be the strict one; the relaxed vacuum
   loop is recorded as a reading.

**Lossiness of the lift**

Replacing $\mathbb{R}$ with $\mathbf{No}$ appears to give up Lebesgue
measure, Hilbert-space completions, and hyperbolic geometry. A survey
of the QOU development shows that most of these are never used in an
essential way (see
[analytic obstructions](#rem:analytic-obstructions)):

- **Lebesgue measure** enters only the Möbius energy integral
  (one block). Everywhere else, "integrals" are categorical
  (Frobenius counit) or reduce to rational/algebraic formulas.
- **Hilbert completion** appears in exactly one proof
  passage, where the only step invoking completion is the word
  "dense", which can be replaced by "spans the algebraic
  direct limit" without loss.
- **Hausdorff dimension** is given by the rational formula
  $d_H(q) = (2q-1)^2/q^3$, so it transfers to $\mathbf{No}$
  exactly.
- **Spectral theorems** are never used; Hoefsmit's seminormal
  form diagonalises Hecke generators algebraically over
  $\mathbb{Q}(q^{1/2})$.

The only obstructions that genuinely bite are the Möbius
energy integral and the hyperbolic-volume side of the :refterm[Kashaev]{#kashaev-invariant}
comparison. The paper's mass formula, which passes from the Hoefsmit seminormal form through the :refterm[Markov trace]{#markov-trace} and the Jones polynomial to the categorical mass, transfers to $\mathbf{No}$ unchanged.

**Non-goals**

This appendix does **not**:

- claim a physical interpretation of non-archimedean values (the
  work is purely mathematical);
- replace any main-text proof (the paper's results stand without it);
- solve the Kashaev–Murakami–Murakami volume conjecture (its form as
  [an identity at infinite indices](#prop:kashaev-standard-part)
  is equivalent to the limit form);
- construct a canonical Lebesgue-like measure on $\mathbf{No}$
  (it has none; the appendix sidesteps this rather than
  solving it).

**Structure of the appendix**

The next block, the thread of this appendix, walks the sections in order and says why each is needed for the next.
