"""Is the weak-vertex factor 1/(1+o) carried by the W word sigma^4 in B_2? (PREREGISTRATION.md)"""
import itertools, json, pathlib
import sympy as sp

q, z = sp.symbols('q z', positive=True)
qi = 1 / q
o = (q - qi) / (q + qi)
# H_2 is commutative; work in the eigenbasis: sigma -> (q, -qi) on (triplet, singlet)
sig = (q, -qi)
sinv = (qi, -q)
avg = tuple((a + b) / 2 for a, b in zip(sig, sinv))
yp = (z + qi) / (q + qi)
ym = 1 - yp
assert sp.simplify(q * yp - qi * ym - z) == 0

def tr(letters, zval, project=False):
    tp = sp.prod([{'s': sig[0], 'a': avg[0]}[L] for L in letters])
    ts = sp.prod([{'s': sig[1], 'a': avg[1]}[L] for L in letters])
    ypv, ymv = yp.subs(z, zval), ym.subs(z, zval)
    if project:
        ymv = 0
    return ypv * tp + ymv * ts

zD = q**3 / (q**2 + 1)
out = {'W_word': 'sigma0^4 in B_2', 'q0Anchor': 'independent', 'q0AnchorReason': 'purely symbolic in formal q; never reads q0', 'y_minus_at_zD': str(sp.factor(ym.subs(z, zD))),
       'y_minus_at_z_eq_q': str(sp.simplify(ym.subs(z, q)))}
base = ['s'] * 4
res = {}
for name, zval, proj in (('T1_zD', zD, False), ('T2_z_eq_q', q, False), ('T4_control_zD_triplet', zD, True)):
    rows = []
    for k in range(1, 5):
        for ch in itertools.combinations(range(4), k):
            wd = list(base)
            for i in ch: wd[i] = 'a'
            ratio = sp.simplify(tr(wd, zval, proj) / tr(base, zval, proj))
            hit = sp.simplify(ratio - (1 + o)**-k) == 0
            rows.append({'k': k, 'positions': list(ch), 'ratio': str(sp.factor(ratio)), 'exact_hit': bool(hit)})
        print(name, 'k =', k, 'ratio =', rows[-1]['ratio'], 'hit' if rows[-1]['exact_hit'] else 'miss')
    res[name] = {'all_hit': all(r['exact_hit'] for r in rows), 'rows': rows}
out['tests'] = res
eq = sp.together(tr(['a', 's', 's', 's'], z) / tr(base, z) - (1 + o)**-1)
sols = sp.solve(sp.numer(eq), z)
out['T3_solutions_for_z'] = [str(sp.simplify(s)) for s in sols]
print('T3 solutions for z:', out['T3_solutions_for_z'])
if not res['T4_control_zD_triplet']['all_hit']:
    out['verdict'] = 'STOP: control failed'
elif res['T1_zD']['all_hit']:
    out['verdict'] = 'CARRIED by the bare W word at z_D'
elif res['T2_z_eq_q']['all_hit']:
    out['verdict'] = 'EQUIVALENT to evaluating the W at z = q (triplet channel); not carried at z_D'
else:
    out['verdict'] = 'OTHER (see rows)'
print('verdict:', out['verdict'])
pathlib.Path(__file__).with_name('weak-vertex-on-w-word.witness.json').write_text(json.dumps(out, indent=1))
