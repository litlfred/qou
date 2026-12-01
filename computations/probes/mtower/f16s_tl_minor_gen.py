"""F16s: exact sympy core for TL_n injectivity at small n (pre-registration
f16s_tl_injectivity_preregistration.md). Builds U_i on (R^2)^{(x)n}, the Catalan word matrices,
and the chosen entry minor A (det q, q^4, q^17 for n = 2, 3, 4) with its inverse.
f16s_tl_lean_gen.py turns this into f16s_tl_injectivity.lean."""
import sympy as sp, sys
q=sp.symbols('q',positive=True)
e=sp.Matrix([[0,0,0,0],[0,q,-1,0],[0,-1,1/q,0],[0,0,0,0]])
I2=sp.eye(2)
def kron(Ms):
    r=Ms[0]
    for M in Ms[1:]: r=sp.kronecker_product(r,M)
    return r
def lean_expr(x):
    x=sp.simplify(x)
    s=sp.sstr(x).replace('**','^')
    s=s.replace('q^(-1)','q⁻¹')
    return s
def run(n, words, entries):
    N=2**n
    G=[kron([I2]*i+[e]+[I2]*(n-i-2)) if n>2 else e for i in range(n-1)]
    W=[]
    for w in words:
        M=sp.eye(N)
        for i in w: M=M*G[i]
        W.append(sp.simplify(M))
    A=sp.Matrix([[W[j][r,c] for j in range(len(words))] for (r,c) in entries])
    Ainv=sp.simplify(A.inv())
    return G,W,A,Ainv
