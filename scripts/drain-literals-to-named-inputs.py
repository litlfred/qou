#!/usr/bin/env python3
# polynomial_q_not_applicable: source rewriter, emits no numeric physics.
"""Drain typed-in decimal literals out of compute into named, labelled inputs.

Owner, 2026-12-04: "strangle on non0exact is not just saddles, all comptue".
Milestone qou-sdx0, bean sdx7. The non-exact compute ratchet
(scripts/nonexact-compute-audit.py) counts every float literal with 4+ significant
digits as a `literal` hit: a number typed in. This tool moves the ones it can
IDENTIFY into computations/named_inputs.json, where each carries its kind
(measured / derived / q0-snapshot), its source and the quantity it is, and
rewrites the site to read `_NI.<NAME>`.

VALUES DO NOT CHANGE. The table stores the literal's own digit string, and
`_NI.<NAME>` returns float(that string), which is bit-identical to the literal the
file used to carry. A literal that is a truncation or rounding of a better value is
recorded as such (match = rounded / truncated / near: k units of the last digit), so
a later precision upgrade is one table edit, made on purpose.

Identification is by VALUE, not by string (the lesson of known-constant-literal-audit.py):
  * registries: computations/codata_2022_source.py, substrate/codata_constants.py,
    substrate/experimental_constants.py (NAME = ...("digits"));
  * CODATA 2022 / PDG 2024 values named here;
  * AME2020 (qou-mass/src/qou_mass/data/ame2020.json): B, B/A, mass excess, atomic and
    nuclear mass, MeV and keV. An AME match needs the isotope named on the same line
    (or 6+ significant digits and a unique match);
  * closed forms (π, √2, Catalan, Vol(4₁) = 3·Cl₂(2π/3), Vol(Whitehead) = 4G, ...);
  * q₀ snapshots, NAMED ONLY: q₀ is a master parameter and is never changed here.
A literal that matches nothing, or matches ambiguously, stays where it is: it is the
residual the ratchet keeps counting (a computed reference output, a model number, or
an input of unknown provenance), to be classified by hand.

Scope: computations/ and docs/audits/scripts/ only (qou-mass/ and tools/ are
installable packages that cannot reach computations/ at run time).

Usage:
    python3 scripts/drain-literals-to-named-inputs.py            # report only
    python3 scripts/drain-literals-to-named-inputs.py --apply    # rewrite + table
"""
from __future__ import annotations

import argparse
import ast
import bisect
import collections
import importlib.util
import io
import json
import re
import sys
import tokenize
from pathlib import Path

import mpmath as mp

mp.mp.dps = 50
ROOT = Path(__file__).resolve().parent.parent
CAT = []  # (key, mpf, kind, source, label)

def add(key, val, kind, source, label=''):
    CAT.append((key, mp.mpf(val), kind, source, label))

# 1. registry modules: NAME = ...("digits")
REG = ['computations/codata_2022_source.py', 'computations/substrate/codata_constants.py',
       'computations/substrate/experimental_constants.py']
pat = re.compile(r'^\s*([A-Z][A-Z_0-9a-z]*)\s*=\s*[^#\n]*?\(\s*"([-+]?\d[\d.]*(?:[eE][-+]?\d+)?)"\s*\)')
for f in REG:
    for ln in (ROOT/f).read_text().splitlines():
        m = pat.match(ln)
        if m and not m.group(1).endswith('_ERR') and '.' in m.group(2):
            add(m.group(1), m.group(2), 'measured' if 'VOL' not in m.group(1) and 'ANGLE' not in m.group(1) else 'derived',
                f, ln.split('#',1)[1].strip() if '#' in ln else '')
# PDG / CODATA extras not in registries
EXTRA = {
 'M_TAU_MEV_PDG2024': '1776.93', 'M_P_OVER_M_E_CODATA2022': '1836.152673426',
 'ALPHA_EM_INV_CODATA2022': '137.035999177', 'HBAR_C_MEV_FM_CODATA2022': '197.3269804',
 'M_DEUTERON_MEV_CODATA2022': '1875.61294500', 'M_HELION_MEV_CODATA2022': '2808.39161112',
 'M_TRITON_MEV_CODATA2022': '2808.92113668', 'M_ALPHA_MEV_CODATA2022': '3727.3794118',
 'RYDBERG_EV_CODATA2022': '13.605693122990', 'U_MEV_CODATA2018': '931.49410242',
 'M_W_GEV_PDG2024': '80.3692', 'M_Z_GEV_PDG2024': '91.1880', 'M_H_GEV_PDG2024': '125.20',
 'M_ETA_MEV_PDG2024': '547.862', 'M_LAMBDA_MEV_PDG2024': '1115.683', 'M_SIGMA_P_MEV_PDG2024': '1189.37',
 'M_XI0_MEV_PDG2024': '1314.86', 'M_OMEGA_MEV_PDG2024': '1672.45', 'SIN2_THETA_W_MSBAR_PDG2024': '0.23122',
 'M_JPSI_MEV_PDG2024': '3096.900', 'M_RHO_MEV_PDG2024': '775.26', 'M_OMEGA782_MEV_PDG2024': '782.66',
 'M_ETAPRIME_MEV_PDG2024': '957.78', 'M_PHI_MEV_PDG2024': '1019.461', 'M_TOP_GEV_PDG2024': '172.57',
 'M_MU_OVER_M_E_CODATA2022': '206.7682827', 'BOHR_RADIUS_PM_CODATA2022': '52.9177210544',
 'RP_CHARGE_RADIUS_FM_CODATA2022': '0.84075', 'M_NEUTRON_MINUS_PROTON_MEV_CODATA2022': '1.29333251',
}
for k, v in EXTRA.items(): add(k, v, 'measured', 'CODATA 2022 / PDG 2024 (named here)')
for k, v in {'M_N_OVER_M_E_CODATA2022': '1838.68366200', 'HALFLIFE_H3_YR_NNDC': '12.32',
             'HALFLIFE_SR90_YR_NNDC': '28.79'}.items():
    add(k, v, 'measured', 'CODATA 2022 / NNDC (named here)')
