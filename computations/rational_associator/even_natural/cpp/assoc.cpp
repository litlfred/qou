// Exact-modular solver for the even rational Drinfeld associator, one degree at a time.
//
// Same conventions as even_associator.py:
//   pentagon  Phi(t12,t23+t24) Phi(t13+t23,t34) = Phi(t23,t34) Phi(t12+t13,t24+t34) Phi(t12,t23)
//   hexagon   exp((t13+t23)/2) = Phi(t13,t12) e^{t13/2} Phi(t23,t13) e^{t23/2} Phi(t12,t23)
//   Phi = exp(psi), psi Lie (Lyndon basis, standard bracketing), only even degrees.
// Normal form of U(t_4): (word in a0=t14,a1=t24,a2=t34) (word in b0=t13,b1=t24... no: b1=t23) c^k,
//   c = t12+t13+t23 central in t_3, t_3 acts on Free(a) by derivations
//   b0: a0->[a0,a2], a2->[a2,a0];  b1: a1->[a1,a2], a2->[a2,a1];  c: a_i -> [a_i, a0+a1+a2].
// All arithmetic modulo a prime P < 2^62. Rational reconstruction is done outside (Python).
//
// usage: assoc P n psi_lower.txt mode      mode = solve | check
//   psi file lines: "deg lyndonword num den"   (lyndonword over X,Y)
//   solve: prints rank, particular solution (free vars 0) and null vectors for degree n
//   check: prints number of nonzero monomials of the degree-n defects (pentagon, hexagon)
#include <bits/stdc++.h>
using namespace std;
typedef unsigned long long u64;
typedef __uint128_t u128;
static u64 P;
static inline u64 mulm(u64 a, u64 b) { return (u128)a * b % P; }
static inline u64 addm(u64 a, u64 b) { u64 s = a + b; return s >= P ? s - P : s; }
static inline u64 subm(u64 a, u64 b) { return a >= b ? a - b : a + P - b; }
static u64 powm(u64 a, u64 e) { u64 r = 1; while (e) { if (e & 1) r = mulm(r, a); a = mulm(a, a); e >>= 1; } return r; }
static u64 invm(u64 a) { return powm(a, P - 2); }
static u64 fromll(long long x) { return x >= 0 ? (u64)x % P : subm(0, (u64)(-x) % P); }

// key: ulen(4) u(2*13=26) vlen(4) v(13) k(4)  -> fits in 51 bits
struct Mono { int ul; u64 u; int vl; u64 v; int k; };
static inline u64 pack(const Mono& m) {
    return (u64)m.ul | (m.u << 4) | ((u64)m.vl << 30) | (m.v << 34) | ((u64)m.k << 47);
}
static inline Mono unpack(u64 x) {
    Mono m; m.ul = x & 15; m.u = (x >> 4) & ((1ull << 26) - 1); m.vl = (x >> 30) & 15;
    m.v = (x >> 34) & ((1ull << 13) - 1); m.k = (x >> 47) & 15; return m;
}
static inline int deg(const Mono& m) { return m.ul + m.vl + m.k; }
// u word: letter i at position i (0 = leftmost), 2 bits each
static inline int ulet(u64 u, int i) { return (u >> (2 * i)) & 3; }
static inline int vlet(u64 v, int i) { return (v >> i) & 1; }

typedef unordered_map<u64, u64> Elt;
static int MAXDEG;

static void addto(Elt& e, u64 key, u64 c) {
    if (!c) return;
    auto it = e.find(key);
    if (it == e.end()) e.emplace(key, c);
    else { it->second = addm(it->second, c); if (!it->second) e.erase(it); }
}

