#!/usr/bin/env python3
"""Follow-ups F1 (one-point profile of the Hecke state) and F2 (A-scaling of S(A)).
See PREREGISTRATION-followups.md (committed 314a948ff before this file)."""
from __future__ import annotations
import json, sys
from qou_substrate.witness import q0_stamped  # noqa: E402  (q0-anchor refill ratchet)
from pathlib import Path
import flint
import probe as p

mp = p.mp
_HERE = Path(__file__).resolve().parent


def f1():
    flint.ctx.prec = p.PREC
    q0 = p.P.q_at(dps=p.P.WORK_DPS)
    qa = flint.arb(mp.nstr(q0, 120))
    out, ok_sum, ok_end, mids = [], True, True, {}
    cases = [(A, Z) for A in (5, 7, 9, 11) for Z in ((A - 1) // 2, (A + 1) // 2)] + [(13, 7)]
    for A, Z in cases:
        _, _, Pk, _ = p.weights(A, Z, p.F_arb(qa))
        B = p.basis(A, Z)
        diag = [Pk[i, i] for i in range(len(B))]
        tr = sum(diag)
        prof_a = [sum(diag[c] for c, s in enumerate(B) if (s >> i) & 1) / tr for i in range(A)]
        ok_sum &= bool(abs(sum(prof_a) - Z) < flint.arb("1e-40"))
        prof = [p.to_mp(x) for x in prof_a]
        flat = mp.mpf(Z) / A
        dev = [x - flat for x in prof]
        tot = mp.fsum(abs(x) for x in dev)
        ends = mp.fsum(abs(x) for x in dev[:3] + dev[-3:])
        share = ends / tot
        ok_end &= share >= mp.mpf("0.5")
        mid = abs(prof[A // 2] / flat - 1)
        if Z == (A + 1) // 2:
            mids[A] = mid
        out.append({"A": A, "Z": Z, "profile_rel": [mp.nstr(x / flat - 1, 6) for x in prof],
                    "end_share": mp.nstr(share, 6), "mid_rel_dev": mp.nstr(mid, 6)})
        print(f"A={A:>2} Z={Z}: p_i/(Z/A)-1 =", " ".join(mp.nstr(x / flat - 1, 3) for x in prof),
              f"| end share {mp.nstr(share, 3)} | mid {mp.nstr(mid, 3)}", flush=True)
    seq = [mids[a] for a in sorted(mids)][1:]  # A = 7..13, Z+1 member
    mid_falls = all(seq[i + 1] < seq[i] for i in range(len(seq) - 1))
    return out, {"F1a_sum": ok_sum, "F1b_end_share_ge_half": ok_end, "F1b_mid_falls_7_to_13": mid_falls}


def f2():
    flint.ctx.prec = p.PREC
    rho = flint.arb(2).sqrt()
    rows, ok_neg = [], True
    for A in (13, 19, 43, 55, 79, 87, 135, 141, 177, 201, 225, 249, 279, 300):
        pts = p.L.fcc_ball(A)
        S_a = sum(1 / (flint.arb(sum((pts[i][k] - pts[j][k]) ** 2 for k in range(3))) / 2).sqrt()
                  for i in range(A) for j in range(i + 1, A))
        R = (3 * flint.arb(A) / (4 * flint.arb.pi() * rho)).root(3)
        Sb_a = flint.arb(3) / 5 * A * A / R
        S, Sb, dev = p.to_mp(S_a), p.to_mp(Sb_a), p.to_mp(S_a / Sb_a - 1)
        ok_neg &= dev < 0
        rows.append({"A": A, "S": S, "S_ball": Sb, "dev": dev, "scaled": abs(dev) * mp.cbrt(A)})
        print(f"A={A:>3} S={mp.nstr(S, 10)} S_ball={mp.nstr(Sb, 10)} dev={mp.nstr(100 * dev, 4)} % "
              f"|dev|A^(1/3)={mp.nstr(abs(dev) * mp.cbrt(A), 4)}", flush=True)
    sc = [r["scaled"] for r in rows]
    return rows, {"F2a_negative": ok_neg, "F2b_scaled_within_factor_2": max(sc) / min(sc) <= 2}


def main():
    rows2, c2 = f2()
    rows1, c1 = f1()
    checks = {**c1, **c2}
    print(json.dumps({k: bool(v) for k, v in checks.items()}, indent=1))
    (_HERE / "followups.witness.json").write_text(json.dumps(q0_stamped({
        "prereg": "PREREGISTRATION-followups.md", "F1": rows1,
        "F2": [{k: (mp.nstr(v, 20) if not isinstance(v, int) else v) for k, v in r.items()} for r in rows2],
        "checks": {k: bool(v) for k, v in checks.items()}}, "proton"), indent=1) + "\n")


if __name__ == "__main__":
    main()
