# Group D construction history removed from the paper (2026-12-07)

Owner ruling, 2026-12-07 (verbatim): "We don't need things in the paper that were historical only relative to the construction of the paper itself. Those are more like audit logs. It's only historical if it's referencing external as prior art or something like that".

Each entry gives the file, the block label, and the removed text verbatim as it stood at the source commit. Author notes are quoted as their TypeScript source.

## `folio/quantum-observable-universe/lifting-and-descent/algebraic-filter-classification.ts` (def:algebraic-filter-classification)

Author note removed:

```ts
{ kind: "refined-framing", date: "2026-12-07", body: "Reclassified from proposition `prop:algebraic-filter-classification` to definition (owner: \"Fix all as proposed\", 2026-12-07): that $[F_A, \\alpha]$ is either zero or non-zero is a dichotomy, not a theorem; the block names the two classes. The previous text read: \"The commutator $[F_A, \\alpha]$ classifies $\\alpha$ into exactly one of two types: 1. Fermionic (matter). $[F_A, \\alpha] \\neq 0$. 2. Bosonic (radiation). $[F_A, \\alpha] = 0$.\"" }
```

## `folio/quantum-observable-universe/lifting-and-descent/brane-boundary-chirality-interface.ts` (rem:brane-boundary-chirality-interface)

Author note removed:

```ts
{ kind: "note", date: "2026-12-07", body: "Item 4 of prop:brane-boundary as stated before 2026-12-07, moved here as an interpretive remark (owner: \"Fix all as proposed\", 2026-12-07)." }
```

## `folio/quantum-observable-universe/lifting-and-descent/brane-boundary-exceptional-object.ts` (conj:brane-boundary-exceptional-object)

Author note removed:

```ts
{ kind: "status", date: "2026-12-07", body: "Items 2 and 3 of prop:brane-boundary as stated before 2026-12-07, kept in their original wording (owner: \"Fix all as proposed\", 2026-12-07). Not derived: in general $\\ker r_n$ contains all of $\\Omega^1_{A_{n-1}}$, whose rank is the dimension of the gauge group, so simplicity can hold at most for suitably small $S$; the restriction of the descent projection to $\\partial A_n$ and the identification with monodromy fixed points are not constructed." }
```

The mathematical status sentence of this note is kept as a shorter status note; only the sentence recording where the wording came from is removed.

## `folio/quantum-observable-universe/lifting-and-descent/brane-boundary-structure.ts` (prop:brane-boundary)

Author note removed:

```ts
{ kind: "refined-framing", date: "2026-12-07", body: "Statement narrowed to what is proved (owner: \"Fix all as proposed\", 2026-12-07): the non-empty kernel and the idempotence of the descent projection are proved; the codimension bound is conditional on an analyticity assumption, now stated; the exceptional-object and monodromy clauses moved to conj:brane-boundary-exceptional-object and the chirality interface to rem:brane-boundary-chirality-interface. The idempotent formerly called the descent involution is called the descent projection. The previous text read: \"The defining boundary $\\partial A_n$ possesses four key properties: 1. Codimension. In the archimedean realisation, $\\partial A_n$ corresponds to a closed subset in $\\mathcal{S}_n$ of real codimension $\\geq 2$. 2. Exceptional object. At each degeneration locus of the restriction $r_n$, the kernel $\\ker(r_n|_S)$ is isomorphic to a simple object of $\\mathbf{C}$. Archimedianly, this is $\\mathbb{P}^1(\\mathbb{C}) \\cong S^2$, the exceptional divisor of the topological blow-up. 3. Involution symmetry. The descent involution $\\hat{\\tau}_n$ restricts to an endomorphism of $\\partial A_n$. Its fixed subobjects coincide with the monodromy fixed points of the quantum characteristic classes. 4. Chirality interface (archimedean). [...]\"" }
```

## `folio/quantum-observable-universe/lifting-and-descent/ccg-crossed-module-structure.ts` (lem:ccg-crossed-module-structure)

Author note removed:

```ts
{ kind: "refined-framing", date: "2026-12-07", body: "Statement narrowed (owner: \"Fix all as proposed\", 2026-12-07): the boundary $\\partial(a) = a \\cdot \\mathbf{1}$ needs the scalars in the group, which holds for the group of invertible sections of the level-$n$ algebra and fails for the compact group $\\mathrm{SU}(2)$, whose only scalars are $\\pm\\mathbf{1}$. The previous text read: \"At each level $n$, the pair $(\\mathrm{SU}_{q_n}(2), \\mathcal{O}_M^{\\times})$ is a crossed module, with boundary $\\partial(a) = a \\cdot \\mathbf{1}$ and conjugation action $g \\cdot a = g a g^{-1}$.\"" }
```

