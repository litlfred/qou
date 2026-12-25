"""Simulator data from crates/qou-particles/catalogue.json: <option> presets for simulators/braid_closure.html (format
"n|s0 s1^-1 ...") and simulator-particles.json, the particle tiles the knot_periodic_table.html rebuild will read."""
import json, os, sys, html, re
HERE = os.path.dirname(os.path.abspath(__file__))
QOU = os.environ.get('QOU', os.path.abspath(os.path.join(HERE, '..', '..', '..')))
sys.path.insert(0, HERE)
from catalogue_source import load  # the one source: crates/qou-particles/catalogue.json
d = load()
wit = json.load(open(os.path.join(HERE, 'dictionary.witness.json')))
def word(w): return ' '.join(f's{i}' + ('' if e > 0 else '^-1') for i, e in w)
opts, tiles = ['<option value="">—</option>'], []
for r in d['rows'] + d['bring_generators']['rows']:
    if r['kind'] != 'word': continue
    lab = f"{r['name']} ({r['closure']}, {r['id_status']})"
    opts.append(f'<option value="{r["strands"]}|{word(r["word"])}">{html.escape(lab)}</option>')
    tiles.append({'id': r['id'], 'name': r['name'], 'tex': r.get('tex'), 'family': r.get('family', 'bring-generator'), 'strands': r['strands'],
                  'word': word(r['word']), 'closure': r['closure'], 'components': wit[r['id']]['components'], 'lk': wit[r['id']]['lk'],
                  'writhe': wit[r['id']]['writhe'], 'id_status': r['id_status'], 'block': r.get('block'), 'antiparticle_of': r.get('antiparticle_of')})
sim = os.path.join(QOU, 'simulators', 'braid_closure.html'); page = open(sim, encoding='utf-8').read()
B, E = '<!-- BEGIN GENERATED particle presets (gen_presets.py) -->', '<!-- END GENERATED particle presets -->'
block = B + '\n    ' + '\n    '.join(opts[1:]) + '\n    ' + E
page = re.sub(re.escape(B) + '.*?' + re.escape(E), lambda m: block, page, flags=re.S) if B in page else page.replace('<option value="">—</option>', '<option value="">—</option>\n    ' + block, 1)
open(sim, 'w', encoding='utf-8').write(page)
json.dump({'generated_from': 'crates/qou-particles/catalogue.json', 'tiles': tiles}, open(os.path.join(HERE, 'simulator-particles.json'), 'w'), indent=1, ensure_ascii=False)
print(len(opts) - 1, 'presets')
