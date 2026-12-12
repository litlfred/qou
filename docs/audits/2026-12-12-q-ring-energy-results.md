# q-ring energy: results R1–R3 (2026-12-12)

Issue #12564; preregistration merged in #12565. Probe: `computations/qbeta/q_ring_energy_probe.py` (sympy exact, no measured values).

| Test | Result | Label |
|---|---|---|
| R1 classical limit | With the Tsallis q-log ln_q x = (x^(1−q) − 1)/(1−q), ln_q → ln as q → 1, so E_q → ½ρΓ²R(ln(8R/a) − κ). κ is not touched by q: it stays set by the core model. | Derived (algebra) |
| R2 pole | A q-log of this form has **no pole** at q = 1 (limit ln 24 at R/a = 3). Tying the cutoff to q, a_q = a(q−1)^p, gives only a log divergence, not a simple pole. A 1/(q−1) appears only if the c_q = 1/(q−1) prefactor is put on the whole bracket, which is a choice. So the ring log is **not** the source of E₀'s pole. | Derived (algebra) |
| R3 dimension | ρΓ²R has energy dimension iff [Γ] = L²/T. | Derived |
| R4 mass identity | No relation to m_e c_q² follows. Not attempted. | — |

**Reading:** the preregistered conjecture that 1/(q−1) could play the role of ln(8R/a) is **not supported**. Any such link is an extra choice (c_q prefactor), so it stays a Reading and no number changes. The classical constant κ and the Roberts–Grant value remain unverified against the sources.

## Literature check (owner uploaded arXiv cond-mat/9907224 and 1412.1917, 2026-12-12)

- cond-mat/9907224 (Vortex structures in dilute quantum fluids, p. 3, text before its Fig. 3) gives the ring **velocity** v = κ[ln(8R/a) − b]/4πR, with b = 0.25 for a classical fluid and b = 0.615 predicted for a dilute quantum fluid, citing P. H. Roberts and J. Grant, J. Phys. A 4, 55 (1971); its own fits give b = 0.615, 1.58, 2.00 for κ = 2π, 4π, 6π.
- So the Roberts–Grant number is a velocity constant b = 0.615, not an energy constant. For fixed core radius, v = dE/dP gives an energy constant b + 1 = 1.615, consistent with the earlier "−1.615" recollection; this relation is my algebra, not stated in the paper. Roberts–Grant itself was not read: the 0.615 is second-hand through this paper.
- The classical b = 0.25 matches the uniform-core value for fixed-volume core (energy constant 7/4 = b + 3/2); a hollow core, fixed a, gives b = 1, energy constant 2.
- 1412.1917 only reuses the same form (b = 0.615, 1.58, 2.00 in a figure caption); nothing new for the constant.
- Effect on R1: the core constant depends on the core model (classical, GP, multiply quantised), confirming it is not set by q. Unchanged conclusion.
