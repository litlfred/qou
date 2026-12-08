**Proof.** Once bases are chosen, an intertwiner $\phi \colon V_j \to V_{1/2}^{\otimes n}$ is a matrix with $2j+1$ columns, its adjoint is the conjugate transpose, and the pairing is the trace of $\phi^{\dagger}\psi$. Both parts are then statements about this trace, and nothing about $\mathrm{SU}(2)$ beyond the fact that intertwiners are among the linear maps is needed.

*From the string diagram to the matrix trace.* The composite $\widetilde{\mathrm{ev}}_{V_j} \circ (f \otimes \mathrm{id}) \circ \mathrm{coev}_{V_j}$ is the categorical trace of $f$, which on a finite-dimensional vector space is the ordinary trace. Choosing orthonormal bases for the invariant Hermitian products on $V_j$ and on $V_{1/2}^{\otimes n}$ (the latter the tensor product of the standard product on $V_{1/2} \cong \mathbb{C}^2$), the adjoint $\phi^{\dagger}$ becomes the conjugate transpose $\phi^{\mathsf H}$, and $\langle \phi, \psi \rangle_{\mathrm{PL}} = \mathrm{tr}(\phi^{\mathsf H}\psi)$. From here on only the entries of the matrices and the star operation of the ring are used, which is why the argument runs over any commutative star-ordered ring without zero divisors.

*Conjugate symmetry.* The conjugate of a trace is the trace of the conjugate transpose, and $(\phi^{\mathsf H}\psi)^{\mathsf H} = \psi^{\mathsf H}\phi$. So $\overline{\mathrm{tr}(\phi^{\mathsf H}\psi)} = \mathrm{tr}(\psi^{\mathsf H}\phi)$, which is $\overline{\langle \phi, \psi \rangle_{\mathrm{PL}}} = \langle \psi, \phi \rangle_{\mathrm{PL}}$.

*Positivity (part 1).* Expanding the trace entry by entry,
$$
  \langle \phi, \phi \rangle_{\mathrm{PL}} = \sum_{i} \sum_{k} \overline{\phi_{ki}}\, \phi_{ki} ,
$$
and in a star-ordered ring every $\overline{x}\,x$ is non-negative, so the sum is non-negative. It vanishes only if every term does: in a star-ordered ring a sum of terms $\overline{x}\,x$ is zero only when each one is, and without zero divisors $\overline{x}\,x = 0$ forces $x = 0$. So $\langle \phi, \phi \rangle_{\mathrm{PL}} = 0$ exactly when every entry of $\phi$ is zero. Over $\mathbb{C}$ this is the familiar $\sum_{k,i} |\phi_{ki}|^2$. Since this holds for every matrix, it holds in particular on the subspace of intertwiners.

*Orthogonal families (part 2).* The hypothesis gives $T_{\lambda}^{\dagger} T_{\mu}$ outright: it is the identity of $V_j$ when $\lambda = \mu$ and zero otherwise. Taking the trace, $\langle T_{\lambda}, T_{\mu} \rangle_{\mathrm{PL}}$ is $\mathrm{tr}(\mathrm{id}_{V_j}) = \dim V_j = 2j+1$ in the first case and $0$ in the second.

In Lean, `pl_conj`, `pl_nonneg` with `pl_eq_zero_iff`, and `pl_gt` are these three steps for matrices $N \times m$ with $m$ of size $2j+1$, and `pawLei_pos_def` bundles them. $\square$
