import sympy as sp
q,t,S,T=sp.symbols('q t S T',positive=True)
b=q**2; c0=1/(q-1/q)**2
beta=q**2+q**-2; rho=((q+1/q)/(q-1/q))**2; s1=q+1/q; s2=(q-1/q)**2
th=lambda Sx: c0*(q*t**2/Sx + Sx/(q*t**2))
w=c0*(q*t+1/(q*t)); wT=c0*(q*t**3/T + T/(q*t**3)); W=w**2+w*wT
al=be=1/(q**2*t**2); ga=1/(b*T); de=T/(q**2*t**4); kap=c0*q*t**2
def An(Sx): return (1-al*b*Sx)*(1-al*be*b*Sx)*(1-be*de*b*Sx)*(1-ga*b*Sx)/((1-al*be*b*Sx**2)*(1-al*be*b**2*Sx**2))
def Cn(Sx): return b*(1-Sx)*(1-be*Sx)*(ga-al*be*Sx)*(de-al*Sx)/((1-al*be*Sx**2)*(1-al*be*b*Sx**2))
a_pred=lambda Sx: kap*(1+ga*de*b-An(Sx)-Cn(Sx))
x_pred=lambda Sx: kap**2*An(Sx/b)*Cn(Sx)
a_aw=lambda Sx: W*(s1-s2*th(Sx))/((2-beta)*th(Sx)**2+rho)
print('diagonal entries match:', sp.simplify(sp.together(a_pred(S)-a_aw(S)))==0, flush=True)
lhs=x_pred(S*b)*(2*th(S)-beta*th(S*b))
rhs=s1*W - s2*W*a_aw(S) - rho*th(S) - a_aw(S)**2*(2-beta)*th(S) - x_pred(S)*(2*th(S)-beta*th(S/b))
print('off-diagonal recursion matches:', sp.simplify(sp.together(lhs-rhs))==0, flush=True)
print('x_0 = 0:', sp.simplify(x_pred(sp.Integer(1)))==0)
