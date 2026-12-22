"""Check every dictionary claim of crates/qou-particles/catalogue.json; exit 1 on any mismatch. Writes dictionary.witness.json.
Checked: word letters in range; components; every pairwise linking number; writhe = framing for one-strand-touch
words; closure name by Jones match to the canonical word (and SnapPy identification for 4_1 and Borromean);
generation = lk; markov_of shares closure Jones and lk; antiparticle_of = mirror word with negated lk;
lean names exist in the Lean tree; block labels exist; ruling date + key occur in one owner-rulings row."""
import json, os, re, sys, subprocess
from qou_substrate.witness import atomic_write_json, q0_stamped  # noqa: E402  (q0-anchor refill ratchet)
QOU = os.environ.get('QOU', os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', '..')))
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(QOU, 'computations/figures/braid_closures'))
import braidlib as B, sympy as sp
FOLIO = os.path.join(QOU, 'folio/quantum-observable-universe')
sys.path.insert(0, HERE)
from catalogue_source import load  # the one source: crates/qou-particles/catalogue.json
d = load()
rulings = open(os.path.join(QOU, 'docs/coordination/owner-rulings.md'), encoding='utf-8').read().splitlines()
agents = open(os.path.join(QOU, 'AGENTS.md'), encoding='utf-8').read()
s = sp.symbols('s')
def canon(name):
    m = re.fullmatch(r'T\((\d+),(\d+)\)', name)
    if m:
        p, q = int(m[1]), int(m[2])
        return ([(0, 1)] * q, 2) if p == 2 else ([(0, 1), (1, 1)] * q, 3)
    return {'4_1': ([(0, 1), (1, -1)] * 2, 3), 'Borromean': ([(0, 1), (1, -1)] * 3, 3), 'unknot': ([], 1)}[name]
def jones(w, n): return sp.simplify(sp.sympify(B.jones(w, n))) if w else sp.Integer(1)
def lean_exists(name):
    short = name.split('.')[-1]
    where = os.path.join(FOLIO, 'lean/QOU/StandardModel/Particles') if name.startswith('QOU.StandardModel.Particles.') else os.path.join(FOLIO, 'lean/QOU')
    r = subprocess.run(['grep', '-rqE', rf'^(theorem|def|lemma|abbrev|noncomputable def) {re.escape(short)}\b', where])
    return r.returncode == 0
def block_exists(label):
    r = subprocess.run(['grep', '-rqE', rf'label: *["\']{re.escape(label)}["\']', FOLIO, '--include=*.ts'])
    return r.returncode == 0
