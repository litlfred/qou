#!/usr/bin/env python3
"""Stage 2 of PREREGISTRATION.md: arm (T), the Gibbs state exp(S/tau_A) on placements, tau_A = Pauli ladder
level spacing (8/(3A)) eps_F^fcc g(A). Exact enumeration when C(A,Z) <= 200,000, else Metropolis on p-n swaps
from the (G) placement (100 burn-in + 400 measured sweeps, 20 batch means). Scope (a); nothing fitted."""
import itertools, json, math, sys, time
import multiprocessing as mpl
from pathlib import Path
import numpy as np
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import states as ST  # noqa: E402
G, mp, OD = ST.G, ST.mp, ST.OD
from qou_substrate.precision import set_compute_dps  # noqa: E402
SEED, BURN, MEAS, NB, ENUM_MAX = 20261207, 100, 400, 20, 200_000


def tau(A):
    set_compute_dps(OD.WORK_DPS)
    mt = json.loads(OD.MASS_TABLE.read_text())["data"]
    m_p = mp.mpf(mt["summary"]["m_p_pred_MeV"]); m_n = (m_p + mp.mpf(mt["summary"]["m_n_pred_MeV"])) / 2
    eps = (9 * mp.pi / 8) ** (mp.mpf(2) / 3) * OD.ce.HBAR_C_MEV_FM ** 2 / (2 * m_n * (OD.C_FCC * OD.LAM) ** 2)
    t = mp.mpf(8) / (3 * A) * eps * OD.g_yukawa(A); set_compute_dps(OD.WORK_DPS)
    return t


class Local:
    def __init__(self, A):
        d = G.arrays(A); self.d = d; self.A = A
        inc = lambda M: [np.where((M == i).any(1))[0] if len(M) else np.zeros(0, int) for i in range(A)]
        self.ie, self.if_, self.it = inc(d["E"]), inc(d["F"]), inc(d["T"])
        H = d["H"]
        self.ih = [np.where(np.isin(H[:, 0], self.it[i]) | np.isin(H[:, 1], self.it[i]))[0] if len(H) else np.zeros(0, int) for i in range(A)]

    def part(self, s, e, f, t, h):
        d = self.d
        E, F, T, H = d["E"], d["F"], d["T"], d["H"]
        x = np.dot(d["sh"][e], d["bl"] + (d["b"] - d["bl"]) * (s[E[e, 0]] != s[E[e, 1]])) if len(e) else 0.0
        if len(f):
            cf = s[F[f]].sum(1); x += d["wf"] * np.dot(d["fc"][f], (cf == 1) | (cf == 2))
        if len(t):
            x += d["wt"] * np.dot(d["tc"][t], s[T[t]].sum(1) == 2)
        if len(h):
            x += d["wh"] * np.dot(d["hc"][h], (s[T[H[h, 0]]].sum(1) == 2) & (s[T[H[h, 1]]].sum(1) == 2))
        return x

    def delta(self, s, i, j):
        sets = [np.union1d(a[i], a[j]) for a in (self.ie, self.if_, self.it, self.ih)]
        before = self.part(s, *sets)
        s[i], s[j] = s[j], s[i]
        after = self.part(s, *sets)
        s[i], s[j] = s[j], s[i]
        return after - before


def enum_mean(A, Z, t):
    d = G.arrays(A)
    best = -1e300; es = []
    for c in itertools.combinations(range(A), Z):
        s = np.zeros(A, dtype=np.int64); s[list(c)] = 1
        e = G.energy(d, s); es.append(e)
    es = np.array(es); m = es.max(); w = np.exp((es - m) / t)
    return float(np.dot(w, es) / w.sum()), 0.0, float(m), len(es)


def mc_mean(A, Z, t, start):
    L = Local(A); s = start.copy(); rng = np.random.default_rng(SEED + 1000 * A + Z)
    cur = G.energy(L.d, s); best = cur
    ps = list(np.where(s == 1)[0]); ns = list(np.where(s == 0)[0])
    rec = []
    for sweep in range(BURN + MEAS):
        for _ in range(A):
            a = rng.integers(len(ps)); b = rng.integers(len(ns)); i, j = ps[a], ns[b]
            dE = L.delta(s, i, j)
            if dE >= 0 or rng.random() < math.exp(dE / t):
                s[i], s[j] = 0, 1; ps[a], ns[b] = j, i; cur += dE
                if cur > best: best = cur
        if sweep >= BURN: rec.append(cur)
    drift = abs(G.energy(L.d, s) - cur)
    rec = np.array(rec); bm = rec.reshape(NB, -1).mean(1)
    return float(rec.mean()), float(bm.std(ddof=1) / math.sqrt(NB)), float(best), drift


def job(key):
    A, Z = key
    ST.setup()
    t = float(tau(A))
    if math.comb(A, Z) <= ENUM_MAX:
        m, se, best, n = enum_mean(A, Z, t); how = "enum"
    else:
        g = SGS[f"{A},{Z}"]["gs_placement"]
        start = np.array([int(c) for c in g], dtype=np.int64)
        m, se, best, n = mc_mean(A, Z, t, start); how = "mc"
    return key, {"T": m, "se": se, "best_seen": best, "tau": t, "how": how, "aux": n}


SGS = json.loads((HERE / "strong-by-state.json").read_text())


def in_subset(A):
    return A <= 60 or 96 <= A <= 104 or 204 <= A <= 212


def main(timing=False):
    keys = list(ST.KEYS)  # the 2,542 scored nuclides
    if "--subset" in sys.argv:  # preregistered feasibility fallback
        keys = [k for k in keys if in_subset(k[0])]
    if timing:
        t0 = time.time()
        for k in [(40, 20), (100, 44), (208, 82)]:
            t1 = time.time(); job(k); print("timing", k, round(time.time() - t1, 1), "s", flush=True)
        return
    res = {}
    with mpl.get_context("fork").Pool(4) as pool:
        for i, (k, o) in enumerate(pool.imap_unordered(job, sorted(keys, key=lambda k: -k[0]), chunksize=4)):
            res[f"{k[0]},{k[1]}"] = o
            if i % 50 == 0: (HERE / "thermal-by-nuclide.partial.json").write_text(json.dumps(res))
            if i % 200 == 0: print("progress", i, len(keys), k, flush=True)
    (HERE / "thermal-by-nuclide.json").write_text(json.dumps(res, indent=0))
    print("wrote", len(res))


if __name__ == "__main__":
    main(timing="--timing" in sys.argv)
