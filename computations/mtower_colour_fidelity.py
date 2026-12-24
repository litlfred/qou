"""Derived colour-fidelity mass tower (PROVISIONAL production form): light-nucleus binding.

Owner, 2026-11-30 (~22:45Z, relayed by the M_tower lead): the derived mass tower is adopted provisionally for
production and shown in the accuracy tables; "keep researcing even though adopted... it is provisiional".
Nothing is fitted: every number below is computed from the ruled words at the proton pin q_0.

Formula (provisional):
    M_S(W)    = Sum_{k>=1} tau(P_k) (f(1/R^_k(W)) - f(1)),   tau(P_k) = [k+1]/[2]^k   (S: vacuum 0, M_S <= 0),
    f(x)      = h Sum_{m>=0} ln(1 + x q^-(2m+1))  (= -Li_2^q(-x)),   h = q - 1/q,
    R^_k(W)   = [k+1]^n J_k(W^dag W) / J_k(W)^2  (coloured trace in the normalised Markov state; F10h),
    vacuum form S (owner ruling 2026-12-01, consistent with the adopted stretch principle; supersedes D of 2026-11-30;
    D = -S and the unsubtracted F are kept as flagged, unscored backups),
    B         = M(free) - M(bound) = Sum_{i>=2} [M(Y_i) - M(bond.Y_i)]   (piece-local; F10h/F11b),
with the gamma-gamma bond V(s)^3, the production nucleon order and the cells P (typed p/n nucleon words) and G
(bare V^3 nucleon, p = n), as in computations/probes/mtower/f11b_derived_form_probe.py.

Truncation. 1/R^_k <= 1 (Cauchy-Schwarz) and f is increasing, so -f(1) <= f(1/R^_k) - f(1) <= 0; the tail beyond K
is at most f(1) Sum_{k>K} tau(P_k) <= f(1) T(K), T(K) := ((q^2+1)/(q^2-1)) q^2 rho^(K+1), rho = q^2/(q^2+1)
(Lean: QOU/MassTheory/MTower/ColourTailBound.lean, PR #10534, F8: error <= f(1) T(K) for the subtracted form). Each M_S
is off by at most f(1) T(K) (all neglected terms have one sign), so each bond term is off by at most f(1) T(K), and B by
at most (A-1) f(1) T(K).

Coloured traces: computations/mtower_fusion_engine.py (fusion-basis q-6j engine, arb balls), cross-checked here
against the F6b engine at k = 1, 2, 3 on every piece.

MeV multiplier (owner card 2026-12-04): the ruled energy unit U-1 = m_e/f, f = q^2 (q^2 - 1)/(q^4 + 1). Q_beta(n) =
m_n - m_p - m_e (codata_2022_source), the unit F10h/F11b used, is kept as an unscored comparison. The ruled trace-pipeline
row of ACCURACY.md Table 3.2a uses the tower-summed E_0 (qbeta_e0.tower_summed) instead; the witness carries both,
and the chart-free ratios B_3/B_2, B_4/B_2 do not depend on the choice. Neither unit is derived (lead, F12 O7).

Run from the repository root:
    python3 computations/mtower_colour_fidelity.py [K]        (default K = 20)
"""
from __future__ import annotations

import json
import os
import sys
import time
from decimal import Decimal
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parent
for _p in (str(HERE), str(HERE / "substrate"), str(HERE / "qbeta"), str(HERE / "probes" / "mtower"),
           str(REPO / "tools" / "qou-substrate" / "python")):
    if _p not in sys.path:
        sys.path.insert(0, _p)

import mpmath as mp  # noqa: E402

WORK_DPS = 90
OUT_DPS = 40

import f2c_gg_bond_links_probe as F2C  # noqa: E402  (ruled words, bond, cells; F6b engine for the cross-check)

mp.mp.dps = WORK_DPS  # the probe chain sets its own COMPUTE_DPS on import; restore ours

