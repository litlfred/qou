import re,os
P='folio/quantum-observable-universe/'
tikz=re.compile(r'(```(?:tex|latex|tikz)[^\n]*\n.*?```|\\begin\{tikz(?:cd|picture)\}.*?\\end\{tikz(?:cd|picture)\})',re.S)
files=[l.strip() for l in open('/tmp/mn.txt') if l.strip().endswith('.md')]
files=[f for f in files if os.path.exists(f) and 'definition-index' not in f and 'volume-index' not in f]
KEEP={'eightfold-intro','meson-octet-intro','chapter-overview','knotted-particles-history','degree-one-braid-trivial-volume-proof','hyperbolic-volume-not-linear-proof','notation-register-table3-data','lepton-continuant-recurrence','sm-og-this-paper','higgs-plancherel-and-spectral-quartic','intro-sm-26-parameters','sm-fc-groups','notation-register-table1-data'}
NOV={'modular-branching-rule','restricted-partitions-crystal','component-vacuum-sheaf','component-vacuum-sheaf-proof','notation-register-table1-data'}
B=re.compile(r'\\math(?:bf|bb)(?:\s*\{\s*1\s*\}|\s+1(?!\d))')
ctxkeep=re.compile(r'h\\cdot\s*$|4\)\\cdot\s*$|even\}\}(?:\\mathbf 5|\s*K\^5)\s*=\s*$|\\oplus \\mathbf\{8\} \\oplus\s*$')
def st(r,m): return r+(' ' if m.string[m.end():m.end()+1].isalpha() else '')
def glyph(raw,b):
  def g(m):
    t=m.string
    if b in KEEP or ctxkeep.search(t[:m.start()]) or re.match(r'\s*\\oplus \\(Lambda\^2 ?\\mathbf|mathbf\{8)',t[m.end():]):
      print('KEEP',b,t[max(0,m.start()-30):m.end()+20].replace('\n',' ')); return m.group(0)
    return st(raw,m)
  return g
n=0
for f in files:
  b=os.path.basename(f)[:-3];s=open(f).read();ps=tikz.split(s)
  for i,t in enumerate(ps):
    r=r'\varnothing' if i%2 else r'\emptystrand'
    t=B.sub(glyph(r,b),t)
    if i%2==0 and b not in NOV: t=re.sub(r'\\varnothing(?![a-zA-Z])',lambda m:r,t)
    ps[i]=t
  u=''.join(ps)
  if u!=s: open(f,'w').write(u);n+=1
# unit of the target of a transcription, everywhere
for d,_,fs in os.walk(P):
  for x in fs:
    if x.endswith('.md') and 'index' not in x and '/lean/' not in d:
      f=os.path.join(d,x);s=open(f).read();u=re.sub(r'\\math(?:bf|bb)\s*\{1\}_R(?![a-zA-Z])',lambda m:r'\emptystrand_R',s)
      if u!=s: print('R',f[len(P):]);open(f,'w').write(u)
print(n)
