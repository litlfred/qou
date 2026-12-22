#!/usr/bin/env python3
"""Order-free 3H -> 3He Q readout on the corpus cup-cap nucleus (PREREGISTRATION.md here).

Re-evaluates the K3 port-rule (P1) network of cupcap_cycle_term/k3_port_rule.py with the same
two-row convention-D engine (arb, 200 bits), keeps every per-order trace ratio as an arb ball, and
assembles Q_model = (m_n - m_p - m_e) + B_s(3He) - B_s(3H). No Coulomb term (none is derived at
A = 3). AME / CODATA values are comparison only. No float64 enters a reported number.
"""
from __future__ import annotations
import itertools, json, sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
REPO = HERE.parents[2]
sys.path.insert(0, str(HERE.parent / "bond_word_cupcap"))
sys.path.insert(0, str(REPO / "computations"))
sys.path.insert(0, str(REPO / "computations" / "substrate"))
sys.path.insert(0, str(REPO / "computations" / "probes" / "coulomb_lattice_strand_sum"))
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import bond_word_cupcap_probe as B  # noqa: E402
import codata_constants as _cc  # noqa: E402
import canonical_mass  # noqa: E402
from qou_substrate.witness import atomic_write_json  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate import constants as C  # noqa: E402
import coulomb_energy as ce  # noqa: E402
import lattice_strand_sum_probe as LS  # noqa: E402

flint.ctx.prec = 200
set_compute_dps(60)
q = B.q; two = q + 1 / q; E0 = B.E0T
PORTS = list(itertools.product((0, 1), (7, 8)))


def tbond(a, b, var):
    over = var == "over"; gs = list(range(a, b - 1))
    return [("S" if over else "I", g) for g in gs] + [("E", b - 1)] + [("I" if over else "S", g) for g in reversed(gs)]


def word(order, a, b, var, bonded=True):
    w = []
    for k, ch in enumerate(order):
        w += {"p": B.proton, "n": B.neutron}[ch](3 * k)
        if bonded and k == 1: w += [("E", 2)]
        if bonded and k == 2: w += [("E", 5)] + tbond(a, b, var)
    return w


rep = B.TwoRow(9)
_cache = {}


def rs(order, var):
    """Strand-averaged trace ratio tau(bonded)/tau(free) for one nucleon order (arb)."""
    key = (order, var)
    if key not in _cache:
        tot = flint.arb(0)
        for a, b in PORTS:
            tot += rep.trace(word(order, a, b, var)) / rep.trace(word(order, a, b, var, False))
        _cache[key] = tot / len(PORTS)
    return _cache[key]


def inv(p):
    return sum(1 for i in range(3) for j in range(i + 1, 3) if p[i] > p[j])


def averaged_B(ref, var, arm):
    num = flint.arb(0); den = flint.arb(0)
    for p in itertools.permutations(range(3)):
        order = "".join(ref[i] for i in p)
        w = q ** (2 * inv(p)) if arm == "primary" else flint.arb(1)
        num += w * rs(order, var); den += w
    return -E0 * (num / den).log()


def to_mpf(x: flint.arb) -> mp.mpf:
    return mp.mpf(x.mid().str(60, radius=False))


def s(x, n=12):
    return mp.nstr(x, n)


def main():
    m_p, m_n = canonical_mass.proton_neutron_mass_mev()
    m_p = mp.mpf(str(m_p)); m_n = mp.mpf(str(m_n))
    m_e = mp.mpf(str(C.M_E_MEV))
    dm = m_n - m_p - m_e
    lam = ce.LAMBDA_BAR_PI_FM
    S3 = LS.S_sum(LS.pair_distances(3), mp.mpf(3) / 2 * lam, lam / 2, ce.alpha_em_hbar_c_mev_fm(), mp.mpf(1))
    EC = {"site_sum": 2 * 1 * S3 / (3 * 2), "production_q0sq": mp.mpf(ce.coulomb_energy_mev(2, 3))}
    for k, v in EC.items():
        print(f"E_C(3He) {k}: {s(v, 12)} MeV")
    out = {"E_C_3He_MeV": {k: s(v, 20) for k, v in EC.items()}, "inputs": {"m_n_minus_m_p_minus_m_e_MeV": s(dm, 20), "E0_tower_MeV": E0.mid().str(30, radius=False),
                      "q0": q.mid().str(30, radius=False)}, "rows": {}, "per_order_dB_MeV": {}}
    print("m_n - m_p - m_e (canonical_mass, scored D1, Conditional):", s(dm, 15), "MeV")
    for var in ("over", "under"):
        for arm in ("primary", "uniform"):
            BH = to_mpf(averaged_B("pnn", var, arm)); BHe = to_mpf(averaged_B("ppn", var, arm))
            dB = BHe - BH; Q = dm + dB
            row = {"B_s_3H": s(BH, 20), "B_s_3He": s(BHe, 20), "dB_s": s(dB, 20), "Q_strong_only": s(Q, 20)}
            for k, v in EC.items():
                row[f"Q_model_{k}"] = s(Q - v, 20)
            out["rows"][f"{var}_{arm}"] = row
            print(f"{var:5s} {arm:8s} B_s(3H) {s(BH,10)} B_s(3He) {s(BHe,10)} dB {s(dB,6)} Q_strong {s(Q,8)} "
                  f"Q[site] {s(Q-EC['site_sum'],6)} Q[prod] {s(Q-EC['production_q0sq'],6)} MeV")
        # per-order diagnostic: every (3H order, 3He order) pair
        dBs = []
        for oH in ("pnn", "npn", "nnp"):
            for oHe in ("ppn", "pnp", "npp"):
                d = to_mpf(-E0 * rs(oHe, var).log()) - to_mpf(-E0 * rs(oH, var).log())
                out["per_order_dB_MeV"][f"{var}_{oH}_{oHe}"] = s(d, 15); dBs.append(d)
        print(f"{var:5s} per-order dB range [{s(min(dBs),6)}, {s(max(dBs),6)}] MeV, spread {s(max(dBs)-min(dBs),6)} MeV")
        out[f"spread_{var}_MeV"] = s(max(dBs) - min(dBs), 15)
    out["Q_measured_display_MeV"] = "0.018591 (AME2020 atomic-mass difference; comparison only)"
    print("Q measured (AME2020): 0.018591 MeV, comparison only")
    atomic_write_json(HERE / "qvalue_cupcap_a3.out.json", out)


if __name__ == "__main__":
    main()
