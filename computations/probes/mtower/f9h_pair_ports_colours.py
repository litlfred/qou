"""Front F9h: per-pair ports at colours k = 1, 2, 3 (research only; nothing adopted).

Pre-registration: computations/probes/mtower/briefs/f9h_pair_ports_register.md (committed first, with the Lean
f9h_pair_port.lean: pairRhat_ge_one, pairRhat_const). Pair slot algebra = span of the channel idempotents P_c of
V_k (x) V_k; E(W) = Sum_c lambda_c P_c; R^_pair = S(1) Sum_c S_c(W)^2/S_c(1) / S(W)^2 (S unnormalised block-tree sums;
the framing scalar and coupler kappa factors cancel). Pair (0,1): path label j2 = c. Pair (1,2): projector
U[:,c] U[:,c]^T from F7's recoupling. Stretch: L > 0 binds. AME diagnostic only.

Engines on unmerged PRs (#10545 F7, #10560 F14): QOU_F7_ENGINE_DIR. Run from the repository root:
    QOU_F7_ENGINE_DIR=... python3 computations/probes/mtower/f9h_pair_ports_colours.py [kmax]
"""
import sys
from functools import lru_cache
from itertools import combinations, product
from multiprocessing import Pool
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import f9e_port_colours_probe as P  # noqa: E402
import f9c_brunnian_probe as Bn  # noqa: E402
from flint import arb, arb_mat  # noqa: E402

E, BE, FB, mp = P.E, P.BE, P.FB, P.mp
H = P.H
NUCS = P.NUCS


def e(v, d=7):
    return mp.nstr(v, d)


