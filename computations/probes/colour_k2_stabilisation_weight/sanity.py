from probe import *
q=F(2); u=F(5,3)
z=u*(q-1/q)/(u-1/u)
def tr_word(N,word):
    ys=weights(N,q,u); t=F(0)
    for lam,y in ys.items():
        irr=Irrep(lam,q); M=word_apply(irr,word,irr.ident()); t+=y*trace(M)
    return t
print("tr1",tr_word(4,[]))
print("markov+", tr_word(4,[1,2,3])/tr_word(3,[1,2]), z)
print("markov-", tr_word(4,[1,-2,-3])/tr_word(3,[1,-2]), 1/z if False else None)
print("trP", )
# braid relation check
irr=Irrep((2,1,1),q)
A=word_apply(irr,[1,2,1],irr.ident()); B=word_apply(irr,[2,1,2],irr.ident()); print("braid", A==B)
