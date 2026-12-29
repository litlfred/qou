import re,os,json,subprocess,hashlib,sys
from concurrent.futures import ThreadPoolExecutor
BASE=sys.argv[1]
exec(open('/tmp/same.py').read().split('bad=[]')[0])
def old(f):
  r=subprocess.run(['git','show',f'{BASE}:{f}'],capture_output=True); return r.stdout if r.returncode==0 else None
def one(ts):
  b=ts[:-3]; att=f'test/attestations/block-qa/{b}.attestations.json'
  for f in (b+'.md',b+'-proof.md'):
    o=old(f)
    if os.path.exists(f) and (o is None or N(open(f).read())!=N(o.decode())): return 'NOT-SYMBOL-ONLY '+f
  for f in (b+'.lean',b+'.ts',b+'-proof.ts',b+'-proof.lean'):
    if os.path.exists(f) and N(old(f).decode().replace('\\\\','\\'))!=N(open(f).read().replace('\\\\','\\')): return 'SOURCE-CHANGED '+f
  h=hashlib.sha256(old(b+'.md')).hexdigest()[:12]
  es=[e for q in (b+'.qa.json',att) if os.path.exists(q) for e in json.load(open(q)).get('criteria',{}).get('proof-narrative-lean-equiv',[]) if e['reviewer']['kind'] in('agent','human') and 'heuristic' not in e['reviewer']['id'] and (e.get('field_hash') or {}).get('md')==h]
  es.sort(key=lambda e:e.get('reviewed_at',''))
  if not es or es[-1]['result']!='pass': return 'NO-CURRENT-PASS '+b
  p=es[-1]
  ev=(f"Carried over, not a fresh review. The pass of {p['reviewer']['id']} at {p.get('reviewed_at')} (md {h}) stands: since then only notation changed, "
      "the empty strand from a bold 1 to \\emptystrand and the unknot from 0_1, T_{1,0} or K_{0_1} to \\unknot. A script checked that the statement and proof text are otherwise identical, "
      "and that the Lean file is unchanged. Approved by the owner on decision card cmsg_01CLiYvjTLE97k3bqmy2GDQMPhEangbYq4JWSzGfjc6veb, 2026-12-29.")
  r=subprocess.run(['bun','run','folio/pipeline/qa-agent-entry.ts','--block',b+'.md','--criterion','proof-narrative-lean-equiv','--result','pass','--id','agent:notation-carry-over-2026-12-29','--evidence',ev],capture_output=True,text=True)
  return 'ok' if r.returncode==0 else 'ERR '+b+r.stderr[-200:]
L=re.findall(r'folio/\S+\.ts',open('/tmp/rc2.log').read())
with ThreadPoolExecutor(4) as ex: R=list(ex.map(one,L))
import collections
print(collections.Counter(r.split()[0] for r in R)); print(*[r for r in R if r!='ok'],sep='\n')
