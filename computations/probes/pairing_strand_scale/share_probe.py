import json
from mpmath import mpf
q=mpf('1.1099785827513808'); y11=q**2/(q**2+1)**2; y2=1-y11
au=mpf('3.41065')/mpf('0.5'); al=mpf('2.68792')/mpf('0.5'); sf=mpf('6.07')
shift=lambda su,sl: au*(su-mpf(1)/2)-al*(sl-mpf(1)/2)
c={'E1':(y2,y2),'E2':(y2,mpf(1)/2),'E3':(mpf(1)/2,y2)}
out={'a_unlike':str(au)[:8],'a_like':str(al)[:8],'y2':str(y2)[:9]}
for k,(su,sl) in c.items():
    f=shift(su,sl)/sf; out[k]={'shift_MeV':str(shift(su,sl))[:8],'fraction':str(f)[:7],'passes':bool(mpf('0.8')<=f<=mpf('1.2'))}
json.dump(out,open('share.witness.json','w'),indent=1);print(out)
