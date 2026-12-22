# Preregistration R7: distance-aware profile from all-pair crossing words (written ~19:50Z, before computing)
Same observable and Morse read-off as R6 (omega_e x_e/B_e = a^2, a = (1/2) ln[(Phi(0)-Phi(1))/(Phi(2)-Phi(1))], minimum must be at s = 1, else FAIL).
Reading (fixed by the H2 table, no new input): a pair of strands at positions i < j is joined by a crossing word of
length L = j - i (table: p1p2 = sigma0 sigma1, p1e2 = sigma0 sigma1 sigma2). Its transfer matrix is T(c,d)^L with (c,d)
from crossing_coeff_molecular (h2-molecular-binding.py), traced volume V = z a + b of the first column applied to (0,1)
as in compute_Phi1, z = q0^3/(q0^2+1). Phi(ordering) = sum over all 6 pairs of ln|V|.
- R7a Phi(s) = min over orderings with the protons s strands apart; R7b = mean. Both reported.
