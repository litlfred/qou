# Preregistration: general-k cabled stabilisation weight (Lean, ring-first)

Scope (a)/unconditional theorem; nothing wired; no Conditional row. Follows PR 13768 (k=2, k=3 proved; k>=4 numerics only for k=3).

## Statement to prove (written before any proof attempt)
Let T be a MarkovTrace on a braided tower, S_k the k-strand symmetriser (S_k a = q S_k for each generator a of H_k, S_k^2 = [k]! S_k), C_k the positive k-cable word (k descending layers g_{k+j-1}...g_j, j = 1..k, i.e. the k=2,3 words). Claim:
  tr(y . S_A . C_k . S_B) = z^k q^{k(k-1)} [k]! tr(y . S_A),  y in H(m+k-1).
Inverse word: same with zinv^k qi^{k(k-1)} [k]!.

## Proof route
Induction on k: C_{k+1} = C_k-extended . (one new layer of k+1 crossings). Absorb S via naturality C_k S_B = S_A C_k, strip the outermost strand by Markov stabilisation (factor z per crossing-free generator), each of the k new self-crossings contributes q^2 after absorption. Net factor per step: z q^{2k}. Product over steps gives z^k q^{k(k-1)}.

## Pass / fail
- PASS: Lean theorem for every k : N, lean-direct exit 0, no sorry, no native_decide, standard axioms only.
- FAIL (reported honestly, scope (a)): induction needs a hypothesis not available in the tower API; report the exact missing lemma. A statement with extra hypotheses is not counted as proved.
- Controls: instantiate k=2, k=3 and show equality with the existing theorems; replacing q^{k(k-1)} by q^{k(k-1)-1} must fail at k=2.

## Literature
Wenzl 1987, Aiston-Morton, Turaev cabling (as in docs/audits/2026-12-12-colour-k2-stabilisation-weight.md). Nothing new claimed beyond that audit.
