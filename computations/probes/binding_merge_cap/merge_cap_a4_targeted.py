#!/usr/bin/env python3
"""merge_cap_a4_targeted.py — test the "2 merges per support component" hypothesis (A = 4 default; A = 3 via 4th arg).

Bean qou-brng (brief C2, front B). The A = 4, length <= 4 population of
binding_ceiling_q0_a4_probe.py has no single-component word that merges 4, so it cannot test
whether the q0 cap counts merges per connected component of the bond word's support (strand
intervals [s, s+2] of its vertices V(s), joined when they overlap). This probe takes the length-L
bond words bonding all three junctions, keeps those with a chosen (merges, components) that pass
reading 3 classically (q = 1, every level; Young's rule), collapses words equal as Hecke elements
under the commutation V(s)V(t) = V(t)V(s) for |s - t| >= 3 (Cartier-Foata normal form), and runs
reading 3 at the proton-pin q0 with the corpus seminormal helpers on one representative per class.
Records failing (level, two-row mu) cells. Ratio is not computed; AME not read; nothing fitted.
mpmath only. Results stream to a .jsonl checkpoint (resumable), single process.

Usage: merge_cap_a4_targeted.py L MERGES COMPONENTS [A=4]
-- Ref: [leitner2026] bean qou-brng; computations/probes/binding_ceiling_q0/binding_ceiling_q0_a4_probe.py
"""
from __future__ import annotations
import pathlib as _qou_pl, sys as _qou_sys  # noqa: E402
for _qou_anc in _qou_pl.Path(__file__).resolve().parents:
    if (_qou_anc / "tools" / "qou-substrate" / "python").is_dir():
        if str(_qou_anc / "tools" / "qou-substrate" / "python") not in _qou_sys.path:
            _qou_sys.path.insert(0, str(_qou_anc / "tools" / "qou-substrate" / "python"))
        break
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402
import itertools, json, sys, time
from pathlib import Path
import mpmath as mp

HERE = Path(__file__).resolve().parent
L, MERGES, NCOMP = (int(a) for a in sys.argv[1:4])
A = int(sys.argv[4]) if len(sys.argv) > 4 else 4
N = 3 * A
JUNCTIONS = [{3 * j - 2, 3 * j - 1} for j in range(1, A)]
CKPT = HERE / f"merge-cap-A{A}-L{L}-m{MERGES}-c{NCOMP}.jsonl"
sys.argv = [sys.argv[0], "1", str(A)]
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parent / "binding_ceiling_q0"))
import binding_ceiling_q0_probe as b  # noqa: E402
from merge_cap_census import cyc_lengths, classical_fail_levels  # noqa: E402  (N read from argv: A=4)


def components(w):
    cs = []
    for s in set(w):
        s = set(range(s, s + 3))
        for c in [c for c in cs if c & s]:
            cs.remove(c); s |= c
        cs.append(s)
    return len(cs)


def foata(w):
    """Cartier-Foata normal form for the commutation |s - t| >= 3 (equal Hecke elements)."""
    w, out = list(w), []
    while w:
        layer, rest, blocked = [], [], []
        for s in w:
            if all(abs(s - t) >= 3 for t in blocked) and s not in layer:
                layer.append(s)
            else:
                rest.append(s)
            blocked.append(s)
        out.append(tuple(sorted(layer)))
        w = rest
    return tuple(out)


