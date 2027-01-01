U=58
C=['#2b6cb0','#d97706','#2f855a']  # strand colours follow the strand
out=[]
def P(pts,f,op=1,st='none',sw=1,dash=''): return f'<polygon points="{" ".join(f"{x:.1f},{y:.1f}" for x,y in pts)}" fill="{f}" fill-opacity="{op}" stroke="{st}" stroke-width="{sw}" stroke-linejoin="round" {dash}/>'
def L(a,b,c='#334155',w=1.6,d=''): return f'<line x1="{a[0]:.1f}" y1="{a[1]:.1f}" x2="{b[0]:.1f}" y2="{b[1]:.1f}" stroke="{c}" stroke-width="{w}" stroke-linecap="round" {"stroke-dasharray=%r"%d if d else ""}/>'
def lp(a,b,t): return (a[0]+(b[0]-a[0])*t,a[1]+(b[1]-a[1])*t)
h=1/3 # the ribbon's corner offset: middle third of a slanted side
def word(w,n,x0,y0,tail=.55,cols=None):
    """word read bottom to top; +i: strand from lower left passes in front"""
    col=list(cols or C[:n]); S=[];y=0;last=[None]*n;rows=[]
    for g in w:
        i=abs(g)-1
        need=max([last[j]+ (2 if (last[j] is not None and wl[j]==i) else 1) for j in(i,i+1) if last[j] is not None] or [tail+.5]) if rows else tail+.5
        for j in(i,i+1): pass
        rows.append((g,i,need)); 
        for j in(i,i+1): last[j]=need; wl[j]=i
    H=(max(r[2] for r in rows)+.5 if rows else 1)+tail
    X=lambda x:x0+x*U; Y=lambda y:y0+(H-y)*U
    back=[];cur=[0.0]*n; side=[None]*n
    dx=1/6
    def straight(j,y1,s1,y2,s2,c):
        # end slants: s=+1 rises to the right, -1 falls, 0 flat
        a=[(X(j-dx),Y(y1-s1*dx)),(X(j+dx),Y(y1+s1*dx)),(X(j+dx),Y(y2+s2*dx)),(X(j-dx),Y(y2-s2*dx))]
        return P(a,c,.9,c,.6)
    for g,i,yc in rows:
        f=g>0
        T,B,Lf,R=(X(i+.5),Y(yc+1)),(X(i+.5),Y(yc-1)),(X(i-.5),Y(yc)),(X(i+1.5),Y(yc))
        back.append(straight(i,cur[i],side[i] or 0,yc-.5,-1,col[i])); back.append(straight(i+1,cur[i+1],side[i+1] or 0,yc-.5,1,col[i+1]))
        ll=(lp(Lf,B,h),lp(Lf,B,2*h)); ur=(lp(T,R,h),lp(T,R,2*h)); lr=(lp(B,R,h),lp(B,R,2*h)); ul=(lp(Lf,T,h),lp(Lf,T,2*h))
        o=(X(i+.5),Y(yc)); lh=(lp(Lf,R,h),lp(Lf,R,2*h)); vt=(lp(T,B,h),lp(T,B,2*h))
        s=P([T,R,B,Lf],'#94a3b8',.10)
        fr=dict(h=[(ll,lh,ur),(Lf,R)],v=[(lr,vt,ul),(T,B)])
        F,K=('h','v') if f else ('v','h'); cf,ck=(col[i],col[i+1]) if f else (col[i+1],col[i])
        def rib(k,c,front):
            (a,m,b),e=fr[k]
            if k=='h': q1=[a[0],a[1],m[1],m[0]]; q2=[m[0],m[1],b[1],b[0]]
            else: q1=[a[0],a[1],m[0],m[1]]; q2=[m[0],m[1],b[1],b[0]] 
            if k=='v': q1=[a[0],m[1],m[0],a[1]]; q2=[m[1],b[0],b[1],m[0]]
            r=P(q1,c,.92 if front else .62,c,.5)+P(q2,c,.92 if front else .62,c,.5)
            # second face a little darker: the fold
            return r+P(q2,'#000',.13)
        s+=rib(K,ck,0)+L(*fr[K][1],w=1.2,d='4 4')
        s+=P([T,R,B,Lf],'#ffffff',.10)+rib(F,cf,1)+L(*fr[F][1],w=1.8)
        for a,b in((T,R),(R,B),(B,Lf),(Lf,T)): s+=L(a,b,w=1.5)
        back.append(s); col[i],col[i+1]=col[i+1],col[i]
        cur[i]=yc+.5;cur[i+1]=yc+.5;side[i]=1;side[i+1]=-1
    # sides at leaving: upper left side rises to the right, upper right falls
    for j in range(n): back.append(straight(j,cur[j],side[j] or 0,H,0,col[j]))
    return ''.join(back),n-1,H
