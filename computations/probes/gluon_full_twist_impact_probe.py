"""Production gluon swap impact probe (preregistered 2026-12-22, bean qou-hpwf).

Measures how far the per-nucleon gluon swap sigma_0^2 -> (sigma_0 sigma_1)^3
(the full twist used by prop:qbeta-counit-closed-form) moves the Markov trace
of the production atom normal form, before any producer is changed.

For each atom it builds the NF exactly as `pyhecke.atom.build_atom_nf_mp`
does, with the gluon word as a parameter, and asserts that the sigma_0^2
variant reproduces `build_atom_nf_mp` to 40 digits, so the comparison is
against the production builder and not a re-implementation of it.

mpmath at 50 dps throughout, no float64 (convention D, tr_m_mp).
Owner card: cmsg_01H9cBvdoT3vcjHkS7QAyTqg8Hq4VUh6DWQCPcqMfCU4rD.

Run: PYTHONPATH=computations/substrate:computations:tools/pyhecke/python \
     python3 computations/probes/gluon_full_twist_impact_probe.py
"""
import json
import os

import mpmath as mp

from pyhecke.atom import build_atom_nf_mp, pn_interface_offset
from pyhecke.gram import _q0_50dps_str, hm_mp, tr_m_mp
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

DPS = 50
GLUONS = {"sigma0^2": [0, 0], "full_twist": [0, 1, 0, 1, 0, 1]}
ATOMS = [("1H", 1, 0), ("2H", 1, 1), ("3H", 1, 2), ("3He", 2, 1),
         ("4He", 2, 2), ("6Li", 3, 3), ("7Li", 3, 4)]


def build(Z, N, gluon, quarks_only=None):
    """build_atom_nf_mp with the gluon word as a parameter.

    quarks_only='p' or 'n' builds a single nucleon with no electron."""
    work = DPS + 10
    with mp.workdps(work):
        q = mp.mpf(_q0_50dps_str())
        hv = q - 1 / q
        d_pn = pn_interface_offset(q)
        one, zero = mp.mpf(1), mp.mpf(0)
        half_h = hv / 2

        def mul(nf, c, d, gen):
            return hm_mp(nf, c, d, gen, work)

        if quarks_only:
            ordering, Z = [quarks_only], 0
        else:
            ordering, pc, nc = [], 0, 0
            for k in range(Z + N):
                if (k % 2 == 0 and pc < Z) or nc >= N:
                    ordering.append('p'); pc += 1
                else:
                    ordering.append('n'); nc += 1
        nf = [one] + [zero] * 5
        for k, t in enumerate(ordering):
            for _ in range(3):
                nf = mul(nf, one, zero, 0)
                nf = mul(nf, one, -hv, 1)
            if t == 'p':
                nf = mul(nf, one, zero, 0)
                nf = mul(nf, one, -half_h, 0)
                nf = mul(nf, one, -half_h, 1)
            else:
                nf = mul(nf, one, -half_h, 0)
                nf = mul(nf, one, -half_h, 0)
                nf = mul(nf, one, -hv, 1)
            for g in gluon:
                nf = mul(nf, one, zero, g)
            for prev in range(k):
                ti = ordering[prev]
                if ti == 'p' and t == 'p':
                    nf = mul(nf, one, zero, 0)
                elif ti == 'n' and t == 'n':
                    nf = mul(nf, one, -hv, 0)
                else:
                    nf = mul(nf, one, d_pn, 0)
        for _ in range(Z):
            nf = mul(nf, one, -hv, 1)
    return nf


def tr(nf):
    w = tr_m_mp(DPS)
    with mp.workdps(DPS):
        return mp.fsum(a * b for a, b in zip(nf, w))


def main():
    with mp.workdps(DPS):
        rows = []
        for name, Z, N in ATOMS:
            ref = build_atom_nf_mp(Z, N, DPS)
            mine = build(Z, N, GLUONS["sigma0^2"])
            assert all(abs(a - b) < mp.mpf(10) ** -40 for a, b in zip(ref, mine)), name
            t0, t1 = tr(mine), tr(build(Z, N, GLUONS["full_twist"]))
            rows.append({"atom": name, "tr_sigma0sq": mp.nstr(t0, 20),
                         "tr_full_twist": mp.nstr(t1, 20),
                         "rel_change": mp.nstr((t1 - t0) / abs(t0), 8),
                         "sign_flip": bool((t0 > 0) != (t1 > 0))})
        nuc = {}
        for gname, g in GLUONS.items():
            p, n = build(0, 0, g, 'p'), build(0, 0, g, 'n')
            nuc[gname] = {"tr_p": mp.nstr(tr(p), 20), "tr_n": mp.nstr(tr(n), 20),
                          "tr_n_minus_p": mp.nstr(tr([a - b for a, b in zip(n, p)]), 20)}
        rel = [abs(mp.mpf(r["rel_change"])) for r in rows if r["atom"] != "1H"]
        verdict = {
            "P1_np_trace_matches_paper": abs(mp.mpf(nuc["full_twist"]["tr_n_minus_p"])
                                             + mp.mpf("0.22202517")) < mp.mpf("1e-7"),
            "P2_every_A_ge_2_moves_over_10pct": all(x > mp.mpf("0.1") for x in rel),
            "P3_no_sign_flip": not any(r["sign_flip"] for r in rows),
        }
        out = {"probe": "gluon_full_twist_impact", "dps": DPS, "convention": "D",
               "preregistered": "bean qou-hpwf, 2026-12-22", "nucleon": nuc,
               "atoms": rows, "verdict": {k: bool(v) for k, v in verdict.items()}}
        from qou_substrate.witness import q0_stamped
        out = q0_stamped(out, "proton")
        out["q0AnchorReason"] = ("q = pyhecke.gram._q0_50dps_str(), i.e. q_parameter.Q_50_DIGIT_STR, "
                                 "the proton pin (stem not under ideal_muon, QOU_Q0_ANCHOR unset)")
        path = os.path.join(os.path.dirname(__file__), "gluon-full-twist-impact.witness.json")
        with open(path, "w") as f:
            json.dump(out, f, indent=2, default=_mpf_strict_json_default)
            f.write("\n")
        print(json.dumps(out, indent=2, default=_mpf_strict_json_default))

if __name__ == "__main__":
    main()
