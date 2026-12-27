from mpmath import mp, mpf, sqrt
mp.dps=50
from qou_substrate.constants import q_at  # proton-pinned q0 at full precision (reference-literal ratchet)
q=q_at(mp.dps); base=mpf('-0.45583')
arms={'O1 1/2':base*2,'O2 [2]_q':base*(q+1/q),'O3 sqrt3':base*sqrt(3)}
band=[mpf('-0.58'),mpf('-1.00'),mpf('-1.30')]
for k,v in arms.items(): print(k,mp.nstr(v,6),'inside band' if band[2]<=v<=band[0] else 'outside')
