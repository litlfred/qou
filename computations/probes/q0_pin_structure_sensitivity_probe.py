#!/usr/bin/env python3
"""q0 proton-pin structure sensitivity probe (bean qou-694w). REPORT ONLY.

The default proton pin (qou_substrate.constants.q_at) solves

    m_p/m_e = a * (Vol(4_1)/hbar_q^2) * |tr_M(beta_Bor)| * N_k(q) - c,
    a = 2,  N_k = q^k [3]_q!  with k = -3,  c = 12.

None of a, k, c is CAL-1/2/3. This probe replaces each, one at a time, by its
nearest alternative that some corpus result PRODUCES (not a value chosen to
match anything), re-solves q0 at 70+ dps, and re-evaluates every scored row of
`per-observable-100x-status` at the new q0 with the producer's OWN q-parametric
forms. It changes nothing: no witness is written, no default moves.

Alternatives (each one sourced; none selected against a target):
  A1  k = 0        bar-invariant Schur normaliser [3]_q!   (ProtonNormaliserBarSchur.lean)
  A2  c = 0        drop the fitted term (the no-free-integer form)
  A3  c = 3        tau_{W_p}(R o R) = -3 on the Bring-cone Reeb triad
                   (ProtonReebBringWeight.lean; the only realisation where the
                   Reeb-square is scalar on W_p at q-independent weight)
  A4  a = 1        drop the multiplier (the 2 is over-determined, no map selects it)
  A5  muon pin     m_mu/m_e = Vol(4_1)/hbar_q^2 alone (CAL-2 relation, all three removed)

mpmath only; no float arithmetic. q0 derivation from the substrate is forever
gated (owner 2026-08-02): this probe does not derive q0, it measures how the
PIN EQUATION's unproved factors move it.
"""
from __future__ import annotations

import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
for p in ("computations", "computations/qbeta", "tools/qou-substrate/python"):
    sys.path.insert(0, str(ROOT / p))

from mpmath import mp, mpf, findroot, fabs, nstr  # noqa: E402  # measured-inverse: import of the solver used for the measured-ratio inversions below
from qou_substrate.precision import set_compute_dps  # noqa: E402

set_compute_dps(90)  # producer import resets to its compute dps (70)

from qou_substrate import constants as C  # noqa: E402
import per_observable_100x_status as P  # noqa: E402
from qbeta_e0 import canonical as e0_canonical  # noqa: E402

VOL = C.vol_4_1_at(90)
MP_ME = mpf(C.MASS_RATIO_P_E_STR)
ME = P.M_E_MEV


def tr_bor(q):
    h = q - 1 / q
    return fabs((4 + h**2 - 3 * h**4 - h**6) / (h**2 + 4))


def qfact3(q):
    return (q**2 + 1 + q**-2) * (q + 1 / q)


def pin_rhs(q, a=2, k=-3, c=12):
    hb2 = (1 - 1 / q) ** 2
    return a * VOL / hb2 * tr_bor(q) * qfact3(q) * q**k - c


def solve(a=2, k=-3, c=12, guess="1.11"):
    return findroot(lambda q: pin_rhs(q, a, k, c) - MP_ME, mpf(guess))  # measured-inverse: pin q from the measured proton ratio (sensitivity diagnostic)


def q_muon():
    return findroot(lambda q: VOL / (1 - 1 / q) ** 2 - mpf(C.MASS_RATIO_MU_E_STR), mpf("1.11"))  # measured-inverse: pin q from the measured muon ratio (sensitivity diagnostic)


def eps_flavour(q):
    Pq = q**12 - 3 * q**10 + 3 * q**8 - 5 * q**6 + 3 * q**4 - 3 * q**2 + 1
    return (q**2 - 1) * Pq / (q**4 * (q**2 + 1) ** 3)


def rows_at(q, mp_pred):
    qb = fabs(eps_flavour(q)) * e0_canonical(q=q, m_e=ME)
    out = {
        "m_p": mp_pred,
        "m_mu": ME * VOL / (1 - 1 / q) ** 2,
        "Q_beta": qb,
        "m_n": mp_pred + qb + ME,
        "Delta_pn": qb + ME,
        "alpha_em_inv": P._alpha_em_inv_form_b_at(q),
        "m_K/m_pi": P._mk_over_mpi_at(q),
    }
    return out


def ppb(pred, ref):
    return (pred - ref) / ref * mpf(10) ** 9


def main():
    base = solve()
    assert fabs(base - mpf(C.Q_50_DIGIT_STR)) < mpf("1e-48"), "baseline does not reproduce q_at"
    cases = [
        ("baseline (a=2,k=-3,c=12)", base, ME * MP_ME),
        ("A1 k=0  [3]_q! bar-Schur", solve(k=0, guess="1.13"), ME * MP_ME),
        ("A2 c=0  (drop 12)", solve(c=0), ME * MP_ME),
        ("A3 c=3  (Bring Reeb tau=-3)", solve(c=3), ME * MP_ME),
        ("A4 a=1  (drop 2)", solve(a=1, guess="1.08"), ME * MP_ME),
    ]
    qm = q_muon()
    cases.append(("A5 muon pin (CAL-2 alone)", qm, ME * pin_rhs(qm)))
    obs = ["m_p", "m_mu", "Q_beta", "m_n", "Delta_pn", "alpha_em_inv", "m_K/m_pi"]
    print("q0 pin structure sensitivity (working dps = %d)\n" % mp.dps)
    for name, q, mpp in cases:
        assert q > 1, f"{name}: root left the q > 1 regime"
        r = rows_at(q, mpp)
        dq = ppb(q, base)
        print(f"== {name}")
        print(f"   q0 = {nstr(q, 40)}   dq0/q0 = {nstr(dq, 8)} ppb")
        for o in obs:
            ref, sig = P.OBSERVABLES[o][0], P.OBSERVABLES[o][1]
            e = ppb(r[o], ref)
            miss = fabs(e) / (fabs(sig / ref) * mpf(10) ** 9 / 100)
            print(f"   {o:13s} pred={nstr(r[o], 15):>22s}  err={nstr(e, 6):>14s} ppb  miss100x={nstr(miss, 5)}")
        print()
    # first-order sensitivity of q0 to each factor at the baseline (exact derivative)
    from mpmath import diff
    dF = diff(lambda q: pin_rhs(q), base)
    print("d(m_p/m_e)/dq at baseline =", nstr(dF, 20))
    print("dln q0 / dc  (per unit of c) =", nstr(1 / (base * dF), 12), " -> ppb per unit c:",
          nstr(mpf(10) ** 9 / (base * dF), 10))


if __name__ == "__main__":
    main()
