*Let $R$ be a commutative ring, let $A$ be an $R$-algebra with pairwise orthogonal idempotents $e_\lambda$ ($\lambda \in \Lambda$, finite), and let $\tau \colon A \to R$ be an $R$-linear map such that every $\tau(e_\lambda)$ is a unit in $R$. For any unit $b \in A^\times$ and $t \in A$, write $P_\lambda(t) = \tau(e_\lambda b t)$. Given a grading $d \colon \Lambda \to \{0, \dots, n-1\}$, weights $w_\lambda \in R$, coefficients $\alpha_k \in R$, and a map $L \colon R \to R$ with $L(1) = 0$, define the stratified functional*

$$
  \mathfrak{F}_{\alpha, w, d}(t) = \sum_{k=0}^{n-1} \alpha_k \sum_{d(\lambda) = k} w_\lambda\, L\bigl(P_\lambda(t)\bigr).
$$

1. *(Separation from the linear trace.) There exists $t \in A$ with $\sum_{\lambda \in \Lambda} P_\lambda(t) = |\Lambda|$ and $\mathfrak{F}_{\alpha, w, d}(t) = 0$ simultaneously for every choice of $n$, $d$, $w$, and $\alpha$.*
2. *(Coefficient uniqueness.) If two sequences $\alpha$ and $\alpha'$ yield $\mathfrak{F}_{\alpha, w, d}(t) = \mathfrak{F}_{\alpha', w, d}(t)$ for all $t \in A$ with the same $d$ and $w$, then $\alpha_{d(\lambda)} = \alpha'_{d(\lambda)}$ for every $\lambda \in \Lambda$ such that $w_\lambda\,L(c)$ is a non-zero-divisor in $R$ for some $c \in R$.*

If the orthogonal idempotents $e_\lambda$ sum to $1$, then $\sum_\lambda P_\lambda(t) = \tau(bt)$. Over $\mathbb{R}$ with at least two blocks and $L(P) = \log|P|$, item 1 yields an element $x = bt$ with $\tau(x) = |\Lambda| \ge 2$ while $\mathfrak{F}_{\alpha, w, d}(t) = 0$; hence neither $|\tau(x)|$ nor $\log|\tau(x)|$ is a stratified functional of this form for any grading $d$ and any coefficients $\alpha$, and both $d$ and $\alpha$ are independent choices not derived from $\tau$.