// derivation of t3-generator g (0=b0,1=b1,2=c) on a u-word: list of (uword, coef as +-1)
typedef vector<pair<u64, int>> UList;
static map<pair<int, pair<int, u64>>, UList> Dmemo;
static const UList& Dword(int g, int ul, u64 u) {
    auto key = make_pair(g, make_pair(ul, u));
    auto it = Dmemo.find(key);
    if (it != Dmemo.end()) return it->second;
    map<u64, int> acc;
    for (int pos = 0; pos < ul; pos++) {
        int i = ulet(u, pos);
        // image of a_i: list of (x,y,sign) meaning sign*(a_x a_y)
        vector<tuple<int, int, int>> img;
        auto br = [&](int x, int y) { img.push_back({x, y, 1}); img.push_back({y, x, -1}); };
        if (g == 0) { if (i == 0) br(0, 2); else if (i == 2) br(2, 0); }
        else if (g == 1) { if (i == 1) br(1, 2); else if (i == 2) br(2, 1); }
        else { for (int j = 0; j < 3; j++) if (j != i) br(i, j); }
        for (auto& [x, y, s] : img) {
            // new word: u[0..pos) x y u(pos..]
            u64 lo = u & ((1ull << (2 * pos)) - 1);
            u64 hi = u >> (2 * (pos + 1));
            u64 nw = lo | ((u64)x << (2 * pos)) | ((u64)y << (2 * pos + 2)) | (hi << (2 * pos + 4));
            acc[nw] += s;
        }
    }
    UList r;
    for (auto& [w, c] : acc) if (c) r.push_back({w, c});
    return Dmemo[key] = r;
}

// push a t3-word x (b-letters then k copies of c; encoded as vl,v,k) past a u-word:
//   x * u = sum coef * u' * x'   with x' a t3 normal word (vl', v', k')
struct PushTerm { int ul; u64 u; int vl; u64 v; int k; long long c; };
static unordered_map<u64, vector<PushTerm>> Pmemo;
static const vector<PushTerm>& push(int vl, u64 v, int k, int ul, u64 u) {
    u64 key = pack(Mono{ul, u, vl, v, k});
    auto it = Pmemo.find(key);
    if (it != Pmemo.end()) return it->second;
    vector<PushTerm> res;
    if (vl == 0 && k == 0) { res.push_back({ul, u, 0, 0, 0, 1}); }
    else {
        // x = x0 * g, g the rightmost letter of x (a c if k>0, else last b letter)
        int g, vl0 = vl, k0 = k; u64 v0 = v;
        if (k > 0) { g = 2; k0 = k - 1; } else { g = vlet(v, vl - 1); vl0 = vl - 1; v0 = v & ((1ull << vl0) - 1); }
        // g*u = u*g + D_g(u)
        // term 1: push(x0, u) then append g on the right of x'
        {
            const auto& A = push(vl0, v0, k0, ul, u);
            for (auto& t : A) {
                PushTerm s = t;
                if (g == 2) s.k += 1; else { s.v |= ((u64)g << s.vl); s.vl += 1; }
                res.push_back(s);
            }
        }
        const UList& D = Dword(g, ul, u);
        for (auto& [w, sgn] : D) {
            const auto& B = push(vl0, v0, k0, ul + 1, w);
            for (auto& t : B) { PushTerm s = t; s.c *= sgn; res.push_back(s); }
        }
        // merge
        map<tuple<int, u64, int, u64, int>, long long> acc;
        for (auto& t : res) acc[{t.ul, t.u, t.vl, t.v, t.k}] += t.c;
        res.clear();
        for (auto& [kk, c] : acc) if (c) res.push_back({get<0>(kk), get<1>(kk), get<2>(kk), get<3>(kk), get<4>(kk), c});
    }
    return Pmemo[key] = res;
}

static Elt mul(const Elt& A, const Elt& B, int maxdeg) {
    Elt R; R.reserve(A.size() * 4 + 16);
    for (auto& [ka, ca] : A) {
        Mono a = unpack(ka); int da = deg(a);
        for (auto& [kb, cb] : B) {
            Mono b = unpack(kb);
            if (da + deg(b) > maxdeg) continue;
            u64 cab = mulm(ca, cb);
            const auto& T = push(a.vl, a.v, a.k, b.ul, b.u);
            for (auto& t : T) {
                Mono m;
                m.ul = a.ul + t.ul; m.u = a.u | (t.u << (2 * a.ul));
                m.vl = t.vl + b.vl; m.v = t.v | (b.v << t.vl);
                m.k = t.k + b.k;
                addto(R, pack(m), mulm(cab, fromll(t.c)));
            }
        }
    }
    return R;
}
static Elt lin(const vector<pair<u64, const Elt*>>& terms) {
    Elt R;
    for (auto& [c, e] : terms) for (auto& [k, x] : *e) addto(R, k, mulm(c, x));
    return R;
}
static Elt homog(const Elt& e, int d) { Elt r; for (auto& [k, x] : e) if (deg(unpack(k)) == d) r.emplace(k, x); return r; }

