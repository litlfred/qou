"""Annex grid generated from crates/qou-particles/catalogue.json: one panel per word (drawn by draw_braids.draw from the
same crossing list braidlib checks), the photon as its four terms, the Bring-generator table as its own row,
and the rows that are not words (quarks, gluon, graviton, Hopf² colour) as a text strip."""
import json, os, re, sys
QOU = os.environ.get('QOU', os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', '..')))
HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.environ.get('OUT', os.path.join(QOU, 'figures', 'particle-dictionary'))
sys.path.insert(0, os.path.join(QOU, 'computations/figures/braid_closures'))
sys.path.insert(0, os.path.join(QOU, 'computations/figures'))
import matplotlib; matplotlib.use('Agg'); matplotlib.rcParams['svg.hashsalt'] = 'qou-particle-dictionary'; matplotlib.rcParams['pdf.compression'] = 6
import matplotlib.pyplot as plt
from draw_braids import draw, braid_paths
import qou_figure_style as S
S.apply()
sys.path.insert(0, HERE)
from catalogue_source import load  # the one source: crates/qou-particles/catalogue.json
d = load()
wit = json.load(open(os.path.join(HERE, 'dictionary.witness.json')))  # written by check_dictionary.py
FS = 8
def wtxt(w):
    out = []; i = 0
    while i < len(w):
        j = i
        while j < len(w) and w[j] == w[i]: j += 1
        g, e = w[i]; p = (j - i) * e
        out.append(f'\\sigma_{g}' + ('' if p == 1 else f'^{{{p}}}')); i = j
    return '$' + (''.join(out) or '1') + '$'
def cname(c): return c.replace('T(', '$T(').replace(')', ')$') if c.startswith(('T', 'mirror T')) else c.replace('4_1', '$4_1$')
def mini(ax, w, n, x0, h):
    if not w:
        for j in range(n): ax.plot([x0 + j, x0 + j], [0, h], color=S.INK, lw=1.8)
        return
    segs, _ = braid_paths(w, n); sc = h / len(w)
    for layer in (0, 1, 2):
        for xs, ys, st, ov in segs:
            if ov != layer: continue
            if ov == 2: ax.plot(xs + x0, sc * ys, color='white', lw=5, zorder=3)
            ax.plot(xs + x0, sc * ys, color=S.INK, lw=1.8, zorder=4 if ov == 2 else 2)
def panel(ax, r, generator=False):
    ax.axis('off'); ax.set_anchor('W')
    if r['kind'] == 'operator':
        x0 = 0
        for k, t in enumerate(r['terms']):
            mini(ax, [tuple(x) for x in t['word']], r['strands'], x0, 2.4)
            c = t['coef']; c = '1' if c == '1' else '\\phi_{' + c.split('_')[1] + '}'
            ax.text(x0 + 1, -.4, f'${c}$', ha='center', va='top', fontsize=FS + 1)
            if k: ax.text(x0 - .95, 1.2, '$+$', ha='center', va='center', fontsize=FS + 1)
            x0 += 3.9
        ax.set_xlim(-.5, x0 - 1.2); ax.set_ylim(-3.5, 6)
        top, mid = '$1+\\phi_0\\sigma_0+\\phi_1\\sigma_1$', '$+\\phi_{01}\\sigma_0\\sigma_1^{-1}$: no closure'
    else:
        w = [tuple(x) for x in r['word']]; n = r['strands']
        xo = 2 * (n - 1 + .6) + 2.2  # the open braid, drawn beside its closure from the same word
        mini(ax, w, n, xo, len(w) + n)
        ax.text(xo + (n - 1) / 2, -.9, 'open', ha='center', va='top', fontsize=FS - 1, color=S.CONTEXT)
        draw(ax, w, n, closed=True, labels=False)
        ax.text((n - 1 + .6), -n - .3, 'closed', ha='center', va='top', fontsize=FS - 1, color=S.CONTEXT)
        ax.set_xlim(-1, xo + n - .4); ax.set_ylim(-n - 1.4, len(w) + n + .6)
        wi = wit[r['id']]
        top = f"$B_{n}$, {wi['components']} comp." + (f", lk {wi['lk'][0]}".replace('-', '−') if wi['lk'] else '') + (f", framing {r['framing']:+d}".replace('-', '−') if 'framing' in r else '')
        mid = 'closure ' + cname(r['closure']) + ('\nstrand weights ' + ''.join(f'${x}$' for x in r['weights']) if isinstance(r.get('weights'), list) else '')
    name = (f"${r['tex']}$ " if 'tex' in r else '') + r['name']
    ax.set_title(name + ('\n' + wtxt(r['word']) if r['kind'] == 'word' else '\nfour weighted terms'), fontsize=FS + .5 if len(r['name']) <= 16 else FS - 1.5, loc='left')  # long names (e.g. Higgs mass mechanism) step down so they stay inside the cell
    ax.text(0, -.02, f"{top}\n{mid}", transform=ax.transAxes, fontsize=FS, va='top', color=S.INK)
    st = r['id_status']; src = (r.get('block') or '').replace('rem:knot-particle-dictionary', 'dictionary remark')
    if 'antiparticle_of' in r: src = 'CP image of ' + NAMES[r['antiparticle_of']]
    ax.text(0, -.37, (f"identification: {st}" if not r.get('condition') else 'identification:\nConditional on the\nelectroweak conjecture') + (f"\n{src}" if src else ''), transform=ax.transAxes, fontsize=FS, va='top',
            color=S.INK if st in ('Ruled', 'Defined') else S.CONTEXT, style='normal' if st in ('Ruled', 'Defined') else 'italic')
NAMES = {r['id']: (f"${r['tex']}$" if r.get('tex') else r['name']) for r in d['rows']}
words = [r for r in d['rows'] if r['kind'] in ('word', 'operator')]
gens = [r for r in d['bring_generators']['rows'] if r['kind'] == 'word']
others = [r for r in d['rows'] if r['kind'] not in ('word', 'operator')] + [r for r in d['bring_generators']['rows'] if r['kind'] != 'word']
REVIEW = bool(os.environ.get('REVIEW'))  # review sheets carry a title and notes; the paper figure has only the caption
nc = 5; nr = (len(words) + nc - 1) // nc; U = 3.0; HD = 1.15 if REVIEW else .1; GAP = .8; STRIP = 1.5
H = HD + nr * U + GAP + U + STRIP
fig = plt.figure(figsize=(7.4, H))
def box(y_top_in, j):  # panel drawing box: top at y_top_in (inches from top), drawing 1.45 in tall
    return [.01 + j * .186, 1 - (y_top_in + 1.75) / H, .17, 1.45 / H]
for k, r in enumerate(words):
    i, j = divmod(k, nc); panel(fig.add_axes(box(HD + i * U, j)), r)
yg = HD + nr * U + GAP
fig.text(.01, 1 - (yg - .05) / H, 'Bring-surface generators; identification Open', fontsize=FS + 1, weight='bold', va='bottom')
for j, r in enumerate(gens): panel(fig.add_axes(box(yg + .25, j)), r, True)
strip = ['Rows that are not words:', '• quarks u, d, s, c, b, t: strand weights 2T₃ = ±1 with a generation index on the strands of B₃ (def:quark);\n   the antiquark is the CP image: dual weight plus mirror']
strip += [f"• {r['name']}: {re.sub(r' *\(20[0-9-]+\)', '', r.get('note', ''))}" + (f" ({r['block']})" if r.get('block') else '') + f"; identification {r['id_status']}" for r in others if r.get('family') != 'quark']
fig.text(.01, 1 - (yg + U + .1) / H, '\n'.join(strip), fontsize=FS, va='top', linespacing=1.4)
if REVIEW:
    fig.text(.01, 1 - .12 / H, 'Annex draft: the particle dictionary, generated from crates/qou-particles/catalogue.json', fontsize=FS + 2, weight='bold', va='top')
    fig.text(.01, 1 - .42 / H, 'Each word is drawn closed (left) and open (right). Under each: the topology of the closure, computed from the word\n(braidlib; SnapPy for 4₁ and the Borromean rings) and checked against every stored claim; then the\nidentification, why the word is that particle:\nRuled (owner ruling), Defined (a definition block); Conditional and Open in grey italic.', fontsize=FS, va='top')
os.makedirs(OUT, exist_ok=True)
for ext in ('svg', 'pdf'):
    plt.savefig(os.path.join(OUT, f'annex-grid.{ext}'), metadata={'Date': None} if ext == 'svg' else {'CreationDate': None, 'ModDate': None})
if os.environ.get('PREVIEW'): plt.savefig(os.path.join(OUT, 'annex-grid.png'), dpi=300)
print('ok')
