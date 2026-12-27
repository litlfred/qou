"""Run arm_4 of the scored pipeline unchanged and write its binding terms for each nucleus.

Usage: dump_arm_terms.py OUT.json   (about a minute; needs python-flint, mpmath, numpy).
Term order: volume, surface, symmetry, shell + deformation, octupole, pairing, Pauli blocking,
Coulomb, then the spherical shell term, theta_2 squared and the deformation gain.
"""
import json
import sys
import types
from pathlib import Path

ROOT=Path(__file__).resolve().parents[3]
P=str(ROOT/'computations/nuclear/lipkin_nogami_shared_core_qbeta_qalpha_probe.py')
s=open(P).read()
# only arm_4
i=s.index('        ("arm_0_w8a5'); j=s.index('        ("arm_4_combined'); s=s[:i]+s[j:]
k=s.index('        ("arm_5_combined'); k2=s.index('\n',k)+1; s=s[:k]+s[k2:]
a='            bmap[(zi, ni)] = (\n                am * a_vol_tfcg'
assert a in s
s=s.replace(a,'            __T[(zi,ni)]=[float(x) for x in (am*a_vol_tfcg,-a_surf_tfcg*(am**(two/three)),e_sym_val,tot_def_sh,b_oct_v,dpair,-pauli_blk,-ec_val,sh_sph,th2_sq,db_def)]\n'+a)
a='        rels_2548: list[mp.mpf] = []'
assert s.count(a)==1
s=s.replace(a,'''        __json.dump({"av":float(a_vol_tfcg),"as":float(a_surf_tfcg),"akin":float(a_kin_fcc),"kss":float(kappa_ss),"wtet":float(w_tet),"etd":float(e_td_mev),
  "terms":[[z,n]+t for (z,n),t in __T.items()],
  "b":[[z,n,float(b),float(bmap[(z,n)])] for z,n,_a,_l,b,_m,_i in nuclides_2548],
  "qa":[[z,n,float(q),float(eval_q_alpha_neutral(z,n))] for z,n,_a,_l,q in emitters_1051],
  "qb":[[z,n,float(q),float(eval_q_beta_neutral(z,n)),float(eval_q_beta_two_mass_sub(z,n))] for z,n,_a,_l,q,_i in beta_1013]},open(__OUT,"w"))
        raise SystemExit(0)
'''+a)
for d in('','computations','computations/nuclear'): sys.path.insert(0,str(ROOT/d))
m=types.ModuleType('diagm'); m.__file__=P; m.__dict__['__T']={}; m.__dict__['__json']=json; m.__dict__['__OUT']=sys.argv[1]; sys.modules['diagm']=m
exec(compile(s,P,'exec'),m.__dict__)
m.main()
