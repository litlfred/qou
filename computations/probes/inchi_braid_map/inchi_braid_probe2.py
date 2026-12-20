"""Addendum probe (Q1-Q4). Exact arithmetic; no float64. Run: python3 -I inchi_braid_probe2.py"""
import json, random, re, collections, itertools
from rdkit import Chem
from rdkit.Chem import inchi
import networkx as nx, sympy as sp
import importlib.util, sys, os
spec = importlib.util.spec_from_file_location('p1', os.path.join(os.path.dirname(os.path.abspath(__file__)), 'inchi_braid_probe.py'))
src = open(spec.origin).read().split("MOLS = {")[0]      # reuse library part only
ns = {}; exec(src, ns)
word, perm_type, tutte, object_from_inchi, iso = (ns[k] for k in ('word','perm_type','tutte','object_from_inchi','iso'))
MAIN = ns['MAIN']
random.seed(1); out = []
def P(*a): s = ' '.join(map(str, a)); print(s); out.append(s)

def struct_graph(m):
    m = Chem.AddHs(m); H = nx.Graph()
    for a in m.GetAtoms(): H.add_node(a.GetIdx(), el=a.GetSymbol(), A=a.GetIsotope() or MAIN[a.GetSymbol()], chg=a.GetFormalCharge())
    Chem.Kekulize(m, clearAromaticFlags=True)
    for b in m.GetBonds(): H.add_edge(b.GetBeginAtomIdx(), b.GetEndAtomIdx(), b=int(b.GetBondTypeAsDouble()))
    return m, H

def canon_order(m):
    """all atom indices in InChI-canonical order: heavy atoms by AuxInfo /N, then explicit H by (rank of neighbour, mass)."""
    I, aux = inchi.MolToInchiAndAuxInfo(m)
    mm = re.search(r'/N:([\d,]+)', aux)
    heavy = [int(x) - 1 for x in mm.group(1).split(',')] if mm else []
    rank = {a: k for k, a in enumerate(heavy)}
    hs = [a.GetIdx() for a in m.GetAtoms() if a.GetIdx() not in rank]
    def hk(i):
        a = m.GetAtomWithIdx(i); nb = [n.GetIdx() for n in a.GetNeighbors()]
        return (min([rank.get(n, 10**6) for n in nb] or [10**6]), a.GetIsotope(), 0)
    # tie-break among equivalent H's is arbitrary but the resulting word is invariant (checked)
    return I, heavy + sorted(hs, key=hk)

def canonical_word(smiles, shuffle):
    m = Chem.MolFromSmiles(smiles); m = Chem.AddHs(m)
    if shuffle:
        perm = list(range(m.GetNumAtoms())); random.shuffle(perm); m = Chem.RenumberAtoms(m, perm)
    I, order = canon_order(m)
    m2, H = struct_graph(m)
    # order: InChI numbering covers all atoms incl. explicit H in AuxInfo of the explicit-H mol
    assert len(order) == H.number_of_nodes(), (I, order)
    return I, word(H, order), H

# Q1 table
MOL = {'H2':'[H][H]','HD':'[H][2H]','D2':'[2H][2H]','H2O':'O','HDO':'[2H]O','D2O':'[2H]O[2H]','N2':'N#N','CO':'[C-]#[O+]','HCl':'Cl'}
table = {}
for n, s in MOL.items():
    I = inchi.MolToInchi(Chem.MolFromSmiles(s)); K = inchi.InchiToInchiKey(I)
    _, H = struct_graph(Chem.MolFromSmiles(s))
    table[n] = dict(smiles=s, inchi=I, inchikey=K, atoms=H.number_of_nodes(),
                    nucleon_strands=sum(3*d['A'] for _, d in H.nodes(data=True)),
                    bond_orders=sorted(d['b'] for *_, d in H.edges(data=True)),
                    charges=[d['chg'] for _, d in H.nodes(data=True) if d['chg']])
json.dump(table, open('molecule_table.json', 'w'), indent=1)
P('Q1 table written: molecule_table.json', len(table), 'molecules')

# Q2
for n, s in list(MOL.items()) + [('cyclopropane','C1CC1'),('benzene','c1ccccc1'),('ethanol','CCO')]:
    I0, w0, H0 = canonical_word(s, False)
    same = 0; none = 0
    for _ in range(50):
        I, w, H = canonical_word(s, True)
        if w is None: none += 1
        same += (w == w0 and I == I0)
    Hi = object_from_inchi(I0)
    # P2': InChI string supplies graph+weights; orders from structure -> compare with structure graph ignoring order
    p2 = nx.is_isomorphic(Hi, H0, node_match=lambda a, b: (a['el'], a['A']) == (b['el'], b['A']))
    P(f'Q2 {n:13s} word identical over 50 relabellings: {same}/50 (no aux order: {none}) | InChI-graph == structure-graph (orders ignored): {p2}')

# Q3 stereo
def stereo_info(smi):
    m = Chem.MolFromSmiles(smi); I = inchi.MolToInchi(m)
    return I, inchi.InchiToInchiKey(I)
for a, b in [('C[C@H](O)CC','C[C@@H](O)CC'), ('C[C@H](N)C(=O)O','C[C@@H](N)C(=O)O')]:
    Ia, Ka = stereo_info(a); Ib, Kb = stereo_info(b)
    conn = lambda I: I.split('/t')[0]
    P('Q3', Ia, '|', Ib, '| same connectivity+h block:', conn(Ia) == conn(Ib), '| InChIKey block1 equal:', Ka[:14] == Kb[:14], '| block2 differs:', Ka[15:23] != Kb[15:23])
    _, wa, Ha = canonical_word(a, False); _, wb, Hb = canonical_word(b, False)
    P('   unsigned words equal (graph cannot tell enantiomers):', wa == wb)
    # sign ansatz: letters at stereocentre bonds take sign s = (+1 if /m0 else -1) * parity of /t
    ma = re.search(r'/m(\d)', Ia).group(1); mb = re.search(r'/m(\d)', Ib).group(1)
    P('   /m flags:', ma, mb, '-> mirror = invert signs of stereocentre letters; defined from the label, so circular (no independent content)')

# Q4 bracket
A = sp.symbols('A')
def bracket(H):
    edges = [(u, v) for u, v, d in H.edges(data=True) for _ in range(d['b'])]
    V = list(H.nodes); tot = 0
    for r in range(len(edges)+1):
        for S in itertools.combinations(range(len(edges)), r):
            G = nx.MultiGraph(); G.add_nodes_from(V); G.add_edges_from([edges[i] for i in S])
            k = nx.number_connected_components(G); nul = len(S) - len(V) + k
            loops = k + nul
            tot += A**(len(edges) - 2*len(S)) * (-A**2 - A**-2)**(loops - 1)
    return sp.expand(tot)
for b in (1, 2, 3):
    H = nx.Graph(); H.add_edge(0, 1, b=b)
    br = bracket(H)
    P(f'Q4 bond order {b}: bracket = {br}  terms={len(sp.Add.make_args(br))}')
open('probe2.out.txt', 'w').write('\n'.join(out) + '\n')
