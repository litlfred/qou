"""F9e granularity: per-PAIR ports (adjacent strand pairs (0,1), (1,2) of each nucleon) at k = 1, TL route, with the
Ursell decomposition over nucleon subsets. Per-STRAND ports are identically trivial (Lean `rhat_scalar`).

Pre-registration: briefs/f9e_port_colours_register.md, Addendum. Slot algebra of a pair at k = 1: TL_2 = <1, e>.
E_p(W') from the 2x2 Gram system; R^_p = tau_2(X^+ X)/tau_2(X)^2; per-nucleon pair binding
L = Sum_(nucleons i, pairs p) ln(R^_(i,p)(bound)/R^_p(piece)); stretch: > 0 binds. Couplers as in F9e (pure via the
cable letters; R33 single via cabled letters directly, TL handles any word). Diagnostic only.

Run from the repository root:
    python3 computations/probes/mtower/f9e_pair_ports.py
"""
import sys
from itertools import combinations
from multiprocessing import Pool
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import f9d_port_probe as D  # noqa: E402
import f9c_brunnian_probe as B  # noqa: E402

mp, C, q = D.mp, D.C, D.q
NUCS = {"2H": "pn", "3H": "pnn", "3He": "ppn", "4He": "pnpn"}


def e(v, d=7):
    return mp.nstr(v, d)


def A_(g):
    return [(g, 1), (g, 1)]


def comm(x, y):
    return x + y + B.inv(x) + B.inv(y)


def fat(cp, A):
    if cp == "T1":
        return [(g, 1) for _ in range(A) for g in range(A - 1)]
    if cp == "T2":
        return [x for g in range(A - 1) for x in A_(g)]
    if cp == "B":
        return [(0, 1), (1, -1)] * 3 if A == 3 else comm(comm(A_(0), A_(1)), A_(2)) if A == 4 else []
    if cp == "R33c":
        return [(g, 1) for g in range(A - 1)]
    if cp == "R33K":
        return {2: [(0, 1)], 3: [(0, 1), (1, 1), (0, 1)], 4: [(0, 1), (1, 1), (2, 1), (0, 1), (1, 1), (0, 1)]}[A]
    raise ValueError(cp)


GRAM2 = None


def gram2():
    global GRAM2
    if GRAM2 is None:
        bs = [[], [D.E_(0)]]
        G = mp.matrix(2, 2)
        for x, u in enumerate(bs):
            for y, v in enumerate(bs):
                G[x, y] = D.tau(list(reversed(u)) + v, 2)
        GRAM2 = (G, [D.tau(u, 2) for u in bs])
    return GRAM2


def pair_rhats(word, n):
    Wp = D.P.unframe(word)
    mc = D.module_cols(Wp, n)
    G2, t2 = gram2()
    out = []
    for a in range(n - 1):
        if a % 3 == 2:
            continue                       # only pairs inside a nucleon
        bs = [[], [D.E_(a)]]
        Gn = mp.matrix(2, 2)
        for x, u in enumerate(bs):
            for y, v in enumerate(bs):
                Gn[x, y] = D.tau(u + v, n)
        b = mp.matrix([D.tau_with(mc, u) for u in bs])
        c = mp.lu_solve(Gn, b)
        tX = c[0] * t2[0] + c[1] * t2[1]
        tXX = sum(c[u] * c[v] * G2[u, v] for u in range(2) for v in range(2))
        out.append(tXX / tX ** 2)
    return out


def word_of(spec, fw):
    w = B.base(spec)
    for g, s in fw:
        X = C.R33(3 * g)
        w += X if s == 1 else [C.SINV(gg) for _, _, gg in reversed(X)]
    return w


def job(args):
    spec, fw = args
    return (spec, tuple(fw)), pair_rhats(word_of(spec, fw), 3 * len(spec))


def main():
    print(f"q0 = {e(q, 20)}")
    tasks = set()
    plan = []
    for nm, spec in NUCS.items():
        A = len(spec)
        for cp in ("T1", "T2", "B", "R33c", "R33K"):
            fw = fat(cp, A)
            if cp == "B" and A < 3:
                continue
            for size in range(2, A + 1):
                for T in combinations(range(A), size):
                    sub = "".join(spec[i] for i in T)
                    rw = fw
                    m = A
                    for s_ in sorted(set(range(A)) - set(T), reverse=True):
                        rw = B.delete_strand(rw, m, s_)
                        m -= 1
                    rw = B.free_reduce(rw)
                    tasks.add((sub, tuple(rw)))
                    plan.append((nm, cp, T, sub, tuple(rw)))
    for Y in "pn":
        tasks.add((Y + Y, ()))
    res = {}
    with Pool(4) as pool:
        for key, r in pool.imap_unordered(job, sorted(tasks, key=lambda t: -len(t[0]))):
            res[key] = r
    piece = {Y: res[(Y + Y, ())][:2] for Y in "pn"}
    print("piece pair ports: p", [e(x, 10) for x in piece["p"]], " n", [e(x, 10) for x in piece["n"]])
    for (sub, rw), r in res.items():
        if rw == ():
            dev = max(abs(r[2 * j + t] / piece[Y][t] - 1) for j, Y in enumerate(sub) for t in range(2))
            assert dev < mp.mpf(10) ** -40, (sub, dev)
    print("cluster control (split unions = pieces): passed")

    def Bsub(sub, rw):
        r = res[(sub, rw)]
        return mp.fsum(mp.log(r[2 * j + t] / piece[Y][t]) for j, Y in enumerate(sub) for t in range(2))
    print("\n== per-pair L and Ursell sums (stretch: > 0 binds) ==")
    out = {}
    for nm, spec in NUCS.items():
        A = len(spec)
        for cp in ("T1", "T2", "B", "R33c", "R33K"):
            rows = [p for p in plan if p[0] == nm and p[1] == cp]
            if not rows:
                continue
            Bv = {p[2]: Bsub(p[3], p[4]) for p in rows}
            u = {}
            for S in Bv:
                u[S] = mp.fsum((-1) ** (len(S) - len(T)) * Bv[T] for t in range(2, len(S) + 1) for T in combinations(S, t))
            us = {sz: mp.fsum(v for S, v in u.items() if len(S) == sz) for sz in range(2, A + 1)}
            out[(nm, cp)] = Bv[tuple(range(A))]
            print(f"  {nm:>3} {cp:>5}: L = {e(Bv[tuple(range(A))], 8):>11}   " + "  ".join(f"u{sz} = {e(v, 6)}" for sz, v in us.items())
                  + ("   u4 > u3 > 0: " + str(us.get(4, 0) > us.get(3, 0) > 0) if A == 4 else ""))
    print("\n== per-pair ratios to 2H (L, stretch; AME 3H 3.81, 3He 3.47, 4He 12.72) ==")
    for cp in ("T1", "T2", "R33c", "R33K"):
        b2 = out[("2H", cp)]
        print(f"  {cp:>5}: 2H = {e(b2, 7)}  " + "  ".join(f"{nm}/2H {e(out[(nm, cp)] / b2, 5)}" for nm in ("3H", "3He", "4He")))


if __name__ == "__main__":
    main()
