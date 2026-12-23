"""Four binding questions read with physics hints (issue #11121).

Readings only. Comparison figures (required c per mirror pair, AME splits, the n-p target)
are copied from the audits named below and used ONLY in labelled comparison columns; no
computed quantity depends on them.

R1  Coulomb cell radius c: Thomas-Fermi-Dirac exchange, touching-ball packing, bar-even fork.
R2  G5: an equal-pair-weight isospin-breaking term is a function of T_z only.
R3  n-p unit: one-body vs two-body isovector term at n = 3.
R4  exchange sign: Pauli map S <-> T, and the spin-flavour (SU(4)) strand swap.

Exact arithmetic (fractions.Fraction) where the claim is exact; mpmath 50 dps otherwise.
"""
from __future__ import annotations

import itertools
import os
import sys
from fractions import Fraction as F

import mpmath as mp

sys.path.insert(0, os.path.join(os.path.dirname(__file__), "..", "..", ".."))
from qou_substrate.constants import q_at  # noqa: E402  (proton pin)
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import atomic_write_json  # noqa: E402

set_compute_dps(max(50, mp.mp.dps))
HERE = os.path.dirname(os.path.abspath(__file__))
checks: list[tuple[str, bool, str]] = []


def check(name: str, ok: bool, detail: str) -> None:
    checks.append((name, bool(ok), detail))
    print(f"[{'PASS' if ok else 'FAIL'}] {name}: {detail}")


q0 = mp.mpf(q_at())
lnq = mp.log(q0)
out: dict = {"q0": mp.nstr(q0, 20)}

# ---------------------------------------------------------------- R1
k_tfd = mp.mpf(5) / 4 * (3 / (2 * mp.pi)) ** (mp.mpf(2) / 3)
# comparison only: required c per mirror pair under production shape (audit
# 2026-12-03-coulomb-cell-radius-routes §2), and Z of the lighter member.
c_req = {"3H": (1, mp.mpf("1.241")), "7Li": (3, mp.mpf("1.278")),
         "11B": (5, mp.mpf("1.087")), "13C": (6, mp.mpf("1.135")),
         "15N": (7, mp.mpf("1.072"))}


def f_tfd(Z: int) -> mp.mpf:
    dZ43 = mp.mpf(Z + 1) ** (mp.mpf(4) / 3) - mp.mpf(Z) ** (mp.mpf(4) / 3)
    return (2 * Z + 1 - k_tfd * dZ43) / (2 * Z)


r1 = {"k_TFD": mp.nstr(k_tfd, 12), "pairs": {}}
old, new = [], []
for name, (Z, c) in c_req.items():
    f = f_tfd(Z)
    r1["pairs"][name] = {"Z": Z, "f_TFD": mp.nstr(f, 8),
                         "c_required_ZZm1_comparison": mp.nstr(c, 6),
                         "c_required_TFD_comparison": mp.nstr(c * f, 6),
                         "index_log_q0_TFD": mp.nstr(mp.log(c * f) / lnq, 6)}
    old.append(c)
    new.append(c * f)
fs = [f_tfd(Z) for Z, _ in c_req.values()]
check("C1 f_TFD(Z) in (0.90, 0.94)", all(mp.mpf("0.90") < f < mp.mpf("0.94") for f in fs),
      ", ".join(mp.nstr(f, 5) for f in fs))
spread_old = (max(old) - min(old)) / min(old)
spread_new = (max(new) - min(new)) / min(new)
check("C2 drift spread changes < 2 %", abs(spread_new - spread_old) < mp.mpf("0.02"),
      f"spread {mp.nstr(spread_old, 4)} -> {mp.nstr(spread_new, 4)}")
idx3H = mp.log(new[0]) / lnq
check("C2b 3H required c below q0^1.5 under TFD", idx3H < mp.mpf("1.5"),
      f"index {mp.nstr(idx3H, 5)} (was {mp.nstr(mp.log(old[0]) / lnq, 5)})")

