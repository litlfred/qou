"""M1 (many-body coupler): why the P cell anti-binds in the centre chart E_Z. SHADOW ONLY.

The centre chart (PR #11420) is x_k^Z(W) = J_k(W)^2 / ([k+1]^n Sum_J [J+1] t_J^2 / d_J).
Put pi_J = [J+1] t_J / J_k(W) (the word's channel distribution, Sum pi = 1, entries may be
negative) and mu_J = [J+1] d_J / [k+1]^n (the Plancherel distribution of V_k^(x)n, positive).
Then 1/x^Z = Sum_J pi_J^2 / mu_J = 1 + chi^2(pi || mu): the centre chart is the inverse of one plus
the chi-square distance of the word's channel distribution from Plancherel.

A spectator strand (1 (x) W) pushes both pi and mu through the same fusion kernel
K(J -> J') = [J'+1] / ([J+1][k+1]) for J' in J (x) k (a Markov kernel at real q > 0), so by the
data-processing inequality (Lean QOU/MassTheory/CentreFusionDataProcessing.lean) the chi-square can
only drop: x^Z(1 (x) W) >= x^Z(W). In the herm chart the spectator is exactly neutral.

So each production bond term b(Y) = M(Y) - M(bond.Y) splits as b = L - D with
  D = Sum_k tau_k [f(x(1 (x) Y)) - f(x(Y))]          (spectator dilution, >= 0 in E_Z, = 0 in herm)
  L = Sum_k tau_k [f(x(1 (x) Y)) - f(x(bond.Y))]     (what the bond letters themselves do).
This probe checks the kernel identity pi(1 (x) Y) = K pi(Y) channel by channel, checks D = 0 in
herm, and prints D and L for p, n, G.
Run from computations/: python3 -I probes/mtower/m1_centre_chart_fusion_loss_probe.py [K]
"""
import sys, time
K = int(sys.argv[1]) if len(sys.argv) > 1 else 6
sys.argv = ['x']
from pathlib import Path
R = Path(__file__).resolve().parents[2]
for p in [R, R/'substrate', R/'qbeta', R/'probes'/'mtower', R/'probes'/'meson_electron', R.parent/'tools'/'qou-substrate'/'python']:
    sys.path.insert(0, str(p))
import mpmath as mp
from qou_substrate.precision import set_compute_dps  # noqa: E402
import f2c_gg_bond_links_probe as F2C
set_compute_dps(90)
import mtower_fusion_engine as E
from flint import arb, arb_mat
from _li_2_q_util import load_q_50dps
from _divided_power_commring import slot_f_commring_mpf
q = load_q_50dps()[0]; E.set_q(mp.nstr(q, 90)); H = E.Q() - 1/E.Q()
X = F2C.X
def to_mp(a): return mp.mpf(a.mid().str(60, radius=False))
br = lambda m: (q**m - q**-m)/(q - 1/q)
f = lambda x: slot_f_commring_mpf(x, q, 1/q, eps=mp.mpf(10)**-95)
tau = [br(k+1)/br(2)**k for k in range(K+1)]
TOL = mp.mpf(10)**-25


def channel_traces(word, k, n):
    """{J: (d_J, t_J)} with the J_hecke letter normalisation (as in n23_centre_projection_probe)."""
    A, B = E.framing(k)
    letters = []
    for c, d, g in word:
        beta = arb(mp.nstr(d, 80)) / H * -1; alpha = 1 - beta
        letters.append((g, alpha * B, beta / B))
    out = {}
    for J, plist in E._paths(k, n).items():
        dJ = len(plist); cols = None
        for g, cp, cm in letters:
            Lsp = E._sparse_pair(k, n, g)[J]; new = []
            for j in range(dJ):
                if cols is None:
                    v = arb_mat(dJ, 1)
                    for r, a, b in Lsp[j]: v[r, 0] = a * cp + b * cm
                else:
                    v = None
                    for r, a, b in Lsp[j]:
                        tt = cols[r] * (a * cp + b * cm); v = tt if v is None else v + tt
                new.append(v)
            cols = new
        tr = arb(dJ) if cols is None else sum((cols[i][i, 0] for i in range(dJ)), arb(0))
        out[J] = (dJ, to_mp(A ** n * tr))
    return out


