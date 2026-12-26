"""Energy unit for the n-p Coulomb term (issue #10910).

Pre-registered in np_em_unit_preregistration.md (committed before this file).

Criterion C (fixed in the pre-registration): the length in an intra-nucleon Coulomb pair term is
the nucleon's own reduced Compton length, so the unit is U_C = alpha_EM * m_N with
m_N = m_e * (m_N/m_e)_model. This probe evaluates U_C and multiplies it by the dimensionless n-p
charge factors already in the corpus, to show how much the unit does and does not fix.

All arithmetic is mpmath at 60 dps from decimal-string inputs. No float.
Inputs: m_e (CODATA 2022, CAL-1), m_mu/m_e (CODATA 2022, the CAL-2 proxy), the recorded proton
pin q_p. Comparison numbers (Cottingham) are printed as post-hoc only.
"""
import itertools
import mpmath as mp
import sys as _sys
from pathlib import Path as _Path
_sys.path.insert(0, str(_Path(__file__).resolve().parents[2]))  # computations/
import _path_bridge  # noqa: E402, F401
from q_parameter import Q_MP  # noqa: E402

with mp.workdps(max(60, mp.mp.dps)):
    out = []


    def say(*a):
        line = " ".join(str(x) for x in a)
        print(line)
        out.append(line)


    from codata_constants import M_E_MEV as _CODATA_M_E  # noqa: E402  (registry, bean qou-q5pf)
    M_E = +_CODATA_M_E             # MeV, CODATA 2022 (CAL-1)
    R_MU_E = mp.mpf("206.7682827")            # CODATA 2022 (CAL-2 proxy)
    VOL41 = 2 * mp.clsin(2, mp.pi / 3)        # Vol(4_1) = 2 Cl2(pi/3)
    Q_MU = 1 / (1 - mp.sqrt(VOL41 / R_MU_E))  # muon pin (derived)
    Q_P = +Q_MP  # proton pin (package constant, rounded to mp.dps)


    def qint(n, q):
        return (q**n - q**(-n)) / (q - 1 / q)


    def alpha_form_b(q):
        """Form-B alpha_EM(q), EmFermionLoopFourTopology #9360 (conditional), as in ka_b4 probe."""
        h2 = (q - 1 / q) ** 2
        t = q * qint(9, q) * qint(10, q) + mp.mpf(2) / (3 * mp.pi)
        hh = qint(2, q) / (8 * mp.pi)
        a = 1 / t
        for _ in range(80):
            f = -hh * h2 * a**3 + hh * a**2 + t * a - 1
            fp = -3 * hh * h2 * a**2 + 2 * hh * a + t
            s = f / fp
            a -= s
            if abs(s) < mp.mpf(10) ** -55:
                break
        return a


    def m_p_model(q):
        """Model proton mass, muon-anchored F_Bor route (canonical_mass facade form)."""
        hb = 1 - 1 / q
        h = q - 1 / q
        m_mu = M_E * VOL41 / hb**2
        tr_bor = abs((4 + h**2 - 3 * h**4 - h**6) / (h**2 + 4))
        f_bor = tr_bor * qint(2, q) * qint(3, q) / q**3
        return 2 * m_mu * f_bor - 12 * M_E


    def dt_raw_all_pairs(q):
        """V^3 all-pairs factor used for E07 (ka_b4_pauli_wigner_saturation_probe.py)."""
        p = q**12 - 3 * q**10 + 3 * q**8 - 5 * q**6 + 3 * q**4 - 3 * q**2 + 1
        tr_v3 = -p / q**6
        eps = abs((q - 1 / q) * tr_v3 / (q + 1 / q) ** 3)
        return -eps / (3 * (q**2 - 1))


    # ------------------------------------------------------------ numeric kernel readouts (mpmath)
    def make(N, q):
        D = 2**N
        h = q - 1 / q

        def bits(s):
            return [(s >> (N - 1 - k)) & 1 for k in range(N)]

        def frombits(b):
            v = 0
            for x in b:
                v = 2 * v + x
            return v

        def site(k, m):
            M = mp.zeros(D, D)
            for s in range(D):
                b = bits(s)
                for r in range(2):
                    if m[r, b[k]] != 0:
                        nb = list(b)
                        nb[k] = r
                        M[frombits(nb), s] += m[r, b[k]]
            return M

        def two(i, R):
            M = mp.zeros(D, D)
            for s in range(D):
                b = bits(s)
                col = 2 * b[i] + b[i + 1]
                for row in range(4):
                    if R[row, col] != 0:
                        nb = list(b)
                        nb[i], nb[i + 1] = row >> 1, row & 1
                        M[frombits(nb), s] += R[row, col]
            return M

        Rt = mp.matrix([[q, 0, 0, 0], [0, 0, 1, 0], [0, 1, h, 0], [0, 0, 0, q]])
        S = [two(i, Rt) for i in range(N - 1)]
        Si = [x**-1 for x in S]
        Kq = mp.eye(D)
        for k in range(N):
            Kq = Kq * site(k, mp.matrix([[q, 0], [0, 1 / q]]))
        return D, bits, site, S, Si, Kq


    def tr(M):
        return sum(M[i, i] for i in range(M.rows))


    def typeA_V3(q):
        """Type-A multiplicative JM kernel (k = 1), 3 strands, V^3, halved -> static sum at q = 1."""
        D, bits, site, S, Si, Kq = make(3, q)
        Qch = [site(k, mp.matrix([[mp.mpf(2) / 3, 0], [0, -mp.mpf(1) / 3]])) for k in range(3)]
        J = [mp.eye(D)]
        for i in range(2):
            J.append(S[i] * J[i] * S[i])
        Ji = [x**-1 for x in J]
        K = mp.zeros(D, D)
        for a, b in itertools.combinations(range(3), 2):
            K += Qch[a] * Qch[b] * (J[a] * Ji[b] + J[b] * Ji[a])
        X = (S[0] * Si[1]) ** 3
        res = {}
        for name, nu in (("p", 2), ("n", 1)):
            P = mp.zeros(D, D)
            for s in range(D):
                if bits(s).count(0) == nu:
                    P[s, s] = 1
            res[name] = tr(Kq * P * K * X) / tr(Kq * P * X)
        return (res["n"] - res["p"]) / 2


    def pole_V3(q):
        """Pole-strand kernel (T0 = sigma_0^2), 4 strands, V^3 on strands 1-3, halved; per pole state."""
        D, bits, site, S, Si, Kq = make(4, q)
        Qch = [site(k, mp.matrix([[mp.mpf(2) / 3, 0], [0, -mp.mpf(1) / 3]])) for k in range(1, 4)]
        J = [S[0] * S[0]]
        for i in range(1, 3):
            J.append(S[i] * J[i - 1] * S[i])
        Ji = [x**-1 for x in J]
        K = mp.zeros(D, D)
        for a, b in itertools.combinations(range(3), 2):
            K += Qch[a] * Qch[b] * (J[a] * Ji[b] + J[b] * Ji[a])
        X = (S[1] * Si[2]) ** 3
        out_ = {}
        for pole in ("u", "d", "sum"):
            res = {}
            for name, nu in (("p", 2), ("n", 1)):
                P = mp.zeros(D, D)
                for s in range(D):
                    b = bits(s)
                    if b[1:].count(0) != nu:
                        continue
                    if pole == "u" and b[0] != 0:
                        continue
                    if pole == "d" and b[0] != 1:
                        continue
                    P[s, s] = 1
                res[name] = tr(Kq * P * K * X) / tr(Kq * P * X)
            out_[pole] = (res["n"] - res["p"]) / 2
        return out_


    # ------------------------------------------------------------ 1. the unit
    say("== 1. Unit U_C = alpha_EM^FormB * m_p(model) ==")
    for lab, q in (("muon pin (derived)", Q_MU), ("proton pin (recorded)", Q_P)):
        a = alpha_form_b(q)
        mp_ = m_p_model(q)
        say(f"  {lab}: q = {mp.nstr(q, 20)}  1/alpha = {mp.nstr(1 / a, 16)}  "
            f"m_p(model) = {mp.nstr(mp_, 14)} MeV  U_C = {mp.nstr(a * mp_, 14)} MeV")
    q = Q_P
    U = alpha_form_b(q) * m_p_model(q)
    say("  difference of U_C between the two pins (ppb):",
        mp.nstr((alpha_form_b(Q_MU) * m_p_model(Q_MU) / U - 1) * 10**9, 6))

    say("")
    say("== other corpus units, for scale (they fail criterion C: not the nucleon's own length) ==")
    hb = 1 - 1 / q
    E0 = M_E / (q * (q - 1))
    for lab, val in (("alpha*m_e", alpha_form_b(q) * M_E), ("m_e", M_E), ("m_e/hbar_q^2", M_E / hb**2),
                     ("E0 = m_e/(q(q-1))", E0)):
        say(f"  {lab:18s} = {mp.nstr(val, 12)} MeV")

    # ------------------------------------------------------------ 2. factors x unit
    say("")
    say("== 2. Dimensionless n-p charge factors (all normalised so q=1 static sum gives -1/3 where noted) ==")
    facs = {
        "static sum Sum Q_aQ_b (n - p)": mp.mpf(-1) / 3,
        "type-A JM kernel, V3, halved": typeA_V3(q),
    }
    pv = pole_V3(q)
    for k, v in pv.items():
        facs[f"pole-strand kernel, V3, halved, pole {k}"] = v
    facs["Dt_raw all-pairs, V3 (E07 factor)"] = dt_raw_all_pairs(q)
    facs["Dt_raw at q = 1 (limit, exact)"] = mp.mpf(-1) / 8
    vals = []
    for k, v in facs.items():
        e = U * v
        vals.append(e)
        say(f"  {k:44s} factor = {mp.nstr(v, 12):>16s}   U_C*factor = {mp.nstr(e, 10):>14s} MeV")
    say("  spread max/min of |U_C*factor|:", mp.nstr(max(abs(x) for x in vals) / min(abs(x) for x in vals), 6))
    say("  Dt_raw normalisation: q->1 limit is -1/8, not the static -1/3 (ratio 3/8); its trace is")
    say("  divided by [2]_q^3, the quantum dimension of three strands, unlike the kernel readouts.")

    say("")
    say("== post-hoc comparison only (NOT an input, NOT a selection) ==")
    say("  Cottingham (Gasser-Leutwyler 1982) EM part of m_n - m_p: -0.76 +- 0.30 MeV (model estimate)")
    with open(__file__.replace(".py", ".out.txt"), "w") as f:
        f.write("\n".join(out) + "\n")
