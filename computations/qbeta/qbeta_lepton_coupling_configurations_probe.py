#!/usr/bin/env python3
"""Which internal nucleon configurations couple to the e- nubar pair? (issue #10846 follow-up)

Owner, 2026-12-03: "derive which internal configurations couple to the lepton".
Requirement: reproduce the (1 + 3 g_A^2) structure rather than assume it.

PRE-REGISTERED 2026-12-03 13:30Z, before any number was computed
----------------------------------------------------------------
Flavour space: three quark strands, V = span{u, d}, the U_q(sl2) spin-1/2 module,
E d = u, K u = q u, K d = q^-1 d. The neutron is the I = 1/2, I3 = -1/2 vector
of an isospin doublet inside V^{(x)3}. There are two such doublets, one in each
copy of the (2,1) Hecke block; we test both, and every superposition of them.

Candidate rules for "which configurations couple":
  R1  configuration counting: every basis configuration (u/d placement) that
      contains a d is a coupling site with weight 1; rate = sum over configs of
      |amplitude to that config|^2 times (number of d strands in it).
  R2  stationary weighting: as R1 but each configuration weighted by its
      KMS weight q^(2 ups)/Z.
  R3  one-body vertex: the weak vertex flips ONE strand, summed coherently over
      strands with the coproduct, Delta^2(E) = E(x)K(x)K + 1(x)E(x)K + 1(x)1(x)E.
      Fermi matrix element M_F = <p| Delta^2 E |n> with p := Delta^2(E) n / ||.||.

Expectations, written before running:
  * R3 gives |M_F|^2 = 1 exactly, for every doublet and every q, because n and
    p span an irreducible spin-1/2 module and E maps lowest to highest weight
    with coefficient [1]_q = 1. This is the 1 in (1 + 3 g_A^2).
  * R1 and R2 are not 1 and depend on the doublet choice, so they are
    selections, not derivations.
  * The 3 in 3 g_A^2 is the number of components of the spin-vector
    Gamow-Teller operator on a spin-1/2 doublet: sum_mu,m' |<m'|sigma_mu|m>|^2 = 3.
    That is classical (post-tau) spin. If the lepton vertex were pre-tau the
    q-analogue would be [3]_q = q^2 + 1 + q^-2. Which one applies is set by the
    PartialTauBoundaryWeightDrop premise (leptons post-tau), so 3 is
    conditional on that premise; [3]_q is reported as the other arm.
  * g_A itself is NOT derived here; it is read from the corpus g_A^(0)
    (conditional).
"""
from __future__ import annotations
import sys as _sys; from pathlib import Path as _Path
for _p in _Path(__file__).resolve().parents:
    if (_p / 'tools' / 'qou-substrate' / 'python').is_dir():
        if str(_p / 'tools' / 'qou-substrate' / 'python') not in _sys.path:
            _sys.path.insert(0, str(_p / 'tools' / 'qou-substrate' / 'python'))
        break
from qou_substrate.witness import WitnessBuilder as _WB  # noqa: E402

import json
from pathlib import Path

import mpmath as mp
import sympy as sp

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent.parent
WITNESS = HERE / "qbeta-lepton-coupling-configurations.witness.json"

q = sp.symbols("q", positive=True)
# single-strand operators in basis (u, d)
E1 = sp.Matrix([[0, 1], [0, 0]])
F1 = sp.Matrix([[0, 0], [1, 0]])
K1 = sp.diag(q, 1 / q)
I1 = sp.eye(2)


def kron(*ms):
    out = ms[0]
    for m in ms[1:]:
        out = sp.kronecker_product(out, m)
    return out


E3 = kron(E1, K1, K1) + kron(I1, E1, K1) + kron(I1, I1, E1)
F3 = kron(F1, I1, I1) + kron(K1.inv(), F1, I1) + kron(K1.inv(), K1.inv(), F1)
K3 = kron(K1, K1, K1)
CONFIGS = [(a, b, c) for a in "ud" for b in "ud" for c in "ud"]


def lowest_doublet_vectors():
    """Basis of {v : K v = q^-1 v, F v = 0}: lowest weights of the two doublets."""
    idx = [i for i, cfg in enumerate(CONFIGS) if cfg.count("u") == 1]
    sub = sp.Matrix([[F3[r, c] for c in idx] for r in range(8)])
    ns = sub.nullspace()
    vecs = []
    for v in ns:
        full = sp.zeros(8, 1)
        for j, i in enumerate(idx):
            full[i] = v[j]
        vecs.append(sp.simplify(full))
    return vecs