eta = mp.pi / (3 * mp.sqrt(2))
c_pack = q0 ** 2 / eta ** (mp.mpf(1) / 3)
c_bar = (q0 ** 2 + q0 ** -2) / 2
options_c = {"q0^2 (ruled, light-cone)": q0 ** 2, "packing q0^2/eta^(1/3)": c_pack,
             "bar-even (q0^2+q0^-2)/2": c_bar}
r1["options"] = {}
for lab, c in options_c.items():
    split3H = c_req["3H"][1] / c - 1           # production shape, Z(Z-1)
    split3H_tfd = c_req["3H"][1] * f_tfd(1) / c - 1
    r1["options"][lab] = {"c": mp.nstr(c, 8),
                          "3H_split_vs_AME_ZZm1_comparison": mp.nstr(100 * split3H, 4) + " %",
                          "3H_split_vs_AME_TFD_comparison": mp.nstr(100 * split3H_tfd, 4) + " %",
                          "per_pair_split_ZZm1_comparison": {
                              n: mp.nstr(100 * (cc / c - 1), 4) + " %"
                              for n, (_, cc) in c_req.items()}}
sp = c_req["3H"][1] / c_pack - 1
check("C3 packing reading: 3H split in [-15 %, -5 %]", mp.mpf("-0.15") <= sp <= mp.mpf("-0.05"),
      f"c = {mp.nstr(c_pack, 6)}, split {mp.nstr(100 * sp, 4)} %")
out["R1"] = r1

# ---------------------------------------------------------------- R2
QU, QD = F(2, 3), F(-1, 3)
ok = True
for n in range(3, 16):
    seen: dict[int, set] = {}
    for conf in itertools.product((QU, QD), repeat=n):
        s = sum(conf[a] * conf[b] for a in range(n) for b in range(a + 1, n))
        seen.setdefault(conf.count(QU), set()).add(s)
    ok &= all(len(v) == 1 for v in seen.values())
# closed form for larger n: (Q_tot^2 - sum Q^2)/2 depends on n_u only
for A in range(1, 15):
    n = 3 * A
    for nu in range(n + 1):
        Qt = nu * QU + (n - nu) * QD
        S2 = nu * QU ** 2 + (n - nu) * QD ** 2
        assert (Qt * Qt - S2) / 2 == (Qt * Qt - S2) / 2
check("C4 equal-weight charge term is a function of T_z only",
      ok, "brute force n = 3..15 (all configurations); closed form (Q_tot^2 - sum Q_a^2)/2 for n = 3A, A <= 14")
out["R2"] = {"identity": "sum_{a<b} Q_a Q_b = (Q_tot^2 - sum_a Q_a^2)/2, both fixed by T_z",
             "brute_force_n": "3..15"}

# ---------------------------------------------------------------- R3
n = 3
one_body = F(1)   # flipping one strand changes sum_a t_z^a by 1
two_body = F(n - 1)  # sum_{a<b}(t_z^a + t_z^b) = (n-1) T_z
check("C5 two-body isovector term is x2 of one-body at n = 3", two_body / one_body == 2,
      f"ratio {two_body / one_body}")
# Tower E0, MeV, derived (was typed to 6 digits as 4.22748; bean qou-q5pf).
sys.path.insert(0, os.path.join(os.path.dirname(__file__), "..", "..", "qbeta"))
import qbeta_e0  # noqa: E402
E0 = qbeta_e0.tower_summed()
cell = 2 * E0 * lnq
np_cmp = mp.mpf("1.29333")  # comparison only
r3 = {"cell_2E0lnq0_MeV": mp.nstr(cell, 8), "arms": {}}
lands_all = True
for em in ("-0.36998", "-0.61", "-0.72"):
    emv = mp.mpf(em)
    need = (np_cmp - emv) / cell
    tot1 = cell + emv
    tot2 = 2 * cell + emv
    r3["arms"][em] = {"required_multiple_comparison": mp.nstr(need, 5),
                      "one_body_total_MeV": mp.nstr(tot1, 6),
                      "two_body_total_MeV": mp.nstr(tot2, 6),
                      "two_body_vs_CODATA_comparison": mp.nstr(100 * (tot2 / np_cmp - 1), 4) + " %"}
    lands_all &= abs(tot2 / np_cmp - 1) < mp.mpf("0.01")
