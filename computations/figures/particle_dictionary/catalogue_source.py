"""Read the particle dictionary from the one source, crates/qou-particles/catalogue.json (owner card
2026-12-14, "Catalogue, with a JSON Schema"), validated against schemas/particle-catalogue/.

Returns the shape the figure, Lean and simulator generators use: rows in dictionary order with
0-indexed letters [[i, e], ...] (sigma_i^e), the Bring-generator table and the conventions. The catalogue's
letter i > 0 is sigma_{i-1}; i < 0 its inverse."""
import json, os
HERE = os.path.dirname(os.path.abspath(__file__))
QOU = os.environ.get('QOU', os.path.abspath(os.path.join(HERE, '..', '..', '..')))
CAT = os.path.join(QOU, 'crates/qou-particles/catalogue.json')
SCHEMA = os.path.join(QOU, 'schemas/particle-catalogue/particle-catalogue.schema.json')
BACK = {'rowKind': 'kind', 'idStatus': 'id_status', 'markovOf': 'markov_of', 'antiparticleOf': 'antiparticle_of', 'leanFlag': 'lean_flag',
        'weight2T3': 'weight_2T3', 'blockOf': 'block_of'}

def pairs(letters): return [[abs(x) - 1, 1 if x > 0 else -1] for x in letters]

def validate(cat):
    import jsonschema
    errs = list(jsonschema.Draft202012Validator(json.load(open(SCHEMA))).iter_errors(cat))
    if errs: raise SystemExit('catalogue.json fails its schema: ' + '; '.join(f"{list(e.absolute_path)}: {e.message}" for e in errs[:5]))

def row(pid, word, dd):
    r = {'id': pid}
    for k, v in dd.items():
        if k in ('order', 'terms'): continue
        r[BACK.get(k, k)] = v
    if word: r['strands'] = word['strands']; r['word'] = pairs(word['letters'])
    if 'terms' in dd:
        r['strands'] = dd['terms'][0]['strands']; r['terms'] = [{'coef': t['coef'], 'word': pairs(t['letters'])} for t in dd['terms']]
    r.setdefault('strands', None); r.setdefault('word', None)
    return r, dd['order']

def load():
    cat = json.load(open(CAT, encoding='utf-8')); validate(cat)
    rows = [row(p['id'], p.get('word'), p['dictionary']) for p in cat['particles'] if 'dictionary' in p]
    rows += [row(r['id'], r.get('word'), r['dictionary']) for r in cat.get('dictionaryRows', [])]
    rows = [r for r, _ in sorted(rows, key=lambda x: x[1])]
    bg = cat['bringGenerators']
    gens = [{'id': g['id'], 'name': g['name'], 'kind': 'word', 'strands': g['word']['strands'], 'word': pairs(g['word']['letters']),
             'closure': g['closure'], 'components': g['components'], 'id_status': g['idStatus']} for g in bg['rows']]
    conv = cat['dictionaryConventions']
    return {'rows': rows, 'bring_generators': {'ruling': bg['ruling'], 'rows': gens},
            'conventions': {'closure_names': conv['closureNames'], 'antiparticle': conv['antiparticle'], 'id_status': conv['idStatus']}}
