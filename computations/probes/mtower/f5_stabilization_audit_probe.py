"""Stabilization audit of the live trace-to-MeV maps (epic qou-mtwr, front F5, Track B.3).

Principle under test (NOT adopted; owner call): an observable is invariant under
  S0 : w -> w (x) 1         (the tower inclusion H_n c H_{n+1}; topologically a split unknot)
  S+ : w -> w s_n           (Markov move, positive)
  S- : w -> w s_n^{-1}      (Markov move, negative)
  Rc : tau -> c tau         (rescaling of the trace normalisation)

Traces (all exact in sympy over Q(q), then evaluated at the proton pin q0 at COMPUTE_DPS):
  tau   convention-D Markov trace = Tr(K^{(x)n} rho(w)) / [2]^n, tau(1) = 1,
        z = q^3/(q^2+1) = tau(s), zbar = tau(s^{-1}) = z - h, h = q - 1/q.
  Tr_q  = [2]^n tau (unnormalised quantum trace).
  m     = [2]^n q^{-2 wr} tau, the ring mass of def:mass-identity (QOU.Core.MassInRing),
        wr = writhe (exponent sum).
rho is the U_q(sl2) R-matrix representation on (C^2)^{(x)n}, Hecke-normalised
(s^2 = h s + 1, eigenvalues q, -1/q), K = diag(q, 1/q). Checked against the corpus:
tau(s0 s1 s0) = tau_e = q^3(q^4+1)/(q^2+1)^2 (Lean ElectronWeightAdditivity.tauE) and
eps_flavour(V^3) = fV3 (Lean FlavourWeightSplit.epsFlavour_V3_eq).

Maps audited:
  1. CAL-1 map Phi(x) = m_e ln x / ln tau_e (qbeta_e0.electron_log_unit_scaled;
     Lean ElectronCategoricalEnergy.derivedMap / cal1_unique), on tau and on the ring mass.
  2. E_0 = m_e/(q(q-1)) and the tower-summed E_0 (qbeta_e0): no trace argument.
  3. Scored Q_beta = |eps_flavour(V^3)| E_0 (derived_masses.q_beta_scored_mev).
  4. Form-A Q_beta = |h(h-2)/2| E_0 (q_beta_spectral_bridge_witness, derived_masses
     .q_beta_predicted_mev): closed form, no word argument.
  5. M_tower mass_from_tower_safe (mass_at_3A_proper l.1315): desc |prod V|,
     single Sum f(|V_i|), cross z^2 Sum f(|V_i V_j|), f = -Li_2^q(-.).
  6. binding_3A_tower: B = E_0 (m_free - m_atom), spectator slot added to both.
  7. The ruled slot sum Sum_k f(R_k) (owner 2026-11-30), R_k the telescoping
     conditional-expectation ratios of front F3.
Item 3: is the '3' of the electron reading the strand count, the writhe or 3 lk?

Run from the repository root:
    python3 computations/probes/mtower/f5_stabilization_audit_probe.py
"""
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401
import sys
from itertools import product
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "computations"))
sys.path.insert(0, str(ROOT / "computations" / "substrate"))
sys.path.insert(0, str(ROOT / "computations" / "qbeta"))
sys.path.insert(0, str(ROOT / "computations" / "probes" / "local_hamiltonian"))
sys.path.insert(0, str(ROOT / "computations" / "probes" / "mtower"))
from _precision import set_compute_dps, COMPUTE_DPS  # noqa: E402

set_compute_dps()
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from _li_2_q_util import load_q_50dps  # noqa: E402
import mass_at_3A_proper as M  # noqa: E402
import exact_atom_trace as X  # noqa: E402
import f3_presentation_invariance_probe as F3  # noqa: E402

Q = sp.symbols("q", positive=True)
H = Q - 1 / Q
TWO = Q + 1 / Q                       # [2]
ZD = Q ** 3 / (Q ** 2 + 1)
ZBAR = sp.simplify(ZD - H)
q0, qi0, _z0 = load_q_50dps()
f = M.tower_term_li2q


def ev(expr):
    """Exact sympy expression in q -> mpf at q0 (COMPUTE_DPS)."""
    return mp.mpf(sp.N(expr.subs(Q, sp.Float(mp.nstr(q0, COMPUTE_DPS + 10), COMPUTE_DPS + 10)),
                       COMPUTE_DPS))


