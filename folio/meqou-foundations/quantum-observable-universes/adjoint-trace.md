For an object $X$ of $\mathbf{C}$, the quantum trace of an endomorphism $f \colon X \to X$ is

$$
  \mathrm{tr}_{X}(f)
  =
  \widetilde{\mathrm{ev}}_{X} \circ (f \otimes \mathrm{id}_{X^{\vee}}) \circ \mathrm{coev}_{X}
  \in
  \mathrm{End}(\emptystrand) \cong R,
$$

where $\mathrm{coev}_X \colon \emptystrand \to X \otimes X^{\vee}$ is the coevaluation and $\widetilde{\mathrm{ev}}_X \colon X \otimes X^{\vee} \to \emptystrand$ is the pivotal evaluation. It is cyclic, $\mathrm{tr}_X(f \circ g) = \mathrm{tr}_X(g \circ f)$, and $\mathrm{tr}_X(\mathrm{id}_X)$ is the quantum dimension of $X$; on the spin-$j$ simple object of the [spin labels](#prop:spin-labels) it is $\mathrm{tr}_{V_j}(\mathrm{id}) = [2j+1]_q$. The **adjoint trace** is the quantum trace on the adjoint object, the spin-$1$ simple object $V_1$:

$$
  \mathrm{tr}_{\mathrm{Ad}} = \mathrm{tr}_{V_1}, \qquad \mathrm{tr}_{\mathrm{Ad}}(\mathrm{id}_{V_1}) = [3]_q.
$$

**On the Hecke algebra.** By [quantum Schur–Weyl duality](#prop:quantum-schur-weyl-duality) \cite{jimbo1986}, $V^{\otimes n} \cong \bigoplus_j V_j \otimes W_j$, and $b \in H_n(q)$ acts on the multiplicity spaces $W_j$; write $\chi_j(b)$ for its character on $W_j$. The quantum trace of $b$ on the $V_j$-isotypic part is $[2j+1]_q\,\chi_j(b)$. The two-row Markov weight of the two-row shape $(a, b)$ is $[a-b+1]_q / [2]_q^{a+b}$ ([the two-row weights](#meqou-standard-model:prop:wedderburn-bratteli-recursion)), and the shape $(a, b)$ is spin $j = (a-b)/2$, so the Jones–Markov trace is the normalised sum of these channel traces:

$$
  [2]_q^{\,n}\,\mathrm{tr}_M(b) = \sum_j [2j+1]_q\,\chi_j(b) = \mathrm{tr}_{\mathrm{Ad}}(b) + \sum_{j \neq 1} [2j+1]_q\,\chi_j(b),
  \qquad
  \mathrm{tr}_{\mathrm{Ad}}(b) = [3]_q\,\chi_1(b).
$$

So $\mathrm{tr}_{\mathrm{Ad}}$ is the spin-$1$ channel of $\mathrm{tr}_M$. It is linear on $H_n(q)$, and it is zero when $n$ is odd, because $V^{\otimes n}$ then has no spin-$1$ summand. In particular it vanishes on every three-strand element. At $n = 2$ the generator $\sigma$ acts by $q$ on the spin-$1$ channel and by $-q^{-1}$ on the spin-$0$ channel, and $([3]_q\,q - q^{-1})/[2]_q^2 = q^3/(q^2+1)$ is the two-row Markov value of $\mathrm{tr}_M(\sigma)$.
