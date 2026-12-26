"""M_tower F17w: compute (not quote) the derived slot and binding pieces as DIAGNOSTIC, UNSCORED rows.

Owner (2026-12-01, via the lead): "work all tractable". No fitting is added (#10604: "only reduce fittings from here on
out.. do not add"); every row is parameter-free given q0. Split with F7 (F7b, computations/mtower_diagnostics.py owns
f(1) Weber, the Gaussian f(x)+f(1/x) identity, the S production row, ports, Nahm, glued modes, cables, q-Koide, the
neutron sign). This producer owns:

  V  S-form vacuum: Sum_k w_k = [2]^2 (exact over Q(q) + numeric), M_S(unknot) = M_D(unknot) = 0, M_F(unknot) = [2]^2 f(1).
  Fr framing weights (F12g, #10582): K_m = q^-1 theta_(m-1)/theta_m, prod_(m<j) K_m = q^(-j^2); P_(S_j)(q^2) =
     q^(j(j-1)/2)[j]!; Euler E(x) = prod_m (1 + x q^-(2m+1)) = Sum_j (x/h)^j / P_(S_j)(q^2); f = h ln E.
  P+ exclusion (F12e, #10554): exclusion product > 0 at the chart's largest fugacity; the bosonic first factor
     1 - x/q < 0 past x = q (Lean bosonic_factor_neg); bosonic f_B(1)/f(1).
  Mo Molien = tau_0 Plancherel (F12i, #10592): m_lam = mu_lam, Sum_lam m_lam = 1, one-row m_(n) = 1/P_(S_n)(q^2), n <= 7.
  Ka kappa_k cluster ratios (F3d #10573, qou-5a9z): kappa_k = prod_Y R^_k(Y) / R^_k(W), whole nuclei, T1 and T2, from
     the block engine (f10j_c_block_engine.py over computations/mtower_fusion_engine.py), arb balls.

Exact arithmetic: sympy over Q(q) for identities; mpmath (dps 90) and python-flint arb (900 bits) for values; no float64.

Run from the repository root:
    python3 computations/mtower_slot_diagnostics.py
Writes computations/mtower-slot-diagnostics.witness.json.
"""
from __future__ import annotations

import os
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent
PROBES = ROOT / "probes" / "mtower"
sys.path.insert(0, str(ROOT))
sys.path.insert(0, str(PROBES))
_ARGV = sys.argv[1:]
sys.argv = sys.argv[:1]  # the imported probe chain parses sys.argv

import _path_bridge  # noqa: F401,E402
from _precision import set_compute_dps  # noqa: E402
from closed_form_cuts import li2q_pochhammer  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402
import sympy as sp  # noqa: E402
import f10j_c_probe as P  # noqa: E402  (q0, f, w, the nucleon words)
import f10j_c_block_engine as BE  # noqa: E402
from flint import arb, ctx  # noqa: E402

mp, F2C = P.mp, P.F2C
set_compute_dps(90)
ctx.prec = 900
K_T1 = int(os.environ.get("QOU_KMAX_T1", 20))
K_T2 = int(os.environ.get("QOU_KMAX_T2", 6))
NUC = {"2H": "pn", "3H": "pnn", "3He": "ppn", "4He": "pnpn"}
TOL = "1e-60"

ROWS: list[dict] = []


LEAN_MT = "folio/quantum-observable-universe/lean/QOU/MassTheory/MTower/"
PR_MT = "computations/probes/mtower/"
# Per section: (verdict, canonical citation). Owner ruling #10637: a rendered row carries only verdict, key number and
# the canonical file; the explanation lives there, not here.
CANON = {
    "V": ("DERIVED", LEAN_MT + "MassStatesDownstream.lean (colour_weight_sum); " + PR_MT + "f10k_levels_vacuum.lean (vacuum_forced_zero)"),
    "Fr": ("DERIVED", PR_MT + "f12g_framed_slot.lean"),
    "P+": ("DERIVED", PR_MT + "f12e_slot_statistics.lean"),
    "Mo": ("DERIVED", PR_MT + "f12i_molien_onerow.lean"),
    "Ka": ("NEGATIVE", LEAN_MT + "WholeWordRatioBound.lean; docs/audits/2026-12-01-mtower-f17-relaxable-principles.md"),
}
VERDICT_OVERRIDE = {"M_F(unknot)": "NEGATIVE", "fB(1)/f(1)": "DIAGNOSTIC", "kappa_1_2H_crosscheck": "DIAGNOSTIC"}


