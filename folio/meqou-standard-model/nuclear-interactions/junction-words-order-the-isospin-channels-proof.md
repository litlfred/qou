*(a)* The vertices act as the three-cycles $(2\,3)(3\,4)$ and $(3\,4)(4\,5)$. They generate the alternating group on $\{2,3,4,5\}$. In a finite group every element is a product of generators without inverses.

*One nucleon.* The states of the strands $1,2,3$ with total isospin $\tfrac12$ form $\mathbb C^2 \otimes M$, where isospin acts on $\mathbb C^2$ and $\dim M = 2$. Write $\vec\sigma_i$ for the three Pauli operators of strand $i$ and $\vec\sigma$ for those on $\mathbb C^2$. By rotation symmetry the part of $\vec\sigma_i$ on these states is $\vec\sigma \otimes m_i$ with an operator $m_i$ on $M$. The total isospin gives $m_1 + m_2 + m_3 = 1$. The exchange of two strands $i, j$ acts on $M$ as $\rho_{ij}$, with the eigenvalues $1$ (the two strands have isospin $1$) and $-1$ (they have isospin $0$), so $\operatorname{tr}\rho_{ij} = 0$. Let $k$ be the third strand. If $i,j$ have isospin $0$, then $k$ carries the whole isospin and $m_k = 1$. In the other state $m_k = -\tfrac13$, because $\operatorname{tr}m_1 = \operatorname{tr}m_2 = \operatorname{tr}m_3 = \tfrac13\operatorname{tr}1 = \tfrac23$ by symmetry. So
$$
  \operatorname{tr}m_i = \tfrac23, \qquad \operatorname{tr}(\rho_{ij}m_k) = -1 - \tfrac13 = -\tfrac43, \qquad \operatorname{tr}(\rho_{ij}m_i) = \operatorname{tr}(\rho_{ij}m_j) = \tfrac23 .
$$
The last equation follows from $\operatorname{tr}\bigl(\rho_{ij}(m_1+m_2+m_3)\bigr) = 0$ and the symmetry under $\rho_{ij}$. The same holds for the strands $4,5,6$.

*Two nucleons.* Let $\vec\sigma, \vec\sigma'$ be the Pauli operators of the two nucleons. On the states of total isospin $T$, $\vec\sigma\cdot\vec\sigma' = \kappa_T$ with $\kappa_0 = -3$ and $\kappa_1 = 1$. The image of $P_T$ has the dimension $4(2T+1)$. The exchange of a strand $a$ of the first and a strand $b$ of the second nucleon is $\tfrac12(1 + \vec\sigma_a\cdot\vec\sigma_b)$.

*A cycle of three strands.* It contains two strands $a, a'$ of one nucleon and one strand $b$ of the other, so it is the product of the exchange of $a, a'$ and the exchange of $a'$ and $b$, in one order or the other. Hence
$$
  r_T = \tfrac14\cdot\tfrac12\bigl(2\operatorname{tr}\rho_{aa'} + \kappa_T\operatorname{tr}(\rho_{aa'}m_{a'})\operatorname{tr}m_b\bigr) = \tfrac{\kappa_T}{18} .
$$

*Two exchanges between the nucleons.* Let $\pi = (a\,b)(a'\,b')$. Then $\pi = \tfrac14(1 + \vec\sigma_a\cdot\vec\sigma_b)(1 + \vec\sigma_{a'}\cdot\vec\sigma_{b'})$. The terms with one scalar product contribute $2\kappa_T(\tfrac23)^2$ to the trace over $M \otimes M'$, and the term $1$ contributes $4$. For the product of the two scalar products, split $\sigma_a^r\sigma_{a'}^s$ into the part $\tfrac13\delta_{rs}\,\vec\sigma_a\cdot\vec\sigma_{a'}$, the antisymmetric part in $r, s$, and the symmetric part of trace zero. The last part is a tensor of rank two and vanishes on isospin $\tfrac12$. The antisymmetric part is $\sigma^t$ times an operator on $M$ that changes its sign under conjugation by $\rho_{aa'}$, so its trace over $M$ is zero. The first part is $\tfrac13\delta_{rs}(2\rho_{aa'} - 1)$, whose trace over $M$ is $-\tfrac23\delta_{rs}$. The sum over $r, s$ of the product for the two nucleons is $3\cdot\tfrac49 = \tfrac43$. So
$$
  r_T = \tfrac14\cdot\tfrac14\Bigl(4 + \tfrac89\kappa_T + \tfrac43\Bigr) = \tfrac13 + \tfrac{\kappa_T}{18} .
$$

*The remaining case.* For $\pi = (2\,3)(4\,5)$ the trace is a multiple of $\operatorname{tr}\rho_{23}\operatorname{tr}\rho_{45} = 0$. Put $\kappa_0 = -3$ and $\kappa_1 = 1$ to get the table.

*(c)* The word $V_3V_4 = \sigma_3\sigma_4^{-1}\sigma_4\sigma_5^{-1}$ acts as $(3\,4)(5\,6)$, and $4$ is the third strand for the pair $5, 6$. So $r_T = \tfrac18\bigl(0 + \kappa_T\cdot\tfrac23\cdot(-\tfrac43)\bigr) = -\tfrac{\kappa_T}9$. $\square$
