const xs=(x,H)=>({c:'X',p:path(t=>[x,t*H,0],50)}),backL=()=>{const H=3.1;return{S:[xs(1,H),{c:'A',thin:1,join:1,p:path(t=>[smooth(t),1.65*t,.12*Math.sin(Math.PI*t)],50)}],w:1,H,bot:['A','X'],top:['','X'],beads:[],knots:[[1,1.65]]}},backR=()=>{const H=3.1;return{S:[xs(2,H),{c:'A',thin:1,join:1,p:path(t=>[.5*smooth(t),2.1*t,0],50)},{c:'A',thin:1,join:1,p:path(t=>[2-1.5*smooth(t),.7+1.4*t,.12*Math.sin(Math.PI*t)],50)}],w:2,H,bot:['A','','X'],top:['','','X'],beads:[],knots:[[2,.7],[.5,2.1]]}};
const s2=pos(2),s3=pos(3),XYZ='X⊗Y⊗Z';
const CD={
'Pentagon':cd(560,330,[[280,300,'((X⊗Y)⊗Z)⊗W'],[120,165,'(X⊗Y)⊗(Z⊗W)'],[440,225,'(X⊗(Y⊗Z))⊗W'],[440,110,'X⊗((Y⊗Z)⊗W)'],[280,35,'X⊗(Y⊗(Z⊗W))']],[[0,1,'α',{side:-1}],[1,4,'α',{side:-1}],[0,2,'α⊗id'],[2,3,'α'],[3,4,'id⊗α']].map(a=>(a[3]={side:-(a[3]?.side||1)},a))),
'Braiding':two(['X⊗Y',A_('f⊗g','2|b1,b2',[0,.15,.95]),'X′⊗Y′',A_('β_{X′,Y′}','2|1>2',[0,.95,2.4]),'Y′⊗X′'],['X⊗Y',A_('β_{X,Y}','2|1>2',[1,.95,2.4]),'Y⊗X',A_('g⊗f','2|b1,b2',[1,2.4,3.3]),'Y′⊗X′']),
'The crossing can be undone':two(['X⊗Y',A_('β_{X,Y}','2|1>2',[0,.45,2.05]),'Y⊗X',A_('β^{−1}','2|2>1',[0,2.05,3.65]),'X⊗Y'],['X⊗Y',A_('id','2',[1,0,4.1]),'X⊗Y']),
'Hexagon':two([XYZ,A_('β_{X,Y⊗Z}','3|1>3',[0,.4,3.4]),'Y⊗Z⊗X'],[XYZ,A_('β_{X,Y}⊗id','3|1>2',[1,.45,1.9]),'Y⊗X⊗Z',A_('id⊗β_{X,Z}','3|2>3',[1,1.9,3.35]),'Y⊗Z⊗X']),
'Braid relation':two([XYZ,A_('σ_{1}','3|1>2',[0,.45,1.7]),'Y⊗X⊗Z',A_('σ_{2}','3|2>3',[0,1.7,2.95]),'Y⊗Z⊗X',A_('σ_{1}','3|1>2',[0,2.95,4.2]),'Z⊗Y⊗X'],[XYZ,A_('σ_{2}','3|2>3',[1,.45,1.7]),'X⊗Z⊗Y',A_('σ_{1}','3|1>2',[1,1.7,2.95]),'Z⊗X⊗Y',A_('σ_{2}','3|2>3',[1,2.95,4.2]),'Z⊗Y⊗X']),
'Snake':two(['X',A_('id⊗cup','3|u2',[0,.3,1.1]),'X⊗X*⊗X',A_('cap⊗id','3|c1',[0,1.9,2.65]),'X'],['X',A_('id','1',[1,0,3]),'X']),
'Twist (time)':two(['X',A_('T_{X}','1|t1',[0,.3,2.1]),'X',A_('f','1|b1',[0,2.3,3]),'X′'],['X',A_('f','1|b1',[1,.2,.9]),'X′',A_('T_{X′}','1|t1',[1,1.1,2.9]),'X′']),
'T is a curl':two(['X',A_('id⊗cup','3|u2',[0,.15,.95]),'X⊗X⊗X*',A_('β⊗id','3|1>2',[0,1.05,2.9]),'X⊗X⊗X*',A_('id⊗cap','3|c2',[0,2.9,3.6]),'X'],['X',A_('T_{X}','1|t1',[1,.3,2.1]),'X']),
'Meeting time M':two(['X⊗Y',A_('M_{X,Y}','2'),'X⊗Y'],['X⊗Y',A_('β_{X,Y}','2|1>2',[0,.45,2.05]),'Y⊗X',A_('β_{Y,X}','2|1>2',[0,2.05,3.65]),'X⊗Y']),
'Twist of a pair':two(['X⊗Y',A_('T_{X⊗Y}','2|t1,t2 2|1>2 2|1>2',[0,.3,4.4]),'X⊗Y'],['X⊗Y',A_('T_{X}⊗T_{Y}','2|t1,t2',[1,.1,1.55]),'X⊗Y',A_('β∘β','2|1>2 2|1>2',[1,1.5,4.3]),'X⊗Y']),
'Full twist':two([XYZ,A_('(σ_{1}σ_{2})^{3}',s3('1 2 1 2 1 2'),[0,.2,5]),XYZ],[XYZ,A_('T^{−1}⊗T^{−1}⊗T^{−1}','3|t1,t2,t3'),XYZ,A_('T_{X⊗Y⊗Z}','3'),XYZ],{H:280}),
'Time difference':two(['X',A_('d_{T}','1'),'X'],['X',A_('T_{X} − id','1|t1'),'X']),
'Frame':two(['X',A_('δ_{X}','2|1',[0,.75,1.3]).g?{l:'δ_{X}',h:[0,.75,1.3]}:0,'A⊗X',A_('id⊗f','2|b2',[0,2,2.7]),'A⊗X′'],['X',A_('f','1|b1',[1,.25,.95]),'X′',{l:'δ_{X′}',h:[1,1.4,1.95]},'A⊗X′']),
'Coframe law':two(['X',{l:'δ',h:[0,.5,.95]},'A⊗X',{l:'Δ⊗id',h:[0,1.4,1.9]},'A⊗A⊗X'],['X',{l:'δ',h:[1,.5,.95]},'A⊗X',{l:'id⊗δ',h:[1,1.3,1.75]},'A⊗A⊗X']),
'Product':two(['A⊗A⊗A',{l:'μ⊗id',h:[0,.3,1.3]},'A⊗A',{l:'μ',h:[0,1.4,2.4]},'A'],['A⊗A⊗A',{l:'id⊗μ',h:[1,.3,1.3]},'A⊗A',{l:'μ',h:[1,1.4,2.4]},'A']),
'Hopf law':two(['A⊗A',{l:'μ',h:[0,.3,1.5]},'A',{l:'Δ',h:[0,1.8,3]},'A⊗A'],['A⊗A',{l:'Δ⊗Δ',h:[1,.3,1.25]},'A⊗A⊗A⊗A',A_('id⊗β⊗id','4|2>3',[1,1.25,2.6]),'A⊗A⊗A⊗A',{l:'μ⊗μ',h:[1,2.6,3.6]},'A⊗A']),
'Antipode S':two(['A',{l:'Δ'},'A⊗A',A_('S⊗id','2|b1'),'A⊗A',{l:'μ'},'A'],['A',{l:'ε'},'∅',{l:'η'},'A']),
'Frobenius law':two(['A⊗A',{l:'μ',h:[0,.3,1.5]},'A',{l:'Δ_{m}',h:[0,1.8,3]},'A⊗A'],['A⊗A',{l:'id⊗Δ_{m}',h:[1,.3,1.5]},'A⊗A⊗A',{l:'μ⊗id',h:[1,1.6,2.8]},'A⊗A']),
'Leibniz rule':two(['A⊗A',{l:'μ'},'A',A_('d','1|b1'),'A'],['A⊗A',{l:'d⊗id + T⊗d'},'A⊗A',{l:'μ'},'A']),
'Skein relation':two(['X⊗X',A_('σ − σ^{−1}','2|1>2'),'X⊗X'],['X⊗X',A_('h · id','2'),'X⊗X']),
'Cup–cap e':two(['X⊗X',{l:'cap',g:'2|c1',h:[0,0,.9]},'∅',{l:'cup',g:'2|u1',h:[0,1.4,2.3]},'X⊗X'],['X⊗X',A_('q · id − σ','2|1>2'),'X⊗X']),
'Loop value':two(['X⊗X',A_('e','2|c1 2|u1',[0,0,2.1]),'X⊗X',A_('e','2|c1 2|u1',[0,2.1,4.2]),'X⊗X'],['X⊗X',A_('[2] · e','2|c1 2|u1',[1,0,2.3]),'X⊗X']),
'Projector P₂':two(['X⊗X',A_('P_{2}','2'),'X⊗X'],['X⊗X',A_('id − e/[2]','2|c1 2|u1'),'X⊗X']),
'Trace':two(['∅',{l:'tr M'},'∅'],['∅',A_('cup','4|u1,u3'),'X⊗Y⊗(X⊗Y)*',A_('M⊗id','4|1>2 4|1>2'),'X⊗Y⊗(X⊗Y)*',A_('cap','4|c1,c3'),'∅']),
'Borromean braid':two(['X⊗Y⊗Z',...[1,-2,1,-2,1,-2].flatMap((g,i)=>[A_(g>0?'σ_{1}':'σ_{2}^{−1}',s3(''+g),[0,.4+i,1.4+i]),['Y⊗X⊗Z','Y⊗Z⊗X','Z⊗Y⊗X','Z⊗X⊗Y','X⊗Z⊗Y','X⊗Y⊗Z'][i]])],null,{H:470,w:360})};
CD['Trace']=two(['∅',{l:'tr M'},'∅'],['∅',A_('cup','2|u1'),'X⊗Y⊗(X⊗Y)*',A_('M⊗id','4|1>2 4|1>2'),'X⊗Y⊗(X⊗Y)*',A_('cap','2|c1'),'∅']);
for(const p of P){if(CD[p.t])p.cd=CD[p.t];else console.log('kept',p.t)}
Object.assign(by('T is a curl'),{d:'Cross the strand over itself and close the loop on the right. Pull it tight and one full turn is left. Left path: the curl, step by step. Right path: T.'});
Object.assign(by('Coframe law'),{t:'The frame twice',n:'Coassociativity of the frame coaction δ',d:'The ribbon a strand gives off is a record of a past event. Giving off one and splitting it is the same as giving off two, so the records agree however they are grouped.',c:'The equation is the law of a coaction. Records and past events are the reading, not part of it.'});
const back_={t:'Backscatter',n:'The convolution action A⊗X → X: the return leg',d:'The frame sends the strand out and leaves a record of it in the aether. On the way back, an aether ribbon meets that record, the two join and end, and the strand is left.',eq:[backL(),'=',backR()],cd:two(['A⊗X',{l:'act_{X}',h:[0,1.3,2]},'X'],['A⊗X',{l:'id⊗δ_{X}',h:[1,.45,1.1]},'A⊗A⊗X',{l:'(∫∘μ)⊗id',h:[1,1.7,2.5]},'X']),c:'This needs an invariant integral ∫ on the aether. “Backscatter” is a reading of the map: no scattering process is defined.'};P.splice(P.indexOf(by('The frame twice'))+1,0,back_);

by('Borromean braid').c='One arrow per crossing, read upwards beside the braid. The mark at each tail shows which strand goes over. Drag either picture to turn it.';
by('Braid relation').c='Left path: left picture. Right path: right picture.';
by('Meeting time M').c='Left: M as one step. Right: the two crossings it is made of. If M were the identity, the braiding would be symmetric and nothing could link.';
by('Cup–cap e').eq=[ee(0),'= e = q',straight(['X','X'],2.3),'−',braid([1],['X','X'],{pad:.45,h:1.4})];
by('Frobenius law');
const fl=by('Full twist');fl.cd=two([XYZ,{l:'Δ^{2}',g:s3('1 2 1 2 1 2'),h:[0,.2,5]},XYZ],[XYZ,A_('T^{−1}⊗T^{−1}⊗T^{−1}','3|t1,t2,t3'),XYZ,{l:'T_{X⊗Y⊗Z}'},XYZ],{H:290,w:520});
