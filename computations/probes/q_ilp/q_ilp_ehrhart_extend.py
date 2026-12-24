"""P8: extend the reading-3 ILP box to k in 1..KMAX, m in 1..MMAX and test the Ehrhart/cone reading.
Preregistration: PREREGISTRATION.md, Addendum 3. Exact arithmetic (fmpz_poly / fmpq), sign at q0.
Mathematics only; model units."""
from __future__ import annotations
import json, sys, time
from itertools import product
from pathlib import Path
_HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(_HERE.parent)); sys.path.insert(0, str(_HERE))
import photon_pair_chain_hadic_probe as B  # noqa: E402
from flint import fmpz_poly  # noqa: E402

KMAX, MMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 12, int(sys.argv[2]) if len(sys.argv) > 2 else 4


def main():
    t0 = time.time()
    KS, MS = range(1, KMAX + 1), range(1, MMAX + 1)
    Bp = {}
    for a, b, c in product(range(3), repeat=3):
        for m in product(MS, repeat=2):
            w = B.Vw(0) * a + B.Vw(3) * b + B.Vw(6) * c + B.bondw(0) * m[0] + B.bondw(1) * m[1]
            for k in range(5):
                Bp[(B.BLOCKS[k], a, b, c) + m] = B.char(9, k, w)
    X = B.L(fmpz_poly([1, 0, -2, 0, 1]), 2); ONE, ZERO = B.ONE, B.ZERO
    def coeffs(k):
        A, Bc, C = ONE, ZERO, ZERO
        for _ in range(k): A, Bc, C = C, A + X * C, Bc - X * C
        return A, Bc, C
    CO = {k: coeffs(k) for k in range(KMAX + 1)}
    def cheb2(k):
        A, Bc, C = CO[k]; return 2 * A + Bc * (-(ONE + X)) + C * ((ONE + X) * (ONE + X) - 2)
    sg = lambda v: (v > 0) - (v < 0)
    from reading3_closed_form import single_strand_pass  # Lean: probeCheb_eq_cheb
    chebok = {k: single_strand_pass(k, B.Q0) for k in KS}
    assert all(chebok[k] == (sg(cheb2(k).ev(B.Q0)) >= 0) for k in KS)
    feas = []
    for k0, k1, k2 in product(KS, repeat=3):
        if not (chebok[k0] and chebok[k1] and chebok[k2]): continue
        a3 = [CO[k0], CO[k1], CO[k2]]
        for m in product(MS, repeat=2):
            ok = True
            for lam in B.BLOCKS:
                P = ZERO
                for i, j, l in product(range(3), repeat=3):
                    P = P + a3[0][i] * a3[1][j] * a3[2][l] * Bp[(lam, i, j, l) + m]
                if sg(P.ev(B.Q0)) < 0: ok = False; break
            if ok: feas.append((k0, k1, k2) + m)
    D = {(1, 2), (2, 1), (2, 2), (2, 3), (3, 2)}
    pred = sorted((k0, k1, k2) + m for k0, k1, k2 in product([k for k in KS if k % 3 == 0], repeat=3) for m in D if max(m) <= MMAX)
    out = {"KMAX": KMAX, "MMAX": MMAX, "n_feasible": len(feas),
           "cheb_single_k_ok": [k for k in KS if chebok[k]],
           "P8_holds": sorted(feas) == pred,
           "extra_vs_prediction": [list(s) for s in sorted(set(feas) - set(pred))], "feasible": [list(s) for s in sorted(feas)],
           "missing_vs_prediction": [list(s) for s in sorted(set(pred) - set(feas))][:40],
           "m_projection": sorted({s[3:] for s in feas}), "k_projection": sorted({s[:3] for s in feas})[:60],
           "durationSeconds": round(time.time() - t0, 1)}
    out["q0Anchor"] = "proton"
    out["q0AnchorReason"] = "sign tests at photon_pair_chain_hadic_probe.Q0, built from q_parameter.Q_50_DIGIT_STR (proton pin)"
    from witness_base import WitnessBuilder as _WB_prov  # noqa: E402  provenance (bean qou-7aum)
    _WB_prov.stamp_staleness_metadata(out, script_path=__file__, engine=out.get("engine") or "python")
    print(json.dumps(out, indent=1, default=list))
    (_HERE / f"q_ilp_ehrhart_extend_k{KMAX}_m{MMAX}.witness.json").write_text(json.dumps(out, indent=1, default=list) + "\n")

if __name__ == "__main__":
    main()
