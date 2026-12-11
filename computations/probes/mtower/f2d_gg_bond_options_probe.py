"""Front F2d (epic qou-mtwr): explore the gamma-gamma bond options side by side.

Owner 2026-11-30: "Revisit gg rule", then "no approbal given yet -- changes to selection rule",
then "justepxlore options see compute results".  So: NO selection, NO adoption, NO rule change.
The 2026-11-21 ruling (single-crossing letters superseded; their results are a bond-count
diagnostic only) and the 2026-11-25 cheapest-passing selection (card 1, #9426) stand.  [Corrected:
an earlier draft cited a "2026-11-15 gg ruling"; no such row exists.]  Columns (a) and (b) are the
ribbon colour tower (conjugation and framed Markov exact), the principled columns.  Column (c),
Q1 mass = Sum_k g(1/R_k), is a labelled RESEARCH column only: owner 2026-11-30 rejected it as the
carried form ("It fails the Markov moves and conjugation. --> NO I DO NOT WANT").  AME is a diagnostic
column only (Phase A's log-law B, copied from the witness), never a selector.

Pre-registered (posted to the owner before computing):
  Pool: all 408 gg-admissible bond words of the Phase A census (#9426,
  computations/probes/gg_deuteron_bond/gg-deuteron-all-bonds.witness.json, cell V^3 (x) V^3 on six
  strands), pure-junction ones flagged (14).  Words are concatenations of V(s) = s_s s_{s+1}^-1.
  Descriptive columns (criterion candidates, none applied as a filter):
    beta_k = J_k(atom) [k+1] / (J_k(a) J_k(b))   link chart (beta = [k+1] <=> nearly split; V(2)^3)
    components of the closure, pairwise linking numbers, prime pieces, bond writhe, crossings.
  Binding columns (per nucleon, 2H, free = separate nucleon towers):
    (a) carried chart: ribbon raw Sum_k f(1/r_k), whole nucleus
    (b) ribbon piece by piece, f(1/r), Jhat = J^fr/[k+1]^c (c = cut strands shared with earlier piece)
    (c) R chart: mass = Sum_k g(1/R_k), g = f - f(1) (owner "Q1 read downward")
    (d) F8 network: on a tree (2H is one edge) equal to (c) by F8's T3; not a separate column
    (e) AME diagnostic: Phase A B = -E0 ln r (MeV), copied
  Colours: k = 1, 2 for every word; k = 3 not run (six-strand pieces cost ~3 min each).

Run from the repository root:
    python3 computations/probes/mtower/f2d_gg_bond_options_probe.py
"""
import json
import sys
import time
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import f2c_gg_bond_links_probe as P  # noqa: E402  (F6b engine, sets COMPUTE_DPS)
import f3b_slot_sum_variants_probe as B  # noqa: E402

mp, X, T, C = P.mp, P.X, P.T, P.C
q, h, f = P.q, P.h, P.f
ONE = mp.mpf(1)
F1 = f(ONE)
g = lambda x: f(x) - F1
KK = 2
WIT = HERE.parent / "gg_deuteron_bond" / "gg-deuteron-all-bonds.witness.json"


def e(v, d=8):
    return mp.nstr(v, d)


def V(s):
    return [(ONE, mp.mpf(0), s), (ONE, -h, s + 1)]


def letters(word):
    """'V1V2..' -> list of vertex indices."""
    return [int(word[i + 1]) for i in range(0, len(word), 2)]


NUC = V(0) * 3
X0 = NUC + P.shifted(NUC, 3)


def braid(w):
    return [(g_, 1 if abs(d) < mp.mpf(10) ** -50 else -1) for _, d, g_ in w]


_W = {}


def Wk(w, n, k):
    s, _ = X.shift(w)
    key = (tuple(braid(s)), n, k)
    if key not in _W:
        _W[key] = T.Wk([(ONE, braid(s))], n, k)
    return _W[key]


def J_link(w, n, k):
    a, b = T.framing(k)
    return a ** n * b ** sum(sg for _, sg in braid(w)) * Wk(w, n, k)


def J_fr(w, n, k):
    return (q + 1 / q) ** (k * n) * Wk(w, n, k)


