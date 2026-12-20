#!/usr/bin/env python3
"""qbeta_h4_route_a_gate_probe.py — bean 8we6 Route A: three owner-authorized
4th-strand framings, built and gate-tested for the canonical c4^even rung.

Owner authorization (2026-07-13 session, PR #3769): build ALL THREE candidate
framings from the 2026-07-03 route-B prune audit and let the decoupling gate
decide. The gate (recorded in that audit): the H4 object's ladder must
reproduce the trusted H3 rungs c2^even = -8.00641…, c3^even = +86.66116…
EXACTLY; if lower rungs move, the object is wrong (honest gate-fail).

Framings (all extend the SAME validated H3 net-route element
Delta(net) = net(NF(B3·crossings(u,d,d))) − net(NF(B3·crossings(u,u,d))),
free-neutron-decay.py conventions reproduced exactly and validated against
its witness):

  A1 "brane/Hopf strand" — 4th strand of else-branch type: the pairwise
      crossing loop extended to A=4 with pairs (i,3) falling to the bare
      sigma_gen branch (crossings at gens 0,1,2).
  A2 "lepton strand"     — the emitted electron's own word, shifted to the
      upper strands: multiply by sigma_1·sigma_2·sigma_1 (e- = s0s1s0 in H3).
  A3 "4-Brunnian core"   — replace B3 = (s0·s1^-1)^3 by the alternating
      4-strand candidate B4 = (s0·s1^-1·s2·s1^-1)^3 (Brunnian-style word;
      Brunnian property NOT verified here — the gate is the test), same three
      quark crossings.

For each framing: exact symbolic Delta(net)_4 in H4 (n-agnostic GB reducer:
Hecke + far-comm + Yang-Baxter, identical rules to free-neutron-decay.py),
(q-1)-regularizability check, exact s-series ladder through s^8
(qbeta_c3even_exact_sseries_probe.py machinery, KC=4), gate on exact c2/c3
match vs the in-run H3 baseline, and c4^even for gate-passers. W3 Casoratian
reported CONDITIONALLY (c4^odd is CAL-anchored tier; c3^odd -> -2 is the q=1
shadow) for any surviving rung.

auditOnly; NO production wiring; NO fit (every number is a Taylor coefficient
of an exact object; the framings are owner-authorized design candidates and
the gate can only falsify, not tune).

Witness: qbeta-h4-route-a-gate.witness.json
"""
from __future__ import annotations

import json
import sys
import time
from fractions import Fraction
from pathlib import Path

import sympy as sp
from mpmath import mp
# Path bridge: keeps flat-namespace imports working from this cluster
# subdirectory. The bridge module puts every other cluster subdir on
# sys.path so cross-cluster bare-name imports resolve. Idempotent.
import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parent.parent))
import _path_bridge as _bridge  # noqa: E402, F401
from _precision import fmt, set_compute_dps  # noqa: E402
set_compute_dps(85)

from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder, atomic_write_json  # noqa: E402

Q0_MP = q_at(85)

HERE = Path(__file__).resolve().parent          # computations/qbeta
ROOT = HERE.parent                               # computations/
sys.path.insert(0, str(ROOT))
sys.path.insert(0, str(ROOT / "substrate"))

q, s = sp.symbols("q s", positive=True)
HA = q - 1 / q

KC = 4           # extract through c_4 (s^8)
NS = 2 * KC      # series order in s

# Trusted H3 rungs: loaded from the committed 1jrh exact-measurement witness
# (qbeta-c3even-exact-sseries.witness.json numeric_50dps), NOT hardcoded — an
# earlier draft hand-extended the bean's 6-digit quotes and tripped the repro
# assertion at 1e-9 spuriously.
_1JRH = json.loads((Path(__file__).resolve().parent / "qbeta-c3even-exact-sseries.witness.json").read_text())
C2_GATE = _1JRH["numeric_50dps"]["c2_even"]
C3_GATE = _1JRH["numeric_50dps"]["c3_even"]


