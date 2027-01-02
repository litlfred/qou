*This definition records a choice of the model, not a derived statement: it assigns a depth $d_{\mathrm{II}}(\lambda)$ to every partition $\lambda$ of any $n$ by the bar class of $\lambda$. The :refterm[bar involution]{#meqou-foundations:bar-involution} itself fixes every $e_\lambda$ and does not separate $\lambda$ from $\lambda'$; the transposing involution $\#$ on $H_n(q)$ does.*

*What is proved.* [Cell-depth filtration of $Z(H_n(q))$](#prop:cellular-depth-filtration),
item 4, is the provable core: under two named hypotheses (H-match: $\#$ is
intertwined with orientation reversal by a realisation map $\Phi$; H-parity:
orientation reversal acts on depth-$d$ periods by $(-1)^d$), odd-depth
components vanish on self-conjugate cells and are antisymmetric under
$\lambda\leftrightarrow\lambda'$. It does not give the values $2$ and $3$,
which need a further non-vanishing.
That this depth is the iterated-integral depth of matching periods, through some realisation, is a reading, discussed in [the argument](#rem:two-filtration-bridge-general-argument).

**Definition**

For every partition $\lambda$ (of any $n \geq 1$), the depth depends only on the **bar class** of $\lambda$:

$$
  \boxed{\;
    d_{\mathrm{II}}(\lambda)
    \;=\;
    \begin{cases}
      2 & \text{if } \lambda \text{ is self-conjugate } (\lambda = \lambda'), \\
      3 & \text{if } \{\lambda, \lambda'\} \text{ is a chiral pair } (\lambda \neq \lambda').
    \end{cases}
  \;}
$$

**Consequences**

**Scope**: the small-cases table at $n \leq 4$ is a comparison (the
cell-to-knot assignment there is chosen, not derived), so it does not
"extend" to all $n$; the general-$n$ content is item 4 of
[Cell-depth filtration of $Z(H_n(q))$](#prop:cellular-depth-filtration).

**Corollary for the depth correspondence**:
- For each self-conjugate cell, its depth-2 row uses this definition
 together with the reading above (and Bloch–Suslin and the per-knot volume conjecture
 where available).
- For each chiral pair, its depth-3 row has no known witness. The
 Chern–Simons invariant is [odd under orientation reversal](#meqou-geometry-and-mass:prop:hyperbolic-cs-orientation-sign) but has [depth 2](#meqou-geometry-and-mass:thm:finite-volume-rogers-complex-volume), so it does not fill the row, and (H-parity) fails on it.

**Cross-references**

- Proved core: [Cell-depth filtration of $Z(H_n(q))$](#prop:cellular-depth-filtration)
- Chirality structure: [Chirality structure on Goncharov period classes via the bar involution](#meqou-geometry-and-mass:rem:chirality-period-pairing)
- Hecke-Baer-* and bar action on $e_\lambda$:
 [Iwahori--Hecke algebra $H_n(q)$ is a Baer-*-ring at generic $q$](#meqou-geometry-and-mass:prop:hecke-baer-star-generic),
 [Explicit central primitive idempotents $e_\lambda$ via Jucys–Murphy elements](#meqou-geometry-and-mass:prop:explicit-central-idempotent)

- Later, in Chapter 12C: [General orbit-sum identity for $\mathrm{Cl}_3$ at every $N \geq 2$](#prop:cyclotomic-cl3-orbit-sum-general)
