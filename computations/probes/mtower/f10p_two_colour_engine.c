/* F10p: two-colour coloured Jones of 3-braid closures, exact in GF(P), P < 2^30 (no floating point).
 * C port of f10p_two_colour_engine.py (Kauffman-Lins recoupling; colours follow the strands).
 * Pre-registration: briefs/f10p_two_colour_register.md (bean qou-mtrc).
 *
 * Usage: f10p_engine P A WORD BMIN BMAX W EXTRA
 *   WORD   e.g. "0:1 1:-1 0:1" (generator:sign)
 *   for b in BMIN..BMAX prints lines "b a J_{a,b}" for a = 0 .. (W*b)/2 + EXTRA
 *   (component of strand 0 has colour a, the other component colour b; self-writhe removed).
 * Build: gcc -O2 -fopenmp -o f10p_engine f10p_two_colour_engine.c
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>

typedef uint64_t u64;
static u64 P, Aval, Ainv;
static int NF;
static u64 *qi, *fac, *ifac;

static u64 pw(u64 b, u64 e) { u64 r = 1; b %= P; while (e) { if (e & 1) r = r * b % P; b = b * b % P; e >>= 1; } return r; }
static u64 inv(u64 a) { return pw(a, P - 2); }
static u64 apow(long e) { return e >= 0 ? pw(Aval, (u64)e) : pw(Ainv, (u64)(-e)); }
static int adm(int a, int b, int c) { return ((a + b + c) % 2 == 0) && abs(a - b) <= c && c <= a + b; }
static u64 neg(u64 v) { return v ? P - v : 0; }
static u64 delta(int n) { return (n & 1) ? neg(qi[n + 1]) : qi[n + 1]; }
static u64 idelta(int n) { u64 v = ifac[n + 1] * fac[n] % P; return (n & 1) ? neg(v) : v; }
/* 1 / theta(a,b,c) */
static u64 itheta(int a, int b, int c) {
    int m = (a + b - c) / 2, n = (b + c - a) / 2, p = (a + c - b) / 2;
    u64 t = ifac[m + n + p + 1] * ifac[m] % P * ifac[n] % P * ifac[p] % P * fac[m + n] % P * fac[n + p] % P * fac[p + m] % P;
    return ((m + n + p) & 1) ? neg(t) : t;
}
static u64 tet(int A_, int B, int E, int C, int D, int F) {
    int a[4] = {(A_ + D + E) / 2, (B + C + E) / 2, (A_ + B + F) / 2, (C + D + F) / 2};
    int b[3] = {(B + D + E + F) / 2, (A_ + C + E + F) / 2, (A_ + B + C + D) / 2};
    u64 pref = 1;
    for (int j = 0; j < 3; j++) for (int i = 0; i < 4; i++) pref = pref * fac[b[j] - a[i]] % P;
    int e[6] = {A_, B, C, D, E, F};
    for (int i = 0; i < 6; i++) pref = pref * ifac[e[i]] % P;
    int lo = a[0], hi = b[0];
    for (int i = 1; i < 4; i++) if (a[i] > lo) lo = a[i];
    for (int j = 1; j < 3; j++) if (b[j] < hi) hi = b[j];
    u64 s = 0;
    for (int z = lo; z <= hi; z++) {
        u64 t = fac[z + 1];
        for (int i = 0; i < 4; i++) t = t * ifac[z - a[i]] % P;
        for (int j = 0; j < 3; j++) t = t * ifac[b[j] - z] % P;
        s = (z & 1) ? (s + P - t) % P : (s + t) % P;
    }
    return pref * s % P;
}
static u64 lam(int a, int b, int x, int sgn) {
    long e = ((long)a * (a + 2) + (long)b * (b + 2) - (long)x * (x + 2)) / 2;
    u64 v = apow(sgn > 0 ? e : -e);
    return (((a + b - x) / 2) & 1) ? neg(v) : v;
}
static int xs(int a, int b, int c, int m, int *X) {
    int n = 0;
    for (int x = abs(a - b); x <= a + b; x += 2) if (adm(x, c, m)) X[n++] = x;
    return n;
}
static int ys(int a, int b, int c, int m, int *Y) {
    int n = 0;
    for (int y = abs(b - c); y <= b + c; y += 2) if (adm(a, y, m)) Y[n++] = y;
    return n;
}
/* F[x][y] (n x n) and G[y][x] for the triple (a,b,c), total m */
static void FG(int a, int b, int c, int m, int n, const int *X, const int *Y, u64 *F, u64 *G) {
    u64 *ny = malloc(sizeof(u64) * n), *nx = malloc(sizeof(u64) * n);
    for (int j = 0; j < n; j++) ny[j] = delta(Y[j]) * itheta(b, c, Y[j]) % P * itheta(a, Y[j], m) % P;
    for (int i = 0; i < n; i++) nx[i] = delta(X[i]) * itheta(a, b, X[i]) % P * itheta(X[i], c, m) % P;
    for (int i = 0; i < n; i++) for (int j = 0; j < n; j++) {
        u64 t = tet(b, c, X[i], m, a, Y[j]);
        F[i * n + j] = t * ny[j] % P;
        G[j * n + i] = t * nx[i] % P;
    }
    free(ny); free(nx);
}
static void matmul(int n, const u64 *M, const u64 *N, u64 *R) {
    for (int i = 0; i < n; i++) for (int j = 0; j < n; j++) {
        u64 s = 0;
        for (int t = 0; t < n; t++) { s += M[i * n + t] * N[t * n + j] % P; }
        R[i * n + j] = s % P;
    }
}
#define MAXW 64
static int wg[MAXW], wsgn[MAXW], wl;

