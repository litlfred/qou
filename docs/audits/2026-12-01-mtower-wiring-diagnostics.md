# M_tower wiring and diagnostic routes (F7b)

Owner, 2026-12-01 (relayed by the M_tower lead): *"wire o=up all slots/biding we can to compute... what still outstanding that is tracatable?"*.

Producer `computations/mtower_diagnostics.py` writes witness `computations/mtower-diagnostics.witness.json`. It makes no new choice, fits nothing, and changes no scored value. The diagnostic routes appear in `ACCURACY.md` §3.2a as an **unscored** table, and in the dashboard as one line.

## What the producer asserts

1. **Slot function.** f(x) = h Σ_m ln(1 + x q^{−(2m+1)}) = −Li₂^q(−x).
   - Its slot constant has a closed form: f(1) = h(π²/(24 ln q) − ln q/24) + O(e^{−π²/ln q}). This comes from E(1) = p^{1/48}·𝔣(τ), with 𝔣 the Weber function (F18 N1, #10607).
   - The orientation identity holds as a Gaussian: f(x) + f(1/x) = 2f(1) + h ln²x/(4 ln q) + O(e^{−π²/ln q}) (F18 N3).
   - Both are asserted at the remainder F18 states, e^{−π²/ln q} ≈ 8.3 × 10⁻⁴² at q₀, and no tighter.
2. **Production row as a Markov state.** The scored row (form S, #10545) is φ_Markov of the K₀-valued mass M(W) = Σ_k m_k [V_k] (F12k, #10616), with φ([V_k]) = τ(P_k) = [k+1]/[2]^k and m_k = f(1/R̂_k) − f(1). Recomputing each piece's M_S from its R̂_k reproduces the witness to the 20 digits stored. Σ_{k≥0} τ(P_k) = [2]².
   - Cross-check: the production D-form nucleon masses at K = 20 agree with F10o's independent values (`f10o_highk_probe.out.txt`) to the 15 digits printed there.
3. **Diagnostic binding routes**, all unscored and all negative. Each carries its verdict and its Lean citation. The numbers are read at run time from the merged probe outputs, and the witness records the hash of each output.
   - whole-word bound under cluster decomposition (#10573);
   - ports per nucleon and per pair (#10576);
   - the Nahm multi-slot sum (#10607);
   - glued modes, which are sub-pairwise (#10620);
   - cable full-twist couplers (#10560).
4. **q-Koide.** Q(q) = [2]_q²/(3[2]_{q²}) = (q²+1)²/(3(q⁴+1)). The split Q − 2/3 = −(q²−1)²/(3(q⁴+1)) is asserted exactly. At q₀ the twisted value is 1.07% below the untwisted 2/3 (#10623, `KoideQVersion`).
5. **Neutron heavier.** R̂_k(n) > R̂_k(p) on every k tested, so the tower makes the neutron heavier (#10610).
   - The production witness gives the same ΔD at K = 20.
   - All-k holds only at first order in ħ, under premise P_first_order (#10619).
   - The electron-unit ratio is refuted. Nothing is adopted.

## What this does not do

It scores nothing. It adds no producer for:
- framing weights;
- P₊ exclusion;
- the Molien/τ₀ weights;
- κ_k.

Those are F17's, together with the tractable/not-tractable table.
