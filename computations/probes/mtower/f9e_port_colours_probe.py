"""Front F9e: the per-port conditional-expectation fidelity at colours k = 1, 2, 3 (pure fat couplers).

Pre-registration: computations/probes/mtower/briefs/f9e_port_colours_register.md (committed first).
For W = (x)_j W_j . C with C a pure braid of the 3-cables, omega_k(W a) = Sum_c rho_i(c) tr_(M_c)(W_i a) on the slot
commutant (+)_c End(M_c), so E_i(W)|_c = lambda_c W_i|_c with lambda_c = rho_i(c)/[c+1],
rho_i(c) = Sum_(c_-i) prod_(j != i) t_j(c_j) O_C(c). Reversal is the transpose on the path basis, so
R^_(i,k) = ([k+1]^3/A_k^3) Sum_c [c+1] lambda_c^2 t_i^(W+W)(c) / (Sum_c [c+1] lambda_c t_i^W(c))^2,
which equals the whole-word R^_k on a single nucleon. Outer traces by f9e_fat_braid (validated against F7's dense
engine). Stretch ruling: binding increases with excess port resistance. AME diagnostic only.

Engines on unmerged PRs (#10545 F7, #10560 F14): set QOU_F7_ENGINE_DIR to a directory holding
mtower_fusion_engine.py and f10j_c_block_engine.py. Run from the repository root:
    QOU_F7_ENGINE_DIR=... python3 computations/probes/mtower/f9e_port_colours_probe.py [kmax]
"""
import json
import sys
from itertools import product
from multiprocessing import Pool
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import f9e_fat_braid as FB  # noqa: E402
import f2c_gg_bond_links_probe as F2C  # noqa: E402
from flint import arb  # noqa: E402

E, BE, mp = FB.E, FB.BE, F2C.mp
E.set_q(mp.nstr(F2C.q, 90))
H = E.Q() - 1 / E.Q()
OUT = HERE / "f9e_port_colours.jsonl"


def to_arb(word):
    return [(1, arb(mp.nstr(d, 80)), g) for c, d, g in word]


NUC = {"p": to_arb(F2C.WP), "n": to_arb(F2C.WN)}
NUCS = {"2H": "pn", "3H": "pnn", "3He": "ppn", "4He": "pnpn"}


def A_(g):
    return [(g, 1), (g, 1)]


def inv(w):
    return [(g, -s) for g, s in reversed(w)]


def comm(x, y):
    return x + y + inv(x) + inv(y)


def full_twist(A):
    w = []
    for _ in range(A):
        w += [(g, 1) for g in range(A - 1)]
    return w


def t2(A):
    w = []
    for g in range(A - 1):
        w += A_(g)
    return w


BRUN = {"B3-Bor": [(0, 1), (1, -1)] * 3, "B4-Com": comm(comm(A_(0), A_(1)), A_(2))}


def couplers(nm):
    A = len(NUCS[nm])
    out = {"split": [], "T1": full_twist(A), "T2": t2(A)}
    if A == 3:
        out["B3-Bor"] = BRUN["B3-Bor"]
        out["T2+B3-Bor"] = t2(A) + BRUN["B3-Bor"]
    if A == 4:
        out["B4-Com"] = BRUN["B4-Com"]
        out["T2+B4-Com"] = t2(A) + BRUN["B4-Com"]
        out["B4-sub"] = BRUN["B3-Bor"]
        out["T2+B4-sub"] = t2(A) + BRUN["B3-Bor"]
    return out


def ports(nm, cp, k):
    return ports_w(NUCS[nm], couplers(nm)[cp], k)


def ports_w(s, fw, k):
    """Port R^_(i,k) for nucleon species string s and a pure fat coupler word fw."""
    A = len(s)
    T1 = [BE.block_traces(NUC[Y], k, H) for Y in s]
    T2 = [BE.block_traces(list(reversed(NUC[Y])) + NUC[Y], k, H) for Y in s]
    chans = sorted(T1[0])
    O = {cs: (FB.outer_trace(cs, fw) if fw else sum((E.qint(p[-1] + 1) for p in BE.outer_paths(cs)), arb(0)))
         for cs in product(chans, repeat=A)}
    Ak, _ = E.framing(k)
    Nk = E.qint(k + 1) ** 3 / Ak ** 3
    out = []
    for i in range(A):
        rho = {c: arb(0) for c in chans}
        for cs, o in O.items():
            pr = o
            for j in range(A):
                if j != i:
                    pr *= T1[j][cs[j]]
            rho[cs[i]] += pr
        lam = {c: rho[c] / E.qint(c + 1) for c in chans}
        num = sum((E.qint(c + 1) * lam[c] ** 2 * T2[i][c] for c in chans), arb(0))
        den = sum((E.qint(c + 1) * lam[c] * T1[i][c] for c in chans), arb(0))
        out.append(Nk * num / den ** 2)
    return out


