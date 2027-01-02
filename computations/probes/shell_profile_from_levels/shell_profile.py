"""Arms P and Q of PREREGISTRATION.md: the shell energy between closures from the model's levels.

Runs the scoring of ../davies_nix_missing_terms/missing_terms.py with another spherical shell energy. Read-only.
"""
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
SRC = HERE.parent / "davies_nix_missing_terms" / "missing_terms.py"
text_src = SRC.read_text(encoding="utf-8")
OLD = 's0 = L["s_td_ms"][z] + L["s_td_ms"][n] if z < 215 and n < 215 else M(0)\n'
CUT = 'A, B = {"A1"'
if text_src.count(OLD) != 1 or text_src.count(CUT) != 1:
    raise RuntimeError("missing_terms.py changed")
text_src = text_src[: text_src.index(CUT)].replace(
    OLD, OLD + "        if SHELL:\n            s_new = SHELL[0](z, n)\n            base += s_new - s0\n            s0 = s_new\n")
SHELL: list = []
h = {"__name__": "missing_terms", "__file__": str(SRC), "SHELL": SHELL}
exec(compile(text_src, str(SRC), "exec"), h)  # noqa: S102
mp, M, L = h["mp"], h["M"], h["L"]
from bcs_alpha_preformation_probe import twice_nilsson_centroid  # noqa: E402

q0 = L["q0"]
RHO = mp.sqrt((q0 + 1 / q0) * (q0 ** 2 + 1 + q0 ** -2) / (q0 ** 3 + q0 + 1 / q0 + q0 ** -3))
CK, DT = RHO * (q0 - 1) / 2, (q0 - 1) / (4 * q0 ** 2)
HW = M(5) / 4 * L["hbar_c"] ** 2 / (L["m_p_pred"] * L["r0_fcc_fm"] ** 2) * mp.cbrt(M(3) / 2)

LEV = []
for nn in range(13):
    for ell in range(nn % 2, nn + 1, 2):
        LEV.append(((twice_nilsson_centroid(M(1), CK, DT, (nn, ell, True)) + 3) / 2, 2 * ell + 2))
        if ell:
            LEV.append(((twice_nilsson_centroid(M(1), CK, DT, (nn, ell, False)) + 3) / 2, 2 * ell))
LEV.sort()
SUM = [M(0)]
for e, d in LEV:
    for _ in range(d):
        SUM.append(SUM[-1] + e)
SUM = SUM[:259]
if max(max(k) for k in L["b_sph_dn_droplet"]) > 184:
    raise RuntimeError("a nucleus lies above 184")
CL = (0, 2, 8, 20, 28, 50, 82, 126, 184, 258)


def so_curve(m):
    """Curve through 28, 50, ... at nucleon number m: solve 3 m = n^3 + 5 n."""
    n = mp.findroot(lambda y: y ** 3 + 5 * y - 3 * m, mp.cbrt(3 * M(m)) + M(1) / 10)
    k = n - 1
    return (k * n ** 2 * (k + 2) + 4 * n * (2 * k + 3 - DT * k * (k - 1) - 2 * CK * k)) / 4


def ho_curve(m):
    """Curve through 2, 8, 20, 40: solve 3 m = x^3 - x."""
    x = mp.findroot(lambda y: y ** 3 - y - 3 * m, mp.cbrt(3 * M(m)) + 1)
    return (x ** 4 - x ** 2) / 4


def profile(curve28):
    s = [M(0)] * 259
    for a, b in zip(CL, CL[1:]):
        g = so_curve if a >= 28 else curve28 if a == 20 else ho_curve
        y = {m: (g(m) if m else M(0)) - SUM[m] for m in range(a, b + 1)}
        for m in range(a, b + 1):
            f = M(m - a) / (b - a)
            s[m] = y[m] - (1 - f) * y[a] - f * y[b]
        # the levels close at 184 but not at 258; no nucleus of the table lies there (checked below)
        if a not in (0, 20, 184) and max(abs(y[a]), abs(y[b])) > M(10) ** -20:
            raise RuntimeError(f"curve misses a closure: {a} {b} {y[a]} {y[b]}")
    return s