# ── quiet n-agnostic GB reducer (rules identical to free-neutron-decay.py) ──
def reduce_quiet(terms_dict, max_iterations=20000):
    terms = {w: c for w, c in terms_dict.items() if c != 0}
    changed, iteration = True, 0
    while changed and iteration < max_iterations:
        changed = False
        new_terms = {}
        for word, coeff in terms.items():
            if coeff == 0:
                continue
            reduced_this = False
            # R1 Hecke: s_i^2 -> (q - q^-1) s_i + 1
            for pos in range(len(word) - 1):
                if word[pos] == word[pos + 1] and word[pos] >= 0:
                    i = word[pos]
                    w1 = word[:pos] + (i,) + word[pos + 2:]
                    w2 = word[:pos] + word[pos + 2:]
                    new_terms[w1] = sp.expand(new_terms.get(w1, sp.Integer(0)) + coeff * HA)
                    new_terms[w2] = sp.expand(new_terms.get(w2, sp.Integer(0)) + coeff)
                    reduced_this = changed = True
                    break
            if reduced_this:
                continue
            # R2 far-comm: descending adjacent pair with |i-j| >= 2
            for pos in range(len(word) - 1):
                i_gen, j_gen = word[pos], word[pos + 1]
                if abs(i_gen - j_gen) >= 2 and i_gen > j_gen and i_gen >= 0 and j_gen >= 0:
                    new_word = word[:pos] + (j_gen, i_gen) + word[pos + 2:]
                    new_terms[new_word] = sp.expand(new_terms.get(new_word, sp.Integer(0)) + coeff)
                    reduced_this = changed = True
                    break
            if reduced_this:
                continue
            # R3 Yang-Baxter (orientation: only if it lowers the word)
            for pos in range(len(word) - 2):
                a, b, c = word[pos], word[pos + 1], word[pos + 2]
                if a == c and a >= 0 and b >= 0 and abs(a - b) == 1 and (b, a, b) < (a, b, a):
                    new_word = word[:pos] + (b, a, b) + word[pos + 3:]
                    new_terms[new_word] = sp.expand(new_terms.get(new_word, sp.Integer(0)) + coeff)
                    reduced_this = changed = True
                    break
            if not reduced_this:
                new_terms[word] = sp.expand(new_terms.get(word, sp.Integer(0)) + coeff)
        terms = {w: c for w, c in new_terms.items() if c != 0}
        iteration += 1
    assert iteration < max_iterations, "reducer did not terminate"
    return terms


def mul_terms(a_terms, b_terms):
    result = {}
    for wa, ca in a_terms.items():
        for wb, cb in b_terms.items():
            w = wa + wb
            result[w] = sp.expand(result.get(w, sp.Integer(0)) + ca * cb)
    return {w: c for w, c in result.items() if c != 0}


def crossing(type_i, type_j, gen):
    """free-neutron-decay.py crossing rules (code-authoritative forms)."""
    if type_i == type_j == "u":
        return {(gen,): sp.Integer(1)}
    if type_i == type_j == "d":
        return {(gen,): sp.Integer(1), (): -HA}
    if {type_i, type_j} == {"u", "d"}:
        return {(gen,): sp.Integer(1), (): -HA / 2}
    return {(gen,): sp.Integer(1)}    # else-branch: bare sigma_gen ("Hopf")


def baryon(core, types):
    elem = dict(core)
    for i in range(len(types)):
        for j in range(i + 1, len(types)):
            elem = reduce_quiet(mul_terms(elem, crossing(types[i], types[j], i)))
    return elem


def net(terms):
    return sp.simplify(sum(terms.values(), start=sp.Integer(0)))


def _eval_rat_in_q_at_mpf(expr, q_val: mp.mpf) -> mp.mpf:
    """Evaluate a rational expression in symbolic `q` at 85-dps `mpf` `q_val`."""
    num, den = sp.fraction(sp.together(expr))
    p_num = sp.Poly(sp.expand(num), q)
    p_den = sp.Poly(sp.expand(den), q)
    v_num = mp.fsum(mp.mpf(str(c)) * (q_val ** deg[0]) for deg, c in p_num.terms())
    v_den = mp.fsum(mp.mpf(str(c)) * (q_val ** deg[0]) for deg, c in p_den.terms())
    return v_num / v_den


