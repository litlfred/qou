import subprocess as sp,re,collections,json,difflib
from concurrent.futures import ThreadPoolExecutor as T
g=lambda *a:sp.run(['git',*a],capture_output=True,text=True).stdout
P=[22427,22429,22431,22432,22433,22438,22439,22441,22443,22446,22447,22448,22454,22470]
def one(n):
    r=json.loads(sp.run(['gh','api',f'repos/litlfred/qou/pulls/{n}'],capture_output=True,text=True).stdout);return n,r['merged_at'],r['merge_commit_sha'],r['title']
with T(7) as t: M=list(t.map(one,P))
C=collections.Counter();F=collections.defaultdict(set);allf=set()
tok=re.compile(r"\\?[A-Za-zÀ-ÿ'’–-]+|\d+|\S")
for n,d,c,ti in M:
    print(n,d,c[:10],ti[:70])
    for f in g('diff','--name-only',c+'^1',c,'--','folio/*.md').split():
        allf.add(f);a=g('show',c+'^1:'+f);b=g('show',c+':'+f);A,B=tok.findall(a),tok.findall(b)
        for o,i,j,k,l in difflib.SequenceMatcher(None,A,B,autojunk=False).get_opcodes():
            if o!='equal':
                x=(' '.join(A[i:j]).lower(),' '.join(B[k:l]).lower());C[x]+=1;F[x].add(f)
print(len(allf),'pages',sum(C.values()),'edits',len(C),'kinds')
for (a,b),k in C.most_common(70):print(k,len(F[a,b]),'|',a[:60],'=>',b[:60])
json.dump([[a,b,k,sorted(F[a,b])] for (a,b),k in C.most_common()],open('/tmp/claude-0/s/721148318585/scratchpad/swaps.json','w'))