## `folio/quantum-observable-universe/lifting-and-descent/cosimplicial-crossed-groupoid.ts` (prop:cosimplicial-crossed-groupoid)

Author note removed:

```ts
{ kind: "refined-framing", date: "2026-12-07", body: "The cosimplicial identities for the jet-prolongation cofaces and descent codegeneracies are now a hypothesis (owner: \"Fix all as proposed\", 2026-12-07); they are not checked for these maps. The previous text read: \"Equipped with the Yekutieli triples $(x^{(n)}, g^{(n)}, a^{(n)})$, the assignment $[n] \\mapsto \\mathfrak{G}_n$ from the simplex category $\\Delta$ to the $2$-category of gerbes on $M$ extends to a *cosimplicial crossed groupoid*. In this cosimplicial object: [...]\"" }
```

## `folio/quantum-observable-universe/lifting-and-descent/descent-cocycle-deviation-proof.ts` (rem:descent-cocycle-deviation-computation)

Author note removed:

```ts
{ kind: "note", date: "2026-12-07", body: "Formerly the proof block `prf:descent-cocycle-deviation`; it became this remark when the lemma it proved was reclassified as `rem:descent-cocycle-deviation` (owner: \"Fix all as proposed\", 2026-12-07)." }
```

## `folio/quantum-observable-universe/lifting-and-descent/descent-cocycle-deviation.ts` (rem:descent-cocycle-deviation)

Author note removed:

```ts
{ kind: "refined-framing", date: "2026-12-07", body: "Reclassified from lemma `lem:descent-cocycle-deviation` to remark (owner: \"Fix all as proposed\", 2026-12-07): as a lemma it asserted its own hypothesis. Its former proof block is now the remark `rem:descent-cocycle-deviation-computation`, which shows when the recursion holds. The previous statement read: \"Under the central extension $\\mathfrak{G}_{n+1} \\to \\mathfrak{G}_n$ with local lift data $a_{ij}^{(n)} \\in \\mathcal{O}_M^{\\times}$, assume the cocycle deviation at level $n+1$ is given by the recursion [...]. Then the recursion holds at every level $n$ and for every triple $(i, j, k)$.\"" }
```

## `folio/quantum-observable-universe/lifting-and-descent/descent-condition.ts` (prop:descent-condition)

Author note removed:

```ts
{ kind: "refined-framing", date: "2026-12-07", body: "Item 3 now defines global consistency (owner: \"Fix all as proposed\", 2026-12-07); the term was undefined. The previous item 3 read: \"$A_\\infty$ is globally consistent if and only if $\\kappa_n = 0$ for every $n$, that is, if and only if each $g^{(n)}$ is a Čech coboundary $\\delta b^{(n)}$ that the $2$-morphism data can absorb.\"" }
```

## `folio/quantum-observable-universe/lifting-and-descent/global-gluing.ts` (prop:global-gluing)

Author note removed:

```ts
{ kind: "refined-framing", date: "2026-12-07", body: "Statement made conditional and narrowed to what is proved (owner: \"Fix all as proposed\", 2026-12-07): the twisted-deformation input and the smooth setting are hypotheses, uniqueness is up to twisted gauge equivalence, and the identification of $\\mathcal{A}_\\infty$ is conditional. The previous text read: \"The local deformations of the Frobenius–Hopf object $A$ induce a twisted associative deformation admitting a unique global gluing via Yekutieli's twisted quantization map: the direct limit algebra $\\mathcal{A}_\\infty$ is a well-defined global section of a sheaf of twisted deformation algebras on the underlying site $\\mathcal{S}$.\"" }
```

## `folio/quantum-observable-universe/lifting-and-descent/jet-prolongation-C.ts` (cor:jet-prolongation-C)

Author note removed:

```ts
{ kind: "note", date: "2026-12-07", body: "Relocated from the statement (owner: \"Fix all as proposed\", 2026-12-07; Lean meta-commentary does not belong in a result statement): Dimension preservation is one of the **defining conditions** of a jet prolongation, not a consequence of the others: `prolonged` and `base` are independent data, so nothing forces their CR dimensions to agree except the condition itself. The statement returns that condition under a readable name and derives nothing. Read the statement as fixing what a prolongation *is*, not as a corollary of the construction." }
```

## `folio/quantum-observable-universe/lifting-and-descent/jet-prolongation.ts` (prop:jet-prolongation)

Author note removed:

```ts
{ kind: "refined-framing", date: "2026-12-07", body: "The no-integral clause now carries the hypothesis $\\dim G \\geq 1$ (owner: \"Fix all as proposed\", 2026-12-07): for finite $G$, $\\mathrm{Lie}(G) = 0$, $TG = G$ and the obstruction does not arise. The previous text read: \"in characteristic zero $\\mathcal{O}(TG)$ has no nonzero integral, since $TG$ contains the vector group $\\mathrm{Lie}(G)$.\"" }
```

