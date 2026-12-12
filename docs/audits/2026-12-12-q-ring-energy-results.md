# q-ring energy: results R1–R3 (2026-12-12)

Issue #12564; preregistration merged in #12565. Probe: `computations/qbeta/q_ring_energy_probe.py` (sympy exact, no measured values).

| Test | Result | Label |
|---|---|---|
| R1 classical limit | With the Tsallis q-log ln_q x = (x^(1−q) − 1)/(1−q), ln_q → ln as q → 1, so E_q → ½ρΓ²R(ln(8R/a) − κ). κ is not touched by q: it stays set by the core model. | Derived (algebra) |
| R2 pole | A q-log of this form has **no pole** at q = 1 (limit ln 24 at R/a = 3). Tying the cutoff to q, a_q = a(q−1)^p, gives only a log divergence, not a simple pole. A 1/(q−1) appears only if the c_q = 1/(q−1) prefactor is put on the whole bracket, which is a choice. So the ring log is **not** the source of E₀'s pole. | Derived (algebra) |
| R3 dimension | ρΓ²R has energy dimension iff [Γ] = L²/T. | Derived |
| R4 mass identity | No relation to m_e c_q² follows. Not attempted. | — |

**Reading:** the preregistered conjecture that 1/(q−1) could play the role of ln(8R/a) is **not supported**. Any such link is an extra choice (c_q prefactor), so it stays a Reading and no number changes. The classical constant κ and the Roberts–Grant value remain unverified against the sources.
