#!/usr/bin/env python3
"""Exploratory probe: one bond between two spin-1/2 nucleons on the sectors of the exact block exchange.

The block exchange S (3 strands over 3) commutes with x for identical nucleons (pp, nn; checked to 1e-59).
Its eigenvalues are real, nonzero and continuous in q, so each keeps the sign of its q -> 1 limit
(the classical exchange, +-1); 'anti' is the spectral projector onto the negative eigenvalues (Fermi
sector), 'sym' onto the positive ones, inside the spin-1/2 sector Pi (as in trace_bond_spin_channels.py).
Reading: ratio tr(P_sec Pi x e)/tr(P_sec Pi x) in bonds. Spectral projectors use mpmath eig at 50 digits
(probe only; nothing wired). AME is not read.
"""
import json
from pathlib import Path
_HERE = Path(__file__).resolve().parent
import sys
sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "probes" / "bond_word_cupcap"))
import flint, bond_word_cupcap_probe as B
from flint import arb, arb_mat
import mpmath as mp
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
mp.mp.dps=50
flint.ctx.prec = 200
q=B.q; h=q-1/q; two=q+1/q
rep=B.TwoRow(6)
SW=[("S",2),("S",1),("S",3),("S",0),("S",2),("S",4),("S",1),("S",3),("S",2)]
def mat(gens,one,word):
    acc=one
    for kind,g in word:
        s=gens[g]; acc=acc*{"S":s,"I":s-h*one,"A":s-(h/2)*one,"E":q*one-s}[kind]
    return acc
def tomp(M,d): return mp.matrix([[mp.mpf(M[i,j].mid().str(50,radius=False)) for j in range(d)] for i in range(d)])
def tr(M): return sum(M[i,i] for i in range(M.rows))
nuc={"p":B.proton,"n":B.neutron,"1":lambda k:[]}
lg2=mp.log(mp.mpf(two.mid().str(50,radius=False)))
OUT={}
L=["One bond on the block-exchange sectors of the spin-1/2 sector (state, ratio, bonds).",""]
for order in ("11","pp","nn","pn"):
    x=[l for k,ch in enumerate(order) for l in nuc[ch](3*k)]
    res={}
    for sec in ("anti","sym","all"):
        T0=T1=0
        for r,(dim,gens,w) in enumerate(rep.blocks):
            one=arb_mat(dim,dim)
            for i in range(dim): one[i,i]=1
            Pi=one
            for k in (0,1):
                D=mat(gens,one,[("S",3*k),("S",3*k+1)]*3)-q**6*one
                trD=sum((D[i,i] for i in range(dim)),arb(0))
                if abs(trD.mid())<1e-40: Pi=0*one; break
                Pi=Pi*(D*(1/(sum(((D*D)[i,i] for i in range(dim)),arb(0))/trD)))
            S=tomp(mat(gens,one,SW),dim); P=tomp(Pi,dim)
            E,V=mp.eig(S); Vi=V**-1
            sel=[i for i in range(dim) if (sec=="all" or (mp.re(E[i])<0)==(sec=="anti"))]
            Ps=mp.zeros(dim,dim)
            for i in sel: Ps+=V[:,i]*Vi[i,:]
            X=tomp(mat(gens,one,x),dim); XE=tomp(mat(gens,one,x+[("E",2)]),dim)
            ww=mp.mpf(w.mid().str(50,radius=False))
            T0+=ww*tr(Ps*P*X); T1+=ww*tr(Ps*P*XE)
        rat=mp.re(T1/T0)
        res[sec]=(mp.nstr(mp.re(T0),6), mp.nstr(rat,8), mp.nstr(-mp.log(rat)/lg2,8) if rat>0 else "n/a")
    OUT[order]=res
    L.append(f"- {order}: "+"; ".join(f"{k} state {v[0]}, bonds {v[2]}" for k,v in res.items()))
(_HERE/"trace_bond_exchange_sectors.out.md").write_text("\n".join(L)+"\n")
(_HERE/"trace_bond_exchange_sectors.out.json").write_text(json.dumps(OUT,indent=1, default=_mpf_strict_json_default)+"\n")
print("\n".join(L))