def e(v, n=20):
    return mp.nstr(v, n)


# --------------------------------------------------------------- R-matrix rep, exact -------

R2 = sp.zeros(4, 4)                   # basis b0*2+b1, 0 = u, 1 = d
R2[0, 0] = Q; R2[3, 3] = Q
R2[2, 1] = 1; R2[1, 2] = 1; R2[2, 2] = H   # ud -> du ; du -> ud + h du


def gen(i, n, sign=1):
    """rho(s_i^{sign}) on (C^2)^{(x)n}, generators numbered from 0."""
    Ri = R2 if sign == 1 else R2.inv()
    out = Ri
    if i > 0:
        out = sp.kronecker_product(sp.eye(2 ** i), out)
    if n - i - 2 > 0:
        out = sp.kronecker_product(out, sp.eye(2 ** (n - i - 2)))
    return out


def rho(word, n):
    """word: list of (g, sign)."""
    m = sp.eye(2 ** n)
    for g, s in word:
        m = m * gen(g, n, s)
    return m


def Kn(n):
    k = sp.diag(Q, 1 / Q)
    out = k
    for _ in range(n - 1):
        out = sp.kronecker_product(out, k)
    return out


def tau(word, n):
    return sp.simplify((Kn(n) * rho(word, n)).trace() / TWO ** n)


def writhe(word):
    return sum(s for _, s in word)


def ring_mass(word, n):
    return sp.simplify(TWO ** n * Q ** (-2 * writhe(word)) * tau(word, n))


def proj_weight(n, n_up, first=None):
    """Projector onto basis states with n_up 'u' among the first `first` strands."""
    first = n if first is None else first
    d = []
    for bits in product([0, 1], repeat=n):
        d.append(1 if sum(1 for b in bits[:first] if b == 0) == n_up else 0)
    return sp.diag(*d)


def eps_flavour(word, n):
    """(q^{-1} tr_{W_n}(X) - q tr_{W_p}(X)) / [2]^3 written as the pivotal form
    (Tr(K P_n X) - Tr(K P_p X)) / [2]^n with W_p/W_n the T3 = +-1/2 sectors of the
    FIRST THREE strands (extra strands are idle spectators, weighted by K)."""
    Pp = proj_weight(n, 2, first=3)
    Pn = proj_weight(n, 1, first=3)
    X_ = rho(word, n)
    K = Kn(n)
    return sp.simplify(((K * Pn * X_).trace() - (K * Pp * X_).trace()) / TWO ** n)


# ---------------------------------------------------------------- the audit ----------------

