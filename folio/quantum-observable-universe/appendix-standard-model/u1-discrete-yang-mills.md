*Let $V$ be any set and $R$ a commutative ring. A potential is a function $A$ on ordered pairs of points, and its field strength on an ordered triple is $F_A(x, y, z) = A(y, z) - A(x, z) + A(x, y)$. For $\varphi \colon V \to R$ let $d\varphi(x, y) = \varphi(y) - \varphi(x)$.*

1. *$F_{d\varphi} = 0$, and $F$ is gauge invariant: $F_{A + d\varphi} = F_A$.*
2. *(Bianchi.) The alternating sum of $F_A$ over the four faces of any ordered quadruple is $0$.*
3. *For a finite set $T$ of triples the Yang–Mills functional $S(A) = \sum_{t \in T} F_A(t)^2$ is gauge invariant, vanishes on pure gauges, and is nonnegative over an ordered ring.*

This is the abelian gauge kinetic term as cochains: the field strength is the discrete exterior derivative, $d \circ d = 0$, and the action depends on the potential only through $F$. It holds over every commutative ring and on any vertex set, with no lattice spacing and no measured value. The non-abelian rows need a bracket and a wedge and are not covered.

**Proof.** In $F_{d\varphi}$ each value of $\varphi$ occurs once with each sign, so it vanishes; linearity of $A \mapsto F_A$ then gives gauge invariance (`F_dZero`, `F_gauge`). In the alternating face sum of $F_A$ each edge value $A(\cdot, \cdot)$ occurs twice with opposite signs (`bianchi`). The functional is a sum of squares of gauge-invariant terms (`ymAction_gauge`, `ymAction_dZero`), and squares are nonnegative in an ordered ring (`ymAction_nonneg`). $\square$
