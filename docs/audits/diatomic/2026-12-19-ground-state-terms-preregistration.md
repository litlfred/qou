<!-- claude-projects-attribution: {"github_login":"litlfred/qou"} -->
# Ground-state term symbols Z = 1..36: preregistration (bean qou-zf2b)

Scope (a). Written and committed before the NIST ground-level table is fetched.

## Rule (no fitted input)
Fill subshells in the Madelung order already used in the corpus (`docs/audits/diatomic/2026-12-12-depth-maps-preregistration.md`: increasing n + l, ties by smaller n): 1s 2s 2p 3s 3p 4s 3d 4p. For the open subshell apply Hund's rules by exact enumeration of the allowed (M_L, M_S) microstates of l^k: maximise S, then L, then J = |L - S| for a subshell at most half full and L + S otherwise. Output the ground level as 2S+1, L, J.

## Prediction (fixed in advance)
The rule reproduces NIST's ground level (term and J) for 34 of 36 elements. The two exceptions are chromium (Z = 24) and copper (Z = 29), where the Madelung filling puts the configuration at 3d4 4s2 and 3d9 4s2, giving 5D(0) and 2D(5/2), and the observed ground configurations are 3d5 4s1 (7S3) and 3d10 4s1 (2S1/2). I do not use the observed configuration as input, so these two are predicted to fail.

## Criteria
P1: at least 34 of 36 match NIST in term and J. P2: the failures are exactly Cr and Cu. A failure of P2 (any other element missing, or Cr/Cu matching) is reported with the numbers. Fetch failure of the NIST table is reported as untested.
