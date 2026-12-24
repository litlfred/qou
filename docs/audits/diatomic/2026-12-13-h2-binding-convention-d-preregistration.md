# Preregistration: H2 binding under convention D (bean qou-wjw8)

Owner choice 2026-12-13 (card): audit doc only, no block edit. Scope (a), nothing wired. In-sample comparison boundary only; D0(H2) = 4.478 eV never enters a proof.

## Literature and corpus first
Bean qou-wjw8 (measurement 2026-08-23): prop:h2-lp-dual-binding is -80.7 percent under D (0.8645 eV) vs +3.2 percent under C (4.6231 eV), ratio 5.3476; only z moved (0.49932 -> 0.61269); producer `computations/h2-molecular-binding.py` byte-identical. Producer fact read now: the program applies z only in V = z a + b of each generator; its docstring still says z = 1/(q^0.5+q^-0.5) while the code uses q^3/(q^2+1), so the file's own prose is C-frame; the conversion E_mol = E_h/[2]_q^2 was argued from the standard-representation channel weight [2]_q^2/[4]_q!, a statement made under C weights.

## Questions
Q1 Is the C-frame agreement coincidental? Q2 Is the factor 5.3476 recovered by a D-frame channel weight in place of [2]_q^2?

## Tests (pure numbers, q = proton pin)
T1 R = 5.3476 against simple D/C factors: (z_D/z_C)^k, [2]_q^k, q^k, (q^2+1)^k/(q^2...)... for k in -8..8 and the ratios of Ocneanu weights y at z_D vs z_C for the standard shapes (3,1) and (2,1,1) of H_4. Count hits within 1 percent against 2000 random log-uniform targets in [1, 20] (null).
T2 Required divisor: D0 / (Delta Phi_1^D E_h) gives the conversion that would hit the observed value; compare with the D-frame standard-channel weight w_std = y-weights sum of (3,1) and (2,1,1) over [4]_q!.

## Predictions (before running)
P1: T1 hits are at the null rate (no factor singled out above chance; one-look coincidences are numerology, not reported as derivation).
P2: T2's required divisor does not equal the D-frame w_std within 5 percent.
P3: the honest reading stays: under D the H2 magnitude is unexplained; the C-frame +3.2 percent is not evidence for the framework.
