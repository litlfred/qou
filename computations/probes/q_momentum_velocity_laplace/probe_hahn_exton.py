import json, sys
from pathlib import Path

_HERE = Path(__file__).resolve().parent
_ROOT = _HERE.parents[2]
if str(_ROOT / "tools" / "qou-substrate" / "python") not in sys.path:
    sys.path.insert(0, str(_ROOT / "tools" / "qou-substrate" / "python"))

from mpmath import mp, mpf, nstr
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import atomic_write_json, q0_stamped, WitnessBuilder as _WB
from qou_substrate.constants import q_at  # proton-pinned q0 at full precision (reference-literal ratchet)
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

set_compute_dps()
q0 = q_at(mp.dps); q = 1 / q0


def poch(a, n):
    r = mpf(1)
    for i in range(n):
        r *= 1 - a * q**i
    return r


def F(t, nu, N=400):  # 1phi1(0;q^(nu+1);q,q t), t = x^2
    b = q**(nu + 1); s = mpf(0); term = mpf(1); z = q * t
    tiny = mpf(10) ** (-(mp.dps + 5))
    for n in range(N):
        s += term
        if n > 8 and abs(term) < tiny * (1 + abs(s)):
            break
        term *= -q**n * z / ((1 - q**(n + 1)) * (1 - b * q**n))
    return s


def _interval_cut(fn, lo, hi, tol=mpf("1e-45")):
    """Certified bracket narrowing (safeguarded Illinois cut) on [lo, hi]."""
    flo, fhi = fn(lo), fn(hi)
    for it in range(250):
        if hi - lo <= tol * max(mpf(1), abs(lo), abs(hi)):
            return (lo + hi) / 2
        if it % 3 != 2 and fhi != flo:
            cand = (lo * fhi - hi * flo) / (fhi - flo)
            margin = (hi - lo) / 16
            if lo + margin < cand < hi - margin:
                mid = cand
            else:
                mid = (lo + hi) / 2
        else:
            mid = (lo + hi) / 2
        fmid = fn(mid)
        if fmid == 0:
            return mid
        if (flo < 0) == (fmid < 0):
            lo, flo = mid, fmid
            fhi = fhi / 2
        else:
            hi, fhi = mid, fmid
            flo = flo / 2
    return (lo + hi) / 2


def zeros(nu, K=8):
    out = []; t = mpf("0.05"); prev = F(t, nu)
    step = mpf("1.02")
    while len(out) < K:
        t2 = t * step; cur = F(t2, nu)
        if prev * cur < 0:
            out.append(_interval_cut(lambda u: F(u, nu), t, t2))
        t, prev = t2, cur
    return out


def main() -> int:
    with mp.workdps(max(50, mp.dps)):
        res = {}
        for nu in (mpf(0), mpf(1) / 2, mpf(1)):
            z = zeros(nu); r = [z[i + 1] / z[i] for i in range(len(z) - 1)]
            res[f"nu={nu}"] = {
                "ratios": [nstr(x, 8) for x in r],
                "dev_from_q0_pct": [nstr(100 * (x / q0 - 1), 4) for x in r],
                "t2_over_t1": nstr(r[0], 10),
            }
        res["q0"] = nstr(q0, 12); res["q0^2,q0^3,q0^4"] = [nstr(q0**k, 8) for k in (2, 3, 4)]
    stamped = q0_stamped(res, "proton")
    print(json.dumps(res, indent=1, default=_mpf_strict_json_default))
    atomic_write_json(_HERE / "hahn-exton.witness.json", _WB.stamp_staleness_metadata(stamped, script_path=__file__, engine="mpmath", q0_anchor="proton"), indent=1)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
