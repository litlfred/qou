import json,re,collections as C
B=json.load(open('blocks.json'))
L={}
for b in B:
    b['id']=b['p']+':'+b['label']; L[b['id']]=b
byl=C.defaultdict(list)
for b in B: byl[b['label']].append(b['id'])
def res(x,p):
    if not isinstance(x,str): x=x.get('label','') if isinstance(x,dict) else ''
    x=x.lstrip('#')
    if x in L: return x
    if p+':'+x in L: return p+':'+x
    if len(byl.get(x,[]))==1: return byl[x][0]
    return None
strong=C.defaultdict(set); text=C.defaultdict(set); miss=C.Counter()
LK=re.compile(r'\]\(#([^)\s]+)\)|\]\{#([^}]+)\}')
for b in B:
    i=b['id']
    for u in b['uses']:
        r=res(u,b['p']); (strong[i].add(r) if r and r!=i else miss.update([str(u)]))
    for m in LK.finditer(b['md']):
        r=res(m[1] or m[2],b['p'])
        if r and r!=i: text[i].add(r)
# refterm by slug: try def:
    for m in re.finditer(r'refterm\[[^\]]*\]\{#([^}]+)\}',b['md']):
        x=m[1]; p,_,s=x.rpartition(':')
        for k in('def:','thm:','prop:'):
            r=res((p+':' if p else '')+k+s,b['p'])
            if r and r!=i: text[i].add(r); break
# fold proofs into parent
par={}
for b in B:
    if b['kind']=='proof' and b.get('of'):
        r=res(b['of'],b['p']); 
        if r: par[b['id']]=r
# most proofs are named by their result (`proofs: [...]`) and carry no `of`
for b in B:
    for x in b.get('proofs') or []:
        r=res(x,b['p'])
        if r and L[r]['kind']=='proof': par.setdefault(r,b['id'])
for b in B:
    if b['kind']=='proof' and b['id'] not in par:
        for u in b['uses']:
            r=res(u,b['p'])
            if r and r.split(':')[-1]==b['id'].split(':')[-1]: par[b['id']]=r; break
def fold(E):
    F=C.defaultdict(set)
    for a,S in E.items():
        for t in S:
            a2,t2=par.get(a,a),par.get(t,t)
            if a2!=t2: F[a2].add(t2)
    return F
S=fold(strong); T=fold(text)
RES={'proposition','theorem','lemma','corollary'}
results=[b['id'] for b in B if b['kind'] in RES]
def closure(roots,*E):
    seen=set(roots); st=list(roots)
    while st:
        a=st.pop()
        for e in E:
            for t in e.get(a,()):
                if t not in seen: seen.add(t); st.append(t)
    return seen
def rev(E):
    R=C.defaultdict(set)
    for a,X in E.items():
        for t in X: R[t].add(a)
    return R
words=lambda b: len(b['md'].split())