// generators as elements
static Elt gen(const string& name) {
    Elt e; auto mk = [&](int ul, u64 u, int vl, u64 v, int k, long long c) { addto(e, pack(Mono{ul, u, vl, v, k}), fromll(c)); };
    if (name == "t14") mk(1, 0, 0, 0, 0, 1);
    else if (name == "t24") mk(1, 1, 0, 0, 0, 1);
    else if (name == "t34") mk(1, 2, 0, 0, 0, 1);
    else if (name == "t13") mk(0, 0, 1, 0, 0, 1);
    else if (name == "t23") mk(0, 0, 1, 1, 0, 1);
    else if (name == "t12") { mk(0, 0, 0, 0, 1, 1); mk(0, 0, 1, 0, 0, -1); mk(0, 0, 1, 1, 0, -1); }
    return e;
}
static Elt sumg(initializer_list<string> names) { Elt r; for (auto& n : names) for (auto& [k, x] : gen(n)) addto(r, k, x); return r; }

// Lyndon words over {0,1}
static vector<string> lyndon(int n) {
    vector<string> out; vector<int> w = {-1};
    while (!w.empty()) {
        w.back()++; int m = w.size();
        if (m == n) { string s; for (int x : w) s += char('X' + (x ? 1 : 0)); out.push_back(s); }
        while ((int)w.size() < n) w.push_back(w[w.size() - m]);
        while (!w.empty() && w.back() == 1) w.pop_back();
    }
    return out;
}
static bool isLyndon(const string& w) { for (size_t i = 1; i < w.size(); i++) if (!(w < w.substr(i))) return false; return true; }

struct Evaluator {
    Elt A, B; map<string, Elt> memo;
    const Elt& L(const string& w) {
        auto it = memo.find(w); if (it != memo.end()) return it->second;
        Elt r;
        if (w.size() == 1) r = (w[0] == 'X') ? A : B;
        else {
            size_t i = 1; for (; i < w.size(); i++) if (isLyndon(w.substr(i))) break;
            const Elt& U = L(w.substr(0, i)); const Elt& V = L(w.substr(i));
            Elt uv = mul(U, V, MAXDEG), vu = mul(V, U, MAXDEG);
            r = uv; for (auto& [k, x] : vu) addto(r, k, subm(0, x));
        }
        return memo[w] = r;
    }
};

// psi: map deg -> vector of (lyndon word, coef mod P)
static map<int, vector<pair<string, u64>>> PSI;

