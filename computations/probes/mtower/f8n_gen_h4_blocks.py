"""F8n: generate QOU/MassTheory/MTower/H4Blocks.lean (Jucys–Murphy block idempotents of H4).

z = L1 + L2 + L3 + L4 (L1 = 1), T = right multiplication by z. Block eigenvalues
c_lambda = sum over boxes of q^{2 content}. N_lambda = prod_{mu != lambda} (T - c_mu)(1), computed
step by step; every intermediate vector is emitted and re-checked by Lean (`ring`). Eigen and psi
identities hold modulo q*qi = 1; their linear_combination coefficients are exact (sympy division).
No float64.
"""
from __future__ import annotations
import sys
from pathlib import Path
import sympy as sp

sys.path.insert(0, str(Path(__file__).parent))
sys.argv_saved = sys.argv
import f8m_gen_h4_results as M  # noqa: E402
from f8m_gen_h4 import WORD, ORDER  # noqa: E402

q, qi = M.q, M.qi
h = q - qi
LW = [[0, 0], [1, 0, 0, 1], [2, 1, 0, 0, 1, 2]]
C = {"4": 1 + q**2 + q**4 + q**6, "31": 1 + q**2 + q**4 + qi**2, "22": 2 + q**2 + qi**2,
     "211": 1 + q**2 + qi**2 + qi**4, "1111": 1 + qi**2 + qi**4 + qi**6}
ORDERB = ["4", "31", "22", "211", "1111"]
NAME = {"4": "c4", "31": "c31", "22": "c22", "211": "c211", "1111": "c1111"}
e0 = [1] + [0] * 23


def T(v):
    out = list(v)
    for w in LW:
        a = M.act(v, w)
        out = [x + y for x, y in zip(out, a)]
    return [sp.expand(x) for x in out]


def P(e):
    return sp.sstr(sp.expand(e)).replace("**", " ^ ")


def laurent(e):
    """Reduce modulo q*qi = 1: q^a qi^b -> q^(a-b) or qi^(b-a)."""
    e = sp.expand(e)
    if e == 0:
        return e
    out = 0
    for (a, b), c in sp.Poly(e, q, qi).terms():
        out += c * (q ** (a - b) if a >= b else qi ** (b - a))
    return sp.expand(out)


def vecs(lam):
    """Laurent-reduced intermediate vectors of prod_{mu != lam} (T - c_mu)(1)."""
    v, out = e0, []
    for mu in ORDERB:
        if mu == lam:
            continue
        v = [laurent(a - C[mu] * b) for a, b in zip(T(v), v)]
        out.append((mu, v))
    return out


def coeff(lhs, rhs):
    r = sp.expand(lhs - rhs)
    quo, rem = sp.div(sp.Poly(r, q, qi), sp.Poly(q * qi - 1, q, qi))
    assert rem.is_zero
    return P(quo.as_expr())


def psi_basis():
    B = []
    for j in range(24):
        v = e0
        for i in WORD[ORDER[j]]:
            v = [sp.expand(h * b - a) for a, b in zip(M.ms(i, v), v)]
        B.append(v)
    return B


def lean_h(e):
    return M.lean_h(e)