import codata_2022_source as CODATA  # noqa: E402
import mtower_fusion_engine as E  # noqa: E402
import qbeta_e0  # noqa: E402
from flint import arb  # noqa: E402
from _divided_power_commring import (  # noqa: E402
    colour_weight_ladder_mpf,
    colour_weight_tail_closed_mpf,
    qi_ladder_mpf,
    slot_f_commring_mpf,
)
from _li_2_q_util import load_q_50dps  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402
import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parents[1] / "tools" / "qou-substrate" / "python"))
from qou_substrate.particles import nuclide as _nuclide  # noqa: E402  (particle catalogue)

X = F2C.X
K_DEFAULT = 20
# Chart (owner 2026-12-04 ~18:08Z, msg cmsg_01CLiYvjTLE97k3bqmy2GDQMPBNzsyU2Q5qwcjxycrJeoC, "update this way,
# especially if fixes compute"): the observable is the conjugation average of the word, E_Z(W) = (+)_J (t_J/d_J) 1,
# the trace-preserving conditional expectation onto the centre (Lean QOU/MassTheory/CentreAveraging.lean), so
# R^_k = [k+1]^n Sum_J [J+1] t_J^2/d_J / J_k(W)^2 is a braid-class invariant (closes N23) and needs only the channel
# traces of W, not the doubled word W^+ W. The former chart (herm, fixed presentations) is the backup:
# QOU_MTOWER_CHART=herm.
CHART = os.environ.get("QOU_MTOWER_CHART", "centre")
# Bond reference (owner 2026-12-04 23:26Z, card cmsg_01CLiYvjTLE97k3bqmy2GDQM5b14PGe7UurfMxYtS4ShsZ, "Yes, common strand
# space (b = L)"): each bond term compares the bond word with the nucleon read on the SAME strand space,
# b(Y) = M_{n+1}(1 (x) Y) - M_{n+1}(bond.Y). The Markov trace ignores idle strands, so in the herm chart this equals the
# former M_n(Y) - M_{n+1}(bond.Y); the centre chart does not (1/x^Z = 1 + chi^2 from Plancherel, and an idle strand
# lowers chi^2 by data processing: Lean QOU/MassTheory/CentreFusionDataProcessing.lean), so the former per-piece
# reading carried a strand-count dilution D >= 0 (audit docs/audits/2026-12-04-m1-centre-chart-fusion-loss.md).
# Backup: QOU_MTOWER_BOND_REF=per_piece reproduces the former reading.
BOND_REF = os.environ.get("QOU_MTOWER_BOND_REF", "common_strands")
MEV_UNIT = "U1_me_over_f"       # the one place the scorecard's MeV unit is chosen (owner card 2026-12-04: N21 -> U-1)
NUCLEI = tuple((_lab, *_nuclide(_lab).zn) for _lab in ("2H", "3H", "3He", "4He", "12C"))
AME_PATH = REPO / "computations" / "data" / "ame2020.json"


def fmt(v, d=OUT_DPS):
    return mp.nstr(v, d)


def ame_binding_mev(Z: int, A: int) -> mp.mpf:
    raw = json.loads(AME_PATH.read_text(), parse_float=str)
    for e in raw["entries"]:
        if int(e["Z"]) == Z and int(e["A"]) == A:
            return mp.mpf(str(Decimal(e["binding_energy_per_A_keV"]) * A / Decimal(1000)))
    raise KeyError((Z, A))


def to_mp(a: arb) -> mp.mpf:
    return mp.mpf(a.mid().str(WORK_DPS, radius=False))


def rel_rad(a: arb) -> mp.mpf:
    return mp.mpf(a.rad().str(5, radius=False)) / abs(to_mp(a))


_WORKER_WORDS: dict = {}     # filled by main() before the worker pool forks


def _j_task(task):
    """Worker: one coloured trace J_k of one word; returns (cache key, mid, relative radius)."""
    key, k = task
    cw, n = _WORKER_WORDS[key]
    if key.endswith(":Z"):   # centre chart: J_k(E_Z W^+ E_Z W) from the channel traces of W alone
        _, a = E.centre_fidelity(cw, k, n, _WORKER_WORDS["__H__"])
    else:
        a = E.J_hecke(cw, k, n, _WORKER_WORDS["__H__"])
    return f"{key}|{k}", to_mp(a), rel_rad(a)


