# Electron-scale additive term and backups for the muon/proton pin split (issue #12466)

Status: PREREGISTRATION (section 2 is committed before any candidate is evaluated).
Scope-(a) negatives only; nothing here is Derived, Conditional or Lean-backed, and no number moves.

## 1. Setup and targets

Muon pin (closed form): q_mu = 1/(1 - sqrt(Vol(4_1)/r_mu)), r_mu = 206.7682827 (CODATA 2022), Vol = 2 Cl_2(pi/3).
Proton pin q_p is the stored input of `computations/m-p-substrate-identity-50dps.witness.json`
(`q0Anchor` proton, `q0Value` 1.10997858275138080759...), not solved for. Proton relation:
m_p/m_e = 2 (r_mu F_Bor(q) - 6), with r_mu replaced by Vol/hbar_q^2, F_Bor = tr_M((s0 s1^-1)^3)[3]_q!/q^3 at z_D = q^3/(q^2+1),
exact H_3(q) in sympy (F_Bor(1) = 6, F_e(1) = 3, F_e from s0 s1 s0).

Targets (printed by `--targets`, no candidate evaluated):
- A: additive term to m_p in m_e units, 12 -> 11.99955224, Delta_A = 4.477645801e-4 (3.73e-5 relative to the 6).
- B: relative correction to Vol/hbar_q^2 (muon side), eps_B = -2.1120582e-7.
- C: split as derived shift of q0, (q_p - q_mu)/q_mu = -1.161406021e-8.
Scales at q_mu: hbar_q = 0.09908172651, h = 0.2090603222, b = 0.8675840673, u = b hbar_q^2 = 0.008517236352.

## 2. Preregistered predictions (written before the candidate run)

Families (fixed now, not extended after seeing output):
- Monomials c x^k, x in {hbar_q, h, u}, k = 1..8, c in {1/12,1/6,1/4,1/3,1/2,1,2,3,4,6,12}: 264 trials.
- Structural c y^p, y in {F_e-3, F_Bor-6, [2]-2, [3]-3, [4]-4}, p in {1,2}, same c: 110 trials.
- For target C only, two ladder terms |c2| u^2 and |c5| u^5 (c2 = -1, c5 = -(b^2+1/2)).
Tolerance: ratio within 10% (sigma(m_mu/m_e)/split is the only scale that justifies it). Orientation: ratio within factor 2.
Null: the same family scored against target x 1.37^j, j = -8..-1,1..8; expected null hits per target about 2 to 4 (374 trials, log-width 0.2 against about 40 e-folds of spread, times density near the target).

Predictions:
1. No candidate qualifies. A qualifying hit needs ratio within 10%, coefficient exactly 1 or a coefficient fixed by a derivation (the integer coefficients are a tuned menu, so any hit with c != 1 is a null-grade coincidence), and hit count clearly above the decoy mean.
2. Expected raw hits are at the null level (about 2 to 4 per target, mostly with tuned c), so raw hits are not evidence. Foreseeable near-misses with tuned c: 6 u^2 (4.35e-4) for A.
3. Target B (-2.1e-7) and C (-1.16e-8) sit in the deep tail of the powers (h^8 = 3.6e-6, u^3 = 6.2e-7, u^4 = 5.3e-9): predicted orientation ratios only with c in {1/4..1/2}, not derived.
4. The signed/non-Laurent lift (B) and the pin-split shift (C) have no non-excluded derived structure in this family; the predicted report is NEGATIVE for A, B and C.
5. Direct readings: 12 - 4 F_e(q0) and 6 - 2 F_e(q0) are order one (F_e(q0) = 3 + O(h^2)), so they cannot be the 4.5e-4 term (F_e - 3 is O(1e-2)).

## 3. Results

Run: `python3 computations/probes/electron_scale_term/electron_scale_term_probe.py` (2 s, 70 dps, exact H_3 in sympy). Proton relation residual at the witness pin: -7.4e-46 m_e (the input is consistent). q_mu = 1.109978595642739046681795.

| target | trials | within 2x | hits (10%) | decoy null mean |
|---|---|---|---|---|
| A (+4.4776e-4 m_e) | 374 | 28 | 5 | 4.06 |
| B (-2.1121e-7) | 374 | 11 | 1 | 1.88 |
| C (-1.1614e-8) | 376 | 7 | 1 | 1.50 |

Hits: A: 6 u^2 (0.972), 4([2]-2)^2 (1.061), (1/4) h^4 (1.067), (1/4)([3]-3)^2 (1.067, the same number as h^4 since [3]-3 = h^2), (1/2) hbar_q^3 (1.086). B: (1/3) u^3 (0.975). C: 2 u^4 (0.906).
Direct readings: 12-4F_e(q0) = -0.3735, 6-2F_e(q0) = -0.1867, F_e(q0)-3 = 0.0934, h^5 = 3.99e-4 (ratio 0.89 to A, outside tolerance, and exponent 5 is not derived).

Verdict against the preregistration (predictions 1 to 5 all held):
- Every hit carries a coefficient from the tuned menu (none has coefficient 1; 6, 4, 1/4, 1/2, 1/3, 2 are all chosen). None qualifies.
- Hit counts equal the decoy null (5 vs 4.1, 1 vs 1.9, 1 vs 1.5): no excess over chance. The foreseen 6 u^2 appeared as predicted.
- B and C targets are negative and every hit is positive, so a sign must also be supplied by hand.
- No orientation ratio is reported as derived: none has a derivation of its coefficient or exponent. Scope-(a) negative for A, B and C in this family; no structural exclusion is claimed. The ladder terms |c2|u^2 and |c5|u^5 are 7.25e-5 and 2.6e-11: neither is within 2x of C.
- The electron-scale term A (q-independent additive, or u^2 order) remains unexplained; a derivation, not a scan, is what is missing.
