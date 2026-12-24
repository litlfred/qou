#!/usr/bin/env python3
"""core_extension_search.py — extend the A = 3 four-merge q0 passers to A = 4 above the pair bound (bean qou-brng).

Locality (computations/probes/strand_routing_locality, PR 11627): every A = 5 word above the pair bound
that fails reading 3 at q0 at a low level has a first-three-nucleon core (its letters V(s), s <= 6) that
fails as an A = 3 word, and those cores are A = 3 words of length 3-4 at the A = 3 pair bound 4, all of
which fail at q0. The A = 3 four-merge words that pass at q0 first appear at length 5 (22 words,
merge-cap-A3-L5-m4-c1.jsonl). So the targeted A = 4 candidates above the pair bound 6 are words whose core
is one of those 22 passers (up to commutation), interleaved with letters V7, V8, V9 on the fourth nucleon.
This script enumerates all such words with EXTRA extra letters, keeps those with 8 merges that pass
reading 3 classically, collapses commutation classes, and runs reading 3 at the proton pin q0 with the
nucleon-block prefix (same diagonal as merge_cap_a4_targeted.py). A targeted search, not exhaustive:
words whose core fails are skipped on the strength of the locality census. Nothing fitted; AME not read.

Usage: core_extension_search.py EXTRA [MERGES=8] [A=4 CORE_FILE]
With A > 4 the cores are the q0 passers in CORE_FILE (an A - 1 run of this script), extended onto
nucleon A with letters V(3A-5), V(3A-4), V(3A-3).
"""
from __future__ import annotations
import itertools, json, sys, time
from pathlib import Path
import mpmath as mp
from qou_substrate.witness import _mpf_strict_json_default as _mpf_json_default

HERE = Path(__file__).resolve().parent
EXTRA = int(sys.argv[1])
MERGES = int(sys.argv[2]) if len(sys.argv) > 2 else 8
A = int(sys.argv[3]) if len(sys.argv) > 3 else 4
N = 3 * A
CORE_FILE = sys.argv[4] if len(sys.argv) > 4 else "merge-cap-A3-L5-m4-c1.jsonl"
NEW = (3 * A - 5, 3 * A - 4, 3 * A - 3)  # letters touching the last nucleon
CKPT = HERE / f"core-extension-A{A}-x{EXTRA}-m{MERGES}.jsonl"
sys.argv = [sys.argv[0], "1", str(A)]
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parent / "binding_ceiling_q0"))
sys.path.insert(0, str(HERE.parent / "nucleon_blocks"))
import binding_ceiling_q0_probe as b  # noqa: E402
from merge_cap_census import cyc_lengths, classical_fail_levels  # noqa: E402
import nucleon_blocks as nb  # noqa: E402


def foata(w):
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
    cores = [json.loads(l)["gens"] for l in (HERE / CORE_FILE).read_text().splitlines()
             if json.loads(l)["pass_q0"]]
    x = [(s + 3 * a, i) for a in range(A) for (s, i) in b.V(0) * 3]
    px = x
    reps = {}
    for core in cores:
        L = len(core) + EXTRA
        for pos in itertools.combinations(range(L), EXTRA):
            for ext in itertools.product(NEW, repeat=EXTRA):
                w, ci, ei = [], iter(core), iter(ext)
                for k in range(L):
                    w.append(next(ei) if k in pos else next(ci))
                if not ({3 * A - 5, 3 * A - 4} & set(w)):
                    continue  # must bond nucleon 4
                p = b.perm(px + [lt for s in w for lt in b.V(s)])
                if N - len(cyc_lengths(p)) != MERGES or classical_fail_levels(p):
                    continue
                reps.setdefault(foata(w), tuple(w))
    done = set()
    if CKPT.exists():
        done = {json.loads(l)["word"] for l in CKPT.read_text().splitlines()}
    todo = [w for w in reps.values() if "".join(f"V{s}" for s in w) not in done]
    print(f"A={A} core+{EXTRA} merges={MERGES}: {len(reps)} commutation classes, {len(done)} done, "
          f"{len(todo)} to run", flush=True)
    t0 = time.time()
    F = nb.field("q0")
    pw = [nb.letters(F, b.V(0) * 3)] * A
    Kw = [nb.letters(F, [lt for s in w for lt in b.V(s)]) for w in todo]
    diags = [dict() for _ in todo]
    for lam in (b.base.two_row(N) if todo else []):
        lam2 = (tuple(lam) + (0,))[:2]
        blk, P = nb.prefix_columns_from_blocks(F, lam2, A, pw)
        pos = {r: T for T, r in enumerate(blk.rows)}
        order = [pos[tuple(r)] for r in b.base.tableau_rows(lam)]
        for k, Kword in enumerate(Kw):
            dg, _err = nb.prefix_word_diagonal_fixed(F, lam2, P, Kword)  # fixed-point engine (PR 11673), error <= 2e-72
            diags[k][lam] = [dg[T] for T in order]
        nb._GTC.clear()
    with CKPT.open("a") as fh:
        for k, w in enumerate(todo):
            lc = b.gga.level_chars(diags[k], N, 1)
            fails = {f"{m}:{','.join(map(str, mu))}": mp.nstr(v, 12)
                     for (m, mu), v in lc.items() if v < -b.TOL}
            p = b.perm(px + [lt for s in w for lt in b.V(s)])
            rec = {"word": "".join(f"V{s}" for s in w), "gens": list(w), "pass_q0": not fails,
                   "fails_q0": fails, "merges": MERGES, "A": A,
                   "cycle_type": sorted([c for c in cyc_lengths(p) if c > 1], reverse=True)}
            fh.write(json.dumps(rec, default=_mpf_json_default) + "\n")
            print(f"  {rec['word']} {rec['cycle_type']} {'PASS' if rec['pass_q0'] else 'fail'} "
                  f"{min((int(c.split(':')[0]) for c in fails), default='-')}", flush=True)
    print(f"done {time.time() - t0:.0f}s", flush=True)


if __name__ == "__main__":
    main()
