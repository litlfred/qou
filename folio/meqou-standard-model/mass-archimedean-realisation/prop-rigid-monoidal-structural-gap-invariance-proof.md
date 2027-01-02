Recall from the statement that
$\Delta_{F,G}(\mathfrak{H}) = F(\mathfrak{H}) - G(|\tau(\beta_{\mathfrak{H}})|)$,
where $F$ and $G$ do not depend on the convention and
$\tau \colon \mathrm{End}_{\mathbf{C}}(A^{\otimes n}) \to \mathbb{C}_q$
is the canonical Markov trace. An *operator-volume convention* is a
rule for evaluating the divergent :refterm[brane]{#meqou-annexes:brane} tower
$\sum_i \Phi_q(z_i)$ attached to $\mathfrak{H}$; it prescribes
(i) which tower summands enter and with what weights or depths, and
(ii) which operator data feed the tower argument. The only
quantity in the definition of $\Delta_{F,G}$ that could
conceivably depend on such a rule is $\tau(\beta_{\mathfrak{H}})$.

The idea is that a convention can only change how the divergent tower is
regularised, while the braid itself is always evaluated by a functional
obeying the Markov axioms; since such a functional is unique, every
convention feeds the same number into $G$. The proof has three steps:
uniqueness of the trace, a check that each convention leaves the trace
functional alone, and substitution into $\Delta_{F,G}$. The convention
families are taken from their definitions in
[Brane tower lives in the $z$-Habiro ring](#conj:brane-tower-z-habiro);
only those definitions are used, not the conjecture stated there.

**Step 1: uniqueness of the Markov trace.**  For $H_n(q)$ at
generic $q$, the functional satisfying M1 ($\mathrm{tr}(1) = 1$),
M2 (cyclicity) and M3 (the Markov axiom
$\mathrm{tr}^{(n)}(x \cdot \sigma_{n-1}) = z \cdot \mathrm{tr}^{(n-1)}(x)$
with the framework parameter $z = q^{3}/(q^{2}+1)$) is unique
([Markov-trace uniqueness](#meqou-geometry-and-mass:prop:markov-trace-frobenius-selection);
Jones \cite{jones1987}, Wenzl \cite{wenzl1988}). Consequently any
two evaluation routes that compute a functional obeying M1–M3, such as
seminormal-form evaluation, recursive Markov peeling or the Wenzl
bridge, return the same value $\tau(\beta)$ on any given braid
$\beta$, and in particular the same magnitude $|\tau(\beta)|$.

**Step 2: each of the six conventions factors through the same
categorical trace.**  Each of the six brane-tower convention
families defined in
[Brane tower lives in the $z$-Habiro ring](#conj:brane-tower-z-habiro)
(scalar uniform-$k$, $\ell n_0 + k$, per-eigenvalue operator-valued,
multiplicity / Type-B-fold, pair-knot product-volume and pair-knot
Markov-trace) is, by its defining prescription, a regularization of the divergent analytic $\Phi_q$
tower. Case by case:

1. *Scalar uniform-$k$* truncates the tower at a fixed depth $k$;
   it acts only on the tower index set.
2. *$\ell n_0 + k$* is a level-selection variant of the same
   truncation; again only the tower index set changes.
3. *Per-eigenvalue operator-valued* replaces the scalar tower
   argument with the eigenvalue-resolved operator argument; the
   trace functional applied to the categorical factor still
   satisfies M1–M3.
4. *Multiplicity / Type-B-fold* reweights tower summands by
   folded-crystal multiplicities; the fold acts on the index set of
   the tower, not on the trace functional.
5. *Pair-knot product-volume* substitutes pair-knot composite
   volumes for per-generator volumes inside the tower argument.
6. *Pair-knot Markov-trace* evaluates the pair-knot composite by a
   trace functional satisfying M1–M3, which by Step 1 coincides
   with the canonical trace on the composite element.

In every case the convention's output factors as a
convention-dependent tower regularizer composed with one and the
same categorical evaluation: none of the six prescriptions modifies
the functional applied to $\beta_{\mathfrak{H}}$, which in each
family obeys M1–M3 and therefore, by Step 1, equals the canonical
Markov trace. The conventions differ only in how the divergent
tower is regularized, and the tower does not appear in the definition of
$\Delta_{F,G}$.

**Step 3: convention-independence of $\Delta_{F,G}$.**
Let $c$ and $c'$ be any two of these conventions. By Steps 1 and 2,
the categorical factor computed under either convention is the
canonical value: Step 2 says each convention applies an M1–M3 functional
to $\beta_{\mathfrak{H}}$, and Step 1 says there is only one. Hence
$|\tau(\beta_{\mathfrak{H}})|_c = |\tau(\beta_{\mathfrak{H}})|_{c'}$.
The remaining ingredients $F$ and $G$ make no reference to the convention. Substituting into
the defining formula,

$$
  \Delta_{F,G}(\mathfrak{H})\big|_{c}
  \;=\;
  \Delta_{F,G}(\mathfrak{H})\big|_{c'},
$$

so $\Delta_{F,G}(\mathfrak{H})$ depends only on the
categorical-trace invariant $\tau(\beta_{\mathfrak{H}})$ and is
strictly invariant under the choice of operator-volume convention. $\square$
