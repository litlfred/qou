import json
from mpmath import mpf
q=mpf('1.1099785827513808'); y11=q**2/(q**2+1)**2; y2=1-y11
d={k:mpf(str(v)) for k,v in json.load(open('rep.witness.json'))['q'].items()}
r={'y11':y11,'y2':y2}
M1=d['27']/d['8']**2; M2=d['27']/(d['1']+d['8']+d['27']); M3=1-M2
rel=lambda a,b:abs(a-b)/b
res={'y11':str(y11)[:10],'y2':str(y2)[:10],'M1':{'v':str(M1)[:8],'vs_y2':str(rel(M1,y2))[:7],'vs_y11':str(rel(M1,y11))[:7]},
 'M2':{'v':str(M2)[:8],'vs_y2':str(rel(M2,y2))[:7]},'M3':{'v':str(M3)[:8],'vs_y11':str(rel(M3,y11))[:7]}}
res['match_le_2pct']={'M1':bool(min(rel(M1,y2),rel(M1,y11))<=0.02),'M2':bool(rel(M2,y2)<=0.02),'M3':bool(rel(M3,y11)<=0.02)}
json.dump(res,open('count.witness.json','w'),indent=1);print(res)