for k, v in {'M_H_GEV_PDG2022': '125.25', 'M_W_GEV_PDG2020': '80.379'}.items():
    add(k, v, 'measured', 'PDG 2020/2022 (older edition, named here)')
OLDER = {  # older editions still typed in compute; named, not upgraded
 'M_DEUTERON_MEV_CODATA2018': '1875.61294257', 'M_TRITON_MEV_CODATA2018': '2808.92113298',
 'M_HELION_MEV_CODATA2018': '2808.39160743', 'M_ALPHA_MEV_CODATA2018': '3727.3794066',
 'M_P_MEV_CODATA2018': '938.27208816', 'M_N_MEV_CODATA2018': '939.56542052',
 'ALPHA_EM_INV_CODATA2018': '137.035999084',
 'M_TAU_MEV_PDG2018': '1776.86', 'M_N_MINUS_P_MEV_CODATA2018': '1.29333236',
}
for k, v in OLDER.items(): add(k, v, 'measured', 'CODATA 2018 / PDG 2018 (older edition, named here)')
SI_EXACT = {  # exact by SI definition (2019 redefinition) or by definition of the scale
 'R_GAS_J_PER_MOL_K': (mp.mpf('6.02214076e23') * mp.mpf('1.380649e-23'), 'R = N_A k_B, exact in SI'),
 'FARADAY_C_PER_MOL': (mp.mpf('6.02214076e23') * mp.mpf('1.602176634e-19'), 'F = N_A e, exact in SI'),
 'FARADAY_KJ_PER_MOL_EV': (mp.mpf('6.02214076e23') * mp.mpf('1.602176634e-19') / 1000, 'F/1000: kJ/mol per eV, exact in SI'),
 'ZERO_CELSIUS_K': (mp.mpf('273.15'), '0 °C in kelvin, exact by definition'),
 'HC_EV_NM': (mp.mpf('6.62607015e-34') * mp.mpf('299792458') / mp.mpf('1.602176634e-19') * 10**9, 'hc in eV·nm, exact in SI'),
}
for k, (v, lab) in SI_EXACT.items(): add(k, v, 'derived', 'SI exact definition', lab)
# 2. AME2020
ame = json.load(open(ROOT/'qou-mass/src/qou_mass/data/ame2020.json'))
SYM = {}
# reference-literal-intentional: U18 is the CODATA 2018 edition on purpose; this script maps stale 2018 literals to the registry, so the 2018 value is its input, not a copy.
U18 = mp.mpf('931.49410242'); U22 = mp.mpf('931.49410372'); ME = mp.mpf('0.51099895069')
AMESRC = 'AME2020 (qou-mass/src/qou_mass/data/ame2020.json)'
for e in ame['entries']:
    if e.get('binding_energy_per_A_estimated'): continue
    Z, A, el = e['Z'], e['A'], e['element'].strip()
    tag = f'{el}{A}'
    SYM[(Z, A)] = tag
    if e.get('binding_energy_total_keV') is not None:
        bt = mp.mpf(str(e['binding_energy_total_keV']))
        add(f'AME2020_B_{tag}_MEV', bt/1000, 'measured', AMESRC, f'total binding energy {A}{el}, MeV')
        add(f'AME2020_B_{tag}_KEV', bt, 'measured', AMESRC, f'total binding energy {A}{el}, keV')
    if e.get('binding_energy_per_A_keV') is not None:
        ba = mp.mpf(str(e['binding_energy_per_A_keV']))
        add(f'AME2020_BA_{tag}_MEV', ba/1000, 'measured', AMESRC, f'binding energy per nucleon {A}{el}, MeV')
        add(f'AME2020_BA_{tag}_KEV', ba, 'measured', AMESRC, f'binding energy per nucleon {A}{el}, keV')
    if e.get('mass_excess_keV') is not None:
        me_ = mp.mpf(str(e['mass_excess_keV']))
        add(f'AME2020_MASS_EXCESS_{tag}_MEV', me_/1000, 'measured', AMESRC, f'mass excess {A}{el}, MeV')
        add(f'AME2020_MASS_EXCESS_{tag}_KEV', me_, 'measured', AMESRC, f'mass excess {A}{el}, keV')
    if e.get('beta_decay_energy_keV') is not None and not e.get('beta_decay_energy_estimated'):
        qb = mp.mpf(str(e['beta_decay_energy_keV']))
        if qb > 0:
            add(f'AME2020_QBETA_{tag}_MEV', qb/1000, 'measured', AMESRC, f'beta-decay Q-value of {A}{el}, MeV')
    if e.get('atomic_mass_micro_u') is not None and not e.get('atomic_mass_estimated'):
        mu = mp.mpf(str(e['atomic_mass_micro_u'])) / 10**6
        add(f'AME2020_ATOMIC_MASS_{tag}_U', mu, 'measured', AMESRC, f'atomic mass {A}{el}, u')
        add(f'AME2020_ATOMIC_MASS_{tag}_MEV', mu*U22, 'measured', AMESRC + ' x CODATA-2022 u', f'atomic mass {A}{el}, MeV')
        add(f'AME2020_ATOMIC_MASS_{tag}_MEV_U2018', mu*U18, 'measured', AMESRC + ' x CODATA-2018 u', f'atomic mass {A}{el}, MeV (2018 u)')
        add(f'AME2020_NUCLEAR_MASS_{tag}_MEV', mu*U22 - Z*ME, 'measured', AMESRC + ' x CODATA-2022 u, minus Z m_e', f'nuclear mass {A}{el} (atomic − Z m_e, electron binding neglected), MeV')
