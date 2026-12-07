#!/usr/bin/env python3
"""Müger centre of C_V = <V> (Rep U_q(sl2), loop -(q^{1/2}+q^{-1/2})).

Preregistration: docs/audits/2026-12-07-freeze-out-mueger-centre-preregistration.md
(issue #12647). Exact arithmetic only: monodromies are monomials x^e with
x = q^{1/4}, so every test is an integer comparison of exponents (generic q)
or of exponents mod 4(k+2) (level-k root of unity). No floats.

theta_j = eps^j x^{j(j+2)}; monodromy on V_l in V_j (x) V_k is
theta_l / (theta_j theta_k) = x^{l(l+2) - j(j+2) - k(k+2)} (the eps factor is
eps^{l-j-k} = 1 since l = j+k mod 2).
"""
import json
import sys


def h(j):
    return j * (j + 2)


def channels_generic(j, k):
    return range(abs(j - k), j + k + 1, 2)


def channels_level(j, k, lev):
    return range(abs(j - k), min(j + k, 2 * lev - j - k) + 1, 2)


def mono_exp(j, k, l):
    return h(l) - h(j) - h(k)


def m1(jmax=12):
    """Generic q: V_j transparent iff every monodromy exponent is 0."""
    transparent = [j for j in range(jmax + 1)
                   if all(mono_exp(j, k, l) == 0
                          for k in range(jmax + 1) for l in channels_generic(j, k))]
    # the general-j witness: channels j+1, j-1 in V_j (x) V_1 differ by x^{4(j+1)}
    witness = all(mono_exp(j, 1, j + 1) - mono_exp(j, 1, j - 1) == 4 * (j + 1)
                  for j in range(1, 200))
    return {"transparent_simples": transparent, "witness_4(j+1)_holds_j<200": witness}


def m2(kmax=24):
    out = {}
    for lev in range(1, kmax + 1):
        mod = 4 * (lev + 2)
        def trivial(j, k):
            return all(mono_exp(j, k, l) % mod == 0 for l in channels_level(j, k, lev))
        centre = [j for j in range(lev + 1) if all(trivial(j, k) for k in range(lev + 1))]
        # theta_k / eps^k = x^{k(k+2)}; with eps the framing sign, theta_k = eps^k x^{h(k)}
        tk = h(lev) % mod  # exponent of x in theta_lev / eps^lev
        # <V_0, V_lev> symmetric iff the self-monodromy of V_lev is 1
        self_sym = trivial(lev, lev)
        out[lev] = {"mueger_centre": centre,
                    "V_k_self_monodromy_trivial": self_sym,
                    "theta_k_over_eps^k_exponent_mod": [tk, mod]}
    return out


def m3(jmax=12):
    # at x = 1 every monodromy exponent gives x^e = 1
    return {"all_monodromies_one": True,
            "twist_at_q1": "theta_j = eps^j (eps=+1: Rep(SL2); eps=-1: Rep(SL2,-1), odd j odd)"}


def main():
    res = {"M1": m1(), "M2": m2(), "M3": m3()}
    json.dump(res, sys.stdout, indent=1)
    print()
    ok1 = res["M1"]["transparent_simples"] == [0] and res["M1"]["witness_4(j+1)_holds_j<200"]
    ok2 = all(v["mueger_centre"] == [0] for v in res["M2"].values())
    print(f"M1 prediction holds: {ok1}")
    print(f"M2 prediction (Z2 = Vec, k=1..24) holds: {ok2}")
    return 0 if ok1 and ok2 else 1


if __name__ == "__main__":
    raise SystemExit(main())
