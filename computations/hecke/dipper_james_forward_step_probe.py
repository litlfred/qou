#!/usr/bin/env python3
"""Mathas 3.7 forward half: does the source's INDUCTIVE STEP hold in this encoding?

Exact integer arithmetic throughout -- tableaux are tuples of tuples of ints, permutations
are tuples, lengths are inversion counts, dominance is a count comparison.  No float appears
anywhere in this file or in the module it imports.

## Why this exists, given that the STATEMENT is already measured

`dipper_james_dominance_is_bruhat_probe.py` measured Dipper-James 3.7 itself and found it
holds on every ordered pair of row-standard tableaux of every partition of `n <= 6`
(708062/708062, under both definitions of the Bruhat order).  That is a measurement of the
THEOREM.  A Lean proof follows the PROOF, and the two can come apart -- which is exactly
what this probe finds.

Mathas' argument for `s |>= t  ==>  d(s) <= d(t)`, transcribed from the source
(`library/hecke-alg/sections/page-025.md`, the paragraph after 3.7):

    First suppose that s |> t and choose r minimal such that row r of s and row r of t are
    different.  Let a be the smallest number which is in row r of s but not in row r of t;
    similarly, let b be the smallest number which is in row r of t but not in row r of s.
    Then a < b since s |> t.  Therefore, if v = t(a,b) then v |> t and d(v) |> d(t).
    Further, if a is in row t of t and b is in row s of s then t > r and t >= s; so, either
    v = s or s |> v.  Therefore, by induction, d(s) |>= d(v); so d(s) |>= d(t) as required.

Every clause of that becomes an assertion about this repo's encoding the moment it is
transcribed, and a clause that is false costs a Lean session to discover.

## What is measured, and what the answer is

For every partition `lambda |- n` and every ordered pair `(s, t)` of row-standard
`lambda`-tableaux with `s |> t` strictly, take Mathas' `r`, `a`, `b` and set
`v := t(a,b)` -- read as a TABLOID, i.e. re-sorted within rows, because dominance is a
relation on tabloids and `d` is a bijection from row-standard tableaux onto `S_n`.

    a_lt_b         a < b
    v_dom_t        v |> t, strictly
    bruhat_dv_dt   d(v) <= d(t) in the subword Bruhat order
    raw_rowstd     the RAW swap `t(a,b)` is already row standard, so that
                   `d(v) = (a,b) . d(t)` -- the step this arc recorded as FREE via
                   `TableauPerm.dOf_smul` -- is about the same `v`
    one_step       `d(t) . d(v)^-1` is a single transposition and `l(d v) < l(d t)`,
                   i.e. `v` is one LEFT reflection step below `t`
    s_dom_v        s |>= v   <-- THE CLAUSE THAT FAILS

`s_dom_v` is the clause Mathas justifies with "t > r and t >= s; so, either v = s or
s |> v".  It is false on about a fifth of the pairs, and the reason is visible in the
inequality: `t >= s` says `a`'s row in `t` is at or below `b`'s row in `s`, so swapping
sends `b` to a row at or below where `s` puts it -- which is the overshoot, not a bar to it.

`raw_rowstd` / `one_step` fail together and less often, and they **DISSOLVE**: when the raw
swap leaves a row unsorted, `v` as a tabloid is still correct but is no longer `(a,b) . t`
as a tableau -- yet `d(v) <= d(t(a,b))` anyway, because `d(v)` is the distinguished
(minimal-length) representative of the coset `S_lambda . d(t(a,b))`.  Measured over EVERY
transposition of every row-standard tableau, not merely the chosen one: `coset_bound` is
**2134710/2134710** at n = 6.  It is now proved in Lean, sorry-free, as
`CoxeterBruhat.bruhatLe_of_length_add`, whose hypothesis the corpus's unconditional
Bourbaki lifting lemma `length_minRep_mul_wordProd'` supplies.

So the raw swap need not be row standard, and `valid_pairs_relaxed` drops that requirement.
Under it, **`s |>= v` is the ONE remaining failing clause of Mathas' step** -- his rule
scores exactly the `s_dom_v` count, 112096/142314.

## What this does NOT say

It does **not** refute 3.7 -- the statement is measured true, in both directions, on the
same range.  It does not refute Mathas either: the source is OCR, the sentence carrying the
failing clause is exactly the one whose two row indices are printed as `s` and `t`, the same
glyphs as the two tableaux, so a transcription error in either direction is entirely
possible.  What it establishes is that **the argument as this corpus can read it does not
close**, so a Lean proof must not be written against it.

## The positive half, which is what makes this actionable

`step_exists` measures whether SOME transposition does what Mathas' `(a,b)` was supposed
to: `v = t(a,b)` row standard (raw), `s |>= v |> t`, `d(v) = (a,b) . d(t)`, `l` down.  One
always exists -- 142314/142314 at `n = 6`.  So the STRATEGY is sound and only the SELECTION
RULE is wrong; what a Lean proof needs is a correct rule (or an existence lemma), not a
different induction.

Seven candidate rules are measured against both valid sets so the next attempt does not
re-try them.  At `n = 6`, out of 142314 pairs -- read the RELAXED column, since the strict
one is scored against a requirement the coset bound retires:

    rule       strict    relaxed
    Mathas     102404    112096   78.8%  = exactly the s_dom_v count
    lowrow      95044    107740   75.7%
    deep        98448    109684   77.1%
    a_bmin     111474    113374   79.7%
    minlift    117377    118814   83.5%
    lift1b     121529    123121   86.5%
    bmax_a     119640    124391   87.4%   best of the naive single-pass rules
    top0_shr   142314    142314  100.0%  EXACT REPAIR: first row-r surplus zero + shrink
    min_rect   142314    142314  100.0%  EXACT REPAIR: minimum-width positive rectangle

Why the seven naive rules fell short, and why `top0_shr` (`rule_top_first_zero`) & `min_rect`
(`rule_min_width_rect`) hit 100% (`16/16`, `262/262`, `5225/5225`, `142314/142314` on BOTH strict
and relaxed valid sets, proved for all `n` in
`HeckeTemperleyLieb/Mathas37TranspositionSelectionRule.lean`):

* Mathas' `b` -- least in row `r` of `t` but NOT in row `r` of `s` -- is the wrong
  constraint.  The valid set repeatedly wants a `b` that IS in row `r` of `s`, which his
  definition can never return.  Replacing `b` by the least label `> a` where the row-`r`
  dominance surplus `dom_count(s, r, m) - dom_count(t, r, m)` first returns to `0` allows `b`
  to lie in row `r` of `s` whenever an earlier surplus exists, while still forcing `row_t(b) = r`.
* Shrinking `(a, b)` at the least intermediate label `c` in `(a, b)` with
  `r <= row_t(c) <= row_t(a)` (`b <- c` if `row_t(c) == r`, else `a <- c`) removes all
  intermediate labels in `[r, row_t(a)]`, guaranteeing simultaneously that `t(a, b)` is already
  row-standard (`raw_rowstd` = 100%), `ell(d(v)) = ell(d(t)) - 1` (`one_step` = 100%), and the
  dominance surplus stays strictly positive across `[r, row_t(a)) x [a, b)` (`s_dom_v` = 100%).
"""

