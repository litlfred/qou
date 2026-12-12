import mpmath as mp
mp.mp.dps = 50
def run(q):
    q = mp.mpf(q)
    br2 = q + 1/q
    om = lambda th: mp.sqrt(br2 - 2*mp.cos(th))
    # analytic second derivative at 0 via high-precision numerical differentiation from the right
    d2 = mp.diff(om, mp.mpf('1e-20'), 2)  # theta=0 is a regular point for q>1; use tiny offset
    mstar = 1/d2
    g = br2 - 2
    return mstar, mp.sqrt(g), mp.sqrt(q) - 1/mp.sqrt(q), mstar**2 - g
for q in ['1.01', '1.1099785956427390466817', '1.5', '2']:
    ms, sg, hh, d = run(q)
    print(q, mp.nstr(ms, 20), mp.nstr(sg, 20), mp.nstr(hh, 20), mp.nstr(abs(d)/mp.sqrt(1), 5))
