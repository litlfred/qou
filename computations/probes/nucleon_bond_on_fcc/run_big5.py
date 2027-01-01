from five_b4 import *
T0=time.time()
def p(s,x): print(f"{s:34s} E/K={x[0]:9.4f} steps {x[1]} [{time.time()-T0:.0f}s]",flush=True)
p("A=4 B4 V=8 box (6, 6, 6)",run(6,4,8,.736,tol=1e-3)); p("A=4 B4 V=9 box (6, 6, 6)",run(6,4,9,.736,tol=1e-3))
p("A=5 B4 V=9 box (4, 5, 5)",run((4,5,5),5,9,.736,its=50,tol=5e-3))
p("A=5 B4 V=8 box (4, 4, 5)",run((4,4,5),5,8,.736,its=50,tol=5e-3))
p("A=5 B4 V=8 box (4, 5, 5)",run((4,5,5),5,8,.736,its=50,tol=5e-3))
