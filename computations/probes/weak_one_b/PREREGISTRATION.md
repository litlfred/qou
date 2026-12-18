# Preregistration 3 — is one weak parameter b consistent with V_ud, tau_n and the held radiative/phase-space inputs; does the one-sided vertex factor (PR 12419) shift either arm?

Refs #13756. Scope (a), nothing wired. Committed before the probe runs.

## Corpus (read, not re-derived)
tau_n = (K/ln2) / (f_C V_ud^2 (1+delta_out)(1+Delta_R^V)(1+3 lambda^2)) (inner_gamma_w_radiative_box_beta_probe.py `_tau_n_eval`). Held values there: delta_out = 0.0150351 (Sirlin outer, model alpha), Delta_R^V = 0.0231377 (inner gamma-W box), optional Born delta_RC^lambda = 0.0030733 (5/3 arm) / 0.0030135 (shared-G), f_C = 1.6887 at the experimental endpoint. Neutral: none of these takes b as an input in that code (they depend on alpha, M_Z/m_p, m_A/m_p, W0), so "held at corpus values" is a stated assumption, not a derived b-independence. Arms: lambda = g_A (5/3 arm: (5/3)[3]/[2]^2; shared-G: (3-4/[3])[3]/[2]^2), V^2 = [2]^2/([2]^2+4h^2), all at parameter b. One-sided factor (docs/audits/2026-12-06-weak-vertex-factor-on-neutron-q.md): Q_total = Q_scored (1+o)^-2, giving Delta m_np = 1.289137 MeV (scored cell 1.459343; experimental 1.293332), and the audit flags f(1.289137)/f(1.293332) = 0.979 (no-Coulomb Fermi integral), i.e. tau about +2.1 % if the endpoint is taken from that cell.

## Tests (all exact mpmath; tau(b) rescaled from the corpus arm values at q0 as in preregistration 2; constants: bottle 878.4 s, PDG |V_ud| = 0.97373, lattice g_A 1.2630)
- T1 single-b overlap. Readings R0 (outer+inner, as the 895.33/878.58 rows) and R1 (R0 plus Born delta_RC^lambda held fixed). For each arm x reading (4 cases) scan b in [1.0, 1.2] step 1e-4 and report the set where |V_ud - 0.97373|/0.97373 <= 0.25 % AND |tau - 878.4| <= 1 %. Also report g_A vs lattice (1 %) as a third column, not part of the pass.
- T2 required radiative factor. At the b where V_ud = 0.97373 exactly, report tau/bottle - 1, i.e. the extra factor the held radiative/phase-space inputs would have to supply, and compare with the sizes of the held corrections (1.50 %, 2.31 %, 0.31 %).
- T3 one-sided endpoint. Fermi integral f0(W0) = int_1^W0 p W (W0-W)^2 dW (no Coulomb) and point-nucleus Coulomb f_F (Z=1) at W0 = Delta/m_e for Delta in {experimental 1.293332, one-sided 1.289137, scored 1.459343 MeV}; tau scaled by f(exp)/f(cell) (stated assumption: f_C scales as these integrals). Rerun T1 at the one-sided cell. Sanity only: f_F(exp)/f0(exp) against 1.6887/f0(exp).
Trials: T1 4 cases + 4 rerun at the one-sided cell = 8; T2 2 arms x 2 readings = 4; T3 3 cells x 2 integrals = 6. Total 18; null not computed (thresholds are mine).

## Predictions (written before running)
1. T1: the 5/3 arm has an empty overlap in both readings (it is already +1.9 % at q0 and V_ud needs larger b, which lengthens tau). The shared-G arm has a non-empty overlap in R0 and an empty one in R1 (Born term shortens tau by 0.5 %, closing the 1 % window less than it opens... uncertain; stated as the prediction anyway).
2. T2: the required extra factor exceeds the 0.31 % Born term for the 5/3 arm and is under 1.5 % for shared-G.
3. T3: the one-sided cell lengthens tau by 2.0 to 2.2 % (no-Coulomb), the Coulomb integral by a similar amount (within 0.3 percentage points); with it neither arm has a T1 overlap.
Selection risk: the 0.25 % and 1 % windows are my own; the result is a consistency map, not a derivation. Which arm and which b the owner prefers is not decided here.
