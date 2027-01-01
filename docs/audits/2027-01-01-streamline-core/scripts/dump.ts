import { readdirSync, existsSync, readFileSync, writeFileSync } from "fs";
const F=new URL("../../../../folio",import.meta.url).pathname;
const papers=["meqou-foundations","meqou-geometry-and-mass","meqou-standard-model","meqou-empirics","meqou-annexes"];
const out:any[]=[]; const order:any={};
for(const p of papers){
  const P=(await import(`${F}/${p}/${p}.ts`)).default;
  for(const cr of P.chapters){ const dir=cr.dir; const d=`${F}/${p}/${dir}`;
    const ch=(await import(`${d}/${dir}.ts`)).default; let n=0;
    const walk=(s:any,path:string)=>{ for(const b of s.blocks??[]) order[`${p}/${dir}/${typeof b==="string"?b:(b.file??b.name??b.uri)}`]={n:n++,sec:path}; for(const t of s.subsections??[]) walk(t,path+" / "+t.title)};
    for(const s of ch.sections??[]) walk(s,s.title);
    for(const f of readdirSync(d)){ if(!f.endsWith(".ts")||f===dir+".ts") continue;
      const b=f.slice(0,-3); let m:any; try{m=(await import(`${d}/${f}`)).default}catch(e){console.error("ERR",d,f,String(e).slice(0,100));continue}
      if(!m?.label) {console.error("nolabel",d,f);continue}
      const md=existsSync(`${d}/${b}.md`)?readFileSync(`${d}/${b}.md`,"utf8"):"";
      const o=order[`${p}/${dir}/${b}`];
      out.push({p,ch:dir,chLabel:ch.label,b,label:m.label,kind:m.kind??m.type,title:m.title,uses:m.uses??[],of:m.of,proofs:m.proofs,lean:m.lean?.ref??(Array.isArray(m.lean)?m.lean.map((x:any)=>x.ref).join(" "):undefined),status:m.status,tags:m.tags,listed:!!o,n:o?.n,sec:o?.sec,md});
    }}}
writeFileSync(process.argv[2],JSON.stringify(out)); console.log(out.length);
