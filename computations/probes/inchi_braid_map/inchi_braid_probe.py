"""InChI layers -> QOU object (atom strands + bond multigraph + candidate word).
Preregistered in PREREGISTRATION.md. Exact integer/sympy arithmetic only; no float64. Scope (a), Conditional ansatz.
Run: python3 -I inchi_braid_probe.py   (needs rdkit, networkx, sympy)"""
import re, random, itertools, collections
from rdkit import Chem
from rdkit.Chem import inchi
import networkx as nx, sympy as sp

MAIN = {'H':1,'C':12,'N':14,'O':16,'Cl':35}      # most abundant mass numbers (labelled convention, not data fit)
VAL  = {'H':1,'C':4,'N':3,'O':2,'Cl':1}          # standard valences (chemistry convention)
Z    = {'H':1,'C':6,'N':7,'O':8,'Cl':17}

# ---------- InChI layer parser (own code) ----------
def layers(s):
    parts = s.split('/')
    assert parts[0].startswith('InChI=1S'), s
    d = {'formula': parts[1]}
    seen_i = False
    for p in parts[2:]:
        if p[0] == 'i' and not seen_i: seen_i = True; d['i'] = p[1:]; continue
        if p == '' : continue
        k = 'ih' if (seen_i and p[0] == 'h') else p[0]
        d.setdefault(k, p[1:])
    return d

def hill(formula):
    out = collections.OrderedDict()
    for el, n in re.findall(r'([A-Z][a-z]?)(\d*)', formula): out[el] = int(n or 1)
    return out

def parse_c(c):
    """connectivity string -> edge list between 1-based heavy atom numbers"""
    edges, stack, prev, i = [], [], None, 0
    toks = re.findall(r'\d+|[-(),]', c)
    last_branch_root = []
    cur = None; pending = False
    for t in toks:
        if t.isdigit():
            n = int(t)
            if cur is not None and pending: edges.append((cur, n))
            cur = n; pending = False
        elif t == '-': pending = True
        elif t == '(': stack.append(cur)
        elif t == ')': cur = stack.pop(); pending = False
        elif t == ',': cur = stack[-1]; pending = True
    return edges

def expand(rng):
    out = []
    for r in rng.split(','):
        if '-' in r: a, b = map(int, r.split('-')); out += list(range(a, b+1))
        else: out.append(int(r))
    return out

def object_from_inchi(s):
    L = layers(s); f = hill(L['formula'])
    heavy = [el for el, n in f.items() if el != 'H' for _ in range(n)]
    if not heavy: heavy = ['H']                       # pure-hydrogen: atom 1 is H, remaining H attach to it
    nH = f.get('H', 0) - (1 if heavy == ['H'] and 'H' in f else 0)
    hs = collections.Counter()
    if 'h' in L:
        for grp in L['h'].split(','):
            m = re.match(r'([\d\-]+(?:,[\d\-]+)*)?H(\d*)$', grp)   # handled per comma-group below
        # robust: re-split on atoms ranges: tokens like 1-2H2 / 3H / 1H
        for rng, k in re.findall(r'([\d\-]+(?:,[\d\-]+)*)H(\d*)', L['h']):
            for a in expand(rng): hs[a] += int(k or 1)
    A = [MAIN[e] for e in heavy]
    hmass = collections.defaultdict(lambda: 1)
    hmass.pop('all', None)
    if 'i' in L:
        iso = L['i']
        for rng, sh in re.findall(r'([\d\-]+(?:,[\d\-]+)*)([+-]\d+)', iso):
            for a in expand(rng): A[a-1] += int(sh)
        # trailing D/T: terminal-H isotope on all atoms carrying H
        if re.search(r'[DT]', iso.split('/h')[-1] if '/h' in iso else iso[-2:]):
            for a in hs: hmass[a] = 2
    ih = L.get('ih', '')
    for rng, c, k in re.findall(r'([\d\-,]*)([DT])(\d*)', ih):
        for a in (expand(rng) if rng else []): hmass[a] = 2 if c == 'D' else 3
        if not rng: hmass['all'] = (2 if c == 'D' else 3, int(k or 1))
    G = nx.MultiGraph()
    for k, e in enumerate(heavy, 1): G.add_node(k, el=e, A=A[k-1])
    edges = parse_c(L['c']) if 'c' in L else []
    for u, v in edges: G.add_edge(u, v, b=1)
    nxt = len(heavy) + 1
    for a, k in sorted(hs.items()):
        for _ in range(k):
            mass = hmass[a]
            if 'all' in hmass and hmass['all'][1] > 0: mass = hmass['all'][0]; hmass['all'] = (mass, hmass['all'][1]-1)
            G.add_node(nxt, el='H', A=mass); G.add_edge(a, nxt, b=1); nxt += 1
    if heavy == ['H']: pass
    return merge_orders(G)

def merge_orders(G):
    """infer bond orders from standard valence (InChI carries NO bond order)."""
    H = nx.Graph()
    for n, d in G.nodes(data=True): H.add_node(n, **d)
    for u, v, d in G.edges(data=True): H.add_edge(u, v, b=1)
    def deficit(n): return VAL[H.nodes[n]['el']] - sum(d['b'] for _, _, d in H.edges(n, data=True))
    changed = True
    while changed:
        changed = False
        for u, v in sorted(H.edges(), key=lambda e: (H.degree(e[0])+H.degree(e[1]), e)):
            if deficit(u) > 0 and deficit(v) > 0:
                H[u][v]['b'] += 1; changed = True
    return H