def main():
    x = [(s + 3 * a, i) for a in range(A) for (s, i) in b.V(0) * 3]
    reps = {}
    # Depth-first over bond words: the strand permutation of x + K is built letter by letter
    # from the permutation of x (b.perm applies the swaps in word order), instead of recomputing
    # all of x + K per word; branches that can no longer touch every junction are cut.
    # Same word set and the same tests as the former itertools.product loop.
    px = b.perm(x)
    letters = range(N - 2)
    junction_of = [[j for j, J in enumerate(JUNCTIONS) if s in J] for s in letters]
    word = [0] * L

    def dfs(depth, p, hit):
        missing = len(JUNCTIONS) - len(hit)
        if missing > L - depth:
            return
        if depth == L:
            if NCOMP and components(word) != NCOMP:  # NCOMP = 0: any number of components
                return
            if N - len(cyc_lengths(p)) != MERGES or classical_fail_levels(p):
                return
            reps.setdefault(foata(word), tuple(word))
            return
        for s in letters:
            q = p[:]
            q[s], q[s + 1] = q[s + 1], q[s]
            q[s + 1], q[s + 2] = q[s + 2], q[s + 1]
            word[depth] = s
            dfs(depth + 1, q, hit | frozenset(junction_of[s]))

    dfs(0, px, frozenset())
    done = set()
    if CKPT.exists():
        done = {json.loads(l)["word"] for l in CKPT.read_text().splitlines()}
    todo = [w for w in reps.values() if "".join(f"V{s}" for s in w) not in done]
    print(f"A={A} L={L} merges={MERGES} comps={NCOMP}: {len(reps)} commutation classes, "
          f"{len(done)} done, {len(todo)} to run", flush=True)
    t0 = time.time()
    # The nucleon prefix x is the same for every bond word. Confinement keeps its matrix sparse
    # in the seminormal basis (at most 2*3^(A-1) nonzeros per column: each nucleon's word only
    # mixes tableaux that differ inside that nucleon), so it is built once, column-sparse, and
    # only the bond letters are applied per word: diag(xK)_T = sum_j x[T][j] K[j][T].
    # Same numbers as diag_of(x + K); about 40x faster per word at A = 4, and the A = 5 prefix
    # builds in about 80 s instead of about 830 s dense.
    # Lambda-outer order: the prefix for one two-row lambda is built, every bond word's diagonal
    # at that lambda is taken, and the prefix is freed before the next lambda. Peak memory is one
    # lambda block of the prefix (at A = 6 all blocks together do not fit in 15 GB).
    # Prefix from the nucleon blocks (computations/probes/nucleon_blocks, PR 11652): x on S^lambda
    # is assembled from the cached local nucleon modules in the rational GT basis, and the bond
    # word is taken in the same basis. The diagonal of xK is the same as in the corpus orthogonal
    # form (diagonal conjugation), so it is mapped back to the corpus tableau order.
    sys.path.insert(0, str(HERE.parent / "nucleon_blocks"))
    import nucleon_blocks as nb  # noqa: E402
    F = nb.field("q0")
    pw = [nb.letters(F, b.V(0) * 3)] * A
    Kw = [nb.letters(F, [lt for s in w for lt in b.V(s)]) for w in todo]
    diags = [dict() for _ in todo]
    for lam in (b.base.two_row(N) if todo else []):
        lam2 = (tuple(lam) + (0,))[:2]  # nucleon_blocks writes one-row shapes as (n, 0)
        blk, P = nb.prefix_columns_from_blocks(F, lam2, A, pw)
        pos = {r: T for T, r in enumerate(blk.rows)}
        order = [pos[tuple(r)] for r in b.base.tableau_rows(lam)]
        for k, Kword in enumerate(Kw):
            Kc = nb.sparse_word_gt(F, lam2, Kword)
            dg = [mp.fsum(P[j].get(T, 0) * v for j, v in Kc[T].items()) for T in range(len(P))]
            diags[k][lam] = [dg[T] for T in order]
        del P, blk
        nb._GTC.clear()
        print(f"  lambda {lam} done {time.time() - t0:.0f}s", flush=True)

    with CKPT.open("a") as fh:
        for k, w in enumerate(todo, 1):
            d = diags[k - 1]
            lc = b.gga.level_chars(d, N, 1)
            fails = {f"{m}:{','.join(map(str, mu))}": mp.nstr(v, 12)
                     for (m, mu), v in lc.items() if v < -b.TOL}
            rec = {"word": "".join(f"V{s}" for s in w), "gens": list(w), "pass_q0": not fails,
                   "fails_q0": fails, "merges": MERGES, "components": NCOMP, "A": A}
            fh.write(json.dumps(rec, default=_mpf_strict_json_default) + "\n"); fh.flush()
            print(f"  {k}/{len(todo)} {rec['word']} {'PASS' if rec['pass_q0'] else 'fail'}", flush=True)
    print("done", flush=True)


if __name__ == "__main__":
    main()
