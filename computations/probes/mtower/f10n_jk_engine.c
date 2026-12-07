/* F10n (epic qou-mfx2): compiled exact coloured-Jones engine for 3-braid closures, mod a prime P < 2^30.
 *
 * Same recoupling multisum as computations/probes/mtower/f12f_jones_modp.py (sqrt-free G R G form):
 *   J_k(W) = q^{-k(k+1) wr(W)} * sum_{m} [m+1] tr(rho_m(W)),  rho_m(s0) = diag(lam), rho_m(s1) = S1 (from q-6j R).
 * Words are given as a common PREFIX plus several TAILS (the nucleon lift words share (s0 s1^-1)^3), so the prefix
 * product is formed once per channel m; a tail with at most one s1 letter costs O(n^2), and the final trace
 * tr(H T) = sum H_ij T_ji is O(n^2).  Exact integer arithmetic only (uint64, reduction mod P); no floating point.
 *
 * Build:  gcc -O3 -march=native -fopenmp [-DPRIME=1073741789] -o f10n_jk_engine f10n_jk_engine.c
 *         (-DPRIME makes the modulus a compile-time constant: ~5x faster reductions; results identical)
 * Usage:  ./f10n_jk_engine Q P KMIN KMAX WORDFILE      (prints "k J_1 J_2 ..." per line, words in WORDFILE order)
 * WORDFILE: line 1 = prefix letters, then one line per tail; letters "g:s" with g in {0,1}, s in {+1,-1};
 *           an empty line is the empty word.  The engine reduces s s^-1 pairs across prefix|tail like the Python one
 *           only within each part, so give already-reduced words (the driver does this).
 */
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

typedef uint64_t u64;
#ifdef PRIME
#define P ((u64)PRIME)
static u64 Q;
#else
static u64 P, Q;
#endif
static u64 *qint = NULL, *fac = NULL, *ifac = NULL;
static int NMAX;

static inline u64 mm(u64 a, u64 b) { return (a * b) % P; }
static u64 pw(u64 a, u64 e) { u64 r = 1; a %= P; while (e) { if (e & 1) r = mm(r, a); a = mm(a, a); e >>= 1; } return r; }
static u64 inv(u64 a) { return pw(a, P - 2); }
static u64 qpow(long e) { return e >= 0 ? pw(Q, (u64)e) : pw(inv(Q), (u64)(-e)); }

static void setup(int kmax) {
    NMAX = 3 * kmax + 6;
    free(qint); free(fac); free(ifac);
    qint = malloc(sizeof(u64) * (NMAX + 2)); fac = malloc(sizeof(u64) * (NMAX + 2)); ifac = malloc(sizeof(u64) * (NMAX + 2));
    u64 qi = inv(Q), h = (Q + P - qi) % P, hi = inv(h);
    for (int n = 0; n < NMAX + 2; n++) {
        u64 a = qpow(n), b = pw(qi, n);
        qint[n] = mm((a + P - b) % P, hi);
        if (n >= 1 && qint[n] == 0) { fprintf(stderr, "[%d] = 0 mod P (q = %llu)\n", n, (unsigned long long)Q); exit(2); }
    }
    fac[0] = 1;
    for (int n = 1; n < NMAX + 2; n++) fac[n] = mm(fac[n - 1], qint[n]);
    for (int n = 0; n < NMAX + 2; n++) ifac[n] = inv(fac[n]);
}

static inline u64 tri2(int a, int b, int c) {
    return mm(mm(mm(fac[(a + b - c) / 2], fac[(a - b + c) / 2]), fac[(-a + b + c) / 2]), ifac[(a + b + c) / 2 + 1]);
}

static u64 sixj(int a, int b, int e, int c, int d, int f) {
    int A0 = (a + b + e) / 2, A1 = (e + c + d) / 2, A2 = (b + c + f) / 2, A3 = (a + f + d) / 2;
    int B0 = (a + b + c + d) / 2, B1 = (a + c + e + f) / 2, B2 = (b + d + e + f) / 2;
    int lo = A0; if (A1 > lo) lo = A1; if (A2 > lo) lo = A2; if (A3 > lo) lo = A3;
    int hi = B0; if (B1 < hi) hi = B1; if (B2 < hi) hi = B2;
    u64 s = 0;
    for (int z = lo; z <= hi; z++) {
        u64 t = mm(fac[z + 1], ifac[z - A0]);
        t = mm(t, ifac[z - A1]); t = mm(t, ifac[z - A2]); t = mm(t, ifac[z - A3]);
        t = mm(t, ifac[B0 - z]); t = mm(t, ifac[B1 - z]); t = mm(t, ifac[B2 - z]);
        s = (z & 1) ? (s + P - t) % P : (s + t) % P;
    }
    return s;
}

