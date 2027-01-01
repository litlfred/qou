import { readFileSync, existsSync, writeFileSync } from "node:fs";
const R=process.argv[2]; const out:any={chapters:[],blocks:[],errors:[]};
for (const p of ["meqou-foundations","meqou-geometry-and-mass","meqou-standard-model","meqou-empirics","meqou-annexes"]) {
  const m=(await import(`${R}/folio/${p}/${p}.ts`)).default;
  for (const c of m.chapters) {
    const dir=`${R}/folio/${p}/${c.dir}`;
    const ch=(await import(`${dir}/${c.dir}.ts`)).default;
    const secs:any[]=[];
    const walk=async(s:any,parent:string|null)=>{
      const names:string[]=s.blocks??[]; secs.push({title:s.title,label:s.label,parent,n:names.length});
      const si=secs.length-1;
      for (const b of names) {
        let f=`${dir}/${b}.ts`; if(!existsSync(f)){ out.errors.push(`${p}/${c.dir}/${b}`); continue;}
        let o:any; try{o=(await import(f)).default}catch(e:any){out.errors.push(f+": "+e.message); continue;}
        const mdp=`${dir}/${b}.md`; const md=existsSync(mdp)?readFileSync(mdp,"utf8"):"";
        out.blocks.push({paper:p,ch:c.dir,sec:si,name:b,label:o.label,kind:o.kind??o.type,title:o.title,uses:o.uses??[],interprets:o.interprets,tags:o.tags??[],meta:o.meta?{position:o.meta.position,status:o.meta.status}:undefined,
          words:md.split(/\s+/).filter(Boolean).length, links:[...md.matchAll(/\]\(#([^)\s]+)\)/g)].map(x=>x[1]), lean:o.lean?.ref??(o.lean?JSON.stringify(o.lean).slice(0,100):null)});
      }
      for (const x of s.subsections??[]) await walk(x,s.label??s.title);
    };
    for (const s of ch.sections) await walk(s,null);
    out.chapters.push({paper:p,dir:c.dir,title:ch.title,label:ch.label,secs});
  }
}
writeFileSync(process.argv[3],JSON.stringify(out));
const k:any={}; for(const b of out.blocks) k[b.kind]=(k[b.kind]??0)+1;
console.log(out.chapters.length,out.blocks.length,out.errors.length,out.errors.slice(0,5),k);
