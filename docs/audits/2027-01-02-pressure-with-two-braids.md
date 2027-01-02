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

## 2. Results

All identities below are exact. They are checked by `docs/audits/scripts/pressure_two_braids_check.py` (sympy, 34/34) and proved in `QOU/FluidDynamics/PressureTwoBraids.lean` over a commutative ring without division: 21 theorems, no `sorry`, axioms at most `propext`, `Classical.choice`, `Quot.sound`. A unit u is written with its inverse u'.

**1. One crossing depends on the state; a full turn does not.** On the two eigenvalues q and −q⁻¹ of a crossing:
- q·P(q) = (q − 1)² and q·P(−q⁻¹) = −(q + 1)², which differ by 2(q² + 1)/q (`crossing_symmetric`, `crossing_antisymmetric`, `crossing_states_differ`);
- a full turn gives (q − q⁻¹)² = h² on both (`full_turn_symmetric`, `full_turn_antisymmetric`);
- P(1) = P(σσ⁻¹) = 0 (`P_one`).
That the full turn gives h² on every state, for a strand of any degree, is already item 2 of `rem:braided-monodromy-pressure`: it follows from the Hecke relation alone.

**2. Two charges meeting, u = q^{c′xy}.** For every unit u, P(u) = P(u⁻¹) and (u − u⁻¹)² = P(u)·(P(u) + 4) (`P_symm`, `sq_sub_eq`). Like and opposite charges (u and u⁻¹) have the same pressure, so P does not see the sign, and u − u⁻¹ is fixed by P only up to sign. The page `prop:ym-two-strand-quantum-pressure-gap` has the case u = q (its item 3); the identity holds for any unit.

**3. The forced ground conductance.** By `prop:aether-shunt-forced` (a), the shunt that makes the quantum-dimension amplitude source-free at a vertex is m² = d_X − deg A.
- *V and W.* Both shunts are on the page. Part (f): the strand V_k of sl₂ has bulk degree k + 1 and forced shunt [k+1]_q − (k+1). For V = V₁ that is [2] − 2 = (q − 1)²/q. The strand W of degree 3 is not V₂ of sl₂, although both give [3] − 3. For W the page's closing remark on the three-dimensional fundamental of sl₃ gives the forced shunt [3]_q − 3 = (q − q⁻¹)² = h², which is also the pressure of one full turn (item 1). V₂ of sl₂ has bulk degree 3 at every vertex n ≥ 2 and the same shunt. For a strand of dimension k this reads [k]_q − k. The page proves it for every V_k of sl₂ at every vertex deep enough, and for the sl₃ fundamental. It does not hold for the line (next item).
- *The line with its dual, X = L ⊕ L\*.* This is new. If no tensor power of L is trivial, the fusion graph is a chain over ℤ: L^n is joined to L^{n−1} and L^{n+1}. Every vertex has degree 2, including the unit object, because L ⊗ L\* is the unit. So there is no wall. With d_L = λ, the amplitude λⁿ obeys the fusion rule with d_X = λ + λ⁻¹ (`powZ_fusion`), and it is source-free at every vertex exactly for the shunt m² = P(λ) (`chain_source_free`, `chain_shunt_unique`). At λ = 1 the shunt is 0 (`line_shunt_zero`). Then the vacuum carries no source anywhere and no vertex leaks to ground. The amplitude is constant, so its Madelung pressure is 0.
- *The dimension of the line (R3).* The pages do not fix λ. If the dimensions are multiplicative and d_L = d_{L\*}, then λ² = 1. Over an integral domain this leaves λ = ±1, with shunt 0 or −4.
- *What the shunt depends on.* Part (a) of the page uses only the multiplicities N_{AB} and the dimensions d_A. So, **for given dimensions**, no condition on crossings changes the forced shunt. A crossing can fix a dimension: for the Hecke strand V, d = [2] comes from q, so its shunt [2] − 2 does depend on the crossing.

**4. Response to a unit charge.**
- *Unit object of the V-graph:* 1/(q − 1), `prop:aether-shunt-forced` (d).
- *Line with its dual, no shunt:* the profile 2g(n) = C − |n| answers a unit charge at 0 for every constant C (`noShunt_at_zero`, `noShunt_away`). On the chain over ℤ the response is not unique: without a shunt every C + b·n solves the equation with no source, so the response is fixed only up to C + b·n, with b = 0 if both sides are treated alike. Grounded at charge distance N + 1, C = N + 1, so the response at the charge is (N + 1)/2 (`grounded_response`). It grows without bound with the size of the graph.
- *A neutral pair*, +1 at 0 and −1 at charge distance m, has energy |m| for the kernel C − |x − y|, whatever C is (`dipole_energy`). That kernel looks the same from every site. A chain really grounded at distance M on both sides does not: there the energy of the pair is |m| − m²/(2M) (exact; for example 7/8 at M = 4, m = 1; script). So |m| is the limit of a large graph. The energy is finite, and it grows linearly with the distance in charge.
- *For comparison:* on the same chain over ℤ with the shunt P(λ), the response is c with c·(λ − λ⁻¹) = 1 (`shunted_at_zero`, `shunted_away`). At λ = q this is 1/h, against 1/(q − 1) on the half-line of V.

