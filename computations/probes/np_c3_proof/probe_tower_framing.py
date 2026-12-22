"""Tower framing from the braid, F1-F5 (PREREGISTRATION-tower-framing.md, commit 800102456). Exact sympy; no measured value."""
import json, pathlib
import sympy as sp

H = sp.symbols("hbar")
q = 1/(1 - H)                       # q in the hbar jet coordinate
two = sp.simplify(q + 1/q)
zero = lambda e: sp.simplify(e) == 0
T = 1/(1 - H**2)
Tsym = sp.simplify(1/(3 - two))
N = 12
def jet(e):
    s = sp.series(e, H, 0, N).removeO()
    return [sp.expand(s).coeff(H, n) for n in range(N)]
E = {"q": q, "-1/q": -1/q, "1/q": 1/q, "-q": -q}
def D_closed(x, y):
    # closed form of sum_n c_n(x) c_n(y) H^(2n): every element of E has jet c_n = a (n=0) and b (n>=1) or a finite jet
    jx, jy = jet(x), jet(y)
    tail = all(jx[n] == jx[1] for n in range(1, N)) and all(jy[n] == jy[1] for n in range(1, N))
    if tail:
        return sp.simplify(jx[0]*jy[0] + jx[1]*jy[1]*H**2/(1 - H**2))
    return sp.expand(sum(jx[n]*jy[n]*H**(2*n) for n in range(N)))
out = {"jets": {k: [str(c) for c in jet(v)[:5]] for k, v in E.items()}}
D = {(a, b): D_closed(E[a], E[b]) for a in E for b in E}
out["D"] = {f"D({a},{b})": str(sp.factor(v)) for (a, b), v in D.items()}
out["F1_D(q,q)=T"] = zero(D[("q", "q")] - T)
out["F2_D(q,1/q)=1-hbar^2"] = zero(D[("q", "1/q")] - (1 - H**2))
out["F2_T_times_D(q,1/q)=1"] = zero(T*D[("q", "1/q")] - 1)
out["F3_no_D_equals_+-Tsym"] = not any(zero(v - Tsym) or zero(v + Tsym) for v in D.values())
out["F4_Tsym=(1-h)/(1-h-h^2)"] = zero(Tsym - (1 - H)/(1 - H - H**2))
fib = jet(1/(1 - H - H**2))
out["F4_fibonacci_coeffs"] = [str(c) for c in fib[:10]] == [str(sp.fibonacci(n + 1)) for n in range(10)]
poly_ok = all(sp.Poly(sp.simplify(v), H).degree() <= 2 for (a, b), v in D.items()
              if ("1/q" in a or "1/q" in b) and sp.simplify(v).is_polynomial(H))
bar_poly = all(sp.simplify(v).is_polynomial(H) for (a, b), v in D.items() if ("1/q" in a or "1/q" in b))
out["F5_bar_diagonals_poly_deg<=2"] = bool(bar_poly and poly_ok)
out["F5_infinite_only_for_(+-q,+-q)"] = all((not sp.simplify(v).is_polynomial(H)) == (("1/q" not in a) and ("1/q" not in b)) for (a, b), v in D.items())
pathlib.Path(__file__).with_name("result_tower_framing.json").write_text(json.dumps(out, indent=2, ensure_ascii=False) + "\n")
print(json.dumps(out, indent=2, ensure_ascii=False))
