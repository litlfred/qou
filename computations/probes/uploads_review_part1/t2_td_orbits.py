"""T2 (PREREGISTERED): Td-orbit closures of FCC sites around the tetrahedral hole (1/2,1/2,1/2).
Sites: integer (x,y,z), x+y+z even. d = p - c. Td acting on d: coordinate permutations x even sign changes.
Orderings: Euclidean and taxicab. Report cumulative counts at orbit boundaries; compare to the Td-magic
list; null = random orbit order."""
import itertools, random, math
from fractions import Fraction as F
c=(F(1,2),)*3
R=7
pts=[(x,y,z) for x in range(-R,R+1) for y in range(-R,R+1) for z in range(-R,R+1) if (x+y+z)%2==0]
ops=[]
for perm in itertools.permutations(range(3)):
    for s in itertools.product([1,-1],repeat=3):
        if s[0]*s[1]*s[2]==1: ops.append((perm,s))
def act(d,op): perm,s=op; return tuple(s[i]*d[perm[i]] for i in range(3))
seen=set(); orbits=[]
for p in pts:
    d=tuple(2*(F(p[i])-c[i]) for i in range(3))  # integer odd triples
    if d in seen: continue
    orb={act(d,o) for o in ops}; seen|=orb; orbits.append(sorted(orb))
def norms(orb):
    d=orb[0]; return (sum(v*v for v in d), sum(abs(v) for v in d))
targets=[16,20,32,40,56,70,90,112,136]
def run(key,label):
    o=sorted(orbits,key=lambda ob:(norms(ob)[key],len(ob)))
    cum=[];t=0
    for ob in o:
        t+=len(ob);cum.append(t)
        if t>150:break
    hits=[t for t in cum if t in targets]
    return cum,hits
for key,label in ((0,'euclid'),(1,'taxicab')):
    cum,h=run(key,label)
    print(label,'boundaries <=140:',[t for t in cum if t<=140]);print('  hits',h, 'matched',len(set(h)),'of 9')
# null: random order of the same orbits (those with norm class <=~ size)
random.seed(1)
base=[len(o) for o in orbits if norms(o)[0]<=60]
import statistics
cnt=[]
for _ in range(20000):
    random.shuffle(base);t=0;m=set()
    for s in base:
        t+=s
        if t in targets:m.add(t)
        if t>140:break
    cnt.append(len(m))
print('null (random orbit order) mean matches',statistics.mean(cnt),'P(>=5)',sum(c>=5 for c in cnt)/len(cnt))
print('orbit sizes in euclid order',[len(o) for o in sorted(orbits,key=lambda ob:norms(ob)[0])][:14])
