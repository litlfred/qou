#!/usr/bin/env python3
"""Resumable, parallel driver for higgs_lk0_tl_search.py (S4, gap map 7f).

Splits the words of one length into tasks by a 3-letter prefix, runs them on a process pool, and
writes each finished task to OUTDIR/<prefix>.txt, so a killed run resumes where it stopped.
Same filters and exact integer arithmetic as the base probe. Lines: word, Jones, SYMMETRIC/chiral,
d|V/NONSPLIT.

Usage: python3 -I higgs_lk0_tl_search_resumable.py N LENGTH OUTDIR [WORKERS]
       python3 -I higgs_lk0_tl_search_resumable.py merge OUTDIR...
"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))


def load(n):
    src = open(os.path.join(HERE, "higgs_lk0_tl_search.py")).read()
    src = src[:src.index("letters = [(i, s)")]
    g = {"__name__": "tl", "sys": sys}
    saved = sys.argv
    sys.argv = ["x", str(n), "0"]
    exec(compile(src, "higgs_lk0_tl_search.py", "exec"), g)
    sys.argv = saved
    return g


def run_task(args):
    n, length, prefix, outdir = args
    g = load(n)
    letters = [(i, s) for i in range(n - 1) for s in (1, -1)]
    first = prefix[0]
    allowed = [x for x in letters if x >= first]
    seen, lines = set(), []

    def rec(w):
        if len(w) == length:
            if w[0][0] == w[-1][0] and w[0][1] == -w[-1][1]:
                return
            if len({i for i, _ in w}) != n - 1:
                return
            t = tuple(w)
            if t != min(t[k:] + t[:k] for k in range(length)):
                return
            c, lk2 = g["comps_lk"](t)
            if c != 2 or lk2 != 0:
                return
            wr = sum(s for _, s in t)
            J = g["pmul"](g["bracket"](t), {-3 * wr: (-1) ** (wr % 2)})
            key = tuple(sorted(J.items()))
            if key in seen:
                return
            seen.add(key)
            sym = J == {-e: v for e, v in J.items()}
            lines.append(f"{length} {t} {g['fmt'](J)} {'SYMMETRIC' if sym else 'chiral'} "
                         f"{'d|V' if g['divisible'](J) else 'NONSPLIT'}")
            return
        for x in allowed:
            if w and w[-1][0] == x[0] and w[-1][1] == -x[1]:
                continue
            w.append(x)
            rec(w)
            w.pop()

    rec(list(prefix))
    name = "_".join(f"{i}{'p' if s > 0 else 'm'}" for i, s in prefix)
    tmp = os.path.join(outdir, name + ".tmp")
    with open(tmp, "w") as f:
        f.write("\n".join(lines) + ("\n" if lines else ""))
    os.replace(tmp, os.path.join(outdir, name + ".txt"))
    return name, len(lines)


def main():
    if sys.argv[1] == "merge":
        seen = {}
        for d in sys.argv[2:]:
            for fn in sorted(os.listdir(d)):
                if fn.endswith(".txt"):
                    for line in open(os.path.join(d, fn)):
                        parts = line.split(") ")
                        jones = line[line.index("))") + 3:].rsplit(" ", 2)[0]
                        if jones not in seen:
                            seen[jones] = line.rstrip()
        for line in seen.values():
            print(line)
        return
    n, length, outdir = int(sys.argv[1]), int(sys.argv[2]), sys.argv[3]
    workers = int(sys.argv[4]) if len(sys.argv) > 4 else os.cpu_count()
    os.makedirs(outdir, exist_ok=True)
    letters = [(i, s) for i in range(n - 1) for s in (1, -1)]
    tasks = []
    for a in letters[:2]:  # the rotation-minimal word starts with a generator-0 letter
        for b in letters:
            if b < a or (a[0] == b[0] and a[1] == -b[1]):
                continue
            for c in letters:
                if c < a or (b[0] == c[0] and b[1] == -c[1]):
                    continue
                pre = (a, b, c)
                name = "_".join(f"{i}{'p' if s > 0 else 'm'}" for i, s in pre)
                if not os.path.exists(os.path.join(outdir, name + ".txt")):
                    tasks.append((n, length, pre, outdir))
    print(f"{len(tasks)} tasks left", flush=True)
    from multiprocessing import Pool
    with Pool(workers) as p:
        for name, k in p.imap_unordered(run_task, tasks):
            print(name, k, flush=True)
    print("done", flush=True)


if __name__ == "__main__":
    main()
