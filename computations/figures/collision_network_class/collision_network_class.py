"""Figure: two nucleons and their bond as one signed electrical network (class level).

Owner ruling 2026-12-22 (card): "Signed network, class level". Every number comes from the
probe code: computations/probes/electrical_collision_network_probe.py (make_two_nucleon_letters,
build_tait_black_network, eff_res_fraction) with the Goldman-Kauffman signed conductance of
computations/probes/collision_network_class_level/class_level_probe.py: c = s*k, s the crossing
sign, k = +1 across a white strip (horizontal edge), -1 inside a black strip (vertical edge).
Exact rationals; no calibrated input. Usage: collision_network_class.py <qou checkout> <outdir> [--provenance]
With --provenance (outdir = figures/), writes figures/collision-network-class.provenance.json.
"""
import sys, json, importlib.util, pathlib
from fractions import Fraction
QOU, OUT = pathlib.Path(sys.argv[1]), pathlib.Path(sys.argv[2])
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[1]))
spec = importlib.util.spec_from_file_location("ecn", QOU / "computations/probes/electrical_collision_network_probe.py")
P = importlib.util.module_from_spec(spec); spec.loader.exec_module(P)
import matplotlib; matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.patches import Rectangle
from matplotlib.lines import Line2D
import qou_figure_style as S
S.apply(); plt.rcParams.update({'font.size': 8.5})

N0, N1, BD = S.CATEGORICAL[0], S.CATEGORICAL[1], S.CATEGORICAL[2]
POS, NEG = S.CATEGORICAL[3], S.CATEGORICAL[4]
COL = {'core0_spectator': N0, 'core0_contact': N0, 'core1_spectator': N1, 'core1_contact': N1, 'bridge': BD}
PROBE_OUT = json.load(open(QOU / "computations/probes/collision_network_class_level/class_level_probe.out.json"))

def signed(e):
    return e['sign'] * (1 if e['kind'] == 'horizontal_bridge' else -1)

def run(m):
    L = P.make_two_nucleon_letters(3, 3, m)
    net = P.build_tait_black_network(6, L, Fraction(1), Fraction(1))
    edges = [(e['u'], e['v'], Fraction(signed(e))) for e in net['edges']]
    s, t = net['bot_terminals'][1], net['bot_terminals'][5]
    r = P.eff_res_fraction(len(net['vertices']), edges, s, t)
    row = PROBE_OUT['words'][f'W(3,3;{m})']
    assert str(r) == row['signed']['R_eff_word'] and row['signed']['distinct_values'] == 1, (m, r)
    return L, net, r, row['n_representatives']

def panel(ax, m):
    L, net, r, nrep = run(m); nL = len(L); top = nL + 1
    splits = {k: [i for i, (g, s, sec) in enumerate(L, 1) if g % 2 == 0 and g + 1 == k] for k in (1, 3, 5)}
    reg = {}
    for v in net['vertices']:
        lo = v['layer']; nxt = [i for i in splits[v['strip']] if i > lo]; reg[v['id']] = (v['strip'], lo, nxt[0] if nxt else top)
    src, dst = net['bot_terminals'][1], net['bot_terminals'][5]
    for vid, (k, lo, hi) in reg.items():
        y0 = lo + (.5 if lo else 0); y1 = hi - (.5 if hi < top else 0)
        ax.add_patch(Rectangle((k - 1 + .12, y0 + .06), .76, y1 - y0 - .12, fc=S.FILL_A,
                               ec=S.INK if vid in (src, dst) else 'none', lw=1.2, zorder=0))
    for i, (g, s, sec) in enumerate(L, 1):
        ax.add_patch(Rectangle((5.35, i - .5), .14, 1, fc=COL[sec], ec='white', lw=.4, zorder=1))
    lw = S.LW['context']
    for i, (g, s, sec) in enumerate(L, 1):
        for x in range(6):
            if x not in (g, g + 1):
                ax.plot([x, x], [i - .5, i + .5], color=S.INK, lw=lw, zorder=2, solid_capstyle='butt')
        over = ((g, i - .5), (g + 1, i + .5)) if s > 0 else ((g + 1, i - .5), (g, i + .5))
        (a, b), (c, d) = ((g + 1, i - .5), (g, i + .5)) if s > 0 else ((g, i - .5), (g + 1, i + .5))
        ax.plot(*zip(*over), color=S.INK, lw=lw, zorder=3)
        ax.plot([a, a + (c - a) * .34], [b, b + (d - b) * .34], color=S.INK, lw=lw, zorder=3)
        ax.plot([a + (c - a) * .66, c], [b + (d - b) * .66, d], color=S.INK, lw=lw, zorder=3)
    for x in range(6):
        ax.plot([x, x], [0, .5], color=S.INK, lw=lw); ax.plot([x, x], [nL + .5, top], color=S.INK, lw=lw)
    npos = nneg = 0
    for e in net['edges']:
        i = e['id'] + 1; cx = e['gen'] + .5; c = signed(e)
        seg = ([cx, cx], [i - .42, i + .42]) if e['kind'] == 'vertical_split' else ([cx - .62, cx + .62], [i, i])
        ax.plot(*seg, color=POS if c > 0 else NEG, lw=2.2, ls='-' if c > 0 else (0, (2, 1.2)), zorder=4, solid_capstyle='butt')
        npos += c > 0; nneg += c < 0
    for t, lab, dx in ((src, 'in', -.15), (dst, 'out', .15)):
        k, lo, hi = reg[t]
        ax.text(k - .5 + dx, hi + .25 if hi < top else top + .15, lab + ' (top)', ha='center', va='bottom', fontsize=8)
    ax.set_xlim(-.3, 5.7); ax.set_ylim(-.3, 30.2); ax.set_aspect('equal'); ax.axis('off')
    frac = f"{r.numerator}/{r.denominator}" if r.denominator != 1 else f"{r.numerator}"
    ax.text(-.25, 29.9, f"bond exponent $m={m}$", fontsize=9, va='top', weight='bold')
    ax.text(-.25, 28.6, f"$R_{{\\rm eff}} = {frac}$\nsame on all {nrep}\nrepresentatives tested", fontsize=8, va='top')
    return dict(m=m, vertices=len(net['vertices']), edges=len(net['edges']), positive_edges=npos, negative_edges=nneg,
                r_eff=str(r), representatives=nrep)

