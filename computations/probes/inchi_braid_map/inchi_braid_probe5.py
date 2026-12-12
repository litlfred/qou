"""Stereo parity as rotation-system datum. Exact. Run: python3 -I inchi_braid_probe5.py"""
import random, re
from rdkit import Chem
from rdkit.Chem import inchi
random.seed(3); out = []
def P(*a): s = ' '.join(map(str, a)); print(s); out.append(s)
def parity(m):
    I, aux = inchi.MolToInchiAndAuxInfo(m)
    heavy = [int(x) - 1 for x in re.search(r'/N:([\d,]+)', aux).group(1).split(',')]
    rank = {a: k + 1 for k, a in enumerate(heavy)}
    res = []
    for a in m.GetAtoms():
        t = a.GetChiralTag()
        if t == Chem.ChiralType.CHI_UNSPECIFIED: continue
        nb = [b.GetOtherAtomIdx(a.GetIdx()) for b in a.GetBonds()]   # order the tag refers to
        key = [rank.get(n, 0) for n in nb]                           # explicit H -> rank 0 (lowest)
        perm = sorted(range(4), key=lambda i: key[i])
        inv = sum(1 for i in range(4) for j in range(i+1, 4) if perm[i] > perm[j])
        base = 1 if t == Chem.ChiralType.CHI_TETRAHEDRAL_CW else -1
        res.append(base * (-1) ** inv)
    return I, res
cases = {'2-butanol':('C[C@H](O)CC','C[C@@H](O)CC'),'alanine':('C[C@H](N)C(=O)O','C[C@@H](N)C(=O)O'),
         '1-phenylethanol':('C[C@H](O)c1ccccc1','C[C@@H](O)c1ccccc1'),'lactic':('C[C@H](O)C(=O)O','C[C@@H](O)C(=O)O'),
         'CHFClBr':('F[C@H](Cl)Br','F[C@@H](Cl)Br')}
prods = []
for n, (a, b) in cases.items():
    ps = []
    for smi in (a, b):
        vals = set(); I0 = None
        for _ in range(50):
            m = Chem.AddHs(Chem.MolFromSmiles(smi)); p = list(range(m.GetNumAtoms())); random.shuffle(p); m = Chem.RenumberAtoms(m, p)
            I, r = parity(m); vals.add(tuple(r)); I0 = I
        ps.append((vals, I0))
    inv = all(len(v) == 1 for v, _ in ps)
    opp = inv and list(ps[0][0])[0][0] == -list(ps[1][0])[0][0]
    mflags = [int(re.search(r'/m(\d)', I).group(1)) for _, I in ps]
    par = [list(v)[0][0] for v, _ in ps] if inv else None
    prod = [par[i] * (1 if mflags[i] == 0 else -1) for i in range(2)] if inv else None
    prods.append(tuple(prod) if prod else None)
    P(f'{n:16s} invariant over 50 relabellings: {inv} | enantiomers opposite parity: {opp} | parity {par} /m {mflags} | parity*(m sign) {prod}')
P('P-S2 product constant across molecules and enantiomers:', len(set(prods)) == 1 and None not in prods, sorted(set(prods), key=str))
open('probe5.out.txt', 'w').write('\n'.join(out) + '\n')
