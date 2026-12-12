"""Aromatic convention test. Exact; no float64. Run: python3 -I inchi_braid_probe3.py"""
import random, re, os, importlib.util
from rdkit import Chem
from rdkit.Chem import inchi
import networkx as nx
d = os.path.dirname(os.path.abspath(__file__))
ns = {}; exec(open(os.path.join(d, 'inchi_braid_probe.py')).read().split("MOLS = {")[0], ns)
word, MAIN = ns['word'], ns['MAIN']
random.seed(2); out = []
def P(*a): s = ' '.join(map(str, a)); print(s); out.append(s)
def graph(m):
    H = nx.Graph()
    for a in m.GetAtoms(): H.add_node(a.GetIdx(), el=a.GetSymbol(), A=a.GetIsotope() or MAIN[a.GetSymbol()])
    for b in m.GetBonds():
        w = 3 if b.GetIsAromatic() else 2 * int(round(b.GetBondTypeAsDouble()))
        H.add_edge(b.GetBeginAtomIdx(), b.GetEndAtomIdx(), b=w)
    return H
def order(m):
    I, aux = inchi.MolToInchiAndAuxInfo(m)
    heavy = [int(x) - 1 for x in re.search(r'/N:([\d,]+)', aux).group(1).split(',')]
    rank = {a: k for k, a in enumerate(heavy)}
    hs = [a.GetIdx() for a in m.GetAtoms() if a.GetIdx() not in rank]
    return heavy + sorted(hs, key=lambda i: (min(rank.get(n.GetIdx(), 10**6) for n in m.GetAtomWithIdx(i).GetNeighbors()), m.GetAtomWithIdx(i).GetIsotope()))
for name, s in [('benzene','c1ccccc1'),('toluene','Cc1ccccc1'),('N2','N#N'),('CO','[C-]#[O+]'),('H2O','O'),('cyclopropane','C1CC1'),('ethanol','CCO')]:
    m0 = Chem.AddHs(Chem.MolFromSmiles(s)); w0 = word(graph(m0), order(m0)); same = 0
    for _ in range(50):
        m = Chem.AddHs(Chem.MolFromSmiles(s)); p = list(range(m.GetNumAtoms())); random.shuffle(p); m = Chem.RenumberAtoms(m, p)
        same += word(graph(m), order(m)) == w0
    P(f'{name:13s} identical {same}/50 | crossings {sum(1 for x in w0 if x>0) and len(w0)} letters, total weight {sum(d["b"] for *_, d in graph(m0).edges(data=True))}')
open('probe3.out.txt', 'w').write('\n'.join(out) + '\n')
