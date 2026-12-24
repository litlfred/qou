# Results: bulk and surface energy of the TL chain at q0 (2026-12-03)

Run: `python3 computations/probes/xxz_open_chain_bulk_surface/xxz_open_chain_bulk_surface_probe.py`
(118 s, mpmath 40 digits). Witness: `xxz-open-chain-bulk-surface.witness.json`.
Preregistration (committed before the run): `PREREGISTRATION.md`.

| Expectation | Outcome |
|---|---|
| E1 ground state in the lowest-through-line module | Held: full-space E_0 equals the module value for n = 2..8 (differences below 1.3e-39). |
| E2 bulk step approaches the closed form f_bulk = -1.3906296115... | Held: relative deviation -1.46e-2 at n = 4, -1.61e-3 at n = 12, alternating with parity, power-law (critical-like) as expected from the ~1e-21 gap. |
| E3 surface term exists and is positive | Held: E_0(n) - n f_bulk is 0.849 (n = 12) and 0.985 (n = 11); crude 1/n extrapolation 0.872 (even) and 0.898 (odd). Not compared with a closed form. |
| E4 binding ratios about 1 : 2 : 3, far from AME | Held: B(A) = A E_0(3) - E_0(3A) gives B(2) = 1.4935, B(3) = 2.4788, B(4) = 3.7947 (chain units), ratios 1 : 1.660 : 2.541 against AME2020 1 : 3.818 : 12.744. |

## Verdict
Scope (a): the joined-chain ground energy of `-sum e_i`, used alone as nuclear
energy, gives a positive binding with no free parameter, but it grows only
linearly in A - 1 (B(A) -> (A - 1) s(3) up to surface terms), so it misses the
light-nuclei ratios by 2.3x at 3H and 5.0x at 4He. This is the same
pairwise-like shape the corpus already caps (log-additive face gluing gives
B(4He)/B(2H) <= 6). It is not a structural exclusion: the chain energy is a
proved-identity object and could be one term of a closure.

What the probe adds: the corpus now has the bulk energy per strand of the TL
chain at q0 checked against the exact XXZ closed form to 1.6e-3 at n = 12, and
a positive surface term of about 0.85-0.90 chain units.
