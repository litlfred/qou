#!/usr/bin/env python3
"""Option 1 of the 2026-11-30 owner card (bean qou-2k68): braid-attached X already defined in the
corpus, horizontal part nabla = ad_X, under the REGULAR (Casimir) trace of End(H_n(q)).

F5 excludes every evaluation trace, so this is the remaining room. For generic q, H_n(q) is
semisimple and every derivation is inner, so nabla = ad_X. X is NOT solved for: only elements the
corpus already attaches to a braid word are tested,
    X in { rho(beta), rho(beta)^-1, rho(beta)^2, rho(beta) - rho(beta)^-1, rho(beta) + rho(beta)^-1 }
(rho(beta) - rho(beta)^-1 is the skein / bar-odd combination of the Hecke-skein convention, AGENTS.md section 7a).
Reeb part, two corpus candidates:
    Stokes : A = tr_reg(beta)                      (iota^2 = L_rho(beta))
    JM     : A = sum_l d_l^2 mu_l                  (iota^2 = L_{Delta_xi}, prop:q-heat-kernel-peter-weyl)
Horizontal trace: C(X) = Tr(ad_X^2) = 2 sum_l (d_l chi_l(X^2) - chi_l(X)^2).
Covariance needs A + c_q^2 C = 0 with c_q = 1/(q-1) (B is reported separately: it needs iota itself).

PRE-REGISTERED PREDICTIONS (written before the first run):
  O1a  at the trivial braid every candidate X is a scalar, so C = 0 while A != 0: not covariant
       (QOU.Core.HeckeDiracCovariance.reeb_trace_eq_zero_of_central_ad).
  O1b  no (X, Reeb) pair satisfies A + c_q^2 C = 0 identically in q for any tested braid.
Exact sympy over Q(q). No float64.
"""
from __future__ import annotations

import importlib.util
import json
from pathlib import Path

import sympy as sp

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
_spec = importlib.util.spec_from_file_location("hdd", HERE / "hecke_dirac_datum_probe.py")
H = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(H)
R1, q, DIMS = H.R1, H.q, H.DIMS
cq2 = 1 / (q - 1) ** 2


def block_mats(n, word):
    out = {}
    for lam, gens in R1.hecke_chars(n).items():
        M = sp.eye(gens[0].shape[0])
        for g in word:
            i = abs(g) - 1
            M = M * (gens[i] if g > 0 else gens[i].inv())
        out[lam] = M
    return out


CANDIDATES = {
    "rho": lambda M: M,
    "rho_inv": lambda M: M.inv(),
    "rho_sq": lambda M: M * M,
    "skein_odd": lambda M: M - M.inv(),
    "skein_even": lambda M: M + M.inv(),
}


def C_reg(blocks):
    return sp.simplify(2 * sum(DIMS[l] * (X * X).trace() - X.trace() ** 2 for l, X in blocks.items()))


def main():
    cases = [(2, []), (2, [1]), (2, [1, 1]), (2, [1, -1]), (3, []), (3, [1, 2]), (3, [1, -2]),
             (3, [1, 2, 1]), (3, [1, -2, 1, -2, 1, -2])]
    rows, O1a, O1b = [], True, True
    for n, word in cases:
        Ms = block_mats(n, word)
        A = {"stokes": sp.simplify(sum(DIMS[l] * M.trace() for l, M in Ms.items())),
             "jm": sp.simplify(sum(DIMS[l] ** 2 * H.mu(l) for l in Ms))}
        for xname, f in CANDIDATES.items():
            C = C_reg({l: sp.simplify(f(M)) for l, M in Ms.items()})
            for rname, a in A.items():
                res = sp.simplify(a + cq2 * C)
                cov = res == 0
                O1b &= not cov
                if word == []:
                    O1a &= (C == 0 and a != 0 and not cov)
                rows.append({"n": n, "word": word, "X": xname, "reeb": rname, "A": str(a), "C": str(C),
                             "A_plus_cq2_C": str(sp.factor(res)), "covariant": cov})
        print(n, word, "done")
    print("O1a", O1a, "| O1b", O1b)
    out = {"description": "qou-2k68 option 1: corpus braid-attached X, nabla = ad_X, regular trace",
           "predictions": {"O1a": O1a, "O1b": O1b}, "rows": rows}
    from qou_substrate.witness import WitnessBuilder  # noqa: PLC0415
    WitnessBuilder.stamp_staleness_metadata(out, script_path=__file__, engine="sympy", q0_anchor=False,
                                            q0_anchor_reason="exact identities in Q(q); no q0 evaluation")
    p = HERE / "regular-trace-corpus-x.witness.json"
    p.write_text(json.dumps(out, indent=2) + "\n")
    print("wrote", p)


if __name__ == "__main__":
    main()
