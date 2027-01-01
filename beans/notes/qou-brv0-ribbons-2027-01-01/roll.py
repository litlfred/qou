s = open('app.js').read()
def r(a, b):
    global s
    assert s.count(a) == 1, (s.count(a), a)
    s = s.replace(a, b)
r("sg=o.sg||h*.13", "sg=o.sg||h*.19")
r("-A*c*zz[s][k]*D*(run?.3:1)]", "-A*c*zz[s][k]*D*(run?0:goes(s,t<.5?k-1:k)?1:.12)]")
r("const raw=(s,y)=>", "const goes=(s,k)=>{const f=j=>zz[s][j]===undefined?0:zz[s][j]*(at[s][j+1]-at[s][j]);return f(k)*f(k+1)<0};\n const raw=(s,y)=>")
open('app.js', 'w').write(s)