# ------------------------------------------------------------------ non-pure couplers (R33 single) ----------
CYC = {"R33c": lambda A: [(g, 1) for g in range(A - 1)],
       "R33K": lambda A: [(0, 1)] if A == 2 else [(0, 1), (1, 1), (0, 1)] if A == 3
       else [(0, 1), (1, 1), (2, 1), (0, 1), (1, 1), (0, 1)]}


def perm(fw, A):
    """pi(p) = final position of the cable starting at position p."""
    at = list(range(A))
    for g, _ in fw:
        at[g], at[g + 1] = at[g + 1], at[g]
    return [at.index(p) for p in range(A)]


def ports_cyclic(nm, cp, k):
    return ports_cyclic_w(NUCS[nm], CYC[cp](len(NUCS[nm])), k)


def ports_cyclic_w(s, fw, k):
    """W = (x)_j W_j . C, C non-pure: slot i's port sees Z_i = W_i W_pi(i) ... W_pi^-1(i) (derived: a in slot i sits
    after C at position i, between W_pi^-1(i) and the closure back to W_i); colours are constant on the cycles of pi."""
    A = len(s)
    pi = perm(fw, A)
    cycles, seen = [], set()
    for p0 in range(A):
        if p0 in seen:
            continue
        cyc, p = [], p0
        while p not in seen:
            seen.add(p)
            cyc.append(p)
            p = pi[p]
        cycles.append(cyc)

    def Z(i):
        cyc = next(c for c in cycles if i in c)
        r = cyc.index(i)
        order = cyc[r:] + cyc[:r]
        w = []
        for j in order:
            w += NUC[s[j]]
        return w
    T1c = [BE.block_traces(Z(c[0]), k, H) for c in cycles]
    chans = sorted(T1c[0])
    Ak, _ = E.framing(k)
    Nk = E.qint(k + 1) ** 3 / Ak ** 3
    O = {}
    for cc in product(chans, repeat=len(cycles)):
        cs = [None] * A
        for ci, cyc in enumerate(cycles):
            for p in cyc:
                cs[p] = cc[ci]
        O[cc] = FB.outer_trace(tuple(cs), fw)
    out = []
    for i in range(A):
        ci = next(t for t, c in enumerate(cycles) if i in c)
        rho = {c: arb(0) for c in chans}
        for cc, o in O.items():
            pr = o
            for t in range(len(cycles)):
                if t != ci:
                    pr *= T1c[t][cc[t]]
            rho[cc[ci]] += pr
        zi = Z(i)
        t1 = BE.block_traces(zi, k, H)
        t2 = BE.block_traces(list(reversed(zi)) + zi, k, H)
        lam = {c: rho[c] / E.qint(c + 1) for c in chans}
        num = sum((E.qint(c + 1) * lam[c] ** 2 * t2[c] for c in chans), arb(0))
        den = sum((E.qint(c + 1) * lam[c] * t1[c] for c in chans), arb(0))
        out.append(Nk * num / den ** 2)
    return out


def job(args):
    nm, cp, k = args
    r = ports_cyclic(nm, cp, k) if cp in CYC else ports(nm, cp, k)
    return {"nucleus": nm, "coupler": cp, "k": k, "R": [x.mid().str(40, radius=False) for x in r],
            "rad": max(float(x.rad()) for x in r)}


def done():
    if not OUT.exists():
        return set()
    return {(r["nucleus"], r["coupler"], r["k"]) for r in map(json.loads, OUT.read_text().splitlines())}


def main():
    kmax = int(sys.argv[1]) if len(sys.argv) > 1 else 3
    have = done()
    jobs = [(nm, cp, k) for k in range(1, kmax + 1) for nm in NUCS for cp in list(couplers(nm)) + list(CYC)
            if (nm, cp, k) not in have]
    print(f"{len(jobs)} jobs", flush=True)
    with Pool(4) as pool:
        for r in pool.imap_unordered(job, jobs):
            with OUT.open("a") as fh:
                fh.write(json.dumps(r) + "\n")
            print(r["nucleus"], r["coupler"], r["k"], [x[:14] for x in r["R"]], flush=True)


if __name__ == "__main__":
    main()
