s = open('app.js').read()
a = "cd:cd(430,250,[[70,55,'A⊗A'],[215,55,'A'],[360,55,'A⊗A'],[120,195,'A^{⊗4}'],[310,195,'A^{⊗4}']]"
b = "cd:cd(470,250,[[70,55,'A⊗A'],[235,55,'A'],[400,55,'A⊗A'],[90,195,'A⊗A⊗A⊗A'],[380,195,'A⊗A⊗A⊗A']]"
assert s.count(a) == 1
s = s.replace(a, b)
c = "from it: σ = q − e."
assert s.count(c) == 1
s = s.replace(c, c.replace("σ = q − e", "σ\u00a0=\u00a0q\u00a0−\u00a0e"))
open('app.js', 'w').write(s)
