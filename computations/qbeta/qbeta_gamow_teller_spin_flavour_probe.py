#!/usr/bin/env python3
"""Gamow-Teller side of the weak vertex: spin-flavour on the strands (issue #10943).

PRE-REGISTERED 2026-12-03 13:36Z, before any number was computed
-----------------------------------------------------------------
G1  Multiplicity. Define the GT multiplicity as
        R = sum_{mu, m'} |<1/2 m'| T_mu |1/2 m>|^2 / |<1/2 1/2| T_0 |1/2 1/2>|^2
    for a rank-1 tensor operator T on a spin-1/2 doublet (Wigner-Eckart:
    matrix elements are proportional to Clebsch-Gordan coefficients).
    Expectation: classical R = 3. For U_q(su2) q-Clebsch-Gordan coefficients
    (unitary convention, real q) expectation: R_q = [3]_q, possibly times a
    q-power. We compute it exactly and report whatever it is.
G2  Classical spin-flavour check. With three strands each carrying spin (x)
    flavour, the colour-antisymmetric nucleon is the S3-symmetric spin-1/2,
    isospin-1/2 state (SU(6) 56). The coherent one-body vertex
    sum_i sigma_z(i) tau_+(i) gives <p up| . |n up> = 5/3 = g_A(SU6), and the
    Fermi one-body vertex gives 1. Expectation: exactly 5/3 and 1.
G3  q-symmetrisation. Deform with U_q(sl2)_spin x U_q(sl2)_flavour and the braid
    generator R_check = R_spin (x) R_flav on each adjacent pair. Expectation:
    the classical symmetric combination (sym (x) sym) + (antisym (x) antisym)
    is NOT a single eigenspace at q != 1 (eigenvalues q^2 vs q^-2), so a
    q-deformed nucleon is not fixed by U_q(sl2) x U_q(sl2) alone and the GT
    matrix element needs a further rule (e.g. U_q(sl4)). If confirmed this is a
    scope-(a) obstruction to deriving [3]_q from the strands with these data.
"""
from __future__ import annotations
import sys as _sys; from pathlib import Path as _Path
for _p in _Path(__file__).resolve().parents:
    if (_p / 'tools' / 'qou-substrate' / 'python').is_dir():
        if str(_p / 'tools' / 'qou-substrate' / 'python') not in _sys.path:
            _sys.path.insert(0, str(_p / 'tools' / 'qou-substrate' / 'python'))
        break
from qou_substrate.witness import WitnessBuilder as _WB  # noqa: E402

import json
from pathlib import Path

import mpmath as mp
import sympy as sp

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent.parent
WITNESS = HERE / "qbeta-gamow-teller-spin-flavour.witness.json"
q = sp.symbols("q", positive=True)


def qn(n):
    return (q**n - q**-n) / (q - 1 / q)


def irrep(j2):
    """Spin j = j2/2 irrep, basis m = j..-j, unitary U_q(su2) with K^(1/2) = q^m."""
    ms = [sp.Rational(j2, 2) - k for k in range(j2 + 1)]
    d = len(ms)
    j = sp.Rational(j2, 2)
    E = sp.zeros(d, d); F = sp.zeros(d, d)
    for c, m in enumerate(ms):
        if c > 0:
            E[c - 1, c] = sp.sqrt(qn(j - m) * qn(j + m + 1))
        if c < d - 1:
            F[c + 1, c] = sp.sqrt(qn(j + m) * qn(j - m + 1))
    Kh = sp.diag(*[q**m for m in ms])
    return ms, E, F, Kh


def g1_ratio():
    """q-CG of 1/2 (x) 1 -> 1/2, coproduct Delta(E) = E (x) K^(1/2) + K^(-1/2) (x) E."""
    ms_a, Ea, Fa, Ka = irrep(1)
    ms_b, Eb, Fb, Kb = irrep(2)
    E = sp.kronecker_product(Ea, Kb) + sp.kronecker_product(Ka.inv(), Eb)
    pairs = [(m1, m2) for m1 in ms_a for m2 in ms_b]
    # highest weight of J=1/2: M = 1/2 and E v = 0
    idx = [i for i, (m1, m2) in enumerate(pairs) if m1 + m2 == sp.Rational(1, 2)]
    sub = sp.Matrix([[E[r, c] for c in idx] for r in range(len(pairs))])
    ns = sub.nullspace()
    assert len(ns) == 1
    v = sp.zeros(len(pairs), 1)
    for k, i in enumerate(idx):
        v[i] = ns[0][k]
    v = v / sp.sqrt(sp.simplify(sum(x**2 for x in v)))
    F = sp.kronecker_product(Fa, Kb) + sp.kronecker_product(Ka.inv(), Fb)
    w = sp.simplify(F * v)
    w = w / sp.sqrt(sp.simplify(sum(x**2 for x in w)))
    # CG <1/2 m1; 1 mu | 1/2 M>
    cg = {}
    for M, vec in ((sp.Rational(1, 2), v), (-sp.Rational(1, 2), w)):
        for i, (m1, m2) in enumerate(pairs):
            if vec[i] != 0:
                cg[(m1, m2, M)] = sp.simplify(vec[i])
    # Wigner-Eckart: <1/2 M'| T_mu |1/2 m> proportional to CG(1/2 m; 1 mu | 1/2 M')
    m = sp.Rational(1, 2)
    tot = sum(sp.simplify(cg.get((m, mu, Mp), 0) ** 2) for mu in ms_b for Mp in (m, -m))
    ref = cg[(m, 0, m)] ** 2
    totm = sum(sp.simplify(cg.get((-m, mu, Mp), 0) ** 2) for mu in ms_b for Mp in (m, -m))
    refm = cg[(-m, 0, -m)] ** 2
    extra = {"R_plus": tot / ref, "R_minus": totm / refm,
             "R_spin_averaged": (tot + totm) / (ref + refm),
             "sum_over_initial_spins_of_rate": tot + totm}
    return sp.simplify(tot / ref), {str(k): str(v) for k, v in cg.items()}, extra