// homogeneous components Phi_k(A,B), k = 0..MAXDEG, from psi (degrees < n plus optional extra)
static vector<Elt> phiComponents(Evaluator& ev) {
    vector<Elt> psi(MAXDEG + 1);
    for (auto& [d, v] : PSI) if (d <= MAXDEG) for (auto& [w, c] : v) for (auto& [k, x] : ev.L(w)) addto(psi[d], k, mulm(c, x));
    // Phi = sum_m psi^m / m!
    vector<Elt> phi(MAXDEG + 1), pw(MAXDEG + 1);
    phi[0][pack(Mono{0, 0, 0, 0, 0})] = 1;
    pw = vector<Elt>(MAXDEG + 1); pw[0][pack(Mono{0, 0, 0, 0, 0})] = 1;
    u64 fact = 1;
    for (int m = 1; m <= MAXDEG / 2; m++) {
        vector<Elt> np(MAXDEG + 1);
        for (int j = 2; j <= MAXDEG; j++) if (!psi[j].empty())
            for (int i = 0; i + j <= MAXDEG; i++) if (!pw[i].empty()) {
                Elt t = mul(psi[j], pw[i], MAXDEG);
                for (auto& [k, x] : t) addto(np[i + j], k, x);
            }
        pw = np; fact = mulm(fact, m); u64 fi = invm(fact);
        for (int d = 0; d <= MAXDEG; d++) for (auto& [k, x] : pw[d]) addto(phi[d], k, mulm(fi, x));
    }
    return phi;
}
static vector<Elt> expHalf(const Elt& x) {
    vector<Elt> r(MAXDEG + 1); r[0][pack(Mono{0, 0, 0, 0, 0})] = 1;
    Elt cur = r[0]; u64 f = 1;
    for (int k = 1; k <= MAXDEG; k++) {
        cur = mul(x, cur, MAXDEG); f = mulm(f, mulm(2, k)); u64 fi = invm(f);
        for (auto& [kk, v] : cur) addto(r[k], kk, mulm(fi, v));
    }
    return r;
}
// degree-n part of a product of graded factors
static Elt prodDeg(const vector<vector<Elt>*>& fs, int n) {
    // dynamic: G = first factor; multiply successively, keep all degrees <= n
    vector<Elt> G = *fs[0];
    for (size_t f = 1; f < fs.size(); f++) {
        vector<Elt> H(n + 1);
        for (int i = 0; i <= n; i++) if (!G[i].empty())
            for (int j = 0; i + j <= n; j++) if (!(*fs[f])[j].empty()) {
                if (f + 1 == fs.size() && i + j != n) continue;
                Elt t = mul(G[i], (*fs[f])[j], n);
                for (auto& [k, x] : t) addto(H[i + j], k, x);
            }
        G = H;
    }
    return G[n];
}

