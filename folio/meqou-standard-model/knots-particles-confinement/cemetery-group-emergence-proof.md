The proof rests on one fact about induction: the graded character of $M \circ N$ is the quantum shuffle of the characters of $M$ and $N$ (Khovanov–Lauda 2009, Proposition 2.16 and Lemma 2.20). Concretely, $M \circ N$ has a homogeneous basis $\psi_w \otimes m \otimes n$, where $m$ runs over a homogeneous basis of some $e(\boldsymbol{u}) M$, $n$ over one of some $e(\boldsymbol{v}) N$, and $w$ over the shuffles of $\boldsymbol{u}$ and $\boldsymbol{v}$. The vector lies on the shuffled sequence $w(\boldsymbol{u}\boldsymbol{v})$ in degree $\deg m + \deg n + \deg \psi_w$, and $\deg \psi_w$ depends only on $w$, $\boldsymbol{u}$ and $\boldsymbol{v}$.

*Right induction.* Fix a residue sequence $\boldsymbol{i}$ of length $n + m$. Since $(-1)^{\deg m + \deg n + \deg \psi_w} = (-1)^{\deg m} (-1)^{\deg n + \deg \psi_w}$, summing the signs of the basis vectors on $\boldsymbol{i}$ and grouping them by the sequence $\boldsymbol{u}$ that carries $m$ gives

$$
  \tau\bigl(e(\boldsymbol{i}) (M \circ N)\bigr)
  \;=\; \sum_{\boldsymbol{u}} \tau\bigl(e(\boldsymbol{u}) M\bigr)\, c_{\boldsymbol{u}},
$$

where $c_{\boldsymbol{u}}$ collects the signs $(-1)^{\deg n + \deg \psi_w}$ of the terms with $w(\boldsymbol{u}\boldsymbol{v}) = \boldsymbol{i}$ and does not depend on $M$. Every $\tau(e(\boldsymbol{u}) M)$ vanishes because $M \in \mathcal{Z}_n$, so the sum is $0$.

*Left induction.* For $N \circ M$, group the same way by the sequence $\boldsymbol{v}$ of the vector $n \in N$. Each group is a signed sum over the basis of $M$, which, grouped in turn by the sequence of $m$, is again a combination of the $\tau(e(\boldsymbol{u}) M)$, and so is $0$.

*Why $\tau(M) = 0$ is not enough.* The coefficients $c_{\boldsymbol{u}}$ depend on $\boldsymbol{u}$, so a cancellation between two sequences of $M$ need not survive induction. In the example, the vector of $L(ab)$ induces with $L(c)$ to degrees $0, 0, 1$ (the letter $c$ crosses $b$, then $a$), contributing $1 + 1 - 1 = 1$. The vector of $L(ba)\langle 1 \rangle$ induces to degrees $1, 2, 2$, contributing $-1 + 1 + 1 = 1$. The total is $\tau(M \circ L(c)) = 2$.
