"""C9-H zero-quantum-pressure probe (bean qou-84z7, issue #10905).

Question. C9-H (`NineStrandHopfQuantum`) holds, given the balance class, exactly
when the pre-split gamma-gamma sector carries zero energy, E_Omega = 0
(`hopf_iff_omega_massless`). Can a zero-quantum-pressure principle supply that,
using the volume-free pressure of `prop:discrete-quantum-pressure`?

Preregistered expectation (written before running): NO. The weighted pressure
sum_A a_A^2 Q_A is a Dirichlet energy, so it vanishes only for an amplitude that is
constant on each component. On the U_q(sl2) fusion graph the canonical amplitude
(quantum dimensions) has bulk pressure 2 - [2]_q, zero only at q = 1. So the
principle either fails at q0 or reduces to choosing a constant amplitude, which is
the identity-braid choice #10880 already made.

Exact arithmetic: sympy for the q-identities, mpmath (no float64) for values at q0.
Writes no witness. Mathematics only; q0 is the experimental (proton) pin.
"""
import sys
from pathlib import Path

import mpmath as mp
import sympy as sp

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "tools/qou-substrate/python"))
from qou_substrate.constants import Q_MP  # proton pin (package default)

with mp.workdps(max(80, mp.mp.dps)):
    checks = []


    def check(name, ok, detail=""):
        checks.append(ok)
        print(f"[{'PASS' if ok else 'FAIL'}] {name}" + (f": {detail}" if detail else ""))


    q, s = sp.symbols("q s", positive=True)
    two_q = q + 1 / q

    # 1. Bulk and boundary pressure of the U_q(sl2) fusion graph (amplitude d_n = [n+1]_q).
    qint = lambda n: sum(q ** (n - 1 - 2 * k) for k in range(n))
    bulk = sp.simplify(-((qint(1) - qint(2)) + (qint(3) - qint(2))) / qint(2))  # vertex V_1
    check("bulk Q = 2 - [2]_q", sp.simplify(bulk - (2 - two_q)) == 0, str(sp.factor(bulk)))
    boundary = sp.simplify(-(qint(2) - qint(1)) / qint(1))
    check("boundary Q_0 = 1 - [2]_q", sp.simplify(boundary - (1 - two_q)) == 0)
    zeros = sp.solve(sp.Eq(2 - two_q, 0), q)
    check("bulk Q = 0 only at q = 1", zeros == [1], f"roots {zeros}")

    # 2. Values at q0.
    q0 = Q_MP
    Qb = 2 - (q0 + 1 / q0)
    check("bulk Q(q0) < 0", Qb < 0, mp.nstr(Qb, 20))
    check("equals -(q0^1/2 - q0^-1/2)^2",
          mp.almosteq(Qb, -(mp.sqrt(q0) - 1 / mp.sqrt(q0)) ** 2, mp.mpf(10) ** -55))

    # 3. Dirichlet energy on a finite truncation 0..N (the Fisher identity needs a finite graph).
    for N in (3, 6, 9):
        d = [sum(q0 ** (n - 2 * k) for k in range(n + 1)) for n in range(N + 1)]
        E = sum((d[n + 1] - d[n]) ** 2 for n in range(N))  # each edge counted once
        check(f"Dirichlet energy > 0 on chain 0..{N}", E > 0, mp.nstr(E, 15))

    print()
    print("Verdict: zero quantum pressure does not give E_Omega = 0 for any non-constant")
    print("amplitude; for a constant amplitude it restates the identity-braid choice.")
    print("C9-H is not discharged by this route (scope (a): this construction alone).")
    print(f"{sum(checks)}/{len(checks)} checks pass")
    sys.exit(0 if all(checks) else 1)
