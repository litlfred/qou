Normal forms in the Hecke algebra exist, and are unique once the relations are completed to a Gröbner--Shirshov basis; the nuclear braid word $\mathcal{N}(Z, N)$ below is one instance.

*Let $q$ be a real number with $q > 0$ and $q \neq 1$, and let $A \geq 2$. Order the generators $\sigma_1 < \sigma_2 < \cdots < \sigma_{A-1}$ and the words in $B_A$ length-lexicographically. With respect to this admissible system $(B, <)$, the ideal $I$ of the Iwahori--Hecke algebra $H_A(q) = \mathbb{R}[B_A] / I$ has the Gröbner--Shirshov basis \cite[§4, Prop.~4.3]{kangleeleeoh2002}*

$$
  G = \bigl\{\, \sigma_i^2 - (q - q^{-1})\sigma_i - 1, \;\;
  \sigma_i\sigma_j - \sigma_j\sigma_i \ (i \geq j + 2), \;\;
  \sigma_i\sigma_{i-1}\cdots\sigma_j\sigma_i - \sigma_{i-1}\sigma_i\sigma_{i-1}\cdots\sigma_j \ (1 \leq j \leq i - 1) \,\bigr\}
$$

*(the Hecke relation, far commutativity, and the Bokut--Shiao family \cite{bokut2001}, which contains the Yang--Baxter relation as its case $j = i - 1$). Every element of $G$ has leading coefficient a unit, every element of $\mathbb{R}[B_A]$ reduces modulo $G$ to a normal form in finitely many steps, and any two normal forms that reduction reaches from the same element agree coefficient by coefficient. In particular the normal form*

$$
  \mathcal{N}(Z, N)
   := 
  r\bigl(\mathcal{N}_{\mathrm{raw}}(Z, N), G\bigr)
   \in  H_A(q)
$$

*of the nuclear braid word exists and does not depend on the reduction path.*

The three defining families alone (Hecke, Yang--Baxter, far commutativity) are **not** a Gröbner--Shirshov basis once $A \geq 4$: they are completed by the Bokut--Shiao family ([Hecke normal form](#meqou-foundations:def:hecke-normal-form)). By convention, $\mathcal{N}(Z, N)$ denotes the reduced normal form unless explicitly stated. The statement over $\mathbb{Z}[q, q^{-1}]$ with $q$ a categorical invariant is discussed in [Scope of the nuclear normal form](#rem:nuclear-groebner-reduction-scope).

**The nuclear braid word.**
The unreduced generator-grouped braid word is

$$
  \mathcal{N}_{\mathrm{raw}}(Z, N)
  = 
  \prod_{i=1}^{A-1} \prod_{j=i+1}^{A}
  \sigma_{i}^{\epsilon(i, j)}
$$

where each pair $(i, j)$ with $1 \leq i < j \leq A$ contributes a factor at generator $\sigma_i$ whose crossing sign $\epsilon(i, j)$ depends on the nucleon pair: $+1$ (proton-proton), $-1$ (neutron-neutron), and $0$ (mixed, represented in $H_A(q)$ by $\tfrac{1}{2}(\sigma_i + \sigma_i^{-1})$). Gröbner--Shirshov reduction maps $\mathcal{N}_{\mathrm{raw}}(Z, N)$ to its normal form $\mathcal{N}(Z, N) = r(\mathcal{N}_{\mathrm{raw}}(Z, N), G)$.
