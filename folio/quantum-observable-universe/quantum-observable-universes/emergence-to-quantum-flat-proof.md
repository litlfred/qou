The proposition connects two conditions on a connection: quantum flatness, which is a statement about a $2$-connection $(A, B)$ for the $2$-group $\mathrm{INN}(G_q)$, and the instanton equation $F_A^- = 0$, which is a statement about $A$ alone. Steps 1 and 2 identify the Lie algebra in which $A$ and $B$ take values. Step 3 shows that flatness together with simplicity of $B$ gives the instanton equation, and Step 4 runs the argument backwards, which is the direction the statement asserts.

*Step 1: The volume constraint determines the Lie algebra.*
The categorical volume constraint provides a non-degenerate epimorphism
$\epsilon \colon \Lambda^2 V \to \mathbf{1}$. Under the forgetful functor
$\tau$, this endows the rank-$2$ module $\tau(V)$ with a
$q$-antisymmetric pairing whose invariance algebra is
$\mathfrak{su}_q(2)$. This is the Lie algebra of the reconstructed
group $G_q$, and hence of the identity crossed module
$\partial \colon G_q \xrightarrow{\mathrm{id}} G_q$ defining the strict inner-automorphism $2$-group
$\mathrm{INN}(G_q)$ under the crossed-module classification of John C. Baez and Aaron D. Lauda \cite{baez2004}.

*Step 2: The determinant-one condition descends to the
2-form datum.*
For a general crossed module $\partial \colon H \to G_q$, vanishing fake curvature \cite[§4]{baez-schreiber2007} imposes $F_A = \mathrm{d}\partial(B)$; for $\mathrm{INN}(G_q)$ ($\partial = \mathrm{id}_{G_q}$), a $2$-connection $(A, B)$ takes values in
$\mathfrak{g}_q = \mathfrak{su}_q(2)$ and quantum
flatness sets $B = F_A$ directly, so $B$ inherits the
tracelessness forced by the determinant constraint
$\det(g_V) = 1$ of [$\mathrm{SU}(2)$ emergence](#thm:su2-emergence): $B$ is
$\mathrm{Ad}(P)$-valued with $\mathrm{tr}B = 0$, i.e.
$\mathfrak{su}_q(2)$-valued rather than $\mathfrak{gl}_q(2)$-valued.

*Step 3: Simplicity plus :refterm[quantum flatness]{#quantum-flatness} gives the :refterm[instanton]{#categorical-instanton}
equation.*
Imposing the simplicity constraint
$B \in \Gamma(\Lambda^+\!H^* \otimes \mathrm{Ad}(P))$
([self-dual 2-group](#rem:self-dual-2group)) and combining with $F_A = B$
yields $F_A = F_A^+$, hence $F_A^- = 0$. Infinitesimally, the equivalence between vanishing fake curvature and $F_A^- = 0$ under simplicity holds for any crossed module whose Lie-algebra differential $\mathrm{d}\partial \colon \mathfrak{h} \to \mathfrak{g}_q$ is an isomorphism; selecting $\mathrm{INN}(G_q)$ uniquely among strict $2$-groups over $G_q$ requires in addition group-level faithfulness $\ker(\partial) = 1$ and surjectivity $\mathrm{coker}(\partial) = 1$ so no discrete central kernel or outer quotient remains.

*Step 4: The instanton axiom gives quantum flatness.*
Conversely, let $A$ satisfy the instanton axiom $F_A^- = 0$, so
$F_A = F_A^+ \in \Gamma(\Lambda^+\!H^* \otimes \mathrm{Ad}(P))$. Setting
$B := F_A$ defines a $2$-connection $(A, B)$ for $\mathrm{INN}(G_q)$ that
satisfies the simplicity constraint and the vanishing fake-curvature
condition $F_A = B$, i.e. quantum flatness; and by Step 3 this is the only
simple $B$ with vanishing fake curvature for the given $A$. So quantum
flatness is a consequence of the instanton axiom, and under simplicity the
two conditions are equivalent.

The Lean theorems prove Steps 3 and 4 over any ring, with the curvature
and the $2$-form field in a module split by the anti-self-dual projection:
`instanton_of_flat_simple` is Step 3 for any crossed module whose
differential commutes with the projections,
`existsUnique_flat_simple` is Step 4 with uniqueness when the differential
is a linear isomorphism, and `emergence_to_quantum_flat` is the
equivalence for $\partial = \mathrm{id}$. Steps 1 and 2 rest on
[$\mathrm{SU}(2)$ emergence](#thm:su2-emergence) and are not re-proved here. $\square$
