"""Class-wise sign of theta_k(mu) = sum_{lambda |- k} (f^lambda)^2 chi^lambda(mu).

Bean qou-r91v (covariance-kernel epic qou-x631). Preregistered in PREREGISTRATION.md
(commit fdecb27f6a). Pure S_k combinatorics, exact Python integers throughout; no
measured value, no q0, nothing wired.

The covariance kernel is cov(k) = (k(k-1)(k-2)/3) * theta_k(3-cycle) <= 0. This probe
asks whether that sign is an instance of a class-uniform statement theta_k(mu) <= 0
for every even non-identity class mu.
"""
import json
import pathlib
import sys
from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB  # q0Anchor stamp (qou-3f7a)
from functools import lru_cache
def factorial(n: int) -> int:
    r = 1
    for _i in range(2, n + 1):
        r *= _i
    return r

KMAX = 16
# Lean-checked kernelValue (YoungDiagramKernel.lean, kernelValue_base_values*), k = 3..14.
LEAN_KERNEL = {3: -4, 4: -16, 5: -320, 6: -10400, 7: -163520, 8: -3224704,
               9: -106339296, 10: -4722309120, 11: -176931720240,
               12: -6632383721920, 13: -289895599309888, 14: -16141386718690688}


def partitions(n, m=None):
    if m is None:
        m = n
    if n == 0:
        yield ()
        return
    for i in range(min(n, m), 0, -1):
        for r in partitions(n - i, i):
            yield (i,) + r


@lru_cache(maxsize=None)
def chi(lam, mu):
    """Murnaghan-Nakayama on beta-sets; mu is consumed from its largest part."""
    if not mu:
        return 1
    r, rest = mu[0], mu[1:]
    n = len(lam)
    beta = [lam[i] + n - 1 - i for i in range(n)]
    s = set(beta)
    total = 0
    for b in beta:
        if b - r >= 0 and (b - r) not in s:
            sign = -1 if sum(1 for c in beta if b - r < c < b) % 2 else 1
            nb = sorted([c for c in beta if c != b] + [b - r], reverse=True)
            m = len(nb)
            new = tuple(x for x in (nb[i] - (m - 1 - i) for i in range(m)) if x > 0)
            total += sign * chi(new, rest)
    return total


def hook_dim(lam):
    conj = [sum(1 for x in lam if x > j) for j in range(lam[0])] if lam else []
    prod = 1
    for i, li in enumerate(lam):
        for j in range(li):
            prod *= li - j + conj[j] - i - 1
    return factorial(sum(lam)) // prod


def is_even(mu):
    return sum(p - 1 for p in mu) % 2 == 0


def main():
    checks = {}
    table = {}       # reduced class -> {k: theta}
    c1_counterexamples = []
    c2_ok, c3_ok, c4_ok = True, True, True
    for k in range(3, KMAX + 1):
        lams = list(partitions(k))
        dims = {l: chi(l, (1,) * k) for l in lams}
        for l in lams:
            if dims[l] != hook_dim(l):
                c4_ok = False
        assert sum(d * d for d in dims.values()) == factorial(k)
        for mu in partitions(k):
            if mu == (1,) * k:
                continue
            th = sum(dims[l] ** 2 * chi(l, mu) for l in lams)
            red = tuple(p for p in mu if p > 1)
            if sum(red) <= 8:
                table.setdefault(red, {})[k] = th
            if not is_even(mu):
                if th != 0:
                    c3_ok = False
            elif th > 0:
                c1_counterexamples.append({"k": k, "mu": list(mu), "theta": str(th)})
        three = (3,) + (1,) * (k - 3)
        t3 = sum(dims[l] ** 2 * chi(l, three) for l in lams)
        if k in LEAN_KERNEL and k * (k - 1) * (k - 2) // 3 * t3 != LEAN_KERNEL[k]:
            c2_ok = False
        print(f"k={k:2d}  T_3={t3}  positive even classes so far={len(c1_counterexamples)}", flush=True)
        chi.cache_clear()

    pattern = {}
    for red in sorted(table, key=lambda r: (sum(r), r)):
        row = table[red]
        pattern[",".join(map(str, red))] = "".join(
            "+" if row[k] > 0 else "-" if row[k] < 0 else "0" for k in sorted(row))
        print(f"{str(red):14s} k={min(row)}..{max(row)}  {pattern[','.join(map(str, red))]}")

    first = min(c1_counterexamples, key=lambda c: (c["k"], c["mu"]), default=None)
    checks["C1_class_uniform_sign_fails"] = len(c1_counterexamples) > 0
    checks["C2_reproduces_lean_kernelValue_k3_to_14"] = c2_ok
    checks["C3_odd_classes_vanish"] = c3_ok
    checks["C4_mn_dims_equal_hook_dims"] = c4_ok
    witness = {
        "probe": "theta_classwise_sign_probe",
        "bean": "qou-r91v",
        "epic": "qou-x631",
        "preregistration_commit": "fdecb27f6a",
        "arithmetic": "exact Python integers",
        "k_range": [3, KMAX],
        "definition": "theta_k(mu) = sum_{lambda |- k} (f^lambda)^2 chi^lambda(mu); cov(k) = k(k-1)(k-2)/3 * theta_k(3-cycle)",
        "outcome": "(a) class-uniform route eliminated" if c1_counterexamples else "(b) no counterexample in range",
        "first_counterexample": first,
        "n_positive_even_classes": len(c1_counterexamples),
        "sign_pattern_by_reduced_class": pattern,
        "checks": checks,
    }
    out = pathlib.Path(__file__).with_name("theta-classwise-sign.witness.json")
    out.write_text(json.dumps(_WB.stamp_staleness_metadata(q0_stamped(witness, "independent",
        reason="reads no value of q0: pure combinatorial symmetric-group classwise sign checks"), script_path=__file__, engine=None, q0_anchor=False), indent=2) + "\n")
    ok = all(checks.values())
    print(json.dumps(checks, indent=2))
    print(f"witness -> {out}")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
