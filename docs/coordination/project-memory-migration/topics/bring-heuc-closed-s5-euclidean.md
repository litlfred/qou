---
name: bring-heuc-closed-s5-euclidean
description: 2026-12-03 PR #11138 — S5 has no Euclidean generating vector (Lean, sorry-free); S5 genus ≥4 now needs only Riemann-existence monodromy (qou-gu23)
metadata:
  type: project
  modified: 2026-12-03T22:31:37.833Z
---
PR litlfred/qou#11138 (issue #11137), thread "Close the Bring surface gaps", opened 2026-12-03.

- `QOU/BringsSurface/S5EuclideanSignatures.lean`: `no_euclidean_generating_vector` covers all four Euclidean signatures, proved via commuting squares in the (2,2,2,2) subgroup. `s5_least_genus_four_of_monodromy` replaces the hypothesis hEuc with hMono.
- With S5 acting on the base, G3 (H¹ irreducibility) is no longer needed for genus 4.
- Three owner cards are pending (JSON in /mnt/project-files/bring-gaps/):
  - G2: recommend naming the S5 base symmetry as a choice.
  - G3: recommend dropping it from the chain and keeping it open.
  - gu23: recommend proving it for map surfaces (map-first).

See [[bring-m1b-m3-proposal-vet]], [[bring-genus-four-lean]].
