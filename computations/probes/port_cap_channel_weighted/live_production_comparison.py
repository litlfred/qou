import sys, json
sys.path.insert(0, 'probes/port_cap_channel_weighted')
import mpmath as mp
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps()
from q_parameter import q_at
from codata_constants import M_E_MEV, M_P_MEV_VALIDATION
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator
from coulomb_energy import coulomb_energy_mev
from ame_2020_binding_energies import _binding_mev_exact
w = json.load(open('probes/port_cap_channel_weighted/classical-arms.witness.json'))
ev = TetrahedralSimplicialEvaluator(q_at(60), mp.mpf(str(M_E_MEV)), mp.mpf(str(M_P_MEV_VALIDATION)), max_a=240)
a = ev.b_pair_mev; b = a*ev.w_like_ratio
for r in w['rows']:
    Z,N=r['Z'],r['N'];A=Z+N
    comp=ev.complex_for_a(A); pp,npf=comp['p_pref'],comp['n_pref'];zl=min(Z,N)
    is_p=[False]*A
    for i in (pp[:zl] if zl<=len(pp) else pp+npf[:zl-len(pp)]): is_p[i]=True
    eunc=mp.fsum(a if is_p[u]!=is_p[v] else b for u,v,_ in comp['edge_caps'])
    budget=ev.strong_contact_budget_mev(Z,N); EC=mp.mpf(coulomb_energy_mev(Z,A))
    ame=mp.mpf(str(_binding_mev_exact(Z,A)))
    prod=budget-EC; lp=budget-eunc/2+mp.mpf(r['LP'])-EC
    print(r['nuclide'], 'prod_preshell', mp.nstr(100*(prod/ame-1),4), 'LP_preshell', mp.nstr(100*(lp/ame-1),4), 'half_eunc', mp.nstr(eunc/2,6), 'LP', r['LP'][:8])