# 3. exact / derived constants (closed forms)
G = mp.catalan
DER = {
 'PI': (mp.pi, 'π'), 'TWO_PI': (2*mp.pi, '2π'), 'PI_SQ': (mp.pi**2, 'π²'), 'E_EULER': (mp.e, 'e'),
 'SQRT2': (mp.sqrt(2), '√2'), 'SQRT3': (mp.sqrt(3), '√3'), 'SQRT5': (mp.sqrt(5), '√5'),
 'GOLDEN_RATIO': ((1+mp.sqrt(5))/2, '(1+√5)/2'), 'INV_GOLDEN_RATIO': ((mp.sqrt(5)-1)/2, '(√5−1)/2'),
 'LN2': (mp.log(2), 'ln 2'), 'LN10': (mp.log(10), 'ln 10'), 'LOG2_10': (mp.log(10, 2), 'log₂ 10'),
 'LOG10_2': (mp.log10(2), 'log₁₀ 2'), 'CATALAN': (G, 'Catalan G'), 'ZETA3': (mp.zeta(3), 'ζ(3)'),
 'EULER_GAMMA': (mp.euler, 'Euler γ'),
 'VOL_WHITEHEAD': (4*G, 'Vol(Whitehead) = 4G'), 'VOL_BORROMEAN': (8*G, 'Vol(Borromean) = 8G'),
 'TETRAHEDRAL_ANGLE_DEG': (mp.degrees(mp.acos(mp.mpf(-1)/3)), 'arccos(−1/3) in degrees'),
 'LN_PI': (mp.log(mp.pi), 'ln π'), 'INV_PI': (1/mp.pi, '1/π'), 'PI_OVER_3': (mp.pi/3, 'π/3'),
 'SQRT_PI': (mp.sqrt(mp.pi), '√π'), 'PI_OVER_2': (mp.pi/2, 'π/2'), 'PI_OVER_4': (mp.pi/4, 'π/4'),
 'FOUR_PI': (4*mp.pi, '4π'), 'INV_SQRT2': (1/mp.sqrt(2), '1/√2'), 'LN_PHI': (mp.log((1+mp.sqrt(5))/2), 'ln φ'),
 'COS_PI_5': (mp.cos(mp.pi/5), 'cos(π/5)'), 'INV_E': (1/mp.e, '1/e'),
}
# Vol(4_1) = 2 Im Li2(e^{iπ/3}) = 3 Cl2(2π/3)... use 6 Л(π/3) = 3 Cl2(2π/3)
DER['VOL_4_1'] = (3*mp.clsin(2, 2*mp.pi/3), 'Vol(4₁) = 3·Cl₂(2π/3) = 6·Л(π/3)')
for k, (v, cf) in DER.items(): add(k, v, 'derived', 'closed form', cf)
# q0 snapshots (master parameter: snapshot only, never changed here)
add('Q0_PROTON_PIN', '1.1099785827513808075916690956107688798744991218736', 'q0-snapshot',  # derived proton-pin cut, not measured
    'q₀ proton-pin cut: DERIVED, not measured (computations/substrate/q_parameter.py; certified ball in qou_substrate/exact.py, PR 11486); typed snapshot only', 'q₀ (proton pin) as typed')
