"""Horn split of the q-ILP partition function Z(q0): closed-form area, certified tail, volume density.

Owner (2026-12-04, card "Which sieve should the horn speed up?" -> q-tetrahedra ILP partition sum).
Z(q) = sum over feasible reading-3 states (k0,k1,k2,m0,m1) of q^(-cost), cost = 2(k0+k1+k2) + 4(m0+m1)
(q_ilp_partition_probe.py). Horn split:
  area   = the free sum over states passing only the single-strand test (closed form in geometric sums);
  volume = Z / area restricted to the same box (feasible density, in [0, 1]).
Certified tail: every state outside the box contributes at most to the free sum outside the box, so
  Z - Z_box <= free_all - free_box   (block constraints dropped; all terms positive).
Arithmetic: arb balls at 2000 bits; every single-strand sign is asserted decided by its ball.
Mathematics only; model units.
"""
from __future__ import annotations
import json, sys
from pathlib import Path
from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB  # noqa: E402
_HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(_HERE.parent)); sys.path.insert(0, str(_HERE))
import photon_pair_chain_hadic_probe as B  # noqa: E402
from flint import arb, ctx  # noqa: E402

ctx.prec = 2000
KTOP = 1500  # beyond KTOP every k is counted (passing or not): + a^(KTOP+1)/(1-a)


def passing_ks(q: arb, kmax: int) -> list[int]:
    """k with 2 T_k(-s/2) >= 0, s = q^2 - 1 + q^-2 (reading3_closed_form.passing_ks, in balls)."""
    s = q * q - 1 + 1 / (q * q)
    out, a, b = [], arb(2), -s
    for k in range(1, kmax + 1):
        assert not b.contains(0), f"sign of cheb({k}) undecided"
        if b > 0:
            out.append(k)
        a, b = b, -s * b - a
    return out


def main() -> int:
    q = arb(B.Q0.p) / arb(B.Q0.q)
    w = json.loads((_HERE / "q_ilp_ehrhart_extend_k12_m4.witness.json").read_text())
    feas = [tuple(s) for s in w["feasible"]]
    K, M = w["KMAX"], w["MMAX"]
    a, b = 1 / (q * q), 1 / q ** 4
    ks = passing_ks(q, KTOP)
    def ksum(lo, hi):
        return sum((a ** k for k in ks if lo <= k <= hi), arb(0))
    k_all = ksum(1, KTOP) + a ** (KTOP + 1) / (1 - a); m_all = b / (1 - b)
    def free(KK, MM):
        return ksum(1, KK) ** 3 * sum((b ** m for m in range(1, MM + 1)), arb(0)) ** 2
    free_all = k_all ** 3 * m_all ** 2
    Zbox = sum((q ** (-(2 * sum(s[:3]) + 4 * sum(s[3:]))) for s in feas), arb(0))
    box = free(K, M)
    rows = []
    for KK, MM in [(K, M), (24, 8), (48, 16), (96, 32), (200, 64), (400, 128)]:
        t = free_all - free(KK, MM)
        rows.append({"K": KK, "M": MM, "tail_bound_over_Zbox": t / Zbox})
    out = {
        "q0": str(B.Q0), "box": [K, M], "n_feasible_box": len(feas),
        "passing_k_le_40": [k for k in ks if k <= 40],
        "Z_box": Zbox, "area_free_box": box, "area_free_all": free_all,
        "volume_density_box": Zbox / box,
        "tail_rows": rows,
        "claims": {
            "box_k12_m4_not_converged": bool((free_all - box) / Zbox > 1),
            "rel_tail_le_1e-5_at_K96_M32": bool(rows[3]["tail_bound_over_Zbox"] < arb("1e-5") * 1.03),
        },
    }
    def enc(x):
        if isinstance(x, arb):
            return x.str(20, radius=False)
        raise TypeError
    txt = json.dumps(_WB.stamp_staleness_metadata(q0_stamped(out, "proton"), script_path=__file__, engine=None, q0_anchor="proton"), indent=1, default=enc)
    print(txt)
    (_HERE / "q_ilp_horn_tail.witness.json").write_text(txt + "\n")
    assert out["claims"]["box_k12_m4_not_converged"]
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
