import sympy as sp
src=open(''+__import__('os').path.join(__import__('os').path.dirname(__file__),'pbw_base.py')+'').read()
src=src.replace("from fractions import Fraction as Fr\n","K_=sp.QQ.frac_field(sp.Symbol('q'))\nFr=lambda x: K_.convert(x)\n").replace("q=Fr(sys.argv[1]) if len(sys.argv)>1 else Fr(2)","q=K_.gens[0]")
exec(src)
def m(d):
    g=[[0,0,0],[0,0,0],[0,0,0]]
    for pos,t in d.items(): g[pos]=list(t)
    return {tuple(map(tuple,g)):Fr(1)}
def Om1(i): return add((1,m({i:(1,0,1)})),(c0*q,m({i:(0,1,0)})),(c0/q,m({i:(0,-1,0)})))
O1,O2,O3=Om1(0),Om1(1),Om1(2)
Et=add((1,m({0:(0,0,1),1:(0,1,0),2:(0,1,0)})),(1,m({1:(0,0,1),2:(0,1,0)})),(1,m({2:(0,0,1)})))
Ft=add((1,m({0:(1,0,0)})),(1,m({0:(0,-1,0),1:(1,0,0)})),(1,m({0:(0,-1,0),1:(0,-1,0),2:(1,0,0)})))
O = add((1,mul(Ft,Et)),(c0*q,m({0:(0,1,0),1:(0,1,0),2:(0,1,0)})),(c0/q,m({0:(0,-1,0),1:(0,-1,0),2:(0,-1,0)})))
s2=(q-1/q)**2; s1=q+1/q
c13=mul(O1,O3); c2T=mul(O2,O)
R1=add((1,X),(s2,mul(add((1,c13),(1,c2T)),A)),(-s1,mul(O1,O)),(-s1,mul(O2,O3)))
Y=add((1,mul(mul(B,B),A)),(-beta,mul(mul(B,A),B)),(1,mul(A,mul(B,B))),(rho,A))
R2=add((1,Y),(s2,mul(add((1,c13),(1,c2T)),B)),(-s1,mul(O3,O)),(-s1,mul(O1,O2)))
print('relation 1 residual terms:',len(R1),' relation 2 residual terms:',len(R2))
