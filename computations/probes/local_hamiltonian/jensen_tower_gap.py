"""Bean qou-n93b, option A: is the tower term Phi_q(|V_i|) the expectation of a local operator?

Each slot word W_i = alpha_i sigma_i + beta_i equals lam_+ P_+ + lam_- P_- (LocalSlotProjectors.lean),
so V_i = tr_M(W_i) = t_+ lam_+ + t_- lam_-, with t_+ = tr_M(P_+), t_- = tr_M(P_-) and
lam_+ = alpha q + beta, lam_- = beta - alpha / q. The spectral operator Phi(h_i) = Phi(lam_+) P_+ +
Phi(lam_-) P_- has expectation t_+ Phi(|lam_+|) + t_- Phi(|lam_-|). This probe reports, per atom,
the slot-summed Jensen gap  sum_i [t_+ Phi(|lam_+|) + t_- Phi(|lam_-|)] - sum_i Phi(|V_i|), and
how many eigenvalues sit past the pole |z| = q (where the spectral form is undefined).
Atoms: the most bound isotope of each Z in AME2020 (only to choose N; no mass enters).
Run from the repository root: python3 computations/probes/local_hamiltonian/jensen_tower_gap.py
"""
import json, sys
from pathlib import Path
import mpmath as mp
ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "computations"))
import mass_at_3A_proper as M  # noqa: E402

from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(max(40, mp.mp.dps))
q = mp.mpf(M.Q0_PROTON)
z = q ** 3 / (q * q + 1)
tp, tm = (z + 1 / q) / (q + 1 / q), (q - z) / (q + 1 / q)

CAP = mp.mpf("0.98") * q  # production clip (phi_q_safe, cap_frac = 0.98)

def phi(x, clip=False):
    x = abs(x)
    if clip:
        x = min(x, CAP)
    if x >= q:
        return mp.inf
    return 1 / mp.qp(x / q, 1 / q)  # prod_k 1/(1 - q^{-k} x)

def slots(Z, N):
    word = M.atom_braid_word_3A(Z, N, allow_float64=True)
    n = 3 * (Z + N) - 1
    by = [[] for _ in range(n)]
    for c, d, g in word:
        if 0 <= g < n:
            by[g].append((mp.mpf(c), mp.mpf(d)))
    h = q - 1 / q
    out = []
    for steps in by:
        a, b = mp.mpf(0), mp.mpf(1)
        for c, d in steps:
            a, b = a * c * h + a * d + b * c, a * c + b * d
        out.append((a, b))
    return out

ame = json.load(open(ROOT / "computations" / "data" / "ame2020.json"))["entries"]
best = {}
for e in ame:
    Z, N = e["Z"], e["N"]
    if 1 <= Z <= 118 and not e.get("mass_excess_estimated"):
        be = e["binding_energy_per_A_keV"]
        if Z not in best or be > best[Z][1]:
            best[Z] = (N, be)
print(f"q0 = {mp.nstr(q, 12)}  t+ = {mp.nstr(tp, 10)}  t- = {mp.nstr(tm, 10)}")
print(f"{'Z':>3} {'A':>4} {'slots':>5} {'lam>=q':>6} {'V>=q':>5} {'sum Phi_c(|V|)':>15} {'sum <Phi_c(h)>':>15} {'rel gap':>9}")
tot = [0, 0, 0]
for Z in sorted(best):
    N = best[Z][0]
    try:
        ab = slots(Z, N)
    except Exception as ex:  # noqa: BLE001
        print(f"{Z:>3} error {ex}"); continue
    sv = ss = mp.mpf(0); pole = vpole = 0
    for a, b in ab:
        lp, lm = a * q + b, b - a / q
        V = tp * lp + tm * lm
        sv += phi(V, True)
        pole += (abs(lp) >= q) + (abs(lm) >= q)
        vpole += abs(V) >= q
        ss += tp * phi(lp, True) + tm * phi(lm, True)
    tot = [tot[0] + 2 * len(ab), tot[1] + pole, tot[2] + vpole]
    if Z <= 12 or Z % 10 == 0 or Z == 118:
        print(f"{Z:>3} {Z + N:>4} {len(ab):>5} {pole:>6} {vpole:>5} {mp.nstr(sv, 8):>15} {mp.nstr(ss, 8):>15} {mp.nstr((ss - sv) / sv, 4):>9}")
print(f"all Z: eigenvalues past the pole {tot[1]} of {tot[0]}; slot volumes V past the pole {tot[2]} of {tot[0] // 2}")