fig, axs = plt.subplots(1, 3, figsize=(7.0, 7.8))
W = [panel(ax, m) for ax, m in zip(axs, (1, 2, 3))]
h = [Rectangle((0, 0), 1, 1, fc=N0), Rectangle((0, 0), 1, 1, fc=N1), Rectangle((0, 0), 1, 1, fc=BD),
     Rectangle((0, 0), 1, 1, fc=S.FILL_A), Line2D([], [], color=POS, lw=2.2), Line2D([], [], color=NEG, lw=2.2, ls=(0, (2, 1.2)))]
fig.legend(h, ['nucleon 0: $(\\sigma_0\\sigma_1^{-1})^3$', 'nucleon 1: $(\\sigma_3\\sigma_4^{-1})^3$',
               'bond: $(\\sigma_2\\sigma_3^{-1}\\sigma_1^{-1}\\sigma_2^{-1})^m$ ', 'node = one shaded region',
               'edge, conductance $+1$', 'edge, conductance $-1$'],
           loc='lower center', ncol=3, frameon=False, fontsize=8, handlelength=1.8, columnspacing=1.2)
fig.text(.01, .985, "Two nucleons joined by a bond, as one signed network (class level)", fontsize=10, weight='bold', va='top')
fig.text(.01, .955, "Read the braid bottom to top. Each crossing is a conductor of $\\pm1$: its crossing sign times the side of the\n"
         "shading it crosses (Goldman–Kauffman). With these signs the effective resistance between the marked\n"
         "regions is the same on every tested rewriting of the word (insertions, braid relations, commutations; computed).\n"
         "The values are negative, so no energy principle holds and no currents or power shares are drawn.",
         fontsize=8, va='top', linespacing=1.35)
plt.subplots_adjust(left=.0, right=1, top=.85, bottom=.1, wspace=.0)
OUT.mkdir(parents=True, exist_ok=True); out = OUT / 'collision-network-class'
md = {'Date': None}
plt.savefig(str(out) + '.svg', metadata=md); plt.savefig(str(out) + '.pdf', metadata={'CreationDate': None, 'ModDate': None})
if '--provenance' in sys.argv:
    import hashlib, subprocess, datetime
    sha = lambda p: hashlib.sha256(open(QOU / p, 'rb').read()).hexdigest()
    gen = 'computations/figures/collision_network_class/collision_network_class.py'
    files = [gen, 'computations/figures/qou_figure_style.py', 'computations/probes/electrical_collision_network_probe.py',
             'computations/probes/collision_network_class_level/class_level_probe.out.json']
    dirty = subprocess.run(['git', '-C', str(QOU), 'status', '--porcelain', '--'] + files, capture_output=True, text=True).stdout.split()
    commit = subprocess.run(['git', '-C', str(QOU), 'rev-parse', 'HEAD'], capture_output=True, text=True).stdout.strip()
    svg = 'figures/collision-network-class.svg'; today = datetime.datetime.now(datetime.timezone.utc)
    rec = {
     '$schema': 'qou-figure-provenance/v1',
     '@context': json.load(open(QOU / 'figures/facet-split-net-depth2.provenance.json'))['@context'],
     'id': 'fig:collision-network-class', 'type': 'prov:Entity',
     'title': 'Two nucleons and a bond as one signed network (class level), m = 1, 2, 3',
     'generator': {'kind': 'script', 'title': 'Class-level collision network figure', 'path': gen, 'commit': commit,
                   'uncommittedChanges': [f for f in dirty if f.endswith(('.py', '.json'))],
                   'files': {f: sha(f) for f in files}, 'engine': 'python3 + matplotlib'},
     'view': None, 'params': {'strands': 6, 'k0': 3, 'k1': 3, 'm': [1, 2, 3], 'conductance': 'sign * (+1 across white, -1 inside black)'},
     'seed': None, 'lean': [], 'uses': ['prop:electrical-collision-rewrite-bridge'], 'empiricalInputs': False,
     'output': {'path': svg, 'pdf': 'figures/collision-network-class.pdf', 'mime': 'image/svg+xml', 'sha256': sha(svg)},
     'panels': W,
     'generatedAt': today.strftime('%Y-%m-%dT%H:%M:%SZ'),
     'generatedBy': gen + ' --provenance',
     'generatedWith': None,
    }
    # Same line as simulators/lib/figure-provenance.js generatedWith(), which the checker compares.
    fv = lambda v: ('on' if v else 'off') if isinstance(v, bool) else (','.join(map(str, v)) if isinstance(v, list) else str(v))
    g = rec['generator']; pl = ', '.join(f"{k} = {fv(rec['params'][k])}" for k in sorted(rec['params']))
    rec['generatedWith'] = '; '.join([f"Generated with: {g['title']}, {pl}", f"{g['path']} at {g['commit'][:7]} ({g['engine']})",
        'no random seed', f"output sha256 {rec['output']['sha256'][:12]}", rec['generatedAt'][:10]]) + '.'
    json.dump(rec, open(QOU / 'figures/collision-network-class.provenance.json', 'w'), indent=2, ensure_ascii=False)
print([w['r_eff'] for w in W])