/* C = A * B (n x n), Bt = B transposed scratch */
static void matmul(int n, const u64 *A, const u64 *B, u64 *C, u64 *Bt) {
    for (int i = 0; i < n; i++) for (int j = 0; j < n; j++) Bt[j * n + i] = B[i * n + j];
    for (int i = 0; i < n; i++) {
        const u64 *a = A + i * n;
        for (int j = 0; j < n; j++) {
            const u64 *b = Bt + j * n;
            u64 acc = 0; int c = 0;
            for (int t = 0; t < n; t++) {
                acc += a[t] * b[t];          /* each product < 2^60 */
                if (++c == 15) { acc %= P; c = 0; }
            }
            C[i * n + j] = acc % P;
        }
    }
}

typedef struct { int g, s; } Letter;
typedef struct { int len; Letter *l; } Word;

/* product of a word: M (n x n) = rho(w); diag state kept while only s0 letters seen. Returns 0 if M is pure diag
 * (stored in D), 1 if full (in M). Scratch: T, Bt. */
static int word_mat(int n, const Word *w, const u64 *lam, const u64 *lami, const u64 *S1, const u64 *S1i,
                    u64 *D, u64 *M, u64 *T, u64 *Bt) {
    for (int i = 0; i < n; i++) D[i] = 1;
    int full = 0;
    for (int x = 0; x < w->len; x++) {
        Letter L = w->l[x];
        if (L.g == 0) {
            const u64 *d = L.s > 0 ? lam : lami;
            if (!full) for (int i = 0; i < n; i++) D[i] = mm(D[i], d[i]);
            else for (int i = 0; i < n; i++) for (int j = 0; j < n; j++) M[i * n + j] = mm(M[i * n + j], d[j]);
        } else {
            const u64 *S = L.s > 0 ? S1 : S1i;
            if (!full) { for (int i = 0; i < n; i++) for (int j = 0; j < n; j++) M[i * n + j] = mm(D[i], S[i * n + j]); full = 1; }
            else { matmul(n, M, S, T, Bt); memcpy(M, T, sizeof(u64) * n * n); }
        }
    }
    return full;
}

static void compute_k(int k, const Word *pre_, const Word *tails, int nt, u64 *tot) {
    Word pre = *pre_;
        memset(tot, 0, sizeof(u64) * 64);
        #pragma omp parallel
        {
            int nmx = k + 1;
            u64 *lam = malloc(8 * nmx), *lami = malloc(8 * nmx), *G2 = malloc(8 * nmx), *R = malloc(8 * nmx * nmx);
            u64 *S1 = malloc(8 * nmx * nmx), *S1i = malloc(8 * nmx * nmx), *H = malloc(8 * nmx * nmx), *T = malloc(8 * nmx * nmx);
            u64 *Bt = malloc(8 * nmx * nmx), *Tm = malloc(8 * nmx * nmx), *D = malloc(8 * nmx), *Dh = malloc(8 * nmx), *X = malloc(8 * nmx * nmx);
            int ch[1024];
            u64 loc[64]; memset(loc, 0, sizeof loc);
            #pragma omp for schedule(dynamic, 1)
            for (int m = k % 2; m <= 3 * k; m += 2) {
                int n = 0;
                for (int c = 2 * k; c >= 0; c -= 2)
                    if (abs(c - k) <= m && m <= c + k && ((c + k + m) % 2 == 0)) ch[n++] = c;
                for (int i = 0; i < n; i++) {
                    int c = ch[i];
                    long e = (long)(c / 2) * (c / 2) - (2 * k - c) / 2;
                    u64 v = qpow(e);
                    if (((2 * k - c) / 2) & 1) v = (P - v) % P;
                    lam[i] = v; lami[i] = inv(v);
                    G2[i] = mm(mm(qint[c + 1], tri2(k, k, c)), tri2(c, k, m));
                }
                int sg = (((3 * k + m) / 2) & 1) ? -1 : 1;
                for (int i = 0; i < n; i++) for (int j = 0; j < n; j++) {
                    u64 v = sixj(k, k, ch[i], k, m, ch[j]);
                    R[i * n + j] = sg > 0 ? v : (P - v) % P;
                }
                /* S1 = R diag(G2 lam) R^T diag(G2) ; S1i with lami */
                for (int pass = 0; pass < 2; pass++) {
                    const u64 *L = pass ? lami : lam;
                    u64 *S = pass ? S1i : S1;
                    for (int i = 0; i < n; i++) for (int t = 0; t < n; t++) X[i * n + t] = mm(mm(R[i * n + t], G2[t]), L[t]);
                    /* S = X * R^T then scale columns by G2: (X R^T)_{ij} = sum_t X_it R_jt -> matmul with B = R^T */
                    for (int i = 0; i < n; i++) for (int j = 0; j < n; j++) Tm[i * n + j] = R[j * n + i];
                    matmul(n, X, Tm, S, Bt);
                    for (int i = 0; i < n; i++) for (int j = 0; j < n; j++) S[i * n + j] = mm(S[i * n + j], G2[j]);
                }
                int hfull = word_mat(n, &pre, lam, lami, S1, S1i, Dh, H, T, Bt);
                for (int w = 0; w < nt; w++) {
                    int tfull = word_mat(n, &tails[w], lam, lami, S1, S1i, D, Tm, T, Bt);
                    u64 tr = 0;
                    if (!hfull && !tfull) { for (int i = 0; i < n; i++) tr = (tr + mm(Dh[i], D[i])) % P; }
                    else if (!hfull) { for (int i = 0; i < n; i++) tr = (tr + mm(Dh[i], Tm[i * n + i])) % P; }
                    else if (!tfull) { for (int i = 0; i < n; i++) tr = (tr + mm(H[i * n + i], D[i])) % P; }
                    else { for (int i = 0; i < n; i++) for (int j = 0; j < n; j++) tr = (tr + mm(H[i * n + j], Tm[j * n + i])) % P; }
                    loc[w] = (loc[w] + mm(qint[m + 1], tr)) % P;
                }
            }
            #pragma omp critical
            for (int w = 0; w < nt; w++) tot[w] = (tot[w] + loc[w]) % P;
            free(lam); free(lami); free(G2); free(R); free(S1); free(S1i); free(H); free(T); free(Bt); free(Tm); free(D); free(Dh); free(X);
        }
}