def main() -> int:
    t0 = time.time()
    K = int(sys.argv[1]) if len(sys.argv) > 1 else K_DEFAULT
    q = load_q_50dps()[0]
    h = q - 1 / q
    E.set_q(mp.nstr(q, WORK_DPS))
    H = E.Q() - 1 / E.Q()

    q_inv = mp.mpf(1) / q
    delta = q + q_inv
    qis = qi_ladder_mpf(delta, K + 2)

    def br(m):
        return qis[m] if m < len(qis) else (q ** m - q ** -m) / h

    def f(x):
        # Lean-backed Fock-Goncharov `[CommRing R]` slot evaluator (`ColourFidelity.formalSlotFSeries`):
        # f = h ln E(x), E the Euler divided-power series (one series for all x, one log1p; owner 2026-12-04).
        return slot_f_commring_mpf(x, q, q_inv, eps=mp.mpf(10) ** -(WORK_DPS + 5))

    f_li2 = F2C.M.tower_term_li2q  # -Li_2^q(-x), production definition, for the identity check
    f_check = max(abs(f(x) - f_li2(x)) for x in (mp.mpf("0.1"), mp.mpf("0.5"), mp.mpf(1)))

    def conv(w):
        out = []
        for c, d, g in X.shift(w)[0]:
            assert abs(c - 1) < mp.mpf(10) ** -60
            out.append((1, arb(mp.nstr(d, WORK_DPS)), g))
        return out

    pieces = {"p": F2C.WP, "n": F2C.WN, "G": F2C.WG,
              "bond.p": F2C.bond(0) + F2C.shifted(F2C.WP, 1),
              "bond.n": F2C.bond(0) + F2C.shifted(F2C.WN, 1),
              "bond.G": F2C.bond(0) + F2C.shifted(F2C.WG, 1)}
    # The nucleon with one idle strand (strand 0), on the bond's strand space. Only needed in the centre chart:
    # in herm it equals the bare nucleon exactly (Markov property; checked to 1e-60 in
    # probes/mtower/m1_centre_chart_fusion_loss_probe.py).
    spect = {}
    if BOND_REF == "common_strands" and CHART != "herm":
        for Y in ("p", "n", "G"):
            sw = F2C.shifted(X.shift(pieces[Y])[0], 1)
            spect["spect." + Y] = ([(1, arb(mp.nstr(d, WORK_DPS)), g) for c, d, g in sw], X.strands(sw))

    # cross-check the fusion engine against F6b (k = 1..3; W^dag W at n = 4 only to k = 2, F6b is slow there)
    xmax = mp.mpf(0)
    for nm, w in pieces.items():
        n = X.strands(X.shift(w)[0])
        for ww, kmax in ((w, 3), (X.dag(w) + w, 3 if n == 3 else 2)):
            for k in range(1, kmax + 1):
                ref = F2C.Jw(ww, k, n)
                mine = to_mp(E.J_hecke(conv(ww), k, n, H))
                xmax = max(xmax, abs(mine - ref) / abs(ref))
    print(f"fusion engine vs F6b (k <= 3): max rel dev {fmt(xmax, 5)}", flush=True)

    tau = colour_weight_ladder_mpf(q, K)
    f1 = f(mp.mpf(1))
    # Optional resume cache (QOU_MTOWER_CACHE=<json path>): J_k values per (piece, k), stored as decimal
    # strings at WORK_DPS. It only saves recomputation after an interrupted run; the witness is the same.
    cache_path = os.environ.get("QOU_MTOWER_CACHE")
    cache = json.loads(Path(cache_path).read_text()) if cache_path and Path(cache_path).is_file() else {}

    # All J_k(W), J_k(W^dag W) are independent; compute them in parallel worker processes (fork). Each worker
    # runs the same single-threaded arb code on the same inputs, so every value is bit-identical to a serial run.
    words = {}
    for nm, w in pieces.items():
        n = X.strands(X.shift(w)[0])
        words[nm + ":W"] = (conv(w), n)
        if CHART == "herm":
            words[nm + ":WdW"] = (conv(X.dag(w) + w), n)
        else:
            words[nm + ":Z"] = (conv(w), n)
    for nm, (cw, n) in spect.items():
        words[nm + ":W"] = (cw, n)
        words[nm + ":Z"] = (cw, n)
    todo = [(key, k) for key in words for k in range(1, K + 1) if f"{key}|{k}" not in cache]
    todo.sort(key=lambda t: (-t[1], -words[t[0]][1], -len(words[t[0]][0])))   # largest first
    _WORKER_WORDS.clear()
    _WORKER_WORDS.update(words)
    _WORKER_WORDS["__H__"] = H
    nproc = int(os.environ.get("QOU_MTOWER_PROCS", os.cpu_count() or 1))
    jvals = {}

    def _record(ck, mid, rr):
        jvals[ck] = (mid, rr)
        if cache_path:
            cache[ck] = {"mid": mp.nstr(mid, WORK_DPS), "relrad": mp.nstr(rr, 5)}
            Path(cache_path).write_text(json.dumps(cache))

    if nproc > 1 and len(todo) > 1:
        import multiprocessing as mpr
        with mpr.get_context("fork").Pool(min(nproc, len(todo))) as pool:
            for ck, mid, rr in pool.imap_unordered(_j_task, todo):
                _record(ck, mid, rr)
    else:
        for t in todo:
            _record(*_j_task(t))
    print(f"  computed {len(todo)} coloured traces on {nproc} processes   [{time.time() - t0:.0f}s]", flush=True)

    def J_cached(key, cw, k, n):
        ck = f"{key}|{k}"
        if ck in jvals:
            return jvals[ck]
        v = cache[ck]
        return mp.mpf(v["mid"]), mp.mpf(v["relrad"])
    R, M, radmax = {}, {}, mp.mpf(0)
    for nm, w in list(pieces.items()) + [(s_, None) for s_ in spect]:
        n = X.strands(X.shift(w)[0]) if w is not None else spect[nm][1]
        nk = ":WdW" if CHART == "herm" else ":Z"
        cw, cdw = words[nm + ":W"][0], words[nm + nk][0]
        rs, mk, tot = [], [], mp.mpf(0)
        for k in range(1, K + 1):
            a, ra = J_cached(nm + ":W", cw, k, n)
            b, rb = J_cached(nm + nk, cdw, k, n)
            radmax = max(radmax, ra, rb)
            r = br(k + 1) ** n * b / a ** 2
            rs.append(r)
            tot += tau[k] * (f(1 / r) - f1)
            mk.append(tot)
        R[nm], M[nm] = rs, mk
        print(f"  {nm:>7} (n={n}): M_K = {fmt(mk[-1], 20)}   R^_K = {fmt(rs[-1], 10)}   [{time.time() - t0:.0f}s]",
              flush=True)

    rho = q ** 2 / (q ** 2 + 1)
    T_lean = (q ** 2 + 1) / (q ** 2 - 1) * q ** 2 * rho ** (K + 1)
    # Exact closed-form tail (`MassStatesDownstreamReal.colour_weight_tail_hasSum`), replacing mp.nsum:
    T_exact = colour_weight_tail_closed_mpf(q, K)
    qbeta = mp.mpf(str(CODATA.Q_BETA_MEV_DERIVED_FROM_AME))
    e0 = qbeta_e0.canonical(q=q)  # U-1 class unit, tower-summed (owner ruling 2026-12-04)
    m_e = mp.mpf(str(CODATA.M_E_MEV))
    # Owner 2026-11-30: Q_beta(n) is the scored unit (a calibration choice); E0_tower (posited, the ruled
    # row's unit) and m_e are shown as labelled, unscored alternatives. The scored unit is MEV_UNIT above.
    # Owner card 2026-12-04 ("Apply all three", PR #11328): the binding unit is the ruled energy unit
    # U-1 = m_e/f, f = q^2 (q^2 - 1)/(q^4 + 1), tower-summed; Q_beta(n) (a measured value) is kept as a comparison only.
    # Same tower factor 1/(1 - hbar_q^2), hbar_q = 1 - 1/q, as qbeta_e0.canonical (PR #11327).
    u1 = m_e * (q ** 4 + 1) / (q ** 2 * (q ** 2 - 1)) / (1 - (1 - 1 / q) ** 2)
    units = {"U1_me_over_f": u1, "Q_beta(n)": qbeta, "E0_tower": e0, "m_e": m_e}

    cs = ("P", "G")
    rows, Bdim = [], {}
    for nm, Z, N in NUCLEI:
        A = Z + N
        order = F2C.flavours(Z, N)
        for cell in cs:
            b = mp.mpf(0)
            for Y in order[1:]:
                YY = "G" if cell == "G" else Y
                ref = M.get("spect." + YY, M[YY])   # common strand space (owner 2026-12-04); = M[YY] in herm
                b += ref[-1] - M["bond." + YY][-1]
            Bdim[(nm, cell)] = b
            err = (A - 1) * f1 * T_lean
            ame = ame_binding_mev(Z, A)
            row = {"nucleus": nm, "Z": Z, "N": N, "A": A, "cell": cell, "order": "".join(order),
                   "B_dimensionless": fmt(b), "tail_error_bound_dimensionless": fmt(err),
                   "AME_B_MeV": fmt(ame, 12)}
            for u, val in units.items():
                row[f"B_MeV_{u}"] = fmt(b * val)
                row[f"err_MeV_{u}"] = fmt(err * val)
                row[f"rel_dev_vs_AME_{u}"] = fmt((b * val - ame) / ame, 12)
            # Unscored backups (owner 2026-11-30, "Keep alternatives as backups in flagged in audit"): D = -S
            # (vacuum 0, masses >= 0; scored 2026-11-30, superseded 2026-12-01) and the unsubtracted F = Sum tau f.
            # The f(1) terms cancel in B, so B_F = B_S = -B_D exactly; truncation bounds f(1) T(K) (D) and T(K) (F).
            row["backup_vacuum_forms"] = {
                "D_ge_0": {"B_dimensionless": fmt(-b), "B_MeV_Q_beta(n)": fmt(-b * qbeta),
                           "tail_error_bound_dimensionless": fmt(err), "role": "unscored backup"},
                "F_unsubtracted": {"B_dimensionless": fmt(b), "B_MeV_Q_beta(n)": fmt(b * qbeta),
                                   "tail_error_bound_dimensionless": fmt((A - 1) * T_lean),
                                   "role": "unscored backup"}}
            row["scored_vacuum_form"] = "S = Sum tau (f - f(1)) <= 0 (vacuum 0; owner 2026-12-01)"
            rows.append(row)
    ratios = {}
    for cell in cs:
        b2 = Bdim[("2H", cell)]
        ratios[cell] = {"B3H_over_B2": fmt(Bdim[("3H", cell)] / b2, 20),
                        "B3He_over_B2": fmt(Bdim[("3He", cell)] / b2, 20),
                        "B4_over_B2": fmt(Bdim[("4He", cell)] / b2, 20)}
    ame_ratios = {"B3H_over_B2": fmt(ame_binding_mev(1, 3) / ame_binding_mev(1, 2), 12),
                  "B3He_over_B2": fmt(ame_binding_mev(2, 3) / ame_binding_mev(1, 2), 12),
                  "B4_over_B2": fmt(ame_binding_mev(2, 4) / ame_binding_mev(1, 2), 12)}

    for r in rows:
        print(f"  {r['nucleus']:>4} {r['cell']}: B = {mp.nstr(mp.mpf(r['B_MeV_' + MEV_UNIT]), 10)} MeV ({MEV_UNIT})"
              f" +/- {mp.nstr(mp.mpf(r['err_MeV_' + MEV_UNIT]), 3)}   AME {r['AME_B_MeV']}")
    print("  ratios:", json.dumps(ratios), " AME:", json.dumps(ame_ratios))

    wb = (WitnessBuilder("mtower-colour-fidelity", engine="mpmath+python-flint-arb")
          .set_audit_only("docs/audits/2026-11-30-mtower-colour-fidelity-production.md")
          .set_description(
              "PROVISIONAL derived colour-fidelity mass tower (owner 2026-11-30): M_S(W) = Sum_k tau(P_k) (f(1/R^_k) - "
              "f(1)), R^_k = [k+1]^n J_k(E_Z(W)^dag E_Z(W))/J_k(W)^2 with E_Z the conjugation average onto the centre (owner 2026-12-04; CHART=" + CHART + "), f = -Li_2^q(-.), vacuum form S (owner 2026-12-01); B = M(free) - M(bound) over the "
              "gamma-gamma V^3 bond pieces, cells P and G; truncated at K with the Lean tail bound f(1) T(K) (F8). "
              "No fitting.")
          .add_parameter("K", K)
          .add_parameter("work_dps", WORK_DPS)
          .add_parameter("arb_prec_bits", 360)
          .add_parameter("scorecard_mev_unit", MEV_UNIT)
          .add_parameter("bond_reference", BOND_REF)
          .add_parameter("q0", fmt(q, 50))
          .add_data("units_MeV", {u: fmt(v, 30) for u, v in units.items()})
          .add_data("truncation", {
              "K": K, "rho": fmt(rho, 30),
              "T_lean_K": fmt(T_lean, 20),
              "T_lean_statement": "Sum_{k>K} tau(P_k) <= ((q^2+1)/(q^2-1)) q^2 rho^(K+1)  "
                                  "(QOU/MassTheory/MTower/ColourTailBound.lean, PR #10534)",
              "tail_sum_tau_exact": fmt(T_exact, 20),
              "f_of_1": fmt(f1, 30),
              "per_bond_bound_f1_times_T": fmt(f1 * T_lean, 20),
              "per_bond_error_bound": "f(1) T_lean_K (dimensionless; D form); B error <= (A-1) f(1) T_lean_K",
          })
          .add_data("pieces", {nm: {"n": X.strands(X.shift(w)[0]),
                                    "M_K": fmt(M[nm][-1]),
                                    "backup_M_F_K": fmt(f1 * mp.fsum(tau[1:]) + M[nm][-1]),
                                    "backup_M_D_K": fmt(-M[nm][-1]),
                                    "M_by_K": [fmt(v, 20) for v in M[nm]],
                                    "R_hat_by_k": [fmt(v, 20) for v in R[nm]]} for nm, w in pieces.items()})
          .add_data("pieces_common_strand_reference", {
              nm: {"n": spect[nm][1], "M_K": fmt(M[nm][-1]), "M_by_K": [fmt(v, 20) for v in M[nm]],
                   "R_hat_by_k": [fmt(v, 20) for v in R[nm]],
                   "dilution_D_K": fmt(M[nm][-1] - M[nm.split(".", 1)[1]][-1])} for nm in spect})
          .add_data("rows", rows)
          .add_data("chart_free_ratios", ratios)
          .add_data("piece_locality", {
              "statement": "B is piece-local: B = Sum_{i>=2} [M(1 (x) Y_i) - M(bond.Y_i)] (common strand space, owner 2026-12-04). In cell G every bond is the same "
                           "piece, so B = (A-1) b(G) and B_3/B_2 = 2, B_4/B_2 = 3 by construction, at every K. The "
                           "chart-free test fails by construction, not by truncation: a sum of pairwise bond terms "
                           "cannot reproduce light-nuclear binding (Lean QOU.MassTheory.AmeBindingNotPairwise).",
              "lean": "QOU.MassTheory.AmeBindingNotPairwise (ame_b3_ne_zero, ame_not_isPairwise)"})
          .add_data("rulings_2026_11_30", {
              "presentation_dependence": ("Centre chart (owner 2026-12-04, N23 retired as derived): E_Z(W) = (+)_J (t_J/d_J) 1_{M_J} "
                                          "is the trace-preserving conditional expectation onto the centre, so R^_k is a "
                                          "braid-class invariant (Lean QOU/MassTheory/CentreAveraging.lean, avg_conj)."
                                          if CHART == "centre" else
                                          "Backup herm chart: presentation-dependent, not conjugation-invariant at real q "
                                          "(F10l, PR #10551); numbers are for the fixed presentations listed."),
              "stabilisation": "No Markov stabilisation (w sigma_n^(+-1)) occurs in the production pieces; the bond "
                               "pieces add one strand through the V(0)^3 word, which is not a stabilisation move, so "
                               "the universal stabilisation factor c(+-) of F10l does not apply.",
              "vacuum": "S scored: M_S = Sum_k tau(P_k)(f(1/R^_k) - f(1)) <= 0, vacuum 0 (owner ruling 2026-12-01, "
                        "consistent with the adopted stretch principle: binding grows with excess resistance; "
                        "supersedes D = -S of 2026-11-30). D and the unsubtracted F are flagged, unscored backups. "
                        "B_S = B_F = -B_D.",
              "relaxable_assumptions": "Every ruled-but-underived principle used here (the stretch principle, the "
                                       "vacuum form, the tau(P_k) measure, the normalised Markov state, the bond "
                                       "premise P, the MeV unit) is a relaxable assumption, not a derived result.",
              "no_go": "Under cluster decomposition (B a sum of per-bond terms), no choice of sign or unit reaches "
                       "4He at 28.3 MeV together with 2H (proved, PR #10573)."})
          .add_data("fixed_presentations", {
              nm: {"strands": X.strands(X.shift(w)[0]),
                   "letters": [[mp.nstr(c, 30), mp.nstr(d, 30), g] for c, d, g in X.shift(w)[0]],
                   "letter_meaning": "(c, d, g) = c s_g + d in H_n(q); s_g - h = sigma_g^-1"}
              for nm, w in pieces.items()})
          .add_data("unit_roles", {"U1_me_over_f": "scored (ruled energy unit U-1 = m_e/f, owner card 2026-12-04)",
                                   "Q_beta(n)": "unscored comparison (measured value; was the scored unit 2026-11-30 to 2026-12-04)",
                                   "E0_tower": "unscored alternative (posited; the ruled trace row's unit)",
                                   "m_e": "unscored alternative (calibration input m_e)"})
          .add_data("ame_ratios", ame_ratios)
          .add_data("cell_used_by_ruled_trace_row", "G (bare V^3 nucleon cell, p = n; ACCURACY.md Table 3.2a)")
          .add_data("cross_checks", {"fusion_vs_f6b_max_rel_dev_k_le_3": fmt(xmax, 5),
                                     "arb_max_rel_radius": fmt(radmax, 5),
                                     "f_vs_production_li2q_max_abs_dev": fmt(f_check, 5)}))
    wb.add_assertion("fusion_engine_matches_f6b_k_le_3", computed=fmt(xmax, 5), expected="0",
                     tolerance="1e-40", source="F6b colour-tower engine (f6b_colour_tower_probe.J) on all six pieces")
    wb.add_assertion("arb_radius_negligible", computed=fmt(radmax, 5), expected="0", tolerance="1e-40",
                     source="python-flint arb ball radii of every J_k, relative")
    wb.add_assertion("f_equals_production_li2q", computed=fmt(f_check, 5), expected="0", tolerance="1e-40",
                     source="mass_at_3A_proper.tower_term_li2q = -Li_2^q(-x)")
    wb.add_assertion("tail_sum_below_lean_bound", computed=1 if T_exact <= T_lean else 0, expected=1, tolerance=0,
                     source="numerical Sum_{k>K} tau(P_k) vs the Lean bound T(K)")
    path = wb.save()
    print(f"wrote {path}  ({time.time() - t0:.0f}s)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