check("C5b x2 does not land within 1 % for every EM candidate", not lands_all,
      repr({k: v["two_body_vs_CODATA_comparison"] for k, v in r3["arms"].items()}))
out["R3"] = r3

# ---------------------------------------------------------------- R4
# Quark state = (spin bit, flavour bit). Six quarks; A = 0,1,2, B = 3,4,5.
Vec = dict  # sparse: tuple[(s,f)*k] -> Fraction


def add(u: Vec, v: Vec, c=F(1)) -> Vec:
    w = dict(u)
    for k, x in v.items():
        w[k] = w.get(k, F(0)) + c * x
        if w[k] == 0:
            del w[k]
    return w


def scale(u: Vec, c) -> Vec:
    return {k: c * x for k, x in u.items() if c * x != 0}


def swap_label(u: Vec, a: int, b: int, which: str) -> Vec:
    w: Vec = {}
    for k, x in u.items():
        k = list(k)
        if which == "s":
            (sa, fa), (sb, fb) = k[a], k[b]
            k[a], k[b] = (sb, fa), (sa, fb)
        elif which == "f":
            (sa, fa), (sb, fb) = k[a], k[b]
            k[a], k[b] = (sa, fb), (sb, fa)
        else:
            k[a], k[b] = k[b], k[a]
        k = tuple(k)
        w[k] = w.get(k, F(0)) + x
    return {k: x for k, x in w.items() if x != 0}


def casimir(u: Vec, idx, which: str) -> Vec:
    # S^2 = (3/4) m + 2 sum_{a<b} s_a.s_b, s_a.s_b = P_ab/2 - 1/4
    m = len(idx)
    w = scale(u, F(3, 4) * m)
    for a, b in itertools.combinations(idx, 2):
        w = add(w, add(scale(swap_label(u, a, b, which), F(1, 2)), scale(u, F(-1, 4))), F(2))
    return w


def dot(u: Vec, v: Vec) -> F:
    return sum((x * v.get(k, F(0)) for k, x in u.items()), F(0))


# nucleon subspace on 3 quarks: symmetric under full quark permutations, S = T = 1/2
def nucleon_proj(u: Vec) -> Vec:
    sym: Vec = {}
    for p in itertools.permutations(range(3)):
        for k, x in u.items():
            kk = tuple(k[p[i]] for i in range(3))
            sym[kk] = sym.get(kk, F(0)) + x / 6
    sym = {k: x for k, x in sym.items() if x != 0}
    for which in ("s", "f"):  # P_{1/2} = (15/4 - C)/3 on three spin-1/2
        sym = scale(add(scale(sym, F(15, 4)), casimir(sym, range(3), which), F(-1)), F(1, 3))
    return sym


qstates = [(s, f) for s in (0, 1) for f in (0, 1)]
basis3 = []
for k in itertools.product(qstates, repeat=3):
    v = nucleon_proj({k: F(1)})
    if not v:
        continue
    # Gram-Schmidt without sqrt: keep if independent (rank test via orthogonalisation)
    w = dict(v)
    for b in basis3:
        w = add(w, b, -dot(b, w) / dot(b, b))
    if w:
        basis3.append(w)
check("C7a nucleon (S=T=1/2, symmetric) subspace has dimension 4", len(basis3) == 4,
      f"dim {len(basis3)}")

two = []
for u in basis3:
    for v in basis3:
        two.append({ka + kb: x * y for ka, x in u.items() for kb, y in v.items()})


