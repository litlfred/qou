# Deriving the Tait-edge weight (Option 2)

Probe: `computations/probes/tait_edge_weight_probe.py` (exact Laurent polynomials; oracle = independent Temperley-Lieb state sum on the braid word).

## Literature first
Kauffman 1987/89 (bracket state sum); Thistlethwaite 1988 (bracket of a link = Tutte/Potts polynomial of its Tait graph); Goeritz 1933 (signed Laplacian, determinant of a link); Fortuin-Kasteleyn (Potts). The statement below is the Thistlethwaite/FK correspondence checked on the corpus's own Tait graphs (`TaitGraphTower.taitEdges`). It is not new mathematics; what is new here is that the corpus dictionary is no longer "chosen".

## Assertions and results
- T1 (derived weight): with Q = d^2, d = -A^2 - A^-2, the Potts sum with edge weight v_e = d·A^{2 s_e} equals d^{|V|+1} times the Kauffman bracket of the closed braid, up to a unit monomial. Holds for the figure-eight word (σ0σ1⁻¹)² and the Borromean word (σ0σ1⁻¹)³ against the independent TL oracle. With q = A²: v_e = d·q^{s_e} = -q^{s_e}(q + q⁻¹). The weight comes from the two smoothings A^{±1} of one crossing, not from a choice.
- T2: the unit-weight signed Goeritz tree count is 5 (figure-eight) and 16 (Borromean), matching the Lean determinants.
- T3 (why Laplacian weight s): at q = A² = i we get d = 0 (Q = 0, the spanning-tree limit of the Potts model). There v_e/d = q^{s} = i·s, so the tree sum is i^{|V|-1}·Σ_T Π s_e, the signed Goeritz determinant. |bracket(e^{iπ/4})| = 5 and 16.

## Scope and negatives
- The electrical (conductance) reading of the weight is exact only at q = i. For generic q the weight -q^s[2] is a Potts coupling, not a positive conductance (sign is negative for real q > 0). A real-q response matrix therefore needs the Potts/Tutte structure, not a plain Laplacian.
- Convention step open: identifying the Hecke σ (eigenvalues q, -q⁻¹) with the bracket needs q = A² up to inversion/sign; not proved here.
- No empirical data used. Sign test: both ±s conventions pass (mirror symmetry), so orientation is not fixed by this check.
- Lean: not in this PR. precision-gates not run.
