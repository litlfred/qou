#!/usr/bin/env python3
"""M1 q-strand average of the 4He P1 routings (PREREGISTRATION_QSTRAND.md). 1296 routings = (S_3)^4 relabellings of
the PR 13472 route endpoints; bonded trace per routing in the two-row blocks J <= 2 (r = 4, 5, 6; J >= 3 vanish under
P_(2,1)), cup-cap "over". Checkpointed in probe_qstrand.jsonl; resumable. Ball arithmetic (flint arb).
Run from repo root: python3 -I computations/probes/m1_rank4_cell/probe_qstrand.py [seconds_budget] [workers]"""
import itertools, json, sys, time
from multiprocessing import Pool
from pathlib import Path
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "bond_word_cupcap"))
import flint, bond_word_cupcap_probe as B  # noqa: E402
from flint import arb, arb_mat  # noqa: E402
flint.ctx.prec = 200
q = B.q; d = q + 1/q; h = q - 1/q
BASE = [(1, 2, 3), (2, 5, 6), (2, 1, 7), (3, 8, 9), (3, 4, 10), (3, 0, 11)]
CK = HERE / "probe_qstrand.jsonl"
REP = None


def tbond(a, b):
    gs = list(range(a, b - 1))
    return [("S", g) for g in gs] + [("E", b - 1)] + [("I", g) for g in reversed(gs)]


def trace(route, bonded):
    tot = arb(0)
    for r, (dim, gens, wt) in enumerate(REP.blocks):
        if r < 4:
            continue
        one = arb_mat(dim, dim)
        for i in range(dim):
            one[i, i] = 1
        L = lambda k, g: {"S": gens[g], "I": gens[g] - h * one, "E": q * one - gens[g]}[k]
        acc = one
        after = [[] for _ in range(4)]
        if bonded:
            for blk, a, b in route:
                after[blk] += tbond(a, b)
        for k in range(4):
            e1 = q * one - gens[3 * k]; e2 = q * one - gens[3 * k + 1]; t = d * d - 1
            p3 = one - (d / t) * (e1 + e2) + (1 / t) * (e1 * e2 + e2 * e1)
            acc = acc * (one - p3)
            for kk, g in after[k]:
                acc = acc * L(kk, g)
        tot += wt * sum((acc[i, i] for i in range(dim)), arb(0))
    return tot


def routing(perms):
    m = {}
    for i, p in enumerate(perms):
        for s in range(3):
            m[3 * i + s] = 3 * i + p[s]
    out = []
    for _, a, b in BASE:
        a2, b2 = sorted((m[a], m[b]))
        out.append((b2 // 3, a2, b2))
    return out


def inv(p):
    return sum(1 for i in range(3) for j in range(i + 1, 3) if p[i] > p[j])


def init():
    global REP
    REP = B.TwoRow(12)


def work(idx):
    perms = ALL[idx]
    tb = trace(routing(perms), True)
    return idx, [list(p) for p in perms], sum(inv(p) for p in perms), tb.mid().str(60), tb.rad().str(5)


ALL = list(itertools.product(itertools.permutations(range(3)), repeat=4))

if __name__ == "__main__":
    budget = float(sys.argv[1]) if len(sys.argv) > 1 else 480
    workers = int(sys.argv[2]) if len(sys.argv) > 2 else 4
    done = set()
    if CK.exists():
        for line in CK.read_text().splitlines():
            done.add(json.loads(line)["idx"])
    todo = [i for i in range(len(ALL)) if i not in done]
    print(f"{len(done)} done, {len(todo)} to do", flush=True)
    t0 = time.time()
    with Pool(workers, initializer=init) as pool, CK.open("a") as fh:
        for idx, perms, ninv, mid, rad in pool.imap_unordered(work, todo):
            fh.write(json.dumps({"idx": idx, "perms": perms, "inv": ninv, "tau_bonded_mid": mid, "rad": rad}) + "\n")
            fh.flush()
            if time.time() - t0 > budget:
                pool.terminate()
                break
    print(f"stopped after {time.time()-t0:.0f}s", flush=True)
