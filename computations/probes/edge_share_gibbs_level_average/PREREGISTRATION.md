# Preregistration: Gibbs level-average reading of the edge share (written before any number is computed)

Scope (a)/(b) as stated. mpmath only, no empirical input; AME2020 is the comparison side only. Same 2542-nucleus set, cached shell, Coulomb and proton pin as `ladder_plus_one_cell_edge_share` (arm L1 must reproduce mean 2.906 %, weighted 2.139 %).

## Reading under test (vertex-average / Gibbs reading)
A handed edge in the star of t tetrahedra carries the expectation of the Markov weight z_D^K, K uniform on the levels the quantum trace admits: K in {1, ..., min(t, m)}. The admitted depth m is the number of rows of the Wedderburn blocks that survive convention D: the D trace annihilates every shape with a third row (corpus theorem `ocneanuWeight_conventionD_eq_zero_of_three_rows`, y_(1^3)=0), so m = 2. Hence
share(t) = z_D for t <= 1 (one level), and (z_D + z_D^2)/2 for t >= 2.
Two things are NOT derived by this: that the level K is uniform (the Gibbs assumption), and that the number of levels met equals the cell count t. They are the stated premises.

## Arms (0 free parameters, split of each nucleus's unshared edge sum by t_e = tetrahedra containing the edge)
P production 1/2. L1 (z_D if t_e<=1 else 1/2). G2 the reading above. Decoys, all fixed before running, all with the same switch at t_e=2:
D1 bulk 1/[2]_q (=0.4973); D2 bulk p_- = 1/(q^2+1); D3 depth m=3: mean(z, z^2, z^3) for t>=3, mean(z,z^2) at t=2, z at t=1 (a cap that the D trace forbids); D4 depth-unbounded: mean_{k=1..t} z^k for every t; D5 bulk z_D^{3/2}-type decoy: sqrt(z_D) *z_D = z_D^{3/2}; D6 bulk (z+1)/... fixed as (1+z_D)/3.
Metrics: mean |error| %, weighted sum|dB|/sum B, by class all / light A<=20 / medium / heavy A>=60, and 4He.

## Predictions and stop rule
Q1 G2 changes L1 by under 0.3 points mean (bulk 0.4940 vs 0.5). Q2 D3 and D4 are worse than G2 on all-nuclei mean and weighted (depth 2 is preferred over 3 and unbounded). Q3 G2 is not worse than every one of D1, D2, D5, D6. If Q2 fails the depth-2 rationale gets no support from the table and is reported as such. Whatever the outcome: Conditional only if a compiled Lean class (no instance) carries it, never Derived; no rebaseline; the table gain of the one-cell jump is not new evidence for the reading, since it was already in L1.

## Amendment (written after the bucket run, before any error was computed)
The edge split shows only t_e in {0,1,2} exist in the 2542-nucleus table (sums MeV: t=0 1.35e5, t=1 1.075e6, t=2 1.972e6). So depth 3 (D3) and the unbounded mean (D4) coincide with G2 on this table, and Q2 is untestable here: the table cannot separate depth 2 from depth 3. This is recorded as a limitation, and the depth-2 premise rests on the y_(1^3)=0 theorem alone, not on the table.

Post-hoc decoy D7 (added after seeing G2, labelled as such): Boltzmann weights p_k proportional to z_D^k on k in {1,2} give share z_D at every t (a mixture weighted by z^k returns z).
