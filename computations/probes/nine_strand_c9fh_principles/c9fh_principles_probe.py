"""Principle tests for C9-F and C9-H (issue #10927).

Exact symbolic traces in Z[u, u^-1] (sympy), evaluated at the proton pin with mpmath only.
Preregistration: PREREGISTRATION.md in this directory (committed before this script).

Builds the cleared Jimbo action (u*sigma, u*sigma^-1) on six strands of the fundamental, the
cost-minimal lepton word W = V0^2 V1 (V_a = sigma_a sigma_{a+1}^-1), and its trace on every
weight space (number of up strands k = 0..6), scaled by u^-6 as in `trWL6MinWord`.
"""
import itertools
import json
import os
import sys

import mpmath as mp
import sympy as sp
from qou_substrate.constants import Q_50_DIGIT_STR

with mp.workdps(max(70, mp.mp.dps)):
    u = sp.symbols("u", positive=True)
    N = 6
    STATES = [s for s in itertools.product((0, 1), repeat=N)]  # 1 = up
    IDX = {s: i for i, s in enumerate(STATES)}


    def gen(i, inverse):
        """Cleared u*sigma_i (or u*sigma_i^-1) on strands (i, i+1), matching qAct4Down*S* in
        QBetaSixStrandHaarCatalanSynthesis.lean."""
        M = sp.zeros(2 ** N, 2 ** N)
        for s in STATES:
            a, b = s[i], s[i + 1]
            j = IDX[s]
            if a == b:
                M[j, j] = 1 if inverse else u ** 2
                continue
            t = list(s); t[i], t[i + 1] = b, a; t = tuple(t)
            k = IDX[t]
            M[k, j] = u  # off-diagonal swap
            upleft = (a == 1)
            # diagonal term sits on the state with the up strand on the right (sigma) /
            # on the left (sigma^-1)
            if inverse and upleft:
                M[j, j] = -(u ** 2 - 1)
            if (not inverse) and (not upleft):
                M[j, j] = u ** 2 - 1
        return M


    def V(a):
        return gen(a, False) * gen(a + 1, True)


    W = V(0) * V(0) * V(1)  # cleared u^6 * (V0^2 V1)


    def weight_trace(M, k):
        return sp.expand(sum(M[IDX[s], IDX[s]] for s in STATES if sum(s) == k))


    traces = {k: sp.factor(sp.expand(weight_trace(W, k) / u ** 6)) for k in range(N + 1)}
    dims = {k: sp.binomial(N, k) for k in range(N + 1)}

    # --- check against the corpus closed form on the 2-up space -------------------------------
    h = u - 1 / u
    corpus_tOmega = 3 * u ** -4 - 4 * h ** 2
    assert sp.simplify(traces[2] - corpus_tOmega) == 0, "2-up trace disagrees with trWL6MinWord"

    # --- proton pin, mpmath only -------------------------------------------------------------
    Q0 = mp.mpf(Q_50_DIGIT_STR)  # proton pin, qou_substrate.constants (50 digits)
    G = mp.catalan
    LAM_OVER_ME = 8 * G


    def ev(expr):
        return mp.mpf(str(sp.N(expr.subs(u, sp.Float(str(Q0), 70)), 70)))


    tval = {k: ev(traces[k]) for k in range(N + 1)}
    target = 2 * mp.log(Q0)  # release / Lambda required by C9-F (2 ln q)

    # F1: K conserved over nine strands. n (1 up of 3) + Omega (2 ups of 6) = 3 ups
    #     => p (2 ups of 3) + L (1 up of 6). K-weights cancel (uniform_release); core traces equal.
    F1_release = mp.log(tval[1] / tval[2])
    F1_ratio = F1_release / target
    import pathlib as _cc_pl, sys as _cc_sys  # noqa: E402  codata_constants lives in computations/substrate (bean qou-q5pf)
    _cc_sys.path.insert(0, str(next(_p for _p in _cc_pl.Path(__file__).resolve().parents if (_p / "computations" / "substrate" / "codata_constants.py").is_file()) / "computations" / "substrate"))
    from codata_constants import M_E_MEV as _CODATA_M_E  # noqa: E402  (registry, bean qou-q5pf)
    ME = +_CODATA_M_E  # CODATA m_e in MeV; used only for the comparison column
    CODATA_QB = mp.mpf("0.78233")
    def qb(rel_over_lam):
        return rel_over_lam * LAM_OVER_ME * ME

    # H2: GNS vacuum normalisation, identity trace on the same weight space = dim.
    H2_ZOmega_over_vac = tval[2] / dims[2]

    # H3: discrete quantum pressure on the U_q(sl2) fusion graph (#10906), X = fundamental.
    q2 = Q0 + 1 / Q0  # [2]_q in the symmetric convention used by qp_chain_bulk / two_sub_qtwo
    H3_end = 1 - q2
    H3_bulk = 2 - q2

    out = {
        "issue": 10927,
        "q0Anchor": "proton",
        "q0": mp.nstr(Q0, 20),
        "weight_space_traces_symbolic": {str(k): str(traces[k]) for k in traces},
        "weight_space_traces_at_q0": {str(k): mp.nstr(tval[k], 25) for k in tval},
        "check_2up_equals_corpus_trWL6MinWord": True,
        "F1": {
            "release_over_Lambda": mp.nstr(F1_release, 25),
            "required_2lnq": mp.nstr(target, 25),
            "ratio": mp.nstr(F1_ratio, 20),
            "Qbeta_MeV_if_C9H_and_8G": mp.nstr(qb(F1_release), 12),
            "Qbeta_MeV_if_log_reading_and_8G": mp.nstr(qb(F1_release) - ME, 12),
            "CODATA_Qbeta_MeV_for_comparison_only": mp.nstr(CODATA_QB, 8),
        },
        "H2": {"tOmega_over_identity_trace": mp.nstr(H2_ZOmega_over_vac, 20),
               "E_Omega_over_Lambda": mp.nstr(-mp.log(H2_ZOmega_over_vac), 20)},
        "H3": {"Q_end_node": mp.nstr(H3_end, 20), "Q_bulk": mp.nstr(H3_bulk, 20)},
    }
    here = os.path.dirname(os.path.abspath(__file__))
    with open(os.path.join(here, "c9fh-principles.witness.json"), "w") as f:
        json.dump(out, f, indent=2, default=str)
    json.dump(out, sys.stdout, indent=2, default=str)


    # --- all nine cost-minimal words (three orderings x three embeddings) on the 1-up and 2-up spaces
    words = {}
    for a in range(3):
        A, B = V(a), V(a + 1)
        for name, M in (("Va^2Vb", A * A * B), ("VaVbVa", A * B * A), ("VbVa^2", B * A * A)):
            words[f"a={a}:{name}"] = {k: sp.simplify(weight_trace(M, k) / u ** 6 - traces[k]) == 0
                                      for k in (1, 2)}
    all_equal = all(v[1] and v[2] for v in words.values())
    print("\nnine words equal on 1-up and 2-up spaces:", all_equal)
    out["nine_words_equal_on_1up_and_2up"] = all_equal
    from pathlib import Path as _P
    for _anc in _P(__file__).resolve().parents:
        if (_anc / "tools" / "qou-substrate" / "python").is_dir():
            if str(_anc / "tools" / "qou-substrate" / "python") not in sys.path:
                sys.path.insert(0, str(_anc / "tools" / "qou-substrate" / "python"))
            break
    from qou_substrate.witness import WitnessBuilder as _WB
    _WB.stamp_staleness_metadata(out, script_path=__file__, engine=None, q0_anchor="proton")
    with open(os.path.join(here, "c9fh-principles.witness.json"), "w") as f:
        json.dump(out, f, indent=2, default=str)
