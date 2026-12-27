"""How many photon strands, each taken alone with strands 0-3, are linked to them? For the words that pass T-phys."""
import json
from collections import Counter

import numpy as np

from emitted_photon_word_probe import _HERE, N, P, QS, Rep, random, restrict, vertices
reps=[Rep(QS[0],N)]
vs=vertices(True); C=Counter(); ex={}
for f in ["main-1234","extended-56","further-7","mirrors-1234"]:
    for name in json.load(open(_HERE / f"isospin-split-{f}.witness.json"))["data"]["results"]["words with isospin 0 and 1 only"]:
        w=sum((vs[v] for v in name.split()),())
        n=0
        for j in (4,5,6):
            r5=restrict(w,{0,1,2,3,j}); left=restrict(w,{0,1,2,3})
            # strand j ends anywhere in 4-6, alone on the right in the 5-strand word
            x=np.array([[random.randrange(P)] for _ in range(128)],dtype=np.int64)
            n+= (reps[0].word(x,r5)!=reps[0].word(x,left)).any()
        k=(f[:4]=="mirr",int(n)); C[k]+=1; ex.setdefault(k,name)
print(C,ex)
