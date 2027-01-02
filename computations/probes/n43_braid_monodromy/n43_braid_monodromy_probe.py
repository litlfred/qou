"""N43: U_q(sl2) monodromy R21 R12 on V_l (x) V_1/2 (see PREREGISTRATION.md). Exact sympy, never reads q0."""
import json
from pathlib import Path
import sympy as sp
from qou_substrate.witness import q0_stamped

s = sp.symbols('s', positive=True)  # s = q^(1/2)
q = s**2


def qint(n):
    return sp.simplify((q**n - q**-n) / (q - q**-1))


def rep(n):
    """Highest weight n (spin n/2): H, E, F on v_0..v_n, H v_i = (n - 2i) v_i."""
    d = n + 1
    H = sp.diag(*[n - 2 * i for i in range(d)])
    E = sp.zeros(d); F = sp.zeros(d)
    for i in range(1, d):
        E[i - 1, i] = qint(n - i + 1)
    for i in range(d - 1):
        F[i + 1, i] = qint(i + 1)
    return H, E, F


def Rmat(rA, rB):
    HA, EA, FA = rA; HB, EB, FB = rB
    dA, dB = HA.shape[0], HB.shape[0]
    D = sp.diag(*[s**(HA[i, i] * HB[j, j]) for i in range(dA) for j in range(dB)])  # q^(H(x)H/2)
    S = sp.eye(dA * dB); term = sp.eye(dA * dB); k = 1
    Ek, Fk = EA, FB
    while not (Ek.is_zero_matrix or Fk.is_zero_matrix):
        coef = q**sp.Rational(k * (k - 1), 2) * (q - q**-1)**k / sp.prod([qint(i) for i in range(1, k + 1)])
        S += coef * sp.kronecker_product(Ek, Fk)
        Ek, Fk, k = Ek * EA, Fk * FB, k + 1
    return sp.simplify(D * S)


def swap(dA, dB):
    P = sp.zeros(dA * dB)
    for i in range(dA):
        for j in range(dB):
            P[j * dA + i, i * dB + j] = 1
    return P


res = {}
ok = True
for l in (1, 2, 3):
    n = 2 * l
    rL, rS = rep(n), rep(1)
    R12 = Rmat(rL, rS)                      # on V_l (x) V_1/2
    Rop = Rmat(rS, rL)                      # on V_1/2 (x) V_l
    P = swap(n + 1, 2)                      # V_l (x) V_1/2 -> V_1/2 (x) V_l
    # c_{V,W} = P R on V(x)W; monodromy c_{W,V} c_{V,W} = (P' Rop)(P R12), P' = P^-1
    M = sp.simplify((P.inv() * Rop) * (P * R12))
    ev = {sp.simplify(k): v for k, v in M.eigenvals().items()}
    want = {sp.simplify(q**(2 * l)): n + 2, sp.simplify(q**(-2 * l - 2)): n}
    B1 = ev == want
    ok &= B1
    res[f"l={l}"] = {"eigenvalues": {str(k): v for k, v in ev.items()},
                     "expected_q^(4 L.S)": {str(k): v for k, v in want.items()}, "B1": bool(B1)}
    print(l, ev, B1)
# B3: normalised trace of the framed curl on V_1/2: theta stripped, divided by dim_q = [2]
dimq = sp.simplify(sum(q**(1 - 2 * i) for i in range(2)))  # quantum trace of K on V_1/2 = q + q^-1
res["B3_dim_q_V_half"] = str(sp.factor(dimq))
res["B3_framed_curl_normalised_trace"] = str(sp.simplify(1 / dimq))
res["B2_log_weight_per_L.S_in_units_log_q"] = 4
assert ok, "B1 failed"
from qou_substrate.witness import WitnessBuilder as _WB
_payload = q0_stamped(res, "independent", "exact sympy U_q(sl2) monodromy on V_l (x) V_1/2; never reads q0")
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="sympy", q0_anchor="independent")
json.dump(_payload, open(Path(__file__).parent / "n43-braid-monodromy.witness.json", "w"), indent=1)
