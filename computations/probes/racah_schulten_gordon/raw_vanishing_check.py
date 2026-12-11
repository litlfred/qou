#!/usr/bin/env python3
"""Exact check (q = 3/2): the plain Racah sum vanishes when a face through the varied edge
fails the triangle inequality (other two faces admissible). Finite check, not a proof.
Prints: cases, nonzero count."""
from fractions import Fraction as F
import itertools
q=F(3,2)
def qi(n): return (q**n-q**(-n))/(q-q**(-1))
def qf(n):
    r=F(1)
    for k in range(1,n+1): r*=qi(k)
    return r
def rf(n): return F(0) if n<0 else 1/qf(n)
def raw(j1,j2,j3,j4,j5,j6):
    a=[j1+j2+j3,j1+j5+j6,j2+j4+j6,j3+j4+j5]; b=[j1+j2+j4+j5,j1+j3+j4+j6,j2+j3+j5+j6]
    s=F(0)
    for z in range(0,max(b)+2):
        t=(-1)**z*qf(z+1)
        for x in a: t*=rf(z-x)
        for x in b: t*=rf(x-z)
        s+=t
    return s
def tri(a,b,c): return a<=b+c and b<=a+c and c<=a+b
nz=0;n=0
for j2,j3,j4,j5,j6 in itertools.product(range(4),repeat=5):
    if not(tri(j2,j4,j6) and tri(j3,j4,j5)): continue
    for j in range(0,9):
        if not(tri(j,j2,j3) and tri(j,j5,j6)): 
            n+=1
            if raw(j,j2,j3,j4,j5,j6)!=0: nz+=1; ex=(j,j2,j3,j4,j5,j6)
print(n,nz, ex if nz else None)
