"""Exact check of the triplet-channel premise on the scored word V^3 (see PREREGISTRATION.md)."""
import itertools, json, pathlib
import sympy as sp
from qou_substrate.witness import q0_stamped  # q0Anchor stamp (qou-3f7a)

q = sp.symbols('q', positive=True)
qi = 1 / q
z = q**3 / (q**2 + 1)
o = (q - qi) / (q + qi)

# Weight-space matrices of V^{(x)3} (NucleonWeightSpaceTraces.lean), sigma eigenvalues q, -qi
hq = q - qi
A1 = sp.Matrix([[q,0,0],[0,0,1],[0,1,hq]]); A2 = sp.Matrix([[0,1,0],[1,hq,0],[0,0,q]])
B1 = sp.Matrix([[0,1,0],[1,hq,0],[0,0,q]]); B2 = sp.Matrix([[q,0,0],[0,0,1],[0,1,hq]])
reps = {'p': (A1, A2), 'n': (B1, B2)}
for k,(X1,X2) in reps.items():
    assert sp.simplify(X1*X2*X1 - X2*X1*X2) == sp.zeros(3,3), k
    for M in (X1,X2):
        assert sp.simplify((M - q*sp.eye(3))*(M + qi*sp.eye(3))) == sp.zeros(3,3)
def mat(k, letters):
    A, B = reps[k]
    M = sp.eye(3)
    for L in letters:
        if L == 's0': M = M * A
        elif L == 's1': M = M * B
        elif L == 's0i': M = M * A.inv()
        elif L == 's1i': M = M * B.inv()
        elif L == 'a0': M = M * (A + A.inv()) / 2
        elif L == 'a1': M = M * (B + B.inv()) / 2
    return M
qd2 = q + qi
def trM(letters, Y=None):
    return sp.simplify((qi*sp.trace(mat('n', letters)) - q*sp.trace(mat('p', letters))) / qd2**3)
Y = {}
P = q**12 - 3*q**10 + 3*q**8 - 5*q**6 + 3*q**4 - 3*q**2 + 1
eps = (q**2 - 1) * P / (q**4 * (q**2 + 1)**3)
V3 = ['s0', 's1i'] * 3
t = trM(V3, Y)
cal = sp.simplify(t / eps)
out = {'functional': 'epsFlavourV3 weight split', 'trM_V3': str(sp.factor(t)),
       'calibration_ratio_trM_over_eps': str(cal)}
print('calibration tr_M(V^3)/eps =', cal)
target = sp.simplify((1 + o)**-2)
target1 = sp.simplify((1 + o)**-1)
if cal not in (1, -1):
    out['verdict'] = 'STOP: calibration failed'
else:
    pos = [0, 2, 4]; neg = [1, 3, 5]
    res = []
    for label, idxs, rep in (('pos', pos, 'a0'), ('neg', neg, 'a1')):
        for r in (1, 2):
            for ch in itertools.combinations(idxs, r):
                wd = list(V3)
                for i in ch: wd[i] = rep
                ratio = sp.simplify(trM(wd, Y) / t)
                tgt = target if r == 2 else target1
                hit = sp.simplify(ratio - tgt) == 0
                val = sp.N(ratio.subs(q, sp.Rational('1.10997858275138')), 15)
                res.append({'replaced': label, 'positions': list(ch), 'ratio': str(sp.factor(ratio)),
                            'ratio_at_q0': str(val), 'exact_target_hit': bool(hit) and label == 'pos'})
                print(label, ch, 'ratio =', sp.factor(ratio), '~', val, 'hit' if hit else '')
    out['replacements'] = res
    out['target_k2_at_q0'] = str(sp.N(target.subs(q, sp.Rational('1.10997858275138')), 15))
    out['verdict'] = ('REALISED' if any(r['exact_target_hit'] and len(r['positions']) == 2 for r in res)
                      else 'NOT REALISED')
print('verdict:', out['verdict'])
from qou_substrate.witness import WitnessBuilder as _WB
_payload = q0_stamped(out, "proton")
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="sympy", q0_anchor="proton")
pathlib.Path(__file__).with_name("weak-vertex-triplet-channel.witness.json").write_text(json.dumps(_payload, indent=1))
