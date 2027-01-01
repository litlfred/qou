s=open('app.js').read();i=s.index("const main=document.querySelector('main');");h,t=s[:i],s[i:]
def r(t,a,b,n=1):
    assert t.count(a)==n,(t.count(a),a);return t.replace(a,b)
h=r(h,"/[XYZAW]/","/[XYZAWEΩ]/")
t=r(t,"(p.eq.length>12?36:44)","(p.scale||(p.eq.length>12?36:44))")
t=r(t,"610/wide)","(innerWidth<900?610:640)/wide)")
t=r(t,"x.textContent=e;","x.innerHTML=e.replace(/\\^\\{([^}]*)\\}/g,'<sup>$1</sup>').replace(/(?<=\\w)⊗/g,'<span class=ot>⊗</span>');")
t=t.replace("document.querySelector('#tubes').onchange","(document.querySelector('#tubes')||{}).onchange")
a=h+open('lib2.js').read()+open('pds.js').read()+t
m=open('mk.py').read();css=m[m.index("css='''")+7:m.index("'''\n")]
css+=".wide .cd svg{max-width:430px!important}.ot{font-size:.62em;vertical-align:.12em;margin:0 1px}.op sup{font-size:.6em}.key{display:flex;flex-wrap:wrap;gap:2px 22px;margin:4px 0 18px;font-size:15px}.key span{display:inline-flex;align-items:center;gap:6px}"
L=open('t/package/build/three.min.js').read().replace('</script','<\\/script')
open('pds.html','w').write(f'''<!DOCTYPE html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Pairing, Dirac and Stokes in ribbons</title><style>{css}</style></head><body><div class="top"><h1>The pairing, the Dirac operator and Stokes’ theorem in ribbons</h1><p>Each statement is shown twice: as a diagram and as ribbons. Both run from bottom to top. The left path of a diagram is the left side of the equation. Drag a picture to turn it; double-click to reset.</p><nav></nav><h2>The mark at the tail of an arrow</h2><p>One dot for each strand. The edge runs from where the upper strand starts to where it ends up.</p><div id="key"></div></div><main></main><script>{L}</script><script>{a};document.querySelector('#key').innerHTML=keyHTML();document.querySelectorAll('.d,.n,.c').forEach(e=>e.innerHTML=e.innerHTML.replace(/⊗/g,'<span class=ot>⊗</span>'));</script></body></html>''')
