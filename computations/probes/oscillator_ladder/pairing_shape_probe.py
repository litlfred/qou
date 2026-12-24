"""Q5: log-log slope of the residual's odd-centre Delta3 against A (shape test only).

Residual R = B_AME - B_pred (production). Odd-centre Delta3 along isotope (N odd) and isotone
(Z odd) chains, A >= 20. Least-squares slope of ln(Delta3) on ln(A) over positive values, and
the same on AME itself. Comparison only.
"""
import json, os, sys
from mpmath import mp, mpf, log
with mp.workdps(max(70, mp.dps)):  # COMPUTE_DPS (qou_substrate.precision: 70 compute, 60 output)
    HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
    sys.path.insert(0, os.path.join(ROOT, "tools", "qou-substrate", "python"))
    from qou_substrate.precision import fmt  # noqa: E402
    from qou_substrate.witness import atomic_write_json  # noqa: E402
    W = json.load(open(os.path.join(ROOT, "computations", "mass-table-comprehensive.witness.json")))
    AME = json.load(open(os.path.join(ROOT, "computations", "data", "ame2020.json")), parse_float=str)["entries"]
    ame = {(int(e["Z"]), int(e["N"])): mpf(str(e["binding_energy_total_keV"])) / 1000 for e in AME
           if int(e["A"]) >= 2 and not e.get("binding_energy_per_A_estimated") and e.get("binding_energy_per_A_keV") is not None}
    R, B = {}, {}
    for r in W["data"]["rows"]:
        zn = (r["Z"], r["N"])
        if zn in ame and r.get("B_pred_MeV"):
            R[zn] = ame[zn] - mpf(r["B_pred_MeV"]); B[zn] = ame[zn]
    def slope(tab):
        pts = []
        for (Z, N) in tab:
            A = Z + N
            if A < 20: continue
            for trip in ([(Z, N - 1), (Z, N), (Z, N + 1)] if N % 2 else [], [(Z - 1, N), (Z, N), (Z + 1, N)] if Z % 2 else []):
                if not trip or any(t not in tab for t in trip): continue
                d = (tab[trip[0]] - 2 * tab[trip[1]] + tab[trip[2]]) / 2   # odd centre: binding filter = -(-1)^n(...)/2 with n odd
                if d > 0: pts.append((log(A), log(d)))
        n = len(pts); mx = sum(p[0] for p in pts) / n; my = sum(p[1] for p in pts) / n
        b = sum((x - mx) * (y - my) for x, y in pts) / sum((x - mx) ** 2 for x, _ in pts)
        return b, n
    bR, nR = slope(R); bB, nB = slope(B)
    out = {"Q5_slope_residual": fmt(bR, 8), "n_residual": nR, "Q5_slope_AME": fmt(bB, 8), "n_AME": nB,
           "prediction_window": "[-0.40, -0.25] (seniority + oscillator shells + contact); SEMF shape -0.5",
           "q0Anchor": "proton", "q0AnchorReason": "reads the proton-pinned production mass table; no q0 evaluation of its own"}
    for k, v in out.items(): print(k, v)
    atomic_write_json(os.path.join(HERE, "pairing-shape.witness.json"), out)
