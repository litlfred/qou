"""T = 0 pn pair term: double difference D(Z) on odd-odd N = Z nuclei (bean qou-8d6i).

Preregistration: PREREGISTRATION.md (commit 3463b0224e), written before this file ran.
mpmath, set_compute_dps(30); no float64 arithmetic. AME2020 is the comparison boundary only.
"""
import json, os, sys
from fractions import Fraction as Fr

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
sys.path[:0] = [os.path.join(ROOT, "computations"), os.path.join(ROOT, "tools/qou-substrate/python")]
import mpmath as mp
from qou_substrate.precision import set_compute_dps
set_compute_dps(30)
from qou_substrate.constants import Q_50_DIGIT_STR, M_E_MEV
import pauli_ladder_conditional as PL
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

ame = {(e["Z"], e["N"]): e for e in json.load(open(os.path.join(ROOT, "computations/data/ame2020.json")))["entries"]}
rows = {(r["Z"], r["N"]): r for r in json.load(open(os.path.join(ROOT, "computations/probes/binding_error_budget/rows_cache.json")))["rows"]}

def b_ame(Z, N):
    e = ame[(Z, N)]
    assert not e["binding_energy_per_A_estimated"], (Z, N)
    return mp.mpf(str(e["binding_energy_total_keV"])) / 1000

def b_prod(Z, N):
    return mp.mpf(rows[(Z, N)]["Bwit"])

EPS_F = mp.mpf("35.0231")

def lad(Z, N, label=True):
    s = PL.ladder_shift(N, Z, EPS_F)
    s = mp.mpf(str(s)) if not isinstance(s, mp.mpf) else s
    if not label and N == Z and Z % 2 and Z + N >= 4:
        d = mp.mpf(8) / (3 * (Z + N))
        s -= EPS_F * d / 2
    return -s

def D(f, Z):
    return f(Z, Z) - f(Z - 1, Z) - f(Z, Z - 1) + f(Z - 1, Z - 1)

q = mp.mpf(Q_50_DIGIT_STR)
z = q ** 3 / (q ** 2 + 1)
mu_m = (q - z) / (q + 1 / q)
f = q ** 2 * (q ** 2 - 1) / (q ** 4 + 1)
U1 = mp.mpf(str(M_E_MEV)) / f
P0 = -U1 * mp.log(mu_m)

table = []
for Z in range(5, 30, 2):
    A = 2 * Z
    da, dp = D(b_ame, Z), D(b_prod, Z)
    dl = dp + D(lambda a, b: lad(a, b, True), Z)
    dl0 = dp + D(lambda a, b: lad(a, b, False), Z)
    g = da - dp
    table.append(dict(Z=Z, A=A, D_AME=da, D_PROD=dp, D_LAD=dl, D_LAD0=dl0, gap=g, gap_minus_P0=g - P0, gap_times_A=g * A))

li6 = D(b_ame, 3)

def cv(xs):
    m = mp.fsum(xs) / len(xs)
    return mp.sqrt(mp.fsum((x - m) ** 2 for x in xs) / len(xs)) / abs(m)

g = [r["gap"] for r in table]
gA = [r["gap_times_A"] for r in table]
T1 = all(r["D_AME"] > 0 for r in table) and table[-1]["D_AME"] < table[0]["D_AME"] / 2
T2 = all(abs(r["D_PROD"]) < r["D_AME"] / 2 for r in table)
T3 = all(abs(r["D_AME"] - r["D_LAD"]) > abs(r["D_AME"] - r["D_LAD0"]) for r in table)
n_within = sum(1 for r in table if abs(r["gap_minus_P0"]) < 1)
T4_pred = n_within <= 3
reading_passes = n_within >= 10
T5 = cv(gA) < cv(g)

s = lambda x: mp.nstr(x, 6)
out = dict(probe="np_pair_double_difference", q0=Q_50_DIGIT_STR, mu_minus=s(mu_m), U1_MeV=s(U1), P0_MeV=s(P0),
           eps_F=str(EPS_F), D_AME_Li6=s(li6),
           table=[{k: (s(v) if isinstance(v, mp.mpf) else v) for k, v in r.items()} for r in table],
           cv_gap=s(cv(g)), cv_gap_times_A=s(cv(gA)),
           predictions=dict(T1=T1, T2=T2, T3=T3, T4_held=T4_pred, n_within_1MeV_of_P0=n_within,
                            reading_passes=reading_passes, T5=T5))
json.dump(out, open(os.path.join(HERE, "probe.out.json"), "w"), indent=1, default=_mpf_strict_json_default)
print(f"P0 {s(P0)}  mu- {s(mu_m)}  U1 {s(U1)}  D_AME(6Li) {s(li6)}")
print(" Z   A  D_AME  D_PROD  D_LAD  D_LAD0   gap  gap-P0  gap*A")
for r in table:
    print(f"{r['Z']:2d} {r['A']:3d} " + " ".join(mp.nstr(r[k], 4).rjust(7) for k in ("D_AME", "D_PROD", "D_LAD", "D_LAD0", "gap", "gap_minus_P0", "gap_times_A")))
print(out["predictions"], "cv gap", out["cv_gap"], "cv gap*A", out["cv_gap_times_A"])