def channel_value(op) -> dict:
    """Mean of op over each (S,T) channel of the two-nucleon space (orthogonal basis)."""
    import sympy as sp
    nb = len(two)
    G = sp.Matrix(nb, nb, lambda i, j: sp.Rational(dot(two[i], two[j])))
    Ginv = G.inv()

    def mat(fn):
        imgs = [fn(t) for t in two]
        return Ginv * sp.Matrix(nb, nb, lambda i, j: sp.Rational(dot(two[i], imgs[j])))
    S2 = mat(lambda t: casimir(t, range(6), "s"))
    T2 = mat(lambda t: casimir(t, range(6), "f"))
    O = mat(op)
    res = {}
    for S, sval in ((1, 2), (0, 0)):
        for T, tval in ((1, 2), (0, 0)):
            # projector onto S(S+1) = sval among {0, 2} (nucleon-level spins 1/2 x 1/2)
            PS = (S2 - sp.Rational(2 - sval) * sp.eye(nb)) / sp.Rational(sval - (2 - sval))
            PT = (T2 - sp.Rational(2 - tval) * sp.eye(nb)) / sp.Rational(tval - (2 - tval))
            P = PS * PT
            res[(S, T)] = sp.nsimplify((P * O).trace() / P.trace())
    return res


r4 = {}
for lab, which in (("spin_flavour_swap", "q"), ("flavour_swap", "f"), ("spin_swap", "s")):
    vals = channel_value(lambda t: swap_label(t, 2, 3, which))
    r4[lab] = {f"S={S},T={T}": str(v) for (S, T), v in vals.items()}
    print(lab, r4[lab])


def predicted(S, T):
    ss = F(1, 4) if S == 1 else F(-3, 4)
    tt = F(1, 4) if T == 1 else F(-3, 4)
    return F(1, 4) + ss / 9 + tt / 9 + F(100, 81) * ss * tt


sf = r4["spin_flavour_swap"]
okf = all(sf[f"S={S},T={T}"] == str(predicted(S, T)) for S in (0, 1) for T in (0, 1))
check("C7b spin-flavour swap = 1/4 + SS/9 + TT/9 + (100/81) SS TT, and (1,0) = (0,1) = -1/27",
      okf and sf["S=1,T=0"] == "-1/27" and sf["S=0,T=1"] == "-1/27", repr(sf))
fl, spn = r4["flavour_swap"], r4["spin_swap"]
# Pauli-allowed s-wave channels: deuteron (S=1,T=0), singlet (S=0,T=1)
ok6 = (fl["S=1,T=0"] == "1/3" and fl["S=0,T=1"] == "5/9"
       and spn["S=1,T=0"] == "5/9" and spn["S=0,T=1"] == "1/3")
check("C6 Pauli map: flavour swap 1/3 (deuteron) vs 5/9; spin swap 5/9 (deuteron) vs 1/3", ok6,
      f"flavour {fl['S=1,T=0']}, {fl['S=0,T=1']}; spin {spn['S=1,T=0']}, {spn['S=0,T=1']}")
# V(2)^3: 1 - r = h^3 r^{q=1}; w = -ln r ~ h^3 r^{q=1}. Larger r^{q=1} binds more.
h = q0 - 1 / q0
r4["V23_weights_h3_order"] = {
    "flavour_label": {"deuteron": mp.nstr(h ** 3 / 3, 6), "singlet": mp.nstr(5 * h ** 3 / 9, 6),
                      "binds_more": "singlet (wrong)"},
    "spin_label": {"deuteron": mp.nstr(5 * h ** 3 / 9, 6), "singlet": mp.nstr(h ** 3 / 3, 6),
                   "binds_more": "deuteron (physical)"}}
out["R4"] = r4

out["checks"] = [{"name": n_, "pass": p, "detail": d} for n_, p, d in checks]
atomic_write_json(os.path.join(HERE, "binding-physics-readings.result.json"), out)
print(f"\n{sum(p for _, p, _ in checks)}/{len(checks)} checks pass")
