*Encode a flavour state by the integers $(2I_3, 3B, S, C)$. Define $3Y_s = 3B + 3S + 3C$ and $6Q = 3(2I_3) + 3Y_s$, so that $Y_s = B + S + C$ and $Q = I_3 + Y_s/2$. Let the quarks be $u = (1,1,0,0)$, $d = (-1,1,0,0)$, $s = (0,1,-1,0)$ and $c = (0,1,0,1)$.*

1. *$3Y_s$ and $6Q$ add under composition of states, change sign under conjugation $(2I_3, 3B, S, C) \mapsto -(2I_3, 3B, S, C)$, and a state composed with its conjugate is $0$.*
2. *Over a strictly ordered commutative ring, if $c_u u + c_d d + c_s s + c_c c = 0$ coordinatewise, then $c_u = c_d = c_s = c_c = 0$.*
3. *The quarks $s$ and $c$ have the same $(3B, 2I_3) = (1, 0)$ but different $(S, C)$.*
4. *The baryons $uds$ and $ssc$ have the same $(3B, 2I_3, 3Y_s, 6Q) = (3, 0, 0, 0)$, while their $(S, C)$ are $(-1, 0)$ and $(-2, 1)$.*

Part 1 is `flavour_cartan_gmn_linearity_and_conjugation`; parts 2 to 4 are `flavour_cartan_rank_four_and_third_grading_necessity`. Here $Y_s$ is the flavour hypercharge of [the charge-assignment remark](#rem:flavor-charge-assignments), extended to charm by adding $C$.

So no function of $(3B, 2I_3)$ determines $(S, C)$ on the quarks, and no function of $(3B, 2I_3, Y_s, Q)$ determines it on the baryons. With the four quark vectors independent, a flavour Cartan containing charm has rank four, and the quantum numbers named so far do not reach it. A third grading is needed. With $I_3$ read as the writhe coordinate, [the writhe proposition](#prop:braid-abelian-grading-writhe) says it cannot be an additive grading on the whole braid group.

The same module checks the defined $3Y_s$ and $6Q$ against a table of $36$ states: the four quarks, the baryon octet and decuplet, the pseudoscalar meson octet, and six charmed baryons. All $36$ entries match, and $6Q$ is divisible by $6$ on the $32$ hadrons (`thirty_six_flavour_benchmark_states_gmn_exact`).

> **Scope.** The quark vectors $(2I_3, 3B, S, C)$ and the expected $(3Y_s, 6Q)$ entries of the $36$-state table are Standard-Model data typed in, not derived. $Y_s$ and $Q$ are defined by the Gell-Mann–Nishijima relation [@gellmann1962], so the table check tests consistency of the inputs, not a derivation of charge. A braid source for $(S, C)$ is the structure `ThirdKnotFlavourGradingPremise`, which has no instance. The module's other two sections, on Wigner row caps and on the $\mathrm{SU}(2) \to \mathrm{SO}(3)$ spinor sign, are not part of this statement.
