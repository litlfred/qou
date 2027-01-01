---
# qou-085a
$schema: bean/1.0.0
title: 'covariance_kernel_conjecture: general k open; proved k<=8 in Lean'
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-09T10:50:58Z
updated_at: 2026-12-28T06:35:16Z
parent: qou-m6dn
---


`QOU/BraidsAndKnots/YoungDiagramKernel.lean`:

    kernelValue k = Σ_{λ⊢k} (f^λ)³ · (Σ_□ c(□)² − C(k,2))
    covariance_kernel_conjecture (k : ℕ) : kernelValue k ≤ 0

## Status: genuinely open, and the only survivor of the qou-octr sweep

Eight sibling `sorry`s in that sweep were refutable. This one is not: the §9
small-instance check finds nothing. Evaluated in Lean —

    k :      0  1  2   3    4     5      6        7         8           9            10
    value:   0  0  0  -4  -16  -320  -10400  -163520  -3224704  -106339296  -4722309120

Zero at `k ≤ 2`, strictly negative from `k = 3`.

## Proved here

`covariance_kernel_le_zero_of_le_eight (k : ℕ) (hk : k ≤ 8) : kernelValue k ≤ 0`
— `interval_cases k <;> decide`, kernel evaluation, **no `native_decide`**.
`kernelValue` is fully computable, so every instance decides; the bound is 8
because the partition enumeration and `sytDim` cost grows quickly.

That upgrades part of the file's "verified `k ≤ 30` computationally" from an
external Python claim to a machine-checked one.

## Why the general case is hard

The dimension is **cubed**. `Σ_λ (f^λ)³ ω₃(λ)` is therefore *not* the Plancherel
expectation of `ω₃` (that would need `(f^λ)²/k!`), so the standard
`E_Planch[ω₃] = 0` identity does not apply. The file's own note routes it
through Biane–Śniady / Kerov-CLT character-ratio anti-correlation, which is
research-level.

## Next, cheaply

- Push the decidable range up (`k ≤ 10` or 12) if kernel reduction holds — pure
  compute-time, no new mathematics.
- Check whether `Σ_λ (f^λ)³ ω₃(λ)` has a hook-content closed form; the values
  grow fast and smoothly, which suggests one.

