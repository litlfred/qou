# Pre-registration: what the axial pair operator does in each spin/isospin channel of a strand pair

Written 2026-12-05 before `pair_channel_probe.py` was run.

Vertex-rule assertion (stated to be tested, not assumed): "the weak vertex acts on a strand pair through the
axial pair operator A₂ = Σ_{i=1,2} σ_z^(i) τ₃^(i), and the singlet channel of the pair is a fraction 1/[2]² of
the q-trace weight, so the vertex couples to the triplet fraction d = [3]/[2]²."

Predictions:
- P1: A₂ diagonal element in the (spin 0, iso 0) pair channel is 0, at q = 1 and q₀ (the operator maps it to a
  triplet state).
- P2: A₂ is non-zero diagonal only in channels with spin 1; in the (1,1) m=0 channel it is 0 on the neutral
  combinations and non-zero on charged ones; so the channel weights alone do not give the element: the pair
  operator is not a function of the triplet weight d.
- P3: therefore d = [3]/([3]+1) is a weight of the pair state in the q-trace, and is a prefactor on g_A only if the
  state of every pair is the q-trace state; the proton is not (its pair states are fixed by the q-CG proton).
No measured value enters. Negative results are recorded as negative.
