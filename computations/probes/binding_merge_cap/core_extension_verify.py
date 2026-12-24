"""core_extension_verify.py — recheck the core-extension q0 passers with the corpus orthogonal-form path
(kct.sparse_word prefix, no nucleon blocks): merges, classical reading 3, and every reading-3 level character
at q0. Bean qou-brng. Nothing fitted; AME not read.
"""
import json, sys, re, time
sys.argv=['x','1','4']; sys.path[:0]=['.','../binding_ceiling_q0']
import binding_ceiling_q0_probe as b, mpmath as mp
from merge_cap_census import cyc_lengths, classical_fail_levels
print('TOL', b.TOL, 'dps', mp.mp.dps)
A,N=4,12
x=[(s+3*a,i) for a in range(A) for (s,i) in b.V(0)*3]
xs=b.corpus_letters(x)
pref={lam:b.base.kct.sparse_word(xs,list(lam)) for lam in b.base.two_row(N)}
for w in [json.loads(l)['word'] for l in open('core-extension-A4-x4-m8.jsonl') if json.loads(l)['pass_q0']]:
    gens=[int(t) for t in re.findall(r'V(\d+)',w)]
    K=[lt for s in gens for lt in b.V(s)]
    p=b.perm(x+K)
    d={}
    for lam,P in pref.items():
        Kc=b.base.kct.sparse_word(b.corpus_letters(K),list(lam))
        d[lam]=[mp.fsum(P[j].get(T,b.ZERO)*v for j,v in Kc[T].items()) for T in range(len(P))]
    lc=b.gga.level_chars(d,N,1)
    mn=min(lc.items(), key=lambda kv: kv[1])
    lc1=None
    print(w, 'merges',N-len(cyc_lengths(p)), 'classical_fail',classical_fail_levels(p), 'min char', mn[0], mp.nstr(mn[1],10), 'n cells',len(lc), 'n<0', sum(1 for v in lc.values() if v<0))
