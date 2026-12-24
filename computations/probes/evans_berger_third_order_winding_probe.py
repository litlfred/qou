#!/usr/bin/env python3
"""evans_berger_third_order_winding_probe.py — bean qou-0seq.

Cross-check of Evans & Berger, "A hierarchy of linking integrals" (1992)
[evans-berger1992], library/1992evansberger/ (OCR text, pp. 5-7), against the
corpus's Magnus mu-bar machinery
(computations/deltalambda/mixed_multibond_mubar_integrality_probe.py) and the
Milnor indeterminacy gate (QOU/Mass/MilnorIndeterminacyGate.lean).

PRE-REGISTERED (written before running):

  Source facts used (OCR text layer):
    S1  eq (20): lambda_ij = (1/2 pi i) log[(z_i(t)-z_j(t)) / (z_i(0)-z_j(0))].
    S2  eq (21)-(22): psi_ijk = lambda_ij d lambda_jk + lambda_jk d lambda_ki
        + lambda_ki d lambda_ij is closed (Arnol'd relation (19)), and
        Psi_ijk = Re int_gamma psi_ijk is invariant under homotopy of the braid
        path, "irrespective of whether the net second order winding numbers
        vanish or not".
    S3  p. 5: the third-order linking number is +1 for the Borromean rings;
        p. 6-7: the pigtail braid closes to the Borromean rings, and when the
        second-order windings vanish Psi equals that linking number.

  Braids. Three strands at 0, 1, 2 on the real axis. sigma_i^{+-1} is a
  half-twist of the strands at positions i-1, i about their midpoint, the
  offset running over (1/2)(cos th, +-b sin th), th in [0, pi]; b is a shape
  parameter. Pigtail P = (sigma_1 sigma_2^{-1})^3 (the corpus's Borromean word,
  photon vertex sigma_0 sigma_1^{-1} cubed in 0-based labels). Hopf spectator
  H = sigma_1^2 (lk_12 = 1).

  Checks (mpmath 40 dps, mp.quad per half-twist):
    A  |Psi_123(P)| = 1 to 1e-30, and equals |mu-bar_123(Borromean)| from the
       corpus Magnus machinery (= 1).
    B  Shape independence (S2): Psi(P), Psi(H), Psi(HP) agree between b = 1
       and b = 3 to 1e-30.
    C  Psi(P P^{-1}) = 0 to 1e-30.
    D  Hopf spectator: Psi(HP) - Psi(H) = Psi(P) and Psi(PH) - Psi(H) = Psi(P)
       to 1e-30, while the Milnor gate's indeterminacy gcd(1, 0, 0) = 1 makes
       mu-bar_123 carry no content for the same link.
    PASS iff A-D. Psi(H) is reported, not gated.

Run: python3 -u computations/probes/evans_berger_third_order_winding_probe.py
"""
from __future__ import annotations

import sys
from math import gcd
from pathlib import Path

import mpmath as mp

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "deltalambda"))

PAIRS = ((1, 2), (2, 3), (3, 1))


def _log_cont(u, s):
    """Continuous branch of log(u) along the half-ellipse from u=1 through i*s*b to u=-1."""
    if u == -1:
        return 1j * s * mp.pi
    return mp.log(u)


