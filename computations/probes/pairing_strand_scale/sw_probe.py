from mpmath import mp,mpf
mp.dps=30
q=mpf('1.1099785827513808'); n=lambda k:(q**k-q**-k)/(q-1/q)
y11=q**2/(q**2+1)**2;y2=1-y11
rel=lambda a,b:abs(a-b)/b
S1=n(3)*n(4)/n(2)/n(3)**2; S2=n(3)/n(3)**2; S3=n(3)/n(2)**2
import json
out={'y11':mp.nstr(y11,12),'y2':mp.nstr(y2,12),
 'S1':{'v':mp.nstr(S1,10),'rel_vs_y2':mp.nstr(rel(S1,y2),4)},
 'S2':{'v':mp.nstr(S2,10),'rel_vs_y11':mp.nstr(rel(S2,y11),4)},
 'S3':{'v':mp.nstr(S3,12),'rel_vs_y2':mp.nstr(rel(S3,y2),4)},
 'identity_N2':'[3]/[2]^2 = 1 - q^2/(q^2+1)^2 exactly (since [2]^2 = [3]+1)',
 'dimq27_over_dimq_S2_isospin':mp.nstr(mpf('29.4297421835')/n(3),8)}
json.dump(out,open('sw.witness.json','w'),indent=1);print(out)
