# Second-order bound and the ceiling in every direction: rules written before the run (2026-12-29)

Fields are taken in coordinates where the photon has covariance t times the identity, so a current J has size |J|² = 2Q_J and the response is a matrix H_t = <J Jᵀ>. V = log of the inverse determinant's inverse: V = -Σ w_J cos(J·A) + const, w_J read off by Fourier transform.

g = norm of Σ|w| JJᵀ, β = norm of Σ|w| |J|² JJᵀ, δ = norm of Σ|w| |J|⁴ JJᵀ.

**Test 1.** Claim, for t g < 1: every eigenvalue of H_t - H_0 - t H'_0 is at most t² (g³ + (5/2) g β + δ/8) / (1 - t g)² in size. Cases: spinless and spin 1/2 Wilson, open squares 2x2, 2x3, 2x4, 2x5, 3x3, m = 0.5 and 1.5 (spinless: m² = that number), t g = 0.05, 0.2, 0.5. One violation refutes the claim or the program.

**Test 2.** Ceiling for spin 1/2, H_t ≤ H_0 as matrices: smallest eigenvalue of H_0 - H_t and of -H'_0. Below -1e-10 times the norm of H_0 counts as a counterexample, to be confirmed with an independent computation. Lattices: 2x2 to 2x5, 3x3, 3x4 (two components), 2x2x2 (four components). m = 0.01, 0.1, 0.5, 1, 2; t = 0.1, 1, 5, 20. No case is dropped.

**Test 3** (added after Tests 1 and 2, before its own run). In Test 2 the smallest slope shrinks with the lattice, so the slope T = -H'_0 = ½ Σ w |J|² JJᵀ + H_0² is computed on larger open boxes from fermion propagators: T = -½ Δ Hess V + (Hess V)², the Laplacian by a five-point difference in each photon direction. It must reproduce the Test 2 slopes on 3x3 to 1e-5. Boxes: squares 4, 6, 8, 10, 12; cubes 3, 4; four dimensions 2 and 3. m = 0.01, 0.1, 0.5, 2. An eigenvalue below -1e-6 times the norm of H_0 is a counterexample to the ceiling at small t.