add('Q0_MUON_PIN_LEGACY', '1.1099785955573347', 'q0-snapshot', 'legacy q₀ (muon CAL-2 pin)', 'legacy q₀ (muon pin) as typed')
add('Q0_MUON_PIN_CODATA2018', '1.1099785955541805', 'q0-snapshot', 'legacy q₀ (CODATA-2018 muon pin, #2603 witness)', 'legacy q₀ (CODATA-2018 muon pin) as typed')



# Hand classification (bean qou-sdx7): sites the value matcher cannot place from the line
# alone. (file suffix, typed literal) -> catalogue key. Each was read in context.
HAND_ENTRIES = {
 'M_TOP_MEV_PDG2024': ('172570', 'measured', 'PDG 2024 (named here)', 'top-quark mass, MeV'),
 'NICER_J0030_R_KM_MILLER': ('13.02', 'measured', 'NICER PSR J0030+0451, Miller et al. (as cited in the file)', 'radius, km'),
 'NICER_J0030_R_KM_RILEY2019': ('12.71', 'measured', 'NICER PSR J0030+0451, Riley et al. 2019', 'radius, km'),
 'PSR_J0740_MASS_MSUN': ('2.072', 'measured', 'PSR J0740+6620 mass (Fonseca et al. 2021, used by Riley+ / Miller+ 2021)', 'mass, solar masses'),
 'NICER_J0740_R_KM_RILEY2021': ('12.39', 'measured', 'NICER PSR J0740+6620, Riley et al. 2021', 'radius, km'),
 'ANGLE_H2O_HOH_DEG_TEXTBOOK': ('104.5', 'measured', 'textbook rounded value (source not recorded in the files)', 'observed H–O–H angle of water, degrees'),
 'ANGLE_C2H4_HCH_DEG_TEXTBOOK': ('116.6', 'measured', 'textbook value (source not recorded in the file)', 'observed H–C–H angle of ethylene, degrees'),
 'DS_VAP_H2O_KJ_PER_MOL_K': ('0.10902', 'measured', 'as recorded in the file (measured ΔS_vap of water)', 'entropy of vaporisation of water, kJ/(mol K)'),
 'SEMF_A_V_MEV_LIT': ('15.75', 'measured', 'semi-empirical mass formula literature coefficient (as typed)', 'SEMF volume coefficient a_V, MeV'),
 'AME_B_RATIO_He4_OVER_H2': (None, 'measured', 'AME2020 B(4He)/B(2H)', 'binding ratio B(⁴He)/B(D)'),
}
HAND = {
 ('kahler_lift.py', '2.22452'): 'AME2020_B_H2_MEV', ('kl_betti_cell_dependence_probe.py', '2.22452'): 'AME2020_B_H2_MEV',
 ('delta_lambda_bar_involution_probe.py', '2.22452'): 'AME2020_B_H2_MEV', ('pn_alpha_lp_dual.py', '2.22452'): 'AME2020_B_H2_MEV',
 ('deuteron_real_sdp.py', '2.22456607'): 'AME2020_B_H2_MEV', ('per_braid_tower.py', '2.224573'): 'AME2020_B_H2_MEV',
 ('joint_tower_sdp_solver_v2.py', '2.2246'): 'AME2020_B_H2_MEV', ('joint_tower_sdp_solver_v2.py', '7.7180'): 'AME2020_B_He3_MEV',
 ('derive_he3.py', '7.7181'): 'AME2020_B_He3_MEV',
 ('evaluate_fmap_impact.py', '0.7823336'): 'Q_BETA_MEV_AME', ('free-neutron-decay.py', '0.78233'): 'Q_BETA_MEV_AME',
 ('branching-qvalue-chain.py', '3.508'): 'AME2020_QBETA_He6_MEV',
 ('charm_frobenius_block_projection_probe.py', '172_570.0'): 'M_TOP_MEV_PDG2024',
 ('nicer_mass_radius_qou_silver_kink.py', '13.02'): 'NICER_J0030_R_KM_MILLER',
 ('nicer_mass_radius_qou_silver_kink.py', '12.71'): 'NICER_J0030_R_KM_RILEY2019',
 ('nicer_mass_radius_qou_silver_kink.py', '2.072'): 'PSR_J0740_MASS_MSUN',
 ('nicer_mass_radius_qou_silver_kink.py', '12.39'): 'NICER_J0740_R_KM_RILEY2021',
 ('h2o_angle_activeset_gb.py', '104.5'): 'ANGLE_H2O_HOH_DEG_TEXTBOOK', ('h2o_angle_gb_truncation_inverse.py', '104.5'): 'ANGLE_H2O_HOH_DEG_TEXTBOOK',
 ('h2o_angle_knot_correction.py', '104.5'): 'ANGLE_H2O_HOH_DEG_TEXTBOOK', ('h2o_angle_q2_symmetric_block.py', '104.5'): 'ANGLE_H2O_HOH_DEG_TEXTBOOK',
 ('molecular_angle_symmetric_block_general.py', '104.5'): 'ANGLE_H2O_HOH_DEG_TEXTBOOK',
 ('molecular_angle_derive_related.py', '104.5'): 'ANGLE_H2O_HOH_DEG_TEXTBOOK', ('molecular_angle_master_table.py', '104.5'): 'ANGLE_H2O_HOH_DEG_TEXTBOOK',
 ('molecular_braid_angle_table.py', '104.5'): 'ANGLE_H2O_HOH_DEG_TEXTBOOK',
 ('molecular_angle_derive_related.py', '116.6'): 'ANGLE_C2H4_HCH_DEG_TEXTBOOK', ('molecular_angle_master_table.py', '116.6'): 'ANGLE_C2H4_HCH_DEG_TEXTBOOK',
 ('hbond_categorical_action.py', '0.10902'): 'DS_VAP_H2O_KJ_PER_MOL_K',
 ('av_surface_correction_probe.py', '15.75'): 'SEMF_A_V_MEV_LIT',
 ('probe_content_energy_signed_phase.py', '12.72'): 'AME_B_RATIO_He4_OVER_H2',
}

