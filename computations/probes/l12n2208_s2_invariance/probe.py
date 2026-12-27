import json, sympy as sp
import flat_probe
from _s2_reference import split
res = flat_probe.run('L12n2208', 3, want=3, drops_wanted=2)
cs = sorted({str(split(sp.sympify(x['S2']), 3)[1]) for x in res})
out = {'runs': res, 'sqrt-3_coefficients': cs, 'pass': len(cs) == 1}
json.dump(out, open('result.json', 'w'), indent=1)
print(json.dumps({k: out[k] for k in ('sqrt-3_coefficients', 'pass')}))