def emit():
    o = []
    o.append("/-! ## Block eigenvalues `c_λ = Σ_boxes q^{2·content}` -/\n")
    for lam in ORDERB:
        o.append(f"def {NAME[lam]} (q qi : R) : R := {P(C[lam])}")
    o.append("")
    for lam in ["31", "211"]:
        vs = vecs(lam)
        o.append(f"/-! ## `N_{lam} = Π_{{μ ≠ {lam}}} (T − c_μ)(1)`, step by step -/\n")
        for n, (mu, v) in enumerate(vs, start=1):
            o.append(f"set_option maxHeartbeats 4000000 in\ndef N{lam}_{n} (q qi : R) : Fin 24 → R := ![{', '.join(P(x) for x in v)}]")
        o.append("")
        prev, prevv = "e0", e0
        for n, (mu, v) in enumerate(vs, start=1):
            tv = T(prevv)
            o.append("set_option maxHeartbeats 4000000 in")
            o.append(f"theorem N{lam}_step{n} (hqi : q * qi = 1) : stepZ (q - qi) ({NAME[mu]} q qi) {prev} = N{lam}_{n} q qi := by")
            o.append("  funext k; fin_cases k")
            for k in range(24):
                o.append(f"  · simp [stepZ, zR, LZ2, LZ3, LZ4, act, ms, ms0, ms1, ms2, e0, "
                         f"{'N' + lam + '_' + str(n - 1) + ', ' if n > 1 else ''}N{lam}_{n}, {NAME[mu]}] <;> "
                         f"linear_combination ({coeff(tv[k] - C[mu] * prevv[k], v[k])}) * hqi")
            o.append("")
            prev, prevv = f"(N{lam}_{n} q qi)", v
        chain = "e0"
        for mu, _ in vs:
            chain = f"stepZ (q - qi) ({NAME[mu]} q qi) ({chain})"
        o.append(f"/-- `N_{lam}` is the Lagrange numerator `Π_{{μ ≠ {lam}}} (z − c_μ)`. -/")
        o.append(f"theorem N{lam}_eq (hqi : q * qi = 1) : {chain} = N{lam}_4 q qi := by")
        o.append(f"  rw [N{lam}_step1 q qi hqi, N{lam}_step2 q qi hqi, N{lam}_step3 q qi hqi, N{lam}_step4 q qi hqi]\n")
        # eigen (mod hqi)
        v = vs[-1][1]
        tv = T(v)
        o.append("set_option maxHeartbeats 4000000 in")
        o.append(f"/-- `z N_{lam} = c_{lam} N_{lam}`. -/")
        o.append(f"theorem N{lam}_eigen (hqi : q * qi = 1) : zR (q - qi) (N{lam}_4 q qi) = {NAME[lam]} q qi • N{lam}_4 q qi := by")
        o.append("  funext k; fin_cases k")
        for k in range(24):
            o.append(f"  · simp [zR, LZ2, LZ3, LZ4, act, ms, ms0, ms1, ms2, N{lam}_4, {NAME[lam]}] <;> "
                     f"linear_combination ({coeff(tv[k], C[lam] * v[k])}) * hqi")
        o.append("")
    # psi table
    PB = psi_basis()
    o.append("/-! ## The involution `ψ : σ ↦ h − σ` on the basis -/\n")
    for j in range(24):
        o.append(f"set_option maxHeartbeats 4000000 in\ndef PB{j} (q qi : R) : Fin 24 → R := ![{', '.join(lean_h(x) for x in PB[j])}]")
    o.append("\ndef PB : Fin 24 → Fin 24 → R := ![" + ", ".join(f"PB{j} q qi" for j in range(24)) + "]\n")
    for j in range(24):
        pb = f"PB{j} q qi"
        hb = "set_option maxHeartbeats 2000000 in\n" if len(WORD[ORDER[j]]) >= 4 else ""
        o.append(f"{hb}theorem psiBasis_{j} : psiBasis (q - qi) {j} = {pb} := by\n"
                 f"  funext k; fin_cases k <;> simp [psiBasis, psiAct, PB{j}, ms, ms0, ms1, ms2, e0, word] <;> ring\n")
    o.append("theorem psiBasis_eq : psiBasis (q - qi) = PB q qi := by\n  funext j; fin_cases j\n" +
             "".join(f"  · exact psiBasis_{j} q qi\n" for j in range(24)))
    # psi swap
    n31 = vecs("31")[-1][1]
    n211 = vecs("211")[-1][1]
    psi31 = [sp.expand(sum(n31[j] * PB[j][k] for j in range(24))) for k in range(24)]
    o.append("set_option maxHeartbeats 8000000 in")
    o.append("/-- **`ψ(N₃₁) = q⁶ N₂₁₁`**. -/")
    o.append("theorem psi_N31 (hqi : q * qi = 1) : psiNF (q - qi) (N31_4 q qi) = q ^ 6 • N211_4 q qi := by")
    o.append("  funext k")
    o.append("  simp only [psiNF, psiBasis_eq, Finset.sum_apply, Pi.smul_apply, smul_eq_mul]")
    o.append("  fin_cases k")
    pbs = ", ".join(f"PB{j}" for j in range(24))
    for k in range(24):
        o.append(f"  · simp [PB, {pbs}, N31_4, N211_4, Fin.sum_univ_succ] <;> "
                 f"linear_combination ({coeff(psi31[k], q**6 * n211[k])}) * hqi")
    return "\n".join(o)


if __name__ == "__main__":
    print(emit())
