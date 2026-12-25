import sys,time
from pathlib import Path; sys.path[:0]=[str(Path(__file__).resolve().parent)]
import bond_word_cupcap_probe as D
from two_row_sparse import TwoRowSparse
import flint
q=D.q
for order,bonds in [("pn",[(0,1)]),("pnn",D.K3),("ppnn",D.K4["D+D pairing a"])]:
    n=3*len(order)
    dense=D.TwoRow(n); sp=TwoRowSparse(n,q)
    for var in ("over","under"):
        w=D.atom_word(order,bonds,var,"e")
        t=time.time(); a=dense.trace(w); t1=time.time()-t
        t=time.time(); b=sp.trace(w); t2=time.time()-t
        print(n,var,len(w),"dense %.2fs sparse %.2fs"%(t1,t2),"absdiff",(a-b).abs_upper().str(3,radius=False),"val",a.str(15,radius=False))
