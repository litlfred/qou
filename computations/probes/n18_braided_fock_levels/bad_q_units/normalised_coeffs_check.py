# Checks, as identities of rational functions in independent symbols b, T = b^N, Y = b^y, Xx = b^x,
# that the normalised coefficients used in MathlibExt.QRacahLeads equal C/A and (A + C + mu)/A of the
# q-Racah recurrence at alpha = beta = gamma = delta = b^(-N), with M = b^m = T/(b Y) (m = N - 1 - y).
import sympy as sp
b,T,Y,Xx=sp.symbols('b T Y Xx')
al=1/T
A=(1-al*Y*b)*(1-al**2*Y*b)*(1-al**2*Y*b)*(1-al*Y*b)/((1-al**2*Y**2*b)*(1-al**2*Y**2*b**2))
C=b*(1-Y)*(1-al*Y)*(al-al**2*Y)*(al-al*Y)/((1-al**2*Y**2)*(1-al**2*Y**2*b))
mu=-(1-1/Xx)*(1-al**2*Xx*b)
M=T/(b*Y)
W=(1-M**2*b)*(1-M**2)/((1-M)**2*(1-M*T)**2)
cc=M**2*b*(1-Y)**2*(1-M*b)**2*(1-M**2)/((1-M**2*b**2)*(1-M)**2*(1-M*T)**2)
PP=1+cc-(1-Xx-T**2/(b*Xx)+T**2/b)*W
print('C/A:',sp.cancel(C/A-cc)); print('(A+C+mu)/A:',sp.cancel((A+C+mu)/A-PP))
