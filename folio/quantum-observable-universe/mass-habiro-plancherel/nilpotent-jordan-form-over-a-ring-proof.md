A Jordan block of size $j+1$ is a chain $u,Nu,\dots,N^ju$ whose last vector lies in $J_j$. So $Q_j$ should collect the last vectors of the blocks of size $j+1$, and the only question is whether they can be lifted back to first vectors in a linear way. This is where projectivity enters, and it is all that is needed.

**First vectors.** The map $N^j$ sends $\ker N^{j+1}$ onto $J_j$, and $J_j$ maps onto $Q_j$. If $Q_j$ is projective, there is a linear map $u_j\colon Q_j\to\ker N^{j+1}$ such that $N^ju_j(q)$ lies in $J_j$ and has class $q$. Let $N^s=0$ and define

$$\Phi\colon\bigoplus_{j<s}Q_j^{\,j+1}\to V,\qquad (q_{j,a})\mapsto\sum_{j<s}\sum_{a\le j}N^au_j(q_{j,a}).$$

Since $N^{j+1}u_j=0$, the map $\Phi$ carries the shift $(q_0,\dots,q_j)\mapsto(0,q_0,\dots,q_{j-1})$ on each summand to $N$.

**$\Phi$ is onto.** First, every $y\in J_j$ is $N^jw$ for some $w$ in the image of $\Phi$. For $j\ge s$ this is clear, since $J_j=0$. For smaller $j$ let $q$ be the class of $y$. Then $y-N^ju_j(q)$ lies in $J_{j+1}$, so by descending induction it is $N^{j+1}w'$, and $w=u_j(q)+Nw'$ will do. Now let $N^mx=0$ with $m\ge1$. Then $N^{m-1}x$ lies in $J_{m-1}$, so it is $N^{m-1}w$ with $w$ in the image, and $N^{m-1}(x-w)=0$. By induction on $m$ every $x$ is in the image.

**$\Phi$ is injective.** Suppose $\sum_jN^ju_j(q_j)=0$. The terms with $j\ge1$ lie in $J_1$, so $q_0=0$; then the terms with $j\ge2$ lie in $J_2$, so $q_1=0$; and so on. Hence all $q_j=0$. For a general element of the kernel apply $N^m$ for $m=s-1,s-2,\dots,0$. At each step the entries further than $m$ from the end of their block are known to vanish, the entries nearer to the end are killed by $N^m$, and what remains is a relation of the kind just treated.

**The four statements.** An isomorphism that conjugates $N$ to $N'$ carries $J_j$ to $J'_j$, hence $Q_j$ to $Q'_j$. Conversely, if $Q_j\cong Q'_j$ are projective, $N$ and $N'$ are both conjugate to the shift on $\bigoplus_jQ_j^{\,j+1}$. This is (1). For the shift on the cells of $\mu$, $J_j$ is spanned by the $b_{r,0}$ with row $r$ longer than $j$, so $Q_j$ is free on the rows of length exactly $j+1$. With (1) this gives (2). If each $Q_j$ is free of rank $m_j$, then $m_j=0$ for $j\ge s$, and the diagram with $m_j$ rows of length $j+1$ is a type, which gives (3). Finally, if ranks are well defined, the numbers $m_j$ are determined by $N$, and they determine $\mu$. $\square$

Jordan bases of nilpotent endomorphisms of finitely generated semisimple modules are due to Szigeti \cite{szigeti2007jordan}, who works with lattices of submodules. Here the module is arbitrary and the condition is on the $Q_j$.
