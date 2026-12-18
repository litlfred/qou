Let $(\mathbf{C}, A, \tau)$ be a model of a [quantum observable universe](#def:quantum-observable-universe) with distinguished [fundamental object](#def:fundamental-object) $V_{\mathrm f} \in \mathbf{C}$, whose transcribed image is $V = \tau(V_{\mathrm f})$.

**Simple fundamental object (former named choice N68).** The fundamental object is simple: its only endomorphisms are the scalars,
$$
  \operatorname{End}_{\mathbf{C}}(V_{\mathrm f}) = R \cdot \mathrm{id}_{V_{\mathrm f}} .
$$

Because $\epsilon$ identifies $V_{\mathrm f}$ with its dual, morphisms $V_{\mathrm f} \otimes V_{\mathrm f} \to \mathbf 1$ correspond to endomorphisms of $V_{\mathrm f}$. The condition is therefore equivalent to saying that every pairing $V_{\mathrm f} \otimes V_{\mathrm f} \to \mathbf 1$ is $r\,\epsilon$ for some $r \in R$: there is one volume form on $V_{\mathrm f}$, up to the choice of unit.

**What it says.** A non-scalar idempotent $p \in \operatorname{End}(V_{\mathrm f})$ would split $V_{\mathrm f} = pV_{\mathrm f} \oplus (1-p)V_{\mathrm f}$ into two sectors, so $V_{\mathrm f}$ would be a composite. It says that the fundamental object has no such internal parts: it is elementary in the sense of Wigner, for whom an elementary system is an irreducible representation \cite{wigner1939}.

The condition is stated inside $\mathbf{C}$ and mentions neither the aether parameter nor any quantum group. The definition of a fundamental object asks only for the volume form $\epsilon$ and the coform $\eta$, so the definition alone does not imply this: $V_{\mathrm f} \oplus V_{\mathrm f}$ with the block-diagonal volume form satisfies the definition and has a matrix algebra of endomorphisms. So the definition of a fundamental object does not give it.

**Where it holds.** The axioms of a quantum observable universe give it on the observable quotient $\mathbf{C}_\tau$ of the [quantum universe](#def:quantum-universe), when the counting ring has no zero divisors and $V$ has rank two. Every endomorphism of $V_{\mathrm f}$ commutes with the braiding, because a braiding is natural, and the transcription carries this to $V$. The two-strand chirality of the axioms is the condition $q - q^{-1} \neq 0$ on the transcribed braiding, and with it an endomorphism of $V$ that commutes with the braiding is a scalar. So $\tau$ sends $\operatorname{End}_{\mathbf{C}}(V_{\mathrm f})$ onto $R \cdot \mathrm{id}_V$.

In $\mathbf{C}$ itself the condition holds exactly when $\tau$ is injective on $\operatorname{End}_{\mathbf{C}}(V_{\mathrm f})$. The conditions on the transcribed model do not force that: with $\operatorname{End}_{\mathbf{C}}(V_{\mathrm f}) = R[\varepsilon]/(\varepsilon^2)$ and $\tau(\varepsilon) = 0$ they all hold. It does follow from injectivity of $\tau$ on $\operatorname{End}_{\mathbf{C}}(V_{\mathrm f} \otimes V_{\mathrm f})$, the hypothesis under which the fusion rule is proved. The cup–cap round trip
$$
  h \;\longmapsto\; (\epsilon \otimes \mathrm{id}) \circ (\mathrm{id} \otimes h) \circ (\mathrm{id} \otimes \eta)
$$
takes $\mathrm{id} \otimes f$ back to $f$ by the snake identity, so $f \mapsto \mathrm{id} \otimes f$ is injective, and a monoidal functor that is injective on $\operatorname{End}(V_{\mathrm f} \otimes V_{\mathrm f})$ is injective on $\operatorname{End}(V_{\mathrm f})$. The named choice is therefore merged into that hypothesis.