bad = []; wit = {}
rows = d['rows'] + d['bring_generators']['rows']
byid = {r['id']: r for r in rows}
STATUSES = set(d['conventions']['id_status'])
comp = open(os.path.join(FOLIO, 'lean/QOU/StandardModel/Particles/Composites.lean'), encoding='utf-8').read()
PHOTON = [[], [[0, 1]], [[1, 1]], [[0, 1], [1, -1]]]
for r in rows:
    rid = r['id']
    if r['id_status'] not in STATUSES: bad.append((rid, 'unknown id_status', r['id_status']))
    if r.get('condition') and not block_exists(r['condition']): bad.append((rid, 'condition block missing', r['condition']))
    if r['kind'] == 'operator' and [t['word'] for t in r['terms']] != PHOTON: bad.append((rid, 'photon terms differ from 1 + phi0 s0 + phi1 s1 + phi01 s0 s1^-1'))
    if r['kind'] == 'strand-weight':
        q = rid.split('-')[0]
        m = re.search(rf'^def {q}Quark : Quark := ⟨(-?\d+), [^,]*, (\d+), true⟩', comp, re.M)
        if m:
            if int(m[1]) != r['weight_2T3'] or int(m[2]) + 1 != r['generation']: bad.append((rid, 'quark weight/generation differs from Lean', m.groups()))
        elif r.get('lean'): bad.append((rid, 'quark not found in Composites.lean'))
    for L in r.get('lean', []):
        if not lean_exists(L): bad.append((rid, 'lean missing', L))
    if r.get('block') and not block_exists(r['block']): bad.append((rid, 'block missing', r['block']))
    ru = r.get('ruling')
    if ru:
        if ru['date'] == 'AGENTS.md':
            if ru['key'] not in agents.lower(): bad.append((rid, 'AGENTS.md key missing', ru['key']))
        elif not any(l.startswith(f"| {ru['date']} ") and ru['key'] in l for l in rulings): bad.append((rid, 'ruling row not found', ru))
    if r['kind'] != 'word': continue
    w = [tuple(x) for x in r['word']]; n = r['strands']
    if any(not (0 <= i < n - 1) or e not in (1, -1) for i, e in w): bad.append((rid, 'letter out of range', w)); continue
    comps, lk = B.linking_numbers(w, n)
    lks = sorted(int(v) for v in lk.values())
    J = jones(w, n); wr = sum(e for _, e in w)
    wit[rid] = {'components': len(comps), 'lk': lks, 'writhe': wr, 'jones': str(J)}
    if r.get('components') != len(comps): bad.append((rid, 'components', r.get('components'), len(comps)))
    if 'lk' in r and lks and any(v != r['lk'] for v in lks): bad.append((rid, 'lk', r['lk'], lks))
    if 'framing' in r and r['framing'] != wr: bad.append((rid, 'framing/writhe', r['framing'], wr))
    if 'generation' in r and r.get('lk') != r['generation']: bad.append((rid, 'generation != lk'))
    name = r['closure']; mir = name.startswith('mirror ')
    cw, cn = canon(name.replace('mirror ', ''))
    Jc = jones(cw, cn)
    if mir: Jc = Jc.subs(s, 1 / s)
    if sp.simplify(J - Jc) != 0: bad.append((rid, 'closure Jones mismatch', name))
    wit[rid]['closure_by_jones'] = name
    if name.replace('mirror ', '') in ('4_1', 'Borromean'):
        try:
            import snappy
            M = snappy.Link(braid_closure=[(i + 1) * e for i, e in w]).exterior()
            ident = [str(x) for x in M.identify()]
            wit[rid]['snappy'] = ident
            want = {'4_1': 'm004', 'Borromean': 'L6a4'}[name.replace('mirror ', '')]
            if not any(want in x for x in ident): bad.append((rid, 'snappy', ident))
        except ImportError:
            wit[rid]['snappy'] = 'not installed'
    if 'markov_of' in r:
        o = byid.get(r['markov_of'])
        if not o or o['kind'] != 'word' or any(not (0 <= i < o['strands'] - 1) for i, _ in o['word']): bad.append((rid, 'markov_of target invalid')); continue
        ow = [tuple(x) for x in o['word']]
        if sp.simplify(J - jones(ow, o['strands'])) != 0 or o.get('lk') != r.get('lk'): bad.append((rid, 'markov_of mismatch'))
    if 'antiparticle_of' in r:
        o = byid[r['antiparticle_of']]
        if [[i, -e] for i, e in o['word']] != r['word']: bad.append((rid, 'not the mirror word of', o['id']))
        if 'lk' in o and r.get('lk') != -o['lk']: bad.append((rid, 'antiparticle lk sign'))
from witness_base import WitnessBuilder as _WB_prov  # noqa: E402  provenance (bean qou-7aum)
_WB_prov.stamp_staleness_metadata(wit, script_path=__file__, engine=wit.get("engine") or "python", q0_anchor=False)
atomic_write_json(os.path.join(HERE, 'dictionary.witness.json'), q0_stamped(wit, "independent", 'producer reads no q0: braid-closure and knot-invariant data only'), indent=1)
if bad:
    for b in bad: print('MISMATCH', b)
    sys.exit(1)
print(f'all {len(wit)} word rows agree; lean, block and ruling references found')
