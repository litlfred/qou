# Preregistration — one skein identity for both g_A arms (weak row 5)

Refs the weak-parameter arc (#13756). Scope (a)/exact algebra, nothing wired, no Conditional row. Committed before the probe runs.

## Literature / corpus first
Corpus: `docs/audits/2026-12-05-shared-coupling-ledger.md` finding 1 (two G's: 5/3 arm g_A=(5/3)[3]/[2]^2 and shared-G arm (3-4/[3])[3]/[2]^2; the 5/3 arm carries a Cayley skein identity tied to V_us). V_ud^2=[2]^2/([2]^2+4h^2) (PR 13757). Literature: large-N_c operator analysis (Dashen-Jenkins-Manohar) gives g_A only to 1/N_c^2; nothing there selects a q-deformation.

## Question
Does the shared-G arm satisfy a skein identity of the same kind as the 5/3 arm, and what is the exact relation between the two arms and V_ud?

## Trials (3, exact sympy over Q(q), no numerics in the claim)
- I1: find constants (a,b,c) with a*num - b*den = c*h^2 for the shared-G arm (num=3[3]-4, den=[2]^2), by solving the coefficient equations.
- I2: both arms equal 5/4 + k*h^2/[2]^2 with constant k; report k for each.
- I3: eliminate h^2/[2]^2 with V_ud^2: g_A = 5/4 + k*(1/V_ud^2 - 1)/4, checked numerically at q0 against the recorded arm values 1.254504 and 1.268915 (agreement to 1e-6).
Prediction: I1 has a solution (the q^2 and constant coefficient equations are 2 equations in 3 unknowns up to scale); k_5/3 = 5/12 and k_sG = 7/4; I3 holds. Only the 7/4-vs-5/12 split is a fact about the arms; no claim is made that either k is derived from the Hecke structure.
Post-hoc note rule: any k that would reproduce PDG g_A is reported as seen-after-the-fact, one candidate, not a result.