for _k, (_v, _kind, _src, _lab) in HAND_ENTRIES.items():
    if _v is None:
        continue
    add(_k, _v, _kind, _src, _lab)
_b = {k: c for k, c, *_ in CAT}
add('AME_B_RATIO_He4_OVER_H2', _b['AME2020_B_He4_MEV'] / _b['AME2020_B_H2_MEV'], 'measured', 'AME2020 B(4He)/B(2H)', 'binding ratio B(⁴He)/B(D)')
CATD = {}
for _k, _c, _kind, _src, _lab in CAT:
    CATD.setdefault(_k, (_k, _c, _kind, _src, _lab))

import bisect
CATS = sorted(CAT, key=lambda t: float(t[1]))
CATF = [float(t[1]) for t in CATS]


def lit_interval(tok):
    t = tok.lower().replace('_', '')
    mant, _, ex = t.partition('e')
    ex = int(ex) if ex else 0
    dec = len(mant.split('.')[1]) if '.' in mant else 0
    return mp.mpf(tok.replace('_', '')), mp.mpf(10)**(ex-dec)

ISO_RE = re.compile(r'(?<![A-Za-z])(?:(\d{1,3})\s*-?\s*([A-Z][a-z]?)|([A-Z][a-z]?)\s*-?\s*(\d{1,3}))(?![A-Za-z])')
NAMES2SYM = {'D': 'H2', 'T': 'H3', 'deuteron': 'H2', 'triton': 'H3', 'alpha': 'He4'}

SUP = str.maketrans('⁰¹²³⁴⁵⁶⁷⁸⁹', '0123456789')
TUP_RE = re.compile(r'\(\s*(\d{1,3})\s*,\s*(\d{1,3})\s*,\s*["\']([A-Z][a-z]?)["\']')
def line_isotopes(src):
    src = src.translate(SUP)
    out = set()
    for m in TUP_RE.finditer(src):
        z, b, el = int(m.group(1)), int(m.group(2)), m.group(3)
        out.add(f'{el}{b}'); out.add(f'{el}{z+b}')
    for m in ISO_RE.finditer(src):
        a, el = (m.group(1), m.group(2)) if m.group(1) else (m.group(4), m.group(3))
        out.add(f'{el}{int(a)}')
    for w, s in NAMES2SYM.items():
        if re.search(r'["\']%s["\']' % w, src): out.add(s)
    return out

def near(rec, v, ulp):
    isos = line_isotopes(rec['src'])
    if not isos or rec['sig'] < 4: return None
    fv=float(v); fu=float(ulp)
    lo = bisect.bisect_left(CATF, fv - 3.01*fu); hi = bisect.bisect_right(CATF, fv + 3.01*fu)
    good = []
    for key, c, kind, src, lab in CATS[lo:hi]:
        m = re.match(r'AME2020_[A-Z_]*?_([A-Z][a-z]?\d+)_', key + '_')
        if m and m.group(1) in isos and not key.endswith('_U2018'):
            good.append((key, kind, src, lab, 'near: %s units of the last typed digit from AME2020' % mp.nstr(abs(v-c)/ulp, 2)))
    base = {g[0] for g in good}
    if len(base) == 1:
        return good[0]
    if good:
        return None
    return edition(rec, v, ulp, isos)


EDITION_REL = mp.mpf("2e-4")       # B, B/A, mass excess
EDITION_REL_MASS = mp.mpf("5e-6")  # atomic / nuclear masses (~0.15 MeV at A = 32)


