"""Diagnosis of PREREGISTRATION.md: which part of arm P changes which error. Chooses nothing. Read-only."""
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "shell_profile_from_levels"))
import shell_profile as sp  # noqa: E402

mp, M, L, h = sp.mp, sp.M, sp.L, sp.h
CL, S, TD, LINE, HW = sp.CL, sp.S, sp.TD, sp.LINE, sp.HW
MAXN = 184
PAR = [TD[m] - LINE[m] for m in range(MAXN + 1)]


def joined_means(f):
    """Mean of f over each band, placed at mid-band and joined by straight lines."""
    pts = [(M(a + b) / 2, mp.fsum(f[a + 1:b + 1]) / (b - a)) for a, b in zip(CL, CL[1:]) if b <= MAXN]
    out = []
    for m in range(MAXN + 1):
        if m <= pts[0][0]:
            out.append(pts[0][1])
        elif m >= pts[-1][0]:
            out.append(pts[-1][1])
        else:
            (x0, y0), (x1, y1) = next((p, r) for p, r in zip(pts, pts[1:]) if p[0] <= m <= r[0])
            out.append(y0 + (y1 - y0) * (m - x0) / (x1 - x0))
    return out


MS, MP = joined_means(S), joined_means(PAR)
now = lambda z, n: TD[z] + TD[n]  # noqa: E731
p_arm = sp.arm(S, True)
mean = lambda z, n: HW / mp.cbrt(M(z + n)) * (MS[z] + MS[n]) - MP[z] - MP[n]  # noqa: E731
ARMS = {"now": now, "now + mean part": lambda z, n: now(z, n) + mean(z, n),
        "now + shape part": lambda z, n: p_arm(z, n) - mean(z, n), "P": p_arm}
MAGIC = {2, 8, 20, 28, 50, 82, 126, 184}


def med(v):
    return mp.nstr(h["med"](v), 5) if v else None


def both(v):
    return {"n": len(v), "abs_pct": med([abs(r / e) * 100 for r, e in v]), "signed_MeV": med([r for r, _ in v])}


def errors(shell, sphere):
    sp.SHELL[:] = [shell]
    keep = L["beta2_fcc_zn"]
    if sphere:
        L["beta2_fcc_zn"] = lambda z, n: M(0)
    b, t = h["table"](set())
    L["beta2_fcc_zn"] = keep
    sp.SHELL[:] = []
    bind = {(z, n): (b[z, n] - e, e) for z, n, _a, e in L["nuclides_2542"]}
    alpha = {(z, n): (b[z - 2, n - 2] + b[2, 2] - b[z, n] - e, e) for z, n, _a, _d, e in L["emitters_1051"]}
    beta = {(z, n): (L["qn_t3_mev"] + b[z + 1, n - 1] - b[z, n] - e, e) for z, n, _a, e in L["beta_1009"]}
    return bind, alpha, beta, sum(1 for v in t.values() if v > 0)


def region(n):
    return next((f"N {a}-{b}" for a, b in ((28, 50), (50, 82), (82, 126), (126, 184)) if a < n <= b), "N up to 28")


out: dict = {"scores": {}, "spherical": {}, "beta_split": {}}
for lab, sphere in (("scores", False), ("spherical", True)):
    for name, fn in ARMS.items():
        bi, al, be, nd = errors(fn, sphere)
        out[lab][name] = {"binding": both(list(bi.values())), "alpha": both(list(al.values())), "beta": both(list(be.values())),
                          "deformed": nd}
        print(lab, name, out[lab][name], flush=True)
        if not sphere:
            d = {}
            for (z, n), v in be.items():
                d.setdefault("at a closure" if {z, z + 1, n, n - 1} & MAGIC else "inside bands", []).append(v)
                d.setdefault(region(n), []).append(v)
            out["beta_split"][name] = {k: both(v) for k, v in sorted(d.items())}
            d = {}
            for (z, n), v in bi.items():
                d.setdefault(region(n), []).append(v)
            out["beta_split"][name]["bindings"] = {k: both(v) for k, v in sorted(d.items())}
for name, r in out["beta_split"].items():
    print(name, r)
for name, fn in ARMS.items():
    sp.SHELL[:] = [fn]
    r = h["text"](h["score"](set()))
    out["scores"][name]["half_life_median"] = r["half_life_median_dex"]
    print(name, r["half_life_median_dex"])
sp.SHELL[:] = []
h["atomic_write_json"](HERE / "diagnosis.json", out)
