The raw reduced expansion of the [sequential build](#meqou-standard-model:prop:shell-closure-normal-form) contains up to $A!$ terms. Applying the adjacency and chain-collapse absorption rules $I_8$ and $I_9$ ([quotient ideals](#meqou-standard-model:def:gs-quotient-ideals-I8-I9)), which act on sets of words and are not ideals of the algebra $H_A(q)$, reduces a support of the right shape to exactly $A$ terms.

**Theorem (Optimal Reduced Support).**
*Let $A \geq 2$ and let $S$ be a finite set of words in the generators $\sigma_0, \ldots, \sigma_{A-2}$ of $H_A(q)$ such that*

1. *$S$ is prefix-closed: if $w\,\sigma_j \in S$ then $w \in S$;*
2. *$S$ contains the empty word $\mathbf{1}$ and every generator $\sigma_0, \ldots, \sigma_{A-2}$.*

*Then the words of $S$ that are absorbed by neither $I_8$ nor $I_9$ relative to $S$ are exactly*

$$
  \mathbf{1},\ \sigma_0,\ \sigma_1,\ \ldots,\ \sigma_{A-2},
$$

*so a reduced expansion supported on $S$ has, after the quotient, exactly $A$ terms:*

$$
  \mathcal{N}_{\mathrm{opt}}
  = 
  c_0 \cdot \mathbf{1}
  + c_1 \cdot \sigma_0
  + c_2 \cdot \sigma_1
  + \cdots
  + c_{A-1} \cdot \sigma_{A-2}.
$$

That the Gröbner--Shirshov reduced expansion of a :refterm[nucleus]{#meqou-standard-model:stable-nucleus} in the valley of stability has such a support, and that its coefficients are the Markov-traced volumes, is stated separately as [a conjecture](#conj:optimal-normal-form-valley-coefficients).
