"""Key completeness test. Exact; no float64. Run: python3 -I inchi_braid_probe4.py"""
import os, collections
from rdkit import Chem
from rdkit.Chem import inchi
import networkx as nx
ns = {}; exec(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'inchi_braid_probe.py')).read().split("MOLS = {")[0], ns)
iso, tutte, MAIN = ns['iso'], ns['tutte'], ns['MAIN']
S = ['CCCCO','CC(C)CO','CCC(C)O','CC(C)(C)O','CCOCC','COCCC','COC(C)C','CCCCC','CC(C)CC','CC(C)(C)C','C=CCC','C/C=C/C','C/C=C\\C','CC(C)=C','C1CCC1','CC1CC1','CC=O' ,'CCC=O','CC(C)=O','C=CCO','C1CCO1','COC=C','CC#C','C=C=C','OCC=C','[H][H]','[H][2H]','[2H][2H]','O','[2H]O','[2H]O[2H]','CC(=O)O','COC=O','OCCO']
rows = []
for s in S:
    m = Chem.AddHs(Chem.MolFromSmiles(s)); I = inchi.MolToInchi(Chem.MolFromSmiles(s)); K = inchi.InchiToInchiKey(I)
    H = nx.Graph()
    for a in m.GetAtoms(): H.add_node(a.GetIdx(), el=a.GetSymbol(), A=a.GetIsotope() or MAIN[a.GetSymbol()])
    for b in m.GetBonds(): H.add_edge(b.GetBeginAtomIdx(), b.GetEndAtomIdx(), b=int(round(b.GetBondTypeAsDouble())))
    key3 = (tuple(sorted((d['el'], d['A']) for _, d in H.nodes(data=True))), str(tutte(H)))
    rows.append((s, K[:14], H, key3))
def classes(f):
    cl = []
    for r in rows:
        for c in cl:
            if f(r, c[0]): c.append(r); break
        else: cl.append([r])
    return cl
k2 = classes(lambda a, b: iso(a[2], b[2]))
k1 = collections.defaultdict(list)
for r in rows: k1[r[1]].append(r[0])
k3 = collections.defaultdict(list)
for r in rows: k3[r[3]].append(r[0])
out = []
def P(*a): s = ' '.join(map(str, a)); print(s); out.append(s)
P('molecules', len(rows), '| K1 InChIKey-block1 classes', len(k1), '| K2 labelled-graph classes', len(k2), '| K3 link-class classes', len(k3))
# compare K2 and K1 partitions
k2id = {r[0]: i for i, c in enumerate(k2) for r in c}
bad = []
for kk, v in k1.items():
    if len({k2id[x] for x in v}) > 1: bad.append((kk, v, 'K1 class split by K2 (isotopologues expected)'))
for i, c in enumerate(k2):
    if len({r[1] for r in c}) > 1: bad.append((i, [r[0] for r in c], 'K2 class merged by K1 block1: K2 coarser'))
for b in bad: P(*b)
P('K3 collisions:', [v for v in k3.values() if len(v) > 1])
open('probe4.out.txt', 'w').write('\n'.join(out) + '\n')
