"""Which limit of q do the reading-3 ILP constraints come from?  (q -> 0 crystal, q -> inf, q = 1, q0)

Owner (2026-12-04, via the coordinator): prove the reading-3 constraints tropicalise from leading
terms of the character polynomials.  Same 1944 states, constraint polynomials and cost as
computations/probes/q_ilp/q_ilp_partition_probe.py.  A state is feasible in a reading when every
constraint polynomial is >= 0 in that reading:
  zero : sign of the lowest-order coefficient in q   (q-adic leading term, the crystal limit)
  inf  : sign of the highest-order coefficient       (q -> infinity; the bar image of zero)
  q1   : exact value at q = 1
  germ : sign of the leading (q-1)-adic coefficient  (q -> 1+)
  q0   : exact value at the proton pin q0 (production reading)
Checks (exact integers / rationals):
  L1 zero and inf give the same set, and it excludes both ILP optima (3,3,3,1,2), (3,3,3,2,1);
  L2 the q0 set equals the germ set and is contained in the q1 set;
  L3 for k = (3,3,3) and m both odd, the (5,4)-block row fails at q0 (and for m = (3,3) the
     (7,2)-block row too); the (5,4) row vanishes at q = 1 to order exactly 2 with negative
     (q-1)^2 coefficient, which alone excludes every both-odd m: the m parity class is the
     second-order (q-1)-adic reading.  (The extra (7,2) failure at m = (3,3) is positive at q = 1
     and to first order, so it is a finite-q effect that the (5,4) row makes redundant.)
Lean companion: QOU/MassTheory/ReadingThreeCrystalSign.lean (single-strand row, all k).
Mathematics only.
"""
from __future__ import annotations
import json, sys
from pathlib import Path
_HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(_HERE.parent / "q_ilp")); sys.path.insert(0, str(_HERE.parent))
import q_ilp_partition_probe as P  # noqa: E402
from flint import fmpq, fmpz_poly  # noqa: E402

B = P.B


def sg(v): return (v > 0) - (v < 0)


def coeffs(L):
    p, _ = L.norm(); return [int(c) for c in p.coeffs()]


def germ(L):
    p, _ = L.norm(); t = fmpz_poly([1, 1]); acc = fmpz_poly([]); pw = fmpz_poly([1])
    for c in p.coeffs(): acc += int(c) * pw; pw *= t
    cs = [int(c) for c in acc.coeffs()]
    return next(((o, c) for o, c in enumerate(cs) if c), None)


READ = {
    "zero": lambda L: sg(coeffs(L)[0]) if coeffs(L) else 0,
    "inf": lambda L: sg(coeffs(L)[-1]) if coeffs(L) else 0,
    "q1": lambda L: sg(L.ev(fmpq(1))),
    "germ": lambda L: sg(germ(L)[1]) if germ(L) else 0,
    "q0": lambda L: sg(L.ev(B.Q0)),
}


def main() -> int:
    states, polys, cost = P.build()
    F = {n: sorted(s for s in states if all(f(p) >= 0 for p in polys[s])) for n, f in READ.items()}
    opt = [(3, 3, 3, 1, 2), (3, 3, 3, 2, 1)]
    L1 = F["zero"] == F["inf"] and not any(o in F["zero"] for o in opt)
    L2 = F["q0"] == F["germ"] and set(F["q0"]) <= set(F["q1"])
    L3 = True; detail = {}
    for m in [(1, 1), (1, 3), (3, 1), (3, 3)]:
        s = (3, 3, 3) + m
        bad = [i for i, p in enumerate(polys[s]) if READ["q0"](p) < 0]
        gs = {i: germ(polys[s][i]) for i in bad}
        detail[str(m)] = {"failing_rows_at_q0": bad, "germ_order_coef": {str(i): g for i, g in gs.items()},
                          "value_at_q1": {str(i): int(polys[s][i].ev(fmpq(1))) for i in bad}}
        g4 = gs.get(4)
        if g4 is None or g4[0] != 2 or g4[1] >= 0 or int(polys[s][4].ev(fmpq(1))) != 0: L3 = False
    res = {
        "n_states": len(states), "counts": {n: len(v) for n, v in F.items()},
        "k_parts": {n: sorted(set(s[:3] for s in v)) for n, v in F.items() if n in ("zero", "q1")},
        "m_parts": {n: sorted(set(s[3:] for s in v)) for n, v in F.items()},
        "L1_crystal_readings_agree_and_exclude_ilp_optima": L1,
        "L2_q0_equals_germ_and_inside_q1": L2,
        "L3_m_parity_is_second_order_q_minus_1": L3, "L3_detail": detail,
    }
    res["q0Anchor"] = "proton"
    res["q0AnchorReason"] = "the q0 reading evaluates at photon_pair_chain_hadic_probe.Q0, built from q_parameter.Q_50_DIGIT_STR (proton pin)"
    res = json.loads(json.dumps(res, default=list))
    for _anc in Path(__file__).resolve().parents:
        if (_anc / "tools" / "qou-substrate" / "python").is_dir():
            if str(_anc / "tools" / "qou-substrate" / "python") not in sys.path:
                sys.path.insert(0, str(_anc / "tools" / "qou-substrate" / "python"))
            break
    from qou_substrate.witness import WitnessBuilder as _WB
    _WB.stamp_staleness_metadata(res, script_path=__file__, engine=None, q0_anchor="proton")
    print(json.dumps({k: v for k, v in res.items() if k != "k_parts"}, indent=1))
    Path(__file__).with_suffix(".witness.json").write_text(json.dumps(res, indent=1) + "\n")
    return 0 if (L1 and L2 and L3) else 1


if __name__ == "__main__":
    sys.exit(main())