class _Q3:
    """Exact element a + b*sqrt(3) in Q(sqrt(3)) backed by Python Fractions."""

    __slots__ = ("a", "b")

    def __init__(self, a: int | Fraction = 0, b: int | Fraction = 0) -> None:
        self.a = a if isinstance(a, Fraction) else Fraction(a)
        self.b = b if isinstance(b, Fraction) else Fraction(b)

    def __add__(self, o: "_Q3") -> "_Q3":
        return _Q3(self.a + o.a, self.b + o.b)

    def __sub__(self, o: "_Q3") -> "_Q3":
        return _Q3(self.a - o.a, self.b - o.b)

    def __neg__(self) -> "_Q3":
        return _Q3(-self.a, -self.b)

    def __mul__(self, o: "_Q3 | Fraction | int") -> "_Q3":
        if isinstance(o, (int, Fraction)):
            return _Q3(self.a * o, self.b * o)
        return _Q3(self.a * o.a + 3 * self.b * o.b, self.a * o.b + self.b * o.a)

    def inv(self) -> "_Q3":
        d = self.a * self.a - 3 * self.b * self.b
        return _Q3(self.a / d, -self.b / d)

    def __truediv__(self, o: "_Q3 | Fraction | int") -> "_Q3":
        if isinstance(o, (int, Fraction)):
            return _Q3(self.a / o, self.b / o)
        return self * o.inv()

    def to_sympy(self):
        ra = sp.Rational(self.a.numerator, self.a.denominator)
        rb = sp.Rational(self.b.numerator, self.b.denominator)
        return ra + rb * sp.sqrt(3)