static Word parse_line(char *line) {
    Word w; w.len = 0; w.l = malloc(sizeof(Letter) * 256);
    char *tok = strtok(line, " \t\n");
    while (tok) { int g, s; if (sscanf(tok, "%d:%d", &g, &s) == 2) { w.l[w.len].g = g; w.l[w.len].s = s; w.len++; } tok = strtok(NULL, " \t\n"); }
    return w;
}

int main(int argc, char **argv) {
    if (argc < 6) { fprintf(stderr, "usage: Q P KMIN KMAX WORDFILE\n"); return 1; }
    /* Q = an integer, or "@FILE" with one q value per line (multi-q mode: output lines "idx k J..."). */
    u64 *qlist = NULL; int nq = 0;
    if (argv[1][0] == '@') {
        FILE *fq = fopen(argv[1] + 1, "r"); unsigned long long v; qlist = malloc(sizeof(u64) * (1 << 22));
        while (fscanf(fq, "%llu", &v) == 1) qlist[nq++] = v;
        fclose(fq);
    } else { Q = strtoull(argv[1], 0, 10); }
#ifdef PRIME
    if (strtoull(argv[2], 0, 10) != PRIME) { fprintf(stderr, "binary built for PRIME=%llu\n", (unsigned long long)PRIME); return 1; }
#else
    P = strtoull(argv[2], 0, 10);
#endif
    int kmin = atoi(argv[3]), kmax = atoi(argv[4]);
    if (P >= (1ULL << 30)) { fprintf(stderr, "P must be < 2^30\n"); return 1; }
    FILE *f = fopen(argv[5], "r"); char buf[4096];
    if (!fgets(buf, sizeof buf, f)) return 1;
    Word pre = parse_line(buf);
    Word tails[64]; int nt = 0;
    while (fgets(buf, sizeof buf, f) && nt < 64) tails[nt++] = parse_line(buf);
    fclose(f);
    int wrpre = 0; for (int x = 0; x < pre.len; x++) wrpre += pre.l[x].s;
    if (qlist) {
        for (int iq = 0; iq < nq; iq++) {
            Q = qlist[iq] % P;
            setup(kmax);
            for (int k = kmin; k <= kmax; k++) {
                u64 tot[64];
                compute_k(k, &pre, tails, nt, tot);
                printf("%d %d", iq, k);
                for (int w = 0; w < nt; w++) {
                    int wr = wrpre; for (int x = 0; x < tails[w].len; x++) wr += tails[w].l[x].s;
                    printf(" %llu", (unsigned long long)mm(qpow(-(long)k * (k + 1) * wr), tot[w]));
                }
                printf("\n");
            }
        }
        fflush(stdout);
        return 0;
    }
    setup(kmax);
    for (int k = kmin; k <= kmax; k++) {
        u64 tot[64];
        compute_k(k, &pre, tails, nt, tot);
        printf("%d", k);
        for (int w = 0; w < nt; w++) {
            int wr = wrpre; for (int x = 0; x < tails[w].len; x++) wr += tails[w].l[x].s;
            printf(" %llu", (unsigned long long)mm(qpow(-(long)k * (k + 1) * wr), tot[w]));
        }
        printf("\n"); fflush(stdout);
    }
    return 0;
}