def object_from_structure(smiles, shuffle=None):
    m = Chem.AddHs(Chem.MolFromSmiles(smiles))
    H = nx.Graph()
    for a in m.GetAtoms():
        el = a.GetSymbol(); A = a.GetIsotope() or MAIN[el]
        H.add_node(a.GetIdx(), el=el, A=A)
    for b in m.GetBonds(): H.add_edge(b.GetBeginAtomIdx(), b.GetEndAtomIdx(), b=int(round(b.GetBondTypeAsDouble())))
    return H

def iso(H1, H2):
    return nx.is_isomorphic(H1, H2, node_match=lambda a, b: (a['el'], a['A']) == (b['el'], b['A']),
                            edge_match=lambda a, b: a['b'] == b['b'])

# ---------- candidate braid word ----------
def band(i, j):
    """Birman-Ko-Lee band generator a_{ji} (i<j) as list of signed sigma letters: swaps strands i and j."""
    lo = list(range(j-1, i, -1))
    return lo + [i] + [-x for x in reversed(lo)]

def word(H, order):
    pos = {n: k+1 for k, n in enumerate(order)}
    w = []
    for u, v in sorted(H.edges(), key=lambda e: tuple(sorted((pos[e[0]], pos[e[1]])))):
        i, j = sorted((pos[u], pos[v]))
        for _ in range(H[u][v]['b']): w += band(i, j)
    return w

def perm_type(w, n):
    p = list(range(n))
    for x in w:
        k = abs(x) - 1; p[k], p[k+1] = p[k+1], p[k]
    seen, ct = set(), []
    for s in range(n):
        if s in seen: continue
        c, t = 0, s
        while t not in seen: seen.add(t); t = p[t]; c += 1
        ct.append(c)
    return tuple(sorted(ct))

def tutte(H):
    x, y = sp.symbols('x y')
    edges = [(u, v) for u, v, d in H.edges(data=True) for _ in range(d['b'])]
    def T(nodes, es):
        es = list(es)
        if not es: return sp.Integer(1)
        u, v = es[0]; rest = es[1:]
        if u == v: return sp.expand(y * T(nodes, rest))
        G = nx.MultiGraph(); G.add_nodes_from(nodes); G.add_edges_from(es)
        d = nx.number_connected_components(G); G2 = nx.MultiGraph(); G2.add_nodes_from(nodes); G2.add_edges_from(rest)
        bridge = nx.number_connected_components(G2) > d
        contr = [(u if a == v else a, u if b == v else b) for a, b in rest]
        cn = [n for n in nodes if n != v]
        if bridge: return sp.expand(x * T(cn, contr))
        return sp.expand(T(nodes, rest) + T(cn, contr))
    return sp.expand(T(list(H.nodes), edges))

def key(H):
    return (tuple(sorted((d['el'], d['A']) for _, d in H.nodes(data=True))), str(tutte(H)))

MOLS = {'H2':'[H][H]','HD':'[H][2H]','D2':'[2H][2H]','H2O':'O','N2':'N#N','CO':'[C-]#[O+]','HCl':'Cl',
        'CH4':'C','C2H4':'C=C','ethanol':'CCO','dimethylether':'COC','D2O':'[2H]O[2H]','HDO':'[2H]O','cyclopropane':'C1CC1','benzene':'c1ccccc1'}
random.seed(0)
out = []
def P(*a): s = ' '.join(map(str, a)); print(s); out.append(s)

objs = {}
for name, smi in MOLS.items():
    m = Chem.MolFromSmiles(smi); I = inchi.MolToInchi(m); K = inchi.InchiToInchiKey(I)
    # P1: relabelling invariance of InChI/InChIKey
    ok = True
    for _ in range(50):
        mm = Chem.AddHs(m); perm = list(range(mm.GetNumAtoms())); random.shuffle(perm)
        mp = Chem.RenumberAtoms(mm, perm); ok &= inchi.MolToInchi(Chem.RemoveHs(mp, sanitize=False)) == I or inchi.MolToInchi(mp) == I
    Ho = object_from_inchi(I); Hs = object_from_structure(smi)
    p2 = iso(Ho, Hs)
    n = Ho.number_of_nodes(); canon = list(Ho.nodes)
    w0 = word(Ho, canon)
    inv0 = (sum(1 if x > 0 else -1 for x in w0), perm_type(w0, n))
    p3 = True
    for _ in range(50):
        o = canon[:]; random.shuffle(o); w = word(Ho, o)
        p3 &= (sum(1 if x > 0 else -1 for x in w), perm_type(w, n)) == inv0
    objs[name] = (I, K, Ho)
    P(f'{name:14s} {I}  {K}')
    P(f'   P1 relabel-invariant InChI: {ok} | P2 InChI-route == structure-route: {p2} | P3 word invariants stable over 50 orders: {p3}')
    P(f'   atoms {n} strands(3A each) total {sum(3*d["A"] for _,d in Ho.nodes(data=True))} | bond orders {sorted(d["b"] for *_,d in Ho.edges(data=True))} | exp-sum {inv0[0]} perm-type {inv0[1]} word-length {len(w0)}')
    P(f'   Tutte {tutte(Ho)}')
P('--- P4 key collisions (weights + Tutte) across InChI-distinct molecules')
byk = collections.defaultdict(list)
for k, (I, K, Ho) in objs.items(): byk[key(Ho)].append(k)
for kk, v in byk.items():
    if len(v) > 1: P('  same QOU link-class key:', v)
P('--- InChIKey 14-char connectivity block shared by isotopologues:')
blk = collections.defaultdict(list)
for k, (I, K, Ho) in objs.items(): blk[K[:14]].append(k)
for kk, v in blk.items():
    if len(v) > 1: P('  ', kk, v)
open('probe.out.txt', 'w').write('\n'.join(out) + '\n')