/* generator matrices are cached per (arrangement index, generator, sign) for the current (colour set, m) */
static u64 bracket(int c0, int c1, int c2) {
    u64 tot = 0;
    int cmax = c0 + c1 + c2;
    int *X = malloc(sizeof(int) * (cmax + 2)), *Y = malloc(sizeof(int) * (cmax + 2)), *X2 = malloc(sizeof(int) * (cmax + 2)), *Y2 = malloc(sizeof(int) * (cmax + 2));
    for (int m = cmax % 2; m <= cmax; m += 2) {
        int n = xs(c0, c1, c2, m, X);
        if (!n) continue;
        /* arrangements seen: up to 6 permutations; cache key = cols */
        int arr[6][3]; int na = 0;
        u64 *gm[6][2][2]; memset(gm, 0, sizeof(gm));
        u64 *M = NULL, *T = malloc(sizeof(u64) * n * n);
        int cur[3] = {c0, c1, c2};
        for (int l = 0; l < wl; l++) {
            int ai = -1;
            for (int t = 0; t < na; t++) if (arr[t][0] == cur[0] && arr[t][1] == cur[1] && arr[t][2] == cur[2]) ai = t;
            if (ai < 0) { ai = na++; memcpy(arr[ai], cur, sizeof(cur)); }
            int g = wg[l], s = wsgn[l] > 0 ? 1 : 0;
            if (!gm[ai][g][s]) {
                u64 *Mg = calloc((size_t)n * n, sizeof(u64));
                int a = cur[0], b = cur[1], c = cur[2];
                if (g == 0) {
                    int nn = xs(a, b, c, m, X2);
                    if (nn != n) { fprintf(stderr, "dimension mismatch\n"); exit(2); }
                    for (int i = 0; i < n; i++) Mg[i * n + i] = lam(a, b, X2[i], wsgn[l]);
                } else {
                    u64 *F = malloc(sizeof(u64) * n * n), *G = malloc(sizeof(u64) * n * n), *F2 = malloc(sizeof(u64) * n * n), *G2 = malloc(sizeof(u64) * n * n);
                    int nx = xs(a, b, c, m, X2), nyv = ys(a, b, c, m, Y);
                    if (nx != n || nyv != n) { fprintf(stderr, "dimension mismatch\n"); exit(2); }
                    FG(a, b, c, m, n, X2, Y, F, G);
                    nx = xs(a, c, b, m, X2); nyv = ys(a, c, b, m, Y2);
                    if (nx != n || nyv != n) { fprintf(stderr, "dimension mismatch\n"); exit(2); }
                    FG(a, c, b, m, n, X2, Y2, F2, G2);
                    for (int i = 0; i < n; i++) for (int j = 0; j < n; j++) F[i * n + j] = F[i * n + j] * lam(b, c, Y[j], wsgn[l]) % P;
                    matmul(n, F, G2, Mg);
                    free(F); free(G); free(F2); free(G2);
                }
                gm[ai][g][s] = Mg;
            }
            if (!M) { M = malloc(sizeof(u64) * n * n); memcpy(M, gm[ai][g][s], sizeof(u64) * n * n); }
            else { matmul(n, M, gm[ai][g][s], T); memcpy(M, T, sizeof(u64) * n * n); }
            int t = cur[g]; cur[g] = cur[g + 1]; cur[g + 1] = t;
        }
        if (cur[0] != c0 || cur[1] != c1 || cur[2] != c2) { fprintf(stderr, "colouring not compatible with closure\n"); exit(2); }
        u64 tr = 0;
        for (int i = 0; i < n; i++) tr = (tr + M[i * n + i]) % P;
        tot = (tot + delta(m) * tr) % P;
        free(M); free(T);
        for (int t = 0; t < 6; t++) for (int g = 0; g < 2; g++) for (int s = 0; s < 2; s++) free(gm[t][g][s]);
    }
    free(X); free(Y); free(X2); free(Y2);
    return tot;
}