## 2026-11-21: status refresh and a negative probe (hecke-gs-conj sibling (session_01Qmmkt5sJX34MCerjRMERJN))
- "Push the decidable range up" is already done on main: `YoungDiagramKernel.lean` has `kernelValue_nonpos_of_le_twenty` (3 ≤ k ≤ 20, kernel `decide`, no native_decide). The k ≤ 8 lemma above is the old floor.
- The Jucys–Murphy identity Σ_□ c² = C(k,2) + |C₃|·χ^λ(3-cycle)/f^λ (in that file's docstring) gives kernelValue(k) = |C₃|·a(k) with a(k) = Σ_λ (f^λ)² χ^λ(3-cycle). Exact values a(3..11) = −2, −2, −16, −260, −2336, −28792, −632972, −19676288, −536156728.
- Pre-registered probe (hypothesis: a(k) is P-recursive with order ≤ 3 and coefficient degree ≤ 3; pass = a recurrence fitted on k ≤ ~25 predicts every held-out k ≤ 40 exactly; exact integer arithmetic): FAIL, no recurrence in that range (the nullspace is empty for all 12 (order, degree) pairs). Scope (a): this rules out only a low-order holonomic closed form, not a closed form of another shape, and says nothing about the sign. The "hook-content closed form" lead is not supported. Probe: `computations/probes/covariance_kernel_precursive_probe.py` on branch `claude/hecke-gs-conj-drain-2026-11-21`.
Conjecture unchanged, open.

Premise check vs `docs/coordination/owner-rulings.md` (main 2ae54ab40, 2026-11-21, owner request to drop old results): no superseded premise. kernelValue is pure S_k combinatorics (Plancherel, contents), independent of q, photon, trace convention or any fitted value.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.


- 2026-12-22 claimed by drum thread (session_01Qmmkt5LeXbk4ouGh7HoCAR).


- 2026-12-22 drum thread: looked again and released the claim. With Jucys–Murphy, kernelValue(k) = |C₃|·Σ_λ (f^λ)²·χ^λ(3-cycle). The weight (f^λ)² multiplies a normalized character by f^λ³. Frobenius/Mednykh counting formulas only cover nonpositive powers of f^λ, so they don't give the sign, and a literature search found no result on the sign of Σ_λ (f^λ)²χ^λ(σ). It stays research-level, and the class CovarianceKernelConjecture is already the named premise. No Lean change.



## 2026-12-28 06:32Z claimed
Claimed by 'Prove Bloch group and Borel regulator results' (session_01Qmmkt9PdEQ9PEGgumienYD).

## 2026-12-28: no sign change for 3 <= k <= 90; still open, claim released (session_01Qmmkt9PdEQ9PEGgumienYD)
Question asked: a uniform proof, or else the k where the sign changes. Result: neither exists yet. No proof was found, and no sign change occurs up to k = 90 (earlier checks stopped at k = 40).
- Sum over all partitions of k, weights (f^lambda/sqrt(k!))^3, sign-split A (omega_3 > 0) and B (omega_3 < 0). Double precision: every term is a product of fewer than 2k^2 rounded factors and the sums have one sign each, so the relative error of A and of B is below 1e-6. A/B lies in [0.538, 0.662] for 6 <= k <= 90, and in [0.574, 0.623] from k = 17 on, so the sign is certain by a wide margin. This is evidence, not a formal proof; the Lean range is unchanged (k <= 20).
- The mean of omega_3 under the weight (f^lambda)^3 is close to -0.1 k^(3/2): between -0.089 and -0.101 times k^(3/2) for 30 <= k <= 90, with a slow oscillation. So the sign does not look like a small-k effect, and a sign change at larger k is not suggested by the data.
- Read the two routes proposed for this pass against the record. Tilting the Plancherel measure by an increasing function of f is excluded (not_forall_tiltedSum_nonpos, k = 18). The one-step version of the Kerov transition argument needs sum_c p_c^2 (c^2 - (k-1)) <= 0 at every diagram of size k-1; this fails for a square with its corner box removed (exact value 8/27 = 0.296 at (3,3,2), growing with the side). Only an averaged version could hold.
- Next real step is unchanged: qou-tvok, the explicit edge-term constant.

Program:

```c
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
static double iv[200],ifac[200];static int lam[200];static int K;static double P,N,S3;static long cnt;
static void rec(int i,int rem,double F,long cs){
 if(!rem){double f=F; /* f/k! */ double t=f*f*f; double w=cs-(double)K*(K-1)/2; cnt++; S3+=t; if(w>0)P+=t*w; else N-=t*w; return;}
 int m=i?lam[i-1]:rem; if(m>rem)m=rem;
 for(int a=m;a>=1;a--){double G=F*ifac[a]; for(int j=0;j<i;j++)G*=(double)(lam[j]-a+i-j)*iv[lam[j]+i-j];
  long s=0; /* sum_{c=-i}^{a-1-i} c^2 */ long u=a-1-i,v=i; 
  #define SQ(x) ((x)*((x)+1)*(2*(x)+1)/6)
  s = (u>=0)?SQ(u)+SQ(v):SQ(v)-SQ(-u-1);
  lam[i]=a; rec(i+1,rem-a,G,cs+s);}
}
int main(int c,char**v){int a=atoi(v[1]),b=atoi(v[2]),st=atoi(v[3]);
 for(K=a;K<=b;K+=st){double sc=exp(lgamma(K+1)/K/2); /* scale each cell so f~1 */
  iv[0]=0;ifac[0]=1;for(int i=1;i<200;i++){iv[i]=1.0/i;}
  for(int i=1;i<200;i++)ifac[i]=ifac[i-1]/i*sc; /* a cells -> sc^a */
  P=N=S3=0;cnt=0;rec(0,K,1.0,0);
  printf("%d %ld A/B=%.6f mean/k^1.5=%.6f mean/k=%.5f\n",K,cnt,P/N,(P-N)/S3/pow(K,1.5),(P-N)/S3/K);fflush(stdout);} }
```



## 2026-12-28 06:35Z claim released (session_01Qmmkt9PdEQ9PEGgumienYD)
- No sign change for 3 ≤ k ≤ 90; the old check stopped at 40. The positive part is about 0.58 of the negative part, with no drift, and the mean is about −0.1·k^(3/2). This is numerical evidence, not a proof.
- A general increasing tilt is already refuted in Lean at k = 18.
- The one-step Kerov transition-measure inequality fails at the diagram (3,3,2).
That makes 16 recorded failed routes. Do not queue this bean again until the explicit edge-term constant exists (qou-tvok).

## 2026-12-28 (later): one more route excluded, and a correction (session_01Qmmkt9PdEQ9PEGgumienYD)
- Correction: qou-tvok is not a prerequisite. It fed only M_1 > 0, which is proved for every n >= 3 (`m1_pos`, litlfred/qou#20618).
- Murnaghan-Nakayama form: up to a positive factor the kernel is the sum over mu of size k-3 of f^mu times sum over 3-ribbons lambda/mu of (-1)^height (f^lambda)^2. The inner sum has the wanted sign for every mu with |mu| <= 5 but not for mu = (3,2,1), and then for a few staircase-like mu at each size (20 of 231 at |mu| = 16). So this cannot be proved mu by mu; only an averaged version could hold.
