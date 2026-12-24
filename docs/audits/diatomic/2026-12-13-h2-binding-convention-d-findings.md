# H2 binding under convention D: findings (bean qou-wjw8)

Preregistration: `2026-12-13-h2-binding-convention-d-preregistration.md` (16f5d05846). Probe `computations/probes/diatomic_h2_conventiond_probe.py`, output `2026-12-13-h2-binding-convention-d-output.json`. Scope (a), audit doc only, no block edit (owner card 2026-12-13), nothing wired. The comparison value D0(H2) = 4.478 eV is a comparison boundary only.

## Reading the producer
`computations/h2-molecular-binding.py` uses z = q^3/(q^2+1) in code (V = z a + b per generator) while its docstring and a print line still say z = 1/(q^0.5+q^-0.5), the convention-C form. A fresh run reproduces the bean: Delta Phi_1 = 0.1284727, E_mol = E_h/[2]_q^2 = 6.7293 eV, binding 0.8645 eV, error -80.7 percent. (The run rewrote the witness; I reverted it, no producer or witness change is committed.)

## T1 (P1 held)
R = 4.6231/0.8645 = 5.3477. The ratio z_D/z_C = 1.22704. Of 48 simple candidates ((z_D/z_C)^k, [2]_q^k, q^k, k = -8..8) none lies within 1 percent of R; the null (2000 random targets in [1, 20]) averages 0.13 hits. No excess.

## T2 (P2 held)
The divisor that would hit the observed value is E_h Delta Phi_1^D / D0 = 0.78069, against the corpus [2]_q^2 = 4.0437. D-frame Ocneanu weights at H_4 (z_D, from `y_lambda_at`): y(4) = 0.31926, y(3,1) = 0.18614, y(2,2) = 0.06116, y(2,1,1) = y(1^4) = 0. The standard-channel weight under D, y(3,1) + y(2,1,1) = 0.18614 (times f = 3: 0.5584), is not 0.78069 within 5 percent. The three-row and four-row weights vanish under D, so the C-frame argument for dividing by [2]_q^2 (a Wedderburn weight with those channels present) does not carry over unchanged.

## Reading (P3)
Under convention D the H2 magnitude is unexplained: no simple D/C factor and no D-frame standard-channel weight reproduces the 5.35 factor. The C-frame +3.2 percent had its conversion argued from channels (3,1) and (2,1,1) weighted by C Ocneanu weights; one of those weights is zero under D, so the C agreement is best read as frame-specific and not evidence either way. The block text needs a frame note (owner declined block edits for now). Open: re-derive the conversion factor from the D-frame channel structure of H_4 (here y(2,1,1) = 0), tracked in qou-wjw8.
