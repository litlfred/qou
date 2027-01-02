# Second-order bound and the ceiling in every direction: rules written before the run (2026-12-29)

Fields are taken in coordinates where the photon has covariance t times the identity, so a current J has size |J|² = 2Q_J and the response is a matrix H_t = <J Jᵀ>. V = log of the inverse determinant's inverse: V = -Σ w_J cos(J·A) + const, w_J read off by Fourier transform.

g = norm of Σ|w| JJᵀ, β = norm of Σ|w| |J|² JJᵀ, δ = norm of Σ|w| |J|⁴ JJᵀ.

**Test 1.** Claim, for t g < 1: every eigenvalue of H_t - H_0 - t H'_0 is at most t² (g³ + (5/2) g β + δ/8) / (1 - t g)² in size. Cases: spinless and spin 1/2 Wilson, open squares 2x2, 2x3, 2x4, 2x5, 3x3, m = 0.5 and 1.5 (spinless: m² = that number), t g = 0.05, 0.2, 0.5. One violation refutes the claim or the program.

**Test 2.** Ceiling for spin 1/2, H_t ≤ H_0 as matrices: smallest eigenvalue of H_0 - H_t and of -H'_0. Below -1e-10 times the norm of H_0 counts as a counterexample, to be confirmed with an independent computation. Lattices: 2x2 to 2x5, 3x3, 3x4 (two components), 2x2x2 (four components). m = 0.01, 0.1, 0.5, 1, 2; t = 0.1, 1, 5, 20. No case is dropped.

**Test 3** (added after Tests 1 and 2, before its own run). In Test 2 the smallest slope shrinks with the lattice, so the slope T = -H'_0 = ½ Σ w |J|² JJᵀ + H_0² is computed on larger open boxes from fermion propagators: T = -½ Δ Hess V + (Hess V)², the Laplacian by a five-point difference in each photon direction. It must reproduce the Test 2 slopes on 3x3 to 1e-5. Boxes: squares 4, 6, 8, 10, 12; cubes 3, 4; four dimensions 2 and 3. m = 0.01, 0.1, 0.5, 2. An eigenvalue below -1e-6 times the norm of H_0 is a counterexample to the ceiling at small t.

**Test 4** (written before its run). Split: H_t = D_t + rest, D_t = Σ w_J J Jᵀ exp(-t|J|²/2), each loop damped by its own photon only. Claim, for s = t g < 1: every eigenvalue of H_t - D_t is at most 3 s g/(1-s) in size; for spinless strands it lies between -s g/(1-s) and 2 s g. Same lattices, masses and s as Test 1. One violation refutes the claim or the program.
At q0 (numbers only): the ratio of D_t to X in the long-wave limit, from the walks of `q0_numbers.py`.

**Test 4b** (added after Test 4, before its run). In Test 4 the couplings t = s/g are so large on small lattices that both sides are nearly zero, so it says little. The same claim with s = 0.0005, 0.002, 0.01, where t is of order one. Same pass rule.

**Test 5** (written before its run). Spin 1/2 at small mass, constants taken as suprema over fields and not as sums over loops: G = sup_A ‖Hess V(A)‖, B = sup_A trace norm of the second derivative of A -> b·Hess V(A) b. Claim for s = t G < 1, e = s/(2(1-s)): |P - D_t| ≤ t e (1 + e/2) B + s G/(1-s). Suprema read off on the Fourier grid (lower estimates of the true ones, so a pass is only a consistency check, and a failure would first be rechecked on a finer grid). Open squares 2x2 to 2x4, m = 0.02, 0.1, 0.3, s = 0.01, 0.1, 0.5, b = the eigenvectors of H_0 with largest and smallest eigenvalue. Sites 2x2 to 2x4, grid 64, 48, 32.
