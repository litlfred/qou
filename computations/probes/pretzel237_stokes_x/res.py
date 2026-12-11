"""Residue sums of the pretzel state integral with descendant insertions, after
aomega_m3_pretzel_residue_blocks_probe.numerics (validated there, gate N2)."""
import os as _os
HERE = _os.path.dirname(_os.path.abspath(__file__))
OUT = _os.environ.get('PRETZEL_OUT', HERE)

import sys
sys.path.insert(0, _os.path.dirname(HERE))
import mpmath as mp
import aomega_m3_pretzel_residue_blocks_probe as R

def qp_inf(a, Q):
    if abs(Q) > 1:
        return 1/qp_inf(a/Q, 1/Q)
    p = mp.mpf(1); t = a; k = 0
    while abs(t) > mp.mpf(10)**(-mp.mp.dps-3):
        p *= (1-t); t *= Q; k += 1
        if k > 20000: break
    return p
def qp_n(a, Q, n):
    p = mp.mpf(1)
    for k in range(n): p *= (1-a*Q**k)
    return p
fr = lambda f: mp.mpf(f.numerator)/f.denominator
def S_eval(spec, m, L, X):
    d = spec(m); Q = mp.exp(L)
    val = d["sign"]*mp.exp(fr(d["qexp"])*L)*X**d["Xexp"]
    for e, (co, xp) in d["prods"]:
        val *= qp_inf(mp.exp(fr(e)*L)*co*X**xp, Q)
    for n in d["fins"]:
        val /= qp_n(Q, Q, n)
    return val

class Pretzel:
    def __init__(self, b, u):
        self.b, self.u = b, u
        self.Lq = 2j*mp.pi*b**2; self.Lqti = 2j*mp.pi/b**2
        self.q = mp.exp(self.Lq); self.qt = mp.exp(-self.Lqti); self.cb = 1j*(b+1/b)/2
        self.X = mp.exp(mp.pi*b*u); self.Xt = mp.exp(mp.pi/b*u)
        tau = b**2
        # (q;q)_inf/(q~;q~)_inf = q^{-1/24} q~^{1/24} / sqrt(-i tau)  (eta modularity), valid for all tau off the real axis
        self.const = -(b/(2*mp.pi))*mp.exp(-2j*mp.pi*tau/24 - 2j*mp.pi/(24*tau))/mp.sqrt(-1j*tau)
        if mp.im(tau) > 0:
            c0 = -(b/(2*mp.pi))*qp_inf(self.q, self.q)/qp_inf(self.qt, self.qt)
            assert abs(c0/self.const - 1) < mp.mpf(10)**(-mp.mp.dps+5), (c0, self.const)
    def Phi(self, x):
        b = self.b
        return qp_inf(mp.exp(2*mp.pi*b*(x+self.cb)), self.q)/qp_inf(mp.exp(2*mp.pi/b*(x-self.cb)), self.qt)
    def pole(self, fam, m, n, e_=None, d_=None):
        """pole location x for family fam at lattice (m, n)."""
        b, cb, u = self.b, self.cb, self.u
        if fam == 1: return cb - u/2 + 1j*b*m + 1j*n/b
        if fam == 2: return cb + u/2 + 1j*b*m + 1j*n/b
        # 2x - cb = cb + i b M + i N / b
        return (2*cb + 1j*b*m + 1j*n/b)/2
    def family_terms(self, k, l, M=60):
        """list of the six bilinear terms (weight * q-side * q~-side) with insertion e^{2 pi (k b + l/b) x} at the poles."""
        b = self.b
        out = []
        for fam, spec, sh in ((1, R.spec_p_F1, self.u/2), (2, R.spec_p_F2, -self.u/2)):
            g = mp.exp(-2j*mp.pi*(sh-self.cb)**2)
            A = mp.mpf(0); B = mp.mpf(0)
            for m in range(M):
                t = S_eval(spec, m, self.Lq, self.X)*mp.exp(2*mp.pi*k*b*self.pole(fam, m, 0))
                A += t
                if m > 6 and abs(t) < mp.mpf(10)**(-mp.mp.dps-2): break
            for n in range(M):
                t = S_eval(spec, n, self.Lqti, self.Xt)*mp.exp(2*mp.pi*l/b*self.pole(fam, 0, n))
                B += t
                if n > 6 and abs(t) < mp.mpf(10)**(-mp.mp.dps-2): break
            out.append(g*A*B)
        g = mp.exp(-2j*mp.pi*self.cb**2)
        for e_ in (0, 1):
            for d_ in (0, 1):
                A = mp.mpf(0); B = mp.mpf(0)
                for mm in range(M):
                    t = S_eval(R.spec_p_F3(e_, d_), mm, self.Lq, self.X)*mp.exp(2*mp.pi*k*b*self.pole(3, 2*mm+e_, d_))
                    A += t
                    if mm > 6 and abs(t) < mp.mpf(10)**(-mp.mp.dps-2): break
                for nn in range(M):
                    t = S_eval(R.spec_p_F3(d_, e_), nn, self.Lqti, self.Xt)*mp.exp(2*mp.pi*l/b*self.pole(3, e_, 2*nn+d_))
                    B += t
                    if nn > 6 and abs(t) < mp.mpf(10)**(-mp.mp.dps-2): break
                out.append(g*mp.mpf(1)/2*(-1)**(e_*d_)*A*B)
        return [2j*mp.pi*self.const*t for t in out]
    def integral(self, k=0, l=0):
        b, cb, u = self.b, self.cb, self.u
        eps = float(mp.im(cb))*0.7
        f = lambda s: (self.Phi(s+1j*eps+u/2)*self.Phi(s+1j*eps-u/2)*self.Phi(2*(s+1j*eps)-cb)
                       * mp.exp(-2j*mp.pi*(s+1j*eps)**2)*mp.exp(2*mp.pi*(k*b+l/b)*(s+1j*eps)))
        return mp.quad(f, [-16, -8, -4, -2, -1, 0, 1, 2, 4, 8, 16])
