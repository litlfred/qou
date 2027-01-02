# Axiom N2: the volume form is not zero

2 January 2027. Before and after. Links are shown as plain text.

**Why.** The corollary on three letters says that a strand of degree three has three states under N0 and N2 alone. As the definition wrote N2, a strand with zero fibre satisfied both axioms, because every term of its chain except $B \to R$ is zero. So the corollary was false in that one case. The Lean was right: its N2 also says that the volume form spans a line over every residue field (`Chain.Exact.one_P` in `MathlibExt/ExactChain.lean`).

**What changes.** One clause in N2. The two proofs use it. The corollary and the degree bound stay word for word, and so does the Lean.

**Who verifies N2.** The comodule universe, the universe with a given loop value and the weight model all do so through item 4 of the degree bound. That item now shows that the form is not zero. The quantum spaces and elliptic forms in the scope remark have a non-zero form by their formulas. No other page needs a change.

**Literature.** For a connected graded algebra, exactness with a last term of rank one is part of Artin--Schelter regularity, which N0 and N2 express; the clause adds nothing new to it.

## Axiom N2 in the definition of a fundamental strand

Before:

> is a partial derivative of the volume form: over every residue field of $R$, the chain of the volume form is exact.

After:

> is a partial derivative of the volume form: over every residue field of $R$, the image of $\tau(\eta)$ is not zero and the chain of the volume form is exact.

## Proof of the fundamental-strand degree bound

Before:

> The fibre is not zero, because on a zero fibre every map is the identity and W3 fails. So $n \ge 1$. From now on

After:

> From now on

Before:

> The chain is exact at $\kappa$ and at $B$, so the partials with one letter span all letters, and $p_1 = n$. Since $n \ge 1$, some partial is not zero, so $\eta$ is not zero, and $p_0 = p_k = 1$.

After:

> By N2 the form $\eta$ is not zero, so $p_0 = p_k = 1$ and $n \ge 1$. The chain is exact at $\kappa$ and at $B$, so the partials with one letter span all letters, and $p_1 = n$.

Before:

> In degree two the ring of the volume form is one of these rings, with $c = \eta$, and the chain is

After:

> In degree two the ring of the volume form is one of these rings, with $c = \eta$. Since $u$ is a unit, $\eta$ is not zero over $\kappa$. The chain is

## Proof of the corollary on three letters

Before:

> in which every vacuum ring has polynomial growth and the chain of the volume form is exact.

After:

> in which every vacuum ring has polynomial growth, the volume form is not zero and the chain of the volume form is exact.