def g2_su6():
    """Classical SU(6) nucleon: symmetric spin-flavour, one-body vertices."""
    up, dn = sp.Matrix([1, 0]), sp.Matrix([0, 1])
    def k3(a, b, c):
        return sp.kronecker_product(sp.kronecker_product(a, b), c)
    # spin-1/2 mixed-symmetric (pair 12 singlet) and isospin analogues
    def chi_rho(s_up, s_dn, third):
        return (k3(s_up, s_dn, third) - k3(s_dn, s_up, third)) / sp.sqrt(2)
    def chi_lam(s_up, s_dn, third):
        return (k3(s_up, s_dn, third) + k3(s_dn, s_up, third) - 2 * k3(s_up, s_up, s_dn) * 0 - 0) / sp.sqrt(6)
    # build explicit Young-basis states with projectors instead (robust)
    import itertools
    def perm_op(p):
        P = sp.zeros(8, 8)
        for idx in itertools.product(range(2), repeat=3):
            src = idx[0] * 4 + idx[1] * 2 + idx[2]
            new = tuple(idx[p.index(k)] for k in range(3))
            dst = new[0] * 4 + new[1] * 2 + new[2]
            P[dst, src] = 1
        return P
    perms = list(itertools.permutations(range(3)))
    def big_perm(p):
        return sp.kronecker_product(perm_op(p), perm_op(p))  # acts on spin(8) x flavour(8)
    Sym = sum((big_perm(p) for p in perms), sp.zeros(64, 64)) / 6
    # spin-up proton candidate: total Sz = +1/2, Iz = +1/2
    def sz_state(n_up):
        return [i for i in range(8) if bin(i).count("0") - 1 == 0]
    # Sz eigen via counting zeros (index bit 0 = up)
    def ups(i):
        return sum(1 for b in format(i, "03b") if b == "0")
    def seed(spin_ups, iso_ups):
        vecs = []
        for s in range(8):
            for f in range(8):
                if ups(s) == spin_ups and ups(f) == iso_ups:
                    e = sp.zeros(64, 1); e[s * 8 + f] = 1
                    vecs.append(Sym * e)
        return vecs
    # total spin 1/2 component: the symmetric space at (Sz=1/2,Iz=1/2) is 56-plet piece:
    # dim of symmetric span with spin_ups=2, iso_ups=2 contains S=3/2,I=3/2 and S=1/2,I=1/2
    def span(vecs):
        M = sp.Matrix.hstack(*vecs)
        return M.columnspace()
    sp_ = span(seed(2, 2))
    # S^2 operator on spin factor
    sx = sp.Matrix([[0, 1], [1, 0]]) / 2; sy = sp.Matrix([[0, -sp.I], [sp.I, 0]]) / 2; sz = sp.diag(1, -1) / 2
    I2 = sp.eye(2)
    def one_body(op):
        return k3(op, I2, I2) + k3(I2, op, I2) + k3(I2, I2, op)
    S2 = sum((one_body(s) ** 2 for s in (sx, sy, sz)), sp.zeros(8, 8))
    S2big = sp.kronecker_product(S2, sp.eye(8))
    B = sp.Matrix.hstack(*sp_)
    # restrict S2 to the span and take S=1/2 eigenvector (eigenvalue 3/4)
    coeffs = (B.T * B).inv() * B.T * S2big * B
    ev = (coeffs - sp.Rational(3, 4) * sp.eye(coeffs.shape[0])).nullspace()
    assert len(ev) == 1
    p_up = sp.simplify(B * ev[0]); p_up = p_up / sp.sqrt(sp.simplify((p_up.H * p_up)[0]))
    tau_minus = sp.Matrix([[0, 0], [1, 0]])  # u -> d on flavour
    tau_plus = tau_minus.T
    def one_body_sf(sop, fop):
        terms = sp.zeros(64, 64)
        ops_s = [k3(sop, I2, I2), k3(I2, sop, I2), k3(I2, I2, sop)]
        ops_f = [k3(fop, I2, I2), k3(I2, fop, I2), k3(I2, I2, fop)]
        for a, b in zip(ops_s, ops_f):
            terms += sp.kronecker_product(a, b)
        return terms
    n_up = one_body_sf(sp.eye(2), tau_minus) * p_up
    n_up = n_up / sp.sqrt(sp.simplify((n_up.H * n_up)[0]))
    fermi = sp.simplify((p_up.H * one_body_sf(sp.eye(2), tau_plus) * n_up)[0])
    gt = sp.simplify((p_up.H * one_body_sf(2 * sz, tau_plus) * n_up)[0])
    return fermi, gt


