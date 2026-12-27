To measure the arithmetic weight of fundamental defects in a [quantum observable universe](#quantum-observable-universe:def:quantum-observable-universe), the classical von Mangoldt function is deformed. 

Define the :defterm[$q$-von Mangoldt function]{#q-von-mangoldt-function} over the closed points $\mathfrak{m}$ of Bring's curve $\mathcal{B}$ over a finite field of characteristic other than $2$, $3$ and $5$, identifying a point with its maximal ideal in an affine chart. Let $N(\mathfrak{m})$ denote the norm of $\mathfrak{m}$, given by the cardinality of its residue field. The parameter $q$ enters only through $\hbar_q$. The maximal ideals of $\mathcal{O}_q(\mathcal{B})$ would not serve, because when $q$, $1 - q$ and $1 + q$ are invertible [that ring collapses](#quantum-observable-universe:prop:brings-coordinate-ring-collapse) and keeps only the vertex of the cone. Set:

$$
\Lambda_q(\mathfrak{m}) = \begin{cases}
\dfrac{N(\mathfrak{m})^{\hbar_q} - 1}{\hbar_q} & \text{if } \mathfrak{m} \text{ corresponds to a fundamental defect}, \\[6pt]
0 & \text{otherwise}.
\end{cases}
$$

A [maximal ideal](#quantum-observable-universe:def:maximal-ideal-defect) constitutes a fundamental defect if it lies over a prime ideal of the center of $A$. The fraction $\frac{N(\mathfrak{m})^{\hbar_q} - 1}{\hbar_q}$ deforms the classical logarithm. As $q \to 1$, $\hbar_q \to 0$. L'Hôpital's rule recovers $\Lambda_q(\mathfrak{m}) \to \log N(\mathfrak{m}) = \Lambda(\mathfrak{m})$, restoring the classical von Mangoldt function.