if __name__ == "__main__":
    mp.mp.dps = 25
    P = Pretzel(mp.mpf('0.95')*mp.exp(1j*mp.pi/7), mp.mpf('0.13'))
    for (k, l) in ((0, 0), (1, 0), (0, 1)):
        I = P.integral(k, l); S = sum(P.family_terms(k, l))
        print(k, l, mp.nstr(I, 12), mp.nstr(S, 12), mp.nstr(abs(S/I-1), 3))

def components(P, KS, LS, M=60):
    """g[alpha], A[alpha][k] (q-side, insertion k), B[alpha][l] (q~-side, insertion l); term = 2 pi i const g A B."""
    b = P.b; out_g, A, B = [], {}, {}
    fams = [(1, R.spec_p_F1, R.spec_p_F1, P.u/2, None), (2, R.spec_p_F2, R.spec_p_F2, -P.u/2, None)]
    for e_ in (0, 1):
        for d_ in (0, 1):
            fams.append((3, R.spec_p_F3(e_, d_), R.spec_p_F3(d_, e_), 0, (e_, d_)))
    for a, (fam, sq, st, sh, ed) in enumerate(fams):
        if fam < 3:
            out_g.append(2j*mp.pi*P.const*mp.exp(-2j*mp.pi*(sh-P.cb)**2))
        else:
            out_g.append(2j*mp.pi*P.const*mp.exp(-2j*mp.pi*P.cb**2)*mp.mpf(1)/2*(-1)**(ed[0]*ed[1]))
        for k in KS:
            s = mp.mpf(0)
            for m in range(M):
                pl = P.pole(fam, m, 0) if fam < 3 else P.pole(3, 2*m+ed[0], ed[1])
                t = S_eval(sq, m, P.Lq, P.X)*mp.exp(2*mp.pi*k*b*pl)
                s += t
                if m > 6 and abs(t) < mp.mpf(10)**(-mp.mp.dps-2): break
            A[(a, k)] = s
        for l in LS:
            s = mp.mpf(0)
            for n in range(M):
                pl = P.pole(fam, 0, n) if fam < 3 else P.pole(3, ed[0], 2*n+ed[1])
                t = S_eval(st, n, P.Lqti, P.Xt)*mp.exp(2*mp.pi*l/b*pl)
                s += t
                if n > 6 and abs(t) < mp.mpf(10)**(-mp.mp.dps-2): break
            B[(a, l)] = s
    return out_g, A, B
