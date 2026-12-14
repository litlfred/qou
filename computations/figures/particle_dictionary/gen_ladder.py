"""Main-paper figure draft: the linking-number ladder, generated from particle-dictionary.json.
Rows lk = 1..4; left the B2 word, right the B3 word; between them the shared closure T(2,2k).
The B3 lepton word is a Markov stabilisation of the B2 word (checked: same closure Jones and lk)."""
import json, os, sys
QOU = os.environ.get('QOU', os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', '..')))
HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.environ.get('OUT', os.path.join(QOU, 'figures', 'particle-dictionary'))
sys.path.insert(0, os.path.join(QOU, 'computations/figures/braid_closures'))
sys.path.insert(0, os.path.join(QOU, 'computations/figures'))
import matplotlib; matplotlib.use('Agg'); matplotlib.rcParams['svg.hashsalt'] = 'qou-particle-dictionary'; matplotlib.rcParams['pdf.compression'] = 6
import matplotlib.pyplot as plt
from draw_braids import draw
import qou_figure_style as S
S.apply(); FS = 8.5
d = json.load(open(os.path.join(HERE, 'particle-dictionary.json')))
wit = json.load(open(os.path.join(HERE, 'dictionary.witness.json')))
lad = {}
for r in d['rows']:
    if 'ladder' in r: lad.setdefault(r['ladder']['lk'], {})[r['ladder']['column']] = r
for k, row in lad.items():
    if 'B2' in row and 'B3' in row: assert row['B3'].get('markov_of') == row['B2']['id'] or k == 1
    for r in row.values(): assert wit[r['id']]['lk'] == [k] and r['closure'] == f'T(2,{2 * k})'
def wtxt(w):
    out = []; i = 0
    while i < len(w):
        j = i
        while j < len(w) and w[j] == w[i]: j += 1
        g, e = w[i]; p = (j - i) * e; out.append(f'\\sigma_{g}' + ('' if p == 1 else f'^{{{p}}}')); i = j
    return '$' + ''.join(out) + '$'
ks = sorted(lad); n = len(ks)
fig = plt.figure(figsize=(7.2, 1.95 * n + 1.5)); H = 1.95 * n + 1.5
for i, k in enumerate(ks):
    y = 1 - (1.25 + 1.95 * (i + 1)) / H
    for col, x in (('B2', .0), ('B3', .8)):
        r = lad[k].get(col)
        if not r: continue
        ax = fig.add_axes([x, y, .2, 1.7 / H]); ax.set_anchor('C')
        w = [tuple(t) for t in r['word']]; nn = r['strands']
        draw(ax, w, nn, closed=True, labels=False)
        ax.set_xlim(-1, 2 * (nn - 1 + .6) + .9); ax.set_ylim(-nn - .6, len(w) + nn + .6)
        st = r['id_status']; grey = st not in ('Ruled', 'Defined')
        fig.text(x + (.2 if col == 'B2' else .0), y + .85 / H, f"${r['tex']}$  {r['name']}\n" + wtxt(r['word']) + f" in $B_{nn}$\n{st}",
                 ha='left' if col == 'B2' else 'right', va='center', fontsize=FS, color=S.CONTEXT if grey else S.INK, style='italic' if grey else 'normal')
    fig.text(.5, y + .85 / H, f'linking number {k}\nclosure $T(2,{2 * k})$', ha='center', va='center', fontsize=FS + .5)
    if 'B3' in lad[k]:
        fig.text(.5, y + .45 / H, '← Markov equivalent →', ha='center', va='center', fontsize=FS - .5, color=S.CONTEXT)
fig.text(.02, 1 - 1.0 / H, '$B_2$: bosons and the meson', fontsize=FS + .5, weight='bold'); fig.text(.98, 1 - 1.0 / H, '$B_3$: charged leptons', fontsize=FS + .5, weight='bold', ha='right')
fig.text(.01, 1 - .12 / H, 'The linking-number ladder (draft, generated from particle-dictionary.json)', fontsize=FS + 1.5, weight='bold', va='top')
fig.text(.01, 1 - .4 / H, 'Each row is one closure class: the linking number of its two components (the generation, for the leptons).\n'
         'The two words in a row have the same closure up to Markov moves; they differ in the number of strands.', fontsize=FS, va='top')
fig.text(.01, .012, 'Topology computed from each word and checked against the stored claims.\nStatus words as in the annex; grey italic: Conditional or Open.',
         fontsize=FS - .5, color=S.CONTEXT)
os.makedirs(OUT, exist_ok=True)
for ext in ('svg', 'pdf'):
    plt.savefig(os.path.join(OUT, f'ladder.{ext}'), metadata={'Date': None} if ext == 'svg' else {'CreationDate': None, 'ModDate': None})
if os.environ.get('PREVIEW'): plt.savefig(os.path.join(OUT, 'ladder.png'), dpi=300)
print('ok', ks)
