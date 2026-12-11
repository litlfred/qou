"""Classical-vs-quantum scale-factor audit (see PREREGISTRATION.md). mpmath only; nothing wired."""
import sys, json, os, statistics
HERE = os.path.dirname(os.path.abspath(__file__))
COMP = os.path.normpath(os.path.join(HERE, "..", ".."))
for p in (COMP, os.path.join(COMP, "substrate"), os.path.join(COMP, "..", "tools", "qou-substrate", "python")):
    sys.path.insert(0, p)
from qou_substrate.precision import set_compute_dps  # noqa: E402
import mpmath as mp
set_compute_dps(50)
from q_parameter import q_at
from coulomb_energy import coulomb_energy_mev, R0_FM, HBAR_C_MEV_FM, nuclear_radius_fm, alpha_em_hbar_c_mev_fm, shape_factor

q = q_at(50); lam = mp.log(q); p = 1 / q
h = q - 1 / q
def qn(x): return (q ** x - q ** (-x)) / h
def fmt(x, n=6): return mp.nstr(x, n)
out = {"q0": fmt(q, 20), "lambda": fmt(lam, 8), "h": fmt(h, 8)}

# ---------------- Part A inventory ----------------
zD = q ** 3 / (q ** 2 + 1)
rows = []
def row(name, classical, cands, scored, note=""):
    rows.append(dict(item=name, classical=fmt(mp.mpf(classical), 8), scored=scored, note=note,
                     candidates={k: dict(value=fmt(v, 8), ratio_to_classical=fmt(v / mp.mpf(classical), 6),
                                         bar_symmetric=bool(par)) for k, (v, par) in cands.items()}))
row("edge bond share s", mp.mpf(1) / 2,
    {"1/[2]_q": (1 / qn(2), True), "z_D = q^3/(q^2+1) = q^2/[2]_q": (zD, False), "1/(1+q)": (1 / (1 + q), False)}, True,
    "exact identity z_D = q^2 / [2]_q: the whole +22.5 % is the framing factor q^2, not the quantum dimension")
row("spin-orbit premise kappa (q-1)/2", (q - 1) / 2,
    {"(q-1)/[2]_q": ((q - 1) / qn(2), True), "(q-1)/(q+1)": ((q - 1) / (q + 1), False),
     "tanh(lambda/2)(q+1)/2": (mp.tanh(lam / 2) * (q + 1) / 2, False), "q-1 (corpus two-field, K2)": (q - 1, False),
     "q^-2 (q-1) (K1)": ((q - 1) / q ** 2, False)}, False, "shell term is excluded from every scored number")
row("Coulomb radius constant 2 in sqrt(q0/2)", mp.mpf(2), {"[2]_q": (qn(2), True)}, False,
    "only in evaluator columns coul_cas/coul_beta, not production Coulomb")
row("uniform-ball self-energy 3/5", mp.mpf(3) / 5,
    {"[3]/[5]": (qn(3) / qn(5), True), "Jackson (1-p^3)/(1-p^5)": ((1 - p ** 3) / (1 - p ** 5), False)}, True,
    "production Coulomb for A > 16 (shape_factor) uses the classical ball")
row("pair weight 1/4", mp.mpf(1) / 4, {"q^2/(q^2+1)^2": (q ** 2 / (q ** 2 + 1) ** 2, True)}, False, "already q (ruled Markov at z_D)")
row("nucleon spin-isospin degeneracy g = 4", mp.mpf(4), {"[2]_q^2": (qn(2) ** 2, True)}, True, "enters a_kin = eps_F/3 through g^(-2/3) (Conditional ladder)")
row("n-p strong unit x2", mp.mpf(2), {"[2]_q": (qn(2), True)}, False, "the x2 is a ~x2 size gap; a 0.5 % change does not touch it")
row("1/h (EM linking near-coincidence)", 1 / (2 * lam), {"1/h": (1 / h, True)}, False,
    "h = 2 sinh(lambda): 1/h differs from 1/(2 lambda) by sinh(lambda)/lambda - 1 = O(lambda^2); the 4.783 carries no q-specific content beyond h itself")
row("dim of rep 27 (pairing level, qou-r6r0)", mp.mpf(27), {"dim_q(27) as sum [..] (corpus 29.43 Reading)": (mp.mpf("29.43"), True)}, False,
    "value quoted from the corpus note, not recomputed here")
row("Q_beta classical value 3/8 = C(3,1)/2^3", mp.mpf(3) / 8, {"3/[2]^3": (3 / qn(2) ** 3, True)}, False,
    "C(3,1) = 3 is a COUNT of weight vectors and stays a count; only the Markov normaliser 2^3 -> [2]^3 is quantum (already so in the Lean)")
