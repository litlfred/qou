# check the h^4 bracket on the 3D oscillator: V=w^2 r^2/(4t), hw=w ; Z=(2sinh(bw/2))^-3
from mpmath import *
t,w,b=mpf(1)/2,mpf(1),mpf('.3')
V=lambda r:w**2*r*r/(4*t); V1=lambda r:w**2*r/(2*t); lp=3*w**2/(2*t)
I=lambda f:quad(lambda r:4*pi*r*r*f(r)*exp(-b*V(r)),[0,5,10,30])*(4*pi*t*b)**-1.5
z2=I(lambda r:-b**2*t*lp/12); z4=I(lambda r:b**4*t**2/1440*(12*lp**2-8*b*V1(r)**2*lp+b*b*V1(r)**4))
x=b*w; print(I(lambda r:1),x**-3,z2,-x**-1/8,z4, taylor(lambda y:(y/(2*sinh(y/2)) if y else 1)**3,0,4)[4]*x)
# L^2: sum l(l+1) for HO
lsq=lambda b:nsum(lambda n:exp(-b*(n+1.5))*sum(l*(l+1)*(2*l+1) for l in range(int(n)%2,int(n)+1,2)),[0,200])
ex=sum(exp(-b*(n+mpf(3)/2))*sum(l*(l+1)*(2*l+1) for l in range(n%2,n+1,2)) for n in range(400))
V2=w**2/(2*t)
q0=I(lambda r:r*r/(t*b)); q2=I(lambda r:b*(-r*r*V2/12-r*V1(r)/3)); print(ex,q0,q2,ex-q0-q2)
