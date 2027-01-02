import json,re
S='${SCRATCH}/'
LOG={'definition','theorem','proposition','lemma','corollary','proof','algorithm'}
st=lambda l: re.sub(r'^meqou-[a-z-]+:','',l)
def go(n):
    m=json.load(open(S+n)); O={c['dir']:i for i,c in enumerate(m['chapters'])}; by={}
    for x in m['blocks']: by.setdefault(x['label'],x)
    pos={id(x):i for i,x in enumerate(m['blocks'])}
    f=set();ins=set()
    for x in by.values():
        if x['kind'] not in LOG or x['ch'] in('introduction','authors-note'): continue
        for u in map(st,x['uses']):
            if u in by and u!=x['label'] and not u.startswith('rem:glossary'):
                a,b=O[x['ch']],O[by[u]['ch']]
                if a<b: f.add((x['label'],u))
                elif a==b and pos[id(x)]<pos[id(by[u])]: ins.add((x['label'],u))
    return f,ins,set(by),sum(len(x['uses']) for x in m['blocks'])
a,b=go('tq.json'),go('tp.json')
print('between',len(a[0]),len(b[0]),'new',b[0]-a[0]); print('inside',len(a[1]),len(b[1]),'new',b[1]-a[1]); print('labels',a[2]==b[2],'uses',a[3],b[3])
print(sorted(a[1]-b[1]))
