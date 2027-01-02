"""Results outside the core whose Lean already lives in MathlibContrib, as a page."""
import sys
from more import *
E=C.defaultdict(set,{k:set(v) for k,v in json.load(open('lean-edges.json')).items()})
H=json.load(open('lean-home.json')); KL=closure(core,S,E)
mc={i for i in H if i in RS-KL and any(m.startswith('MathlibContrib') for m in H[i])}
full={i for i in mc if all(m.startswith('MathlibContrib') for m in H[i])}
o=[f"""# Pages whose Lean is already general mathematics

{len(mc)} results outside the needs of the 35 core claims have Lean in the package `MathlibContrib` already: {len(full)} of them entirely, the others in part. They are the first candidates for a short statement with a citation. This list is made by script. No page on it has been read for this purpose, and it is not a proposal yet.

"Users" counts the definitions, results and conjectures that use or link the page.

Literature checked: not applicable, an editorial list.
"""]
by=C.defaultdict(list)
for i in mc: by[L[i]['p'],L[i]['ch']].append(i)
for (p,ch),X in sorted(by.items(),key=lambda t:-len(t[1])):
    o.append(f"\n## {ch} ({len(X)})\n\n| Result | Title | Words | Users | Lean all general |\n|---|---|---|---|---|")
    for i in sorted(X,key=lambda i:L[i]['n'] or 0):
        b=L[i]; t=' '.join((b['title'] or '').split()).replace('|','\\|')
        o.append(f"| [`{b['label']}`](https://github.com/litlfred/qou/blob/main/folio/{p}/{ch}/{b['b']}.md) | {t} | {words(b)} | {len(us(i))} | {'yes' if i in full else 'in part'} |")
open(sys.argv[1],'w').write('\n'.join(o)+'\n'); print(len(mc),len(full),len(KL&RS),sum(words(L[i]) for i in mc))
