After reflection, the three five-term instances become three linear equations in four unknown dilogarithm values. Three of the unknowns can be solved for in terms of the fourth, and the determinant of that $3 \times 3$ system is $7$. The three targets are exactly the combinations in which the fourth unknown cancels, so each target is a rational multiple of $L_1$ with denominator $7$. Clearing the denominator gives the stated certificate, and the $7$ in front of each $T_k$ is that determinant.

**The data.** Write $L_w = L(w_2)$, $L_q = L(q)$, $L_r = L(r)$, $L_s = L(s)$. The three targets are

$$
T_1 = 2L_1 + 2L_w - L_q, \qquad
T_2 = 2L_w - L_r, \qquad
T_3 = -2L_1 + 2L_w + L_s ,
$$

and the three five-term instances, at the points $(w_2, w_2)$, $(1 - w_2, q)$ and $(w_2, s)$, are

$$
h_A:\ 2L_w - L(1-q) - 2L_r = 0, \qquad
h_B:\ L(1-w_2) + L_q - L(1-q) - L(1-s) - L_w = 0,
$$

$$
h_C:\ L_w + L_s - L(1-w_2) - L(1-s) - L(1-r) = 0 .
$$

**Step 1: reflection makes the system linear in four unknowns.** Each hypothesis $L(1-x) = L_1 - L(x)$ replaces a value at $1 - x$ by a value at $x$. After the four substitutions the instances read

$$
h_A:\ L_q - 2L_r = L_1 - 2L_w, \qquad
h_B:\ 2L_q + L_s = L_1 + 2L_w, \qquad
h_C:\ L_r + 2L_s = 3L_1 - 2L_w .
$$

Nothing about $L$ is used beyond these equalities, which is why $L$ may be an arbitrary function and $R$ an arbitrary commutative ring.

**Step 2: the determinant is $7$.** As a system in $(L_q, L_r, L_s)$ the coefficient matrix is

$$
M = \begin{pmatrix} 1 & -2 & 0 \\ 2 & 0 & 1 \\ 0 & 1 & 2 \end{pmatrix},
\qquad \det M = 1\cdot(0 - 1) + 2\cdot(4 - 0) = 7 .
$$

Multiplying by the adjugate of $M$ (Cramer's rule in the form that needs no division) gives

$$
7L_q = 14L_w - 3L_1, \qquad 7L_r = 14L_w - 5L_1, \qquad 7L_s = 13L_1 - 14L_w .
$$

**Step 3: the targets are the combinations free of $L_w$.** Substituting,

$$
7T_1 = 14L_1 + 14L_w - (14L_w - 3L_1) = 17L_1, \qquad
7T_2 = 14L_w - (14L_w - 5L_1) = 5L_1,
$$

$$
7T_3 = -14L_1 + 14L_w + (13L_1 - 14L_w) = -L_1 .
$$

In each case the coefficient $2$ of $L_w$ in $T_k$ is what makes the $14L_w$ terms cancel, so the free unknown drops out. Tracing the adjugate rows back to the original instances gives the explicit certificate of the statement, with each $h$ read as its left-hand side minus its right-hand side,

$$
7T_1 - 17L_1 = h_A - 4h_B + 2h_C, \qquad
7T_2 - 5L_1 = 4h_A - 2h_B + h_C, \qquad
7T_3 + L_1 = 2h_A - h_B + 4h_C ,
$$

each an integer combination, which can be checked by expanding the right-hand sides after Step 1. In every row the absolute values of the coefficients are $1$, $2$ and $4$, the quadratic residues modulo $7$, each used once.

**Step 4: the sum.** Adding the three numerators, $7(T_1 + T_2 + T_3) = (17 + 5 - 1)L_1 = 21L_1$. $\blacksquare$

**Why the statement keeps the factor $7$.** Every step multiplies by integers and never divides, so the conclusion holds over any commutative ring. Dividing by $7$ would need $7$ to be invertible. In characteristic $7$ the combination $h_A - 4h_B + 2h_C$ reduces to $-3L_1 = 0$, so the hypotheses force $L_1 = 0$ and every target becomes $0 = 0$; the cleared form has content exactly where $7$ is invertible.

**What the proof assumes.** The five-term relation, the reflection relation, and the reduction of the original values $2L(w_k) + L(-w_k)$ to the interval $(0,1)$ by inversion and Landen enter as hypotheses. The proof derives the three numerators from them and proves none of them.
