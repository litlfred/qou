# Preregistration: q-weighted stage of the Q-value method in convention D (bean qou-wlnx)

Registered 2026-12-13, before the probe was run. Scope-(a), Conditional; nothing wired.

**Literature first.** In-repo: `fsh-guts/deprecated/computations/qvalue-representation-theory.py` (the convention-C float producer, Stage 1 = q-weighted unbind/rebind/unchanged, Stage 2 = hard-coded F_deg2 = 0.5904, F_Pauli = 0.6382), `computations/spectral_decomposition_qvalue_d.py` (D producer for the bare and combined forms), `observations/qvalue-observation.md`. External beta-decay Q-value references (NNDC/ENSDF) enter only as the comparison column, as in the existing D witness. arxiv.org is blocked; no new external source was ingested.

**What is tested.** Stage 1 only, ported with the Markov parameter replaced by z_D = q^3/(q^2+1) and arithmetic in mpmath at 70 dps, proton pin:
  Q_qwt = | q ln(unbind) + q^-1 ln(rebind) + ln(unchanged) | * m_e/3,
with the old producer's generator volumes V_i = z M[0][0] + M[1][0], crossing coefficients (pp (1,0), nn (1,-(q-q^-1)), pn (1,-(q-q^-1)/2)), and protons-first ordering. Six decays: 3H, 14C, 60Co, 90Sr, 137Cs, 210Bi. No F factors.

**Pauli replacement: not attempted as a number.** Under D the Ocneanu weight of (1^3) is zero, so any Markov-trace ratio defined by e_(1^3) is 0. A replacement would need a different weight (for instance a quantum-dimension weight). Choosing one by how it lands against the Q-values would be selection against the target, which the no-fitting rule forbids, and the corpus has no derivation that fixes the weight. So this PR records the reason and leaves the Pauli branch open.

**Predictions.** (1) The D q-weighted figures differ from the D bare figures in the existing witness only through the q and q^-1 weights on the log-volumes; (2) they do not recover the C-era 2-10% range; (3) the D combined form with F factors is not rebuilt because F_deg2 and F_Pauli are not derived in the q-weighted stage.

## Result (run 2026-12-13, `computations/spectral_qwt_stage_d_probe.py`, proton pin, 70 dps, z_D)

Stage 1 only, normalisation m_e/3 as in the deprecated producer. "Unweighted" is |ln unbind + ln rebind + ln unchanged| * m_e/3 (the same quantity without the q, q^-1 weights).

| decay | Q_exp (MeV) | Q_qwt (MeV) | error | unweighted (MeV) | error |
|---|---|---|---|---|---|
| 3H | 0.01861 | 0.037080 | +99.3% | 0.038705 | +108.0% |
| 14C | 0.15648 | 0.144953 | -7.4% | 0.151419 | -3.2% |
| 60Co | 0.31817 | 0.0046334 | -98.5% | 0.090073 | -71.7% |
| 90Sr | 0.54590 | 0.072135 | -86.8% | 0.057729 | -89.4% |
| 137Cs | 0.51400 | 0.375091 | -27.0% | 0.161267 | -68.6% |
| 210Bi | 1.16270 | 0.904080 | -22.2% | 0.550907 | -52.6% |

Check: unweighted 3H 0.038705 x 0.9496 (hbar_q/ln q) = 0.03675, the existing D witness's Q_bare. So the port is consistent with `spectral-decomposition-qvalue-d.witness.json`.

Reading (scope-(a), for this port only):
- Predictions 1 and 2 hold: the D q-weighted figures are not the C-era 2-10% table. Errors run from +99% to -98.5%, with no single sign.
- The weights q and q^-1 act on log-volumes of opposite sign for the heavy decays (unbind negative, rebind positive), so they nearly cancel for 60Co (0.0046 MeV). The weighted stage is not a stable improvement over the unweighted one: better for 137Cs and 210Bi, worse for 3H, 14C and 60Co.
- Heavy-nucleus factors and the Pauli branch were not rebuilt (see above). The C-era F factors were hard-coded constants, so a "combined D figure" built from them would be a fit, not a derivation.
- Not claimed: that the q-weighted stage is wrong; only that its D evaluation does not reproduce the C-era table and has no derived shell factor yet. Open items on qou-wlnx remain open.
- The Pauli branch stays open with the reason above (D weight of (1^3) is zero; a replacement weight would have to be derived, not chosen against Q).
