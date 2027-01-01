# PBW check in U_q(sl2)^{⊗3}: test TD relation [A, A^2 B - beta ABA + B A^2 + rho B] = 0
import sys
from fractions import Fraction as Fr
from functools import lru_cache
q=Fr(sys.argv[1]) if len(sys.argv)>1 else Fr(2)
def qn(x): return (q**x-q**(-x))/(q-1/q)
@lru_cache(None)
def EF(c,d):
    # E^c F^d as dict {(x,y,z):coef} meaning F^x K^y E^z
    if c==0: return {(d,0,0):Fr(1)}
    out={}
    for (x,y,z),co in EF(c-1,d).items():
        # E * F^x K^y E^z
        # E F^x = F^x E + [x] F^{x-1} (q^{-(x-1)}K - q^{x-1}K^{-1})/(q-1/q)
        # term1: F^x E K^y E^z = q^{-2y} F^x K^y E^{z+1}
        k=(x,y,z+1); out[k]=out.get(k,0)+co*q**(-2*y)
        if x>0:
            f=qn(x)/(q-1/q)
            k=(x-1,y+1,z); out[k]=out.get(k,0)+co*f*q**(-(x-1))
            k=(x-1,y-1,z); out[k]=out.get(k,0)-co*f*q**(x-1)
    return {k:v for k,v in out.items() if v}
def mul1(m1,m2):
    a,k,c=m1; d,l,e=m2; out={}
    for (x,y,z),co in EF(c,d).items():
        key=(a+x,k+y+l,z+e); out[key]=out.get(key,0)+co*q**(-2*k*x-2*l*z)
    return out
def mul(A,B):
    out={}
    for ma,ca in A.items():
        for mb,cb in B.items():
            parts=[mul1(ma[i],mb[i]) for i in range(3)]
            for k0,v0 in parts[0].items():
                for k1,v1 in parts[1].items():
                    for k2,v2 in parts[2].items():
                        kk=(k0,k1,k2); out[kk]=out.get(kk,0)+ca*cb*v0*v1*v2
    return {k:v for k,v in out.items() if v}
def add(*terms):
    out={}
    for c,X in terms:
        for k,v in X.items(): out[k]=out.get(k,0)+c*v
    return {k:v for k,v in out.items() if v}
I=(0,0,0)
def mono(**kw):
    # build tensor monomial
    f=[list(I),list(I),list(I)]
    for key,val in kw.items():
        gen,pos=key[0],int(key[1])
        idx={'F':0,'K':1,'E':2}[gen]; f[pos][idx]=val
    return {tuple(map(tuple,f)):Fr(1)}
c0=1/(q-1/q)**2
def Om(i,j):
    # Delta(Omega) on factors i<j: FE⊗K + K^-1⊗FE + F⊗E + K^-1E⊗FK + c(qK⊗K + q^-1K^-1⊗K^-1)
    def m(d): 
        f=[[0,0,0],[0,0,0],[0,0,0]]
        for pos,(a,k,c) in d.items(): f[pos]=[a,k,c]
        return {tuple(map(tuple,f)):Fr(1)}
    # FE in normal order F^1K^0E^1; F K E pieces: K^-1 E = (0,-1,1); F K = (1,1,0)
    return add((1,m({i:(1,0,1),j:(0,1,0)})),(1,m({i:(0,-1,0),j:(1,0,1)})),(1,m({i:(1,0,0),j:(0,0,1)})),
               (1,m({i:(0,-1,1),j:(1,1,0)})),(c0*q,m({i:(0,1,0),j:(0,1,0)})),(c0/q,m({i:(0,-1,0),j:(0,-1,0)})))
A=Om(0,1); B=Om(1,2)
beta=q**2+q**-2; rho=((q+1/q)/(q-1/q))**2
AA=mul(A,A); X=add((1,mul(AA,B)),(-beta,mul(mul(A,B),A)),(1,mul(B,AA)),(rho,B))
