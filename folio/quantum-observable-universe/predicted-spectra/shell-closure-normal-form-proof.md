The idea is that the statement needs nothing about nuclei. Any element of $H_A(q)$, however it was produced, reduces to a unique normal form once we have a complete Gröbner--Shirshov basis, and the normal-form words index a basis of the algebra. The sequential build only supplies the element to be reduced. What has to be shown is that the words left irreducible by the relations listed below (the Gröbner--Shirshov basis of \cite{kangleeleeoh2002}, §4, Prop. 4.3) form a basis of $H_A(q)$ with $A!$ elements; we prove this below, over any commutative ground ring.

## Construction

We build the nucleus one nucleon at a time by alternating proton--neutron Hopf linking:

1. Start with $\mathcal{N}(1, 0) = \mathbf{1}$, the identity of $H_1(q)$.
2. **Link** the next nucleon: multiply by one crossing factor $c_j \sigma_j + d_j$ for each nucleon $j$ already present. The coefficients $c_j, d_j$ depend on whether the pair is proton--proton, proton--neutron or neutron--neutron.
3. **Reduce** with the Gröbner--Shirshov basis $G$ of $H_A(q)$ ([Hecke normal form](#def:hecke-normal-form), [nuclear reduction](#prop:nuclear-groebner-reduction)). The basis contains the Hecke relation $\sigma_i^2 - (q - q^{-1})\sigma_i - 1$, far commutativity, and the Bokut--Shiao family $\sigma_i\sigma_{i-1}\cdots\sigma_j\sigma_i - \sigma_{i-1}\sigma_i\sigma_{i-1}\cdots\sigma_j$ for $1 \leq j \leq i-1$. The case $j = i-1$ of that family is the Yang--Baxter relation. The three defining families alone are not complete once $A \geq 4$, which is why the longer Bokut--Shiao relations are needed.
4. Record the Hecke reduction energy $\Delta E_k$ ([Gröbner--Shirshov energy](#thm:groebner-shirshov-energy)) and the word-length histogram $h_k(\ell)$, the number of words of length $\ell$ in the support of $\mathcal{N}$.

We repeat until $A = p + n$ nucleons are linked.

## The raw normal form

We argue by induction on $A$.

**Base case.** The identity $\mathbf{1}$ is the empty word. It contains no leading monomial of any element of $G$, so it is already in normal form.

**Inductive step.** Suppose $\mathcal{N}(A)$ is in normal form. Linking one more nucleon gives

$$
  \xi_{A+1} = \mathcal{N}(A) \cdot \prod_{j=0}^{A-1}(c_j \sigma_j + d_j).
$$

Each factor is linear in its generator, but the product can create squares $\sigma_j^2$ and long patterns such as $\sigma_i \sigma_{i-1} \sigma_i$, so $\xi_{A+1}$ is usually not reduced. We set $\mathcal{N}(A+1)$ to be the remainder of $\xi_{A+1}$ under the [division algorithm](#unital-groebner-bases:def:division-algorithm) with respect to $G$. Three facts from the [main theorem](#unital-groebner-bases:thm:ugb-main-theorem) of Gröbner--Shirshov theory make this well defined:

- **Termination.** Each reduction step replaces a leading word by a combination of words that are strictly smaller in the length-lexicographic order on positive words. That order is a well-order, so no infinite chain of reductions exists.
- **Uniqueness.** Each reduction step replaces a word by a combination that is equal to it in $H_A(q)$, so the remainder is a combination of normal words equal to $\xi_{A+1}$. The normal words are linearly independent (shown next), so there is only one such combination: the remainder does not depend on the order in which reductions are applied. (This is the same as saying that $G$ is complete, the form in which \cite{kangleeleeoh2002}, Prop. 4.3 states it for the quadratic relation, far commutation and the family $T_{i+1,j}T_{i+1} - T_i T_{i+1,j}$, which is this one under $T = Q\sigma$, $q = Q^2$.)
- **Normal form.** The algorithm stops only when no word in the support contains a leading word of $G$. That is the definition of normal form.

So $\mathcal{N}(A+1)$ is in normal form, and the induction closes. The inductive hypothesis is not actually needed: the remainder is in normal form whatever element we start from. The induction only records that every stage of the build is reduced.

**The normal words are a basis, and there are $A!$ of them.** Write the letters as the indices of the generators. The leading words of $G$ are a repeated letter $aa$, a drop by at least two $ab$ with $b + 1 < a$, and a run descending by one followed by its own first letter, $(i{+}1)\,i \cdots j\,(i{+}1)$. In each of them the first letter is the largest. A normal word is one with no leading word as a factor.

We claim the normal words are exactly the standard monomials $T_{1,j_1} T_{2,j_2} \cdots T_{A-1,j_{A-1}}$ of \cite{kangleeleeoh2002}, §4, where $T_{k,j}$ is the run descending by one from $k$, of any length up to $k$ (possibly empty). We argue by induction on the top letter. Take a normal word and look at the first place where the top letter $m$ occurs. After it the word can only keep descending by one: if the run so far ends at $\ell$ and the next letter is $c$, then $c = \ell$ is a square, $c < \ell - 1$ is a far-commutation leading word, and $\ell < c \leq m$ means that $c$ already occurred in the run, so that $c, c-1, \ldots, \ell, c$ is a leading word of the third family. So the word is a word without the letter $m$, which is normal and so a standard monomial of lower rank, followed by one run headed by $m$. Conversely, gluing a standard monomial of lower rank to a run headed by $m$ creates no leading word: inside each part there is none (a run descending by one contains none at all), and a factor meeting both parts would begin with a letter smaller than $m$ and contain $m$, while every leading word begins with its largest letter.

The standard monomials are in bijection with the permutations of $S_A$: the run lengths $(j_1, \ldots, j_{A-1})$ with $j_k \leq k$ number $A!$, and the product of the corresponding transpositions recovers the indices, so distinct monomials multiply out to distinct permutations. The product of the generators along the standard monomial of $w$ is the standard basis element $T_w$, and the $T_w$ are linearly independent over any commutative ring: in the regular representation $T_w$ sends the basis vector $e_1$ to $e_w$. They also span: multiplying a coset product by one more generator gives, by the quadratic and braid relations, a combination of coset products, so by induction on length every product of generators is one. Hence the normal words form a basis of $H_A(q)$ of $A!$ elements. Any element in normal form is a combination of distinct basis words, so $\mathcal{N}(p, n)$ has at most $A!$ terms. This gives a finite representation for every nucleus.

## Relation to the optimal normal form

The raw normal form can have up to $A!$ terms. The refinement that quotients by the adjacency and chain-collapse ideals and leaves exactly $A$ terms in the valley of stability is treated separately in the [optimal normal form](#thm:optimal-normal-form-valley). $\square$