## 3. The two questions

**(a) A charge-squared term.** No page gives the fusion graph of the line a ground conductance that grows like n². Searched with `corpus_search` (seeds up to 200): "Casimir" (the hits are the Casimir effect between plates, `prop:casimir-epsilon-vacuum`, and the q-Casimir of U_q(su(2)), neither a term on a fusion graph), "ground conductance", "charge-squared", "electric term", "quantum rotor", "Villain" (none), "Kogut" (one library paper, no page), "lattice gauge" (`rem:lattice-qcd-from-qou`, a structural remark with no Hamiltonian). Also searched: the pages that mention "fusion graph", for "Casimir" and "twist".
- By item 3 the forced term is 0 for the line alone.
- *Binding V and W to L* (`def:bound-to-a-line`, used in axiom S1) does not give one. Binding is a condition on crossings (one scale s; a full turn of unlike strands is s²). By the last point of item 3, for given dimensions no condition on crossings changes the shunt. Binding V and W to L does not state a dimension for L, so it gives no shunt for the line here.
- A term of that size would have to be a new diagonal on the graph. One candidate: if L crosses itself by a unit c, the full turn of L^{⊗n} with itself is c^{2n²}, whose logarithm grows like n². Using it as a ground conductance would be a choice that no page makes, and its pressure P(c^{2n²}) does not grow like n².
- So (a) yields no forced ratio, and by R4 no number is compared.

**(b) Charge added and compensated.** The relevant part is `prop:interacting-quantum-pressure` (c): adding a charge a at y changes the pair energy by 2a·P_y + a²·G(y, y). Part (d) is for adding a site. On the line's chain with no shunt, 2G(x, y) = C − |x − y|.
- For the kernel 2G = C − |x − y|, one charge alone has energy G(0, 0) = C/2. It depends on the grounding and grows with the graph.
- Adding −1 at m changes the energy by −(C − |m|) + C/2. The total is |m|, and for this kernel C drops out. This agrees with `dipole_energy`.
- On a chain really grounded at distance M on both sides, G(m, m) = (M² − m²)/(2M) is not C/2, and the pair has energy |m| − m²/(2M), which tends to |m| for a large graph.
- So a compensated charge has a finite energy, linear in the distance in charge, and an uncompensated one has none.

## 4. What this does and does not say

- A step on these graphs is a step in charge (R5). "The line is not screened" means that nothing grounds the charge ladder of L. It does **not** mean that light has infinite range in space: these pages fix no spatial length (`prop:aether-shunt-forced`, last paragraph).
- The linear energy |m| of a neutral pair is a statement on the charge ladder, not a Coulomb law in space, and it must not be read as confinement in space. `prop:aether-shunt-forced` says so itself: "A hop of this network is one colour level, not a distance", and the proposition "fixes no spatial length".
- No number of α comes out of this.

| Question | Answer |
|---|---|
| pressure of one crossing | depends on the state: (q−1)²/q or −(q+1)²/q |
| pressure of a full turn | h² on every state (already on the page) |
| like vs opposite charges | same P; the sign is only in u − u⁻¹, and (u − u⁻¹)² = P(P+4) |
| forced shunt, V / W | [2] − 2, [3] − 3 = h² (already on the page) |
| forced shunt, L ⊕ L\* | P(d_L); 0 at d_L = 1; no wall, no source |
| response, line | fixed only up to C + b·n; grounded at distance N+1: (N+1)/2 |
| neutral pair on the line | energy \|m\| for the kernel C − \|x − y\|; \|m\| − m²/(2M) grounded at distance M |
| charge-squared term for the line | on no page; binding states no dimension for L, so it gives none; no ratio, no comparison |

## 5. Files

- `docs/audits/scripts/pressure_two_braids_check.py`: exact sympy checks, 34/34.
- `folio/quantum-observable-universe/lean/QOU/FluidDynamics/PressureTwoBraids.lean`: 21 theorems over a commutative ring, without division.
