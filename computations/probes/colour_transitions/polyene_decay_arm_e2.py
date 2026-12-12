"""Arm E2 (preregistered readings only, no tuning). Float64 diagnostic probe; verdicts are scope (a) and
limited to ~1e-6 relative; no witness emitted. Reference wavelengths are the UNVERIFIED typed values."""
import numpy as np, json, sys
q=1.10997858275138080759; h=q-1/q
w=json.load(open('computations/chemistry/organic-toolbox-95dps.witness.json'))['data']
g=w['b5_conjugation_and_huckel_aromaticity']['linear_polyenes_N1_to_N11']
t1=float(g[0]['gap_kJmol'])/2; t2=t1*(1-h)
hc=1239.84198*96.4853
ref={1:165,2:217,3:268,4:304,11:455}
readings={
 "nn_only":lambda d:0.0,
 "R1_overlap_q^-2(d-1)":lambda d:q**(-2*(d-1)),
 "R2_h*q^-(d-1)":lambda d:h*q**(-(d-1)),
}
SIGN=1
def lam(N,f):
    n=2*N; M=np.zeros((n,n))
    for i in range(n-1): M[i,i+1]=M[i+1,i]=-(t1 if i%2==0 else t2)
    for i in range(n):
        for j in range(i+2,n):
            M[i,j]=M[j,i]=-SIGN*t1*f(j-i)
    e=np.sort(np.linalg.eigvalsh(M)); return hc/(e[N]-e[N-1])
for k,f in readings.items():
    row={N:round(lam(N,f),1) for N in ref}
    err={N:round(100*(row[N]/ref[N]-1),1) for N in ref}
    print(k,row,"err%",err)

print("--- opposite-sign long hops (sign chosen AFTER seeing same-sign fail: diagnostic, counts as a fit if used)")
SIGN=-1
for k,f in readings.items():
    row={N:round(lam(N,f),1) for N in ref}
    print(k,row,"err%",{N:round(100*(row[N]/ref[N]-1),1) for N in ref})
