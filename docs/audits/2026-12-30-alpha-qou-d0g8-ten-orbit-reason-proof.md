# QA Audit (`qou-d0g8`): Conceptual 10-Orbit Proof with a Reason for $A_4^*$ Spin-1/2 Loop Positivity Through $L = 7$

**Date:** 2026-12-30  
**Bean:** `qou-d0g8` (converting the 113,600-walk exhaustive Python enumeration of PR `#21757` into a conceptual, reason-bearing Lean `v4.35.0` proof)  
**Lean module:** [`A4StarTenOrbitPositivityReasonProof.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/A4StarTenOrbitPositivityReasonProof.lean) (Pure Stage-T2, locally compiled on Lean `v4.35.0`, `0` errors, `0` warnings, `0` `sorry`)  
**Witness producer:** [`alpha_em_qou_d0g8_ten_orbit_reason_probe.py`](../../computations/alpha/alpha_em_qou_d0g8_ten_orbit_reason_probe.py)  
**Witness:** [`alpha-em-qou-d0g8-ten-orbit-reason-probe.witness.json`](../../computations/alpha/alpha-em-qou-d0g8-ten-orbit-reason-probe.witness.json)

---

## 1. The Conceptual Reason (Why NO Walk of Length $L \le 7$ Can Flip Sign)

PR `#21757` established via exhaustive exact integer search over 113,600 walks that all `12,560 / 12,560` closed non-backtracking walks on $A_4^*$ of lengths $L \in \{4, 5, 6, 7\}$ carry strictly negative Clifford trace ($\operatorname{tr} < 0$, hence strictly positive fermion loop weight $w_\gamma > 0$), with the first positive trace appearing at $L = 8$.

This audit replaces the brute-force enumeration with a **transparent three-layer proof with a reason**, kernel-verified in Lean `v4.35.0`:

### Layer 1: Exact $A_4^*$ Lattice Homology ($L = 5|k| + 2P$) & Double-Winding Obstruction (`§1`)
Because the 5 unit vectors $e_0, \dots, e_4$ of $A_4^*$ satisfy the unique minimal linear relation $\sum_{a=0}^4 e_a = 0$, every closed walk has constant net displacement $n_a^+ - n_a^- = k \in \mathbb{Z}$ (the pentagon winding number) across all 5 axes, and its length decomposes exactly as (`a4star_closed_walk_length_decomp`):
$$L = 5|k| + 2P, \qquad P = \sum_{a=0}^4 \min(n_a^+, n_a^-) \ge 0.$$
Consequently (`no_closed_walk_L1_or_L3`, `homology_classification_le7`, `min_double_winding_length_eight`):
- **$L = 1, 3$:** impossible ($5|k| + 2P \notin \{1, 3\}$).
- **$L = 2$:** forces $(k, P) = (0, 1)$ (adjacent backtrack annihilated by $P_{+a} P_{-a} = 0$).
- **$L \in \{4, 5, 6, 7\}$:** forces $(|k|, P) \in \{(0, 2), (1, 0), (0, 3), (1, 1)\}$. Every closed non-backtracking loop on $A_4^*$ has length $\ge 4$, so **no walk of length $L \le 7$ can decompose into two closed loops** (minimum double-winding length is $4 + 4 = 8$).

### Layer 2: Exact Collapse from 12,560 Walks to Just TEN (`10`) Canonical Orbits (`§2`–`§3`)
Under exact $S_5 \times \mathbb{Z}_2$ Weyl symmetry of $A_4^*$, dihedral trace cyclicity/reversal $D_{2L}$, and projector idempotence $P_d^2 = P_d$ (`clA4_proj_idempotent_all_basis`), all **12,560** closed non-backtracking walks of length $L \le 7$ collapse to **exactly 10 canonical reduced orbits**, all kernel-evaluated inside Lean `v4.35.0`'s exact integer 16-component Clifford algebra `Cl16` (`clA4_anticomm_all_basis`, `ten_canonical_orbits_exact_values`, `ten_canonical_orbits_all_strictly_negative`):

| Orbit | Homology Type | Reduced Word ($K$) | Multiplicity ($L$) | Exact $\operatorname{tr}$ | Spin-1/2 Holonomy $\phi/2$ | $\cos(\phi/2)$ |
|---|---|---|---:|---:|---:|---:|
| **O1** | Planar rhombus ($P=2$) | `[+0,+1,-0,-1]` ($K=4$) | 80 ($L=4$), 240 ($L=6$) | $-15/32$ | $180.00^\circ$ | $-1.0000$ |
| **O2** | Simplex pentagon ($|k|=1$) | `[+0,+1,+2,+3,+4]` ($K=5$) | 240 ($L=5$) | $-19/128$ | $149.53^\circ$ | $-0.8619$ |
| **O3** | 3-axis ($P=3$, type A) | `[+0,+1,+2,-0,-2,-1]` ($K=6$) | 720 ($L=6$) | $-35/256$ | $141.06^\circ$ | $-7/9$ |
| **O4** | 3-axis ($P=3$, type B) | `[+0,+1,-0,+2,-1,-2]` ($K=6$) | 720 ($L=6$) | $-75/256$ | $180.00^\circ$ | $-1.0000$ |
| **O5** | 3-axis ($P=3$, type C) | `[+0,+1,+2,-0,-1,-2]` ($K=6$) | 360 ($L=6$) | $-45/256$ | $180.00^\circ$ | $-1.0000$ |
| **O6** | 3-axis ($P=3$, type D) | `[+0,-1,+2,-0,+1,-2]` ($K=6$) | 120 ($L=6$) | $-125/256$ | $180.00^\circ$ | $-1.0000$ |
| **O7** | Pentagon+pair idemp. A | `[+0,+1,+2,+3,+4,-1]` ($K=6$) | 3,360 ($L=7$) | $-55/512$ | $127.67^\circ$ | $-11/18$ |
| **O8** | Pentagon+pair idemp. B | `[+0,+1,+2,+3,+4,-2]` ($K=6$) | 1,680 ($L=7$) | $-5/32$ | $152.73^\circ$ | $-8/9$ |
| **O9** | Pentagon+pair sandwich | `[+0,+1,+0,+2,+3,-0,+4]` ($K=7$) | 3,360 ($L=7$) | $-15/256 = \frac{3}{8}(-\frac{5}{32})$ | $122.98^\circ$ | $-0.5443$ |
| **O10** | Pentagon+pair separated | `[+0,+1,+2,+0,+3,-0,+4]` ($K=7$) | 1,680 ($L=7$) | $-5/512$ | **$95.21^\circ$** | $-0.0907$ |
| *L=8 flip* | Double-wound rhombus | `[+0,+1,-0,-1]^2` ($K=8$) | (double loop) | **$+225/2048$** | **$0.00^\circ$** | **$+1.0000$** |
| *L=8 flip* | Maximal figure-8 `W8` | `[+0,+0,-4,-0,+4,+4,-0,-4]` ($K=8$) | (double loop) | **$+75/256$** | **$0.00^\circ$** | **$+1.0000$** |

### Layer 3: The Spin-1/2 Geometric Holonomy Reason
For every closed walk $M = P_{d_K}\cdots P_{d_1}$, the two nonzero spinor eigenvalues form a conjugate pair $r e^{\pm i\phi/2}$ with exact modulus $r = \prod_{j=1}^K \sqrt{(1 + e_{d_{j+1}}\cdot e_{d_j})/2}$ (from exact Gram multiplicativity, PR `#21766`), so $\operatorname{tr}(M) = 2 r \cos(\phi/2)$.
- Every single-loop orbit ($L \le 7$) accumulates spinor holonomy half-angle $\phi/2 \in [95.21^\circ, 180^\circ]$ — **strictly past $90^\circ$** ($\cos(\phi/2) < 0$), with Orbit 9 explicitly collapsing by the corner sandwich `P_0 P_1 P_0 = (3/8) P_0` (`orbit9_corner_sandwich_exact`).
- At **$L = 8$**, 4 balanced pairs first allow a **$4\pi$ spinor double-winding** (`first_positive_traces_at_L8_double_winding`), wrapping $\phi/2$ cleanly to $360^\circ \equiv 0^\circ$ ($\cos(\phi/2) = +1 > 0$) and flipping the fermion loop weight negative!

---

## Literature

- K. G. Wilson, *Confinement of quarks*, Phys. Rev. D **10**, 2445–2459 (1974) — Wilson-fermion hop projectors $P_{\pm e} = (1 \pm e\cdot\gamma)/2$ and spinor loop traces.
- M. V. Berry, *Quantal phase factors accompanying adiabatic changes*, Proc. R. Soc. Lond. A **392**, 45–57 (1984) — spin-1/2 holonomy factor $-1$ per $2\pi$ loop vs $+1$ per $4\pi$ double-winding.
- J. H. Conway and N. J. A. Sloane, *Sphere Packings, Lattices and Groups*, Springer (1999) — $A_4^*$ Voronoi/root lattice geometry and $S_5 \times \mathbb{Z}_2$ automorphism group.
- QOU internal lineage: PR `#21757` (`SpinHalfDressedCeilingAndA4StarBridge.lean`), PR `#21766` (`SpinHalfAllOrdersOperatorTailBridge.lean`, exact walk Gram multiplicativity), and bean `qou-d0g8`.
