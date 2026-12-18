"""Main-paper figure draft: the linking-number ladder, generated from crates/qou-particles/catalogue.json.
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
from draw_braids import draw, braid_paths
import qou_figure_style as S
S.apply(); FS = 8.5
sys.path.insert(0, HERE)
from catalogue_source import load  # the one source: crates/qou-particles/catalogue.json
d = load()
wit = json.load(open(os.path.join(HERE, 'dictionary.witness.json')))
lad = {}
for r in d['rows']:
    if 'ladder' in r: lad.setdefault(r['ladder']['lk'], {}).setdefault(r['ladder']['column'], []).append(r)
for k, row in lad.items():
    if 'B2' in row and 'B3' in row: assert row['B3'][0].get('markov_of') in [x['id'] for x in row['B2']] or k == 1
    for rs in row.values():
        assert len({str(x['word']) for x in rs}) == 1  # one cell = one word (e.g. electron and pion share sigma_0^2)
        for r in rs: assert wit[r['id']]['lk'] == [k] and r['closure'] == f'T(2,{2 * k})'
def openbraid(ax, w, n, x0, h):
    segs, _ = braid_paths(w, n); sc = h / len(w)
    for layer in (0, 1, 2):
        for xs, ys, st, ov in segs:
            if ov != layer: continue
            if ov == 2: ax.plot(xs + x0, sc * ys, color='white', lw=5, zorder=3)
            ax.plot(xs + x0, sc * ys, color=S.INK, lw=1.8, zorder=4 if ov == 2 else 2)
def wtxt(w):
    out = []; i = 0
    while i < len(w):
        j = i
        while j < len(w) and w[j] == w[i]: j += 1
        g, e = w[i]; p = (j - i) * e; out.append(f'\\sigma_{g}' + ('' if p == 1 else f'^{{{p}}}')); i = j
    return '$' + ''.join(out) + '$'
ks = sorted(lad); n = len(ks)
E2 = any(r['id'] == 'electron' for r in lad.get(1, {}).get('B2', []))
REVIEW = bool(os.environ.get('REVIEW'))  # review sheets carry a title and notes; the paper figure has only the caption
T0 = 1.25 if REVIEW else .5
H = 1.95 * n + T0 + (.25 if REVIEW else .05); fig = plt.figure(figsize=(7.2, H))
for i, k in enumerate(ks):
    y = 1 - (T0 + 1.95 * (i + 1)) / H
    for col, x in (('B2', .0), ('B3', .8)):
        rs = lad[k].get(col)
        if not rs: continue
        r = rs[0]; xa = x if col == 'B2' else x - .07
        ax = fig.add_axes([xa, y, .23, 1.7 / H]); ax.set_anchor('C')
        w = [tuple(t) for t in r['word']]; nn = r['strands']
        draw(ax, w, nn, closed=True, labels=False)
        xo = 2 * (nn - 1 + .6) + 2.2; openbraid(ax, w, nn, xo, len(w) + nn)
        ax.set_xlim(-1, xo + nn - .4); ax.set_ylim(-nn - .6, len(w) + nn + .6)
        st = r['id_status']; grey = all(x['id_status'] not in ('Ruled', 'Defined') for x in rs)
        names = '\n'.join(f"${x['tex']}$  {x['name']}" + (' (lepton label)' if len(rs) > 1 and x['family'] == 'lepton' else '') for x in rs)
        sts = ' / '.join(dict.fromkeys(x['id_status'] for x in rs))
        fig.text(xa + (.24 if col == 'B2' else -.01), y + .85 / H, names + '\n' + wtxt(r['word']) + f" in $B_{nn}$\n{sts}",
                 ha='left' if col == 'B2' else 'right', va='center', fontsize=FS, color=S.CONTEXT if grey else S.INK, style='italic' if grey else 'normal')
    fig.text(.47, y + .85 / H, f'linking number {k}\nclosure $T(2,{2 * k})$', ha='center', va='center', fontsize=FS + .5)
    if 'B3' in lad[k]:
        fig.text(.47, y + .45 / H, '← Markov equivalent →', ha='center', va='center', fontsize=FS - .5, color=S.CONTEXT)
fig.text(.02, 1 - (T0 + .05) / H, '$B_2$: bosons, the meson' + (' and the electron' if E2 else ''), fontsize=FS + .5, weight='bold'); fig.text(.98, 1 - (T0 + .05) / H, '$B_3$: ' + ('muon and tau' if E2 else 'charged leptons'), fontsize=FS + .5, weight='bold', ha='right')
if REVIEW:
    fig.text(.01, 1 - .12 / H, 'The linking-number ladder (draft, generated from crates/qou-particles/catalogue.json)', fontsize=FS + 1.5, weight='bold', va='top')
    fig.text(.01, 1 - .4 / H, 'Each row is one closure class: the linking number of its two components (the generation, for the leptons).\n'
             'The two words in a row have the same closure up to Markov moves; they differ in the number of strands.\n'
             'Each word is drawn closed and open.' + (' The electron is the class of $\\sigma_0^2$ in $B_2$ (ruling 2026-12-13),\n'
         'the same class as the pion; a lepton label tells them apart.' if E2 else ''), fontsize=FS, va='top')
    fig.text(.01, .012, 'Topology computed from each word and checked against the stored claims.\nStatus words as in the annex; grey italic: Conditional or Open.',
             fontsize=FS - .5, color=S.CONTEXT)
os.makedirs(OUT, exist_ok=True)
for ext in ('svg', 'pdf'):
    plt.savefig(os.path.join(OUT, f'ladder.{ext}'), metadata={'Date': None} if ext == 'svg' else {'CreationDate': None, 'ModDate': None})
if os.environ.get('PREVIEW'): plt.savefig(os.path.join(OUT, 'ladder.png'), dpi=300)
print('ok', ks)
