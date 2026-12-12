"""Impact of the slot-sum swap S -> Sum_k f(R_k) on the low hadrons (p, n, 2H..7Li).

Owner, 2026-11-30: "show imoact of compute for low hadrons". Front F3b, epic qou-mtwr.

The production tower (mass_at_3A_proper.binding_3A_tower, defaults: cross_mode "full",
term "tower_term", E_0 = E_0_CALIBRATION_MEV) is
    m(W) = |prod V_i| + Sum_i f(|V_i|) + z^2 Sum_{i<j} f(|V_i V_j|),   B = E_0 (m_free - m_atom).
Swap: replace ONLY the single-slot sum Sum_i f(|V_i|) by Sum_k f(R_k) (owner ruling 2026-11-30
"Use Sum f(R_k)"); the product and cross terms are kept as the code has them. Nothing tuned.
V_i are recomputed exactly (tr_word on H_2), which matches per_generator_V_hat_3A to ~3e-16
(F3 probe); the production B is cross-checked live for 2H, 3H, 3He where it is cheap.

Run from the repository root:
    python3 computations/probes/mtower/f3b_low_hadron_impact_probe.py
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import f3b_slot_sum_variants_probe as G  # noqa: E402
import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parents[3] / "tools" / "qou-substrate" / "python"))
from qou_substrate.particles import nuclide as _nuclide  # noqa: E402  (particle catalogue)

mp, X, M, f = G.mp, G.X, G.M, G.f
z = X.z
E0 = mp.mpf(M.E_0_CALIBRATION_MEV)
LOW = [(_lab, *_nuclide(_lab).zn) for _lab in ("p", "n", "2H", "3H", "3He", "4He", "6Li", "7Li")]


def vhat(word, n):
    by = {}
    for c, d, g in word:
        by.setdefault(g, []).append((c, d, 0))
    return [X.tr_word(by[g], 2) if g in by else mp.mpf(1) for g in range(n - 1)]


def tower(word, n):
    V = vhat(word, n)
    desc = abs(mp.fprod(V))
    S = mp.fsum(f(abs(v)) for v in V)
    cross = z ** 2 * mp.fsum(f(abs(V[i] * V[j])) for i in range(len(V)) for j in range(i + 1, len(V)))
    A = G.SA(G.R_factored(word, n))
    return dict(desc=desc, S=S, cross=cross, A=A, m_code=desc + S + cross, m_swap=desc + A + cross)


def main():
    print(f"E_0 = {mp.nstr(E0, 12)} MeV (E_0_CALIBRATION_MEV, as binding_3A_tower uses it)")
    print("\n| nucleus | B_AME (MeV) | B_code (MeV) | B_swap (MeV) | dB = B_swap - B_code | "
          "B_code/B_AME | B_swap/B_AME | live binding_3A_tower |")
    print("|---|---|---|---|---|---|---|---|")
    rows = []
    for nm, Z, N in LOW:
        A_ = Z + N; n = 3 * A_
        ta = tower(M.atom_braid_word_3A(Z, N, q=X.q, include_inter=True), n)
        tf = tower(M.atom_braid_word_3A(Z, N, q=X.q, include_inter=False), n)
        Bc = E0 * (tf["m_code"] - ta["m_code"])
        Bs = E0 * (tf["m_swap"] - ta["m_swap"])
        live = "-"
        if nm in ("2H", "3H", "3He"):
            try:
                live = mp.nstr(mp.mpf(M.binding_3A_tower(Z, N)["B_MeV"]), 10)
            except Exception as ex:              # noqa: BLE001
                live = f"n/a ({type(ex).__name__})"
        bame = X.BA_REF.get(nm)
        BA = mp.mpf(bame) * A_ if bame else None
        rows.append((nm, ta, tf, Bc, Bs))
        r = lambda b: mp.nstr(b / BA, 5) if BA else "-"
        print(f"| {nm} | {mp.nstr(BA, 6) if BA else '0 (single nucleon)'} | {mp.nstr(Bc, 10)} | "
              f"{mp.nstr(Bs, 10)} | {mp.nstr(Bs - Bc, 8)} | {r(Bc)} | {r(Bs)} | {live} |")

    print("\nper-term breakdown, E_0 x (free - atom), MeV:")
    print("| nucleus | product term | S term (code) | Sum f(R) term (swap) | cross term |")
    print("|---|---|---|---|---|")
    for nm, ta, tf, Bc, Bs in rows:
        print(f"| {nm} | {mp.nstr(E0 * (tf['desc'] - ta['desc']), 8)} | {mp.nstr(E0 * (tf['S'] - ta['S']), 8)} | "
              f"{mp.nstr(E0 * (tf['A'] - ta['A']), 8)} | {mp.nstr(E0 * (tf['cross'] - ta['cross']), 8)} |")

    print("\nsingle nucleons: tower mass m(W) x E_0 (MeV), code vs swap (not the m_p production route):")
    for nm, ta, tf, Bc, Bs in rows[:2]:
        print(f"  {nm}: E_0 m_code = {mp.nstr(E0 * ta['m_code'], 10)}  E_0 m_swap = {mp.nstr(E0 * ta['m_swap'], 10)}"
              f"  shift = {mp.nstr(E0 * (ta['m_swap'] - ta['m_code']), 8)}")


if __name__ == "__main__":
    main()