def edition(rec, v, ulp, isos):
    """Isotope named on the line, value within 2e-4 relative of exactly one AME2020
    quantity for that isotope: an older AME edition, another u, or a typo. Named and
    flagged (match 'other edition'), never corrected."""
    if rec['sig'] < 4: return None
    fv = float(v)
    lo = bisect.bisect_left(CATF, fv * (1 - 2.01e-4)); hi = bisect.bisect_right(CATF, fv * (1 + 2.01e-4))
    good = []
    for key, c, kind, src, lab in CATS[lo:hi]:
        m = re.match(r'AME2020_[A-Z_]*?_([A-Z][a-z]?\d+)_', key + '_')
        tol = EDITION_REL_MASS if ('_MASS_' in key and 'EXCESS' not in key) else EDITION_REL
        if m and m.group(1) in isos and not key.endswith('_U2018') and abs(v - c) <= tol * c:
            good.append((key, kind, src, lab, 'other edition: typed value differs from AME2020 by %s (%s units of its last digit); not corrected' % (mp.nstr(v - c, 3), mp.nstr(abs(v - c) / ulp, 3))))
    return good[0] if len({g[0] for g in good}) == 1 else None

def classify(rec):
    hk = HAND.get((rec.get('f', '').rsplit('/', 1)[-1], rec['lit']))
    if hk:
        k, c, kind, src, lab = CATD[hk]
        v0, u0 = lit_interval(rec['lit'])
        d = abs(v0 - c) / u0
        how = 'hand: rounded' if d <= mp.mpf('0.5000001') else 'hand: near, %s units of the last typed digit from the reference' % mp.nstr(d, 3)
        return (k, kind, src, lab, how)
    v, ulp = lit_interval(rec['lit'])
    if v == 0: return None
    v = abs(v)
    hits = []
    fv = float(v); fu = float(ulp)
    lo = bisect.bisect_left(CATF, fv - fu*1.01 - abs(fv)*1e-15)
    hi = bisect.bisect_right(CATF, fv + fu*1.01 + abs(fv)*1e-15)
    for key, c, kind, src, lab in CATS[lo:hi]:
        if c <= 0: continue
        d = v - c
        if abs(d) <= ulp/2*(1+mp.mpf('1e-12')):
            hits.append((key, kind, src, lab, 'rounded'))
        elif 0 < -d < ulp:
            hits.append((key, kind, src, lab, 'truncated'))
    if not hits:
        return near(rec, v, ulp)
    isos = line_isotopes(rec['src'])
    nd = rec['sig']
    def iso_of(key):
        m = re.match(r'AME2020_[A-Z_]*?_([A-Z][a-z]?\d+)_', key + '_')
        return m.group(1) if m else None
    ame_hits = [h for h in hits if h[0].startswith('AME2020')]
    other = [h for h in hits if not h[0].startswith('AME2020')]
    if isos:
        good = [h for h in ame_hits if iso_of(h[0]) in isos]
        if good:
            keys = sorted({h[0] for h in good}, key=lambda k: (k.endswith('_U2018'), k))
            # all remaining keys must be the same quantity up to u-vintage
            base = {k.replace('_MEV_U2018', '_MEV') for k in keys}
            if len(base) == 1:
                return [h for h in good if h[0] == keys[0]][0]
            return None
        if not ame_hits or not good:
            n = near(rec, v, ulp)
            if n: return n
    if other:
        if isos:  # an isotope line wants an AME value, or a key that names the isotope
            names_iso = [h for h in other if any(i.upper() in h[0].upper() for i in isos)]
            other = names_iso if names_iso else (other if nd >= 8 else [])
        elif nd < 4 or (nd == 4 and any(h[1] != 'measured' for h in other)):
            other = []
        keys = {h[0] for h in other}
        closed = {h[0] for h in other if h[2] == 'closed form'}
        if len(keys) > 1 and len(closed) == 1:  # a closed form beats a typed registry decimal
            keys = closed
        if len(keys) > 1:  # several editions match: the newest wins
            newer = {k for k in keys if '2018' not in k and '2020' not in k[-8:]}
            if newer: keys = newer
        if len(keys) == 1:
            return [h for h in other if h[0] in keys][0]
        if keys:
            vals = {str(mp.nstr([c for k2, c, *_ in CAT if k2 == k][0], 15)) for k in keys}
            if len(vals) == 1: return sorted(h for h in other if h[0] in keys)[0]
        return None
    if not isos and len({h[0] for h in ame_hits}) == 1 and nd >= 6 and not other:
        return ame_hits[0]
    return None


SCOPE = ("computations/", "docs/audits/scripts/")
TABLE = ROOT / "computations" / "named_inputs.json"
BOOT = (
    "import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)\n"
    "_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents"
    " if (p / \"computations\" / \"named_inputs.py\").is_file()) / \"computations\"))\n"
    "from named_inputs import NI as _NI  # noqa: E402\n"
)


def audit_module():
    spec = importlib.util.spec_from_file_location("nca", ROOT / "scripts" / "nonexact-compute-audit.py")
    m = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(m)
    return m


