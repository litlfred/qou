s=open('app.js').read();i=s.index("// ---------- the relations ----------");j=s.index("const main=document.querySelector('main');");head,tail=s[:i],s[j:]
def r(t,a,b,n=1):
    assert t.count(a)==n,(t.count(a),a);return t.replace(a,b)
h=head
h=r(h,"TUBES='some'","TUBES='none'")
h=r(h,"const PAPER=","Object.assign(C,{V:'#2c4f86',v:'#7ea3d6',W:'#b23a2e',w:'#d98f84',L:'#7a4f86',u:'#c08a17',d:'#2f7a68','ð':'#2f7a68',Wr:'#b23a2e',Wg:'#4c8a45',Wb:'#3c62ab',Wg_:'#a3c79c',Vu:'#d39a26',Vd:'#3b8a78',V0:'#aebccf',V0t:'#6f7f95',r:'#b23a2e',g:'#4c8a45'});const SPLIT={u:['#b23a2e','#d9a02c'],d:['#b23a2e','#3b8a78'],'ð':['#d98f84','#3b8a78']},LN={L:[64],W:[15,64,112],w:[15,64,112],Wr:[15,64,112],Wg:[15,64,112],Wg_:[15,64,112],Wb:[15,64,112],u:[12,31,50,80,116],d:[12,31,50,80,116],'ð':[12,31,50,80,116]};\nconst PAPER=")
h=r(h,"/[XYZAW]/","/[VLW\ue000-\ue003]/");h=r(h,"const run=t=>[...t]","const run=t=>[...t.replace(/(?<![a-zA-Z])[rgud](?![a-zA-Z])/g,c=>({r:'\ue000',g:'\ue001',u:'\ue002',d:'\ue003'})[c])]");h=r(h,"font-weight=\"600\">${c}</tspan>`","font-weight=\"600\">${({'\ue000':'r','\ue001':'g','\ue002':'u','\ue003':'d'})[c]||c}</tspan>`");h=r(h,"const C={","const C={'\ue000':'#b23a2e','\ue001':'#4c8a45','\ue002':'#c08a17','\ue003':'#2f7a68',");h=r(h,"/[a-zβδεμτ]/","/[a-zβδεμτνγ]/")
h=r(h,"map:silk(C[s.c],b)","map:silk(s.c,b)")
h=r(h,"function silk(col,back){const key=STYLE+col+back;","function silk(name,back){const col=C[name],key=STYLE+name+back;")
h=r(h,"if(STYLE!=='flat'){x.fillStyle=","if(SPLIT[name]){const [p,q]=SPLIT[name].map(c=>back?'#'+shade(c,.55).getHexString():c);x.fillStyle=p;x.fillRect(7,0,57,4);x.fillStyle=q;x.fillRect(64,0,57,4)}\n if(STYLE!=='flat'){x.fillStyle=")
h=r(h,"STYLE==='thread'?[15,35,54,73,92,112]:[15,112]","(LN[name]||[15,112])")
h=r(h,"x.fillRect(e-2,0,STYLE==='thread'?3:4,4)","x.fillRect(e-(name==='L'?5:SPLIT[name]?1:2),0,name==='L'?10:SPLIT[name]?3:4,4)")
h=r(h,"let w;if(s.rigid)","let w;if(s.wv){w=V(...s.wv[i]);w.addScaledVector(T,-w.dot(T)).normalize()}else if(s.rigid)")
h=r(h," const o=new THREE.Group();g.position.set"," for(const[a,b,y]of sc.boxes||[]){const k=(w,h,c,z)=>{const m=new THREE.Mesh(new THREE.BoxGeometry(w,h,.08),new THREE.MeshBasicMaterial({color:c}));m.position.set((a+b)/2,y,z);g.add(m)};k(b-a+.72,.56,'#3a332c',.4);k(b-a+.67,.51,'#fffdf8',.42)}\n if(sc.ball){const m=new THREE.Mesh(new THREE.SphereGeometry(.62,40,28),new THREE.MeshStandardMaterial({color:'#e9dcc2',roughness:.7})),q=sc.ball;const G=new THREE.Group();G.add(m);const d=new THREE.Mesh(new THREE.TorusGeometry(.625,.035,10,60),new THREE.MeshStandardMaterial({color:'#3a332c'}));d.rotation.x=Math.PI/2;G.add(d);const e=new THREE.Mesh(new THREE.SphereGeometry(.13,20,14),new THREE.MeshStandardMaterial({color:'#b4562a'}));e.position.set(.36,.36,.36);G.add(e);G.quaternion.set(q[1],q[2],q[3],q[0]);G.position.set(2.9,2.9,0);g.add(G)}\n const o=new THREE.Group();g.position.set")
h=r(h,"  (sc.side||[])","  if(Math.cos(this.ry)>.25){(sc.lbl||[]).forEach(a=>txt(a[2],pr(a[0],a[1],.3),C[a[3]],.34));(sc.at2||[]).forEach(a=>txt(a[2],pr(a[0],a[1]+.34),C[a[2][0]],.36));(sc.boxes||[]).forEach(b=>txt(b[3],pr((b[0]+b[1])/2,b[2]-.01,.46),'#3a332c',.34))}\n  (sc.side||[])")
h=r(h,"for(const y of[0,sc.H])","for(const y of sc.half?[0]:[0,sc.H])")
h=r(h,"dot(x,y,.085,sc.S[0].mid?PAPER:C.A,sc.S[0].mid?C.A:PAPER,.06)","dot(x,y,.1,PAPER,C[sc.S[0].c],.08)")
h=r(h,'u.w+1.5;this.h','u.w+(u.big?2.6:1.5);this.h')
t=tail
t=r(t,"310/(big+.9)","(p.huge?640:p.tall?430:310)/(big+.9)");t=r(t,"(p.eq.length>12?36:44)","(p.scale||40)");t=r(t,"if(/^Order/.test(e))","if(/^Order|,/.test(e))")
t=r(t,'<figure class="cd">${p.cd}</figure>',"${p.nocd?'':`<figure class=\"cd\">${p.cd}</figure>`}")
t=t.replace("document.querySelector('#tubes').onchange","(document.querySelector('#tubes')||{}).onchange")
t=r(t,"s.querySelectorAll('.ar')","if(p.nocd)s.classList.add('wide');if(p.custom)CUSTOM[p.custom](b,panels);\n s.querySelectorAll('.ar')")
cu=open('custom.js').read()
h=r(h,"W=s.thin?.1:","W=s.W||(s.thin?.1:");h=r(h,"s.nar?.21:.27;","s.nar?.21:.27);")
h=r(h,"w=V(...s.wv[i]);","w=V(...s.wv[i%s.wv.length]);")
h=r(h,"Math.min(W,cs[i])/W])","Math.min(W,cs[i])/W*(s.wf?s.wf(p):1)])")
h=r(h,"geo(s.thin?.03:.045)","geo(s.W?s.W*.17:s.thin?.03:.045)")
h=r(h,"for(const s of sc.S)strand(g,s);","for(const s of sc.S)strand(g,s);if(sc.surf)sc.surf(g);")
h=r(h,"this.w=u.ring?6.3:","this.w=u.size?u.size:u.ring?6.3:");h=r(h,"this.h=u.ring?6.3:","this.h=u.size?u.size:u.ring?6.3:")
h=r(h,"()=>{this.rx=this.ry=0;this.auto=0;this.draw()}","()=>{[this.rx,this.ry]=this.home||[0,0];this.auto=0;this.draw()}")
B='/tmp/claude-0/s/721148318585/scratchpad/bb3/'
gm=open(B+'geometry.js').read()+open(B+'drawing.js').read()+'const SHAPE='+open(B+'shape.json').read()+';'
a='(()=>{'+gm.replace('globalThis.Bring = Bring;','window.BringG=Bring;').replace('globalThis.BringDrawing = BringDrawing;','window.BringDrawing=BringDrawing;')+'window.SHAPE=SHAPE})();'+h+open('lib2.js').read()+open('particles2.js').read()+cu+open('surf.js').read()+t
m=open('mk.py').read();css=m[m.index("css='''")+7:m.index("'''\n")]
css+=".ot{font-size:.62em;vertical-align:.12em;margin:0 1px}.key{display:flex;flex-wrap:wrap;gap:2px 22px;margin:4px 0 18px;font-size:15px}.key span{display:inline-flex;align-items:center;gap:6px}.wide .row{flex-wrap:wrap}.cards{display:flex;flex-wrap:wrap;gap:30px 26px;align-items:flex-end}.card{width:182px}.card .pic{border:1px solid #c9b18a;border-radius:8px;background:#fffdf8;display:inline-block;padding:0;line-height:0}.card h3{margin:10px 0 0;font-size:19px}.card p{margin:2px 0;font-size:14.5px;line-height:1.38;min-height:2.8em}.card .s{color:#7c6c4f;min-height:0}.card b{font-weight:600}.srow{display:flex;flex-wrap:wrap;gap:8px 34px;align-items:center}.sf{margin:0;text-align:center}.sf figcaption{font-size:14.5px;color:#7c6c4f}.beltc{display:flex;align-items:center;gap:14px;margin-top:6px;flex-wrap:wrap}.beltc button{font:inherit;padding:5px 16px;border:1px solid #c9b18a;border-radius:6px;background:none;color:inherit;cursor:pointer}.beltc input{width:min(380px,60vw)}"
L=open('t/package/build/three.min.js').read().replace('</script','<\\/script')
open('strands-particles.html','w').write(f'''<!DOCTYPE html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Strands and particles in ribbons: mockups</title><style>{css}</style></head><body><div class="top"><h1>Strands and particles in ribbons</h1><p>The three strands of the Standard Model, L, V and W, with their operators, then the particles as braids. Diagrams and ribbons both run from bottom to top. Drag any picture to turn it; double-click to reset.</p><p>The braids are the paper’s definitions. Which measured particle each one stands for is an identification the paper makes, not something it proves.</p><nav></nav></div><main></main><script>{L}</script><script>{a};document.querySelectorAll('.d,.n,.c').forEach(e=>e.innerHTML=e.innerHTML.replace(/⊗/g,'<span class=ot>⊗</span>'));</script></body></html>''')
