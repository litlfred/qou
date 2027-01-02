# Quantum pressure with only two braids (option P)

Owner, verbatim (relayed by swarm manager #2, 2027-01-02): *"check quntum pressure with only two braids... simple ones"*. Context given by the manager: the conductance of the vacuum is what the coupling α lacks.

## 1. Rules, fixed before the algebra

- **R1. Corpus first.** What the pages already prove is cited, not redone. On main:
  - `prop:discrete-quantum-pressure` (pressure Q_A = −(Δa)_A / a_A; part (e) on a fusion graph gives Q_A = deg A − d_X; part (f) the sl₂ half-line);
  - `prop:aether-shunt-forced` (the ground conductance is forced, m² = d_X − deg A; part (d) the response 1/(q − 1) at the unit object; part (f) the strand V_k of sl₂, m² = [k+1]_q − (k+1));
  - `prop:field-sum-quantum-pressure`, `prop:interacting-quantum-pressure` (d) (one added site: s·x_v = J_v − b·φ);
  - `rem:braided-monodromy-pressure` (P(u) = u + u⁻¹ − 2 and P(σ²) = h² from the Hecke relation);
  - `prop:ym-two-strand-quantum-pressure-gap` (h² = P(P + 4) for the scalar P = [2]_q − 2).
- **R2. Lean over a commutative ring, with no division.** A unit is written as a pair u, u' with u·u' = 1. No field, no fraction.
- **R3. The dimension of the line is not fixed by the pages.** `def:strand-degree` defines a line as an invertible object; its dimension is not given there. Every statement about the line is made for any unit λ = d_L, and then for λ = 1, the case the manager computed.
- **R4. No measured number.** No comparison with α or with 137 unless question (a) yields a ratio that the pages force. If it does not, no number is compared.
- **R5. A step on a fusion graph is a step in charge, not in space** (as `prop:aether-shunt-forced` says).
- **R6. No page text.** Note, script and Lean only.
