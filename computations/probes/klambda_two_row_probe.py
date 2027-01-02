#!/usr/bin/env python3
"""Per-block depths that separate the two-row blocks, and the exhaustive no-go (qou-9f4h).

Preregistered in docs/audits/2026-12-07-klambda-two-row-prereg.md (commit 1cfec9f83) before
this ran. Same object and arithmetic as klambda_rowcount_probe.py (PR #12726): ball arithmetic
at 256 bits, certified eigenvalue enclosures, no float64 in any certified step, no AME input.

Rules R-lambda2, R-lambda2+, R-2j, R-dim are scored directly. Test E decides, over every
function k : blocks -> N, which keep |tower| <= W (W = 2, 10, 100):

* c_lambda(k) is computed exactly (ball) for k = 0..K.
* For every k >= K one option "tail" stands for all of them: c_lambda(k) lies in the ball
  c_lambda(K) +/- r_lambda, with r_lambda = |y| sum_a |Phi^{<=K}(mu_a)| (exp(2 s_a) - 1),
  s_a = |mu_a| q^{-K}/(q - 1), valid when |mu_a| q^{-K-1} <= 1/2. This is the q-generic bound
  QOU.Transcendental.MassTheory.MTower.TwoRowDepth.norm_prod_inv_sub_one_le (Lean), applied at q0.
* The enumeration runs over exact integers (midpoints rounded to 2^-S) as a superset filter;
  every candidate it keeps is then decided in ball arithmetic.

Run:  QOU_H3A_MPF=1 python3 computations/probes/klambda_two_row_probe.py
"""
from __future__ import annotations

import itertools
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj, q0_stamped  # noqa: E402,F401
import json
import os
import sys
from fractions import Fraction
from pathlib import Path

os.environ.setdefault("QOU_H3A_MPF", "1")
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
sys.path.insert(0, str(HERE))

import numpy as np  # noqa: E402  # float64-ok: exact int64 arithmetic only
from flint import acb, arb  # noqa: E402

import mass_at_3A_proper as M  # noqa: E402
from klambda_rowcount_probe import ATOMS, phi_depth, rho, to_arb  # noqa: E402
from wedderburn_jones_markov import y_lambda_at  # noqa: E402

K = 300
WINDOWS = (2, 10, 100)
RULES = {
    "R-lambda2": lambda s: s[1] if len(s) > 1 else 0,
    "R-lambda2+": lambda s: max(1, s[1] if len(s) > 1 else 0),
    "R-2j": lambda s: s[0] - (s[1] if len(s) > 1 else 0),
    "R-dim": lambda s: s[0] - (s[1] if len(s) > 1 else 0) + 1,
}


def real_ball(v: acb) -> arb:
    """The real part, widened by the imaginary radius (c_lambda(k) is real: conjugate pairs)."""
    im = v.imag
    assert im.contains(0), f"imaginary part not zero: {im}"
    return v.real + arb(0, im.mid().abs_upper() + im.rad())


def block_table(mus, ya: arb, qa: arb):
    qi = 1 / qa
    cols = []
    phis = [acb(1)] * len(mus)
    cols.append(real_ball(ya * sum(phis, acb(0))))
    t = acb(qi)
    for _k in range(1, K + 1):
        phis = [p / (1 - t * mu) for p, mu in zip(phis, mus)]
        t = t * qi
        cols.append(real_ball(ya * sum(phis, acb(0))))
    # tail option: every k >= K
    qK = qi ** K
    r = arb(0)
    for p, mu in zip(phis, mus):
        am = abs(mu)
        assert am * qK * qi < arb(1) / 2, "tail bound hypothesis fails; raise K"
        s = am * qK / (qa - 1)
        r += abs(p) * ((2 * s).exp() - 1)
    r = abs(ya) * r
    tail = cols[K] + arb(0, r.mid() + r.rad())
    return cols, tail


def exact(x: arb) -> Fraction:
    m, e = x.man_exp()
    m, e = int(m), int(e)
    return Fraction(m * 2 ** e) if e >= 0 else Fraction(m, 2 ** (-e))


