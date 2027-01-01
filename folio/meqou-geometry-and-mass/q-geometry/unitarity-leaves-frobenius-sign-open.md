*Let $\mathbf{C}$ be a preadditive :refterm[braided monoidal category]{#meqou-foundations:braided-monoidal-category} admitting the biproduct $B = \emptystrand \oplus \emptystrand$.*

1. *If $\lambda$ is the Frobenius form of a [Frobenius--Hopf aether](#meqou-foundations:def:frobenius-hopf-aether) in $\mathbf{C}$, then $-\lambda$ is also a valid Frobenius form on the same object with the same multiplication, unit, comultiplication, counit, and antipode.*
2. *Let $a_0, a_1 \colon \emptystrand \to B$ be the biproduct inclusions and $p_0, p_1 \colon B \to \emptystrand$ the projections. Equipped with orthogonal-idempotent multiplication ($a_i \cdot a_j = \delta_{ij}\,a_i$), identity antipode, and Frobenius form $\lambda = p_0 - p_1$, the object $B$ is a Frobenius--Hopf aether whose pairing satisfies*
   $$
     \langle a_0, a_0 \rangle_F = 1, \qquad \langle a_1, a_1 \rangle_F = -1.
   $$
   *Consequently, for any positivity predicate on $\mathrm{End}(\emptystrand)$ excluding $-1$, neither $\lambda$ nor $-\lambda$ yields a positive pairing on $B$.*

In particular, the unitary tensor category $\mathbf{C} = \mathrm{Rep}(U_q(\mathfrak{sl}_2))$ ($q > 0$) \cite{woronowicz1988,neshveyev-tuset2014-cqg,wenzl1988} contains $B = \emptystrand \oplus \emptystrand$, so unitarity of the ambient category does not force positivity of the Frobenius pairing without a structural hypothesis such as haploidy ([haploid Q-systems](#prop:haploid-aether-q-system-uqrep)).