S = profile(so_curve)
S_HO = profile(ho_curve)
TD = L["s_td_ms"]
LINE = [M(0)] * 215
for a, b in zip(CL, CL[1:]):
    # the end value at 258 lies outside the table; the table's own rule gives it
    hi = TD[b] if b < 215 else M(36) * L["e_td_mev"]
    for m in range(a, min(b, 214) + 1):
        f = M(m - a) / (b - a)
        LINE[m] = (1 - f) * TD[a] + f * hi


def arm(s, keep):
    def shell(z, n):
        if z >= 215 or n >= 215:
            return M(0)
        v = HW / mp.cbrt(M(z + n)) * (s[z] + s[n])
        return v + (LINE[z] + LINE[n] if keep else M(0))
    return shell


def smoothed(width):
    """Depth check only: shell energy from a Gaussian average of width `width`, polynomial order 6, at float precision."""
    import numpy as np  # float64-ok: diagnostic, feeds no arm
    e = np.array([float(x) for x, _ in LEV]); d = np.array([x for _, x in LEV])
    grid = np.linspace(-5.0, 11.0, 8001); st = grid[1] - grid[0]
    y = ((grid[:, None] - e[None, :]) / width) ** 2
    dens = (np.exp(-y) * (35 / 16 - 35 / 8 * y + 7 / 4 * y * y - y ** 3 / 6) * d).sum(1) / (width * np.sqrt(np.pi))
    num = np.cumsum(dens) * st - dens * st / 2; en = np.cumsum(dens * grid) * st - dens * grid * st / 2
    k = int(np.argmax(num > 230)); u = np.interp(np.arange(200), num[:k], en[:k])
    return [u[m] - float(SUM[m]) for m in range(200)]


if __name__ == "__main__":
    out = {"levels": {"C": mp.nstr(CK, 12), "D": mp.nstr(DT, 12), "hbar_omega_prefactor_MeV": mp.nstr(HW, 10)}, "bands": {}}
    sm = {w: smoothed(w) for w in (1.0, 1.2, 1.5)}
    for a, b in zip(CL[3:], CL[4:-1]):
        mid = (a + b) // 2
        row = {"lowest_S": mp.nstr(min(S[a:b + 1]), 6), "highest_S": mp.nstr(max(S[a:b + 1]), 6), "mid_S": mp.nstr(S[mid], 6)}
        for w, v in sm.items():
            row[f"mid_smoothed_{w}"] = f"{v[mid] - (v[a] + v[b]) / 2:.3f}"
        row["mid_table_in_same_unit_at_A_2.5M"] = mp.nstr((TD[mid] - LINE[mid]) * mp.cbrt(M(5) / 2 * mid) / HW, 6)
        out["bands"][f"{a}-{b}"] = row
        print(a, b, row)
    A = {"A1", "A2", "A3"}
    for nm, fn in {"now": None, "P": arm(S, True), "Q": arm(S, False), "P with the other curve on 20-28": arm(S_HO, True)}.items():
        SHELL[:] = [fn] if fn else []
        for lab, on in (("", set()), (" + A", A)):
            r = h["text"](h["score"](on))
            out[nm + lab] = r
            print(nm + lab, {k: v[:7] if isinstance(v, str) else v for k, v in r.items() if not isinstance(v, dict)})
            print("    ", {k: (v["Q_nuclear_MeV"][:6], v["log10_T_ratio"][:6]) for k, v in r.items() if isinstance(v, dict)}, flush=True)
    SHELL[:] = []
    out["shell_part_of_decay_energy_MeV"] = {
        nuc: {nm: mp.nstr(fn(w["Z"] - 2, w["N"] - 2) - fn(w["Z"], w["N"]), 6) for nm, fn in
              (("table", lambda z, n: TD[z] + TD[n]), ("P", arm(S, True)), ("Q", arm(S, False)))}
        for nuc, w in L["wkb_derived_rows"].items()}
    print(out["shell_part_of_decay_energy_MeV"])
    h["atomic_write_json"](HERE / "shell-profile.json", out)
