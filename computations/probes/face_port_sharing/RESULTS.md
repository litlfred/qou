# Results: face port sharing (bean qou-6ldx)

Preregistered in `PREREGISTRATION.md` (commit d6887bc1c9) before `probe.py` existed.
Run: `PYTHONPATH=computations:tools/qou-substrate/python python3 computations/probes/face_port_sharing/probe.py`.
Output in `results.json`.

| nucleus | triangles | face mass (production) | `T_max` (R2) | ratio | R1 faces |
|---|---:|---:|---:|---:|---:|
| ²H | 0 | 0 | 0 | — | 0 |
| ⁴He | 4 | 4 | 4 | 1.000 | 0 |
| ⁸Be | 14 | 8.8257 | 5 | 1.765 | 0 |
| ¹²C | 27 | 14.1712 | 8 | 1.771 | 0 |
| ¹⁶O | 44 | 20.4369 | 9 | 2.271 | 0 |
| ²⁰Ne | 60 | 26.0202 | 14 | 1.859 | 0 |
| ⁴⁰Ca | 156 | 58.2881 | 40 | 1.457 | 0 |

All triangles are mixed (both species) at N = Z, so the all-face and mixed-face columns
agree.

`T_max` is exact. In a graph of maximum degree three a vertex in two triangles is the
centre of a diamond or lies in a `K₄`, and the remaining vertices of a lone triangle or a
diamond tip have one free bond, too few for another triangle; so the triangles sit in
vertex-disjoint `K₄`s (4), diamonds (2) and lone triangles (1), and `probe.py` searches
those packings exhaustively. Lean proves the bound `T_max ≤ A` it prunes with
(`FacePortSharing.card_triangles_le_card`); the piece classification is argued here and
in the probe docstring, not formalised.

## Predictions

- **P1 (²H) passes.**
- **P2 (⁴He) passes.** Face mass 4 = `T_max` = A. The shared-port reading R2 carries
  exactly production's four faces; the separate-port reading R1 carries none.
- **P3 splits.** Its first half passes: at every A ≥ 8 production's face mass is above
  `T_max`, by 1.46 to 2.27 times. Its second half fails: the ratio does not grow toward 2.
  It overshoots at ¹⁶O (2.27, where only two disjoint tetrahedra fit) and falls at ⁴⁰Ca
  (1.46, where ten disjoint tetrahedra cover all forty sites). The ratio follows how well
  the cluster packs into tetrahedra, not A.

## What it says (scope a)

Under the per-bond neutral port count, only the shared-port reading leaves room for any
face, and at ⁴He it matches production exactly. From ⁸Be on, production counts 1.5 to 2.3
times more faces, in port units, than any placement of at most three bonds per nucleon
can carry. This does not say production is wrong: it says production's face term is not
explained by edges and faces sharing the same six ports. Nothing is wired.
