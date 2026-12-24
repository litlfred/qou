# Preregistration: per-shape walk of the cell word through the pairing (2026-12-05), written before the run
Follows PR 12113 (issue 12112). Scope (a)/(b). Nothing wired; no AME value; exact Fractions at the proton-pin rational q; no float64.
Corpus first: `chi-lambda-he4-full-partition-table.witness.json` (77 shapes of 12 for 4 disjoint Borromeans, q-pin not stated, no bonds)
exists; this probe does NOT reuse it (pin unknown, no interface letters); it is cross-referenced only. A=2 is the largest exact size here;
the 12-strand cell and the Q_beta and g channels are NOT in this pass (dimension 77 shapes, needs the native engine; named below).
Setup: Hoefsmit seminormal matrices of H_n(q) on every shape of n = 3 and 6. Validated before use: eigenvalues q and -1/q of sigma_i,
braid relations, sum f*y = 1 and tr_M(sigma_i) = z at z_D (all asserted).
Words (declared, 4): W1 = beta_Bor on strands 1-3 (n=3); W2 = beta_Bor(1-3)*beta_Bor(4-6) (n=6, no bond);
W3 = W2 with one interface letter sigma_3; W4 = W2 with sigma_3^{-1}. beta_Bor = (sigma_1 sigma_2^{-1})^3, sigma^{-1} = sigma - (q - 1/q).
Per word and per shape: chi_lambda(W). Reported numbers: 3 + 11 + 11 + 11 = 36 characters plus per word T2 = tr_M at z_D (uses only <= 2-row shapes),
D3 = sum over >= 3-row shapes of f*|chi|, N = sum over all shapes of f*|chi| (regular-representation size of the word), and D3/N.
Comparisons declared: 4 values of D3/N. No comparison with any deficit factor or AME value.
Predictions: P1 all validation assertions pass. P2 chi on W2 equals the product-type value chi(W1)-structure only through the tensor decomposition,
so tr_M(W2) at z_D equals tr_M(W1)^2 (connected-sum multiplicativity, corpus note in `atom_braid_word_3A`); P3 a bond letter (W3, W4) changes tr_M(W2);
P4 D3/N is nonzero for every word (the pairing discards a nonzero share of the word's regular-representation content).
Classification: P2 is an identity check (scope b if exact). D3/N is scope (a), a measure of what the ruled pairing cannot see, not a weight to restore.
