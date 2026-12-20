# Lamb self-energy: why two vertices (preregistration)

2026-12-14, before any Lean or code for this step. Thread "Derive the three CAL fundamental
lengths". Owner card: "Two vertices from Schur complement" (then "try all").

## Setting
The atom plus field is graded by photon number n. The bare part H0 (Coulomb electron plus
free field) keeps n; the coupling V changes n by one, because the lepton response is affine
in the photon amplitude (`LeptonPhotonResponse.response_expand`) and the vertex weight is 1
(`LambVertexWeight.trace_electron_vertex`, PR 14282). The level shift of the 1s state with no
photon is the Schur complement of H = H0 + tV onto the n = 0 block (the Kron reduction of
the corpus, `MathlibExt/Electrical/KronSchur.lean`, read as an elimination over a ring).

## Statements to prove in Lean (ring-first, no division, no order)
S1 (parity). If an involution eps (eps^2 = 1) commutes with H0, anticommutes with V and fixes
the n = 0 projector P, then P (z - H0 - tV)^-1 P = P (z - H0 + tV)^-1 P. So the effective
n = 0 operator is even in t: no odd number of vertices contributes.
S2 (first order vanishes). P G0 V G0 P = -(P G0 V G0 P) for G0 commuting with eps.
S3 (one-photon truncation). With only the n = 0 and n = 1 blocks, the Schur complement is
a - t^2 (b m c): exactly degree two in t.

## Predictions
P1: S1, S2, S3 compile with axioms at most propext, Classical.choice, Quot.sound.
P2 (numerical check on a toy, exact rationals): a random 2 + 4 + 4 block ladder (n = 0, 1, 2)
over Q with t symbolic; the n = 0 Schur complement expanded to order t^6 has zero odd
coefficients, and its t^2 coefficient equals -b G1 c (second-order perturbation theory).
P3 (what this does NOT give): the overall constant 2 alpha / (3 pi), which is photon mode
counting (polarisation average 2/3, phase space alpha/pi), stays a standard input. Two
vertices give t^2, and t^2 is alpha only once the charge e^2 = alpha (4 pi in other units)
is identified; that identification is CAL-free but is not derived here.
