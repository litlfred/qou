"""Bean qou-m117: route-C ratio under the four entry-[j,j]=1 normalisations vs powers of 5. Prereg: docs/audits/2026-12-13-alpha-em-b2-isogeny-degree-set-prereg.md. Run from computations/ with PYTHONPATH=."""
import sys; sys.path.insert(0,'.')
import alpha_em_b2_invariant_c_probe as P, mpmath as mp
q0=P.q0_val(); rho=P.seminormal_matrices_mpfr(P.SHAPE,q0); dim=rho[0].rows
mM=P.contravariant_diag(q0,dim); wH=P.contravariant_diag(mp.mpf(1)+mp.mpf("1e-30"),dim)
r=[mM[i]/wH[i] for i in range(dim)]
gm=mp.e**(mp.fsum([mp.log(x) for x in r])/dim)
print("r",[mp.nstr(x,12) for x in r])
for j in range(dim):
    c=gm/r[j]; x=c/P.INV_8PI
    m=min(range(-3,4),key=lambda m:abs(mp.log(x)-m*mp.log(5)))
    print(j, mp.nstr(x,12), "nearest 5^%d"%m, "rel dist", mp.nstr(abs(x/mp.mpf(5)**m-1),4))
