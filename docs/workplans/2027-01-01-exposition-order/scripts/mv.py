# mv.py plan.json : [[name, fromVol/fromCh, toVol/toCh, insertAfter], ...]; moves block + its -proof, files, attestations; prints moves
import subprocess,re,os,sys,json
def sh(*a): return subprocess.run(a,capture_output=True,text=True,check=True).stdout
man=lambda c: f"folio/{c}/{c.split('/')[1]}.ts"
MV=json.load(open(sys.argv[1])); allf=sh('git','ls-files').splitlines(); n0=0
for n,a,b,after in MV:
    s=open(man(a)).read(); names=[n]+[x for x in re.findall(rf'"({re.escape(n)}-(?:proof|table\d*-data|table-data))"',s)]
    for nm in names:
        k=0
        for f in allf:
            if re.search(rf'(?:^|/)folio/{a}/(?:rendered/)?{re.escape(nm)}(?:\.[a-z.]+|-\d+\.svg(?:\.hash)?)$',f):
                g=f.replace(f'folio/{a}/',f'folio/{b}/'); os.makedirs(os.path.dirname(g),exist_ok=True); sh('git','mv',f,g); print(f,'->',g); k+=1
        assert k,nm
        s=open(man(a)).read(); s,c=re.subn(rf'^\s*"{re.escape(nm)}",\n','',s,flags=re.M); assert c==1,(nm,c); open(man(a),'w').write(s)
    s=open(man(b)).read(); s,c=re.subn(rf'^(\s*)"{re.escape(after)}",\n',lambda z:z[0]+''.join(f'{z[1]}"{x}",\n' for x in names),s,flags=re.M); assert c==1,(after,c); open(man(b),'w').write(s)
