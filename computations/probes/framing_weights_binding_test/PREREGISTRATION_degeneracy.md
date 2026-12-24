# Pauli-ladder degeneracy g on the 2542-nucleus table (written before the run; scope a)
Source: audit 2026-12-06-classical-vs-quantum-scale-factor-audit (PR 12417): eps_F ~ g^(-2/3) at fixed density (kF^3 = 6 pi^2 rho/g), so the ladder spacing d = 8 eps_F/(3A) scales by (4/g)^(2/3). Only that scaling is varied; all else production. Real ladder imported from pauli_ladder_conditional (needs python-flint and PYTHONPATH).
Arms: g = 4 (control, production), g = [2]^2 (factor 0.99278), g = 2[2] (factor 0.99638, a mixed variant), nothing else.
Predictions: P1 control equals the copied-ladder control (mean 3.4319, weighted 1.9745) to 4 digits. P2 mean error moves by less than 0.1 pt for both arms. P3 max relative mass shift < 1e-4. P4 sign of the move: the ladder lowers B, so a smaller d raises B; the signed mean error (-2.67 %) moves toward zero.

## Results (framing-degeneracy.witness.json; real ladder imported)
Mean|err|%, weighted|err|%, signed mean %, max relative mass shift:
- g=4: 3.4319, 1.9745, -2.669 (equals the copied-ladder control: P1 held)
- g=[2]^2: 3.4041, 1.9597, -2.629, 9.0e-5 (-0.028 pt mean, -0.015 pt weighted)
- g=2[2]: 3.4180, 1.9671, -2.649, 4.5e-5
P2, P3, P4 held. The move is real but about 0.8 percent of the error, far below the a_kin 45 percent flag; a derived g would be bar-symmetric (quantum dimension) so this is a candidate Conditional row only if the owner wants a 0.03-pt change.