def dists(word, k, n):
    ch = channel_traces(word, k, n)
    Jk = sum(br(J+1) * t for J, (d, t) in ch.items())
    D = br(k+1)**n
    pi = {J: br(J+1) * t / Jk for J, (d, t) in ch.items()}
    mu = {J: br(J+1) * d / D for J, (d, t) in ch.items()}
    return pi, mu, Jk


def chi_x(pi, mu):
    return 1 / sum(pi[J]**2 / mu[J] for J in pi)


def push(dist, k):
    """Fusion with one spectator V_k: J -> J' in {|J-k|, ..., J+k}, weight [J'+1]/([J+1][k+1])."""
    out = {}
    for J, v in dist.items():
        for Jp in range(abs(J - k), J + k + 1, 2):
            out[Jp] = out.get(Jp, 0) + v * br(Jp+1) / (br(J+1) * br(k+1))
    return out


def x_herm(word, k, n):
    cw = [(1, arb(mp.nstr(d, 80)), g) for c, d, g in word]
    dag = [(1, arb(mp.nstr(d, 80)), g) for c, d, g in list(reversed(word)) + word]
    Jk = to_mp(E.J_hecke(cw, k, n, H))
    return Jk**2 / (br(k+1)**n * to_mp(E.J_hecke(dag, k, n, H)))


t0 = time.time()
print(f"q0 = {mp.nstr(q, 20)}, K = {K}")
summary = {}
for nm, WY in (("p", F2C.WP), ("n", F2C.WN), ("G", F2C.WG)):
    base = X.shift(WY)[0]; nb = X.strands(base)
    spect = F2C.shifted(base, 1); ns = nb + 1
    bond = X.shift(F2C.bond(0) + F2C.shifted(WY, 1))[0]; nbd = X.strands(bond)
    assert ns == nbd, (nm, ns, nbd)
    DZ = LZ = DH = LH = mp.mpf(0)
    for k in range(1, K+1):
        piY, muY, _ = dists(base, k, nb)
        piS, muS, _ = dists(spect, k, ns)
        piB, muB, _ = dists(bond, k, nbd)
        # kernel identity: the spectator pushes both distributions through one Markov kernel
        Kpi, Kmu = push(piY, k), push(muY, k)
        err = max(abs(Kpi.get(J, 0) - piS.get(J, 0)) for J in set(Kpi) | set(piS))
        errm = max(abs(Kmu.get(J, 0) - muS.get(J, 0)) for J in set(Kmu) | set(muS))
        assert err < TOL and errm < TOL, (nm, k, err, errm)
        xY, xS, xB = chi_x(piY, muY), chi_x(piS, muS), chi_x(piB, muB)
        assert xS >= xY * (1 - TOL), (nm, k, xY, xS)          # data processing
        hY, hS, hB = x_herm(base, k, nb), x_herm(spect, k, ns), x_herm(bond, k, nbd)
        assert abs(hS - hY) < TOL * (1 + hY), (nm, k, hY, hS)  # herm: spectator neutral
        dz, lz = tau[k] * (f(xS) - f(xY)), tau[k] * (f(xS) - f(xB))
        dh, lh = tau[k] * (f(hS) - f(hY)), tau[k] * (f(hS) - f(hB))
        DZ += dz; LZ += lz; DH += dh; LH += lh
        neg = min(piY.values())
        print(f"{nm} k={k}: chi2(Y)={mp.nstr(1/xY-1, 8)} chi2(1xY)={mp.nstr(1/xS-1, 8)} "
              f"chi2(bond.Y)={mp.nstr(1/xB-1, 8)}  min pi_J(Y)={mp.nstr(neg, 5)}  "
              f"kernel err {mp.nstr(err, 3)}  [{time.time()-t0:.0f}s]", flush=True)
    summary[nm] = (DZ, LZ, DH, LH)
print()
print("piece  chart   D (spectator dilution)   L (bond letters)   b = L - D")
for nm, (DZ, LZ, DH, LH) in summary.items():
    print(f"{nm:5s}  herm    {mp.nstr(DH, 10):>22s}   {mp.nstr(LH, 12):>16s}   {mp.nstr(LH - DH, 10)}")
    print(f"{nm:5s}  centre  {mp.nstr(DZ, 10):>22s}   {mp.nstr(LZ, 12):>16s}   {mp.nstr(LZ - DZ, 10)}")
