**Proof.** The argument has two steps. First, for an algebra that is finite over a field $k$, the linear dual $A^* = \mathrm{Hom}_k(A, k)$ is the rigid dualizing complex. Second, a symmetric Frobenius form is exactly an isomorphism of bimodules $A \cong A^*$. Composing the two gives the self-duality, and the non-symmetric case shows where symmetry is used.

*Step 1: $A^*$ is the rigid dualizing complex.* Give $A^*$ the bimodule structure $(b\,f\,c)(x) = f(c\,x\,b)$. Because $\mathrm{Hom}_k(-, k)$ is exact, $A^*$ is injective as a left and as a right $A$-module, so condition 1 of the [rigid dualizing complex](#def:rigid-dualizing-complex) holds with injective dimension $0$. For rigidity, finiteness gives $A^* \otimes_k A^* \cong \mathrm{Hom}_k(A^e, k)$, and the tensor–hom adjunction, again with $\mathrm{Hom}_k(-, k)$ exact, gives
$$
  R\mathrm{Hom}_{A^e}\bigl(A, \mathrm{Hom}_k(A^e, k)\bigr) \cong \mathrm{Hom}_k\bigl(A \otimes_{A^e} A^e, k\bigr) = \mathrm{Hom}_k(A, k) = A^* ,
$$
which is the rigidifying isomorphism of condition 2. Rigid dualizing complexes are unique up to unique isomorphism \cite{yekutieli-zhang1999-auslander-dualizing}, so $\omega_A^\bullet \simeq A^*$, concentrated in degree $0$.

*Step 2: the Frobenius form identifies $A$ with $A^*$.* Define $\varphi(a) = \lambda(a\,\cdot\,)$. Non-degeneracy of the [Frobenius pairing](#def:frobenius-pairing) says that $\varphi$ is a bijection $A \to A^*$. It is a map of bimodules exactly when $\lambda$ is symmetric: for $b, c, x \in A$,
$$
  \varphi(b\,a\,c)(x) = \lambda(b\,a\,c\,x), \qquad (b\,\varphi(a)\,c)(x) = \lambda(a\,c\,x\,b),
$$
and the two agree for all arguments if and only if $\lambda$ is invariant under moving $b$ from the end to the front, which is the symmetry $\lambda(uv) = \lambda(vu)$. Hence $\varphi \colon A \to A^* \simeq \omega_A^\bullet$ is an isomorphism of bimodules, so a quasi-isomorphism with acyclic cone. If $\lambda$ is not symmetric, $\lambda(ab) = \lambda(b\,\nu(a))$ with $\nu$ the Nakayama automorphism, and the same computation shows that $\varphi$ is a bimodule isomorphism from the twisted bimodule ${}_1A_\nu$ instead \cite{lorenz2011}.

*Consequences.* Substituting $\omega_A^\bullet \simeq A$ into the duality of condition 3 of the definition gives the Serre-type duality $\mathrm{Ext}^i_A(M, A) \cong H^{d-i}(M)^\vee$. On uniqueness: what rigidity makes unique is $\omega_A^\bullet$ together with its rigidifying isomorphism, up to a unique isomorphism respecting it \cite{yekutieli-zhang1999-auslander-dualizing}. The map $\varphi$ itself depends on $\lambda$. Any other symmetric Frobenius form is $\lambda(z\,\cdot\,)$ for a unit $z$, which must be central for the new form to stay symmetric, and it gives the bimodule isomorphism $\varphi(z\,\cdot\,)$; so $\varphi$ is unique up to the central units of $A$, as stated.

The hypothesis that $k$ is a field is used in Step 1, where exactness of $\mathrm{Hom}_k(-, k)$ gives both injectivity and the rigidity computation; Step 2 works over any commutative ring. The Lean record `QOU.AlgebraicSubstrate.SelfDualPairingData` has no counit or snake laws, and the Lean file refutes the unconstrained isomorphism claim (`not_selfDualityMorphism_isIso_unconstrained`); the theorem for a genuine symmetric Frobenius algebra is not formalised. $\square$
