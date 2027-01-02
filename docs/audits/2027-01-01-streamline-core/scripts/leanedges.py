"""Dependencies between blocks through Lean: declaration A mentions declaration B, possibly through helpers."""
import os,re,glob,json,collections as C,sys
from graph import L,res,par
ROOT=sys.argv[1] if len(sys.argv)>1 else '../../../../folio/quantum-observable-universe/lean'
files={}
FOLIO=os.path.abspath(ROOT+'/../..')
MC=os.path.abspath(FOLIO+'/../.lake/packages/mathlibContrib/MathlibContrib')
skip={'.lake','.git','node_modules','Transcendental_generated'}
def walk(root,pre=''):
    for d,ds,fs in os.walk(root):
        ds[:]=[x for x in ds if x not in skip and not (pre and x=='lean')]
        for x in fs:
            if x.endswith('.lean'):
                f=os.path.join(d,x); files[pre+os.path.relpath(f,root)[:-5].replace('/','.')]=f
walk(ROOT); walk(MC)
for p in ('meqou-foundations','meqou-geometry-and-mass','meqou-standard-model','meqou-empirics','meqou-annexes'): walk(FOLIO+'/'+p,p+'.')
DECL=re.compile(r'^(?:@\[[^\]]*\]\s*)*(?:(?:private|protected|noncomputable|partial|unsafe|scoped|nonrec)\s+)*(theorem|lemma|def|abbrev|structure|class|inductive|instance|opaque|axiom)\s+([^\s:({\[⦃]+)',re.M)
TOK=re.compile(r"[A-Za-z_\u0370-\u03ff\u2070-\u209f][\w'\u0370-\u03ff\u2070-\u209f]*(?:\.[\w'\u0370-\u03ff\u2070-\u209f]+)*")
decls={}; imp={}
for m,f in files.items():
    s=open(f,encoding='utf8',errors='ignore').read()
    s=re.sub(r'/-.*?-/',lambda x:'\n'*x[0].count('\n'),s,flags=re.S); s=re.sub(r'--.*','',s)
    imp[m]=[x for x in re.findall(r'^(?:public )?import (?:all )?(\S+)',s,re.M) if x in files]
    ev=[(x.start(),'ns',x[1]) for x in re.finditer(r'^namespace\s+(\S+)',s,re.M)]+[(x.start(),'sec',x[1] or '') for x in re.finditer(r'^(?:noncomputable )?section\b[ \t]*(\S*)',s,re.M)]+[(x.start(),'end',x[1] or '') for x in re.finditer(r'^end\b[ \t]*(\S*)',s,re.M)]+[(x.start(),'d',x[2]) for x in DECL.finditer(s)]
    ev.sort(); st=[]
    for k,(p,t,n) in enumerate(ev):
        if t in('ns','sec'): st.append((t,n))
        elif t=='end': st and st.pop()
        else:
            e=ev[k+1][0] if k+1<len(ev) else len(s)
            full='.'.join([a for z,a in st if z=='ns']+[n]) if not n.startswith('_root_.') else n[7:]
            decls[full]=(m,s[p:e])
last=C.defaultdict(list)
for d in decls: last[d.rsplit('.',1)[-1]].append(d)
clo={}
def iclo(m):
    if m in clo: return clo[m]
    seen={m}; q=[m]
    while q:
        for y in imp[q.pop()]:
            if y not in seen: seen.add(y); q.append(y)
    clo[m]=seen; return seen
def cand(tok,m,me):
    c=[d for d in last.get(tok.rsplit('.',1)[-1],()) if d!=me and (d==tok or d.endswith('.'+tok)) and decls[d][0] in iclo(m)]
    if len(c)>1:
        b=[d for d in c if decls[d][0]==m]; c=b or c
        ns=me.rsplit('.',1)[0]; c=sorted(c,key=lambda d:-len(os.path.commonprefix([d,ns])))[:1]
    return c
memo={}
def uses(d):
    if d not in memo:
        m,s=decls[d]; memo[d]={c for t in set(TOK.findall(s)) for c in cand(t,m,d)}
    return memo[d]
MISS=[]; blk=C.defaultdict(set); own=C.defaultdict(set); nf=0; n=0
for i,b in L.items():
    for r in re.split(r'[\s,]+',b.get('lean') or ''):
        r=r.split(':')[-1]
        if not r: continue
        n+=1; c=[r] if r in decls else [d for d in last.get(r.rsplit('.',1)[-1],()) if d.endswith(r.split('QOU.')[-1])][:1]
        if not c: nf+=1; MISS.append(r); continue
        t=par.get(i,i); own[t].add(c[0]); blk[c[0]].add(t)
E=C.defaultdict(set)
for i,ds in own.items():
    seen=set(ds); q=list(ds)
    while q:
        for y in uses(q.pop()):
            if y in seen: continue
            seen.add(y)
            if blk.get(y): E[i]|=blk[y]-{i}
            else: q.append(y)
json.dump({i:sorted(decls[d][0] for d in ds) for i,ds in own.items()},open('lean-home.json','w'))
json.dump({k:sorted(v) for k,v in E.items()},open('lean-edges.json','w'))
print('files',len(files),'decls',len(decls),'lean refs',n,'not found',nf,'blocks with lean',len(own),'edges',sum(map(len,E.values())))
print(MISS[::max(1,len(MISS)//12)][:12])
