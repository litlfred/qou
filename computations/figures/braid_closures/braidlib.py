"""Braid words in B3 (generators s0, s1), closures, and link invariants.
Word convention: a word is a list of signed generator indices read LEFT->RIGHT,
drawn BOTTOM->TOP. +i = sigma_i (positive, right-handed crossing of positions
i,i+1, writhe +1); -i-1 encodes sigma_i^{-1}. We store as (i, eps)."""
import sympy as sp
t = sp.symbols('t', positive=True)

WORDS = {
  "e":   [(0,1),(1,1),(0,1)],                 # s0 s1 s0
  "mu":  [(0,1)]*4 + [(1,-1)],                # s0^4 s1^-1
  "V":   [(0,1),(1,-1)],                      # s0 s1^-1
  "V2":  [(0,1),(1,-1),(0,1),(1,-1)],         # (s0 s1^-1)^2
  "C0":  [(0,1)]*2 + [(1,-1),(0,1),(1,-1)],   # former ruled tau word, excluded by lk = generation
  "C2a": [(0,1)]*6 + [(1,-1)],               # tau candidate K5 (writhe 5) s0^6 s1^-1
  # earlier tau candidates, all excluded (report-7B): grade7b.py NAMED, 1-indexed there
  "C1":  [(0,1),(1,1),(0,1)]*5,               # Delta^5
  "C2b": [(0,1)]*6 + [(1,1)],
  "C3a": [(0,-1),(0,-1),(1,1),(0,1),(0,1),(0,1),(1,1)],
  "C3b": [(0,-1),(1,1),(0,-1),(1,1),(1,1),(1,1),(1,1)],
  "C3c": [(0,-1),(1,1),(1,1),(0,-1),(1,1),(1,1),(1,1)],
  "K7":  [(0,1)]*5 + [(1,1),(0,1)],          # tau candidate K7 (writhe 7) s0^5 s1 s0, report-7B
  "g":   [(0,1)]*3 + [(1,-1)] + [(0,-1)]*2,   # s0^3 s1^-1 s0^-2 = s0^2 V s0^-2
}
def inv(w): return [(i,-e) for (i,e) in reversed(w)]

def perm(w, n=3):
    p = list(range(n))           # p[pos] = strand at position
    for i,_ in w: p[i],p[i+1] = p[i+1],p[i]
    return p
def components(w, n=3):
    # closure: strand starting at bottom position k ends at top position pi(k)
    pos = list(range(n))
    for i,_ in w: pos[i],pos[i+1]=pos[i+1],pos[i]
    # pos[j] = start-position of strand now at j; map start->end
    end = {pos[j]: j for j in range(n)}
    seen, comps = set(), []
    for k in range(n):
        if k in seen: continue
        c=[]; x=k
        while x not in seen: seen.add(x); c.append(x); x=end[x]
        comps.append(c)
    return comps

def linking_numbers(w, n=3):
    comps = components(w,n); cid={}
    for ci,c in enumerate(comps):
        for k in c: cid[k]=ci
    pos=list(range(n)); lk={}
    for i,e in w:
        a,b = cid[pos[i]], cid[pos[i+1]]
        if a!=b:
            key=tuple(sorted((a,b))); lk[key]=lk.get(key,0)+sp.Rational(e,2)
        pos[i],pos[i+1]=pos[i+1],pos[i]
    return comps, lk

def burau(w, n=3):
    # unreduced Burau, sigma_i -> I_{i-1} + [[1-t, t],[1,0]] + I
    M = sp.eye(n)
    for i,e in w:
        B = sp.eye(n); B[i,i]=1-t; B[i,i+1]=t; B[i+1,i]=1; B[i+1,i+1]=0
        M = M*(B if e>0 else B.inv())
    return sp.simplify(M)
def reduced_burau(w, n=3):
    """Reduced Burau: sigma_i -> I_{i-1} (+) [[1,0,0],[t,-t,1],[0,0,1]] (+) I,
    trimmed to (n-1)x(n-1) (Kassel-Turaev convention)."""
    M = sp.eye(n-1)
    for i,e in w:
        B = sp.eye(n-1)
        B[i,i] = -t
        if i-1 >= 0: B[i,i-1] = t
        if i+1 <= n-2: B[i,i+1] = 1
        M = M*(B if e>0 else B.inv())
    return M
