from support import *
RS=set(results); core={rid(l) for s in SP if s[4]=='core' for l in s[3]}
K=closure(core,S); K2=closure(core,S,T); R=rev(S);RT=rev(T)
real={'definition','proposition','theorem','lemma','corollary','conjecture','identification','algorithm'}
us=lambda i:{a for a in R[i]|RT[i] if L[a]['kind'] in real}
chs=lambda i:{L[a]['ch'] for a in us(i)}
rest=RS-K; broad={i for i in rest if len(chs(i))>=3}; left=rest-broad
un={i for i in left if not us(i)}
if __name__=='__main__':
    print('support',len(K&RS),'broad',len(broad),'left',len(left),'left w/o real user',len(un),'left reached by text',len(left&K2))
    for ch in ['nuclear-interactions','mass-habiro-plancherel','mass-archimedean-realisation','knots-particles-confinement']:
        X=[i for i in RS if L[i]['ch']==ch]; print(ch,len(X),sum(i in K for i in X),sum(i in broad for i in X),sum(i in left for i in X),sum(i in un for i in X))
