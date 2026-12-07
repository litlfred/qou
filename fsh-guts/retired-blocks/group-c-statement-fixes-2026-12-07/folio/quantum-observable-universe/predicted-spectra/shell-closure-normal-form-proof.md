The idea is that part (i) needs nothing about nuclei. Any element of $H_A(q)$, however it was produced, reduces to a unique normal form once we have a complete Gröbner--Shirshov basis, and the normal-form words index a basis of the algebra. The sequential build only supplies the element to be reduced. Parts (ii)--(iv) are different in kind: they describe the shape of the particular elements the build produces, and we establish them only for the nuclei that were computed.

## Construction

We build the nucleus one nucleon at a time by alternating proton--neutron Hopf linking:

1. Start with $\mathcal{N}(1, 0) = \mathbf{1}$, the identity of $H_1(q)$.
2. **Link** the next nucleon: multiply by one crossing factor $c_j \sigma_j + d_j$ for each nucleon $j$ already present. The coefficients $c_j, d_j$ depend on whether the pair is proton--proton, proton--neutron or neutron--neutron.
3. **Reduce** with the Gröbner--Shirshov basis $G$ of $H_A(q)$ ([Hecke normal form](#def:hecke-normal-form), [nuclear reduction](#prop:nuclear-groebner-reduction)). The basis contains the Hecke relation $\sigma_i^2 - (q - q^{-1})\sigma_i - 1$, far commutativity, and the Bokut--Shiao family $\sigma_i\sigma_{i-1}\cdots\sigma_j\sigma_i - \sigma_{i-1}\sigma_i\sigma_{i-1}\cdots\sigma_j$ for $1 \leq j \leq i-1$. The case $j = i-1$ of that family is the Yang--Baxter relation. The three defining families alone are not complete once $A \geq 4$, which is why the longer Bokut--Shiao relations are needed.
4. Record the Hecke reduction energy $\Delta E_k$ ([Gröbner--Shirshov energy](#thm:groebner-shirshov-energy)) and the word-length histogram $h_k(\ell)$, the number of words of length $\ell$ in the support of $\mathcal{N}$.

We repeat until $A = p + n$ nucleons are linked.

## Part (i): the raw normal form

We argue by induction on $A$.

**Base case.** The identity $\mathbf{1}$ is the empty word. It contains no leading monomial of any element of $G$, so it is already in normal form.

**Inductive step.** Suppose $\mathcal{N}(A)$ is in normal form. Linking one more nucleon gives

$$
  \xi_{A+1} = \mathcal{N}(A) \cdot \prod_{j=0}^{A-1}(c_j \sigma_j + d_j).
$$

Each factor is linear in its generator, but the product can create squares $\sigma_j^2$ and long patterns such as $\sigma_i \sigma_{i-1} \sigma_i$, so $\xi_{A+1}$ is usually not reduced. We set $\mathcal{N}(A+1)$ to be the remainder of $\xi_{A+1}$ under the [division algorithm](#unital-groebner-bases:def:division-algorithm) with respect to $G$. Three facts from the [main theorem](#unital-groebner-bases:thm:ugb-main-theorem) of Gröbner--Shirshov theory make this well defined:

- **Termination.** Each reduction step replaces a leading word by a combination of words that are strictly smaller in the length-lexicographic order on positive words. That order is a well-order, so no infinite chain of reductions exists.
- **Uniqueness.** Because $G$ is complete (every composition of two of its relations reduces to zero), the remainder does not depend on the order in which reductions are applied.
- **Normal form.** The algorithm stops only when no word in the support contains a leading word of $G$. That is the definition of normal form.

So $\mathcal{N}(A+1)$ is in normal form, and the induction closes. The inductive hypothesis is not actually needed: the remainder is in normal form whatever element we start from. The induction only records that every stage of the build is reduced.

**The bound $A!$.** The composition--diamond lemma says more than uniqueness: the words that avoid every leading word of $G$ form a linear basis of $H_A(q)$. For the Hecke algebra this basis is in bijection with the standard basis $\{T_w : w \in S_A\}$, one element for each permutation, so it has $|S_A| = A!$ elements. Any element in normal form is a combination of distinct basis words, so $\mathcal{N}(p, n)$ has at most $A!$ terms. This gives a finite representation for every nucleus.

## Part (ii): the palindromic histogram

For the two doubly-even nuclei that were computed, $(p, n) = (2, 2)$ and $(3, 3)$, the histograms of [Table 1](#tbl:shell-closure-normal-form-table1-data) read the same forwards and backwards, so $h(\ell) = h(L - \ell)$ holds there by inspection.

These histograms share the mirror symmetry of the Poincaré polynomial of the symmetric group, which counts permutations by length and is symmetric because multiplying by the longest permutation sends length $\ell$ to $L - \ell$. They are not equal to it. The Poincaré polynomial of $S_4$ has coefficients $1, 3, 5, 6, 5, 3, 1$ with sum $24$, while the $A = 4$ histogram $1, 3, 4, 3, 1$ sums to $12$: the support is a proper subset of $S_4$.

We do not have an argument that the palindrome holds for every $p = n$, or that it fails for every $p \neq n$. A proof would need an involution on the support of $\mathcal{N}(p, p)$ that reverses length, presumably coming from the exchange of protons and neutrons, and we have not constructed one. Part (ii) is therefore established for $A = 4$ and $A = 6$ only.

## Parts (iii) and (iv): dominant term and energy gap

The ratios in (iii) and the energies in (iv) are values of the build at one fixed value of $q$ and fixed crossing coefficients, read off [Table 2](#tbl:shell-closure-normal-form-table2-data) and [Table 3](#tbl:shell-closure-normal-form-table3-data). They are numerical observations about those runs. Nothing in the argument for (i) predicts them, and we give no proof of them for symbolic $q$.

## Relation to the optimal normal form

The raw normal form of part (i) can have up to $A!$ terms. The refinement that quotients by the adjacency and chain-collapse ideals and leaves exactly $A$ terms in the valley of stability is a separate result, the [optimal normal form](#thm:optimal-normal-form-valley), and is proved there. $\square$
