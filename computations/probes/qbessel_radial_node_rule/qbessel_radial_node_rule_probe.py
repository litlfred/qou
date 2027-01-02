"""q-Bessel radial-node rule (n_r -> lattice dilate n = n_r): sd/pf mirrors and σ.
Preregistered in PREREGISTRATION.md before any run. Reuses the D10 orbital (n_shift) and
shell_f. AME2020 mirror displacements are comparison only. Nothing is wired."""
from __future__ import annotations

import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
for p in (COMP / "substrate", COMP, COMP / "probes", COMP / "probes" / "coulomb_pshell_shape",
          COMP / "probes" / "coulomb_nodeless_shape", COMP.parent / "tools" / "qou-substrate" / "python",
          COMP / "probes" / "coulomb_alpha_one_radius"):
    sys.path.insert(0, str(p))
import mpmath as mp  # noqa: E402
import coulomb_nodeless_shape_probe as D10  # noqa: E402
from coulomb_shape_factor_qbessel_probe import hahn_exton_on_lattice, shell_f  # noqa: E402
from coulomb_energy import alpha_em_hbar_c_mev_fm, nuclear_radius_fm  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default, WitnessBuilder as _WB  # mpf-safe json default (qou-rlqb)
from qou_substrate.witness import q0_stamped  # q0Anchor stamp (qou-rlqb)
set_compute_dps(40)

P = D10.P_STEP
ORDER = [(0, 0, 2), (0, 1, 4), (0, 1, 2), (0, 2, 6), (1, 0, 2), (0, 2, 4), (0, 3, 8)]  # (n_r, l, 2j+1)
ORB = {}


def orb(nr, l):
    if (nr, l) not in ORB:
        ORB[(nr, l)] = D10.orbital(mp.mpf(l) + mp.mpf(1) / 2, nr)
    return ORB[(nr, l)]


def occupation(Z, nodes=True):
    occ, left = {}, Z
    for nr, l, g in ORDER:
        take = min(left, g)
        key = (nr if nodes else 0, l)
        if take:
            occ[key] = occ.get(key, 0) + take
        left -= take
    assert left == 0
    return occ


def density(Z, nodes=True):
    occ = occupation(Z, nodes)
    keys = sorted(set().union(*(orb(*o).keys() for o in occ)))
    rs = [P ** k for k in keys]
    ws = [mp.fsum(n * orb(*o).get(k, 0) for o, n in occ.items()) / Z for k in keys]
    return rs, ws


