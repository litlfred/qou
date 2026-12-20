"""Arm E2 (preregistered readings only, no tuning), exact rewrite.

Scope (a). Reference wavelengths are the UNVERIFIED typed values of the
preregistration; they enter only the error column, never the model.

Exact arithmetic throughout (owner card 2026-12-20, "Rewrite them exact"):
  * q is the witness's own q0 pin (`q0Value`, proton anchor), read as an exact
    rational from its decimal string; t1 is the witness's `gap_kJmol` / 2, also
    read exactly.
  * h c N_A is built from the exact SI constants (h, c, N_A are defined values).
  * The Hueckel-Peierls matrix M has exact rational entries. Its eigenvalues
    are not computed by a floating-point eigensolver: arb's certified
    eigenvalue routine (acb_mat.eig) returns a ball proved to contain each
    one, the balls pairwise disjoint, so the frontier gap e_N - e_{N-1} is
    enclosed with a proof (a closed-form cut, not an iterative root find).
The printed wavelengths are rounded from the centre of the enclosure of
hc N_A / (e_N - e_{N-1}); each ball's radius is below 1e-30 of its value.
"""
import json
from fractions import Fraction as F
from pathlib import Path

from flint import acb_mat, arb, ctx, fmpq

ROOT = Path(__file__).resolve().parents[3]
W = json.loads((ROOT / "computations/chemistry/organic-toolbox-95dps.witness.json").read_text())
q = F(W["q0Value"])
h = q - 1 / q
g = W["data"]["b5_conjugation_and_huckel_aromaticity"]["linear_polyenes_N1_to_N11"]
t1 = F(g[0]["gap_kJmol"]) / 2
t2 = t1 * (1 - h)

# h c N_A in kJ mol^-1 nm, from the exact SI defining constants.
H_PLANCK = F("6.62607015e-34")
C_LIGHT = F(299792458)
N_A = F("6.02214076e23")
HC_KJMOL_NM = H_PLANCK * C_LIGHT * N_A * 10**9 / 1000

ref = {1: 165, 2: 217, 3: 268, 4: 304, 11: 455}
readings = {
    "nn_only": lambda d: F(0),
    "R1_overlap_q^-2(d-1)": lambda d: q ** (-2 * (d - 1)),
    "R2_h*q^-(d-1)": lambda d: h * q ** (-(d - 1)),
}
PREC = 256  # bits of ball precision; every result below is a certified enclosure


def matrix(N, f, sign):
    n = 2 * N
    M = [[F(0)] * n for _ in range(n)]
    for i in range(n - 1):
        M[i][i + 1] = M[i + 1][i] = -(t1 if i % 2 == 0 else t2)
    for i in range(n):
        for j in range(i + 2, n):
            M[i][j] = M[j][i] = -sign * t1 * f(j - i)
    return M


def ball(x):
    return arb(fmpq(x.numerator, x.denominator))


def lam(N, f, sign):
    """Ball enclosing hc N_A / (e_N - e_{N-1}) for the exact rational matrix.

    acb_mat.eig returns certified, pairwise-isolated enclosures of every
    eigenvalue (it raises if it cannot isolate them); M is real symmetric, so
    the real parts order them.
    """
    M = matrix(N, f, sign)
    with ctx.workprec(PREC):
        A = acb_mat([[ball(v) for v in row] for row in M])
        ev = A.eig()
        for e in ev:
            assert e.imag.contains(0)
        ev = sorted((e.real for e in ev), key=lambda r: r.mid())
        for a, b in zip(ev, ev[1:]):
            assert a < b, "eigenvalue enclosures overlap"
        gap = ev[N] - ev[N - 1]
        assert gap > 0
        lam_ball = ball(HC_KJMOL_NM) / gap
        assert lam_ball.rad() < lam_ball.mid().abs_lower() * arb("1e-30")
        m = lam_ball.mid()
        return F(int(m.man_exp()[0])) * F(2) ** int(m.man_exp()[1])


def r1(x):
    return round(float(x), 1)  # display only


def run(sign):
    for k, f in readings.items():
        row = {N: lam(N, f, sign) for N in ref}
        print(k, {N: r1(row[N]) for N in ref}, "err%", {N: r1(100 * (row[N] / ref[N] - 1)) for N in ref})


run(1)
print("--- opposite-sign long hops (sign chosen AFTER seeing same-sign fail: diagnostic, counts as a fit if used)")
run(-1)
