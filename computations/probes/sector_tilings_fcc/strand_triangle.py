from mpmath import *
# triangle: 2cos(theta)=1+h^2 ; side: tanh(l/2)=h (real), tan(l/2)=|h| (unit circle)
def tri(h2):
    th=acos((1+mpf(h2))/2); 
    c=cos(th)/(1-cos(th))   # equilateral triangle: cosh(side)=cos th/(1-cos th)
    return degrees(th),c,(1+mpf(h2))/(1-mpf(h2))
for n,h2 in [('pi/4',-2),('pi/6',-1),('pi/10',-(2*sin(pi/10))**2),('1',0),('{3,7}',2*cos(2*pi/7)-1),('{3,8}',sqrt(2)-1),('{3,10}',2*cos(pi/5)-1),('gold',1)]:
    if h2==1: print(n,'theta 0, ideal'); continue
    t,a,b=tri(h2);print(n,'h2',nstr(h2,6),'angle',nstr(t,8),'round a point',nstr(360/t,6),'cosh side',nstr(a,8),nstr(b,8))
print('non-discrete below h2 =',2*cos(13*pi/42)-1)
