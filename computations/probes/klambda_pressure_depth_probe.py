#!/usr/bin/env python3
"""Pressure-derived cut depth k* = q/(q-1) for the brane tower (bean qou-9f4h).

Preregistered in docs/audits/2026-12-07-klambda-pressure-depth-prereg.md before this ran.

tower(k) = sum_{lambda |- 3A} y_lambda(q) * sum_a Phi^{[<=k]}(mu_a^lambda), the May
operator-valued form (probe_phiq_operator_valued.py at 981b0218), on the current production
word atom_braid_word_3A (defaults) at the proton pin, convention D y_lambda.

Rules: P1 real depth k* via Phi(mu)/Phi(q^-k* mu) (TruncationRenewal.phiTrunc_eq_div);
P2 floor(k*); P3 ceil(k*). Reference rows k = 1 and k = infinity.

Arithmetic: matrices built in mpmath at the producer's compute precision, then carried into
python-flint ball arithmetic (acb) at PREC bits; eigenvalues are certified enclosures from
acb_mat.eig. No float64 anywhere. No AME value is read.

Run:  QOU_H3A_MPF=1 python3 computations/probes/klambda_pressure_depth_probe.py
"""
from __future__ import annotations

import json
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj, q0_stamped, WitnessBuilder as _WB  # noqa: E402,F401
import os
import sys
import time
from pathlib import Path

os.environ.setdefault("QOU_H3A_MPF", "1")
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))

import flint  # noqa: E402
from flint import acb, acb_mat, arb  # noqa: E402

import mass_at_3A_proper as M  # noqa: E402
from wedderburn_jones_markov import y_lambda_at  # noqa: E402

PREC = 256
flint.ctx.prec = PREC
ATOMS = {"deuteron": (1, 1), "tritium": (1, 2), "he3": (2, 1)}


def to_arb(x) -> arb:
    return arb(str(x)) if not isinstance(x, int) else arb(x)


def mat_from_obj(a) -> acb_mat:
    n = a.shape[0]
    return acb_mat([[acb(to_arb(a[i, j])) for j in range(n)] for i in range(n)])


def rho(sigmas, dim, word) -> acb_mat:
    eye = acb_mat([[acb(1 if i == j else 0) for j in range(dim)] for i in range(dim)])
    m = eye
    sig = [mat_from_obj(s) for s in sigmas]
    for (c, d, g) in word:
        m = m * (acb(to_arb(c)) * sig[g] + acb(to_arb(d)) * eye)
    return m


def phi_depth(mu: acb, qi: arb, k: int) -> acb:
    p = acb(1)
    t = acb(qi)
    for _ in range(k):
        p = p / (1 - t * mu)
        t = t * qi
    return p


def phi_inf(mu: acb, qi: arb, q: arb) -> acb:
    """Untruncated product as a certified ball. After the last factor j = J the remaining
    factors R = prod_{j>J} (1 - q^-j mu)^-1 satisfy |log R| <= b with
    b = s / (1 - |q^-J mu|), s = |q^-J mu| / (q - 1) (geometric tail, PressureDepth.tail_partial;
    -log(1 - t) <= t/(1 - t)). R is enclosed as 1 + ball of radius e^b - 1: a closed-form
    remainder, not a cut."""
    p = acb(1)
    t = acb(qi)
    eps = arb(2) ** (-(PREC + 20))
    while True:
        term = t * mu
        p = p / (1 - term)
        if abs(term) < eps:
            a = abs(term).upper()
            b = (a / (q - 1)) / (1 - a)
            rad = (b.exp() - 1).upper()
            return p * acb(arb(1, rad), arb(0, rad))
        t = t * qi


def main() -> int:
    q, _h = M._q_pair()
    qa = to_arb(q)
    qi = 1 / qa
    kstar = qa / (qa - 1)
    kfloor = int(kstar.floor().unique_fmpz())
    kceil = kfloor + 1
    print(f"q = {qa.str(30)}\nk* = q/(q-1) = {kstar.str(30)}  floor {kfloor}  ceil {kceil}")
    out = {"q": qa.str(60), "k_star": kstar.str(60), "k_floor": kfloor, "k_ceil": kceil,
           "atoms": {}}
    for name, (Z, N) in ATOMS.items():
        t0 = time.time()
        n = 3 * (Z + N)
        word = M.atom_braid_word_3A(Z, N, q=q)
        ys = y_lambda_at(n, q_val=q)
        tow = {"k=1": acb(0), f"P2 k={kfloor}": acb(0), f"P3 k={kceil}": acb(0),
               "P1 k*": acb(0), "k=inf": acb(0)}
        nblocks = 0
        for shape, y in ys.items():
            ya = acb(to_arb(y))
            if ya == 0:
                continue
            sigmas, dim, _ = M._cached_seminormal(tuple(shape), q)
            if dim == 0:
                continue
            nblocks += 1
            r = rho(sigmas, dim, word)
            evs = r.eig(multiple=True)
            for mu in evs:
                f_inf = phi_inf(mu, qi, qa)
                tow["k=1"] += ya * phi_depth(mu, qi, 1)
                tow[f"P2 k={kfloor}"] += ya * phi_depth(mu, qi, kfloor)
                tow[f"P3 k={kceil}"] += ya * phi_depth(mu, qi, kceil)
                shifted = mu * (qa ** (-kstar))
                tow["P1 k*"] += ya * (f_inf / phi_inf(shifted, qi, qa))
                tow["k=inf"] += ya * f_inf
        row = {k: {"re": v.real.str(20), "im": v.imag.str(20), "abs": abs(v).str(12)}
               for k, v in tow.items()}
        out["atoms"][name] = {"Z": Z, "N": N, "n": n, "nonzero_y_blocks": nblocks, "tower": row}
        print(f"\n{name} (n={n}, {nblocks} blocks with y != 0, {time.time()-t0:.0f}s)")
        for k, v in tow.items():
            print(f"  {k:>10}: {v.real.str(12):>40}  |.| = {abs(v).str(8)}")
    dst = HERE / "klambda-pressure-depth.witness.json"
    _awj(dst, _WB.stamp_staleness_metadata(q0_stamped(out, "proton"), script_path=__file__, engine="flint", q0_anchor="proton"), indent=1)
    print(f"\nwrote {dst}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