## `folio/quantum-observable-universe/lifting-and-descent/motivic-perpetual-obstruction-euler.ts` (conj:motivic-perpetual-obstruction-euler)

Author note removed:

```ts
{
      kind: "status",
      date: "2026-12-07",
      body:
        "The statement of thm:motivic-perpetual-obstruction before 2026-12-07, kept here in its original wording with its sketch relabelled as a heuristic (owner: \"Fix all as proposed\", 2026-12-07). " +
        "Not proved: the Lean (`motivic_perpetual_obstruction_frobenius`) takes the trace-growth bound as a hypothesis and does not relate the Frobenius trace to $\\chi(A)$, so neither the exceptional set $\\{p \\mid \\chi(A)\\}$ nor the Galois-cohomology clause is derived.",
    }
```

The mathematical status sentence of this note is kept as a shorter status note; only the sentence recording where the wording came from is removed.

## `folio/quantum-observable-universe/lifting-and-descent/motivic-perpetual-obstruction.ts` (thm:motivic-perpetual-obstruction)

Author note removed:

```ts
{
      kind: "refined-framing",
      date: "2026-12-07",
      body:
        "Restated to what is proved (owner: \"Fix all as proposed\", 2026-12-07): the trace-growth bound of the Lean theorem is now a hypothesis and the conclusion is non-triviality outside a finite set of places. The previous statement, that $\\chi(A) \\neq 0$ forces non-triviality at every $p \\nmid \\chi(A)$ together with its Galois-cohomology form, its sketch and the subsumption paragraph, is kept in its original wording as conj:motivic-perpetual-obstruction-euler. Previous title: \"Motivic perpetual obstruction: $\\chi^{\\mathrm{mot}}_A$ is non-trivial at almost every finite place when $\\chi(A) \\neq 0$\".",
    }
```

## `folio/quantum-observable-universe/lifting-and-descent/ordering-jet-compatibility.ts` (prop:ordering-jet-compatibility)

Author note removed:

```ts
{ kind: "refined-framing", date: "2026-12-07", body: "Items 2 and 4 narrowed to what is proved (owner: \"Fix all as proposed\", 2026-12-07): compatibility is stated for monomials, and the direct-limit clause is stated for the union of the tower, whose elements are linear combinations of words, rather than for $\\varinjlim \\mathrm{End}(A_n)$. The previous item 2 read: \"If $a \\prec_{n+1} b$, then $c \\cdot a \\prec_{n+1} c \\cdot b$ and $a \\cdot d \\prec_{n+1} b \\cdot d$ for all $c, d \\in A_{n+1}$.\" The previous item 4 read: \"The direct limit algebra $\\mathcal{A}_\\infty = \\varinjlim \\mathrm{End}(A_n)$ carries a filtered admissible ordering $\\prec_\\infty = \\bigcup_n \\prec_n$. Every element $a \\in \\mathcal{A}_\\infty$ has a well-defined leading monomial $\\mathrm{LM}(a)$ with respect to $\\prec_\\infty$. The Gröbner--Shirshov reduction algorithm terminates on every element of $\\mathcal{A}_\\infty$ that belongs to a finite level $A_n$.\"" }
```

## `folio/quantum-observable-universe/lifting-and-descent/p3-blowup-yekutieli-sobolev.ts` (rem:blowup-yekutieli-sobolev)

Author note removed:

```ts
{ kind: "note", date: "2026-12-07", body: "Section \"Blowup as cohomological obstruction\" of the former def:blowup-yekutieli, moved here in its original wording when that block was reclassified as def:blowup-yekutieli (owner: \"Fix all as proposed\", 2026-12-07)." }
```

## `folio/quantum-observable-universe/lifting-and-descent/p3-blowup-yekutieli.ts` (def:blowup-yekutieli)

Author note removed:

```ts
{
      kind: "refined-framing",
      date: "2026-12-07",
      body: "Reclassified from proposition `prop:blowup-yekutieli` to definition (owner: \"Fix all as proposed\", 2026-12-07): the block defines smoothness through the tower and the obstruction level; it proves nothing beyond them. The gerbe hypothesis of prop:yekutieli-lifting is now stated. The Sobolev-regularity section (\"Blowup as cohomological obstruction\") moved, in its original wording, to the remark rem:blowup-yekutieli-sobolev. Previous title: \"Blowup mechanism as Yekutieli lifting obstruction in the brane tower\". The first section previously read: \"The recursive brane tower with jet prolongations produces a sequence of central extensions of gerbes [...] A velocity field $v$ on the state bundle is **smooth** if and only if it lifts through the entire tower. It admits a compatible representative at every level $A_n$.\"",
    }
```

