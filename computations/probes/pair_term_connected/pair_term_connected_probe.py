"""
pair_term_connected_probe.py — split the binding pair term into its disconnected and connected parts.

Preregistered in PREREGISTRATION.md (same directory) before the first run. Exploration only: no production value
changes.

The tower of a list of unit values V_1..V_M (A nucleon blocks and A − 1 bonds of the interleaved atom word,
`binding_block_multiplicative.load_block_unit_factors`) is

    tower = T1 + Σ_u g(V_u) + P,     T1 = Π_u V_u,

with g(x) = Li_2^q(|x|) (the script's sign) or −Li_2^q(−|x|) (the sign of ident:mass-endomorphism-tower), and the
pair term P one of

    V0: z² Σ_{u<v} g(V_u V_v)                     (production)
    V1: Σ_{u<v} [g(V_u V_v) − g(V_u) − g(V_v) + g(1)]   (Möbius pair term, coefficient 1)
    V2: V1 over neighbouring units only
    V3: V0 over neighbouring units only
    V4: 0.

B = E₀ (tower_free − tower_atom), with every bond value 1 in the free word. The identity
Σ_{u<v} g(V_u V_v) = (M − 1) Σ_u g(V_u) + Σ_{u<v} c_uv, c_uv = g(V_u V_v) − g(V_u) − g(V_v), is checked for each atom.

Ref: ident:mass-endomorphism-tower
Ref: mtower-markov-moves (part 3, Ursell regrouping)
"""
from __future__ import annotations
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401

import sys
from collections import Counter
from decimal import Decimal
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent.parent))

import mpmath as mp

import binding_block_multiplicative as bbm
from _precision import set_compute_dps, fmt
from _li_2_q_util import load_q_50dps, li_2_q
from witness_base import WitnessBuilder
from mass_at_3A_proper import E_0_CALIBRATION_MEV

set_compute_dps(85)


def _d(x) -> Decimal:
    return Decimal(mp.nstr(mp.mpf(x), 20))


def units(Z: int, N: int, f: dict, free: bool) -> list:
    """Unit values along the word [p..p n..n]: block, bond, block, ..."""
    fl = ["p"] * Z + ["n"] * N
    out = []
    for k, a in enumerate(fl):
        out.append(f["v_" + a])
        if k + 1 < len(fl):
            out.append(mp.mpf(1) if free else f["V_" + {"pp": "pp", "nn": "nn"}.get(a + fl[k + 1], "pn") + "_inter"])
    return out


def towers(V: list, g, z) -> dict:
    """All variants of the tower for one word; pairs counted by value."""
    M = len(V)
    T1 = mp.mpf(1)
    for v in V:
        T1 *= v
    G = [g(v) for v in V]
    S1 = mp.fsum(G)
    g1 = g(mp.mpf(1))
    cache: dict = {}

    def gp(x):
        k = mp.nstr(x, 60)
        if k not in cache:
            cache[k] = g(x)
        return cache[k]

    allp = mp.mpf(0)
    conn = mp.mpf(0)
    for u in range(M):
        for w in range(u + 1, M):
            x = gp(V[u] * V[w])
            allp += x
            conn += x - G[u] - G[w]
    adj = mp.fsum(gp(V[u] * V[u + 1]) for u in range(M - 1))
    adjc = mp.fsum(gp(V[u] * V[u + 1]) - G[u] - G[u + 1] + g1 for u in range(M - 1))
    n_pairs = M * (M - 1) // 2
    identity_residual = allp - ((M - 1) * S1 + conn)
    base = T1 + S1
    return {
        "V0": base + z * z * allp,
        "V1": base + conn + n_pairs * g1,
        "V2": base + adjc,
        "V3": base + z * z * adj,
        "V4": base,
        "disconnected_part": (M - 1) * S1,
        "connected_part": conn,
        "identity_residual": identity_residual,
    }


def main() -> int:
    q, q_inv, z = load_q_50dps()
    f = bbm.load_block_unit_factors(q)
    E0 = mp.mpf(str(E_0_CALIBRATION_MEV))
    signs = {
        "script_sign": lambda x: li_2_q(mp.fabs(x), q, q_inv),
        "paper_sign": lambda x: -li_2_q(-mp.fabs(x), q, q_inv),
    }
    wb = WitnessBuilder("pair-term-connected-probe")
    wb.set_description("Binding pair term split into disconnected and connected parts; variants V0-V4 in both signs. "
                       "Exploration probe, preregistered (PREREGISTRATION.md).")
    wb.add_parameter("q0", fmt(q))
    wb.add_parameter("z_markov", fmt(z))
    res: dict = {}
    worst_identity = mp.mpf(0)
    for sname, g in signs.items():
        res[sname] = {}
        print(f"\n== {sname}")
        print(f"{'atom':<5}{'A':>3} " + " ".join(f"{v:>9}" for v in ("V0", "V1", "V2", "V3", "V4")) +
              f" {'AME':>8}   T3 split (disc, conn) in MeV")
        for atom, (Z, N) in bbm.ZN.items():
            tf = towers(units(Z, N, f, True), g, z)
            ta = towers(units(Z, N, f, False), g, z)
            B = {k: E0 * (tf[k] - ta[k]) for k in ("V0", "V1", "V2", "V3", "V4")}
            disc = E0 * z * z * (tf["disconnected_part"] - ta["disconnected_part"])
            conn = E0 * z * z * (tf["connected_part"] - ta["connected_part"])
            worst_identity = max(worst_identity, abs(tf["identity_residual"]), abs(ta["identity_residual"]))
            ame = bbm.B_AME[atom]
            res[sname][atom] = {"A": Z + N, **{k: fmt(v) for k, v in B.items()},
                                **{k + "_over_AME": fmt(v / ame) for k, v in B.items()},
                                "V0_T3_disconnected_MeV": fmt(disc), "V0_T3_connected_MeV": fmt(conn),
                                "AME_MeV": fmt(ame)}
            print(f"{atom:<5}{Z+N:>3} " + " ".join(f"{_d(B[k]):>9.2f}" for k in ("V0", "V1", "V2", "V3", "V4")) +
                  f" {_d(ame):>8.2f}   ({_d(disc):.2f}, {_d(conn):.2f})")
    wb.add_data("per_sign", res)
    wb.add_data("identity_max_residual", fmt(worst_identity))
    print("\nidentity max residual:", mp.nstr(worst_identity, 5))
    wb.add_assertion("ursell_identity_holds", computed=fmt(worst_identity), expected="0", tolerance="1e-40",
                     source="mtower-markov-moves part 3")
    wb.save()
    return 0


if __name__ == "__main__":
    sys.exit(main())
