from mpmath import mp,mpf,log,exp,tanh,sinh,findroot
mp.dps=30
q=mpf('1.10997858275138'); lam=log(q); need=mpf('0.824946708')
X={'o=tanh(lam)':tanh(lam),'s=sinh(lam)':sinh(lam),'lam':lam,'t=2tanh(lam/2)':2*tanh(lam/2)}
def forms(x,k): return {'(1+x)^-k':(1+x)**-k,'1/(1+kx)':1/(1+k*x),'exp(-kx)':exp(-k*x),'(1-x)^k':(1-x)**k}
print('F_req',need)
for xn,x in X.items():
    print('==',xn,mp.nstr(x,8))
    for k in (1,2,3):
        for fn,F in forms(x,k).items():
            print(f'  k={k} {fn:9s} F={mp.nstr(F,7)} resid={mp.nstr((F/need-1)*100,3)}%')
    # implied k
    print('  implied k: (1+x)^-k',mp.nstr(-log(need)/log(1+x),6),' 1/(1+kx)',mp.nstr((1/need-1)/x,6),' exp(-kx)',mp.nstr(-log(need)/x,6),' (1-x)^k',mp.nstr(log(need)/log(1-x),6))