def g3_eigen():
    """Eigenvalues of R_check_spin (x) R_check_flav on the classical-symmetric combos."""
    # Hecke eigenvalues on V(x)V for U_q(sl2): q on Sym^2 (triplet), -q^-1 on Lambda^2 (singlet)
    return {"sym(x)sym": str(q * q), "antisym(x)antisym": str((-1 / q) * (-1 / q)),
            "sym(x)antisym": str(q * (-1 / q)), "antisym(x)sym": str((-1 / q) * q)}


def main() -> int:
    with mp.workdps(max(70, mp.mp.dps)):
        return _main()


def _main() -> int:
    import sys
    sys.path.insert(0, str(ROOT / "tools/qou-substrate/python"))
    from qou_substrate.constants import q_at
    q0 = q_at(mp.mp.dps)
    R, cg, extra = g1_ratio()
    q3 = q**2 + 1 + q**-2
    closed = {"R_plus": 2 + q**-2, "R_minus": 2 + q**2,
              "R_spin_averaged": 2 * q3 / (q3 - 1), "sum_over_initial_spins_of_rate": sp.Integer(2)}
    checks = {}
    for key, expr in extra.items():
        diffs = [abs(sp.N((expr - closed[key]).subs(q, t), 40)) for t in (sp.Rational(3, 2), 2, 3, sp.Rational(7, 5))]
        checks[key] = {"closed_form": str(closed[key]), "max_abs_diff_at_4_rational_q": str(max(diffs))}
    import mpmath as _m
    gA = _m.mpf(5) / 3 * (q0**2 + 1 + q0**-2) / (q0 + 1 / q0) ** 2
    Rbar = 2 * (q0**2 + 1 + q0**-2) / (q0**2 + q0**-2)
    w = json.loads((ROOT / "computations/probes/weak-kms-passivity-couplings-and-tau-n-probe.witness.json").read_text())["data"]
    tau_bare = _m.mpf(w["neutron_lifetime_and_electroweak_bridge"]["tau_n_bare_s"])
    tau_qWE = tau_bare * (1 + 3 * gA**2) / (1 + Rbar * gA**2)
    fermi, gt = g2_su6()
    eig = g3_eigen()
    ev = lambda e: mp.nstr(mp.mpf(sp.N(sp.sympify(e, locals={"q": q}).subs(q, sp.Float(mp.nstr(q0, 60), 60)), 50)), 20)
    out = {
        "schema": "witness/v1",
        "probe": "qbeta_gamow_teller_spin_flavour_probe",
        "issue": 10943,
        "q0Anchor": "proton",
        "q0Value": mp.nstr(q0, 40),
        "preregistered": "module docstring, written before running",
        "G1_multiplicity": {"R_q": str(sp.factor(R)), "R_q_minus_[3]_q": str(sp.simplify(R - qn(3))),
                            "R_q_at_q0": ev(R), "R_at_q1": str(sp.limit(R, q, 1)), "qCG": cg,
                             "closed_forms_checked": checks,
                             "R_spin_averaged_at_q0": mp.nstr(Rbar, 20),
                             "tau_bare_if_q_Wigner_Eckart_s": mp.nstr(tau_qWE, 15),
                             "tau_bare_classical_s": mp.nstr(tau_bare, 15)},
        "G2_classical_SU6": {"fermi": str(fermi), "g_A_SU6": str(gt)},
        "G3_braid_eigenvalues_on_spin_flavour_pairs": {k: {"expr": v, "at_q0": ev(v)} for k, v in eig.items()},
    }
    WITNESS.write_text(json.dumps(_WB.stamp_staleness_metadata(out, script_path=__file__, engine="mpmath", q0_anchor="proton"), indent=2, default=str) + "\n")
    print(json.dumps(out, indent=1, default=str))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
