*Let $[n]_q$ be the balanced quantum integer. Let $A \geq 2$ be a mass number, $m$ and $V$ a mass unit and a volume, and $\rho$ the structural term of the binding law.*

1. *Over any commutative ring with $q$ invertible and for $n \geq 0$, $[n+2]_q - 2[n+1]_q + [n]_q = (q + q^{-1} - 2)\,[n+1]_q$.*
2. *Over an ordered commutative ring with $1 < q_1 \leq q_2$, both invertible, and for $A \geq 2$,*
$$
  A - [A]_{q_2} \;\leq\; A - [A]_{q_1} \;<\; 0 .
$$
3. *Let $m, V, \rho$ be real. There are functions $B(q)$ of real $q \neq 0$ that take the value $m\,V\rho$ at $q = 1$ and satisfy*
$$
  B(q) = m\,V\,\bigl(\rho + A - [A]_q\bigr)
$$
*for all $q \neq 0$, and others that take that value at $q = 1$ and do not satisfy it.*

Items 1 and 2 establish the sign and the direction claimed next to [the $Z = N$ correction](#conj:z-eq-n-rho-correction). For $mV > 0$ and $q > 1$ the correction lowers the value relative to the classical law, and by no less when $q$ is larger. Item 3 says what they do not establish. Agreement with the classical law at $q = 1$ leaves the values at other $q$ open. On the line $Z = N$ every term with a factor $Z - N$ vanishes, so the asymmetry terms give no further condition there. The dependence on $[A]_q$ needs its own derivation.

> **Scope.** The conjecture stays a conjecture. The Lean class `ZeqNRhoCorrectionPremise` asks for one model for each $k$, satisfying the displayed law. The class does not require the model to have mass number $2k$ or to come from a link, and it has no instance.
