**Terminology: "condensation"**

The conjectured vanishing $E_\infty^{p, >0}(n) = 0$ says that every higher
:refterm[descent]{#meqou-foundations:descent} residue collapses onto the diagonal. There would be no
off-diagonal jet-tower contributions at saturated $n$: the shell
would condense into a single graded piece. For $n \notin \mathfrak{M}$
some off-diagonal piece is expected to survive, as the algebraic content of
non-saturation (residual capacity to absorb crossing energy). That is a
further expectation, which the conjecture does not state.

The phenomenology this picks up is standard. At
$n \in \mathfrak{M}$ the binding-energy curve flattens, the next
nucleon adds nearly-zero binding, and the shell is mathematically
"full". The homological formulation looks for this in a spectral sequence,
rather than in a shell-model fit.

**Relation to the categorical-neutrality conjecture**

[Categorical neutrality of saturated shells: full-twist identity action on $\Phi_n$ at magic $n \geq 8$](../../meqou-geometry-and-mass/mass-endomorphism/categorical-neutrality-saturated-shells.md)
is a second conjecture about the same levels. It says that the full twist $\Delta_n^2$ acts as the identity on $\Phi_n$ at
$n \in \mathfrak{M}$ with $n \geq 8$. For $n \leq 14$ this forces the
Wedderburn support of $\Phi_n$ onto self-conjugate partitions; for larger
$n$ self-conjugate support is a further assumption.

The two conjectures concern different objects: $\Phi_n$ on the Hecke
side, and the Białynicki-Birula sequence of $A_n$ on the brane-tower
side. One would like to pass from one to the other through the
:refterm[descent projection]{#meqou-foundations:descent-involution} $\hat\tau$ and rigidity in the sense of
Yekutieli \cite{yekutieli2021-rigidity-overview}. No such argument is known, and whether either
conjecture implies the other is open.

**Relation to the Hoefsmit / matrix-evaluation programme**

The Hoefsmit programme computes characters of $H_k(q)$ from
seminormal-form matrices at $k = 3, \dots, 10$
([the Wedderburn-weighted nuclear shell-structure conjecture](../../meqou-empirics/observations/magic-numbers-from-q.md)).
It does not compute the Białynicki-Birula sequence. No entry of
$E_\infty^{p, q}(n)$ has been computed at a magic number, so there is no
numerical evidence for the conjecture. A proof would not need matrices at
large $n$
([the homological statement and the $k \geq 12$ matrix barrier](../../meqou-empirics/observations/k12-barrier-bypass.md)).

**Operator-level support (clarification)**

The "Wedderburn support of $\Phi_n$ onto self-conjugate
partitions" in the comparison with categorical neutrality above describes operator-level support.
$\Phi_n$ has zero matrix entries on non-self-conjugate isotypical
components, but the operator on the self-conjugate components is
generically non-trivial. It is not the Plancherel-weighted
character sum $\sum_{\lambda = \lambda'} w_\lambda \chi^\lambda$,
which vanishes identically at certain atomic-braid cycle types.

**Discussion**

This remains conjectural, and no evidence for it is known. The
statement also needs a precise reading before it can be tested. The
readings that have been made precise, by fixing the algebra, the filtration and
the cohomology, do not single out the magic numbers. For example, for
$H_n(q)$ filtered by Coxeter length the corresponding vanishing holds
[for every $n$](#meqou-geometry-and-mass:cor:hecke-length-limit-page-vanishing). A reading with
content must fail at some $n$ that is not magic. What motivates the
conjecture is the experimental binding curve, whose slope drops at the seven
values $\{2, 8, 20, 28, 50, 82, 126\}$.

The downstream cone affects the higher-magic-number predictions
$n \in \{50, 82, 126\}$ where matrix evaluation remains unavailable.
Any result quoting these higher-magic-number predictions therefore
depends on this conjecture, and stays conjectural until either the
conjecture is proved or the prediction is reclassified as a numerical
empirical claim.
