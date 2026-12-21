# Preregistration: three routes to the pure number in the proton radius (scope a)

Written before the probe ran. Target r_p = 0.8409 fm, comparison only, used only to score hits. Hit: within 1%. Nothing wired.
Common: r = (length unit) x (pure number); q at the proton pin; P = q+1/q-2; hbar_q = 1-1/q.

Route 2 (gap radius, owner order first). r = sqrt(q/2)/sqrt(eps) * hbar c/(M c^2), eps = gap/M, as in the existing probes
(`computations/probes/energy_length_map/`; M = 1836.152673426 m_e). gap = u*g with
 u in {m_e/(q(q-1)), m_e, m_e/(-ln tau_e) [tau_e = q^3 (q^4+1)/(q^2+1)^2, the derived log unit as in qbeta_e0], m_e hbar_q^2/(q(q-1))};
 g in {ln(q^2+q^-2), 1/hbar_q^2, 1/P, q^2+q^-2, [3]_q, [4]_q/[2]_q, 1/hbar_q, [2]_q}.  4 x 8 = 32 formulas.
Route 3 (Stokes holonomy, integer steps). Unsigned holonomy gives q per crossing step (owner ruling 2026-12-03), so a closed loop of k steps carries q^k.
 r = u q^k, u in {hbar c/M, lambda-bar_pi, lambda_C, lambda_C q(q-1)}, k integer in -12..12, plus half-integers in the same range: 4 x 49 = 196 formulas.
Route 4 (mass ratio). r = (hbar c/M) c (M/m_pi)^a, M/m_pi = M_p/m_pi at the proton pin, a in {1/4,1/3,1/2,2/3,3/4,1}, c in {1/2,1/sqrt2,1,sqrt2,2}: 30 formulas.
Null per route: the same family against 2000 log-uniform targets in [0.05, 50] fm; report mean hits per target.
Prediction before running: route 3 will have a near-hit from the integer lattice (spacing ln q = 0.105 per step against a +-1% window gives
~0.2 hits per unit per target by chance), so a route-3 hit is NOT evidence; routes 2 and 4 hit only by chance.
A hit counts only if its null mean per target is well below 1 and a mechanism fixes the exponent or integer in advance (none does here).
Constants as strings: hbar c = 197.3269804 MeV fm, m_e c^2 = 0.51099895 MeV, m_pi c^2 = 139.57039 MeV.
