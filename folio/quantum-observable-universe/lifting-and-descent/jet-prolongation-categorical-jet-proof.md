**Proof.** The idea is that the multiplication $m\colon S \otimes S \to S$ already contains everything: its kernel $I$ is what the jet object keeps to first order, and $m$ itself is the map that forgets it. Everything below is a consequence of $m$ being a ring map with a section.

*The two maps.* Since $S$ is commutative, $m$ is an $R$-algebra map, so $I = \ker m$ is an ideal and $I^2 \subseteq I$. A map that kills $I$ kills $I^2$, so $m$ factors through the quotient $(S \otimes S)/I^2$; the induced map is $r$, and it is an $R$-algebra map because $m$ is. The section $\ell$ is the algebra map $a \mapsto a \otimes 1$ followed by the quotient map, so it is an $R$-algebra map as well. Composing, $r(\ell(a)) = m(a \otimes 1) = a$, which is $r \circ \ell = \mathrm{id}_S$.

*The kernel of $r$.* Write an element of $J^1(S)$ as $j = [y]$ with $y \in S \otimes S$. Then $r(j) = m(y)$, so $j \in \ker r$ exactly when $y \in I$, that is, when $j$ lies in the image of $I$ in the quotient. That image is $I/I^2$, which is by definition the module of Kähler differentials $\Omega^1_{S/R}$ \cite{hartshorne-1977}.

*The splitting.* A retraction always splits off its section. Every $j$ decomposes as $j = \ell(r(j)) + \bigl(j - \ell(r(j))\bigr)$, and the second term lies in $\ker r$ because $r(\ell(r(j))) = r(j)$. The two pieces meet only in $0$: if $\ell(a) \in \ker r$ then $a = r(\ell(a)) = 0$. Hence $J^1(S) = \ell(S) \oplus \Omega^1_{S/R}$, and $S$ is a direct summand of $J^1(S)$.

The Lean declaration `JetModuleSplitting.jetRetract_comp_jetSection` proves $r \circ \ell = \mathrm{id}$ for every commutative $R$-algebra $S$, and `ker_jetRetract` with `kaehlerEquivKerJetRetract` identifies $\ker r$ with $I/I^2 = \Omega^1_{S/R}$, with no hypothesis beyond commutativity.

*Why the quotient by $I^2$ is the right object.* The more obvious candidate $A \otimes \Omega^1(A)$, with $\Omega^1(A) = \ker m$, has no section natural in $A$: at $A = R$ the multiplication $R \otimes R \to R$ is an isomorphism, so $\Omega^1(R) = 0$ and no injective map $R \to R \otimes \Omega^1(R)$ exists. For a larger $A$ such as $\mathcal{O}(\mathrm{SU}(2))$ the object $A \otimes \Omega^1(A)$ can contain $A$ as a summand, but only through a choice. The quotient $(S \otimes S)/I^2$ contains $S$ through the canonical map $\ell$, which is what the descent arguments of this chapter use.

No Frobenius or Hopf structure on $S$ enters. Such a structure does not pass to $\Omega^1$ by restriction ([non-restriction of the jet comultiplication](#rem:jet-comul-does-not-restrict)). $\square$
