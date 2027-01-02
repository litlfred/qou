#!/usr/bin/env python3
"""Higgs carrier criterion probe (bean qou-4tee), preregistered in PREREGISTRATION.md.

Exact arithmetic: integer braid data, Laurent polynomials in sympy (Kauffman bracket state sum,
reduced Burau / Alexander). SnapPy only for component knot types. No measured values.
Letters: +i = sigma_{i-1} in paper indexing (sigma_0 = letter 1).
"""
import sys as _sys; from pathlib import Path as _Path
for _p in _Path(__file__).resolve().parents:
    if (_p / 'tools' / 'qou-substrate' / 'python').is_dir():
        if str(_p / 'tools' / 'qou-substrate' / 'python') not in _sys.path:
            _sys.path.insert(0, str(_p / 'tools' / 'qou-substrate' / 'python'))
        break
from qou_substrate.witness import WitnessBuilder as _WB  # noqa: E402
import itertools, json, subprocess, sys, pathlib
import sympy as sp

A, t = sp.symbols("A t")
WORDS = {
    "fig8_4_1": ([1, -2, 1, -2], 3),
    "T28_B2": ([1] * 8, 2),
    "T28_B3": ([1] * 8 + [2], 3),
    "L10n36": ([1, 1, 2, 2, 1, -3, -2, -2, -2, -3], 4),
    "control_trefoil": ([1, 1, 1], 2),
    "control_hopf": ([1, 1], 2),
}
RES = {"assertions": []}


def check(name, computed, expected):
    ok = computed == expected
    RES["assertions"].append({"name": name, "computed": str(computed), "expected": str(expected), "passed": ok})
    print(("PASS " if ok else "MISS ") + name + ": " + str(computed) + (" (expected " + str(expected) + ")" if not ok else ""))
    return ok


def exp_sum(w):
    return sum(1 if a > 0 else -1 for a in w)


def components(w, n):
    perm = list(range(n))
    for a in w:
        i = abs(a) - 1
        perm[i], perm[i + 1] = perm[i + 1], perm[i]
    seen, c = set(), 0
    for s in range(n):
        if s in seen:
            continue
        c += 1
        x = s
        while x not in seen:
            seen.add(x)
            x = perm.index(x)
    return c


def bracket(w, n):
    """Kauffman bracket of the braid closure: sigma = A*1 + A^-1*e, sigma^-1 = A^-1*1 + A*e."""
    # arcs: initial arcs 0..n-1 at bottom; each crossing creates two new arcs
    cross = []
    cur = list(range(n))
    nxt = n
    for a in w:
        i = abs(a) - 1
        a_in, b_in = cur[i], cur[i + 1]
        c_out, d_out = nxt, nxt + 1
        nxt += 2
        cross.append((a > 0, a_in, b_in, c_out, d_out))
        cur[i], cur[i + 1] = c_out, d_out
    closure = [(cur[k], k) for k in range(n)]
    d = -A**2 - A**-2
    total = 0
    for state in itertools.product((0, 1), repeat=len(cross)):
        par = list(range(nxt))

        def find(x):
            while par[x] != x:
                par[x] = par[par[x]]
                x = par[x]
            return x

        def uni(x, y):
            par[find(x)] = find(y)

        for x, y in closure:
            uni(x, y)
        power = 0
        for s, (pos, a_in, b_in, c_out, d_out) in zip(state, cross):
            identity = (s == 0)
            if identity:  # vertical smoothing
                uni(a_in, c_out); uni(b_in, d_out)
            else:  # horizontal (e)
                uni(a_in, b_in); uni(c_out, d_out)
            # coefficient: positive: identity A, e A^-1; negative: identity A^-1, e A
            power += (1 if identity else -1) * (1 if pos else -1)
        loops = len({find(x) for x in range(nxt)})
        total += A**power * d ** (loops - 1)
    return sp.expand(total)


