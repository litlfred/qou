"""Regenerate everything from crates/qou-particles/catalogue.json (the one source), or with --check fail if any generated file is stale.
Order: check_dictionary (claims; writes dictionary.witness.json), then the annex grid, the ladder, the
simulator presets and tiles, and the Lean checks."""
import os, subprocess, sys, hashlib
HERE = os.path.dirname(os.path.abspath(__file__))
QOU = os.path.abspath(os.path.join(HERE, '..', '..', '..'))
GEN = ['check_dictionary.py', 'gen_annex_grid.py', 'gen_ladder.py', 'gen_presets.py', 'gen_lean.py']
OUTS = ['computations/figures/particle_dictionary/dictionary.witness.json', 'computations/figures/particle_dictionary/simulator-particles.json',
        'simulators/braid_closure.html', 'figures/particle-dictionary/annex-grid.svg', 'figures/particle-dictionary/ladder.svg', 'folio/quantum-observable-universe/lean/QOU/StandardModel/Particles/DictionaryChecks.lean']
def h(p):
    p = os.path.join(QOU, p); return hashlib.sha256(open(p, 'rb').read()).hexdigest() if os.path.exists(p) else None
before = {p: h(p) for p in OUTS}
for g in GEN: subprocess.run([sys.executable, os.path.join(HERE, g)], check=True)
if '--check' in sys.argv:
    stale = [p for p in OUTS if h(p) != before[p]]
    if stale: print('STALE:', *stale, sep='\n  '); sys.exit(1)
    print('all generated text files are current')
