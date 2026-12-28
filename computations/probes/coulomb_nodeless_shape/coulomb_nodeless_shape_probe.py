"""D10: nodeless q-Bessel Coulomb shape factor f(Z) for Z = 3..50 (bean qou-jn4w).

Preregistered in PREREGISTRATION.md (same folder) before any number was computed.
Extends coulomb_pshell_shape_probe.py: protons fill nodeless orbitals 0s, 0p, 0d, ... in order
of l, 2(2l+1) each, nu = l + 1/2, step 1/q0, n = 0. f := E * r_rms (unit charge). AME2020
mirror displacements are the comparison boundary only. mpmath, 40 dps. Nothing is wired.
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

import mpmath as mp

HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
for p in (COMP / "substrate", COMP, COMP / "probes", COMP / "probes" / "coulomb_pshell_shape",
          COMP.parent / "tools" / "qou-substrate" / "python"):
    sys.path.insert(0, str(p))
from q_parameter import Q_50_DIGIT_STR  # noqa: E402
from coulomb_shape_factor_qbessel_probe import hahn_exton_on_lattice, shell_f  # noqa: E402
from coulomb_energy import alpha_em_hbar_c_mev_fm, nuclear_radius_fm  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

mp.mp.dps = 40
STEP = Q_50_DIGIT_STR
P_STEP = 1 / mp.mpf(STEP)
TAIL = mp.mpf(10) ** -25


def orbital(nu, n_shift=0):
    """Normalised shell weights {k: P_k} of J_nu(p^{k+n}; p^2) on radius p^k.
    Same as coulomb_pshell_shape_probe.orbital (that module runs and exits on import)."""
    p = P_STEP
    out, kmin, small = {}, -2, 0
    while small < 4:
        kmin -= 1
        w = p ** (2 * kmin) * hahn_exton_on_lattice(nu, kmin + n_shift, STEP) ** 2
        small = small + 1 if w < TAIL ** 2 else 0
    kmax = int(mp.ceil(2 * mp.log(TAIL) / ((2 + 2 * nu) * mp.log(p)))) + 5 - n_shift
    for k in range(kmin, kmax + 1):
        out[k] = p ** (2 * k) * hahn_exton_on_lattice(nu, k + n_shift, STEP) ** 2
    tot = mp.fsum(out.values())
    return {k: v / tot for k, v in out.items()}

BALL = mp.mpf(3) / 5 * mp.sqrt(mp.mpf(3) / 5)
LMAX = 5
ORB = {l: orbital(mp.mpf(l) + mp.mpf(1) / 2, 0) for l in range(LMAX + 1)}


def occupation(Z):
    occ, left = {}, Z
    for l in range(LMAX + 1):
        take = min(left, 2 * (2 * l + 1))
        if take:
            occ[l] = take
        left -= take
    assert left == 0
    return occ


def f_of(Z):
    occ = occupation(Z)
    keys = sorted(set().union(*(ORB[l].keys() for l in occ)))
    rs = [P_STEP ** k for k in keys]
    ws = [mp.fsum(n * ORB[l].get(k, 0) for l, n in occ.items()) / Z for k in keys]
    return shell_f(rs, ws)[0]


REGISTERED_INPUTS = "d4ab7822f0ba25501a3f0bc3fe60906322e00bd5"  # commit of the registered run (owner ruling 2026-12-27)


def main():
    global hahn_exton_on_lattice, shell_f, alpha_em_hbar_c_mev_fm, nuclear_radius_fm
    sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
    import pinned_inputs  # noqa: E402
    qb = pinned_inputs.module_at(REGISTERED_INPUTS, "computations/probes/coulomb_shape_factor_qbessel_probe.py",
                                 "coulomb_shape_factor_qbessel_probe_pinned")
    hahn_exton_on_lattice, shell_f = qb.hahn_exton_on_lattice, qb.shell_f
    ce = pinned_inputs.module_at(REGISTERED_INPUTS, "computations/coulomb_energy.py", "coulomb_energy_pinned",
                                 pinned_inputs.COULOMB_DATA)
    alpha_em_hbar_c_mev_fm, nuclear_radius_fm = ce.alpha_em_hbar_c_mev_fm, ce.nuclear_radius_fm
    fz = {Z: f_of(Z) for Z in range(2, 51)}
    for Z in range(2, 51):
        print(Z, mp.nstr(fz[Z], 8))
    ame = json.loads(pinned_inputs.text_at(REGISTERED_INPUTS, "computations/data/ame2020.json"),
                     parse_float=str)["entries"]
    B = {(int(e["Z"]), int(e["A"])): mp.mpf(e["binding_energy_total_keV"]) / 1000 for e in ame}
    aHc = alpha_em_hbar_c_mev_fm()

    def EC(Z, A, f):
        return f * Z * (Z - 1) * aHc / (mp.sqrt(mp.mpf(3) / 5) * nuclear_radius_fm(A))

    mirrors = {}
    for name, A, Zl in (("17O/17F", 17, 8), ("29Si/29P", 29, 14), ("39K/39Ca", 39, 19),
                        ("41Ca/41Sc", 41, 20)):
        d = B[(Zl, A)] - B[(Zl + 1, A)]
        ball = EC(Zl + 1, A, BALL) - EC(Zl, A, BALL)
        der = EC(Zl + 1, A, fz[Zl + 1]) - EC(Zl, A, fz[Zl])
        mirrors[name] = dict(AME=d, ball=ball, nodeless=der, ball_err_pct=100 * (ball / d - 1),
                             nodeless_err_pct=100 * (der / d - 1))
        print(name, {k: mp.nstr(v, 6) for k, v in mirrors[name].items()})
    preds = {
        "P12": all(BALL < fz[Z] < mp.mpf(1) / 2 for Z in range(9, 51)),
        "P13": all(abs(m["nodeless_err_pct"]) >= abs(m["ball_err_pct"]) for m in mirrors.values()),
    }
    print("predictions", preds)
    w = WitnessBuilder("coulomb-nodeless-shape", engine="mpmath")
    w.set_description("D10: nodeless q-Bessel Coulomb shape factor f(Z), Z = 2..50, and sd/pf mirror "
                      "displacements against the imported ball; comparison only, nothing wired.")
    w.add_data("f_uniform_ball", mp.nstr(BALL, 30))
    w.add_data("f_nodeless", {str(Z): mp.nstr(v, 30) for Z, v in fz.items()})
    w.add_data("mirrors", {k: {kk: mp.nstr(vv, 12) for kk, vv in v.items()} for k, v in mirrors.items()})
    sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
    from preregistered_outcome import record_predictions  # noqa: E402
    record_predictions(w, preds, Path(__file__).resolve().parent / "PREREGISTRATION.md", source="coulomb_nodeless_shape/PREREGISTRATION.md")
    w.save()


if __name__ == "__main__":
    main()