def ladder_cks(dnet, kc=KC, ns=NS, label=""):
    """Exact algebraic jet solve in Q(sqrt(3))[s]/(s^{ns+1}) (zero sp.series truncation)."""
    t1 = time.monotonic()
    sgn = int(mp.sign(_eval_rat_in_q_at_mpf(dnet, Q0_MP)))

    def _s_mul(a: list[_Q3], b: list[_Q3]) -> list[_Q3]:
        out = [_Q3() for _ in range(ns + 1)]
        for i in range(ns + 1):
            if a[i].a == 0 and a[i].b == 0:
                continue
            for j in range(ns + 1 - i):
                out[i + j] = out[i + j] + a[i] * b[j]
        return out

    def _s_inv(b: list[_Q3]) -> list[_Q3]:
        inv0 = b[0].inv()
        out = [_Q3() for _ in range(ns + 1)]
        out[0] = inv0
        for k_i in range(1, ns + 1):
            acc = _Q3()
            for j in range(1, k_i + 1):
                acc = acc + b[j] * out[k_i - j]
            out[k_i] = (-acc) * inv0
        return out

    def _s_from_rat_q(expr) -> list[_Q3]:
        num, den = sp.fraction(sp.together(expr))
        num_p = sp.Poly(sp.expand(num.subs(q, 1 + s)), s, domain="QQ")
        den_p = sp.Poly(sp.expand(den.subs(q, 1 + s)), s, domain="QQ")
        a_c = [_Q3(Fraction(int(c.p), int(c.q))) for c in (num_p.nth(i) for i in range(ns + 1))]
        b_c = [_Q3(Fraction(int(c.p), int(c.q))) for c in (den_p.nth(i) for i in range(ns + 1))]
        return _s_mul(a_c, _s_inv(b_c))

    def _s_sqrt_1plus(f: list[_Q3]) -> list[_Q3]:
        x = [_Q3()] + f[1:]
        out = [_Q3(1)] + [_Q3() for _ in range(ns)]
        cur = [_Q3(1)] + [_Q3() for _ in range(ns)]
        binom = Fraction(1)
        for k_i in range(1, ns + 1):
            cur = _s_mul(cur, x)
            binom = binom * (Fraction(1, 2) - (k_i - 1)) / k_i
            for i in range(ns + 1):
                out[i] = out[i] + cur[i] * binom
        return out

    def _s_cos(x: list[_Q3]) -> list[_Q3]:
        out = [_Q3(1)] + [_Q3() for _ in range(ns)]
        x2 = _s_mul(x, x)
        cur = [_Q3(1)] + [_Q3() for _ in range(ns)]
        fact = 1
        for m in range(1, ns // 2 + 1):
            cur = _s_mul(cur, x2)
            fact *= (2 * m - 1) * (2 * m)
            c_m = Fraction(-1 if m % 2 else 1, fact)
            for i in range(ns + 1):
                out[i] = out[i] + cur[i] * c_m
        return out

    def _s_log_1plus(f: list[_Q3]) -> list[_Q3]:
        x = [_Q3()] + f[1:]
        out = [_Q3() for _ in range(ns + 1)]
        cur = [_Q3(1)] + [_Q3() for _ in range(ns)]
        for k_i in range(1, ns + 1):
            cur = _s_mul(cur, x)
            c_k = Fraction(1 if k_i % 2 else -1, k_i)
            for i in range(ns + 1):
                out[i] = out[i] + cur[i] * c_k
        return out

    # Divide (q - 1) = s out of dnet algebraically on the polynomial ring
    num_d, den_d = sp.fraction(sp.together(dnet))
    num_ds = sp.Poly(sp.expand(num_d.subs(q, 1 + s)), s, domain="QQ")
    den_ds = sp.Poly(sp.expand(den_d.subs(q, 1 + s)), s, domain="QQ")
    assert num_ds.nth(0) == 0, "Delta(net) must vanish at q = 1"
    a_dreg = [_Q3(Fraction(int(c.p), int(c.q))) for c in (num_ds.nth(i + 1) for i in range(ns + 1))]
    b_dreg = [_Q3(Fraction(int(c.p), int(c.q))) for c in (den_ds.nth(i) for i in range(ns + 1))]
    dnet_reg_ser = _s_mul(a_dreg, _s_inv(b_dreg))

    u_c_q3 = _s_mul(
        [_Q3(0, 1)] + [_Q3() for _ in range(ns)],
        _s_mul(
            _s_sqrt_1plus(_s_from_rat_q((q**4 + q**2 + 1) / 3)),
            _s_from_rat_q(((q - 1) / q) ** 2 / (q**2 + 1)),
        ),
    )
    zh_half = _s_from_rat_q((q**3 / (q**2 + 1) - 1) * (q - 1 / q) / 2)
    alpha_ser = [zh_half[i] - (u_c_q3[i] / 2) for i in range(ns + 1)]
    cos_ser = _s_cos(alpha_ser)

    qa_inv_q = _s_from_rat_q(sp.Integer(sgn) / (q * ((2 * q + 1 - q**2) * (q + 1) / (2 * q**3))))
    rq_ser = _s_mul(_s_mul(dnet_reg_ser, qa_inv_q), _s_inv(cos_ser))
    R1 = rq_ser[0].to_sympy()
    rq_norm = _s_mul(rq_ser, [rq_ser[0].inv()] + [_Q3() for _ in range(ns)])
    logR_q3 = _s_log_1plus(rq_norm)

    upow = {1: u_c_q3}
    for k_i in range(2, kc + 1):
        upow[k_i] = _s_mul(upow[k_i - 1], u_c_q3)
    c_q3, model_q3 = {}, [_Q3() for _ in range(ns + 1)]
    for k_i in range(2, kc + 1):
        order = 2 * k_i
        resid = logR_q3[order] - model_q3[order]
        ck_val = resid / upow[k_i][order]
        c_q3[k_i] = ck_val
        cku = [ck_val * t for t in upow[k_i]]
        cur = [_Q3(1)] + [_Q3() for _ in range(ns)]
        n_idx = 1
        while n_idx * order <= ns:
            cur = _s_mul(cur, cku)
            sgn_n = Fraction((-1) ** (n_idx + 1), n_idx)
            for i in range(ns + 1):
                model_q3[i] = model_q3[i] + cur[i] * sgn_n
            n_idx += 1

    c = {k_i: sp.simplify(v.to_sympy()) for k_i, v in c_q3.items()}
    print(f"    [{label}] jet in Q(sqrt(3))[s]/(s^{ns+1}) solved in {time.monotonic()-t1:.3f}s; R(1)={R1}")
    return c, R1


def main() -> int:
    t0 = time.monotonic()
    set_compute_dps(85)
    print("=" * 78)
    print(" 8we6 Route A: three 4th-strand framings, decoupling-gated (owner-authorized)")
    print("=" * 78)

    # ── H3 baseline, validated against the committed witness ──
    sig1_inv = {(1,): sp.Integer(1), (): -HA}
    unit = reduce_quiet(mul_terms({(0,): sp.Integer(1)}, sig1_inv))
    b3 = reduce_quiet(mul_terms(reduce_quiet(mul_terms(unit, unit)), unit))
    elem_n3 = baryon(b3, ["u", "d", "d"])
    elem_p3 = baryon(b3, ["u", "u", "d"])
    dnet3 = sp.simplify(net(elem_n3) - net(elem_p3))

    d_wit = json.loads((ROOT / "free-neutron-decay.witness.json").read_text())
    q0 = Q0_MP
    dn_wit = mp.mpf(str(d_wit["transition"]["delta_net"]))
    dn_mine = _eval_rat_in_q_at_mpf(dnet3, q0)
    ok_wit = abs(dn_mine - dn_wit) < mp.mpf("1e-6")
    print(f"\n[0] H3 Delta(net) reproduction vs witness: {ok_wit}  ({mp.nstr(dn_mine,10)} vs {mp.nstr(dn_wit,10)})")

    print("\n[1] H3 baseline ladder (in-run, same conventions):")
    c3base, _ = ladder_cks(dnet3, label="H3")
    c2b = mp.mpf(str(sp.N(c3base[2], 85)))
    c3b = mp.mpf(str(sp.N(c3base[3], 85)))
    gate_repro = (abs(c2b - mp.mpf(C2_GATE)) < mp.mpf("1e-9")) and (abs(c3b - mp.mpf(C3_GATE)) < mp.mpf("1e-9"))
    print(f"    c2^even={mp.nstr(c2b,14)} c3^even={mp.nstr(c3b,14)}  (trusted-rung repro: {gate_repro})")
    print(f"    H3 c4-order coefficient (baseline, s^8): {mp.nstr(mp.mpf(str(sp.N(c3base[4], 85))), 10)}")

    # ── the three framings ──
    framings = {}

    # A1: brane/Hopf 4th strand — pairwise loop extended to A=4, else-branch pairs
    framings["A1_brane_hopf_strand"] = (
        baryon(b3, ["u", "d", "d", "b"]),
        baryon(b3, ["u", "u", "d", "b"]),
        "pairwise loop extended to A=4; (i,3) pairs take the bare sigma_gen else-branch",
    )

    # A2: lepton strand — multiply by the shifted electron word s1 s2 s1
    e_word = {(1, 2, 1): sp.Integer(1)}
    framings["A2_lepton_strand"] = (
        reduce_quiet(mul_terms(elem_n3, e_word)),
        reduce_quiet(mul_terms(elem_p3, e_word)),
        "emitted-lepton word e- = s0s1s0 shifted to upper strands (s1s2s1), appended",
    )

    # A3: 4-Brunnian core — B4 = (s0 s1^-1 s2 s1^-1)^3, same quark crossings
    sig2 = {(2,): sp.Integer(1)}
    unit4 = reduce_quiet(mul_terms(mul_terms(unit, sig2), sig1_inv))
    b4 = reduce_quiet(mul_terms(reduce_quiet(mul_terms(unit4, unit4)), unit4))
    framings["A3_brunnian4_core"] = (
        baryon(b4, ["u", "d", "d"]),
        baryon(b4, ["u", "u", "d"]),
        "core replaced by candidate B4 = (s0 s1^-1 s2 s1^-1)^3 (Brunnian property unverified)",
    )

    results = {}
    for name, (en, ep, desc) in framings.items():
        print(f"\n[2] framing {name}: {desc}")
        dnet4 = sp.simplify(net(en) - net(ep))
        at1 = sp.simplify(dnet4.subs(q, 1))
        regularizable = (at1 == 0)
        print(f"    Delta(net)_4(q=1) = {at1}  (regularizable: {regularizable})")
        entry = {"description": desc, "delta_net4": str(dnet4), "regularizable": bool(regularizable)}
        if not regularizable:
            entry["gate"] = "FAIL (structural: (q-1) does not divide Delta(net)_4)"
            print("    GATE: FAIL structurally — no (q-1) zero, the ladder is not defined.")
            results[name] = entry
            continue
        if sp.simplify(dnet4 - dnet3) == 0:
            entry["gate"] = "TRIVIAL (Delta(net)_4 == Delta(net)_3 identically; no new rung)"
            print("    GATE: TRIVIAL — identical to H3; the framing adds no sigma_2 content to net().")
            results[name] = entry
            continue
        cks, _ = ladder_cks(dnet4, label=name)
        c2n = mp.mpf(str(sp.N(cks[2], 85)))
        c3n = mp.mpf(str(sp.N(cks[3], 85)))
        d2 = sp.simplify(cks[2] - c3base[2])
        d3 = sp.simplify(cks[3] - c3base[3])
        gate_pass = (d2 == 0) and (d3 == 0)
        if not gate_pass:
            gate_pass = (abs(c2n - c2b) < mp.mpf("1e-30")) and (abs(c3n - c3b) < mp.mpf("1e-30"))
        entry.update({"c2_even": fmt(c2n), "c3_even": fmt(c3n),
                      "c2_shift": fmt(c2n - c2b), "c3_shift": fmt(c3n - c3b),
                      "gate": "PASS" if gate_pass else "FAIL (lower rungs moved)"})
        print(f"    c2^even={mp.nstr(c2n,14)} (shift {mp.nstr(c2n-c2b,6)})  c3^even={mp.nstr(c3n,14)} (shift {mp.nstr(c3n-c3b,6)})")
        print(f"    GATE: {entry['gate']}")
        if gate_pass:
            c4n = mp.mpf(str(sp.N(cks[4], 85)))
            entry["c4_even_exact"] = str(cks[4])
            entry["c4_even"] = fmt(c4n)
            W3 = c3n * mp.mpf("-0.97157") - c4n * mp.mpf("-2")
            entry["W3_conditional"] = fmt(W3)
            print(f"    c4^even = {mp.nstr(c4n,14)}   W3(cond, CAL-anchored c4^odd) = {mp.nstr(W3,10)}")
        results[name] = entry

    # ── witness ──
    witness = {
        "computation": "qbeta-h4-route-a-gate",
        "description": (
            "Bean 8we6 Route A: the three owner-authorized 4th-strand framings "
            "(brane/Hopf pairwise extension, lepton strand s1s2s1, 4-Brunnian core "
            "candidate) built in H4 with the n-agnostic GB reducer and gate-tested: "
            "the ladder must reproduce the trusted H3 rungs c2^even/c3^even exactly "
            "(decoupling gate, 2026-07-03 audit); c4^even extracted only for "
            "gate-passers; W3 Casoratian reported conditionally on the CAL-anchored "
            "c4^odd tier. auditOnly; no production wiring; no fit."
        ),
        "audit_only": True,
        "parameters": {"q0": fmt(q0), "series_order": NS, "KC": KC,
                       "gate_values": {"c2_even": C2_GATE, "c3_even": C3_GATE}},
        "h3_baseline": {"delta_net": str(dnet3),
                        "c2_even": fmt(c2b), "c3_even": fmt(c3b),
                        "c4_order_coeff_baseline": fmt(mp.mpf(str(sp.N(c3base[4], 85))))},
        "framings": results,
        "assertions": [
            {"label": "H3 Delta(net) matches committed witness at q0 (<1e-6)", "passed": bool(ok_wit)},
            {"label": "in-run H3 ladder reproduces trusted rungs c2/c3 (<1e-9)", "passed": bool(gate_repro)},
        ],
    }
    witness["allPassed"] = all(a["passed"] for a in witness["assertions"])
    WitnessBuilder.stamp_staleness_metadata(
        witness,
        script_path=__file__,
        engine="sympy",
        q0_anchor="proton",
        q0_value=fmt(q0),
    )
    witness["scriptFile"] = Path(__file__).name
    witness["durationMs"] = int((time.monotonic() - t0) * 1000)
    out = HERE / "qbeta-h4-route-a-gate.witness.json"
    atomic_write_json(out, witness, ensure_ascii=False)
    print(f"\n  Witness: {out.name}   ({time.monotonic() - t0:.1f}s wall)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