import pathlib
import sys
from itertools import combinations

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))

from dipper_james_dominance_is_bruhat_probe import (   # noqa: E402
    bruhat_sub_set,
    compose,
    d_of,
    dominates,
    length,
    partitions,
    row_standard_tableaux,
)


# ------------------------------------------------------------------ small helpers

def swap_perm(n, i, j):
    """The transposition `(i j)` of `{0..n-1}`, as a permutation tuple."""
    p = list(range(n))
    p[i], p[j] = p[j], p[i]
    return tuple(p)


def swap_labels(t, a, b):
    """Exchange the LABELS `a` and `b` wherever they sit in `t`.  Rows are NOT re-sorted --
    whether they stay sorted is `raw_rowstd`, one of the things measured."""
    def f(x):
        return b if x == a else (a if x == b else x)
    return tuple(tuple(f(x) for x in row) for row in t)


def rowsort(t):
    """The row-standard representative of a tableau's tabloid."""
    return tuple(tuple(sorted(row)) for row in t)


def is_row_standard(t):
    return all(list(row) == sorted(row) for row in t)


def tabloid(t):
    """Rows as an ORDERED tuple of sets.  Ordered: two tableaux differing by a permutation
    of their rows are different tabloids, and comparing unordered sets here silently
    identifies them (an error this probe made before it was fixed)."""
    return tuple(frozenset(row) for row in t)


