from common import *
import statistics
print("POST-HOC diagnostic: uniform share s* that reproduces AME")
for (Z,N) in [(1,1),(1,2),(2,2),(3,3),(4,4),(6,6),(8,8),(10,10),(12,12),(14,14),(16,16),(20,20),(20,28),(26,30)]:
    if (Z,N) not in ame: continue
    try: e,c,co=parts(Z,N)
    except Exception as ex: print(Z,N,ex); continue
    S=mp.fsum(x[3] for x in e); s=(ame[(Z,N)]+co-c)/S
    tb=sum(x[0] for x in e)/len(e)
    print(Z+N,Z,N,"s*=",mp.nstr(s,4),"mean t=",round(tb,2),"cells=",mp.nstr(c,5),"edgesum=",mp.nstr(S,6))
