Quarks are fermions, so a state of several quarks is antisymmetric. When the colour strand $W$ braids with a parameter $q$, antisymmetric means antisymmetric for that braiding, and the states of several quarks form a quantum exterior algebra. The question is what an exchange of an up and a down quark can look like on such states. If it follows one rule for all quarks, wherever they are, the $q$ of colour enters the exchange, and from there the bond between two nucleons.

*Let $R$ be a commutative ring and $q$ a unit of $R$. Let $\Lambda_q(m,3)$ be the $R$-algebra with generators $z_{ic}$, a quark in the state $i \in \{0, \dots, m-1\}$ with the colour $c \in \{0,1,2\}$, and with the relations, for $i < l$ and $c < d$,*
$$z_{ic}^2 = 0, \quad z_{ic}z_{lc} = -q\,z_{lc}z_{ic}, \quad z_{ic}z_{id} = -q\,z_{id}z_{ic}, \quad z_{ic}z_{ld} = -z_{ld}z_{ic}, \quad z_{id}z_{lc} = -z_{lc}z_{id} + (q - q^{-1})\,z_{ic}z_{ld}.$$
*A* site *is a pair of states, up and then down. On one site let $E$ be the raising operator of $U_q(\mathfrak{sl}_2)$: it takes down to up, kills up, and satisfies $E(ab) = a\,E(b) + E(a)\,K(b)$, where the algebra map $K$ multiplies up by $q$ and down by $q^{-1}$. On several sites in order, let $E = \sum_s E_s \prod_{t > s} K_t$ and $K = \prod_s K_s$. A nucleon has two sites, one for each spin: the states $0,1,2,3$ are $u{\uparrow}, d{\uparrow}, u{\downarrow}, d{\downarrow}$. Two nucleons have $m = 8$: the first has the states $0$ to $3$, the second $4$ to $7$. Write*
$$[xyw] = -q^3 z_{x0}z_{y1}z_{w2} + q^2 z_{x0}z_{y2}z_{w1} + q^2 z_{x1}z_{y0}z_{w2} - q\, z_{x1}z_{y2}z_{w0} - q\, z_{x2}z_{y0}z_{w1} + z_{x2}z_{y1}z_{w0},$$
$$p = [012] - q\,[003], \qquad n = [112] - q^2\,[013].$$

1. *Adding up over quarks. In any $R$-algebra let $x_1, x_2$ be an up quark in two colours and $y_1, y_2$ a down quark, with $x_1x_2 = -q\,x_2x_1$, $y_1^2 = 0$, $y_1x_1 = -\lambda q^{-1} x_1y_1$ and $y_2x_1 = -\lambda\, x_1y_2$ for some $\lambda \in R$. Suppose no nonzero scalar kills $x_1y_1$ or $x_2x_1$. If a linear map $D$ satisfies $D(ab) = D(a)b + aD(b)$, $D(y_i) = x_i$ and $D(x_1) = 0$, then $q^2 = 1$.*
2. *From one site to the next. Let $V$ be the algebra map of $\Lambda_q(2,3)$ that multiplies up by $v_0$ and down by $v_1$. Then $E(ab) = a\,E(b) + E(a)\,V(b)$ for all $a, b$ if and only if $v_0 = q$ and $v_1 = q^{-1}$.*
3. *Colour. Every raising or lowering operator of $U_q(\mathfrak{sl}_m)$ on the first index commutes with all moves of the colours. On a product of two nucleons, $E$ is $E \otimes K + 1 \otimes E$.*
4. *The nucleons. $p$ and $n$ are killed by every colour move. Moreover $E p = 0$, $E n = p$, $K p = q\,p$ and $K n = q^{-1} n$.*
5. *The bond. Suppose $q + q^{-1}$ can be cancelled in $R$. Then the four products $pp, pn, np, nn$ are linearly independent. Let $B$ be a linear operator that takes each of them to a combination of those with the same charge. It commutes with $E$ on them if and only if it is $\alpha + \beta e_q$, with $\alpha, \beta \in R$ and $e_q$ the [bond](#prop:sm-isospin-from-strands) at the $q$ of colour.*

**What it says.** Suppose the exchange on two sites is $a\,E(b) + E(a)\,V(b)$ for some weight $V$, and that it stays the same when the two sites are brought together, so that $a \otimes b$ becomes the product $ab$. Item 2 then leaves one weight, and it carries the $q$ of $W$. With $V = 1$, the exchange that adds up over the sites, this works only for $q = 1$. So under this rule the bond has the same $q$ as colour, and needs no parameter of its own. [Ordinary isospin](#prop:sm-isospin-from-colour) is the case $q = 1$.

**Colour alone does not decide it.** The operator $E \otimes 1 + 1 \otimes E$ on two nucleons also commutes with all colour moves, for every $q$, because $E$ does so on each nucleon. It treats the quarks of one nucleon by one rule and two nucleons by another. It would lead to the bond at $q = 1$. What excludes it is the rule that quarks are exchanged in the same way whether or not they are in the same place. This rule is an assumption, and it is the only step where the $q$ of colour passes to the nucleons.

**What is assumed.** Five things about physics.

- The states of several quarks are the exterior states of $W$, over all flavours, spins and places together.
- One rule of exchange holds for all quarks, as just explained.
- The bond respects this exchange. The electric charge and the quark masses break it in nature, and here they are left out.
- The sites come in an order, first by nucleon and then by spin, and up comes before down.
- Each nucleon has its quarks in the lowest orbital state, and there are no gluons.

Reading the order backwards, or taking the mirror image of the braiding, replaces $q$ by $q^{-1}$. The two numbers $\alpha$ and $\beta$ are not fixed. That $V$ has the same $q$ as $W$ is not used and not shown.

**Related work.** The two commuting actions on the quantum exterior algebra are the skew Howe duality of Cautis, Kamnitzer and Morrison \cite{cautis-kamnitzer-morrison2014}; [a decomposition of the states](#prop:quantum-skew-howe-duality) follows from it. A quark model with a quantum group for isospin was built by Klein-Kreisler and Ruiz-Altaba \cite{klein-kreisler-ruiz-altaba1996}, with nucleons made of $q$-quarks. There $q$ is a parameter of isospin alone. They report that one such $q$ does not account for the mass difference of the charged and neutral pions. Nothing here bears on that difference, since masses and charges are left out.