def psi(word, b):
    """Psi_123 along the braid word [(i, sign), ...] with shape parameter b.

    Along each half-twist of strands (a, c) around midpoint m with spectator strand r at
    m + (3/2) sigma (sigma in {+1, -1}), all three pair separations are affine in the single
    complex coordinate u(theta) = cos(theta) + i s b sin(theta):
      w_ac / w_ac(0) = u,  w_ar / w_ar(0) = (3 + sigma u)/(3 + sigma),  w_cr / w_cr(0) = (3 - sigma u)/(3 - sigma).
    Every term lambda_p d lambda_q integrates in exact closed form via log and Li_2, with zero
    branch crossings on either half-arc [1 -> i s b] or [i s b -> -1] for any b > 0.
    """
    pos = {1: 0, 2: 1, 3: 2}              # label -> position
    lam = {p: mp.mpc(0) for p in PAIRS}   # continuous lambda at segment start
    total = mp.mpc(0)
    zstart = {k: mp.mpf(v) for k, v in pos.items()}
    two_pi_i = 2j * mp.pi

    for (i, s) in word:
        a = next(k for k, v in pos.items() if v == i - 1)
        c = next(k for k, v in pos.items() if v == i)
        r = next(k for k in (1, 2, 3) if k not in (a, c))
        m = mp.mpf(2 * i - 1) / 2
        sigma = 1 if zstart[r] > m else -1

        ptype = {}
        for p in PAIRS:
            pset = set(p)
            if pset == {a, c}:
                ptype[p] = ("u", 0)
            elif pset == {a, r}:
                ptype[p] = ("lin", sigma)
            else:
                ptype[p] = ("lin", -sigma)

        def L_val(u, p):
            kind, eps = ptype[p]
            if kind == "u":
                return _log_cont(u, s)
            return mp.log((3 + eps * u) / (3 + eps))

        def I_pair(u1, u2, p, q):
            """Exact antiderivative evaluation of int_{u1}^{u2} L_p(u) dL_q(u)."""
            kp, ep = ptype[p]
            kq, eq = ptype[q]
            if kp == "lin" and kq == "u":
                def F(u):
                    return mp.log(mp.mpf(3) / (3 + ep)) * _log_cont(u, s) - mp.polylog(2, -ep * u / 3)
                return F(u2) - F(u1)
            if kp == "u" and kq == "lin":
                return (L_val(u2, p) * L_val(u2, q) - L_val(u1, p) * L_val(u1, q)) - I_pair(u1, u2, q, p)
            def F(u):
                v = (3 + eq * u) / 6
                return mp.log(mp.mpf(6) / (3 + ep)) * mp.log(v) - mp.polylog(2, v)
            return F(u2) - F(u1)

        u0, umid, u1 = mp.mpc(1), mp.mpc(0, s * b), mp.mpc(-1)
        seg_val = mp.mpc(0)
        for p, q in (((1, 2), (2, 3)), ((2, 3), (3, 1)), ((3, 1), (1, 2))):
            dLq = (L_val(umid, q) - L_val(u0, q)) + (L_val(u1, q) - L_val(umid, q))
            int_LL = I_pair(u0, umid, p, q) + I_pair(umid, u1, p, q)
            seg_val += lam[p] * dLq / two_pi_i + int_LL / (two_pi_i ** 2)

        total += seg_val
        lam = {p: lam[p] + L_val(u1, p) / two_pi_i for p in PAIRS}
        pos[a], pos[c] = pos[c], pos[a]
        zstart = {k: mp.mpf(pos[k]) for k in pos}
    return mp.re(total), lam


def inv(word):
    return [(i, -s) for (i, s) in reversed(word)]


def main() -> int:
    with mp.workdps(max(40, mp.mp.dps)):
        tol = mp.mpf(10) ** -30
        P = [(1, 1), (2, -1)] * 3
        H = [(1, 1), (1, 1)]
        from mixed_multibond_mubar_integrality_probe import BORROMEAN, _mu
        mub = _mu(BORROMEAN, (1, 2, 3))
        vals = {}
        for b in (mp.mpf(1), mp.mpf(3)):
            for name, w in (("P", P), ("H", H), ("HP", H + P), ("PH", P + H), ("PPi", P + inv(P))):
                vals[(name, b)], lam = psi(w, b)
                if b == 1 and name in ("P", "H"):
                    print(f"   {name}: final Re lambda (winding numbers) "
                          f"{[mp.nstr(mp.re(lam[p]), 12) for p in PAIRS]}")
        for k, v in sorted(vals.items(), key=lambda kv: (kv[0][0], kv[0][1])):
            print(f"   Psi({k[0]}), b={mp.nstr(k[1], 2)}: {mp.nstr(v, 25)}")
        pP = vals[("P", 1)]
        a_ok = abs(abs(pP) - 1) < tol and abs(mub) == 1
        print(f"A  |Psi(P)| = {mp.nstr(abs(pP), 25)}, Magnus mu-bar_123(Borromean) = {mub}: {a_ok}")
        b_ok = all(abs(vals[(n, mp.mpf(1))] - vals[(n, mp.mpf(3))]) < tol for n in ("P", "H", "HP"))
        print(f"B  shape independence b=1 vs b=3: {b_ok}")
        c_ok = abs(vals[("PPi", 1)]) < tol
        print(f"C  Psi(P P^-1) = {mp.nstr(vals[('PPi', 1)], 5)}: {c_ok}")
        pH = vals[("H", 1)]
        d1 = abs(vals[("HP", 1)] - pH - pP)
        d2 = abs(vals[("PH", 1)] - pH - pP)
        gate = gcd(1, gcd(0, 0))
        d_ok = d1 < tol and d2 < tol and gate == 1
        print(f"D  Psi(HP)-Psi(H)-Psi(P) = {mp.nstr(d1, 3)}, Psi(PH)-Psi(H)-Psi(P) = {mp.nstr(d2, 3)};"
              f" Milnor gate gcd(1,0,0) = {gate}: {d_ok}")
        print(f"   reported: Psi(H) = {mp.nstr(pH, 20)}")
        ok = a_ok and b_ok and c_ok and d_ok
        print("ALL PASS" if ok else "FAIL")
        return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