def literal_sites(a):
    excl = json.loads(a.EXCLUSIONS.read_text()).get("python", {}) if a.EXCLUSIONS.exists() else {}
    out = []
    for f in a.files_for("python"):
        if not f.startswith(SCOPE) or f in excl:
            continue
        text = (ROOT / f).read_text()
        try:
            toks = list(tokenize.generate_tokens(io.StringIO(text).readline))
        except (tokenize.TokenError, IndentationError, SyntaxError):
            continue
        lines = text.splitlines()
        for t in toks:
            if t.type == tokenize.NUMBER and a.is_float(t.string) and a.sig_digits(t.string) >= 4:
                out.append(dict(f=f, line=t.start[0], col=t.start[1], lit=t.string,
                                sig=a.sig_digits(t.string), src=lines[t.start[0] - 1].strip()))
    return out


def assign_names(sites):
    by_key = collections.defaultdict(set)
    for s in sites:
        by_key[s["match"][0]].add(s["lit"].replace("_", ""))
    names = {}
    for key, lits in by_key.items():
        if len(lits) == 1:
            names[(key, next(iter(lits)))] = key
            continue
        used = set()
        for lit in sorted(lits):
            mant = lit.lower().split("e")[0]
            dp = len(mant.split(".")[1]) if "." in mant else 0
            nm = f"{key}_{dp}DP"
            i = 2
            while nm in used:
                nm = f"{key}_{dp}DP_ALT{i}"; i += 1
            used.add(nm)
            names[(key, lit)] = nm
    return names


def insert_point(text):
    tree = ast.parse(text)
    line = 0
    body = tree.body
    if body and isinstance(body[0], ast.Expr) and isinstance(getattr(body[0], "value", None), ast.Constant) \
            and isinstance(body[0].value.value, str):
        line = body[0].end_lineno
    for node in body:
        if isinstance(node, ast.ImportFrom) and node.module == "__future__":
            line = max(line, node.end_lineno)
    if line == 0:  # no docstring: keep a shebang / coding / header comment block on top
        for ln in text.splitlines():
            if ln.startswith("#") or not ln.strip():
                line += 1
            else:
                break
    return line


def rewrite(path, sites, names):
    text = path.read_text()
    lines = text.splitlines(keepends=True)
    for s in sorted(sites, key=lambda s: (s["line"], s["col"]), reverse=True):
        ln = lines[s["line"] - 1]
        tok = s["lit"]
        assert ln[s["col"]:s["col"] + len(tok)] == tok, (path, s)
        nm = names[(s["match"][0], tok.replace("_", ""))]
        lines[s["line"] - 1] = ln[:s["col"]] + "_NI." + nm + ln[s["col"] + len(tok):]
    new = "".join(lines)
    if "from named_inputs import NI as _NI" not in new:
        at = insert_point(text)
        nl = new.splitlines(keepends=True)
        new = "".join(nl[:at]) + BOOT + "".join(nl[at:])
    ast.parse(new)
    path.write_text(new)


REPORT = ROOT / "docs" / "audits" / "2026-12-04-named-inputs-flagged-values.md"


def write_flag_report(inputs, hit, names):
    """Every named input whose typed digits are NOT a correct rounding or truncation of
    its reference: flagged for the owner, never corrected here (a value change changes
    compute)."""
    used = collections.defaultdict(set)
    for s in hit:
        used[names[(s["match"][0], s["lit"].replace("_", ""))]].add(s["f"])
    rows = [(k, e) for k, e in inputs.items() if e["match"].startswith(("near", "other", "hand: near"))]
    rel = lambda e: abs(mp.mpf(e["value"]) - mp.mpf(e["reference"])) / abs(mp.mpf(e["reference"]))
    rows.sort(key=lambda kv: -rel(kv[1]))
    out = ["# Named inputs whose typed digits disagree with the reference (flagged, not corrected)", "",
           "Milestone qou-sdx0, beans qou-sdx7 / qou-sdx12. Written by "
           "`scripts/drain-literals-to-named-inputs.py --apply`.", "",
           "Each row is a decimal that compute used to type in and now reads from "
           "`computations/named_inputs.json` **with its typed value unchanged**. The typed digits "
           "are not a correct rounding or truncation of the AME2020 (or CODATA 2022) value they name: an older "
           "AME edition, a different u, or a typo. Correcting one changes compute output, so each "
           "is the owner's call (bean qou-sdx12).", "",
           f"{len(rows)} names, sorted by relative difference.", "",
           "| Name | Typed | AME2020 | Relative difference | How | Used in |", "|---|---|---|---|---|---|"]
    for k, e in rows:
        files = ", ".join(f"`{f}`" for f in sorted(used.get(k, ())))
        how = "older edition or typo" if e["match"].startswith("other") else ("last digit off (hand-placed)" if e["match"].startswith("hand") else "last digit off")
        out.append(f"| `{k}` | {e['value']} | {mp.nstr(mp.mpf(e['reference']), 12)} | "
                   f"{mp.nstr(rel(e), 2)} | {how} | {files} |")
    REPORT.write_text("\n".join(out) + "\n")


