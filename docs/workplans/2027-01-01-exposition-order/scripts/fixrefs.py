# repair references whose label now lives in another paper. usage: fixrefs.py [--write]
import re,glob,os,sys,collections
W='--write' in sys.argv
papers=[d for d in os.listdir('folio') if d.startswith('meqou-')]
lab=collections.defaultdict(set); term=collections.defaultdict(set); base=collections.defaultdict(set)
files=[f for p in papers for f in glob.glob(f'folio/{p}/**/*.ts',recursive=True)+glob.glob(f'folio/{p}/**/*.md',recursive=True)]
# blocks reachable = every .ts
for f in files:
    p=f.split('/')[1]; t=open(f).read()
    if f.endswith('.ts'):
        for m in re.finditer(r'\blabel:\s*"([^"]+)"',t): lab[m[1]].add(p)
        for m in re.finditer(r'\bdefines:\s*\[(.*?)\]',t,re.S):
            for x in re.findall(r'"([^"]+)"',m[1]): term[x].add(p)
        for m in re.finditer(r'\brenamedFrom:\s*\[(.*?)\]',t,re.S):
            for x in re.findall(r'"([^"]+)"',m[1]): lab[x].add(p)
    else:
        for m in re.finditer(r':defterm\[[^\]]*\]\{#([^}]+)\}',t): term[m[1]].add(p)
        base[os.path.basename(f)].add(f)
kinds='def|prop|thm|lem|cor|rem|conj|prf|sec|chap|app|fig|tbl|tab|prose|sim|alg|eq|ex|intro|hyp|axm'
chg=collections.Counter(); bad=[]
SK=set(map(tuple,__import__('json').load(open('${SCRATCH}/skip.json')))) if os.path.exists('${SCRATCH}/skip.json') and '--dump' not in sys.argv else set()
FL=set()
def res(ref,p,idx):
    r=res0(ref,p,idx)
    if r:
        if (p,ref) in SK: return None
        FL.add((p,ref))
    return r
def res0(ref,p,idx):
    m=re.match(r'(meqou-[a-z-]+):(.*)$',ref)
    q,l=(m[1],m[2]) if m else (p,ref)
    ok=idx.get(l)
    if not ok: return None
    if q in ok:
        return l if (m and q==p and FIXSELF) else None
    if len(ok)==1:
        d=next(iter(ok)); return l if d==p else f'{d}:{l}'
    bad.append((p,ref,sorted(ok))); return None
FIXSELF='--self' in sys.argv
for f in files:
    p=f.split('/')[1]; t=o=open(f).read()
    def sub(idx):
        def g(m):
            r=res(m[2],p,idx)
            if r: chg[f]+=1; return m[1]+r+m[3]
            return m[0]
        return g
    if f.endswith('.md'):
        t=re.sub(r'(:refterm\[(?:[^\]]|\](?!\{))*\]\{#)([^}\s]+)(\})',sub(term),t)
        t=re.sub(r'(\]\(#)([^)\s]+)(\))',sub(lab),t)
        t=re.sub(r'(\\(?:ref|eqref|cref)\{)([^}]+)(\})',sub(lab),t)
        def rel(m):
            x=m[2]
            if x.startswith(('http','/')) : return m[0]
            if os.path.exists(os.path.join(os.path.dirname(f),x)): return m[0]
            c=base.get(os.path.basename(x),set())
            if len(c)==1:
                chg[f]+=1; return m[1]+os.path.relpath(next(iter(c)),os.path.dirname(f))+m[3]
            bad.append((f,'REL '+x,sorted(c))); return m[0]
        t=re.sub(r'(\]\()([^)#\s]+\.md)((?:#[^)]*)?\))',rel,t)
    else:
        t=re.sub(r'(")((?:meqou-[a-z-]+:)?(?:'+kinds+r'):[^"\s]+)(")(?!\s*:)',lambda m: m[0] if re.search(r'\blabel:\s*$',t[:m.start()][-12:]) else sub(lab)(m),t)
    if t!=o and W: open(f,'w').write(t)
print(sum(chg.values()),'refs in',len(chg),'files');
for f,n in chg.most_common(): print(n,f)
print('BAD'); [print(b) for b in bad[:60]]

if '--dump' in sys.argv: __import__('json').dump(sorted(FL),open('${SCRATCH}/skip.json','w'))
