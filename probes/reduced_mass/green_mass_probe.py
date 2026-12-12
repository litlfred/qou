import mpmath as mp
mp.mp.dps = 40
for qs in ['1.1099785956427390466817', '1.5', '2']:
    q = mp.mpf(qs); a = q + 1/q; h = q - 1/q; g = a - 2
    out = []
    for x in (0, 1, 3):
        G = mp.quad(lambda t: mp.cos(x*t)/(a - 2*mp.cos(t)), [0, mp.pi/2, mp.pi]) / mp.pi
        out.append(mp.nstr(abs(G - q**(-x)/h), 3))
    S = mp.nsum(lambda x: q**(-x)/h, [1, mp.inf])*2 + 1/h
    print(qs, out, 'sumG*g-1:', mp.nstr(S*g - 1, 3), 'g-4sinh^2(ln q/2):', mp.nstr(g - 4*mp.sinh(mp.log(q)/2)**2, 3))
