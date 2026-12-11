import sys; sys.path.insert(0,'.')
from hecke_exact import *
R=Rep(4)
one=R.evaluate([])[0]; print('tr1',one)
z=R.evaluate([P(0)])[0]; print('zD',factor(z.as_expr()))
# braid, inverse, Markov
w1=R.evaluate([P(0),P(1),P(0),P(2)])[0]; w2=R.evaluate([P(1),P(0),P(1),P(2)])[0]; print('braid', w1==w2)
print('inv', R.evaluate([P(1),I(1)])[0]==1)
a=[P(0),I(1),P(0),P(0),I(1)]
print('markov', R.evaluate(a+[P(2)])[0]==z*R.evaluate(a)[0])
# full braid relation check on matrices via several random words
import random
for _ in range(5):
    w=[random.choice([P,I])(random.randrange(3)) for _ in range(6)]
    t1=R.evaluate(w+[P(0),P(1),P(0)])[0]; t2=R.evaluate(w+[P(1),P(0),P(1)])[0]
    t3=R.evaluate(w+[P(0),P(2)])[0]; t4=R.evaluate(w+[P(2),P(0)])[0]
    print('rel',t1==t2,t3==t4)
