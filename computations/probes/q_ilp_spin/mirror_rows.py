# exact: with the spin rows, the full list of rows is the same for a word and its mirror image (two nucleons)
import os, sys, random
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'q_ilp_exchange'))
from inserted_crossings import *
mir=lambda p: tuple(tuple((i,-e) for i,e in s) for s in p)
random.seed(1); R=Rep(fmpq(125,100)); ps=random.sample(list(words(2)),60)+random.sample(list(words(1)),8)
for p in ps:
    w,m=R.chars(p),R.chars(mir(p)); s=(-1)**sum(len(x) for x in p)
    assert w[4]==s*m[3] and m[4]==s*w[3]   # (2,2,2) is the conjugate of (3,3)
print('row (2,2,2) of a word = +- row (3,3) of its mirror, sign = parity of the length:',len(ps),'words')
