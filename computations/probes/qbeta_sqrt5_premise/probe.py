"""Premise test for the needed Q_beta multiplier = sqrt(5)? See PREREGISTRATION.md (bars fixed before the run)."""
from qou_substrate.witness import _mpf_strict_json_default
import json, sys, pathlib
HERE = pathlib.Path(__file__).resolve().parent
COMP = HERE.parents[1]
sys.path.insert(0, str(COMP)); sys.path.insert(0, str(COMP / 'qbeta'))
from qou_substrate.precision import set_compute_dps
import mpmath as mp
set_compute_dps(40)
import derived_masses as d
import qbeta_e0 as e0

me = d.M_E_MEV
q0 = d._q_0()
mp_ = mp.mpf
TARGET = mp_('0.78233343')               # corpus comparison value (as in the flag probe)
S5 = mp.sqrt(5)
fl = lambda x: mp.nstr(x, 12)   # strings, never float64

def eps(q, kind):
    if kind == 'markov': return abs(d.eps_flavour_v3(q))
    return abs(d.eps_flavour_v3_per_state(q))

def E0(q, kind):
    return {'canonical': lambda: e0.canonical(q=q, m_e=me),
            'class_unit': lambda: e0.class_unit(q=q, m_e=me),
            'order_zero': lambda: e0.order_zero_scaled(me, q),
            'tower_summed': lambda: e0.tower_summed(q=q, m_e=me),
            'electron_log': lambda: e0.electron_log_unit(q=q, m_e=me)}[kind]()

def M(q, ek='canonical', pk='markov', target=TARGET):
    return target / (E0(q, ek) * eps(q, pk))

out = {}
Mc = M(q0)
out['M_canonical_markov'] = str(Mc)
out['M_minus_sqrt5'] = str(Mc - S5)
out['rel_gap'] = fl((Mc - S5) / S5)

# T1 uncertainty: target = (m_n - m_p) - m_e; corpus value 0.78233343 vs CODATA-2022 recomputation, sigma(m_n-m_p)=5e-8 MeV
dmnp_2022, sig = mp_('1.29333251'), mp_('5e-8')
me22 = mp_('0.51099895069')
Q22 = dmnp_2022 - me22
q_muon = d._q_0_muon()
out['T1'] = {}
for name, tgt in (('corpus_target', TARGET), ('codata2022_target', Q22)):
    out['T1'][name] = dict(target=str(tgt), M=str(M(q0, target=tgt)), rel_gap_to_sqrt5=fl((M(q0, target=tgt) - S5) / S5))
sigM_rel = sig / Q22
spread_target = abs(M(q0, target=Q22) - Mc) / Mc    # corpus vs CODATA-2022 target difference
dq = abs(q_muon - q0)
Mmu = M(q_muon)
sigma_M_rel = mp.sqrt(sigM_rel**2)                  # target uncertainty only; pin handled separately
out['T1'].update(sigma_M_rel_target=fl(sigM_rel), target_version_spread_rel=fl(spread_target),
                 pin_spread_rel_M=fl(abs(Mmu - Mc) / Mc), q_muon_minus_q0=str(q_muon - q0))
gap = abs(Mc - S5) / S5
gos = gap / (sigM_rel + spread_target + abs(Mmu - Mc) / Mc)
out['T1']['gap_over_sigma'] = fl(gos)
out['T1']['PASS'] = bool(gos > 5)

# T2 grid
grid = {}
for ek in ('canonical', 'class_unit', 'order_zero', 'tower_summed', 'electron_log'):
    for pk in ('markov', 'per_state'):
        try:
            m = M(q0, ek, pk); grid[f'{ek}|{pk}'] = dict(M=str(m), rel_to_sqrt5=fl((m - S5) / S5))
        except Exception as ex:
            grid[f'{ek}|{pk}'] = dict(error=repr(ex))
out['T2'] = grid
near = [k for k, v in grid.items() if 'rel_to_sqrt5' in v and abs(mp.mpf(v['rel_to_sqrt5'])) < mp.mpf(10) ** -3]
out['T2_cells_within_1e-3'] = near
out['T2_PASS'] = bool(len(near) == 1)

# T3 shift needed (first-order from the log-derivative, then verified by direct evaluation; no root-finder)
h = mp_(10) ** -12
dlnM = (mp.log(M(q0 * (1 + h))) - mp.log(Mc)) / h
rel = mp.log(S5 / Mc) / dlnM
qs = q0 * (1 + rel)
resid = (M(qs) - S5) / S5
out['T3'] = dict(q_star_first_order=str(qs), rel_shift=fl(rel), residual_rel_at_qstar=fl(resid),
                 pin_spread_rel=fl(abs(q_muon - q0) / q0), dlnM_dlnq=fl(dlnM))
out['T3']['PASS'] = bool(abs(rel) > 10 * abs(q_muon - q0) / q0 and abs(resid) < 1e-3 * abs(Mc / S5 - 1))

# T4 ladder size
hbar = 1 - 1 / q0
bsq = None
try:
    import qbeta_ck_cache as ck
    bsq = ck.b_sq if hasattr(ck, 'b_sq') else None
except Exception as ex:
    out['T4_import_note'] = repr(ex)
if bsq is None:
    # b from corpus ladder: u = 0.00852 ("u = b*hbar^2 ~ 0.00852") -> recompute b = u/hbar^2 with u from the stated value
    u = mp_('0.00852')
    out['T4_note'] = 'u taken as the corpus-stated 0.00852 (b_sq not importable); ratio uses u^2 only'
else:
    u = mp.sqrt(bsq) * hbar**2
ratio = (Mc / S5 - 1)
cands = {'c2*u^2': -1 * u**2, 'c3*u^3': -2 * u**3, 'c2*u^2+c3*u^3': -u**2 - 2 * u**3}
out['T4'] = dict(u=str(u), gap_rel=fl(ratio), ratio_over_u2=fl(ratio / u**2),
                 cands={k: fl(v) for k, v in cands.items()},
                 PASS=bool(all(abs(v - ratio) > 0.1 * abs(ratio) for v in cands.values())))

# T5 M(q) profile
prof = {}
for qq in ('1.001', '1.01', '1.05'):
    try: prof[qq] = str(M(mp_(qq)))
    except Exception as ex: prof[qq] = repr(ex)
prof['q0'] = str(Mc)
out['T5'] = prof
json.dump(out, open(HERE / 'result.json', 'w'), indent=1, default=_mpf_strict_json_default)
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