def jones(w, n):
    br = bracket(w, n)
    v = sp.expand((-A**3) ** (-exp_sum(w)) * br)
    # substitute A = t^(-1/4): v is a Laurent polynomial in A^4 (knots) or A^2 * A^4 (2-comp links)
    s = sp.symbols("s")  # s = t^(1/2) => A = s^(-1/2); work with A^2 = 1/s
    v_s = sp.expand(v.subs(A, s ** sp.Rational(-1, 2)))
    return sp.simplify(v_s), s


def bar_symmetric(vs, s):
    return sp.expand(vs - vs.subs(s, 1 / s)) == 0


def burau_alexander(w, n):
    """Alexander polynomial of the closure as the (n-1)-minor of I - (unreduced Burau)."""
    def U(i, sign):
        M = sp.eye(n)
        blk = sp.Matrix([[1 - t, t], [1, 0]])
        if sign < 0:
            blk = blk.inv()
        M[i:i + 2, i:i + 2] = blk
        return M
    B = sp.eye(n)
    for a in w:
        B = B * U(abs(a) - 1, 1 if a > 0 else -1)
    M = (sp.eye(n) - B)[: n - 1, : n - 1]
    # the (n-1)-minor of I - (unreduced Burau) is the Alexander polynomial up to units
    return sp.factor(sp.expand(M.det()))


def laurent_span(expr, var):
    expr = sp.together(sp.expand(expr))
    num, den = sp.fraction(expr)
    p = sp.Poly(sp.expand(num), var)
    degs = [m[0] for m in p.monoms()]
    return (max(degs) - min(degs)) if degs else None