wl=[None]*3
def W(w,n,cx,base,**k):
    global wl; wl=[None]*n
    s,wid,H=word(w,n,0,0,**k); return f'<g transform="translate({cx-wid*U/2:.1f},{base-H*U:.1f})">{s}</g>'
def arc(cx,base,up,c):
    r=.5*U; a,b=r+U/6,r-U/6; l=U*.9; sg=-1 if up else 1; sw=1 if up else 0
    y=base-(0 if up else l+a); yy=base-l if up else base-a
    top=base if up else base-a-l
    d=f'M{cx-a:.1f},{top:.1f} L{cx-a:.1f},{yy:.1f} A{a:.1f},{a:.1f} 0 0 {sw} {cx+a:.1f},{yy:.1f} L{cx+a:.1f},{top:.1f} L{cx+b:.1f},{top:.1f} L{cx+b:.1f},{yy:.1f} A{b:.1f},{b:.1f} 0 0 {1-sw} {cx-b:.1f},{yy:.1f} L{cx-b:.1f},{top:.1f} Z'
    return f'<path d="{d}" fill="{c}" fill-opacity=".9"/>'
def t(x,y,s,z=15,w=400,c='#0f172a',a='middle'): return f'<text x="{x}" y="{y}" font-size="{z}" font-weight="{w}" fill="{c}" text-anchor="{a}">{s}</text>'
def card(x,y,w,hh,title,sub,body): return f'<g transform="translate({x},{y})"><rect width="{w}" height="{hh}" rx="10" fill="#fff" stroke="#cbd5e1"/>{t(18,28,title,17,600,a="start")}{t(18,49,sub,13,400,"#475569","start")}{body}</g>'
S=[]

S.append(card(20,70,250,230,'Crossing','Lower-left strand in front',W([1],2,125,210)))
S.append(card(290,70,250,230,'Its inverse','Mirror image: front and back swap',W([-1],2,125,210)))
S.append(card(560,70,250,230,'Cap','Two strands end. No crossing',arc(125,190,True,C[0])))
S.append(card(830,70,250,230,'Cup','Two strands begin. No crossing',arc(125,190,False,C[0])))
S.append(card(20,320,440,330,'Undoing a crossing','A crossing, then its inverse, is two straight strands',W([1,-1],2,120,312)+t(245,200,'=',28)+W([],2,340,240)))
S.append(card(480,320,600,330,'Braid relation','The middle crossing slides past the third strand',W([1,2,1],3,150,312)+t(300,200,'=',28)+W([2,1,2],3,450,312)))
p=W([],3,90,235)+t(190,180,'+ \u03c6\u2080',18)+W([1],3,300,235)+t(412,180,'+ \u03c6\u2081',18)+W([2],3,510,235)+t(640,180,'+ \u03c6\u2080\u2081',18)+W([1,-2],3,755,262)
S.append(card(20,670,850,280,'Photon','A sum of four braids on three strands; the \u03c6 are weights',p))
S.append(card(890,670,190,280,'Electron','\u03c3\u2080 \u03c3\u2081 \u03c3\u2080',f'<g transform="translate(90,268) scale(.78)">{W([1,2,1],3,0,0)}</g>'))
svg=f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1100 1020" width="1100" height="1020" font-family="Helvetica,Arial,sans-serif"><rect width="1100" height="1020" fill="#f8fafc"/>{t(20,34,"Mockup: ribbons on tetrahedra",22,700,a="start")}{t(20,56,"One tetrahedron at each crossing, seen along the line between two opposite edges. Solid edge in front, dashed edge behind.",14,400,"#475569","start")}{"".join(S)}{t(20,980,"Each ribbon covers the middle third of the edges it meets, and folds over the front or the back edge. Read from bottom to top.",14,400,"#475569","start")}{t(20,1002,"Which crossing counts as positive still has to be checked against the book.",14,400,"#475569","start")}</svg>'
open('mock.svg','w').write(svg)
open('mock.html','w').write('<!DOCTYPE html><meta charset="utf-8"><body style="margin:0">'+svg)