def herm_norm2(v):
    return sp.simplify(sum(x**2 for x in v))  # real q, real coefficients


def rules_for(n):
    n = n / sp.sqrt(herm_norm2(n))
    En = E3 * n
    p = En / sp.sqrt(herm_norm2(En))
    MF = sp.simplify((p.T * E3 * n)[0])
    # R1/R2: configuration counting
    r1 = sum(n[i] ** 2 * CONFIGS[i].count("d") for i in range(8))
    Z = (1 + q**2) ** 3
    r2 = sum(n[i] ** 2 * CONFIGS[i].count("d") * q ** (2 * CONFIGS[i].count("u")) / Z for i in range(8))
    return sp.simplify(MF), sp.simplify(r1), sp.simplify(r2), sp.simplify(herm_norm2(En))


def main() -> int:
    with mp.workdps(max(70, mp.mp.dps)):
        return _main()


def _main() -> int:
    import sys
    sys.path.insert(0, str(ROOT / "tools/qou-substrate/python"))
    from qou_substrate.constants import q_at
    q0 = q_at(mp.mp.dps)

    vecs = lowest_doublet_vectors()
    a, b = sp.symbols("a b", real=True)
    n_gen = a * vecs[0] + b * vecs[1]
    MF_gen, r1_gen, r2_gen, _ = rules_for(n_gen)

    rows = []
    for name, nv in (("doublet_1", vecs[0]), ("doublet_2", vecs[1])):
        MF, r1, r2, En2 = rules_for(nv)
        ev = lambda e: mp.nstr(mp.mpf(sp.N(e.subs(q, sp.Float(mp.nstr(q0, 60), 60)), 50)), 20)
        rows.append({"doublet": name, "lowest_vector": [str(x) for x in nv],
                     "R3_M_F": str(MF), "R3_M_F_sq_at_q0": ev(MF**2),
                     "R1_config_count": str(r1), "R1_at_q0": ev(r1),
                     "R2_stationary": str(r2), "R2_at_q0": ev(r2),
                     "norm_sq_of_E_n": str(sp.factor(En2))})

    q3 = q0**2 + 1 + q0**-2
    w = json.loads((ROOT / "computations/probes/weak-kms-passivity-couplings-and-tau-n-probe.witness.json").read_text())["data"]
    tau_bare = mp.mpf(w["neutron_lifetime_and_electroweak_bridge"]["tau_n_bare_s"])
    gA = mp.mpf(5) / 3 * (q0**2 + 1 + q0**-2) / (q0 + 1 / q0) ** 2  # corpus g_A^(0) = (5/3)[3]_q/[2]_q^2
    gt_classical = 1 + 3 * gA**2
    gt_q = 1 + q3 * gA**2
    # classical spin-vector completeness: sum over components of |<m'|sigma|m>|^2 for spin-1/2
    sx = sp.Matrix([[0, 1], [1, 0]]); sy = sp.Matrix([[0, -sp.I], [sp.I, 0]]); sz = sp.diag(1, -1)
    gt_sum = sum(sp.Abs(s[i, 0]) ** 2 for s in (sx, sy, sz) for i in range(2))
    out = {
        "schema": "witness/v1",
        "probe": "qbeta_lepton_coupling_configurations_probe",
        "issue": 10846,
        "q0Anchor": "proton",
        "q0Value": mp.nstr(q0, 40),
        "preregistered": "see module docstring (written before running)",
        "fermi_channel": {
            "R3_M_F_general_superposition": str(MF_gen),
            "R1_general": str(r1_gen),
            "R2_general": str(r2_gen),
            "per_doublet": rows,
        },
        "gamow_teller_channel": {
            "spin_vector_completeness_sum": str(gt_sum),
            "q_analogue_[3]_q0": mp.nstr(q3, 20),
            "g_A0_corpus": mp.nstr(gA, 20),
            "1+3gA2": mp.nstr(gt_classical, 20),
            "1+[3]gA2": mp.nstr(gt_q, 20),
            "tau_bare_classical_s": mp.nstr(tau_bare, 15),
            "tau_bare_if_q_deformed_s": mp.nstr(tau_bare * gt_classical / gt_q, 15),
        },
    }
    WITNESS.write_text(json.dumps(_WB.stamp_staleness_metadata(out, script_path=__file__, engine="mpmath", q0_anchor="proton"), indent=2, default=str) + "\n")
    print(json.dumps(out, indent=1, default=str)[:4000])
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
