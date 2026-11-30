"""Front F10j(b), amendment (owner directive 2026-11-30): projector gluing and 3-cable couplers in the R^ chart.

Pre-registration: computations/probes/mtower/briefs/f10j_cable_register.md, "Amendment" section (committed before
this file). The |prod V^_i| diagnostic is skipped (owner).

R^(W) = tau(W^+ W)/tau(W)^2 (CS-forced >= 1; framing-invariant), computed in the TL link-state modules
(tau = Sum_j w_j chi_j, checked to factor through TL in f10j_cable_probe). Projected element:
R^(P_lam W) = chi_lam(W^+ W)/(w_lam chi_lam(W)^2). Binding B = h ln[R^(bound)/R^(free)], R^(free) = prod R^(x_i).
Colour level K = 1 (the fundamental); tau(P_1) cancels in every ratio. MeV after the ratios: x Q_beta(n) (scored),
x E_0 and x m_e (unscored). AME diagnostic only.

Run from the repository root:
    python3 computations/probes/mtower/f10j_rhat_probe.py
"""
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parents[1] / "substrate"))
import f10j_cable_probe as C  # noqa: E402  (TL modules, couplers, words)
from codata_constants import M_E_MEV  # noqa: E402
from experimental_constants import Q_NEUTRON_MEV  # noqa: E402

mp, X, F2C = C.mp, C.X, C.F2C
q, h, qi, Module, shifted = C.q, C.h, C.qi, C.Module, C.shifted
ONE, ZERO = C.ONE, C.ZERO
QB = mp.mpf(Q_NEUTRON_MEV)
ME = mp.mpf(M_E_MEV)
E0 = ME / (q * (q - 1))
AME = C.AME


def e(v, d=12):
    return mp.nstr(v, d)


def dag(word):
    return list(reversed(word))


def blocks(word, n):
    """{j: (w_j, chi_j(W), chi_j(W^+ W))} over the TL link-state modules."""
    WW = dag(word) + word
    out = {}
    for j in range(n // 2 + 1):
        Mj = Module(n, j)
        out[j] = (qi(n - 2 * j + 1) / qi(2) ** n, Mj.char(word), Mj.char(WW))
    return out


def rhat(bl):
    num = mp.fsum(w * cw2 for w, cw, cw2 in bl.values())
    den = mp.fsum(w * cw for w, cw, cw2 in bl.values())
    return num / den ** 2


def rhat_proj(bl, j):
    w, cw, cw2 = bl[j]
    return cw2 / (w * cw ** 2)


def main():
    print(f"q0 = {e(q, 25)}  h = {e(h, 20)}  dps = {mp.mp.dps}")
    print(f"MeV units: Q_beta(n) = {e(QB, 15)} (scored);  E_0 = m_e/(q0(q0-1)) = {e(E0, 12)}, m_e = {e(ME, 12)} (unscored)")
    W = {"p": F2C.WP, "n": F2C.WN}
    Rx = {Y: rhat(blocks(W[Y], 3)) for Y in W}
    print(f"\n== nucleon fidelities (K = 1): R^(p) = {e(Rx['p'])}  R^(n) = {e(Rx['n'])}")

    nuclei = {"2H": "pn", "3H": "pnn", "3He": "ppn", "4He": "pnpn"}   # 4He order per the owner directive
    proj = {"2H": [2, 3], "3H": [4], "3He": [4], "4He": [6]}         # j: [4,2] j=2, [3,3] j=3; [5,4] j=4; [6,6] j=6
    results = {}
    for nm, s in nuclei.items():
        k = len(s)
        n = 3 * k
        base = []
        for i, Y in enumerate(s):
            base += shifted(W[Y], 3 * i)
        Rfree = mp.fprod(Rx[Y] for Y in s)
        bl0 = blocks(base, n)
        for j in proj[nm]:
            lam = f"[{n - j},{j}]"
            d = len(C.link_states(n, j))
            r = rhat_proj(bl0, j)
            results[("proj " + lam, nm)] = h * mp.log(r / Rfree)
            print(f"  (1) {nm} [{s}] P_{lam} (dim {d}): chi(W) = {e(bl0[j][1], 10)}  R^ = {e(r)}  "
                  f"B = h ln(R^/R^free) = {e(results[('proj ' + lam, nm)], 10)}")
        for T in ("T1", "T2"):
            if T == "T2":
                coup = []
                for i in range(k - 1):
                    coup += C.R33(3 * i) + C.R33(3 * i)
            else:
                coup = C.full_twist(n)
                for i in range(k):
                    coup += [C.SINV(3 * i + 1), C.SINV(3 * i)] * 3
            if k == 2 and T == "T2":
                results[(T, nm)] = results[("T1", nm)]
                continue
            r = rhat(blocks(base + coup, n))
            results[(T, nm)] = h * mp.log(r / Rfree)
            print(f"  (2) {nm} [{s}] {T}: R^ = {e(r)}  B = {e(results[(T, nm)], 10)}")
        if k == 2:
            r = rhat(blocks(base + C.R33(0), n))
            results[("R33", nm)] = h * mp.log(r / Rfree)
            print(f"  (2) {nm} R33 (product word): R^ = {e(r)}  B = {e(results[('R33', nm)], 10)}")

    print("\n== chart-free ratios (B / B(2H)); AME 3H/2H 3.8128, 3He/2H 3.4695, 4He/2H 12.720 ==")
    tgt = {nm: AME[nm] / AME["2H"] for nm in ("3H", "3He", "4He")}
    rows = [("proj lowest-spin", {"2H": ("proj [3,3]", "2H"), "3H": ("proj [5,4]", "3H"),
                                  "3He": ("proj [5,4]", "3He"), "4He": ("proj [6,6]", "4He")}),
            ("proj [4,2] for 2H", {"2H": ("proj [4,2]", "2H"), "3H": ("proj [5,4]", "3H"),
                                   "3He": ("proj [5,4]", "3He"), "4He": ("proj [6,6]", "4He")}),
            ("cable T1", {nm: ("T1", nm) for nm in nuclei}),
            ("cable T2", {nm: ("T2", nm) for nm in nuclei})]
    for label, key in rows:
        b2 = results[key["2H"]]
        print(f"  {label:>18}: B(2H) = {e(b2, 8)}   " + "  ".join(
            f"{nm}/2H = {e(results[key[nm]] / b2, 6)}" for nm in ("3H", "3He", "4He")))

    print("\n== qualitative 2H check (conjecture-level; [4,2] <-> J = 1, [3,3] <-> J = 0 is an identification) ==")
    b42, b33 = results[("proj [4,2]", "2H")], results[("proj [3,3]", "2H")]
    print(f"  B[4,2] = {e(b42, 10)} ({'bound' if b42 > 0 else 'unbound'});  B[3,3] = {e(b33, 10)} ({'bound' if b33 > 0 else 'unbound'})")

    print("\n== MeV (after the ratios; diagnostic): B x Q_beta(n) scored; x E_0, x m_e unscored ==")
    for label, key in rows:
        print(f"  {label}: " + "  ".join(
            f"{nm} {e(results[key[nm]] * QB, 6)} [E0 {e(results[key[nm]] * E0, 5)}, me {e(results[key[nm]] * ME, 5)}]"
            for nm in nuclei) + "   AME " + " ".join(e(AME[nm], 6) for nm in nuclei))


if __name__ == "__main__":
    main()
