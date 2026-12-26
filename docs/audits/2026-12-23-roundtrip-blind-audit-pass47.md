# RT-3 round-trip blind audit, pass 47 (2026-12-23)

Bean qou-da6d. Sampler: `scripts/roundtrip-blind-sample.py 2000 --unaudited` on `main` after #18205 (population 938): the 19 results that no earlier pass read. They are new blocks and blocks whose Lean declaration only now resolves. Four blind readers: A (Lean statement to English), B (Lean proof class), C (narrative proof only), D (md statement only). **verified** means rechecked by hand against the source; **agent** means a reader's note that was not rechecked; **set aside** means rechecked and not an error.

## Sample

| # | Label |
|---|---|
| P01 | prop:observable-mtc-verlinde |
| P02 | thm:arnold-sphere-asymptotic-linking |
| P03 | prop:hecke-semisimple-criterion |
| P04 | thm:van-den-bergh-duality-oq-su2 |
| P05 | thm:rigid-dualizing-oq-su2 |
| P06 | prop:tannaka-krein-equivalence |
| P07 | prop:weyl-module-dimension |
| P08 | prop:observable-mtc-modular |
| P09 | prop:hecke-standard-basis |
| P10 | thm:gauss-linking-integral |
| P11 | thm:rigid-dualizing-examples |
| P12 | thm:dual-rigid-bimodule |
| P13 | thm:helicity-asymptotic-linking |
| P14 | prop:twist-symmetric-power |
| P15 | lem:unit-tangent-euler-number |
| P16 | prop:quantum-volume-form |
| P17 | prop:b1-figure-8-row-theorem |
| P18 | prop:cohomological-embedding |
| P19 | prop:ckm-web-port-cap-and-mode-sum |

## Lean proof class

G 3 (P03, P13, P19); T 16; A 0; W 0. No sorry, axiom or native_decide.

## Findings

| # | Finding | Status |
|---|---|---|
| P01 | The closing remark says items 2–4 hold in every modular category with the dual in one slot, and gives the dual for items 2 and 3 only. Item 4 also needs it: the genus-$g$ count is over $\mathrm{Hom}(\mathbf 1, \bigotimes (V_i \otimes V_{i^*}))$. In the pointed $\mathbb Z/3$ modular category at $g = 1$ the count with $V_i \otimes V_i$ is $1$, while $\sum_l (D^2/d_l^2)^0 = 3$. | verified |
| P01, P08 | The proofs work over a commutative ring with $2N$ invertible but cancel factors shown only to be non-zero (character differences, $v_{i+1} - v_{i-1}$, $(q-1)(q^3-1)$, geometric sums). Over a ring each must be a unit. They are: each is a product of factors $1 - q^m$ with $m \not\equiv 0 \pmod{2N}$, and $\prod_{m=1}^{2N-1} (1 - q^m) = 2N$ in $\mathbb Z[q]/\Phi_{2N}(q)$, so every such factor is a unit. The proofs should say "unit" and give this reason. | verified |
| P06 | "Here $R$ is any commutative ring." True, but the hypotheses force more: $\tau(\mathbf 1) = R$, and exactness sends the cokernel of $r \cdot \mathrm{id}_{\mathbf 1}$ to $R/rR$, which must be projective, so $rR$ is a direct summand for every $r$. When $\mathbf C \neq 0$, $R$ is von Neumann regular (for example not $\mathbb Z$ or $k[x]$). | verified |
| P18 | (ii) $T_{r,p^k}$ is a knot only when $p \nmid r$; the hypothesis is missing. (iii) states the rank bound for "the embeddable torus knots" without fixing $g$. It holds for $g \le 5$, where at most two three-strand knots embed; at $g = 6$ the knot $T_{3,7}$ embeds and the $H_3(q)$ block can reach rank $3$, total $5$. The Lean proves it for the $4 + 2$ block matrix of $g = 4$. | verified |
| P15 | The step "Euler number $= V - E + F$" is asserted: the Čech coboundary of the lift is said to equal the edge terms plus the cone defects, without the computation. The defect arithmetic is correct. | agent (exposition) |
| P19 | The proof uses $W^{\mathrm{eff}}$ before defining it and reads as a list of Lean steps. The stated bound $3A$ is true; the hypotheses give $3A/2$. | agent (exposition) |
| P17 | True but light: $\mathrm{Li}_2^q(\zeta_6)$ is a scalar, so the trace identity is immediate and the Temperley–Lieb idempotent plays no part. | agent (exposition) |
| P01 | Read as false (A, ι free). The source has `include hA hδ hι` with $\delta = A^2 + A^{-2}$ and $\iota^2 = -1$ on a continuation line, cut from the packet. | set aside |
| P14 | Read as unprovable (no `MonoidalLinear`). The source has `[MonoidalLinear k C]` on a continuation line, cut from the packet. | set aside |
| P03 | Read as missing the case $R = F \times F$, $Q = (1, 2)$. Excluded by the hypothesis that $q^2 - 1$ is zero or a unit. | set aside |
| P12 | Read as assuming relative injectivity of $W$ without proof. Item 3 assumes it. | set aside |

## Tooling

P01 and P14 were false alarms because the sampler kept only the first line of each `variable` command and dropped `include` lines (pass 46 P02 was the same). `scripts/roundtrip-blind-sample.py` now keeps whole `variable` blocks with their continuation lines, `include` lines, and a decl-local `omit … in`, and gains `--unaudited`, which skips labels already named in a pass record.

## Coverage

With this pass every result the sampler finds on `main` (938) has been read by one pass.
