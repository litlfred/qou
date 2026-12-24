"""Levers on the charge-symmetric base (see PREREGISTRATION.md). mpmath only; shell term is the corpus float64-intentional one."""
from qou_substrate.witness import _mpf_strict_json_default
import sys, json, os, time
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import q0_stamped  # noqa: E402
HERE = os.path.dirname(os.path.abspath(__file__))
COMP = os.path.normpath(os.path.join(HERE, "..", ".."))
for p in (COMP, os.path.join(COMP, "substrate"), os.path.join(COMP, "..", "tools", "qou-substrate", "python"),
          os.path.join(COMP, "probes", "binding_error_anatomy")):
    sys.path.insert(0, p)
import mpmath as mp
set_compute_dps(50)
from binding_error_anatomy_probe import terms
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator
from nuclear_shell_term import ShellTerm
from coulomb_energy import coulomb_energy_mev
from q_parameter import q_at
from codata_constants import M_E_MEV
W = json.load(open(os.path.join(COMP, "mass-table-comprehensive.witness.json")))["data"]["summary"]
mp_pred = mp.mpf(W["m_p_pred_MeV"]); mn_pred = mp.mpf(W["m_n_pred_MeV"])
q = q_at(50)
ev = TetrahedralSimplicialEvaluator(q, mp.mpf(str(M_E_MEV)), mp_pred, max_a=60)
sh = ShellTerm(mp_pred, q)
m_pi = mp.mpf("139.57039"); mN = (mp_pred + mn_pred) / 2
a_kin = (9 * mp.pi / 8) ** (mp.mpf(2) / 3) * m_pi ** 2 / (2 * mN) / 3
ame = {(int(e["Z"]), int(e["N"])): mp.mpf(str(e["binding_energy_total_keV"])) / 1000
       for e in json.load(open(os.path.join(COMP, "data", "ame2020.json")), parse_float=str)["entries"]
       if e.get("binding_energy_total_keV") is not None}
cache = {}
def S(Z, N):
    if (Z, N) not in cache:
        t = terms(ev, Z, N); cache[(Z, N)] = mp.fsum(t[:4])
    return cache[(Z, N)]
def B(Z, N, rule, ladder):
    A = Z + N
    s = {"R0": S(Z, N), "R1": S(min(Z, N), max(Z, N)), "R2": (S(Z, N) + S(N, Z)) / 2}[rule]
    b = s - mp.mpf(coulomb_energy_mev(Z, A))
    b = b + sh.delta_b(Z, N, b)
    if ladder: b -= a_kin * (N - Z) ** 2 / A
    return b
trials = {"T0": ("R0", False), "T1": ("R1", False), "T2": ("R2", False),
          "T3": ("R0", True), "T4": ("R1", True), "T5": ("R2", True)}
sel = [(Z, N, b) for (Z, N), b in sorted(ame.items()) if 5 <= Z + N <= 60 and Z >= 1 and N >= 1 and b > 0]
t0 = time.time(); acc = {k: [] for k in trials}
for i, (Z, N, b) in enumerate(sel):
    for k, (r, l) in trials.items():
        acc[k].append((Z, N, (B(Z, N, r, l) - b) / b, b))
    if i % 100 == 0: print(i, len(sel), round(time.time() - t0), flush=True)
def stats(rows):
    n = len(rows); den = mp.fsum(r[3] for r in rows)
    return dict(n=n, mean_abs=mp.nstr(mp.fsum(abs(r[2]) for r in rows) / n, 5),
                weighted=mp.nstr(mp.fsum(abs(r[2]) * r[3] for r in rows) / den, 5),
                signed_weighted=mp.nstr(mp.fsum(r[2] * r[3] for r in rows) / den, 5))
out = dict(a_kin_MeV=mp.nstr(a_kin, 10), trials=len(trials), nuclei=len(sel), scope="diagnostic scope (a); nothing wired", results={})
subsets = {"all": lambda r: True, "A16-60": lambda r: r[0] + r[1] >= 16, "A5-15": lambda r: r[0] + r[1] < 16,
           "|N-Z|>=4": lambda r: abs(r[1] - r[0]) >= 4, "|N-Z|<=1": lambda r: abs(r[1] - r[0]) <= 1}
for k in trials:
    out["results"][k] = {s: stats([r for r in acc[k] if f(r)]) for s, f in subsets.items()}
    print(k, trials[k], out["results"][k]["all"], out["results"][k]["A16-60"], flush=True)
json.dump(q0_stamped(out, 'proton'), open(os.path.join(HERE, "symmetric-base-levers.witness.json"), "w"), indent=1, default=_mpf_strict_json_default)
