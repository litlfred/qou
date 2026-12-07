"""4He with the cup-cap bond on the quark-disjoint Tait route (each quark strand carries one bond).

Same strand pairs as light_nuclei_t3.rs tait_pairs; transport a strand to the partner and apply e = q - sigma.
Result: bare and vvvv give exactly 6 ln[2]_q; ppnn 5.90 / 5.99. Compare the K4 route that puts three
bonds on one quark strand: 3.53 / 4.42 ln[2]_q.
"""
import sys; sys.path.insert(0, __import__('os').path.dirname(__file__))
import flint, bond_word_cupcap_probe as B
flint.ctx.prec = 200
two=B.q+1/B.q
TAIT=[(1,2,3),(2,5,6),(2,1,7),(3,8,9),(3,4,10),(3,0,11)]
def tbond(a,b,var):
    over=var=="over"; gs=list(range(a,b-1))
    return [("S" if over else "I",g) for g in gs]+[("E",b-1)]+[("I" if over else "S",g) for g in reversed(gs)]
def word(var,cells,cell="v",bonded=True):
    after=[[] for _ in range(4)]
    if bonded:
        for blk,a,b in TAIT: after[blk]+=tbond(a,b,var)
    w=[]
    for k in range(4):
        if cells: w+={"v":B.v3_at,"p":B.proton,"n":B.neutron}[cell[k]](3*k)
        w+=after[k]
    return w
rep=B.TwoRow(12)
for cells,order in ((False,"vvvv"),(True,"vvvv"),(True,"ppnn")):
    f=rep.trace(word("over",cells,order,False))
    for var in ("over","under"):
        r=rep.trace(word(var,cells,order))/f
        L=-r.log()
        print(order if cells else "bare",var,"L/ln[2]=",B.fmt(L/two.log(),10),"B_tower=",B.fmt(B.E0T*L,8),"MeV",flush=True)