def main():
    # N0: orthogonality of the n = 0 and n = 1 dilates (nu = 1/2)
    nu = mp.mpf(1) / 2
    s = mp.fsum(P ** (2 * k) * hahn_exton_on_lattice(nu, k, D10.STEP) * hahn_exton_on_lattice(nu, k + 1, D10.STEP)
                for k in range(-90, 200))  # first run used (-60, 120): window too narrow, see audit
    n0 = abs(s) < mp.mpf(10) ** -15
    print("N0 overlap", mp.nstr(s, 5), flush=True)

    fz = {}
    for Z in (8, 9, 14, 15, 19, 20, 21):
        fz[Z] = {"node": shell_f(*density(Z, True))[0], "nodeless": shell_f(*density(Z, False))[0]}
        print(Z, {k: mp.nstr(v, 8) for k, v in fz[Z].items()}, flush=True)
    ame = json.loads((COMP / "data" / "ame2020.json").read_text(), parse_float=str)["entries"]
    B = {(int(e["Z"]), int(e["A"])): mp.mpf(e["binding_energy_total_keV"]) / 1000 for e in ame}
    aHc = alpha_em_hbar_c_mev_fm()

    def EC(Z, A, f):
        return f * Z * (Z - 1) * aHc / (mp.sqrt(mp.mpf(3) / 5) * nuclear_radius_fm(A))

    mirrors, err = {}, {"ball": [], "node": [], "nodeless": []}
    for name, A, Zl in (("17O/17F", 17, 8), ("29Si/29P", 29, 14), ("39K/39Ca", 39, 19), ("41Ca/41Sc", 41, 20)):
        d = B[(Zl, A)] - B[(Zl + 1, A)]
        row = {"AME": d}
        for lab in ("ball", "node", "nodeless"):
            fh = D10.BALL if lab == "ball" else fz[Zl + 1][lab]
            fl = D10.BALL if lab == "ball" else fz[Zl][lab]
            pred = EC(Zl + 1, A, fh) - EC(Zl, A, fl)
            row[lab] = pred
            row[lab + "_err_pct"] = 100 * (pred / d - 1)
            err[lab].append(abs(row[lab + "_err_pct"]))
        mirrors[name] = row
        print(name, {k: mp.nstr(v, 5) for k, v in row.items()}, flush=True)
    mean = {k: mp.fsum(v) / len(v) for k, v in err.items()}
    print("mean |err| %", {k: mp.nstr(v, 4) for k, v in mean.items()})

    # N2: sigma from kappa4 of the Z = 20 closed density
    rs, ws = density(20, True)
    m2 = mp.fsum(w * r ** 2 for r, w in zip(rs, ws))
    m4 = mp.fsum(w * r ** 4 for r, w in zip(rs, ws))
    k4 = m4 / m2 ** 2
    lo, hi = mp.mpf(25) / 21, mp.mpf(5) / 3
    sig = None
    if lo <= k4 <= hi:
        a2, a1, a0 = 15 - 9 * k4, 6 - 18 * k4 / 5, mp.mpf(3) / 7 - 9 * k4 / 25
        disc = a1 ** 2 - 4 * a2 * a0
        roots = [(-a1 + sgn * mp.sqrt(disc)) / (2 * a2) for sgn in (1, -1)] if a2 != 0 else [-a0 / a1]
        sroot = [r for r in roots if r >= 0]
        sig = mp.sqrt(min(sroot)) if sroot else None
    ratio = None
    if sig is not None:
        import coulomb_alpha_one_radius_probe as CA
        cf = mp.cbrt(mp.mpf(3) / (4 * mp.pi * mp.sqrt(2))) * mp.mpf(3) / 2
        sig_over_lam = sig * cf * mp.cbrt(40)
        ratio = sig_over_lam / mp.mpf("0.5879")
    print("kappa4", mp.nstr(k4, 8), "Helm range", mp.nstr(lo, 5), mp.nstr(hi, 5), "sigma/R0", sig, "ratio to law H", ratio)
    checks = {"N0": bool(n0), "N1_node_beats_ball": bool(mean["node"] < mean["ball"]),
              "N2_sigma_within_15pct": bool(ratio is not None and abs(ratio - 1) <= mp.mpf("0.15"))}
    print(json.dumps(checks, default=_mpf_strict_json_default))
    out = {"N0_overlap": mp.nstr(s, 6), "f": {str(Z): {k: mp.nstr(v, 12) for k, v in d.items()} for Z, d in fz.items()},
           "mirrors": {k: {kk: mp.nstr(vv, 8) for kk, vv in v.items()} for k, v in mirrors.items()},
           "mean_abs_err_pct": {k: mp.nstr(v, 6) for k, v in mean.items()},
           "kappa4_Z20": mp.nstr(k4, 12), "sigma_over_R0": None if sig is None else mp.nstr(sig, 10),
           "sigma_ratio_to_lawH": None if ratio is None else mp.nstr(ratio, 8), "checks": checks}
    (HERE / "qbessel-radial-node-rule.witness.json").write_text(json.dumps(
        _WB.stamp_staleness_metadata(q0_stamped({"id": "qbessel-radial-node-rule", "prereg": "PREREGISTRATION.md", "data": out}, "proton"), script_path=__file__, engine="mpmath", q0_anchor="proton"), indent=1, default=_mpf_strict_json_default) + "\n")


if __name__ == "__main__":
    main()
