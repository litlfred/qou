"""Second round (PREREGISTRATION.md, Addendum 3). Usage: python3 round2_probe.py U V1 V2 V3a V3b"""
import sys
from fractions import Fraction
from pathlib import Path
from z3 import And, Bool, If, Implies, Not, Or, Real, RealVal, Solver, Sum, sat, set_param

from total_spin_probe import MAGIC, constrain, mj_groups, with_l


def ls(u):
    return u[2] if u[1] == 2 * u[2] + 1 else -(u[2] + 1)


def one_object(k):
    """Exact set of t > 0 for which the ladder holds. Levels are linear in t."""
    g = with_l(mj_groups())
    line = lambda u: (Fraction(u[0]), Fraction(u[0] * (u[0] + 1) - u[2] * (u[2] + 1) - k * ls(u)))

    def ok(t):
        v = [sorted(a + b * t for a, b in map(line, x)) for x in g]
        mag = min(q[0] - p[-1] for p, q in zip(v, v[1:]))
        mi = max([b - a for x in v[:7] for a, b in zip(x, x[1:])])
        return mag > mi
    lines = [line(u) for x in g for u in x]
    diffs = sorted({(a1 - a0, b1 - b0) for a0, b0 in lines for a1, b1 in lines})
    pts = {Fraction(0)}
    for i, (a, b) in enumerate(diffs):
        if b and -a / b > 0:
            pts.add(-a / b)
        for a1, b1 in diffs[:i]:
            if b != b1 and (a1 - a) / (b - b1) > 0:
                pts.add((a1 - a) / (b - b1))
    pts = sorted(p for p in pts if p <= 1)
    runs = []
    for p, q in zip(pts, pts[1:]):
        if ok((p + q) / 2):
            if runs and runs[-1][1] == p and ok(p):
                runs[-1][1] = q
            else:
                runs.append([p, q])
    return len(pts), runs


def cutoffs(k, runs):
    """Seven-largest-gaps test to a cut-off, on the exact breakpoints inside each run."""
    lev = [(n, d, l) for x in with_l([[(n, d) for n in range(10) for d in range(1, 2 * n + 2, 2)]])
           for n, d, l in x]
    line = {u: (Fraction(u[0]), Fraction(u[0] * (u[0] + 1) - u[2] * (u[2] + 1) - k * ls(u)))
            for u in lev}

    def ok(t, cut):
        v = sorted((a + b * t, u[1] + 1) for u, (a, b) in line.items())
        c, gaps = 0, []
        for (e0, n0), (e1, _) in zip(v, v[1:]):
            c += n0
            if c > cut:
                break
            gaps.append((e1 - e0, c))
        gaps.sort(reverse=True)
        return sorted(c for _, c in gaps[:7]) == MAGIC and gaps[6][0] > gaps[7][0]
    low = [u for u in lev if u[0] <= 8]
    diffs = sorted({(line[v][0] - line[u][0], line[v][1] - line[u][1]) for u in low for v in low})
    for lo, hi in runs:
        pts = {lo, hi}
        for i, (a, b) in enumerate(diffs):
            for a1, b1 in diffs[:i] + [(Fraction(0), Fraction(0))]:
                if b != b1 and lo < (a1 - a) / (b - b1) < hi:
                    pts.add((a1 - a) / (b - b1))
        pts = sorted(pts)
        for cut in (126, 140, 168, 184):
            good = [(p, q) for p, q in zip(pts, pts[1:]) if ok((p + q) / 2, cut)]
            merged = []
            for p, q in good:
                if merged and merged[-1][1] == p:
                    merged[-1][1] = q
                else:
                    merged.append([p, q])
            print("  k =", k, "cut-off", cut, [(str(p), str(q)) for p, q in merged], flush=True)