int main(int argc, char **argv) {
    if (argc < 8) { fprintf(stderr, "usage: P A WORD BMIN BMAX W EXTRA\n"); return 1; }
    P = strtoull(argv[1], 0, 10); Aval = strtoull(argv[2], 0, 10) % P; Ainv = inv(Aval);
    char *w = strdup(argv[3]);
    for (char *tok = strtok(w, " "); tok; tok = strtok(NULL, " ")) { int g, s; sscanf(tok, "%d:%d", &g, &s); wg[wl] = g; wsgn[wl] = s; wl++; }
    int bmin = atoi(argv[4]), bmax = atoi(argv[5]), W = atoi(argv[6]), extra = atoi(argv[7]);
    /* components and self-writhe */
    int pos[3] = {0, 1, 2}, cs1[MAXW], cs2[MAXW];
    for (int l = 0; l < wl; l++) { cs1[l] = pos[wg[l]]; cs2[l] = pos[wg[l] + 1]; int t = pos[wg[l]]; pos[wg[l]] = pos[wg[l] + 1]; pos[wg[l] + 1] = t; }
    if (pos[0] != 0) { fprintf(stderr, "strand 0 is not a component by itself\n"); return 1; }
    int selfB = 0;
    for (int l = 0; l < wl; l++) if (cs1[l] != 0 && cs2[l] != 0) selfB += wsgn[l];
    for (int l = 0; l < wl; l++) if (cs1[l] == 0 && cs2[l] == 0) { fprintf(stderr, "unexpected self-crossing of strand 0\n"); return 1; }
    int amax = (W * bmax) / 2 + extra;
    NF = 2 * (amax + 2 * bmax) + 16;
    qi = malloc(sizeof(u64) * (NF + 2)); fac = malloc(sizeof(u64) * (NF + 2)); ifac = malloc(sizeof(u64) * (NF + 2));
    u64 a2 = Aval * Aval % P, a2i = Ainv * Ainv % P, hi = inv((a2 + P - a2i) % P), x = 1, xi = 1;
    for (int n = 0; n < NF + 2; n++) { qi[n] = (x + P - xi) % P * hi % P; x = x * a2 % P; xi = xi * a2i % P; }
    fac[0] = 1;
    for (int n = 1; n < NF + 2; n++) { if (!qi[n]) { fprintf(stderr, "[n] = 0 mod P\n"); return 1; } fac[n] = fac[n - 1] * qi[n] % P; }
    for (int n = 0; n < NF + 2; n++) ifac[n] = inv(fac[n]);
    for (int b = bmin; b <= bmax; b++) {
        int na = (W * b) / 2 + extra + 1;
        u64 *res = malloc(sizeof(u64) * na);
        /* curl(b)^{selfB}: the closure of a positive generator is a kink of value curl^{-1} */
        u64 curl = apow((long)b * (b + 2)); if (b & 1) curl = neg(curl);
        u64 corr = selfB >= 0 ? pw(curl, (u64)selfB) : pw(inv(curl), (u64)(-selfB));
        #pragma omp parallel for schedule(dynamic, 1)
        for (int a = 0; a < na; a++) res[a] = bracket(a, b, b) * corr % P;
        for (int a = 0; a < na; a++) printf("%d %d %llu\n", b, a, (unsigned long long)res[a]);
        fflush(stdout);
        free(res);
    }
    return 0;
}