# ---------------------------------------------------------------- Rust (workspace crates)
RUST_CRATE = "qou-named-inputs"
RUST_MOD = "qou_named_inputs"
RS_MASK = re.compile(r"//[^\n]*|/\*.*?\*/|r#*\"(?:.|\n)*?\"#*|\"(?:\\.|[^\"\\])*\"|'(?:\\.|[^'\\])'", re.S)


def workspace_members():
    txt = (ROOT / "Cargo.toml").read_text()
    block = txt.split("members = [", 1)[1].split("]", 1)[0]
    return set(re.findall(r'"crates/([^"]+)"', block))


def rust_sites(a):
    members = workspace_members() - {RUST_CRATE}
    out = []
    for f in a.files_for("rust"):
        crate = f.split("/")[1]
        if crate not in members:
            continue
        text = (ROOT / f).read_text()
        masked = RS_MASK.sub(lambda m: re.sub(r"[^\n]", " ", m.group(0)), text)
        lines = text.splitlines()
        for m in a.RS_FLOAT.finditer(masked):
            tok = m.group(0)
            if tok.endswith("f32"):
                continue  # an f32 site would need a cast: left for the f64 work (sdx6)
            lit = re.sub(r"_?f64$", "", tok)
            if a.sig_digits(lit) < 4:
                continue
            ln = masked.count("\n", 0, m.start())
            out.append(dict(f=f, lang="rust", crate=crate, start=m.start(), end=m.end(),
                            lit=lit.replace("_", ""), raw=tok, sig=a.sig_digits(lit), src=lines[ln].strip()))
    return out


def rewrite_rust(path, sites, names):
    text = path.read_text()
    for s in sorted(sites, key=lambda s: s["start"], reverse=True):
        assert text[s["start"]:s["end"]] == s["raw"], (path, s)
        text = text[:s["start"]] + f"{RUST_MOD}::" + names[(s["match"][0], s["lit"])] + text[s["end"]:]
    path.write_text(text)


def add_rust_dependency(crate):
    toml = ROOT / "crates" / crate / "Cargo.toml"
    txt = toml.read_text()
    if RUST_CRATE in txt:
        return
    dep = f'{RUST_CRATE} = {{ path = "../{RUST_CRATE}" }}  # named inputs (milestone qou-sdx0, bean sdx7)\n'
    txt = re.sub(r"(?m)^\[dependencies\]\n", lambda m: m.group(0) + dep, txt, count=1)
    toml.write_text(txt)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--apply", action="store_true")
    args = ap.parse_args()
    a = audit_module()
    sites = literal_sites(a) + rust_sites(a)
    for s in sites:
        s["match"] = classify(s)
    hit = [s for s in sites if s["match"]]
    print(f"{len(hit)} of {len(sites)} literal sites identified "
          f"({collections.Counter(s['match'][1] for s in hit)})")
    if not args.apply:
        return 0
    names = assign_names(hit)
    table = json.loads(TABLE.read_text()) if TABLE.exists() else {"inputs": {}}
    inputs = table["inputs"]
    canon = {k: c for k, c, *_ in CAT}
    for s in hit:
        key, kind, src, lab, how = s["match"]
        nm = names[(key, s["lit"].replace("_", ""))]
        val = s["lit"].replace("_", "")
        e = inputs.get(nm)
        if e and e["value"] != val:
            raise SystemExit(f"name clash {nm}: {e['value']} vs {val}")
        inputs[nm] = {"value": val, "kind": kind, "source": src, "quantity": lab or key,
                      "match": how, "reference": mp.nstr(canon[key], 20), "reference_key": key}
    table["$comment"] = ("Named inputs for compute (milestone qou-sdx0, bean sdx7). Each value is the digit "
                         "string a file used to carry inline; `reference` is the registry / AME2020 / "
                         "closed-form value it was identified with, `match` how the typed digits relate to "
                         "it. Written by scripts/drain-literals-to-named-inputs.py. Values here are inputs "
                         "for compute only and never enter a formal proof.")
    table["inputs"] = dict(sorted(inputs.items()))
    TABLE.write_text(json.dumps(table, indent=1, ensure_ascii=False) + "\n")
    by_file = collections.defaultdict(list)
    for s in hit:
        by_file[s["f"]].append(s)
    for f, ss in by_file.items():
        if ss[0].get("lang") == "rust":
            rewrite_rust(ROOT / f, ss, names)
            add_rust_dependency(ss[0]["crate"])
        else:
            rewrite(ROOT / f, ss, names)
    print(f"rewrote {len(hit)} sites in {len(by_file)} files; table {len(inputs)} names")
    write_flag_report(inputs, hit, names)
    return 0


if __name__ == "__main__":
    sys.exit(main())