## `folio/quantum-observable-universe/lifting-and-descent/qu-to-qou.ts` (thm:qu-to-qou)

Author note removed:

```ts
{ kind: "refined-framing", date: "2026-12-07", body: "Item 1 made conditional (owner: \"Fix all as proposed\", 2026-12-07): the strict drop in Krull dimension and the finiteness of $d_0$ are now hypotheses, since observability does not by itself supply them. The previous text read: \"*Descent terminates.* The geometric descent tower has finite length, bounded by $\\mathrm{Krulldim} Z(\\mathrm{End}_{\\mathbf{C}}(A))$. Observability ensures each step is a strict reduction because the $G_q$-action is faithful.\" The Lean field `BranchData.riemann_hurwitz` was corrected the same day from $R_{\\mathrm{tot}} = 2d + |\\chi|$ to $R_{\\mathrm{tot}} = 2d - \\chi(S)$, matching item 4." }
```

## `folio/quantum-observable-universe/lifting-and-descent/vacuum-state.ts` (prop:vacuum-state)

Author note removed:

```ts
{ kind: "refined-framing", date: "2026-12-07", body: "Statement corrected (owner: \"Fix all as proposed\", 2026-12-07). $G_q$ acts trivially by conjugation on each $\\mathrm{End}_{\\mathbf{C}}(A_n)$, so every functional is invariant and invariance cannot single one out; uniqueness now holds among descent-compatible functionals, given $\\mathrm{End}_{\\mathbf{C}}(A_0) = R \\cdot \\mathrm{id}$. The previous text read: \"There exists a unique $R$-linear functional $\\varphi \\colon \\mathcal{A}_\\infty \\to R$ with $\\varphi(\\mathrm{id}) = 1$ that is $G_q$-invariant [...] In the archimedean realisation, $G_q = \\mathrm{SU}_q(2)$ and $\\varphi$ is the unique normalised $\\mathrm{SU}(2)$-invariant state on the $C^*$-algebraic direct limit.\"" }
```

## `folio/quantum-observable-universe/lifting-and-descent/yekutieli-lifting.ts` (prop:yekutieli-lifting)

Author note removed:

```ts
{ kind: "refined-framing", date: "2026-12-07", body: "Gerbe hypothesis made explicit (owner: \"Fix all as proposed\", 2026-12-07). The previous text read: \"The [jet prolongation](#prop:jet-prolongation) produces central extensions of gerbes: $1 \\to \\mathcal{B} \\to \\mathfrak{G}_{n+1} \\to \\mathfrak{G}_n \\to 1$. [...] Suppose this stack is a gerbe banded by $\\mathcal{B}$.\" The jet prolongation supplies the Hopf algebra $T(A)$ and its splitting; that the stacks of Hopf lifts are $\\mathcal{B}$-banded gerbes forming central extensions is now an assumption of the statement." }
```

## `folio/quantum-observable-universe/quantum-observable-universes/categorical-fourier-peter-weyl.md` (conj:categorical-fourier-peter-weyl)

Text removed or reworded (verbatim):

```markdown
This is the Peter–Weyl reading formerly given in the existence statement for $\mathcal{F}$, which proves only the Wick-rotation construction over $R[i, q^{\pm 1}]$ and its conditional monoidality.
```

## `folio/quantum-observable-universe/quantum-observable-universes/categorical-laplace-monoidal.md` (conj:categorical-laplace-monoidal)

Text removed or reworded (verbatim):

```markdown
This is the claim, formerly part of the existence statement, that $\mathcal{L}$ is a monoidal functor $(\mathrm{End}_{\mathbf{C}}(A), \ast_q) \to (\mathrm{End}_{\mathbf{C}}(A), \cdot)$, with its target corrected to $\mathrm{End}(\mathbf{1})$-valued functions of $s$.
```

## `folio/quantum-observable-universe/lifting-and-descent/jet-prolongation-categorical-jet-proof.md` (prf:jet-prolongation-categorical-jet)

Text removed or reworded (verbatim):

```markdown
*Why the quotient by $I^2$ is the right object.* The earlier candidate $A \otimes \Omega^1(A)$
```

## `folio/quantum-observable-universe/lifting-and-descent/motivic-perpetual-obstruction-euler.md` (conj:motivic-perpetual-obstruction-euler)

Text removed or reworded (verbatim):

```markdown
**Subsumption of prior arguments.**
This conjecture would subsume every prior argument for the non-vanishing of $\kappa_n$ at the Kummer levels $n \nmid \chi(A)$;
```
