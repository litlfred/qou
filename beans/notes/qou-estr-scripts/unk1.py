import re,os,subprocess
R='folio/quantum-observable-universe/'
KEEP0={'tm-notation-table2-data','building-block-knots-table1-data','knot-notation-convention-table1-data','definition-index','volume-index-ii'}
KEEPT={'antineutrino-knot','beta-decay-skein','beta-decay-skein-properties','linking-relations-table-table1-data','linking-relations-table-table2-data','linking-relations-table-table5-data','topology-geometry-boundary-table-data','building-block-knots-table1-data','building-block-knots-table4-data','tm-notation-table3-data','tm-notation-table2-data','definition-index','volume-index-ii'}
tikz=re.compile(r'(```(?:tex|latex|tikz)[^\n]*\n.*?```|\\begin\{tikz(?:cd|picture)\}.*?\\end\{tikz(?:cd|picture)\})',re.S)
def sp(r):  # replacement that adds a space before a letter
  return lambda m: r+(' ' if m.string[m.end():m.end()+1].isalpha() else '')
n=0
for d,_,fs in os.walk(R):
  if '/audit' in d: continue
  for f in fs:
    if not f.endswith('.md'): continue
    b=f[:-3];p=os.path.join(d,f);s=open(p).read()
    parts=tikz.split(s)
    for i in range(0,len(parts),2):
      t=parts[i]
      t=re.sub(r'\\varnothing(?![a-zA-Z])',lambda m:'\x01' if False else m.group(0),t)
      if b!='hydrogen-orbitals': t=re.sub(r'\\bigcirc(?![a-zA-Z])',r'\\unknot',t)
      t=t.replace(r'K_{0_1}^{\sigma}',r'T_{1,0}^{\sigma}')
      if b in KEEPT: t=t.replace('K_{0_1}','T_{1,0}')
      t=re.sub(r'(?:0_1 = T_\{1,0\}|T_\{1,0\} = 0_1)',sp(r'\unknot'),t) if b not in KEEP0 else t
      t=re.sub(r'K_\{0_1\}',sp(r'\unknot'),t)
      if b not in KEEP0: t=re.sub(r'\$T_\{1,0\}\$ \(\$0_1\$\)',lambda m:r'$\unknot$',t)
      if b not in KEEPT:
        t=re.sub(r'T_\{1,0\}(?!\^)',sp(r'\unknot'),t)
      if b not in KEEP0 and b!='recursive-atom-atlas-registry': t=re.sub(r'(?<![0-9a-zA-Z{])0_1(?!\d)',sp(r'\unknot'),t)
      if b=='recursive-atom-atlas-registry':
        t=re.sub(r'(?<![0-9a-zA-Z{])0_1(?!\d)(?!\$ \| Unknot \(Rolfsen)',sp(r'\unknot'),t)
      t=re.sub(r'\\(?:mathrm|text)\{unknot\}',sp(r'\unknot'),t)
      if b!='chebyshev-torus-coefficients': t=t.replace(r'$\tau(1,0)$ (unknot)',r'$\unknot$ (unknot)')
      parts[i]=t
    u=''.join(parts)
    if u!=s: open(p,'w').write(u);n+=1
print(n)
