import sympy as sp
from fractions import Fraction


def dec(r, n=10):
    """Display an exact rational to n significant digits (integer arithmetic, display only)."""
    r = Fraction(r)
    if r == 0:
        return '0'
    sign = '-' if r < 0 else ''
    r = abs(r)
    e = 0
    while r >= 10:
        r /= 10; e += 1
    while r < 1:
        r *= 10; e -= 1
    m = round(r * 10 ** (n - 1))
    if m == 10 ** n:
        m //= 10; e += 1
    digits = str(m)
    if e >= 0:
        whole, frac = digits[:e + 1].ljust(e + 1, '0'), digits[e + 1:]
        return sign + whole + ('.' + frac if frac else '')
    return sign + '0.' + '0' * (-e - 1) + digits


q = sp.symbols('q', positive=True); h = q-1/q
qn = lambda n: (q**n-q**-n)/(q-1/q)
o = (q-1/q)/(q+1/q)
F = lambda N: qn(N+1)/((N+1)*q**N)
res = {}
# S4: q-antisymmetriser kills e1e1 ; singlet only
R = sp.Matrix([[q,0,0,0],[0,0,1,0],[0,1,q-1/q,0],[0,0,0,q]])
Pas = (R-q*sp.eye(4))/(-1/q-q)
e11 = sp.Matrix([1,0,0,0])
res['S4_antisym_kills_e1e1'] = sp.simplify(Pas*e11)==sp.zeros(4,1)
res['S4_antisym_rank'] = Pas.rank()
res['S1_exact'] = sp.simplify(F(2) - (1+o)**-2*4*qn(3)/(3*qn(2)**2))==0
res['S2_F1'] = sp.simplify(F(1)-1/(1+o))==0
t=sp.symbols('t'); # q = e^t
ser = lambda e: sp.series(sp.simplify(e.subs(q,sp.exp(t))),t,0,5).removeO()
res['F2_series_t'] = str(ser(F(2)))
res['A_series_t'] = str(ser((1+o)**-2))
res['correction_series_t'] = str(ser(4*qn(3)/(3*qn(2)**2)))
c3 = sp.simplify(F(3)/(F(1)*F(2)))
res['c3_exact'] = str(sp.factor(c3)); res['c3_series_t'] = str(ser(c3))
res['F1F1_vs_F2'] = str(ser(F(2)/F(1)**2))
# numerics at the proton pin
# exact rational inputs: the proton pin as written, and the comparison value (measured-side)
q0 = sp.Rational('1.1099785827513808'); Freq = Fraction('0.824946708')
def val(e):
    v = sp.Rational(sp.simplify(e.subs(q, q0)))  # every candidate is rational in q: exact
    return Fraction(int(v.p), int(v.q))
oo = val(o)
cands = {
 'A (1+o)^-2': val((1+o)**-2), 'C (1+o^2)/(1+o)^2': val((1+o**2)/(1+o)**2), 'B F_2=[3]/(3q^2)': val(F(2)),
 'decoy F_1': val(F(1)), 'decoy F_3': val(F(3)), 'decoy F_4': val(F(4)),
 'decoy B left twin (q->1/q)': val(F(2).subs(q,1/q)),
 'decoy [3]/(2q^2)': val(qn(3)/(2*q**2)), 'decoy [3]/(4q^2)': val(qn(3)/(4*q**2)),
 'decoy F_2^(1/2)^2 = F_2^... F_2^2': val(F(2)**2)}
res['q0_check_o'] = dec(oo, 30)
res['cands'] = {k:{'value':dec(v,10),'rel_off_Freq_pct':dec((v/Freq-1)*100,6),'hit_0.1pct':bool(abs(v/Freq-1)<Fraction(1,1000))} for k,v in cands.items()}
res['selection_count_examined'] = len(cands)
import json; print(json.dumps(res,indent=1)); json.dump(res,open('probe_q_antisym_out.json','w'),indent=1)