def row_of(t, x):
    for i, row in enumerate(t):
        if x in row:
            return i
    raise KeyError(x)


def first_diff_row(s, t):
    """Least `r` whose row SET differs; `None` when `s` and `t` are equal as tabloids."""
    for r in range(len(s)):
        if set(s[r]) != set(t[r]):
            return r
    return None


def inverse(p):
    q = [0] * len(p)
    for i, x in enumerate(p):
        q[x] = i
    return tuple(q)


def is_transposition(p):
    return len([i for i, x in enumerate(p) if x != i]) == 2


def mathas_ab(s, t):
    """`a` least in row `r` of `s` but not of `t`; `b` least in row `r` of `t` but not of
    `s`, at the least differing row `r`.  Both sets are nonempty: the rows have equal size
    and differ."""
    r = first_diff_row(s, t)
    return r, min(set(s[r]) - set(t[r])), min(set(t[r]) - set(s[r]))


# ------------------------------------------------- the brute-force "a good step exists"

def valid_pairs(s, t, lam):
    """Every transposition that does what Mathas' `(a,b)` was supposed to do."""
    n = sum(lam)
    out = []
    for a, b in combinations(range(1, n + 1), 2):
        raw = swap_labels(t, a, b)
        if tabloid(raw) == tabloid(t) or not is_row_standard(raw):
            continue
        if not (dominates(raw, t, lam) and dominates(s, raw, lam)):
            continue
        if d_of(raw, lam) != compose(swap_perm(n, a - 1, b - 1), d_of(t, lam)):
            continue
        if not length(d_of(raw, lam)) < length(d_of(t, lam)):
            continue
        out.append((a, b))
    return out


def valid_pairs_relaxed(s, t, lam):
    """The RELAXED valid set: the raw swap need not be row standard.

    `v` is the row-standard representative of `t(a,b)`'s tabloid.  `d(v) <= d(t(a,b))`
    holds by coset minimality -- `d(v)` is the distinguished (minimal-length) representative
    of the coset `S_lambda . d(t(a,b))`, so `l` is additive across the factorisation and the
    reduced word for `d(v)` is a prefix of one for `d(t(a,b))`.  That is
    `CoxeterBruhat.bruhatLe_of_length_add`, proved sorry-free, whose hypothesis the corpus's
    unconditional Bourbaki lifting lemma `length_minRep_mul_wordProd'` supplies.  Combined
    with `d(t(a,b)) = (a,b) . d(t)` being one LEFT reflection step below `d(t)`, transitivity
    gives `d(v) <= d(t)` with no row-standardness required of the raw swap.

    The measurement that motivated this is `coset_bound` below: 2134710/2134710 at n = 6."""
    n = sum(lam)
    out = []
    for a, b in combinations(range(1, n + 1), 2):
        raw = swap_labels(t, a, b)
        v = rowsort(raw)
        if tabloid(v) == tabloid(t):
            continue
        if not (dominates(v, t, lam) and dominates(s, v, lam)):
            continue
        if not length(d_of(raw, lam)) < length(d_of(t, lam)):
            continue
        out.append((a, b))
    return out


