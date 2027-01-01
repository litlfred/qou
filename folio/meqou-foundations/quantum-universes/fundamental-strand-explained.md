These explanations belong to [the definition of a volume form and a fundamental strand](#def:fundamental-object), with its notation.

**The volume form.** Under any strong monoidal fibre functor $\tau$, every monoidal gauge automorphism preserves $\tau(\epsilon)$ automatically by naturality. For $k \ge 3$ no relation between $\eta$ and $\pi$ is assumed.

**The relations.** In degree two $\partial_2\eta$ is spanned by $\tau(\eta)$ itself, and in degree three by its first derivatives.

**The chain.** When this sequence is :refterm[exact]{#meqou-annexes:exact-sequence}, its second map presents the relations of $B$, the next presents the syzygies among those relations, and after $k$ steps the resolution terminates.

**What W2 says.** In degree two, W2 reads $\pi \circ \beta_{Y,Y} = -s^{-1}\,\pi$. The volume form is counted together with W2, which prescribes how crossings act on it. Every degree $k \ge 2$ is permitted.

**What N1 requires.** Both clauses of N1 depend only on the morphism $\mathrm{ev}_Y$, so the kernel need not exist as an object: $\mathrm{ev}_Y$ is not a monomorphism, and any morphism $x \colon \emptystrand \to Y \otimes Y^*$ with $\mathrm{ev}_Y \circ x = 0$ vanishes. By duality, such a morphism $x$ corresponds to an endomorphism of $Y$ whose closed loop vanishes. Thus N1 states that an endomorphism of $Y$ with zero loop value is zero; it holds automatically whenever $Y$ has only scalar endomorphisms, its loop value is not a zero divisor, and $\mathrm{ev}_Y$ is not a monomorphism.

**What N0 and N2 require.** Many copies of a strand behave like functions on a space of finite dimension (N0), and the volume form accounts for the vacuum relations completely in finitely many syzygy steps (N2). On each residue fibre of $R$, a connected graded algebra with these properties is *Artin--Schelter regular*. Because the top term of the chain is the line of the volume form, the regular algebra and the volume form determine one another: a quadratic Koszul Gorenstein algebra of global dimension $k$ is precisely the algebra cut out by the length-two mixed partials of a multilinear form of degree $k$ \cite{dubois-violette2007-multilinear}.

**The vacuum algebra.** The coform of a fundamental object $V$ also defines an algebra prior to transcription. So $\mathrm{Vac}(V)$ is the tensor algebra of $V$ modulo $\eta$ in any additive completion in which these cokernels exist. Its degree-zero component is the monoidal unit $\emptystrand$, whose endomorphisms form the [vacuum ring](#cor:vacuum-ring) $\mathrm{End}(\emptystrand)$. Any strong monoidal functor preserving these cokernels carries $\mathrm{Vac}(V)$ to $R\langle \tau(V)\rangle/(\tau(\eta))$, the first of the vacuum rings above.
