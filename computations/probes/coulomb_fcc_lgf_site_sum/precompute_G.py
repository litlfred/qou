"""Compute the FCC LGF at the needed orbit classes in parallel (mpmath, dps 18); cache to g_classes.json."""
from qou_substrate.witness import _mpf_strict_json_default
import itertools, json, sys, time
from qou_substrate.precision import set_compute_dps  # noqa: E402
from multiprocessing import Pool
from pathlib import Path
from mpmath import mp
sys.path.insert(0, str(Path(__file__).parent))
import lgf
set_compute_dps(18)
HERE = Path(__file__).parent

def ball(n):
    L = 8
    p = [q for q in itertools.product(range(-L, L + 1), repeat=3) if sum(q) % 2 == 0]
    p.sort(key=lambda q: (q[0]**2 + q[1]**2 + q[2]**2, q)); return p[:n]

def needed():
    pts = ball(39); cl = {(0, 0, 0)}
    for i in range(39):
        for j in range(i + 1, 39):
            cl.add(tuple(sorted(abs(pts[i][k] - pts[j][k]) for k in range(3))))
    nn = [(a, b, 0) for a in (1, -1) for b in (1, -1)] + [(a, 0, b) for a in (1, -1) for b in (1, -1)] + [(0, a, b) for a in (1, -1) for b in (1, -1)]
    for x in [(1, 1, 0)]:
        for e in nn:
            cl.add(tuple(sorted(abs(x[k] + e[k]) for k in range(3))))
    return sorted(cl, key=lambda c: sum(k * k for k in c), reverse=True)

def work(c):
    set_compute_dps(18)
    t = time.time(); v = lgf.G(*c)
    print(c, mp.nstr(v, 16), round(time.time() - t, 1), "s", flush=True)
    return c, mp.nstr(v, 18)

if __name__ == "__main__":
    cl = needed(); print(len(cl), "classes", flush=True)
    with Pool(4) as p:
        res = dict(p.imap_unordered(work, cl))
    (HERE / "g_classes.json").write_text(json.dumps({str(k): v for k, v in res.items()}, indent=1, default=_mpf_strict_json_default) + "\n")
    print("done", flush=True)
