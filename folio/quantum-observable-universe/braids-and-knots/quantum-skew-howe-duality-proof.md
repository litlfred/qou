The $q$-exterior condition lets a braid be moved from colour to flavour, at the price of a sign and an inverse. That turns flavour into a right module, and the $q$-exterior states into the tensors on which the two actions agree. A product of matrix algebras has no more to say about such tensors than its blocks do, and the move from left to right transposes the blocks.

**The Hecke algebra splits over $R$.** On the seminormal module $V_\mu$ the basis vector of a standard tableau $S$ is an eigenvector of $J_k$ with eigenvalue $q^{2c_S(k)}$. For $a \neq b$ the difference $q^{2a} - q^{2b} = q^{2a}(1 - q^{2(b-a)})$ is a unit, so $\pi_T$ is defined, and it sends the vector of $S$ to itself if $c_S = c_T$ and to $0$ otherwise. The contents $c_T(1), \dots, c_T(n)$ determine the tableau $T$ and its shape. So $\pi_T$ acts on $V_\lambda$, $\lambda$ the shape of $T$, as the coordinate projection $E_{TT}$, and as $0$ on every other $V_\mu$. The sum of the $\pi_T$ over the tableaux of shape $\lambda$ is therefore $1$ on $V_\lambda$ and $0$ on the other blocks. Since $H_n(q) \to \operatorname{End}_R(V_\lambda)$ is onto for each $\lambda$, multiplying by these sums shows that

$$
  H_n(q) \to \prod_{\lambda \vdash n} \operatorname{End}_R(V_\lambda)
$$

is onto. Its target is free of rank $\sum_\lambda |\mathrm{SYT}(\lambda)|^2 = n!$, and $H_n(q)$ is spanned by $n!$ elements, so the map is an isomorphism.

**Moving a braid from colour to flavour.** The elements $-\sigma_i^{-1}$ satisfy the relations of the $\sigma_i$, and those relations read the same backwards. So there is an algebra map $\natural : H_n(q) \to H_n(q)^{\mathrm{op}}$ with $\sigma_i^\natural = -\sigma_i^{-1}$. Applying $1 \otimes \sigma_i^{-1}$ to $(\sigma_i \otimes \sigma_i) w = -w$ gives the equivalent condition $(\sigma_i \otimes 1) w = (1 \otimes \sigma_i^\natural) w$. The set of $h$ with $(h \otimes 1) w = (1 \otimes h^\natural) w$ is a subalgebra, because left operators commute with right ones and $\natural$ reverses products. Hence $w$ is $q$-exterior if and only if

$$
  (h \otimes 1)\, w = (1 \otimes h^\natural)\, w \qquad \text{for every } h \in H_n(q).
$$

**The move transposes tableaux.** From $J_{k+1} = \sigma_k J_k \sigma_k$ and induction, $J_k^\natural = J_k^{-1}$, the two signs cancelling. So $\pi_T^\natural$ is the product that defines $\pi_T$, with $J_k$ replaced by $J_k^{-1}$. On the vector of $S$ the element $J_k^{-1}$ has eigenvalue $q^{-2c_S(k)}$, so $\pi_T^\natural$ keeps this vector exactly when $-c_S = c_T$. Transposing a tableau changes the sign of every content, so this says $S = T'$. The map to the blocks is injective, so $\pi_T^\natural = \pi_{T'}$.

**The isomorphism.** Write $e_\lambda = \pi_{T_\lambda}$ and let $a_{\lambda S}, b_{\lambda S} \in H_n(q)$ be the elements that map to the matrix units $E_{S T_\lambda}$ and $E_{T_\lambda S}$ of the block $\lambda$, for $S$ of shape $\lambda$. Then $\sum_{\lambda, S} a_{\lambda S}\, e_\lambda\, b_{\lambda S} = 1$. If $w$ is $q$-exterior, moving $e_\lambda b_{\lambda S}$ to flavour gives

$$
  w = \sum_{\lambda, S} (a_{\lambda S}\, e_\lambda \otimes (e_\lambda b_{\lambda S})^\natural)\, w
    = \sum_{\lambda, S} (a_{\lambda S} \otimes b_{\lambda S}^\natural)\, (e_\lambda \otimes e_\lambda^\natural)\, w ,
$$

so $w$ is determined by its projections $(e_\lambda \otimes e_\lambda^\natural) w \in \pi_{T_\lambda} C \otimes \pi_{T_\lambda'} F$. Conversely, given $x_\lambda$ in these modules, put $w = \sum_{\lambda, S} (a_{\lambda S} \otimes b_{\lambda S}^\natural)\, x_\lambda$. Multiplying $a_{\lambda S} e_\lambda$ on the left by $h$, and $e_\lambda b_{\lambda S}$ on the right by $h$, expands them in the same family with the same matrix of $h$, once by columns and once by rows. The two double sums agree, so $w$ is $q$-exterior. Since $e_\lambda h e_\mu = 0$ for $\lambda \neq \mu$ and $e_\lambda a_{\lambda S} e_\lambda$ vanishes unless $S = T_\lambda$, its projections are the $x_\lambda$. This proves item 1.

**Item 2.** If $g$ and $g'$ commute with every $\sigma_i$, they commute with all of $H_n(q)$. So $g \otimes g'$ commutes with $\sigma_i \otimes \sigma_i$, which gives the first claim, and with $\pi_{T_\lambda} \otimes \pi_{T_\lambda'}$, which gives the second.