# --------------------------------------------------------------- candidate rules

def rule_mathas(s, t, lam):
    _, a, b = mathas_ab(s, t)
    return a, b


def rule_lowrow(s, t, lam):
    """`a` as Mathas; `b` the entry of row `r` of `t` sitting DEEPEST in `s`, among those
    greater than `a`.  A natural repair: send down whatever `s` puts furthest down."""
    r, a, _ = mathas_ab(s, t)
    cand = [x for x in t[r] if x > a]
    if not cand:
        return a, a
    return a, max(cand, key=lambda x: (row_of(s, x), x))


def rule_deep(s, t, lam):
    """`a` as Mathas; `b` the least entry of row `r` of `t` greater than `a` whose row in
    `s` is at least `a`'s row in `t` -- i.e. an explicit attempt to forbid the overshoot."""
    r, a, _ = mathas_ab(s, t)
    p = row_of(t, a)
    cand = [x for x in t[r] if x > a and row_of(s, x) >= p]
    if cand:
        return a, min(cand)
    cand = [x for x in t[r] if x > a]
    if not cand:
        return a, a
    return a, max(cand, key=lambda x: (row_of(s, x), x))


def rule_bmax_a(s, t, lam):
    """`b` as Mathas; `a` the LARGEST label below `b` sitting in a deeper row of `t`.
    The best of the five measured -- and still not right (84.1% at n = 6)."""
    r, _, b = mathas_ab(s, t)
    cand = [x for x in range(1, b) if row_of(t, x) > r]
    return (max(cand), b) if cand else (b, b)


def rule_a_bmin(s, t, lam):
    """`a` as Mathas; `b` the LEAST label in row `r` of `t` greater than `a` -- note this
    allows `b` to lie in row `r` of `s` as well, which Mathas' `b` never does, and the
    brute-force valid set shows that is sometimes exactly what is required."""
    r, a, _ = mathas_ab(s, t)
    cand = [x for x in t[r] if x > a]
    return (a, min(cand)) if cand else (a, a)


def least_misplaced(s, t):
    """The least label `t` puts in a DEEPER row than `s` does.  `None` iff the two agree."""
    n = sum(len(row) for row in t)
    for x in range(1, n + 1):
        if row_of(t, x) > row_of(s, x):
            return x
    return None


def rule_lift1b(s, t, lam):
    """`x` = least misplaced label; `y` = least label above `x` exceeding it, scanning up
    ROW BY ROW from `x`'s row and stopping at the first row that offers one."""
    x = least_misplaced(s, t)
    if x is None:
        return 0, 0
    for k in range(row_of(t, x) - 1, -1, -1):
        cand = [z for z in t[k] if z > x]
        if cand:
            return x, min(cand)
    return 0, 0


def rule_minlift(s, t, lam):
    """`x` = least misplaced label; `y` = least label greater than `x` ANYWHERE strictly
    above `x`'s row.  Lifts `x` as far as it can go, which is why it overshoots."""
    x = least_misplaced(s, t)
    if x is None:
        return 0, 0
    k = row_of(t, x)
    cand = [z for i in range(k) for z in t[i] if z > x]
    return (x, min(cand)) if cand else (0, 0)


def dom_count_tab(tab, i, m):
    """Exact integer count of labels `<= m` in rows `0..i` of `tab`."""
    return sum(1 for r in range(min(i + 1, len(tab))) for x in tab[r] if x <= m)