int main(int argc, char** argv) {
    P = stoull(argv[1]); int n = atoi(argv[2]); string mode = argv[4];
    MAXDEG = n;
    {
        ifstream f(argv[3]); int d; string w; long long a, b;
        while (f >> d >> w >> a >> b) PSI[d].push_back({w, mulm(fromll(a), invm(fromll(b)))});
    }
    if (mode == "solve") PSI.erase(n);
    auto t0 = chrono::steady_clock::now();
    auto el = [&]() { return chrono::duration<double>(chrono::steady_clock::now() - t0).count(); };
    // argument pairs
    vector<pair<Elt, Elt>> pent = {
        {sumg({"t12"}), sumg({"t23", "t24"})}, {sumg({"t13", "t23"}), sumg({"t34"})},
        {sumg({"t23"}), sumg({"t34"})}, {sumg({"t12", "t13"}), sumg({"t24", "t34"})}, {sumg({"t12"}), sumg({"t23"})}};
    vector<pair<Elt, Elt>> hexa = {{gen("t13"), gen("t12")}, {gen("t23"), gen("t13")}, {gen("t12"), gen("t23")}};
    vector<Evaluator> EP(5), EH(3);
    for (int i = 0; i < 5; i++) { EP[i].A = pent[i].first; EP[i].B = pent[i].second; }
    for (int i = 0; i < 3; i++) { EH[i].A = hexa[i].first; EH[i].B = hexa[i].second; }
    vector<vector<Elt>> FP(5), FH(3);
    for (int i = 0; i < 5; i++) { FP[i] = phiComponents(EP[i]); fprintf(stderr, "phi pent %d done %.1fs size %zu\n", i, el(), FP[i][n].size()); }
    for (int i = 0; i < 3; i++) FH[i] = phiComponents(EH[i]);
    Elt Pdef = prodDeg({&FP[0], &FP[1]}, n);
    Elt R = prodDeg({&FP[2], &FP[3], &FP[4]}, n);
    for (auto& [k, x] : R) addto(Pdef, k, subm(0, x));
    fprintf(stderr, "pentagon base defect %zu terms %.1fs\n", Pdef.size(), el());
    auto e13 = expHalf(gen("t13")), e23 = expHalf(gen("t23")), e1323 = expHalf(sumg({"t13", "t23"}));
    Elt Hdef = e1323[n];
    Elt HR = prodDeg({&FH[0], &e13, &FH[1], &e23, &FH[2]}, n);
    for (auto& [k, x] : HR) addto(Hdef, k, subm(0, x));
    fprintf(stderr, "hexagon base defect %zu terms %.1fs\n", Hdef.size(), el());
    if (mode == "check") { printf("defects %zu %zu\n", Pdef.size(), Hdef.size()); return 0; }
    // columns
    auto lw = lyndon(n); int nv = lw.size();
    vector<Elt> colP(nv), colH(nv);
    int sgnP[5] = {1, 1, -1, -1, -1};
    for (int j = 0; j < nv; j++) {
        for (int i = 0; i < 5; i++) for (auto& [k, x] : EP[i].L(lw[j])) addto(colP[j], k, sgnP[i] == 1 ? x : subm(0, x));
        for (int i = 0; i < 3; i++) for (auto& [k, x] : EH[i].L(lw[j])) addto(colH[j], k, subm(0, x));
        if (j % 10 == 0) fprintf(stderr, "col %d/%d %.1fs\n", j, nv, el());
    }
    // rows: union of keys, two blocks
    // incremental elimination, rows as dense vectors length nv+1 (last = rhs = -base)
    vector<vector<u64>> basis; vector<int> pivc;
    long long nrows = 0; bool bad = false;
    auto feed = [&](vector<Elt>& cols, Elt& base) {
        unordered_map<u64, vector<u64>> rows;
        for (int j = 0; j < nv; j++) for (auto& [k, x] : cols[j]) { auto& r = rows[k]; if (r.empty()) r.assign(nv + 1, 0); r[j] = x; }
        for (auto& [k, x] : base) { auto& r = rows[k]; if (r.empty()) r.assign(nv + 1, 0); r[nv] = subm(0, x); }
        for (auto& [k, r] : rows) {
            nrows++;
            for (size_t b = 0; b < basis.size(); b++) {
                int c = pivc[b]; if (!r[c]) continue; u64 f = r[c];
                for (int j = 0; j <= nv; j++) if (basis[b][j]) r[j] = subm(r[j], mulm(f, basis[b][j]));
            }
            int c = -1; for (int j = 0; j < nv; j++) if (r[j]) { c = j; break; }
            if (c < 0) { if (r[nv]) bad = true; continue; }
            u64 iv = invm(r[c]); for (int j = 0; j <= nv; j++) r[j] = mulm(r[j], iv);
            for (size_t b = 0; b < basis.size(); b++) { u64 f = basis[b][c]; if (f) for (int j = 0; j <= nv; j++) basis[b][j] = subm(basis[b][j], mulm(f, r[j])); }
            basis.push_back(r); pivc.push_back(c);
        }
    };
    feed(colP, Pdef); feed(colH, Hdef);
    fprintf(stderr, "rows %lld rank %zu %.1fs\n", nrows, basis.size(), el());
    printf("degree %d nvar %d rows %lld rank %zu consistent %d\n", n, nv, nrows, basis.size(), bad ? 0 : 1);
    vector<u64> part(nv, 0); vector<bool> isp(nv, false);
    for (size_t b = 0; b < basis.size(); b++) { part[pivc[b]] = basis[b][nv]; isp[pivc[b]] = true; }
    printf("PART"); for (int j = 0; j < nv; j++) printf(" %llu", part[j]); printf("\n");
    for (int f = 0; f < nv; f++) if (!isp[f]) {
        vector<u64> v(nv, 0); v[f] = 1;
        for (size_t b = 0; b < basis.size(); b++) v[pivc[b]] = subm(0, basis[b][f]);
        printf("NULL"); for (int j = 0; j < nv; j++) printf(" %llu", v[j]); printf("\n");
    }
    printf("WORDS"); for (auto& w : lw) printf(" %s", w.c_str()); printf("\n");
}
