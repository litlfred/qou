**Definition 2.1.1.** Assume that $A$ is a $k$-algebra. Denote the multiplication of $A$ by $\cdot$. Let $n \in \mathbb{Z}_{\ge 1}\cup\{\infty\}$, and denote $k[\lambda]/\lambda^\infty := k[[\lambda]]$. Denote also $A[\lambda]/\lambda^{n+1} := A\otimes_k k[\lambda]/\lambda^{n+1}$.

**2.1.1.1** Suppose that for $1 \le i < n+1$ there is a series $\star_i$ of $k[\lambda]/\lambda^{n+1}$-linear maps $\star_i \colon A[\lambda]/\lambda^{n+1}\otimes A[\lambda]/\lambda^{n+1} \to A[\lambda]/\lambda^{n+1}$ such that

$$
\star_\lambda := \cdot + \sum_{1\le i<n+1}\lambda^i\star_i
$$

defines an (associative) unital $k[\lambda]/\lambda^{n+1}$ algebra structure on $A[\lambda]/\lambda^{n+1}$. Then we say that $\star_\lambda$ is a *deformation of order $n$* of $A$. If $n = \infty$, we also call $\star_\lambda$ a *formal deformation* of $A$. Denoting $\star_0 := \cdot$, we may write $\star_\lambda = \sum_{i<n+1}\lambda^i\star_i$.

**2.1.1.2** If $\star_\lambda$ is a deformation of order $n$ of $A$, then we refer to the $\star_1$-term as the *infinitesimal* of the deformation. If $n = 1$, we call $\star_\lambda$ an *infinitesimal deformation*.

**2.1.1.3** If the data $\star_1$ is given and one can find a deformation $\star_\lambda$ up to order $n \ge 2$, then we say that $\star_\lambda$ *integrates* $\cdot$ in the direction of $\star_1$ to order $n$, or that $\star_\lambda$ *lifts* $\star_1$ to order $n$. In the case $n = \infty$ one also calls $\star_\lambda$ a *deformation quantization* of $\star_1$.

**2.1.1.4** Let $\star_\lambda$ and $\hat\star_\lambda$ be two deformations of $A$ of order $n$. We say that $\star_\lambda$ and $\hat\star_\lambda$ are *equivalent* if there is a $k[\lambda]/\lambda^{n+1}$-algebra isomorphism of the form $f = \sum_{0\le i<n+1}\lambda^i f_i$, $f_i \colon A \to A$, with $f_0 = \mathrm{id}_A$, such that $f(a\star_\lambda b) = f(a)\,\hat\star_\lambda\, f(b)$.

**2.1.1.5** We say that the deformation is *trivial* if it is equivalent to the deformation with $\star_i \equiv 0$ for $i \ge 1$ and $\star_0 = \cdot$.

The question of integrating an order $n$-deformation to an order $n+1$ is measured by Hochschild Cohomology.

> **Erratum E2.1.** Typographical: 2.1.1.1 has "If if $n = \infty$".
