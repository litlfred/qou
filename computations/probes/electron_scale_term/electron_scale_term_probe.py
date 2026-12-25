"""Probe: electron-scale additive term and backups for the muon/proton pin split.

Preregistration: docs/audits/2026-12-06-electron-scale-term-and-backups.md section 2
(committed BEFORE the candidate run; `--targets` prints only the three targets and
the scales, no candidate value).
Exact H_3(q) (T_i^2 = h T_i + 1, h = q - 1/q) with sympy; numbers at 70 dps mpmath in
`mp.workdps` contexts. Closed forms only: the muon pin is q = 1/(1 - sqrt(Vol/r_mu)).
The proton pin enters as a stored input (the 50-digit witness pin), checked by
evaluating the proton relation at it, never solved for here.
No float64 arithmetic, no root finding, no fit. Emits no witness; no number moves.
"""
import sys
from itertools import permutations
import sympy as sp
import mpmath as mpm
from qou_substrate.precision import set_compute_dps
from qou_substrate.codata import value_str as _codata_value  # CODATA 2022 table (bean qou-q5pf)

q, z = sp.symbols('q z', positive=True)
h = q - 1/q
S3 = [tuple(p) for p in permutations(range(3))]
def _s(i):
    p = list(range(3)); p[i], p[i+1] = p[i+1], p[i]; return tuple(p)
def _comp(a, b): return tuple(a[b[k]] for k in range(3))
def _len(p): return sum(1 for i in range(3) for j in range(i+1, 3) if p[i] > p[j])
def _mulT(x, i):
    out = {}; si = _s(i)
    for w, c in x.items():
        ws = _comp(w, si)
        if _len(ws) > _len(w):
            out[ws] = out.get(ws, 0) + c
        else:
            out[ws] = out.get(ws, 0) + c
            out[w] = out.get(w, 0) + c*h
    return {k: sp.simplify(v) for k, v in out.items() if sp.simplify(v) != 0}
def _word(letters):
    x = {tuple(range(3)): sp.Integer(1)}
    for i, e in letters:
        if e == 1:
            x = _mulT(x, i)
        else:
            y = _mulT(x, i)
            for k, v in x.items(): y[k] = y.get(k, 0) - h*v
            x = {k: sp.simplify(v) for k, v in y.items() if sp.simplify(v) != 0}
    return x
def _trw(p):
    L = _len(p)
    if L == 0: return sp.Integer(1)
    if L == 1: return z
    if L == 2: return z**2
    return z*(h*z + 1)
def _tr(x): return sp.simplify(sum(c*_trw(w) for w, c in x.items()))

zD = q**3/(q**2 + 1)
qf3 = (q**2 + 1 + q**-2)*(q + 1/q)
def _F(letters): return sp.cancel(sp.simplify(_tr(_word(letters)).subs(z, zD)*qf3/q**3))
FBOR = _F([(0, 1), (1, -1)]*3)      # Borromean core (sigma0 sigma1^-1)^3
FE = _F([(0, 1), (1, 1), (0, 1)])   # electron word sigma0 sigma1 sigma0
fBor = sp.lambdify(q, FBOR, 'mpmath'); fE = sp.lambdify(q, FE, 'mpmath')
FBOR1 = sp.cancel(FBOR).subs(q, 1); FE1 = sp.cancel(FE).subs(q, 1)

R_MU = '206.7682827'          # CODATA 2022 m_mu/m_e (input)
R_P = _codata_value("proton-electron mass ratio")        # CODATA 2022 m_p/m_e (input)
Q_P = '1.1099785827513808075916690956107688798744991218736'  # proton pin, computations/m-p-substrate-identity-50dps.witness.json q0Value (input)
# mpf constants are built by these functions, called only after main() has raised the
# working precision (a module-level mpf literal would be rounded at the import-time default).
def _tol():
    return mpm.mpf('0.10')         # preregistered: ~ sigma(m_mu/m_e) / split

def _coefs():
    return [mpm.mpf(1)/12, mpm.mpf(1)/6, mpm.mpf(1)/4, mpm.mpf(1)/3, mpm.mpf(1)/2,
            mpm.mpf(1), mpm.mpf(2), mpm.mpf(3), mpm.mpf(4), mpm.mpf(6), mpm.mpf(12)]
CLAB = ['1/12', '1/6', '1/4', '1/3', '1/2', '1', '2', '3', '4', '6', '12']

def scales(qq):
    hb = 1 - 1/qq; hh = qq - 1/qq
    b = mpm.sqrt((hh**2 + 3)/(hh**2 + 4)); u = b*hb**2
    return hb, hh, b, u

def qint(n, qq): return sum(qq**(n - 1 - 2*k) for k in range(n))

