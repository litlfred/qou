The idea is that the statement needs nothing about nuclei. Any element of $H_A(q)$, however it was produced, reduces to a unique normal form once a complete Gröbner--Shirshov basis is available, and the normal-form words index a basis of the algebra. The sequential build only supplies the element to be reduced. The one external input is that the relations listed below form a complete Gröbner--Shirshov basis of $H_A(q)$ whose normal words number $A!$; this is \cite{kangleeleeoh2002}, §4, Prop. 4.3.

## Construction

The nucleus is built one nucleon at a time by alternating proton--neutron Hopf linking:

1. Start with $\mathcal{N}(1, 0) = \mathbf{1}$, the identity of $H_1(q)$.
2. **Link** the next nucleon: multiply by one crossing factor $c_j \sigma_j + d_j$ for each nucleon $j$ already present. The coefficients $c_j, d_j$ depend on whether the pair is proton--proton, proton--neutron or neutron--neutron.
3. **Reduce** with the Gröbner--Shirshov basis $G$ of $H_A(q)$ ([Hecke normal form](#def:hecke-normal-form), [nuclear reduction](#prop:nuclear-groebner-reduction)). The basis contains the Hecke relation $\sigma_i^2 - (q - q^{-1})\sigma_i - 1$, far commutativity, and the Bokut--Shiao family $\sigma_i\sigma_{i-1}\cdots\sigma_j\sigma_i - \sigma_{i-1}\sigma_i\sigma_{i-1}\cdots\sigma_j$ for $1 \leq j \leq i-1$. The case $j = i-1$ of that family is the Yang--Baxter relation. The three defining families alone are not complete once $A \geq 4$, which is why the longer Bokut--Shiao relations are needed.
4. Record the Hecke reduction energy $\Delta E_k$ ([Gröbner--Shirshov energy](#thm:groebner-shirshov-energy)) and the word-length histogram $h_k(\ell)$, the number of words of length $\ell$ in the support of $\mathcal{N}$.

The step is repeated until $A = p + n$ nucleons are linked.

## The raw normal form

The argument is by induction on $A$.

**Base case.** The identity $\mathbf{1}$ is the empty word. It contains no leading monomial of any element of $G$, so it is already in normal form.

**Inductive step.** Suppose $\mathcal{N}(A)$ is in normal form. Linking one more nucleon gives

$$
  \xi_{A+1} = \mathcal{N}(A) \cdot \prod_{j=0}^{A-1}(c_j \sigma_j + d_j).
$$

Each factor is linear in its generator, but the product can create squares $\sigma_j^2$ and long patterns such as $\sigma_i \sigma_{i-1} \sigma_i$, so $\xi_{A+1}$ is usually not reduced. Set $\mathcal{N}(A+1)$ to be the remainder of $\xi_{A+1}$ under the [division algorithm](#unital-groebner-bases:def:division-algorithm) with respect to $G$. Three facts from the [main theorem](#unital-groebner-bases:thm:ugb-main-theorem) of Gröbner--Shirshov theory make this well defined:

- **Termination.** Each reduction step replaces a leading word by a combination of words that are strictly smaller in the length-lexicographic order on positive words. That order is a well-order, so no infinite chain of reductions exists.
- **Uniqueness.** Because $G$ is complete (every composition of two of its relations reduces to zero; \cite{kangleeleeoh2002}, Prop. 4.3, for the quadratic relation, far commutation and the family $T_{i+1,j}T_{i+1} - T_i T_{i+1,j}$, which is this one under $T = Q\sigma$, $q = Q^2$), the remainder does not depend on the order in which reductions are applied.
- **Normal form.** The algorithm stops only when no word in the support contains a leading word of $G$. That is the definition of normal form.

So $\mathcal{N}(A+1)$ is in normal form, and the induction closes. The inductive hypothesis is not actually needed: the remainder is in normal form whatever the starting element. The induction only records that every stage of the build is reduced.

**The bound $A!$.** The composition--diamond lemma says more than uniqueness: the words that avoid every leading word of $G$ form a linear basis of $H_A(q)$. For the Hecke algebra the normal words are the standard monomials $T_{1,j_1}\cdots T_{A-1,j_{A-1}}$ of \cite{kangleeleeoh2002}, §4, in bijection with the permutations of $S_A$, so there are $A!$ of them. Any element in normal form is a combination of distinct basis words, so $\mathcal{N}(p, n)$ has at most $A!$ terms. This gives a finite representation for every nucleus.

## Relation to the optimal normal form

The raw normal form can have up to $A!$ terms. The refinement that quotients by the adjacency and chain-collapse ideals and leaves exactly $A$ terms in the valley of stability is treated separately in the [optimal normal form](#thm:optimal-normal-form-valley). $\square$
