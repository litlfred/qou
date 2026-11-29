import sys; sys.path.insert(0,'.')
from hecke_exact import *
from sympy import factor, symbols
R=Rep(6); F=V(0)*3+V(3)*3
for name,w in {'B10':V(1)+V(2)*2+V(1)+V(2)*2,'B10rev':V(2)*2+V(1)+V(2)*2+V(1)}.items():
    tr,chi=R.evaluate(F+w)
    print(name,'(3,3)@6:',factor(chi[6][3].as_expr()))
    print(name,'(3,2)@5:',factor(chi[5][2].as_expr()))
