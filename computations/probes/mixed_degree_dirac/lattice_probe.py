"""P3/P4 lattice part of PREREGISTRATION.md. mpmath only (no float64), central compute precision. Scope (a). Python: python3 lattice_probe.py
Band: FCC six pair-directions psi in {phi_i +- phi_j}; eps = sum sin^2 psi + (r sum (1-cos psi))^2 (D^dagger D), r>0; baseline = sum 2(1-cos psi)."""
import mpmath as mp, json, sys, os
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "..", "tools", "qou-substrate", "python"))
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj, q0_stamped  # noqa: E402,F401
set_compute_dps()
from qou_substrate.constants import Q_MP  # noqa: E402  (proton pin, full precision)
M = int(sys.argv[1]) if len(sys.argv) > 1 else 48
q0 = Q_MP  # proton pin (display of the anchor only)
h = q0 - 1 / q0
half = mp.mpf(1) / 2
ph = [(i + half) * mp.pi / M for i in range(M)]
cs = [mp.cos(p) for p in ph]; sn = [mp.sin(p) for p in ph]
def eps_kind(kind, r, i, j, k):
    tot_s = mp.mpf(0); tot_w = mp.mpf(0); tot_b = mp.mpf(0)
    for a, b in ((i, j), (j, k), (k, i)):
        cp = cs[a]*cs[b] - sn[a]*sn[b]; sp_ = sn[a]*cs[b] + cs[a]*sn[b]   # psi = phi_a + phi_b
        cm = cs[a]*cs[b] + sn[a]*sn[b]; sm = sn[a]*cs[b] - cs[a]*sn[b]    # psi = phi_a - phi_b
        tot_s += sp_**2 + sm**2; tot_w += (1 - cp) + (1 - cm); tot_b += 2*((1 - cp) + (1 - cm))
    if kind == "base": return tot_b
    return tot_s + (r * tot_w) ** 2
pts = []
for i in range(M):
    for j in range(i, M):
        for k in range(j, M):
            n = len({i, j, k}); w = 6 if n == 3 else (3 if n == 2 else 1); pts.append((i, j, k, w))
tot_w = sum(p[3] for p in pts); assert tot_w == M**3
def quantiles(kind, r):
    v = sorted((eps_kind(kind, r, i, j, k), w) for i, j, k, w in pts); cum = mp.mpf(0); F = []
    for e, w in v: cum += w; F.append((cum / M**3, e))
    return F
def mu(F, f):
    lo, hi = 0, len(F) - 1
    while hi - lo > 1:
        m = (lo + hi) // 2
        if F[m][0] < f: lo = m
        else: hi = m
    return F[hi][1]
def rho(F, f, g, d):
    cont = lambda x: (48 * mp.pi**2 * x / g) ** (mp.mpf(2) / 3)
    return (mu(F, f + d) - mu(F, f - d)) / (cont(f + d) - cont(f - d))
f = mp.mpf(1) / 4; d = mp.mpf("0.0125")
out = {"M": M, "q0": mp.nstr(q0, 12), "h": mp.nstr(h, 8), "h2": mp.nstr(h**2, 8), "rows": {}}
cases = [("base", 0), ("D", 0), ("D", h / 2), ("D", h), ("D", mp.mpf(1))] + [("scan", mp.mpf(x)) for x in ("0.25", "0.4", "0.5", "0.6", "0.75", "0.9")]
for kind, r in cases:
    F = quantiles(kind, r)
    g_phys = 2; g_true = 16 if (kind == "D" and r == 0) else 2
    kind_e = "D" if kind == "scan" else kind
    F = quantiles(kind_e, r) if kind == "scan" else F
    row = {"r": mp.nstr(r, 8), "mu_quarter": mp.nstr(mu(F, f), 8), "rho_g2": mp.nstr(rho(F, f, 2, d), 6), "rho_gtrue": mp.nstr(rho(F, f, g_true, d), 6), "g_true": g_true,
           "rho_f0p05": mp.nstr(rho(F, mp.mpf("0.05"), g_true, mp.mpf("0.0125")), 6)}
    out["rows"][kind + "_r=" + row["r"]] = row; print(kind, row, flush=True)
_awj("mixed-degree-lattice.witness.json", q0_stamped(out, "proton"), indent=1)