@lru_cache(maxsize=None)
def proj12(k, J, c):
    """Projector onto channel c of strands (1,2) on the block multiplicity space M_J (paths (k, j2, J))."""
    plist = E._paths(k, 3)[J]
    d = len(plist)
    M = arb_mat(d, d)
    for i, p in enumerate(plist):
        a, e_, Jr = p[0], p[1], p[2]
        for i2, p2 in enumerate(plist):
            e2 = p2[1]
            if not E._tri(a, c, Jr):
                continue
            ph = -1 if ((a + 2 * k + Jr) // 2) % 2 else 1
            u1 = ph * (E.qint(e2 + 1) * E.qint(c + 1)).sqrt() * E.sixj(a, k, e2, k, Jr, c)
            u0 = ph * (E.qint(e_ + 1) * E.qint(c + 1)).sqrt() * E.sixj(a, k, e_, k, Jr, c)
            M[i2, i] = u1 * u0
    return M


def block_mats(word3, k):
    """{J: matrix of the unframed 3-strand word on M_J} (F14 block_traces, keeping the matrices)."""
    _, B = E.framing(k)
    letters = []
    for c, d, g in word3:
        beta = -d / H
        alpha = 1 - beta
        letters.append((g, alpha * B, beta / B))
    out = {}
    for J, plist in E._paths(k, 3).items():
        dim = len(plist)
        Pm = None
        for g, cp, cm in letters:
            L = E._ops(k, 3, g, 1)[J] * cp + E._ops(k, 3, g, -1)[J] * cm
            Pm = L if Pm is None else Pm * L
        if Pm is None:
            Pm = arb_mat(dim, dim)
            for t in range(dim):
                Pm[t, t] = arb(1)
        out[J] = Pm
    return out


def pair_traces(word3, k):
    """{(pair, c): {J: tr(P_c^pair W|_J)}} and {J: tr W|_J}."""
    Ms = block_mats(word3, k)
    chans = range(0, 2 * k + 1, 2)
    full = {J: sum((M[t, t] for t in range(M.nrows())), arb(0)) for J, M in Ms.items()}
    out = {}
    for c in chans:
        d01, d12 = {}, {}
        for J, M in Ms.items():
            plist = E._paths(k, 3)[J]
            d01[J] = sum((M[t, t] for t, p in enumerate(plist) if p[1] == c), arb(0))
            Pc = proj12(k, J, c)
            PM = Pc * M
            d12[J] = sum((PM[t, t] for t in range(PM.nrows())), arb(0))
        out[("01", c)] = d01
        out[("12", c)] = d12
    return out, full


def pair_ports(spec, fw, k, cyclic):
    """[R^_(i,pair)] for i over nucleons, pair in (01, 12)."""
    A = len(spec)
    if cyclic:
        pi = P.perm(fw, A)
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
    else:
        cycles = [[i] for i in range(A)]

    def Z(i):
        cyc = next(c for c in cycles if i in c)
        r = cyc.index(i)
        w = []
        for j in cyc[r:] + cyc[:r]:
            w += P.NUC[spec[j]]
        return w
    T1c = [BE.block_traces(Z(c[0]), k, H) for c in cycles]
    chans_b = sorted(T1c[0])
    O = {}
    for cc in product(chans_b, repeat=len(cycles)):
        cs = [None] * A
        for ci, cyc in enumerate(cycles):
            for p in cyc:
                cs[p] = cc[ci]
        O[cc] = FB.outer_trace(tuple(cs), fw) if fw else sum((E.qint(p[-1] + 1) for p in BE.outer_paths(tuple(cs))), arb(0))
    # vacuum pair data on one 3-strand block, for S_c(1)/S(1)
    vac_pairs, vac_full = pair_traces([], k)
    out = []
    for i in range(A):
        ci = next(t for t, c in enumerate(cycles) if i in c)
        env = {c: arb(0) for c in chans_b}
        for cc, o in O.items():
            pr = o
            for t in range(len(cycles)):
                if t != ci:
                    pr *= T1c[t][cc[t]]
            env[cc[ci]] += pr
        prs, full = pair_traces(Z(i), k)
        SW = sum((env[J] * full[J] for J in chans_b), arb(0))
        for pair in ("01", "12"):
            num = arb(0)
            for c in range(0, 2 * k + 1, 2):
                Sc = sum((env[J] * prs[(pair, c)][J] for J in chans_b), arb(0))
                # vacuum: S_c(1)/S(1) from the bare block with weights [J+1]
                vc = sum((E.qint(J + 1) * vac_pairs[(pair, c)][J] for J in chans_b), arb(0))
                v1 = sum((E.qint(J + 1) * vac_full[J] for J in chans_b), arb(0))
                num += Sc ** 2 / (vc / v1)
            out.append(num / SW ** 2)
    return out


def subjobs():
    jobs = []
    for nm, spec in NUCS.items():
        A = len(spec)
        for cp in ("T1", "T2", "B", "R33c", "R33K"):
            if cp == "B" and A < 3:
                continue
            fw = {"T1": P.full_twist(A), "T2": P.t2(A), "R33c": P.CYC["R33c"](A), "R33K": P.CYC["R33K"](A),
                  "B": P.BRUN["B3-Bor"] if A == 3 else P.BRUN["B4-Com"] if A == 4 else []}[cp]
            for size in range(2, A + 1):
                for T in combinations(range(A), size):
                    rw = fw
                    m = A
                    for s_ in sorted(set(range(A)) - set(T), reverse=True):
                        rw = Bn.delete_strand(rw, m, s_)
                        m -= 1
                    rw = Bn.free_reduce(rw)
                    sub = "".join(spec[i] for i in T)
                    jobs.append((nm, cp, T, sub, tuple(rw)))
    return jobs


def run(args):
    sub, rw, k = args
    cyclic = bool(rw) and P.perm(list(rw), len(sub)) != list(range(len(sub)))
    r = pair_ports(sub, list(rw), k, cyclic)
    return (sub, rw, k), [mp.mpf(x.mid().str(40, radius=False)) for x in r]


def main():
    kmax = int(sys.argv[1]) if len(sys.argv) > 1 else 3
    plan = subjobs()
    tasks = sorted({(sub, rw, k) for (_, _, _, sub, rw) in plan for k in range(1, kmax + 1)} |
                   {(Y + Y, (), k) for Y in "pn" for k in range(1, kmax + 1)}, key=lambda t: (t[2], -len(t[0])))
    res = {}
    with Pool(4) as pool:
        for key, r in pool.imap_unordered(run, tasks):
            res[key] = r
    for k in range(1, kmax + 1):
        piece = {Y: res[(Y + Y, (), k)][:2] for Y in "pn"}
        print(f"\n===== colour k = {k}: pair ports p {[e(x, 10) for x in piece['p']]}  n {[e(x, 10) for x in piece['n']]} =====")
        dev = max(abs(res[(s, (), k)][2 * j + t] / piece[Y][t] - 1) for (s, rw, kk) in res if rw == () and kk == k
                  for j, Y in enumerate(s) for t in range(2))
        print(f"  cluster control: max |split/piece - 1| = {e(dev, 3)}")
        out = {}
        for nm, spec in NUCS.items():
            A = len(spec)
            for cp in ("T1", "T2", "B", "R33c", "R33K"):
                rows = [p for p in plan if p[0] == nm and p[1] == cp]
                if not rows:
                    continue

                def Bsub(sub, rw):
                    r = res[(sub, rw, k)]
                    return mp.fsum(mp.log(r[2 * j + t] / piece[Y][t]) for j, Y in enumerate(sub) for t in range(2))
                Bv = {p[2]: Bsub(p[3], p[4]) for p in rows}
                u = {S: mp.fsum((-1) ** (len(S) - len(T)) * Bv[T] for t in range(2, len(S) + 1) for T in combinations(S, t))
                     for S in Bv}
                us = {sz: mp.fsum(v for S, v in u.items() if len(S) == sz) for sz in range(2, A + 1)}
                out[(nm, cp)] = Bv[tuple(range(A))]
                flag = ""
                if A == 4:
                    flag = f"   u4>u3>0: {us[4] > us[3] > 0}   with u2>0: {us[2] > 0 and us[4] > us[3] > 0}"
                print(f"  {nm:>3} {cp:>5}: L = {e(Bv[tuple(range(A))], 8):>11}   " + "  ".join(f"u{sz} = {e(v, 6)}" for sz, v in us.items()) + flag)
        for cp in ("T1", "T2", "R33c", "R33K"):
            b2 = out[("2H", cp)]
            print(f"  ratios {cp:>5}: 2H = {e(b2, 7)}  " + "  ".join(f"{nm}/2H {e(out[(nm, cp)] / b2, 5)}" for nm in ("3H", "3He", "4He")))
    print("\n  AME (diagnostic only): 3H/2H 3.81, 3He/2H 3.47, 4He/2H 12.72; u2 : u3 : u4 ~ 1 : 0.8 : 3.5")


if __name__ == "__main__":
    main()