def components(w, n):
    pos = list(range(n))
    lk = {}
    for g_, sg in braid(w):
        a, b = pos[g_], pos[g_ + 1]
        lk.setdefault(tuple(sorted((a, b))), 0)
        lk[tuple(sorted((a, b)))] += sg
        pos[g_], pos[g_ + 1] = b, a
    perm = {pos[i]: i for i in range(n)}          # strand at top i ends at bottom position
    comp = {}
    cid = 0
    for i in range(n):
        if i in comp:
            continue
        j = i
        while j not in comp:
            comp[j] = cid
            j = perm[j]
        cid += 1
    clk = {}
    for (a, b), v in lk.items():
        ca, cb = comp[a], comp[b]
        if ca != cb:
            key = tuple(sorted((ca, cb)))
            clk[key] = clk.get(key, 0) + v
    return cid, {k: v // 2 for k, v in clk.items() if v}


def tower(Js, tf):
    tot = mp.mpf(0)
    out = []
    for k in range(1, len(Js)):
        tot += tf(abs(Js[k] / Js[k - 1]))
        out.append(tot)
    return out


def main():
    t0 = time.time()
    wit = json.load(open(WIT))["data"]["results"]["V^3"]["passing"]
    print(f"pool: {len(wit)} passing words (V^3 cell); q0 = {e(q, 20)}; colours k <= {KK}")
    nuc_link = [ONE] + [J_link(NUC, 3, k) for k in range(1, KK + 1)]
    nuc_fr = [ONE] + [J_fr(NUC, 3, k) for k in range(1, KK + 1)]
    S_nuc_a = tower(nuc_fr, lambda r: f(1 / r))
    R_nuc = B.R_direct(B.elem(NUC, 3), 3, NUC)
    S_nuc_R = mp.fsum(g(1 / r) for r in R_nuc)
    print(f"nucleon V^3: J_1 = {e(nuc_link[1], 16)}  J^fr_1 = {e(nuc_fr[1], 16)}  R = {[e(r) for r in R_nuc]}")
    rows = []
    for i, p in enumerate(wit):
        ws = p["word"]
        w = X0 + [t for s in letters(ws) for t in V(s)]
        Jl = [ONE] + [J_link(w, 6, k) for k in range(1, KK + 1)]
        Jf = [ONE] + [J_fr(w, 6, k) for k in range(1, KK + 1)]
        beta = [Jl[k] * P.br(k + 1) / nuc_link[k] ** 2 for k in range(1, KK + 1)]
        ncomp, lk = components(w, 6)
        npc = len(X.pieces(w))
        wr = sum(sg for _, sg in braid(w[len(X0):]))
        # (a) carried chart, whole nucleus
        Sa = tower(Jf, lambda r: f(1 / r))
        Ba = [(2 * x - y) / 2 for x, y in zip(S_nuc_a, Sa)]
        # (b) piece by piece
        Sb = [mp.mpf(0)] * KK
        seen = set()
        for pc in X.pieces(w):
            gens = sorted({t[2] for t in pc}); lo = gens[0]
            c = 1 if (lo in seen or (lo > 0 and (lo - 1) in seen)) else 0
            seen.update(gens)
            s_, _ = X.shift(pc); n_ = X.strands(s_)
            Js = [ONE] + [J_fr(pc, n_, k) / P.br(k + 1) ** c for k in range(1, KK + 1)]
            Sb = [u + v for u, v in zip(Sb, tower(Js, lambda r: f(1 / r)))]
        Bb = [(2 * x - y) / 2 for x, y in zip(S_nuc_a, Sb)]
        # (c) R chart
        R = B.R_direct(B.elem(w, 6), 6, w)
        Bc = (2 * S_nuc_R - mp.fsum(g(1 / r) for r in R)) / 2
        pj = all(s in (1, 2) for s in letters(ws))
        rows.append(dict(word=ws, pj=pj, cross=2 * len(letters(ws)), beta=beta, ncomp=ncomp, lk=lk,
                         pieces=npc, wr=wr, Ba=Ba, Bb=Bb, Bc=Bc, ame=p["B_MeV"]))
        if (i + 1) % 20 == 0:
            el = time.time() - t0
            print(f"  progress {i + 1}/{len(wit)}  elapsed {el:.0f}s  ETA {el / (i + 1) * (len(wit) - i - 1):.0f}s",
                  flush=True)

    rows.sort(key=lambda r: (r["cross"], r["word"]))
    print("\n== all words, ordered by crossing count (the existing tie-break order; NOT a selection) ==")
    print("  word            pj cr | beta1/[2]-1  beta2/[3]-1 | comp lk(nonzero)      pcs wr |"
          " (a) carried K=1,2      (b) piecewise K=1,2     (c) R chart | AME-diag B MeV")
    for r in rows:
        print(f"  {r['word']:<15} {'*' if r['pj'] else ' ':>2} {r['cross']:>2} | "
              f"{e(r['beta'][0] / P.br(2) - 1, 6):>11} {e(r['beta'][1] / P.br(3) - 1, 6):>11} | "
              f"{r['ncomp']:>4} {str(r['lk']):<20} {r['pieces']:>3} {r['wr']:>2} | "
              f"{e(r['Ba'][0], 6):>10} {e(r['Ba'][1], 6):>10}  {e(r['Bb'][0], 6):>10} {e(r['Bb'][1], 6):>10}"
              f"  {e(r['Bc'], 6):>10} | {mp.nstr(mp.mpf(r['ame']), 6) if r['ame'] else '-':>8}")

    print("\n== distributions over the pool (descriptive) ==")
    for lab, key in (("beta1/[2]-1", lambda r: r["beta"][0] / P.br(2) - 1),
                     ("(a) carried K=2", lambda r: r["Ba"][1]), ("(b) piecewise K=2", lambda r: r["Bb"][1]),
                     ("(c) R chart", lambda r: r["Bc"])):
        for sub, rs in (("all", rows), ("pure junction", [r for r in rows if r["pj"]])):
            vals = sorted(key(r) for r in rs)
            print(f"  {lab:<18} {sub:<14} n={len(vals):>3}  min {e(vals[0], 6):>10}  median "
                  f"{e(vals[len(vals) // 2], 6):>10}  max {e(vals[-1], 6):>10}")
    nonsplit = [r for r in rows if r["lk"]]
    print(f"  words with a nonzero linking number between closure components: {len(nonsplit)} of {len(rows)}")
    print(f"  component counts: { {c: sum(1 for r in rows if r['ncomp'] == c) for c in sorted({r['ncomp'] for r in rows})} }")
    print(f"\nruntime {time.time() - t0:.0f}s.  No selection made; the ruled bond stays V(2)^3.")


if __name__ == "__main__":
    main()
