s = open('app.js').read()
def r(a, b):
    global s
    assert s.count(a) == 1, (s.count(a), a)
    s = s.replace(a, b)
# even spacing first, so that joints between pieces do not look like sharp bends
r("function strand(g,s){const P=s.p.map(p=>V(...p))", """function even(p,cl){const q=cl?[...p,p[0]]:p,L=[0];for(let i=1;i<q.length;i++)L.push(L[i-1]+Math.hypot(q[i][0]-q[i-1][0],q[i][1]-q[i-1][1],q[i][2]-q[i-1][2]));const n=Math.max(8,Math.round(L.at(-1)/.03)),o=[];let j=1;for(let i=0;i<=n;i++){const d=L.at(-1)*i/n;while(j<q.length-1&&L[j]<d)j++;const t=(d-L[j-1])/(L[j]-L[j-1]||1);o.push([0,1,2,3].map(k=>(q[j-1][k]||0)+((q[j][k]||0)-(q[j-1][k]||0))*t))}if(cl)o.pop();
 const m=3,g=i=>cl?o[(i+o.length)%o.length]:o[i];return o.map((v,i)=>!cl&&(i<m||i>=o.length-m)?v:[0,1,2,3].map(k=>{let a=0;for(let e=-m;e<=m;e++)a+=g(i+e)[k];return a/(2*m+1)}))}
function strand(g,s){if(!s.rigid)s={...s,p:even(s.p,s.closed)};const P=s.p.map(p=>V(...p))""")
i = s.index("const cap=[];"); j = s.index(" for(let i=0;i<=N;i++){const p=at(i),T=", i)
s = s[:i] + """const cap=[],m=7,far=W*1.05;
 for(let i=0;i<=N;i++){if(!cl&&(i<m||i>N-m)){cap.push(far);continue}const b=at(i),u=b.clone().sub(at(i-m)),v=at(i+m).clone().sub(b),l=(u.length()+v.length())/2;cap.push(Math.min(far,.8*l/Math.max(1e-4,u.angleTo(v))))}
 const gg=(f,i)=>{let t=0,w=0;for(let k=-14;k<=14;k++){const q=i+k;if(!cl&&(q<0||q>N))continue;const e=Math.exp(-k*k/60);t+=e*f[cl?((q%N)+N)%N:q];w+=e}return t/w},cs=cap.map((_,i)=>gg(cap,i));
""" + s[j:]
open('app.js', 'w').write(s)
