s = open('app.js').read()
def r(a, b, n=1):
    global s
    assert s.count(a) == n, (s.count(a), a)
    s = s.replace(a, b)

r("let STYLE='satin'", "let STYLE='satin',TUBES='some'")
# a crossing is half a turn round a tube of radius d
r("h=o.h||1.15,pad=o.pad??.45,d=o.d||.26", "h=o.h||1.45,pad=o.pad??.45,d=o.d||.5,A=.95")
r("sg=o.sg||h*.2", "sg=o.sg||h*.13")
r("zz=names.map(()=>[]);", "zz=names.map(()=>[]),tubes=[];")
r("const i=Math.abs(L)-1,a=pos[i],b=pos[i+1];", "const i=Math.abs(L)-1,a=pos[i],b=pos[i+1],k0=at[0].length-1,lt=tubes.at(-1);if(lt&&lt.x===i+.5)lt.y1=pad+(k0+1)*h;else tubes.push({x:i+.5,y0:pad+k0*h,y1:pad+(k0+1)*h,r:d});")
r("if(u<=0)return[at[s][0],0];if(u>=layers.length)return[at[s].at(-1),0]", "if(u<=0)return[at[s][0],0,0];if(u>=layers.length)return[at[s].at(-1),0,0]")
r("const k=Math.floor(u),t=u-k,e=t*t*(3-2*t);return[at[s][k]+(at[s][k+1]-at[s][k])*(.65*t+.35*e),zz[s][k]*d*Math.sin(Math.PI*t)**2]",
  "const k=Math.floor(u),t=u-k,c=Math.cos(Math.PI*t),D=at[s][k+1]-at[s][k],run=(k&&at[s][k]-at[s][k-1]===D&&D)||(at[s][k+2]-at[s][k+1]===D&&D),e=run?t:.5-.5*c;return[at[s][k]+D*e,zz[s][k]*d*Math.sin(Math.PI*t),-A*c*zz[s][k]*D*(run?.3:1)]")
r("let x=0,z=0,w=0;", "let x=0,z=0,w=0,a=0;")
r("z+=g*q[1];w+=g}return[x/w,i*H/N,1.35*z/w]", "z+=g*q[1];a+=g*q[2];w+=g}return[x/w,i*H/N,1.06*z/w,a/w]")
r("return{S,w:n-1,H,bot:names,top:pos.map(s=>names[s]),beads:[]}}\nfunction path", "return{S,w:n-1,H,bot:names,top:pos.map(s=>names[s]),beads:[],tubes,tube:o.tube}}\nfunction path")

# ribbon: real roll, light from the surface normal, never wider than the bend allows
i = s.index("const rows=[];let L=0;"); j = s.index(" const geo=(ex,c)=>", i)
s = s[:i] + """const rows=[];let L=0;const cap=[];
 for(let i=0;i<=N;i++){const m=5,a=at(i-m),b=at(i),c=at(i+m),u=b.clone().sub(a),v=c.clone().sub(b),l=(u.length()+v.length())/2||1;cap.push(Math.min(W*1.1,.62*l/Math.max(1e-4,u.angleTo(v))))}
 const cs=cap.map((_,i)=>{let t=0,w=0,lo=9;for(let k=-8;k<=8;k++){const q=cl?(i+k+N)%N:Math.max(0,Math.min(N,i+k));lo=Math.min(lo,cap[q]+Math.abs(k)*.006);t+=cap[q];w++}return Math.min(lo,t/w)});
 for(let i=0;i<=N;i++){const p=at(i),T=at(i+1).clone().sub(at(i-1)).normalize();if(i)L+=p.distanceTo(at(i-1));const src=s.p[cl?i%n:i],a=(s.tw?s.tw([p.x,p.y,p.z],i/N):0)+(src[3]||0);let w;if(s.rigid){w=V(Math.cos(a),0,-Math.sin(a));w.addScaledVector(T,-w.dot(T)).normalize()}else{w=T.clone().cross(V(0,0,1)).normalize();w.applyAxisAngle(T,a)}
  const nn=w.clone().cross(T),f=nn.z<0?-1:1,li=Math.max(0,f*(nn.x*-.42+nn.y*.25+nn.z*.87));const k=(STYLE==='flat'?.9+.1*li:.66+.4*li)*(1+Math.max(-.16,Math.min(0,p.z*.3)));rows.push([p,w,L,k,Math.min(W,cs[i])/W])}
""" + s[j:]

