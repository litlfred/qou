# Face port sharing: do production's faces fit in a nucleon's six ports?

2026-12-27. Bean qou-6ldx. Owner card 12:05Z, option "Cite it and test face port
sharing". Probe `computations/probes/face_port_sharing/` (preregistered, commit
d6887bc1c9). Lean `QOU/Nuclear/FacePortSharing.lean`.

## Literature

Counting triangles in graphs of bounded degree is standard extremal graph theory: a
vertex of degree `d` lies in at most `C(d, 2)` triangles, and double counting gives
`3T ≤ Σ C(d_v, 2)` (see e.g. Bollobás, *Extremal Graph Theory*, 1978, ch. VI). The bound
used here is the case `d ≤ 3`. The port model and the per-bond budget of three are this
corpus's (`NeutralBondBudget.lean`, PR 20629).

## Question

A nucleon has six ports. Bonds that are neutral on their own use two ports at each end,
so at most three bonds are occupied. A face (oriented triangle) is neutral as a cycle and
uses one strand in and one out at each corner. Two readings:

- R1, separate ports: faces need ports beyond the bond pairs. With three occupied bonds,
  none are left.
- R2, shared ports: a face is carried exactly when its three bonds are occupied.

## Result

Lean (sorry-free, axioms propext, Classical.choice, Quot.sound):
`card_triangles_le_card`: a graph of maximum degree three has at most as many triangles
as vertices. So under R2 a nucleus of A nucleons carries at most A faces.

Probe (exact integers; face mass an exact sum of cube roots, compared exactly):

| nucleus | production face mass | `T_max` under R2 | ratio |
|---|---:|---:|---:|
| ⁴He | 4 | 4 | 1.000 |
| ⁸Be | 8.83 | 5 | 1.77 |
| ¹²C | 14.17 | 8 | 1.77 |
| ¹⁶O | 20.44 | 9 | 2.27 |
| ²⁰Ne | 26.02 | 14 | 1.86 |
| ⁴⁰Ca | 58.29 | 40 | 1.46 |

R1 carries no face at any nucleus, which contradicts production's ⁴He face term. R2
carries exactly production's ⁴He faces. From ⁸Be on, production's face mass exceeds the
most R2 allows by 1.46 to 2.27 times. The excess tracks how well the cluster packs into
disjoint tetrahedra, not A, so the preregistered "ratio grows toward 2" failed.

## Scope

Scope (a). Production's face term is consistent with shared ports at ⁴He and is not
explained by shared ports beyond it. Which reading the strand dynamics selects, and
whether production's per-corner share `3/eff` should be replaced by an R2 carrying rule,
is open. Nothing is wired. `conj:three-strand-port-cap` is unchanged by this result.