out["A_inventory"] = rows
out["A_symmetric_deviation"] = {f"[{n}]/{n}": fmt(qn(n) / n, 6) for n in (2, 3, 4, 5)}
out["A_dim_q_over_dim"] = {"[2]^2/4": fmt(qn(2) ** 2 / 4), "[3]/3": fmt(qn(3) / 3)}

# ---------------- Part B ----------------
import statistics
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator  # noqa
from codata_constants import M_E_MEV
MT = os.path.join(COMP, "mass-table-comprehensive.witness.json")
summ = json.load(open(MT))["data"]["summary"]
ame = {}
for e in json.load(open(os.path.join(COMP, "data", "ame2020.json")), parse_float=str)["entries"]:
    if e.get("binding_energy_total_keV") is not None and not e.get("binding_energy_per_A_estimated"):
        ame[(int(e["Z"]), int(e["N"]))] = mp.mpf(str(e["binding_energy_total_keV"])) / 1000

# TB: uniform-ball self-energy coefficient for A>16 (production f*Z(Z-1)*aHC/r_rms with f=(3/5)^(3/2), r_rms=sqrt(3/5)R  =>  (3/5) Z(Z-1) aHC / R)
xs = {"TB0_3/5": mp.mpf(3) / 5, "TB1_[3]/[5]": qn(3) / qn(5), "TB2_Jackson": (1 - p ** 3) / (1 - p ** 5)}
def _median(xs):  # mpf-preserving median (statistics.median is typed -> float)
    s = sorted(xs); n = len(s)
    return s[n // 2] if n % 2 else (s[n // 2 - 1] + s[n // 2]) / 2
def EC_ball(Z, A, x):
    if Z < 2: return mp.mpf(0)
    return x * Z * (Z - 1) * alpha_em_hbar_c_mev_fm() / nuclear_radius_fm(A, "q0sq")
mir = []
for (Zl, Nl), Bl in sorted(ame.items()):
    A = Zl + Nl
    if Nl == Zl + 1 and A % 2 == 1 and 17 <= A <= 80 and (Zl + 1, Zl) in ame:
        mir.append((Zl, A, Bl - ame[(Zl + 1, Zl)]))
tb = {"n_pairs": len(mir), "x": {k: fmt(v, 8) for k, v in xs.items()}}
# self-check: TB0 reproduces production coulomb_energy_mev for A>16
chk = max(abs(EC_ball(Z, A, xs["TB0_3/5"]) - coulomb_energy_mev(Z, A)) for Z, A, _ in mir)
tb["selfcheck_TB0_vs_production_max_abs_MeV"] = fmt(chk, 4)
for k, x in xs.items():
    res = {}
    for name, lo, hi in (("A17-40", 17, 40), ("A41-80", 41, 80)):
        sub = [(Z, A, d) for Z, A, d in mir if lo <= A <= hi]
        r = [(EC_ball(Z + 1, A, x) - EC_ball(Z, A, x)) / d for Z, A, d in sub]
        res[name] = dict(n=len(sub), median_ratio=fmt(_median(r), 5))
    tb[k] = res
out["TB_ball_self_energy"] = tb

# TR: radius constant (unscored columns)
out["TR_radius_2_to_[2]"] = {"sqrt(2/[2]_q)": fmt(mp.sqrt(2 / qn(2)), 8), "E_C column factor 1/rad": fmt(1 / mp.sqrt(2 / qn(2)), 8),
                             "note": "applies only to evaluator columns coul_cas_MeV / coul_beta_MeV, not production Coulomb"}

# TG: degeneracy in a_kin
fac = (mp.mpf(4) / qn(2) ** 2) ** (mp.mpf(2) / 3)
out["TG_degeneracy"] = {"g_q": fmt(qn(2) ** 2, 8), "a_kin_factor (4/g_q)^(2/3)": fmt(fac, 8),
                        "relative_change_of_curvature": fmt(fac - 1, 4),
                        "note": "ladder curvature is linear in a_kin, so every curvature band scales by this factor exactly"}

# TK: kappa window
kap = {r_k: v for r_k, v in ((k, c["value"]) for k, c in rows[1]["candidates"].items())}
out["TK_kappa"] = {"premise_(q-1)/2": fmt((q - 1) / 2, 8),
                   "in_window_0.05_0.08": {k: bool(mp.mpf("0.05") <= mp.mpf(v) <= mp.mpf("0.08")) for k, v in kap.items()}}
print(json.dumps(out, indent=1, default=str))
json.dump(out, open(os.path.join(HERE, "classical-vs-quantum-unit.out.json"), "w"), indent=1, default=str)