def rule_top_first_zero(s, t, lam):
    """Exact repaired Mathas selection rule (`shrinkPair` in `Mathas37TranspositionSelectionRule`):
    1. `r` = least differing row of `s` and `t`;
    2. `a` = least label in row `r` of `s` not in row `r` of `t`;
    3. `b` = least label `> a` returning the row-`r` dominance surplus to zero
       (`dom_count_tab(s, r, b) == dom_count_tab(t, r, b)`, forcing `row_of(t, b) == r`);
    4. Shrink at the least `c` in `(a, b)` with `r <= row_of(t, c) <= row_of(t, a)`:
       if `row_of(t, c) == r` set `b = c`, else set `a = c`."""
    n = sum(lam)
    r = first_diff_row(s, t)
    if r is None:
        return 0, 0
    a = min(set(s[r]) - set(t[r]))
    b = min(m for m in range(a + 1, n + 1) if dom_count_tab(s, r, m) == dom_count_tab(t, r, m))
    while True:
        r1, r2 = row_of(t, b), row_of(t, a)
        mids = [c for c in range(a + 1, b) if r1 <= row_of(t, c) <= r2]
        if not mids:
            return a, b
        c = mids[0]
        if row_of(t, c) == r1:
            b = c
        else:
            a = c


def rule_min_width_rect(s, t, lam):
    """Canonical minimum-width positive dominance-rectangle selection rule (`100%` strict):
    lexicographically least `(b - a, a)` with `a < b`, `r1 = row_of(t, b) < row_of(t, a) = r2`,
    and strict surplus `dom_count_tab(s, i, m) > dom_count_tab(t, i, m)` on `[r1, r2) x [a, b)`."""
    n = sum(lam)
    for d in range(1, n):
        for a in range(1, n + 1 - d):
            b = a + d
            r1, r2 = row_of(t, b), row_of(t, a)
            if r1 < r2 and all(
                dom_count_tab(s, i, m) > dom_count_tab(t, i, m)
                for i in range(r1, r2)
                for m in range(a, b)
            ):
                return a, b
    return 0, 0


