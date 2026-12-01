import sys; sys.path.insert(0, __import__('os').path.dirname(__file__))
from f16s_tl_minor_gen import *
def lit(M):
    rows=[", ".join(lean_expr(M[i,j]) for j in range(M.shape[1])) for i in range(M.shape[0])]
    return "!![" + ";\n    ".join(rows) + "]"
def emit(n, words, entries, ns):
    G,W,A,Ainv=run(n,words,entries)
    N=2**n; k=len(words)
    L=[]
    for i,g in enumerate(G):
        L.append(f"/-- U_{i+1} on V^⊗{n} (basis index = binary digits, first factor most significant). -/\nnoncomputable def U{i+1} (q : ℝ) : Matrix (Fin {N}) (Fin {N}) ℝ :=\n  {lit(g)}\n")
    def wexpr(w):
        if not w: return "(1 : Matrix (Fin %d) (Fin %d) ℝ)"%(N,N)
        return " * ".join(f"U{i+1} q" for i in w)
    terms=" + ".join(f"c {j} • ({wexpr(w)})" for j,w in enumerate(words))
    L.append(f"""/-- The {k} Catalan basis words of TL_{n} act linearly independently on V^⊗{n} for every q > 0;
with dim TL_{n} = {k} this is injectivity of TL_{n} → End(V^⊗{n}). Words: {[list(w) for w in words]}. -/
theorem tl{n}_words_independent (q : ℝ) (hq : 0 < q) (c : Fin {k} → ℝ)
    (h : {terms} = 0) : c = 0 := by
  have hq0 : q ≠ 0 := hq.ne'""")
    for t,(r,cc) in enumerate(entries):
        L.append(f"  have e{t} := congrFun (congrFun h {r}) {cc}\n  simp [U1{''.join(f', U{i+2}' for i in range(len(G)-1))}, Matrix.mul_apply, Fin.sum_univ_succ, Matrix.one_apply] at e{t}")
    L.append("  funext j\n  fin_cases j")
    for j in range(k):
        def frac(x):
            nu,de=sp.fraction(sp.together(sp.simplify(x)))
            return f"(({sp.sstr(sp.expand(nu)).replace('**','^')}) / ({sp.sstr(sp.expand(de)).replace('**','^')}))"
        comb=" + ".join(f"{frac(Ainv[j,t])} * e{t}" for t in range(len(entries)) if Ainv[j,t]!=0) or "0"
        L.append(f"  · show c {j} = 0\n    linear_combination (norm := skip) {comb}\n    field_simp\n    ring")
    return "\n".join(L)
if __name__=="__main__":
    n=int(sys.argv[1])
    if n==2: print(emit(2,[(),(0,)],[(0,0),(1,1)],"TL2"))
    if n==4: print(emit(4,[(),(0,),(1,),(2,),(0,1),(0,2),(1,0),(1,2),(2,1),(0,1,2),(0,2,1),(1,0,2),(2,1,0),(1,0,2,1)],[(0,0),(1,1),(1,2),(1,4),(2,1),(2,2),(2,4),(3,3),(3,5),(4,1),(4,2),(4,4),(5,3),(5,5)],"TL4"))
    if n==3: print(emit(3,[(),(0,),(1,),(0,1),(1,0)],[(0,0),(1,1),(1,2),(2,1),(2,2)],"TL3"))
