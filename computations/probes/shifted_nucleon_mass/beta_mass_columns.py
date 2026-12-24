"""Comparison columns: scored vs vertex-shifted neutron mass on the AME2020 beta- transitions and the 2542 measured masses.

Conditional comparison only (class OneSidedVertexNormalised, exponent 2 underived); scored rows are never replaced.
Usage: beta_mass_columns.py BASE_MASS_TABLE_WITNESS SHIFTED_MASS_TABLE_WITNESS AME_JSON
Exact mpmath arithmetic (set_compute_dps only)."""
import json, sys, statistics as st
import mpmath as mp
from qou_substrate.precision import set_compute_dps
def load(p):
    return {(int(r["Z"]), int(r["N"])): r for r in json.load(open(p))["data"]["rows"]}
def med(v): return st.median(v)
def main(base_p, sh_p, ame_p):
    set_compute_dps()
    B, S = load(base_p), load(sh_p)
    ame = json.load(open(ame_p)); ame = ame if isinstance(ame, list) else next(v for v in ame.values() if isinstance(v, list))
    from codata_constants import M_E_MEV as _CODATA_M_E  # noqa: E402  (registry, bean qou-q5pf)
    me = +_CODATA_M_E
    cols = ["m_symbolic_MeV", "m_ruled_MeV", "m_ruled_em_MeV", "m_ruled_em_twist_MeV"]
    tr = []
    for e in ame:
        z, n = int(e["Z"]), int(e["N"])
        if e.get("beta_decay_energy_estimated") or e.get("beta_decay_energy_keV") is None: continue
        q = mp.mpf(str(e["beta_decay_energy_keV"])) / 1000
        if q <= mp.mpf("0.01"): continue
        if (z, n) in B and (z + 1, n - 1) in B and n >= 2 and z >= 1: tr.append((z, n, q))
    print(f"beta- transitions with AME Q > 0.01 MeV, Z>=1, N>=2, both nuclides tabulated: {len(tr)}")
    print(f"{'column':24s} {'scored med%':>11s} {'shift med%':>10s} {'scored mean%':>12s} {'shift mean%':>11s} {'exo s/sh':>11s}")
    out = {}
    for c in cols:
        rs = {}
        for tag, T in (("scored", B), ("shifted", S)):
            rel, exo, ok = [], 0, 0
            for z, n, q in tr:
                p, d = T[(z, n)].get(c), T[(z + 1, n - 1)].get(c)
                if p in (None, "") or d in (None, ""): continue
                qp = mp.mpf(str(p)) - mp.mpf(str(d)) - me
                rel.append(abs(qp - q) / q * 100); exo += qp > 0; ok += 1
            rs[tag] = (med(rel), sum(rel) / len(rel), exo, ok)
        a, b = rs["scored"], rs["shifted"]
        print(f"{c:24s} {float(a[0]):11.3f} {float(b[0]):10.3f} {float(a[1]):12.3f} {float(b[1]):11.3f} {a[2]:>5d}/{b[2]:<5d}  (n={a[3]})")
    print()
    # masses of the measured nuclei (A>=2): m_obs = Z m_p + N m_n - B_AME, CODATA nucleon masses, AME2020 total binding
    sys.path.insert(0, str(__import__("pathlib").Path(__file__).resolve().parents[2]))
    import _path_bridge  # noqa: F401
    from codata_constants import M_P_MEV_VALIDATION as MP, M_N_MEV_VALIDATION as MN
    mpv, mnv = mp.mpf(str(MP)), mp.mpf(str(MN))
    meas = [e for e in ame if e["A"] >= 2 and not e.get("binding_energy_per_A_estimated") and e.get("binding_energy_total_keV") is not None]
    for c in ("m_symbolic_MeV", "m_ruled_MeV"):
        for tag, T in (("scored", B), ("shifted", S)):
            rel, sg = [], []
            for e in meas:
                r = T.get((int(e["Z"]), int(e["N"])))
                if r is None or r.get(c) in (None, ""): continue
                mo = e["Z"] * mpv + e["N"] * mnv - mp.mpf(str(e["binding_energy_total_keV"])) / 1000
                x = mp.mpf(str(r[c])) - mo
                rel.append(abs(x) / mo * 100); sg.append(x)
            print(f"mass {c:16s} {tag:8s} n={len(rel)} mean|err|={float(sum(rel)/len(rel)):.5f}% median={float(med(rel)):.5f}% mean signed MeV={float(sum(sg)/len(sg)):+.4f}")
if __name__ == "__main__":
    main(*sys.argv[1:4])