def targets():
    Vol = 2*mpm.clsin(2, mpm.pi/3)
    rmu = mpm.mpf(R_MU); rp = mpm.mpf(R_P)
    qm = 1/(1 - mpm.sqrt(Vol/rmu)); qp = mpm.mpf(Q_P)
    T = 2*Vol/(1 - 1/qm)**2*fBor(qm)
    c_req = T - rp
    dA = 12 - c_req
    rpred_p = Vol/(1 - 1/qp)**2
    eB = rmu/rpred_p - 1
    dC = (qp - qm)/qm
    chk = 2*Vol/(1 - 1/qp)**2*fBor(qp) - 12 - rp   # proton relation at stored pin
    return dict(Vol=Vol, qm=qm, qp=qp, T=T, c_req=c_req, A=dA, B=eB, C=dC, chk=chk)

def candidates(qq):
    hb, hh, b, u = scales(qq)
    out = []
    coefs = _coefs()
    bases = {'hbar': hb, 'h': hh, 'u': u}
    for nm, x in bases.items():
        for k in range(1, 9):
            for cl, c in zip(CLAB, coefs):
                out.append((f"{cl}*{nm}^{k}", c*x**k, 'monomial'))
    Fe3 = fE(qq) - 3; Fb = fBor(qq) - mpm.mpf(sp.N(FBOR1, 40))
    st = {'Fe-3': Fe3, 'FBor-FBor(1)': Fb, '[2]-2': qint(2, qq) - 2,
          '[3]-3': qint(3, qq) - 3, '[4]-4': qint(4, qq) - 4}
    for nm, x in st.items():
        for p in (1, 2):
            for cl, c in zip(CLAB, coefs):
                out.append((f"{cl}*({nm})^{p}", c*x**p, 'structural'))
    return out

def ladder(qq):
    hb, hh, b, u = scales(qq)
    return [("|c2| u^2 (c2=-1)", u**2, 'ladder'),
            ("|c5| u^5 (c5=-(b^2+1/2))", (b**2 + mpm.mpf(1)/2)*u**5, 'ladder')]

def hits(val, target):
    r = abs(val)/abs(target)
    return r

def main():
    set_compute_dps(70)   # entry-point precision; nothing is set at import
    with mpm.workdps(70):
        TOL = _tol()
        t = targets()
        hb, hh, b, u = scales(t['qm'])
        print("q_mu =", mpm.nstr(t['qm'], 25)); print("q_p  =", mpm.nstr(t['qp'], 20))
        print("F_Bor(1) =", FBOR1, " F_e(1) =", FE1)
        print("hbar, h, b, u =", [mpm.nstr(x, 10) for x in (hb, hh, b, u)])
        print("proton relation residual at stored q_p (m_e units) =", mpm.nstr(t['chk'], 6))
        print("c_req = T - r_p =", mpm.nstr(t['c_req'], 15))
        print("TARGET A  Delta_A (m_e units, add to m_p)  =", mpm.nstr(t['A'], 10))
        print("TARGET B  eps_B (rel. factor on Vol/hbar^2) =", mpm.nstr(t['B'], 10))
        print("TARGET C  dq/q (q_p - q_mu)/q_mu           =", mpm.nstr(t['C'], 10))
        if '--targets' in sys.argv: return
        cands = candidates(t['qm']); cl = ladder(t['qm'])
        full = {'A': cands, 'B': cands, 'C': cands + cl}
        for tag in 'ABC':
            tv = t[tag]; lst = full[tag]
            near = [(abs(v)/abs(tv), n, v, k) for n, v, k in lst]
            hit = [x for x in near if abs(x[0] - 1) <= TOL]
            ori = [x for x in near if mpm.mpf(1)/2 <= x[0] <= 2]
            # decoy null: same family vs target * 1.37^j
            dec = []
            for j in list(range(-8, 0)) + list(range(1, 9)):
                tt = abs(tv)*mpm.mpf('1.37')**j
                dec.append(sum(1 for n, v, k in lst if abs(abs(v)/tt - 1) <= TOL))
            print(f"\n== TARGET {tag}: trials={len(lst)}  within-2x={len(ori)}  HITS(+-10%)={len(hit)}"
                  f"  decoy null mean={mpm.nstr(mpm.mpf(sum(dec))/len(dec), 4)} (decoys {dec})")
            for r, n, v, k in sorted(hit, key=lambda x: abs(x[0]-1)):
                print(f"   HIT {n:32s} ratio={mpm.nstr(r, 6)} sign={'+' if v > 0 else '-'} [{k}]")
            if not hit:
                for r, n, v, k in sorted(ori, key=lambda x: abs(mpm.log(x[0])))[:5]:
                    print(f"   near(2x) {n:30s} ratio={mpm.nstr(r, 6)} [{k}]")
        # direct readings requested in task
        qq = t['qm']
        print("\ndirect: 12-4F_e(q0) =", mpm.nstr(12 - 4*fE(qq), 10), "  6-2F_e(q0) =", mpm.nstr(6 - 2*fE(qq), 10),
              "  F_e(q0)-3 =", mpm.nstr(fE(qq) - 3, 10), "  h^5, h^6 =", mpm.nstr(hh**5, 6), mpm.nstr(hh**6, 6))

if __name__ == '__main__':
    main()
