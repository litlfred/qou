> *General Volume 0 foundation:* The non-concentration of the coinvariant fake-degree Euler characteristic for every $\lambda \neq (2, 2)$ with $\dim V_\lambda > 1$ is proved in Volume 0 ([fake-degree Euler parity](#meqou-foundations:prop:fake-degree-euler-parity)).

Let $\lambda$ be a partition of $n$ and write $f_\lambda(q) = \sum_T q^{\operatorname{maj} T}$ for its fake-degree polynomial, the sum over standard tableaux $T$ of shape $\lambda$, where $\operatorname{maj} T$ is the sum of the entries $i$ with $i + 1$ in a lower row \cite{macdonald1995}. The coefficients of $f_\lambda$ are the graded multiplicities of $V_\lambda$ in the coinvariant algebra, and $f_\lambda(-1)$ is the Euler characteristic of that graded object. The [unification proposition](#prop:delta-lambda-dt-index-unification) uses instead the object with all of $V_\lambda$ in one degree, whose Euler characteristic is $\pm \dim V_\lambda = \pm f_\lambda(1)$.

**Proposition.** Suppose $\lambda$ has at least two rows and first row at least $2$, which is exactly the condition $\dim V_\lambda > 1$.

1. If $\lambda \neq (2,2)$, there are standard tableaux of shape $\lambda$ of both parities of major index. Hence $|f_\lambda(-1)| < f_\lambda(1)$, and $f_\lambda(-1) \neq (-1)^N \dim V_\lambda$ for every integer $N$.
2. If $\lambda = (2,2)$, the two tableaux have major index $2$ and $4$, so $f_\lambda(-1) = 2 = (-1)^{n(\lambda)} \dim V_\lambda$ with $n(\lambda) = 2$.

So for every $n$, the coinvariant and concentrated Euler characteristics differ on every block with $\dim V_\lambda > 1$ except $(2,2)$, where they agree. The concentration of $V_\lambda$ in the single degree $n(\lambda)$ is therefore not recovered from the coinvariant grading, apart from that one shape. The statement is also a consequence of the classification of realised major index values by Billey, Konvalinka and Swanson \cite{billey-konvalinka-swanson2020}; the proof given here is direct.
