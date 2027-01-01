import json,sys,collections
S='${SCRATCH}/'
old,new,title,intro=sys.argv[1:5]
V={'meqou-foundations':'Volume 0','meqou-geometry-and-mass':'Volume 1','meqou-standard-model':'Volume 2','meqou-empirics':'Volume 3','meqou-annexes':'Annexes'}
def L(f): return {x['label']:x for x in json.load(open(S+f))['blocks'] if x.get('label')}
a,b=L(old),L(new); g=collections.OrderedDict()
for l,x in b.items():
    o=a.get(l)
    if o and o['paper']!=x['paper']: g.setdefault((o['paper'],o['ch'],x['paper'],x['ch']),[]).append(l)
n=sum(map(len,g.values())); out=[f'\n## {title}\n',intro.replace('{n}',str(n)),'','| Old address | New address | Labels |','|---|---|---|']
for (p,c,q,d),ls in g.items(): out.append(f'| {V[p]}, `{p}:`, chapter `{c}` | {V[q]}, `{q}:`, chapter `{d}` | '+', '.join(f'`{l}`' for l in ls)+' |')
p='docs/reorganization-map.md'; t=open(p).read().rstrip('\n'); open(p,'w').write(t+'\n'+'\n'.join(out)+'\n'); print(n,[ (k,len(v)) for k,v in g.items()])
