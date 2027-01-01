import sys; sys.path.insert(0,'.')
from graph import *; from spine import SP
def rid(l):
    c=byl.get(l,[]); assert len(c)==1,(l,c); return c[0]
if __name__=='__main__':
    bad=[l for s in SP for l in s[3] if len(byl.get(l,[]))!=1]; print('BAD',bad)
    SP=[(a,b,c,[l for l in d if l not in bad],e) for a,b,c,d,e in SP]
    RS=set(results)
    core={rid(l) for s in SP if s[4]=='core' for l in s[3]}
    for nm,E in(('uses',(S,)),('uses+text',(S,T))):
        K=closure(core,*E); print(nm,'core support results',len(K&RS),'of',len(RS),'blocks',len(K))
        for s in SP:
            me={rid(l) for l in s[3]}
            if s[4]=='ask': print('  +',s[0],s[2][:45],len((closure(me,*E)-K)&RS))
            elif nm=='uses':
                oth={rid(l) for t in SP if t[4]=='core' and t[0]!=s[0] for l in t[3]}
                print('  ',s[0],s[2][:50],'own support',len(closure(me,S)&RS),'only this',len((K-closure(oth,S))&RS))
    K=closure(core,S)
    c=C.Counter(L[i]['ch'] for i in K&RS); t=C.Counter(L[i]['ch'] for i in RS)
    for ch,n in t.most_common(): print(f'{ch:42}{n:5}{c[ch]:5}')