def main():
    print(f"q0 = {e(q0, 25)}   dps = {mp.mp.dps}")
    print(f"z = {e(ev(ZD))}   zbar = tau(s^-1) = {sp.factor(ZBAR)} = {e(ev(ZBAR))}   [2] = {e(ev(TWO))}")
    print(f"framing check  [2] q^-2 z = {sp.simplify(TWO * Q ** -2 * ZD)},  [2] q^2 zbar = {sp.simplify(TWO * Q ** 2 * ZBAR)}"
          "   (Lean framing_pos_stab / framing_neg_stab)")

    # ---- can ONE normalisation c^n b^wr tau be invariant under S0, S+ and S- together? ----
    cs, bs = sp.symbols("c b", positive=True)
    sol_pm = sp.solve([cs * bs * ZD - 1, cs / bs * ZBAR - 1], [cs, bs], dict=True)
    print(f"  S+ and S- invariance of c^n b^wr tau force {sol_pm}  (c = [2], b = q^-2: the ring mass)")
    print(f"  S0 additionally needs c = 1, i.e. z*zbar = 1; z*zbar = {sp.factor(ZD * ZBAR)} = {e(ev(ZD * ZBAR))} != 1"
          "  -> no normalisation of this family is invariant under all three moves")
    print("  (a split unknot carries the factor [2]; the component-reduced m/[2]^c, c = #components, is invariant"
          " under all three but is not of the form c^n b^wr)")

    # ---- representation checks against the corpus ----
    el = [(0, 1), (1, 1), (0, 1)]
    tauE = Q ** 3 * (Q ** 4 + 1) / (Q ** 2 + 1) ** 2
    print("\n== checks against the corpus ==")
    print(f"  tau(s0 s1)                = {sp.factor(tau([(0, 1), (1, 1)], 3))}   (z^2 = {sp.factor(ZD**2)})")
    print(f"  tau(s0 s1 s0) - tau_e     = {sp.simplify(tau(el, 3) - tauE)}")
    V3 = [(0, 1), (1, -1)] * 3
    P = Q**12 - 3*Q**10 + 3*Q**8 - 5*Q**6 + 3*Q**4 - 3*Q**2 + 1
    fV3 = (Q**2 - 1) * P / (Q**4 * (Q**2 + 1)**3)
    epsV3 = eps_flavour(V3, 3)
    print(f"  eps_flavour(V^3) - fV3    = {sp.simplify(epsV3 - fV3)}")
    # cross-check exact trace against the production mp Ocneanu trace
    num = X.tr_word([(1, 0, 0), (1, 0, 1), (1, 0, 0)], 3)
    print(f"  |tau_e(sympy) - exact_atom_trace.tau| = {e(abs(ev(tauE) - num), 3)}")

    rows = []   # (map, move, verdict, number)

    # ---- (1) CAL-1 map on tau and on the ring mass ----
    print("\n== MAP 1: CAL-1  Phi(x) = m_e ln x / ln tau_e  (units of m_e) ==")
    lnTe = sp.log(tauE)
    words = {
        "w = e (s0 s1 s0), n=3": (el, 3),
        "S0: e (x) 1, n=4": (el, 4),
        "S+: e s2, n=4": (el + [(2, 1)], 4),
        "S-: e s2^-1, n=4": (el + [(2, -1)], 4),
    }
    taus = {k: tau(w, n) for k, (w, n) in words.items()}
    mass = {k: ring_mass(w, n) for k, (w, n) in words.items()}
    base = "w = e (s0 s1 s0), n=3"
    for k in words:
        print(f"  {k:<24} tau = {str(sp.factor(taus[k])):<40} tau/tau(w) = {str(sp.factor(taus[k]/taus[base])):<22}"
              f" m = {sp.factor(mass[k])}")
    for k, lab in [("S0: e (x) 1, n=4", "S0"), ("S+: e s2, n=4", "S+"), ("S-: e s2^-1, n=4", "S-")]:
        dphi_tau = ev(sp.log(taus[k] / taus[base]) / lnTe)
        dphi_m = ev(sp.log(mass[k] / mass[base]) / sp.log(mass[base]))
        print(f"  {lab}: dPhi on tau = {e(dphi_tau)} m_e    dPhi on ring mass (CAL-1 re-pinned on m_e ring) = {e(dphi_m)} m_e")
        rows.append(("CAL-1 Phi on tau", lab, "invariant" if dphi_tau == 0 else "violates", dphi_tau))
        rows.append(("CAL-1 Phi on ring mass", lab, "invariant" if abs(dphi_m) < mp.mpf(10) ** (-COMPUTE_DPS + 5) else "violates", dphi_m))
    c = sp.symbols("c", positive=True)
    dphi_c = sp.simplify(sp.log(c * taus[base]) / sp.log(c * tauE) - 1)
    print(f"  Rc (tau -> c tau, calibration re-pinned on c tau_e): Phi(c tau(w)) = m_e exactly (w = e); "
          f"for a generic x: Phi_c(x) = m_e (ln c + ln x)/(ln c + ln tau_e)")
    x2 = sp.Rational(2)
    dphi_c2 = ev(sp.log(2 * x2) / sp.log(2 * tauE) - sp.log(x2) / lnTe)
    print(f"  Rc at c = 2, x = 2: Phi_2(2) - Phi(2) = {e(dphi_c2)} m_e   [Phi(1) = 0 pins c = 1: Lean additive_eq_log]")
    rows.append(("CAL-1 Phi", "Rc", "violates (pinned by Phi(1)=0, tau(1)=1)", dphi_c2))
    _ = dphi_c

    # ---- (2) E_0 ----
    rows.append(("E_0 = m_e/(q(q-1)), tower-summed E_0", "S0,S+,S-,Rc", "n/a: no trace argument", mp.mpf(0)))

    # ---- (3) scored Q_beta = |eps_flavour(V^3)| E_0 ----
    print("\n== MAP 3: scored Q_beta = |eps_flavour(X)| E_0, X = V^3 = (s0 s1^-1)^3 ==")
    epsw = {
        "S0": eps_flavour(V3, 4),
        "S+": eps_flavour(V3 + [(2, 1)], 4),
        "S-": eps_flavour(V3 + [(2, -1)], 4),
    }
    print(f"  eps(V^3)        = {e(ev(epsV3))}")
    for lab, val in epsw.items():
        r = sp.simplify(val / epsV3)
        print(f"  {lab}: eps = {e(ev(val))}   eps/eps(V^3) = {sp.factor(r)} = {e(ev(r))}")
        rows.append(("Q_beta scored |eps_fl(V^3)| E_0", lab,
                     "invariant" if sp.simplify(r - 1) == 0 else "violates", ev(r) - 1))
    rows.append(("Q_beta scored |eps_fl(V^3)| E_0", "Rc", "violates (linear in tau: x c)", mp.mpf(1)))

    # ---- (4) Form A ----
    rows.append(("Q_beta form A |h(h-2)/2| E_0", "S0,S+,S-", "n/a: closed form, no word argument", mp.mpf(0)))

    # ---- (5) M_tower on the deuteron, production slots ----
    print("\n== MAP 5/6: M_tower (mass_from_tower_safe, cross_mode='full'), deuteron 2H, exact slots ==")
    zmp = q0 ** 3 / (q0 ** 2 + 1)
    zbmp = zmp - (q0 - qi0)

    def tower(V):
        n = len(V)
        desc = abs(mp.fprod(V))
        single = mp.fsum(f(abs(v)) for v in V)
        cross = mp.fsum(zmp ** 2 * f(abs(V[i] * V[j])) for i in range(n) for j in range(i + 1, n))
        return desc, single, cross, desc + single + cross

    W_atom = M.atom_braid_word_3A(1, 1, include_inter=True)
    W_free = M.atom_braid_word_3A(1, 1, include_inter=False)
    n = 6
    Va, Vf = F3.slot_V(W_atom, n), F3.slot_V(W_free, n)
    prod_res = M.binding_3A_tower(1, 1, cross_mode="full")
    ta, tf = tower(Va), tower(Vf)
    print(f"  slots atom = {[e(v, 12) for v in Va]}")
    print(f"  slots free = {[e(v, 12) for v in Vf]}")
    print(f"  exact m_atom = {e(ta[3])}  production = {e(mp.mpf(prod_res['m_atom_tower_H3A']))}")
    print(f"  exact m_free = {e(tf[3])}  production = {e(mp.mpf(prod_res['m_free_tower_H3A']))}")
    print(f"  f(1) = -Li2q(-1) = {e(f(1))}   f(z) = {e(f(zmp))}   f(zbar) = {e(f(zbmp))}")
    moves = {"S0": mp.mpf(1), "S+": zmp, "S-": zbmp}
    for lab, vnew in moves.items():
        sa, sf = tower(Va + [vnew]), tower(Vf + [vnew])
        names = ["desc |prod V|", "single Sum f(|V_i|)", "cross z^2 Sum f(|V_iV_j|)", "M_tower total"]
        for k in range(4):
            d = sa[k] - ta[k]
            ratio = sa[k] / ta[k]
            extra = f"  (x {e(ratio, 12)})" if k == 0 else ""
            print(f"  {lab} atom: d{names[k]:<28} = {e(d)}{extra}")
            v = "invariant" if abs(d) < mp.mpf(10) ** (-COMPUTE_DPS + 5) else "violates"
            rows.append((f"M_tower {names[k]}", lab, v, d))
        dB = (sf[3] - sa[3]) - (tf[3] - ta[3])
        print(f"  {lab} binding: d(m_free - m_atom) = {e(dB)}   (x E_0 for MeV; desc part {e((sf[0]-sa[0])-(tf[0]-ta[0]))},"
              f" single part {e((sf[1]-sa[1])-(tf[1]-ta[1]))}, cross part {e((sf[2]-sa[2])-(tf[2]-ta[2]))})")
        rows.append(("binding_3A_tower m_free - m_atom", lab,
                     "compensated" if abs(dB) < mp.mpf(10) ** (-COMPUTE_DPS + 5) else "violates", dB))
    cc = mp.mpf(2)
    ra = tower([cc * v for v in Va])
    print(f"  Rc (c = 2): M_tower atom {e(ta[3])} -> {e(ra[3])}")
    rows.append(("M_tower total", "Rc", "violates", ra[3] - ta[3]))

    # ---- (7) ruled slot sum Sum f(R_k) ----
    print("\n== MAP 7: ruled slot sum Sum_k f(R_k) (F3 telescoping ratios), deuteron 2H atom element ==")
    x6 = X.word_elem(W_atom, 6)
    R6, N6 = F3.ratios(x6, 6)
    S6 = mp.fsum(f(r) for r in R6)
    print(f"  R = {[e(r, 12) for r in R6]}   Sum f(R) = {e(S6)}")
    x7 = {w + (6,): cval for w, cval in x6.items()}
    R7, _ = F3.ratios(x7, 7)
    S7 = mp.fsum(f(r) for r in R7)
    print(f"  S0: R = {[e(r, 12) for r in R7]}   dSum f(R) = {e(S7 - S6)}  (= f(1) = {e(f(1))})")
    rows.append(("ruled Sum f(R_k)", "S0", "violates (+f(1))", S7 - S6))
    for lab, (cl, dl) in {"S+": (1, 0), "S-": (1, -(q0 - qi0))}.items():
        x7s = X.mul_letter(x7, mp.mpf(cl), mp.mpf(dl), 5)  # s^-1 = s - h
        R7s, _ = F3.ratios(x7s, 7)
        S7s = mp.fsum(f(r) for r in R7s)
        print(f"  {lab}: R = {[e(r, 12) for r in R7s]}   dSum f(R) = {e(S7s - S6)}   d Sum ln R = {e(mp.fsum(mp.log(r) for r in R7s) - mp.fsum(mp.log(r) for r in R6))}")
        rows.append(("ruled Sum f(R_k)", lab, "violates", S7s - S6))
    # rescaling: R_k (k >= 2) are ratios of tau-values -> invariant; R_1 = N_1/N_0 with N_0 = |tau(x)|^2
    print("  Rc: R_k (k>=2) = tau_c(..)/tau_c(..) invariant; R_1 = tau_c(E_1^+E_1)/|tau_c(x)|^2 = 1/c with the code's"
          " N_0 = |tau(x)|^2, = 1 if N_0 := tau_c(E_0^+E_0).")
    rows.append(("ruled Sum f(R_k)", "Rc", "invariant iff N_0 := tau(E_0^+E_0); else R_1 = 1/c", f(1 / cc) - f(1)))

    # ---- item 3: what is the '3'? ----
    print("\n== ITEM 3: the electron '3': strand count vs writhe vs 3 lk ==")
    print("  raw-trace reading: -log_q tau(w) = -wr + E(y)  (Lean electron_energy_split: wr = 3 for e)")
    print("  ring-mass reading: U(1) = -q d/dq log m |_{q=1}  (Lean RingMassLinkingThreeStrand.uAtOne_eq: = 3 lk)")
    tests = [
        ("e = s0 s1 s0", el, 3, 1),
        ("e (x) 1", el, 4, 1),
        ("e s2^-1 (Markov)", el + [(2, -1)], 4, 1),
        ("s0^4 s1  T(2,4)", [(0, 1)] * 4 + [(1, 1)], 3, 2),
        ("(s0 s1^-1)^3 Bor", V3, 3, 0),
    ]
    print(f"  {'word':<20} {'n':>2} {'wr':>3} {'lk':>3} {'U(1) ring':>10} {'3lk':>4}   q d/dq log tau |_1 (raw)")
    for name, w, nn, lk in tests:
        m = ring_mass(w, nn)
        U1 = sp.simplify(-(Q * sp.diff(sp.log(m), Q)).subs(Q, 1))
        wraw = sp.simplify((Q * sp.diff(sp.log(tau(w, nn)), Q)).subs(Q, 1))
        print(f"  {name:<20} {nn:>2} {writhe(w):>3} {lk:>3} {str(U1):>10} {3*lk:>4}   {wraw}")

    # ---- violators table ----
    print("\n== VIOLATORS TABLE (d = change of the map's output under the move; dimensionless or units of m_e / E_0) ==")
    print(f"  {'map':<40} {'move':<12} {'verdict':<52} d")
    for mapn, mv, v, d in rows:
        print(f"  {mapn:<40} {mv:<12} {v:<52} {e(d, 15) if not isinstance(d, str) else d}")


if __name__ == "__main__":
    main()