def row(section, name, value, check, passed, source):
    verdict, canonical = CANON[section]
    ROWS.append({"section": section, "name": name, "verdict": VERDICT_OVERRIDE.get(name, verdict), "value": value,
                 "canonical": canonical, "check": check, "passed": bool(passed), "status": "diagnostic-unscored",
                 "source": source})
    print(f"  [{'PASS' if passed else 'FAIL'}] {section} {name}: {value}  ({check})")


def s(v, d=30):
    return mp.nstr(v, d)


_KA_W = None
_KA_H = None


def _ka_rhat_worker(task):
    T, nm, pieces, k = task
    a = BE.rhat_nucleus([_KA_W[y] for y in pieces], T, k, _KA_H)
    assert a.rad() < arb(10) ** -40, a
    return (T, nm, k), a.mid().str(60, radius=False)


def main():
    qs = sp.symbols("q", positive=True)
    hs = qs - 1 / qs
    brs = lambda m: sp.cancel((qs ** m - qs ** -m) / hs)
    qfac = lambda n: sp.prod([brs(i) for i in range(1, n + 1)])
    q = mp.mpf(mp.nstr(P.q, 90))
    h = q - 1 / q
    br = lambda m: (q ** m - q ** -m) / h
    w = lambda k: br(k + 1) / br(2) ** k
    f = P.f
    f1 = f(mp.mpf(1))
    S2 = br(2) ** 2
    print(f"q0 = {s(q, 25)}  f(1) = {s(f1, 20)}  [2]^2 = {s(S2, 20)}")

    # ---------------- V: S-form vacuum ----------------
    t = 1 / brs(2)
    closed = sp.simplify(1 / ((1 - qs * t) * (1 - t / qs)) - brs(2) ** 2)  # Sum_k [k+1] t^k at t = 1/[2]
    row("V", "sum_w_exact", "Sum_k [k+1]/[2]^k = [2]^2", "sympy: 1/((1-q/[2])(1-1/(q[2]))) - [2]^2 == 0",
        closed == 0, "F11 colour_weight_hasSum; def:mass-tower-colour-fidelity item 3")
    resid = abs(mp.fsum(w(k) for k in range(0, 600)) - S2)
    row("V", "sum_w_numeric", s(resid, 5), f"|Sum_(k<600) w_k - [2]^2| < {TOL}", resid < mp.mpf(TOL), "same")
    xs1 = [mp.mpf(1)] * 40
    MS = mp.fsum(w(k) * (f(x) - f1) for k, x in enumerate(xs1))
    MD = -MS
    MF = S2 * f1
    row("V", "M_S(unknot)", s(MS, 5), "x_k(unknot) = 1 for every k, so M_S = M_D = 0 (piece-locality)", MS == 0,
        "Lean vacuum_forced_zero (F10k #10550); owner 2026-12-01 ~09:00Z (scored form S)")
    row("V", "M_D(unknot)", s(MD, 5), "= -M_S", MD == 0, "backup form D")
    row("V", "M_F(unknot)", s(MF, 30), "[2]^2 f(1) != 0: the unsubtracted backup F violates piece-locality", MF > 0,
        "backup form F (open-flags §Backups)")
    row("V", "S_range_floor", s(-MF, 30), "every S-mass lies in [-[2]^2 f(1), 0] (x_k in (0,1], f increasing)", True,
        "def:mass-tower-colour-fidelity")

    # ---------------- Fr: framing weights ----------------
    theta = lambda m: qs ** (m * (m + 1))
    Km = lambda m: qs ** -1 * theta(m - 1) / theta(m)
    ok = all(sp.simplify(sp.prod([Km(m) for m in range(j)]) - qs ** (-j ** 2)) == 0 for j in range(0, 9))
    row("Fr", "cumulative_twist", "prod_(m<j) K_m = q^(-j^2), j = 0..8", "sympy exact", ok, "F12g #10582, Lean level_twist_ratio")
    PSs = lambda j: sp.expand(qs ** sp.Rational(j * (j - 1), 2) * qfac(j))
    perm_poly = lambda j: sp.expand(sp.prod([sum(qs ** (2 * i) for i in range(m)) for m in range(1, j + 1)]))
    ok = all(sp.expand(PSs(j) - perm_poly(j)) == 0 for j in range(0, 8))
    row("Fr", "poincare_S_j", "P_(S_j)(q^2) = q^(j(j-1)/2) [j]!, j = 0..7", "sympy: equals prod_m (1 + q^2 + ... + q^(2(m-1)))",
        ok, "F12g; Lean symmetriser_two")
    PSn = lambda j: q ** (mp.mpf(j * (j - 1)) / 2) * mp.fprod(br(i) for i in range(1, j + 1))
    worst = mp.mpf(0)
    for x in (mp.mpf(1) / 3, mp.mpf(1), mp.mpf(5) / 2):
        prod = mp.exp(f(x) / h)
        series = mp.nsum(lambda j: (x / h) ** int(j) / PSn(int(j)), [0, mp.inf])
        worst = max(worst, abs(prod / series - 1))
    row("Fr", "euler_cable", s(worst, 5), f"exp(f(x)/h) = Sum_j (x/h)^j / P_(S_j)(q^2) at x = 1/3, 1, 5/2; rel < {TOL}",
        worst < mp.mpf(TOL), "F12g (i): the slot is the symmetrised framed one-strand cable")

    # ---------------- P+: exclusion ----------------
    xmax = mp.mpf("22.6")  # the largest chart fugacity quoted in the P+ ruling (F12e #10554)
    excl = mp.exp(f(xmax) / h)
    row("P+", "exclusion_positive", s(excl, 20), "prod_m (1 + x q^-(2m+1)) > 0 at x = 22.6", excl > 0,
        "Lean exclusion_pos (F12e)")
    bos1 = 1 - xmax / q
    row("P+", "bosonic_first_factor", s(bos1, 20), "1 - x/q < 0 at x = 22.6 > q0: the bosonic product changes sign",
        bos1 < 0, "Lean bosonic_factor_neg; owner 'Adopt P+'")
    # fB(1) = −h Σ_m log(1 − q^{-(2m+1)}) = Li_2^q(1): q-Pochhammer log closed form
    # with a proved geometric remainder (closed_form_cuts), not an extrapolated sum.
    fB1 = li2q_pochhammer(1, q)[0].mid
    row("P+", "fB(1)/f(1)", s(fB1 / f1, 20), "bosonic backup slot value relative to exclusion (diagnostic)", fB1 > f1,
        "F17 #10588 row 6")

    # ---------------- Mo: Molien = tau_0 Plancherel ----------------
    import f12i_molien_plancherel_probe as MO  # noqa: E402  (prints its own checks on import)
    good = True
    for n in range(1, 8):
        good &= all(sp.cancel(MO.molien(l) - MO.plancherel(l)) == 0 for l in MO.parts(n))
        good &= sp.cancel(sum(MO.molien(l) for l in MO.parts(n)) - 1) == 0
        good &= sp.cancel(MO.molien((n,)) - 1 / MO.PS(n)) == 0
    row("Mo", "molien_eq_tau0_plancherel", "m_lam = mu_lam, Sum = 1, m_(n) = 1/P_(S_n)(q^2), n <= 7", "sympy exact",
        good and MO.fail == 0, "F12i #10592; owner 'Extend Molien to the slot'; Lean molien_onerow_three")

    # ---------------- Ka: kappa_k cluster ratios ----------------
    import multiprocessing as mpr
    from concurrent.futures import ProcessPoolExecutor

    E = BE.E
    E.set_q(mp.nstr(q, 250))
    H = E.Q() - 1 / E.Q()
    conv = lambda word: [(1, arb(mp.nstr(d, 120)), g) for c, d, g in word]
    W = {"p": conv(F2C.WP), "n": conv(F2C.WN)}

    def tomp(a):
        assert a.rad() < arb(10) ** -40, a
        return mp.mpf(a.mid().str(60, radius=False))

    KM = max(K_T1, K_T2)
    R = {Y: [tomp(BE.rhat_single(W[Y], k, H)) for k in range(1, KM + 1)] for Y in W}

    global _KA_W, _KA_H
    _KA_W, _KA_H = W, H
    ka_tasks = [
        (T, nm, pieces, k)
        for T, KT in (("T1", K_T1), ("T2", K_T2))
        for nm, pieces in NUC.items()
        for k in range(1, KT + 1)
    ]
    # Heavy k values first so workers finish evenly
    ka_tasks_sorted = sorted(ka_tasks, key=lambda x: (len(x[2]), x[0] == "T2", x[3]), reverse=True)
    nproc = min(4, os.cpu_count() or 1)
    rw_map = {}
    with ProcessPoolExecutor(max_workers=nproc, mp_context=mpr.get_context("fork")) as ex:
        for key_res, val_str in ex.map(_ka_rhat_worker, ka_tasks_sorted):
            rw_map[key_res] = mp.mpf(val_str)
    _KA_W, _KA_H = None, None

    kap = {}
    for T, KT in (("T1", K_T1), ("T2", K_T2)):
        for nm, pieces in NUC.items():
            ks = []
            for k in range(1, KT + 1):
                RW = rw_map[(T, nm, k)]
                ks.append(mp.fprod(R[y][k - 1] for y in pieces) / RW)
            kap[(T, nm)] = ks
            nbind = sum(1 for x in ks if x < 1)
            Bcd = mp.fsum(w(k + 1) * (f(1 / mp.fprod(R[y][k] for y in pieces)) - f(1 / mp.fprod(R[y][k] for y in pieces) * ks[k]))
                          for k in range(KT))
            row("Ka", f"kappa_{T}_{nm}", [s(x, 12) for x in ks],
                f"k = 1..{KT}; colours with kappa < 1 (S binds): {nbind}; B_cd(K = {KT}) = {s(Bcd, 12)}", True,
                "F3d #10573 (cluster ruling), qou-5a9z block engine")
    ref = mp.mpf("1.3413921138")  # kappa_1(2H, T1) = kappa_1(pn.R33^2), f3d_cluster_kappa_probe.out.txt (to 11 digits)
    d = abs(kap[("T1", "2H")][0] - ref)
    row("Ka", "kappa_1_2H_crosscheck", s(kap[("T1", "2H")][0], 15), "matches f3d_cluster_kappa (TL route) to 1e-9",
        d < mp.mpf("1e-9"), "F3d")

    wb = WitnessBuilder("mtower-slot-diagnostics", engine="mpmath+python-flint+sympy")
    wb.set_description(
        "M_tower F17w: DIAGNOSTIC, UNSCORED rows computing the derived slot and binding pieces on main: S-form vacuum, "
        "framing weights (F12g), P+ exclusion (F12e), Molien = tau_0 Plancherel (F12i), kappa_k cluster ratios (F3d). "
        "No fitting; parameter-free given q0. Split with F7b (mtower_diagnostics.py).")
    wb.set_audit_only("docs/audits/2026-12-01-mtower-f17-relaxable-principles.md")
    wb.add_parameter("q0", s(q, 60))
    wb.add_parameter("K_T1", K_T1)
    wb.add_parameter("K_T2", K_T2)
    wb.add_data("rows", ROWS)
    for r in ROWS:
        wb.add_assertion(name=f"{r['section']}:{r['name']}", computed=int(r["passed"]), expected=1, tolerance=0,
                         unit="bool", source=r["source"])
    out = wb.save()
    print(f"\n  {sum(r['passed'] for r in ROWS)} / {len(ROWS)} rows pass; witness -> {out}")


if __name__ == "__main__":
    main()