# glass tubes
r(" const ink=new THREE.MeshBasicMaterial", """ if(sc.tubes&&(sc.tube||TUBES==='all')&&TUBES!=='none')for(const t of sc.tubes){const h=t.y1-t.y0,R=t.r*.93,c=new THREE.Mesh(new THREE.CylinderGeometry(R,R,h,48,1,true),new THREE.MeshBasicMaterial({color:'#8fa9a6',transparent:true,opacity:.13,side:THREE.DoubleSide,depthWrite:false}));c.position.set(t.x,(t.y0+t.y1)/2,0);c.renderOrder=5;g.add(c);for(const y of[t.y0,t.y1]){const e=new THREE.Mesh(new THREE.TorusGeometry(R,.011,8,64),new THREE.MeshBasicMaterial({color:'#9db3ae'}));e.rotation.x=Math.PI/2;e.position.set(t.x,y,0);g.add(e)}}
 const ink=new THREE.MeshBasicMaterial""")

# matching heights and highlight ranges
r("{h:[1,.5,1.7]}", "{h:[1,.95,2.4]}"); r("{h:[1,2.1,3]}", "{h:[1,2.4,3.3]}"); r("{h:[0,.95,2.1],side:-1}", "{h:[0,.95,2.4],side:-1}")
r("eq:[braid([1,-1],['X','Y']),'=',straight(['X','Y'],3.2)]", "d3:1,eq:[braid([1,-1],['X','Y'],{h:1.6,tube:1}),'=',Object.assign(straight(['X','Y'],4.1),{tube:1,tubes:[{x:.5,y0:.45,y1:3.65,r:.5}]})]")
r("d:'A crossing followed by its inverse is two straight strands.'", "d:'Turn the pair half way round a tube, then half way back. Nothing is left.'")
r("c:'X stays in front the whole way, so it can be lifted off.'", "c:'A quarter turn brings X straight in front of Y. The half turn finishes the crossing. X is in front both ways, so the pair slides apart.'")
r("{h:[1,0,3.2]}", "{h:[1,0,4.1]}") if s.count("{h:[1,0,3.2]}") == 1 else s
s = s.replace("{side:-1,h:[1,0,3.2]}", "{side:-1,h:[1,0,4.1]}")
r("[[0,1,'β_{X,Y}',{h:[0,.45,1.6]}],[1,2,'β^{−1}',{h:[0,1.6,2.75]}]", "[[0,1,'β_{X,Y}',{h:[0,.45,2.05]}],[1,2,'β^{−1}',{h:[0,2.05,3.65]}]")
r("const H=2.3+.9,f=", "const H=2.9+.9,f="); r("(t*H-.45)/2.3", "(t*H-.45)/2.9")
r("{h:[0,.4,2.8]}", "{h:[0,.4,3.4]}"); r("{side:-1,h:[1,.45,1.6]}", "{side:-1,h:[1,.45,1.9]}"); r("{side:-1,h:[1,1.6,2.75]}", "{side:-1,h:[1,1.9,3.35]}")
s = s.replace("{h:.95}),'=',braid", "{h:1.25}),'=',braid"); r("braid([2,1,2],['X','Y','Z'],{h:.95})", "braid([2,1,2],['X','Y','Z'],{h:1.25})")
for a, b in (("[2,.45,1.4]", "[2,.45,1.7]"), ("[2,1.4,2.35]", "[2,1.7,2.95]"), ("[2,2.35,3.3]", "[2,2.95,4.2]"), ("h:[0,.45,1.4]", "h:[0,.45,1.7]"), ("h:[0,1.4,2.35]", "h:[0,1.7,2.95]"), ("h:[0,2.35,3.3]", "h:[0,2.95,4.2]")): r(a, b)
r("straight(['X','X'],2.05)", "straight(['X','X'],2.35)")
r("braid([1],['X','X'],{pad:.57})", "braid([1],['X','X'],{pad:.45,h:1.4})")
r("{pad:.4,h:1.1,d:.3}),o=1.1", "{pad:.4,h:1.4}),o=1.1"); r("const H=3.9,th=", "const H=4.7,th=")
r("p=>[p[0],p[1]+o,p[2]])]", "p=>[p[0],p[1]+o,p[2],p[3]])]")
r("b.H+=o;b.band=1;return b}", "b.H+=o;b.tube=1;b.tubes.forEach(t=>{t.y0+=o;t.y1+=o});return b}")
r("{c:'Y',p:g(1),tw,rigid:1}],w:1,H,", "{c:'Y',p:g(1),tw,rigid:1}],w:1,H,tube:1,tubes:[{x:.5,y0:.35,y1:H-.35,r:.5}],")
r("{h:[1,1.55,3.8]}", "{h:[1,1.5,4.3]}"); r("{bend:150,side:-1,h:[0,.2,3.7]}", "{bend:150,side:-1,h:[0,.3,4.4]}")
r("{h:.62,pad:.3,d:.3}", "{h:.8,pad:.3}"); r("function helix3(){const H=4.3", "function helix3(){const H=5.4")
r("-(i-1)*.8*Math.sin(th(t))]", "-(i-1)*Math.sin(th(t))]"); r("'Z'].map((c,i)=>({c,p:path(t=>[1+(i-1)*Math.cos", "'Z'].map((c,i)=>({c,p:path(t=>[1+(i-1)*Math.cos")
r("})),w:2,H,bot:['X','Y','Z'],top:['X','Y','Z'],beads:[]}}\nfunction hopf", "})),w:2,H,bot:['X','Y','Z'],top:['X','Y','Z'],beads:[],tube:1,tubes:[{x:1,y0:.25,y1:H-.25,r:1}]}}\nfunction hopf")
r("{pad:.5,h:1.1});b.S.forEach", "{pad:.5,h:1.45});b.tubes.forEach(t=>{t.y0+=.95;t.y1+=.95});b.S.forEach")
r("return{S:b.S,w:3,H:b.H+1.9,bare:1,", "return{S:b.S,tubes:b.tubes,w:3,H:b.H+1.9,bare:1,")
r(".map(p=>[p[0],p[1]+.95,p[2]]);s.closed=1", ".map(p=>[p[0],p[1]+.95,p[2],p[3]||0]);s.closed=1")
r("h:.76,d:.3,per:closed", "h:1,d:closed?.34:.5,per:closed"); r(".4+.72*i,.4+.72*(i+1)", ".4+i,.4+(i+1)")
r("p[2]*1.25]})", "p[2]]})") if "p[2]*1.25]})" in s else None
r("eq:['M =',braid([1,1],['X','Y'])]", "d3:1,eq:['M =',braid([1,1],['X','Y'],{h:1.6,tube:1})]")
r("d:'What two strands add to each other’s time when they go once around each other.'", "d:'Turn the pair all the way round the tube, with each ribbon kept facing forward.'")
r("c:'If M were", "c:'This is the time two strands add to each other when they meet. If M were")
r("{h:[0,.45,1.6]}],[1,2,'β_{Y,X}',{h:[0,1.6,2.75]}],[0,2,'M_{X,Y}',{side:-1,h:[0,.3,2.9]}]", "{h:[0,.45,2.05]}],[1,2,'β_{Y,X}',{h:[0,2.05,3.65]}],[0,2,'M_{X,Y}',{side:-1,h:[0,.3,3.8]}]")
r("Left: both ribbons rotate as one piece. Right: each ribbon turns, then they cross twice.", "Left: the pair is turned as one piece, so each ribbon turns over too. Right: each ribbon turns alone, then the pair goes round the tube facing forward.")
# rules panels
r("{h:.95,pad:.32}", "{h:1.2,pad:.32}"); r("[.32+.95*hl[0],.32+.95*hl[1]]", "[.32+1.2*hl[0],.32+1.2*hl[1]]")
r("p.wide?(p.eq.length>12?40:50):Math.min(62,255/(big+.9),610/wide)", "p.wide?(p.eq.length>12?36:44):Math.min(62,310/(big+.9),610/wide)")
# resting view of 3D pictures
r("v.ry=e.ring?.5:.45;v.rx=e.ring?-.55:.12", "v.ry=e.ring?.5:.3;v.rx=e.ring?-.55:.3")
r("v.sc.ring?-.5+Math.sin(t/3900)*.25:.12", "v.sc.ring?-.5+Math.sin(t/3900)*.25:.3")
r("document.querySelectorAll('[data-style]').forEach(b=>b.onclick", "document.querySelector('#tubes').onchange=e=>{TUBES=e.target.checked?'all':'some';panels.forEach(v=>{const{rx,ry}=v;v.make();v.rx=rx;v.ry=ry});redraw()};\ndocument.querySelectorAll('[data-style]').forEach(b=>b.onclick")
open('app.js', 'w').write(s)
m = open('mk.py').read()
if 'id="tubes"' not in m:
    m = m.replace('Flat</button></div>', 'Flat</button></div> <label class="tb"><input type="checkbox" id="tubes"> Show the tube at every crossing</label>').replace('nav{', '.tb{margin-left:16px;white-space:nowrap}nav{')
open('mk.py', 'w').write(m)
