# Deriving the edge weights, preregistered (analysis; one literature input)
Steps and criterion (a weight is DERIVED only if it follows from a corpus statement plus a stated mathematical fact, with no value chosen to match data):
1 Coulomb edge weight: unit-weight nearest-neighbour Laplacian L on the fcc lattice (12 A3 neighbours, second moment gives L -> -2 d^2 laplacian, d = nn distance), potential V = -g G with G = L^-1. Literature input: Watson integral W_fcc = 1.34466 (Joyce 1998), G(0) = W/12. Expect: G(r) -> 1/(8 pi d^2 r), coupling g fixed by large-r matching to -Z alpha / r, finite on-site value corresponding to a core radius rho = 1/(8 pi G(0)) d about 0.355 d.
2 p.A coupling from `QOU/StandardModel/LeptonPhotonResponse.lean`: expect the file to state the response is affine and NOT normalised (charge channel open).
3 Spacing: corpus `observations/site-packed-charge.md` conjecture d = (3/2) lambdabar_pi; expect the continuum-limit error d / (a_B / Z) to be below 1e-3 for C VI, making h -> 0 harmless, but the chain mass in these units not equal to m_e.
4 Cutoff: K = m_e c^2 is CAL-1 (input); the relativistic matching constant (5/6 - 1/5) needs a relativistic electron propagator, absent.
Prediction: free choices fall from five to three (p.A normalisation, matching constant, vertex count), and the numbers for C VI and O VIII do not change.
