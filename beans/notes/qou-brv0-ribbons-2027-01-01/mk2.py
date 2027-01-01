import re
s = open('app.js').read()
i = s.index("// ---------- the relations ----------"); j = s.index("const main=document.querySelector('main');")
head, tail = s[:i], s[j:]
def r(t, a, b, n=1):
    assert t.count(a) == n, (t.count(a), a)
    return t.replace(a, b)
head = r(head, "TUBES='some'", "TUBES='none'")
head = r(head, "const PAPER=", "Object.assign(C,{V:'#2c4f86',v:'#7ea3d6',W:'#b23a2e',w:'#d98f84',L:'#7a4f86',u:'#b5790f',d:'#2f7a68','ð':'#2f7a68'});const SPLIT={u:['#b23a2e','#d9a02c'],d:['#b23a2e','#3b8a78'],'ð':['#d98f84','#3b8a78']},LINES={L:[64],V:[15,112],v:[15,112],W:[15,64,112],w:[15,64,112],u:[12,31,50,80,116],d:[12,31,50,80,116],'ð':[12,31,50,80,116]};\nconst PAPER=")
head = r(head, "[XYZAW]", "[XYZAWVLF]")
head = r(head, "map:silk(C[s.c],b)", "map:silk(s.c,b)")
head = r(head, "function silk(col,back){const key=STYLE+col+back;", "function silk(name,back){const col=C[name],key=STYLE+name+back;")
head = r(head, "if(STYLE!=='flat'){x.fillStyle=", "if(SPLIT[name]){const [p,q]=SPLIT[name].map(c=>back?'#'+shade(c,.55).getHexString():c);x.fillStyle=p;x.fillRect(7,0,57,4);x.fillStyle=q;x.fillRect(64,0,57,4)}\n if(STYLE!=='flat'){x.fillStyle=")
head = r(head, "STYLE==='thread'?[15,35,54,73,92,112]:[15,112]", "(LINES[name]||[15,112])")
head = r(head, "x.fillRect(e-2,0,STYLE==='thread'?3:4,4)", "x.fillRect(e-(name==='L'?5:SPLIT[name]?1:2),0,name==='L'?10:SPLIT[name]?3:4,4)")
# boxes and extra labels
head = r(head, " const o=new THREE.Group();g.position.set", " for(const[a,b,y]of sc.boxes||[]){const k=(w,h,c,z)=>{const m=new THREE.Mesh(new THREE.BoxGeometry(w,h,.08),new THREE.MeshBasicMaterial({color:c}));m.position.set((a+b)/2,y,z);g.add(m)};k(b-a+.72,.56,'#3a332c',.3);k(b-a+.67,.51,'#fffdf8',.32)}\n const o=new THREE.Group();g.position.set")
head = r(head, "  (sc.side||[])", "  (sc.at2||[]).forEach(a=>txt(a[2],pr(a[0],a[1]+.34),C[a[2][0]],.36));if(Math.cos(this.ry)>.25)(sc.boxes||[]).forEach(b=>txt(b[3],pr((b[0]+b[1])/2,b[2]-.01,.36),'#3a332c',.34));\n  (sc.side||[])")
head = r(head, "for(const y of[0,sc.H])", "for(const y of sc.half?[0]:[0,sc.H])")
head = r(head, "dot(x,y,.085,sc.S[0].mid?PAPER:C.A,sc.S[0].mid?C.A:PAPER,.06)", "dot(x,y,.1,PAPER,C[sc.S[0].c],.08)")
tail = tail.replace("310/(big+.9)", "(p.tall?430:310)/(big+.9)").replace("(p.eq.length>12?36:44)", "(p.scale||40)")
tail = tail.replace("if(/^Order/.test(e))", "if(/^Order|,/.test(e))")
tail = tail.replace("document.querySelector('#tubes').onchange", "(document.querySelector('#tubes')||{}).onchange")
a = head + open('particles.js').read() + tail
m = open('mk.py').read()
css = m[m.index("css='''") + 7:m.index("'''\n")]
t = open('t/package/build/three.min.js').read().replace('</script', '<\\/script')
open('strands-particles.html', 'w').write(f'''<!DOCTYPE html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Strands and particles in ribbons: mockups</title><style>{css}.wide .row{{flex-wrap:wrap}}</style></head><body><div class="top"><h1>Strands and particles in ribbons</h1><p>The three strands of the Standard Model, L, V and W, with their operators, then the particles as braids. Ribbons run from bottom to top, and in σ the left ribbon goes over. Drag any picture to turn it; double-click to reset.</p><p>The braids are the paper’s definitions. Which measured particle each one stands for is an identification the paper makes, not something it proves.</p><nav></nav></div><main></main><script>{t}</script><script>{a}</script></body></html>''')
