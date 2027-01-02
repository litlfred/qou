The directed poset below summarises the proved inter-rung arrows (solid), cross-rung structural feedback arrows (dashed), and localized classical bridge walls across [the six-rung obstruction hierarchy](#rem:six-rung-obstruction-hierarchy):

```mermaid
flowchart TD
  R0["Rung 0 (Causal & Logical Apex): Writhe B_n -> Z loop-freeness;
  finite-stage Tarski decidability; Stage N+1 proves Con(Stage N);
  Lawvere counter-intent -> degree-0 horizon Gamma(H, A_0) = 0 & lacunary q-series"]

  R1A["Rung 1a (Collatz on S(q) = Z[q, q^-1]):
  Proved: Level-2 Kummer 2 | chi(-6) cleared; Laurent cycle classification;
  Eisenstein norm 1 + 6k + 12k^2 >= 19 blocks chained odd preimages
  WALL: v_[2] vanishes on q-odd D_inf + classical q = 1 Steiner band 2^k ~ 3^m"]

  R1B["Rung 1b (P vs NP on H_n(q)):
  Proved on HH_0 = A/[A,A]: cyclic traces & witness birthdays blind to [A,A];
  exponential transseries 3^(3n) >> n^k tree-bandwidth bound; all-rank TL Schur drop
  WALL on HH^1(H_n(zeta)): Toda/Valiant counting-transfer barrier + cost identification"]

  R2A["Rung 2a (Riemann Hypothesis over Z_hat & R):
  Proved: B_3 -> SL_2(Z) kernel <Delta^4>; SL_2(Z_hat) divided powers; Tate Z/NZ Fourier;
  finite H^1 = 0 -> integral Kummer lim^1 = Z_p/Z_(p) & H^1(Gamma_4, Q) = Q^8; H^0 vs H^1 split
  WALL: Archimedean Gaussian self-duality & Weil fibre-functor polarisation positivity"]

  R2B["Rung 2b (Birch & Swinnerton-Dyer at s = 1):
  Proved: division-free comm-ring rank-0 carrier; Hom_C(1, E_q) = 0 by observability;
  Kummer torsion Z/n -> torsion-free rank vanishes identically
  WALL: Representation-fibre rank r_q = 0 vs arithmetic Galois Selmer torsors H^1(Q, E)"]

  R3A["Rung 3a (Yang-Mills Continuum):
  Proved on q(x) > 1 patches (n >= 2): Madelung pressure P(q(x)) > 0 derives
  2*Delta_q(x) = q(x)*h_q(x)*P(q(x)) > 0; Bogomolny c_2 = 0 flatness; simplicial 2-Stokes
  WALLS to Clay q = 1 on R^4 (all simple G): tower transport, physical q(x) > 1 & 16 doublers,
  Bichon coamenability (of SU_q(2) reconstructed from TL, not of TL), and Delta_q / hbar_q^2 -> 0 dimensional transmutation"]

  R3B["Rung 3b (q-Navier-Stokes Bridge, Main Monograph Ch 18):
  Proved: q(x) > 1 cutoff regularity; curve H^2(Sigma) = 0 vs surface Euler e(xi) = -6;
  unit-layer split nu_q = (q-1)/(2q) -> 0 (Euler) vs nu_phys = 1/(2q) -> 1/2 (NS); Leray L1-L5
  WALLS: Part A nonlinear triad enstrophy growth + Part B |V| ~ |y|^-1 not in L^3 single-point profile"]

  R0 -->|"Unbounded N -> inf discrete orbit reachability"| R1A
  R0 -->|"Clocked Sigma_2 polynomial-rate extraction"| R1B
  R1A -->|"PolyObservable => HaltsObserved on length-filtered systems"| R1B
  R1B -->|"Root-of-unity fibres zeta_N from (q;q)_n & HH^1(H_n(zeta_N))"| R2A
  R2A -->|"Central-point s = 1 evaluation of Bring H^1 factor L(E_50a1, s)^4"| R2B
  R2A -->|"Archimedean operator positivity & continuum scale limit"| R3A
  R3A <-->|"Shared G_m torsion & Madelung bulk quantum pressure P(q(x))"| R3B
  R1B -.->|"Shared length-filtered observation signature (word / circuit / vortex)"| R3B
  R3B -.->|"Galerkin finite-dim projections => rational Mittag-Leffler lim^1 (x) Q = 0"| R2A
```