def to_int(b: arb, scale: int) -> int:
    return round(exact(b.mid()) * scale)


def err_int(b: arb, scale: int) -> int:
    return int(exact(b.rad()) * scale) + 2


def exhaustive(tables, names, two_row, W, scale):
    """All functions blocks -> {0..K, tail} with |sum| <= W, decided in balls."""
    opts = [cols + [tail] for cols, tail in tables]
    ints = [np.array([to_int(b, scale) for b in o], dtype=np.int64) for o in opts]
    # per-option error, in units of 1/scale: ball radius + rounding, rounded up
    errs = [max(err_int(b, scale) for b in o) for o in opts]
    tol = W * scale + sum(errs)
    nb = len(opts)
    left, right = list(range(nb // 2)), list(range(nb // 2, nb))

    def sums(idx):
        vals = np.zeros(1, dtype=np.int64)
        for i in idx:
            vals = (vals[:, None] + ints[i][None, :]).ravel()
        return vals, [len(ints[i]) for i in idx]

    lv, lshape = sums(left)
    rv, rshape = sums(right)
    order = np.argsort(rv, kind="stable")
    rvs = rv[order]
    lo = np.searchsorted(rvs, -lv - tol, side="left")
    hi = np.searchsorted(rvs, -lv + tol, side="right")
    cands = []
    for a in np.nonzero(hi > lo)[0]:
        ka = tuple(int(x) for x in np.unravel_index(a, lshape))
        for b in order[lo[a]:hi[a]]:
            cands.append(ka + tuple(int(x) for x in np.unravel_index(b, rshape)))
    admissible, ambiguous = [], []
    for c in cands:
        tot = sum((opts[i][j] for i, j in enumerate(c)), arb(0))
        if abs(tot) <= W:  # certified: whole ball inside the window
            admissible.append((c, tot))
        elif not (abs(tot) > W):
            ambiguous.append((c, tot))
    lab = lambda j: "k>=%d" % K if j == K + 1 else j  # noqa: E731
    two = [i for i, nm in enumerate(names) if nm in two_row]

    def restr(c):
        return tuple(lab(c[i]) for i in two)

    sep_adm = [c for c, _ in admissible if len(set(restr(c))) > 1]
    sep_amb = [c for c, _ in ambiguous if len(set(restr(c))) > 1]
    return {
        "window": W,
        "candidates_after_integer_filter": len(cands),
        "admissible": len(admissible),
        "ambiguous": len(ambiguous),
        "two_row_restrictions_admissible": sorted({str(restr(c)) for c, _ in admissible}),
        "separating_admissible": [[lab(j) for j in c] for c in sep_adm],
        "separating_ambiguous": [[lab(j) for j in c] for c in sep_amb],
        "admissible_k": [[lab(j) for j in c] for c, _ in admissible],
        "examples": [{"k": [lab(j) for j in c], "tower": t.str(15)} for c, t in admissible[:12]],
    }


def main() -> int:
    q, _h = M._q_pair()
    qa = to_arb(q)
    qi = 1 / qa
    out = {"q": qa.str(60), "K": K, "prereg": "1cfec9f83", "atoms": {}}
    for name, (Z, N) in ATOMS.items():
        n = 3 * (Z + N)
        word = M.atom_braid_word_3A(Z, N, q=q)
        ys = y_lambda_at(n, q_val=q)
        names, tables, shapes = [], [], []
        rules = {r: acb(0) for r in RULES}
        for shape, y in ys.items():
            ya = to_arb(y)
            if ya == 0:
                continue
            sigmas, dim, _ = M._cached_seminormal(tuple(shape), q)
            if dim == 0:
                continue
            mus = rho(sigmas, dim, word).eig(multiple=True)
            shp = tuple(int(x) for x in shape)
            names.append(str(list(shp)))
            shapes.append(shp)
            tables.append(block_table(mus, ya, qa))
            for r, f in RULES.items():
                for mu in mus:
                    rules[r] += acb(ya) * phi_depth(mu, qi, f(shp))
        two_row = [str(list(s)) for s in shapes if len(s) == 2]
        mx = max(max(abs(exact(b.mid())) for b in cols + [tail]) for cols, tail in tables)
        bits = int(mx).bit_length() + len(tables).bit_length() + 2
        scale = 2 ** (61 - bits)
        rec = {
            "n": n,
            "blocks": names,
            "rules": {r: {"k": {nm: RULES[r](s) for nm, s in zip(names, shapes)},
                          "tower": real_ball(v).str(15), "abs": abs(v).str(10)}
                      for r, v in rules.items()},
            "table": {nm: {"k=%d" % k: cols[k].str(12) for k in (0, 1, 2, 3, 4, 5, 10, 20, 40, 160, K)}
                      | {"k>=K": tail.str(8)} for nm, (cols, tail) in zip(names, tables)},
            "scale_bits": 61 - bits,
            "E": [exhaustive(tables, names, two_row, W, scale) for W in WINDOWS],
        }
        out["atoms"][name] = rec
        print(f"\n{name} (n={n}) blocks {names}")
        for r, v in rec["rules"].items():
            print(f"  {r:>11}: k={v['k']}  tower={v['tower']}")
        for nm in names:
            t = rec["table"][nm]
            print(f"  c{nm}: " + "  ".join(f"{k}:{t[k][:14]}" for k in ("k=0", "k=1", "k=2", "k=3", "k=10", "k>=K")))
        for e in rec["E"]:
            print(f"  E W={e['window']}: cand={e['candidates_after_integer_filter']} adm={e['admissible']} "
                  f"amb={e['ambiguous']} sep_adm={len(e['separating_admissible'])} "
                  f"sep_amb={len(e['separating_ambiguous'])} two-row={e['two_row_restrictions_admissible'][:8]}")
    # Secondary, NOT preregistered (labelled post-hoc): a depth rule is a function of the shape
    # alone, so T and 3He (same blocks) must get the same depths; and k = 0 drops the product.
    post = {}
    for wi, W in enumerate(WINDOWS):
        adm = {a: {tuple(x) for x in out["atoms"][a]["E"][wi]["admissible_k"]} for a in out["atoms"]}
        pos = {a: {x for x in v if all(j != 0 for j in x)} for a, v in adm.items()}
        sep = lambda x: len(set(x[1:])) > 1  # noqa: E731  (block 0 is the one-row (n))
        common = pos["tritium"] & pos["he3"]
        post[str(W)] = {
            "D_k>=1_separating": sorted(map(list, (x for x in pos["deuteron"] if sep(x))), key=str),
            "T_and_3He_k>=1_common": sorted(map(list, common), key=str),
            "T_and_3He_k>=1_common_separating": sorted(map(list, (x for x in common if sep(x))), key=str),
        }
        print(f"post-hoc W={W}: D sep k>=1 {len(post[str(W)]['D_k>=1_separating'])}; "
              f"T&3He common k>=1 {len(common)}, separating {post[str(W)]['T_and_3He_k>=1_common_separating']}")
    out["post_hoc_not_preregistered"] = post
    # keep the witness small: full lists are reproducible by re-running; record their hashes
    import hashlib
    for rec in out["atoms"].values():
        for e in rec["E"]:
            for key in ("admissible_k", "separating_admissible"):
                full = json.dumps(e.pop(key), default=_mpfj)
                e[key + "_sha256"] = hashlib.sha256(full.encode()).hexdigest()
                e[key + "_count"] = len(json.loads(full))
            e["two_row_restrictions_admissible"] = len(e["two_row_restrictions_admissible"])
    post_sizes = {W: {k: len(v) for k, v in d.items()} for W, d in post.items()}
    for W, d in post.items():
        for k in list(d):
            if k.startswith("D_") and len(d[k]) > 80:
                d[k] = {"count": len(d[k]), "first": d[k][:40]}
    out["post_hoc_sizes"] = post_sizes
    dst = HERE / "klambda-two-row.witness.json"
    from qou_substrate.witness import WitnessBuilder as _WB
    _payload = q0_stamped(out, "proton")
    _WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="python", q0_anchor="proton")
    _awj(dst, _payload, indent=1)
    print(f"\nwrote {dst}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