def alexander(w, n=3):
    # Delta(closure) = det(I - psi_r(beta)) * (1-t)/(1-t^n)
    d = sp.factor(sp.simplify((sp.eye(n-1)-reduced_burau(w,n)).det()*(1-t)/(1-t**n)))
    return normalise(d)
def normalise(p):
    p = sp.expand(sp.simplify(p))
    if p==0: return p
    num,den = sp.fraction(sp.together(p))
    num = sp.Poly(sp.expand(num), t)
    # strip powers of t
    c = num.all_coeffs()[::-1]; k=0
    while c[k]==0: k+=1
    q = sp.Poly(list(reversed(c[k:])), t).as_expr()
    lc = sp.Poly(q,t).LC()
    return sp.factor(sp.expand(q*sp.sign(lc)))

# --- Jones from the closed-braid diagram via Kauffman bracket (state sum) ---
A = sp.symbols('A')
def pd_from_braid(w, n=3):
    """Arc labels: each strand segment between events gets a label; closure
    identifies top position j with bottom position j. Returns crossings as
    (bl, br, tl, tr, over) with over in {'bl->tr','br->tl'} and writhe."""
    lab = list(range(n)); nxt = n; X=[]
    bottom = lab[:]
    for i,e in w:
        bl, br = lab[i], lab[i+1]
        tl, tr = nxt, nxt+1; nxt+=2
        # strand bl goes to top-right, br goes to top-left
        X.append((bl,br,tl,tr,e))
        lab[i], lab[i+1] = tl, tr
    # closure identifications top lab[j] == bottom j
    uf = {}
    def f(x):
        while uf.get(x,x)!=x: x=uf[x]
        return x
    for j in range(n): uf[f(lab[j])] = f(bottom[j])
    return [tuple(f(x) for x in c[:4])+(c[4],) for c in X], n
def bracket(w, n=3):
    X, _ = pd_from_braid(w,n)
    # free loops (strands with no crossing) counted via labels
    import itertools
    total = 0
    labels = set()
    for c in X: labels |= set(c[:4])
    # strands never touched by a crossing
    _, nn = pd_from_braid(w,n)
    for s in itertools.product([0,1], repeat=len(X)):
        uf={}
        def f(x):
            while uf.get(x,x)!=x: x=uf[x]
            return x
        def u(a,b): uf[f(a)]=f(b)
        na=0
        for (bl,br,tl,tr,e),si in zip(X,s):
            # Positive crossing (e=+1): over strand runs bl->tr. Rotating the
            # over strand counterclockwise sweeps the top and bottom regions,
            # so the A-smoothing is vertical (bl-tl, br-tr) and B horizontal.
            # Checked: closure of s0^2 (B2) gives -t^{1/2}-t^{5/2}, the
            # positive Hopf link; s0^4 matches the skein recursion for T(2,4).
            hor = (si==1) if e>0 else (si==0)
            if hor: u(bl,br); u(tl,tr)
            else:   u(bl,tl); u(br,tr)
            na += 1 if si==0 else 0
        loops = len({f(x) for x in labels})
        nb = len(X)-na
        total += A**(na-nb) * (-A**2-A**-2)**(loops-1)
    return sp.expand(total)
def jones(w, n=3):
    wr = sum(e for _,e in w)
    # unused strands (identity) add disjoint unknots: none here for 3-strand words that touch all
    br = bracket(w,n)
    f = sp.expand((-A**3)**(-wr)*br)
    s = sp.symbols('s')  # s = t^{1/2}; A = t^{-1/4} => A^4 = t^-1
    V = sp.expand(f.subs(A, s**sp.Rational(-1,2)))
    return sp.expand(V)  # in s = t^{1/2}

def jones_skein_T2(nn):
    s = sp.symbols('s')  # t = s^2
    V = {0: -(s + 1/s), 1: sp.Integer(1)}
    for k in range(2, nn+1):
        # t^-1 V(L+) - t V(L-) = (t^{1/2}-t^{-1/2}) V(L0)
        V[k] = sp.expand(s**2*((s**2)*V[k-2] + (s - 1/s)*V[k-1]))
    return V[nn]