def any_filling(mode, top=8, hold=0):
    lev = with_l([[(n, d) for n in range(top + 1) for d in range(1, 2 * n + 2, 2)]])[0]
    w = [Real(f"w{n}") for n in range(top + 1)]
    f = {d: Real(f"f{d}") for d in range(1, 2 * top + 2, 2)}
    m = Real("m")
    s = Solver(); s.add(m > 0, w[0] == 0, *[a < b for a, b in zip(w, w[1:])])
    ds = sorted(f)
    if mode.startswith("X2"):
        t, c0 = Real("t"), Real("C")
        s.add(t > 0, *[w[n] == n + t * n * (n + 1) for n in range(top + 1)])
        q = lambda a, b: RealVal(Fraction(a, b))
        s.add({"X2a": c0 <= t, "X2b": c0 >= 4 * t,
               "X2c": And(c0 == 2 * t, Or(t < q(1, 36), t > q(1, 28))),
               "X2d": And(c0 == 3 * t, Or(t < q(1, 44), t > q(1, 36)))}[mode])
        e = {u: w[u[0]] - ls(u) * c0 - t * u[2] * (u[2] + 1) for u in lev}
    elif mode in ("V1", "V2"):
        e = {u: w[u[0]] + f[u[1]] for u in lev}
        s.add(*[(f[b] <= f[a]) if mode == "V1" else (f[b] >= f[a]) for a, b in zip(ds, ds[1:])])
    else:
        r = {"V3a": 1, "V3b": 0}[mode]
        e = {u: w[u[0]] - ls(u) - r * u[2] * (u[2] + 1) for u in lev}
    occ = [{u: Bool(f"o{k}_{u}") for u in lev} for k in range(7)]
    for k, o in enumerate(occ):
        s.add(Sum([If(o[u], u[1] + 1, 0) for u in lev]) == MAGIC[k])
        if k:
            s.add(*[Implies(occ[k - 1][u], o[u]) for u in lev])
        s.add(*[Implies(And(o[u], Not(o[v])), e[v] - e[u] >= m) for u in lev for v in lev if u != v])
        ing = {u: And(o[u], Not(occ[k - 1][u])) if k else o[u] for u in lev}
        for u in lev:
            s.add(Implies(ing[u], Or(And(*[Implies(ing[v], e[v] <= e[u]) for v in lev if v != u]),
                                     Or(*[And(ing[v], e[u] < e[v], e[v] < e[u] + m)
                                          for v in lev if v != u]))))
    if hold:
        s.add(*[occ[2][u] == (u[0] <= 2) for u in lev])
        if hold > 1:
            s.add(*[occ[1][u] == (u[0] <= 1) for u in lev])
        mode += f" (first {'two and ' if hold > 1 else ''}three closures are whole shells)"
    c = s.check(); print(mode, c, flush=True)
    if c == sat:
        mo = s.model()
        print("   w", [str(mo.eval(x)) for x in w], "m", mo[m])
        for k in range(7):
            print("   group", k + 1, [u for u in lev if mo.eval(occ[k][u]) and
                                      not (k and mo.eval(occ[k - 1][u]))])


def exact_points(q0):
    """X3: exact q-number levels at roots of q0, scored by the seven largest gaps."""
    from math import isqrt
    big = 10 ** 60
    root = lambda x: Fraction(isqrt(x.numerator * big * big // x.denominator), big)
    lev = with_l([[(n, d) for n in range(10) for d in range(1, 2 * n + 2, 2)]])[0]
    for name, p, h in (("q0", q0, root(q0)), ("q0^(1/2)", root(q0), root(root(q0))),
                       ("q0^(1/4)", root(root(q0)), root(root(root(q0))))):
        nq = lambda d: (h ** d - h ** (-d)) / (h ** 2 - h ** (-2))      # [d/2] in p = h^2
        c = p * (p - 1 / p) / nq(4)
        s2 = nq(1) * nq(3)
        for k in (2, 3):
            out = []
            for cut in (126, 140, 168, 184):
                v = []
                for n, d, l in lev:
                    l2 = nq(2 * l) * nq(2 * l + 2)
                    so = nq(d) * nq(d + 2) - l2 - s2 - (p - 1 / p) ** 2 / nq(4) * l2 * s2
                    v.append((nq(2 * n) * p ** (n + 1) - c * l2 - k * c * so, d + 1))
                v.sort(); tot, gaps = 0, []
                for (e0, n0), (e1, _) in zip(v, v[1:]):
                    tot += n0
                    if tot <= cut:
                        gaps.append((e1 - e0, tot))
                gaps.sort(reverse=True)
                out.append((cut, sorted(x for _, x in gaps[:7])))
            print("X3", name, "k =", k, [(c0, "PASS" if x == MAGIC else x) for c0, x in out], flush=True)


for a in sys.argv[1:]:
    if a == "X3":
        sys.path.insert(0, str(Path(__file__).resolve().parents[3] / "computations/substrate"))
        from q_parameter import Q_50_DIGIT_STR
        exact_points(Fraction(Q_50_DIGIT_STR))
    elif a == "U":
        for k in range(1, 7):
            n, runs = one_object(k)
            print("U k =", k, "breakpoints", n, "t-intervals", [(str(x), str(y), float(x), float(y)) for x, y in runs], flush=True)
            cutoffs(k, runs)
    elif a[-1] in "+*":
        any_filling(a[:-1], hold=1 if a[-1] == "+" else 2)
    else:
        any_filling(a)