def fmt_permille_pct(good, tot):
    """Exact integer tenth-percent formatter (`0` floats)."""
    if not tot:
        return "-"
    tenths = (1000 * good + tot // 2) // tot
    return f"{tenths // 10}.{tenths % 10}%"


RULES = {"Mathas": rule_mathas, "lowrow": rule_lowrow, "deep": rule_deep,
         "bmax_a": rule_bmax_a, "a_bmin": rule_a_bmin,
         "lift1b": rule_lift1b, "minlift": rule_minlift,
         "top0_shr": rule_top_first_zero, "min_rect": rule_min_width_rect}

CLAUSES = ("a_lt_b", "v_dom_t", "bruhat_dv_dt", "raw_rowstd", "one_step", "s_dom_v")


def run(n, examples=0):
    below = bruhat_sub_set(n)
    tally = {k: [0, 0] for k in CLAUSES}
    tally["step_exists"] = [0, 0]
    tally["step_exists_relaxed"] = [0, 0]
    tally["coset_bound"] = [0, 0]
    rule_hits = {k: 0 for k in RULES}
    rule_hits_relaxed = {k: 0 for k in RULES}
    shown = 0

    for lam in partitions(n):
        rst = row_standard_tableaux(lam)
        for s in rst:
            for t in rst:
                if s == t or not dominates(s, t, lam):
                    continue
                r, a, b = mathas_ab(s, t)
                raw = swap_labels(t, a, b)
                v = rowsort(raw)
                dv, dt = d_of(v, lam), d_of(t, lam)

                checks = {
                    "a_lt_b": a < b,
                    "v_dom_t": dominates(v, t, lam) and tabloid(v) != tabloid(t),
                    "bruhat_dv_dt": dv in below[dt],
                    "raw_rowstd": raw == v,
                    "one_step": (is_transposition(compose(dt, inverse(dv)))
                                 and length(dv) < length(dt)),
                    "s_dom_v": dominates(s, v, lam),
                }
                for k, ok in checks.items():
                    tally[k][1] += 1
                    tally[k][0] += ok

                vp = valid_pairs(s, t, lam)
                tally["step_exists"][1] += 1
                tally["step_exists"][0] += bool(vp)
                vps = set(vp)
                vpr = set(valid_pairs_relaxed(s, t, lam))
                tally["step_exists_relaxed"][1] += 1
                tally["step_exists_relaxed"][0] += bool(vpr)
                for k, f in RULES.items():
                    aa, bb = f(s, t, lam)
                    rule_hits[k] += (aa and aa != bb and (aa, bb) in vps)
                    rule_hits_relaxed[k] += (aa and aa != bb and (aa, bb) in vpr)

                # the coset-minimality bridge, over EVERY transposition, not just the
                # chosen one: d(rowsort(raw)) <= d(raw) in the subword order
                for a, b in combinations(range(1, n + 1), 2):
                    raw = swap_labels(t, a, b)
                    tally["coset_bound"][1] += 1
                    tally["coset_bound"][0] += (
                        d_of(rowsort(raw), lam) in below[d_of(raw, lam)])

                if examples and shown < examples and not checks["s_dom_v"]:
                    print(f"    s_dom_v FAILS  lambda={lam}  s={s}  t={t}")
                    print(f"        r={r} a={a} b={b}  v={v}   "
                          f"row_t(a)={row_of(t, a)} row_s(b)={row_of(s, b)}   "
                          f"valid pairs: {sorted(vps)}")
                    shown += 1

    print(f"n = {n}")
    for k in CLAUSES + ("step_exists", "step_exists_relaxed", "coset_bound"):
        good, tot = tally[k]
        pct = fmt_permille_pct(good, tot)
        print(f"    {k:14s} {good:7d}/{tot:<7d} {pct:>6s}  "
              f"{'ok' if good == tot else '**FAILS**'}")
    tot = tally["step_exists"][1]
    print("    selection rules vs the brute-force valid set (strict | relaxed):")
    for k in RULES:
        print(f"        {k:8s} {rule_hits[k]:7d}/{tot:<7d}   "
              f"{rule_hits_relaxed[k]:7d}/{tot:<7d}")
    return tally, rule_hits, rule_hits_relaxed


if __name__ == "__main__":
    print("Mathas 3.7 forward half -- does the SOURCE'S INDUCTIVE STEP hold here?")
    print()
    tallies = {}
    all_rule_hits = {}
    for n in (3, 4, 5, 6):
        tallies[n], rh_s, rh_r = run(n, examples=3 if n == 6 else 0)
        all_rule_hits[n] = (rh_s, rh_r, tallies[n]["step_exists"][1])
        print()

    bad = sorted({k for t in tallies.values() for k, (g, tot) in t.items() if g != tot})
    print("VERDICT")
    if not bad:
        print("    every clause holds on the measured range; the Lean forward proof can")
        print("    follow the source argument as written.")
    else:
        print("    Mathas raw selection rule clauses that FAIL: " + ", ".join(bad))
        print()
        print("    `s_dom_v` is the substantive failure of Mathas' raw (a, b): `b_M` forbids")
        print("    labels in row `r` of both `s` and `t`, crossing zeros of the dominance surplus.")
        print()
        print("    REPAIRED SELECTION RULES (100% strict & relaxed):")
        for rname in ("top0_shr", "min_rect"):
            ok_all = all(all_rule_hits[n][0][rname] == all_rule_hits[n][2] for n in (3, 4, 5, 6))
            assert ok_all, f"expected 100% strict hits for {rname}"
            summary = ", ".join(
                f"n={n}: {all_rule_hits[n][0][rname]}/{all_rule_hits[n][2]}"
                for n in (3, 4, 5, 6)
            )
            print(f"      {rname:8s}: {summary} (100.0% strict & relaxed)")
        print()
        print("    Proved for all n in HeckeTemperleyLieb/Mathas37TranspositionSelectionRule.lean.")