def main():
    print("P1 exponent sums and components")
    check("expsum_4_1", exp_sum(WORDS["fig8_4_1"][0]), 0)
    check("expsum_T28_B2", exp_sum(WORDS["T28_B2"][0]), 8)
    check("expsum_T28_B3", exp_sum(WORDS["T28_B3"][0]), 9)
    check("expsum_L10n36", exp_sum(WORDS["L10n36"][0]), 0)
    for k, c in (("fig8_4_1", 1), ("T28_B2", 2), ("T28_B3", 2), ("L10n36", 2)):
        check("components_" + k, components(*WORDS[k]), c)

    print("P2 Jones polynomials (Kauffman bracket state sum), s = t^(1/2)")
    J = {}
    for k in ("control_trefoil", "control_hopf", "fig8_4_1", "T28_B2", "L10n36"):
        vs, s = jones(*WORDS[k])
        J[k] = vs
        print("   V_%s = %s" % (k, sp.expand(vs)))
    s = sp.symbols("s")
    fig8_expected = s**4 - s**2 + 1 - s**-2 + s**-4
    check("control_fig8_jones", sp.expand(J["fig8_4_1"] - fig8_expected) == 0, True)
    tref = sp.expand(J["control_trefoil"])
    tref_ok = sp.expand(tref - (-s**-8 + s**-6 + s**-2)) == 0 or sp.expand(tref - (-s**8 + s**6 + s**2)) == 0
    check("control_trefoil_jones_up_to_mirror", tref_ok, True)
    check("bar_symmetric_4_1", bar_symmetric(J["fig8_4_1"], s), True)
    check("bar_symmetric_T28", bar_symmetric(J["T28_B2"], s), False)
    check("bar_symmetric_L10n36", bar_symmetric(J["L10n36"], s), True)
    RES["jones"] = {k: str(sp.expand(v)) for k, v in J.items()}

    print("P3 -chi bounds")
    ub = {k: len(WORDS[k][0]) - WORDS[k][1] for k in ("fig8_4_1", "T28_B2", "L10n36")}
    check("braid_seifert_ub_4_1", ub["fig8_4_1"], 1)
    check("braid_seifert_ub_T28", ub["T28_B2"], 6)
    alex = {k: burau_alexander(*WORDS[k]) for k in ("fig8_4_1", "T28_B2", "L10n36")}
    for k, v in alex.items():
        print("   Delta_%s(t) = %s" % (k, v))
    RES["alexander"] = {k: str(v) for k, v in alex.items()}
    # For a mu-component link: span Delta <= 2g + mu - 1 = 1 - chi, so -chi >= span - 1.
    span_f = laurent_span(alex["fig8_4_1"], t)
    span_t = laurent_span(alex["T28_B2"], t)
    check("alex_lb_4_1", span_f - 1, 1)
    check("alex_lb_T28", span_t - 1, 6)
    span_l = None if sp.simplify(alex["L10n36"]) == 0 else laurent_span(alex["L10n36"], t)
    print("   L10n36 single-variable Alexander:", alex["L10n36"], "(span %s)" % span_l)
    RES["L10n36_minus_chi_witness"] = "4 (braid orientation), 2..4 other (n12_l10n36_genus witness)"

    print("P4 components and the strand exchange")
    # T(2,8) in B2: conjugation by sigma_0 maps sigma_0^8 to itself and swaps strands 0,1
    def free_reduce(w):
        out = []
        for a in w:
            if out and out[-1] == -a:
                out.pop()
            else:
                out.append(a)
        return out
    conj = free_reduce([1] + WORDS["T28_B2"][0] + [-1])
    check("T28_conj_by_sigma0_fixes_word_and_swaps", (conj == WORDS["T28_B2"][0], components([1], 2)), (True, 1))
    try:
        import snappy
        L = snappy.Link(braid_closure=WORDS["L10n36"][0])
        def comp_genus(link, i):
            K = link.sublink([i])
            K.simplify("global")
            if len(K.crossings) == 0:
                return 0  # crossingless diagram: the unknot
            return K.knot_floer_homology()["seifert_genus"]
        comps = []
        for i in range(2):
            comps.append(comp_genus(L, i))
        print("   L10n36 component Seifert genera (HFK):", comps)
        RES["L10n36_component_genera"] = comps
        check("L10n36_components_non_isotopic", sorted(comps), [0, 2])
        T = snappy.Link(braid_closure=[1] * 8)
        tc = [comp_genus(T, i) for i in range(2)]
        check("T28_components_both_unknots", tc, [0, 0])
        RES["snappy"] = snappy.__version__
    except Exception as e:  # pragma: no cover
        check("snappy_available", repr(e), "ok")

    print("P5 corpus grep: custodial swap identified with mirror / component exchange?")
    root = pathlib.Path(__file__).resolve().parents[3]
    pat = r"custodial.{0,80}(mirror|amphichir|component exchange|exchange of (the )?components|swap of (the )?components)|(mirror|amphichir).{0,80}custodial"
    out = subprocess.run(["grep", "-rIEil", pat, str(root / "folio/quantum-observable-universe"),
                          "--include=*.md", "--include=*.lean"], capture_output=True, text=True).stdout.split()
    out = [str(pathlib.Path(p).relative_to(root)) for p in out]
    print("   hits:", out)
    RES["corpus_custodial_mirror_hits"] = out
    check("corpus_identifies_custodial_swap", len(out) > 0, False)

    passed = sum(a["passed"] for a in RES["assertions"])
    print("SUMMARY %d / %d as preregistered" % (passed, len(RES["assertions"])))
    RES["summary"] = {"passed": passed, "total": len(RES["assertions"])}
    # q0 anchor: symbolic braid data only (Laurent polynomials in A, t); never reads q0.
    RES["q0Anchor"] = "independent"
    RES["q0AnchorReason"] = "symbolic braid invariants (Kauffman bracket, Jones); never evaluates at q0"
    pathlib.Path(__file__).with_name("higgs-carrier-criterion.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(RES, script_path=__file__, engine="sympy", q0_anchor=False), indent=1))


if __name__ == "__main__":
    main()
