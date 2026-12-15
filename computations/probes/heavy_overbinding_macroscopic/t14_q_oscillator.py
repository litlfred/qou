"""T14 of PREREGISTRATION.md (Addendum 11): U_q(3) > SO_q(3) q-oscillator shells at q0, corpus spin-orbit C = -(q0-1).

Spectrum (Bonatsos et al., quant-ph/9909002 eq. 3) plus C <l.s>, in units of hbar omega; Strutinsky shell energy
by the D12a Kruppa routine (no continuum). Model-internal; no measured value enters. q0 from the corpus pin.
"""
import json, sys
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
from pathlib import Path
import numpy as np
import mpmath as mp
HERE = Path(__file__).resolve().parent
SCA = HERE.parent / "shell_coulomb_attribution"
sys.path.insert(0, str(SCA))
sys.argv = ["x"]
import shell_coulomb_attribution_probe as P
import kruppa_radius_probe as K
mp.mp.dps = 40
Q0 = mp.mpf(P.Q0)

def spectrum(q, C, nmax=14):
    qn = lambda x: (q ** x - q ** (-x)) / (q - 1 / q)
    lev = []
    for n in range(nmax + 1):
        for l in range(n, -1, -2):
            base = qn(n) * q ** (n + 1) - (q * (q - 1 / q) / qn(2)) * qn(l) * qn(l + 1)
            for j2 in ([1] if l == 0 else [2 * l + 1, 2 * l - 1]):
                ls = mp.mpf(l) / 2 if j2 == 2 * l + 1 else -mp.mpf(l + 1) / 2
                lev.append((float(base + C * ls), j2 + 1, n, l, j2))
    lev.sort()
    return lev

def gaps(lev, nmax_part=184, top=10):
    cum, out = 0, []
    for i in range(len(lev) - 1):
        cum += lev[i][1]
        if cum > nmax_part:
            break
        out.append((lev[i + 1][0] - lev[i][0], cum))
    out.sort(reverse=True)
    return [(c, round(g, 4)) for g, c in out[:top]]

res = {}
for label, q in (("q0", Q0), ("sqrt_q0_secondary", mp.sqrt(Q0))):
    C = -(Q0 - 1)
    lev = spectrum(q, C)
    e = np.array([x[0] for x in lev]); d = np.array([x[1] for x in lev])
    g10 = gaps(lev)
    magic = {2, 8, 20, 28, 50, 82, 126}
    hits = sorted(magic & {c for c, _ in g10})
    dB = {}
    for nm, (Z, N) in {"208Pb": (82, 126), "132Sn": (50, 82), "48Ca": (20, 28), "40Ca": (20, 20)}.items():
        A = Z + N
        hw = float(P.hbar_omega(A))
        ee = e * hw
        gam = 1.2 * hw
        empty = (np.array([ee[0]]), np.array([0]))  # no continuum: a zero-weight placeholder level
        dz = K.kruppa_dE((ee, d), empty, Z, gam)[0]
        dn = K.kruppa_dE((ee, d), empty, N, gam)[0]
        dB[nm] = -(dz + dn)
    res[label] = {"q": mp.nstr(q, 12), "C": mp.nstr(C, 12), "top10_gaps_particle_number_and_gap_hw": g10,
                  "magic_hits": hits, "n_hits": len(hits), "dB_MeV": dB,
                  "first_levels": [(round(x[0], 4), x[2], x[3], f"{x[4]}/2") for x in lev[:30]]}
(HERE / "t14-q-oscillator.json").write_text(json.dumps(res, indent=1, default=_mpf_strict_json_default))
print(json.dumps({k: {kk: v[kk] for kk in ("top10_gaps_particle_number_and_gap_hw", "magic_hits", "dB_MeV")} for k, v in res.items()}, indent=1, default=_mpf_strict_json_default))
