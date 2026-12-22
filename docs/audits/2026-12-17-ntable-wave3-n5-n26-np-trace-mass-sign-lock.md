# N-Table Wave 3 Audit (`Attack C`): `N5` + `N26` Neutron–Proton Trace-to-Mass Sign Lock & Mirror-Branch Exclusion

- **Date:** 2026-12-17
- **Tracking Issue:** `#15377`
- **Lean 4 Module:** `folio/quantum-observable-universe/lean/QOU/StandardModel/NeutronProtonTraceToMassSignLockN5N26.lean`
- **85-dps Probe:** `computations/standard_model/ntable_wave3_n5_n26_np_trace_mass_sign_lock_probe.py`
- **Stamped Witness:** `computations/standard_model/ntable-wave3-n5-n26-np-trace-mass-sign-lock.witness.json`
- **Calibration Discipline:** Zero fitted parameters beyond `$(\mathrm{Cal}_e, \mathrm{Cal}_q, \mathrm{Cal}_\pi)$` (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`). The substrate deformation parameter $q(x) > 1$ varies locally across cosmic and gravitational patches; $q_0$ serves solely as our local ambient patch benchmark.

---

## 1. Scope & Named-Choice Target (`N5` + `N26` Trace-to-Mass Direction Lock)

In `intro-named-choices.md` (`N5`, line 8), the positive-vs-mirror orientation bit ($q > 1$ vs $q^{-1}$) is recorded as pending a derivation of *"the direction of the map from the neutron–proton trace difference to the mass difference"*, which would lock the orientation bit directly to the binary observation of free-neutron $\beta^-$ decay ($n \to p\,e^-\,\bar\nu_e$ with $m_n > m_p + m_e$).

Previously, `def:neutron-proton-mass-splitting` (`folio/quantum-observable-universe/observations/neutron-proton-mass-splitting.md`) defined the quark-ordering traced-volume splitting with an unsigned absolute-value bar $\Delta m := \alpha\,\lvert \Phi(\mathfrak{u}\mathfrak{d}\mathfrak{d}) - \Phi(\mathfrak{u}\mathfrak{u}\mathfrak{d}) \rvert$, obscuring the algebraic sign of the strong excitation difference and its reversal under $q \leftrightarrow q^{-1}$. This Wave-3 tranche closes the trace-to-mass sign derivation division-free over `[CommRing R]` and `[IsStrictOrderedRing R]` without introducing any transcendental real-logarithm imports, and composes it directly with the intra-nucleon Coulomb charge split and `QOU.StandardModel.BorromeanPureBraidUniquenessAndNeutronOrientationN26`.

---

## 2. Exact Mathematical Results Proved in Lean 4

All theorems in `QOU.StandardModel.NeutronProtonTraceToMassSignLockN5N26` are proved division-free over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `0` unproved goals, `0` custom axioms, `0` real/complex/analytic imports, `0` array/grid imports, and `0` field inverses:

1. **Direct Derivation from the Two-Row Markov Parameter & Sum-of-Squares Factorization (`markov_cleared_traced_volume_numerators`, `cleared_uud_sub_udd_sum_of_squares`):**
   - From the cleared two-row Markov parameter equation $(q^2 + 1)\,z = q^3$, derives the exact `4 q³ (q² + 1)²`-cleared polynomial channel-fidelity numerators:
     $$N_{\mathrm{uud}}(q) = q^2 (q^4 + q^2 + 2)(q^4 + 1), \qquad N_{\mathrm{udd}}(q) = (q^2 + 1)^3,$$
     alongside the suffix-pairing comparison numerator $N_{\mathrm{udd}}^{\mathrm{suf}}(q) = 2(2 q^4 + q^2 + 1)$ (`selected = "none"`).
   - Proves over every `[CommRing R]` the exact sum-of-squares factorizations:
     $$N_{\mathrm{uud}}(q) - N_{\mathrm{udd}}(q) = (q^2 - 1)\bigl((q^4 + q^2 + 1)^2 + q^4\bigr),$$
     $$N_{\mathrm{uud}}(q) - N_{\mathrm{udd}}^{\mathrm{suf}}(q) = (q^2 - 1)\bigl((q^4 + q^2 + 1)^2 + 2 q^4 + 1\bigr).$$
2. **Laurent Bar-Symmetric Identity & Galois Root-Swap Negation (`laurent_uud_sub_udd_factorization_and_bar_odd`):**
   - Over `[CommRing R]` with $q \cdot q_i = 1$, proves:
     $$4 (q + q^{-1})^2 \bigl(X_{\mathrm{uud}}(q) - X_{\mathrm{udd}}(q)\bigr) = (q - q^{-1})\bigl((q^2 + 1 + q^{-2})^2 + 1\bigr),$$
     and exact Galois anti-symmetry $X_{\mathrm{uud}}(q^{-1}) - X_{\mathrm{udd}}(q^{-1}) = -\bigl(X_{\mathrm{uud}}(q) - X_{\mathrm{udd}}(q)\bigr)$.
3. **Universal Fidelity Trichotomy & Sub-Vacuum Ordering (`cleared_fidelity_ordering_trichotomy`, `sub_vacuum_fidelity_ordering_on_cone`):**
   - For all $q > 0$: $N_{\mathrm{udd}}(q) < N_{\mathrm{uud}}(q) \iff 1 < q$ (and $N_{\mathrm{uud}}(q) < N_{\mathrm{udd}}(q) \iff q < 1$, $N_{\mathrm{uud}}(1) = N_{\mathrm{udd}}(1) = 8$).
   - Across all $1 < q \le 3/2$ (`2 q ≤ 3`, covering $q_0 \approx 1.10997858$): proves $0 < N_{\mathrm{udd}}(q) < N_{\mathrm{uud}}(q) < 4 q^3 (q^2 + 1)^2$, i.e. $0 < X_{\mathrm{udd}}(q) < X_{\mathrm{uud}}(q) < 1$.
4. **`N18` + `N24` Vacuum-Passivity Signed Excitation Split & Transcendental-Free `Δm_vol > m_e` Certificate (`n24_passive_signed_volume_split_pos_iff_one_lt`, `six_uud_gt_seven_udd_on_patch_cone`, `algebraic_volume_split_exceeds_electron_mass`):**
   - Under `N18` + `N24` vacuum passivity (unknot vacuum at fidelity $X = 1$ has zero excitation energy, and excitation energy above the vacuum $E_{\mathrm{exc}}(K) = -\alpha\,\Phi(K)$ is strictly decreasing in channel fidelity $X_K$), lower neutron fidelity $X_{\mathrm{udd}}(q) < X_{\mathrm{uud}}(q)$ directly forces signed strong splitting $\Delta m_{\mathrm{np}}^{\mathrm{vol}}(q) = E_{\mathrm{exc}}(\mathfrak{u}\mathfrak{d}\mathfrak{d}) - E_{\mathrm{exc}}(\mathfrak{u}\mathfrak{u}\mathfrak{d}) > 0 \iff 1 < q$, eliminating the unsigned absolute-value bar $\lvert\Delta\Phi\rvert$.
   - Using the first-order logarithmic lower bound $\ln(y/x) \ge (y - x)/y$ (cleared as $N_{\mathrm{uud}}(q)\,\Delta m_{\mathrm{vol}} \ge \alpha\,(N_{\mathrm{uud}}(q) - N_{\mathrm{udd}}(q))$), the two-term Leibniz lower bound on Catalan's constant ($G > 1 - 1/9 = 8/9 \implies 8G > 64/9 > 7 \implies \alpha = 8 G m_e \ge 7 m_e$, cancelling $m_e$ identically!), and the all-positive polynomial expansion in $d = 5 q^2 - 6 \ge 0$:
     $$3125 \bigl(6 N_{\mathrm{uud}}(q) - 7 N_{\mathrm{udd}}(q)\bigr) = 6 d^5 + 210 d^4 + 3155 d^3 + 22515 d^2 + 66375 d + 21811 > 0,$$
     proves $\Delta m_{\mathrm{vol}} > m_e$ ($Q_{\beta^-}^{\mathrm{vol}}(n) > 0$) across all $10 q \ge 11$ over **every** `[IsStrictOrderedRing R]` without `Real.log`.
5. **Two-Channel Mirror-Branch Exclusion & Composition with `N26` (`neutron_minus_proton_coulomb_charge_splits_negative`, `two_channel_beta_decay_uniquely_selects_q_gt_one_and_locks_n5_n26`):**
   - Proves that all three intra-nucleon electromagnetic charge differences (`udd` minus `uud`) are strictly negative (`-3, -3, -9` in `9`-cleared units, i.e. $-1/3, -1/3, -1$), giving $\Delta E_{\mathrm{EM}}(n - p) \le 0$ ($< 0$ for $\kappa_{\mathrm{EM}} > 0$).
   - Consequently, on the mirror/boundary regime $0 < q \le 1$, **both** $\Delta m_{\mathrm{vol}}(q) \le 0$ ($< 0$ on $0 < q < 1$) and $\Delta E_{\mathrm{EM}}(n - p) \le 0$ are non-positive, forcing $m_n \le m_p$ ($m_n < m_p$ for $0 < q < 1$) and forbidding free-neutron $\beta^-$ decay; thus $m_n > m_p$ (a fortiori $m_n > m_p + m_e$) **uniquely selects $1 < q$** and locks `skeinDifferent q qi > 0`, `leptonWritheSkeinPairing true g q qi > 0`, and `nucleonGaloisSectorSplit true q qi > 0`.

---

## 3. Literature Checked

1. **Cottingham, W. N. (1963), *The neutron proton mass difference and electron scattering experiments*, Annals of Physics 25(3), 424–432:** Decomposition $\Delta m_{np} = \Delta m_{\mathrm{strong}} + \Delta E_{\mathrm{EM}}$ with negative electromagnetic contribution $\Delta E_{\mathrm{EM}}(n - p) \approx -0.76\text{ MeV} < 0$ overridden by positive strong isospin breaking $\Delta m_{\mathrm{strong}} > 0$.
2. **Borsanyi, S. et al. (BMW Collaboration, 2015), *Ab initio calculation of the neutron-proton mass difference*, Science 347(6229), 1452–1455:** Lattice QCD+QED confirmation of the two-channel competition ($\Delta m_{\mathrm{QCD}} > 0$ vs $\Delta m_{\mathrm{QED}} < 0$) required for free-neutron $\beta^-$ decay and hydrogen stability.
3. **Jones, V. F. R. (1987), *Hecke algebra representations of braid groups and link polynomials*, Annals of Mathematics 126(2), 335–388; Wenzl, H. (1988), *Hecke algebras of type $A_n$ and subfactors*, Inventiones Mathematicae 92, 349–383:** Two-row Hecke algebra Markov trace at $z = q^3/(q^2 + 1)$ and Galois/bar involution $q \leftrightarrow q^{-1}$.
4. **Haag, R., Hugenholtz, N. M. & Winnink, M. (1967), *On the equilibrium states in quantum statistical mechanics*, Communications in Mathematical Physics 5, 215–236; Pusz, W. & Woronowicz, S. L. (1978), *Passive states and KMS states for general quantum systems*, Communications in Mathematical Physics 58, 273–290:** KMS ground-state passivity requiring non-negative excitation energies above the vacuum state (`N18`/`N24` excitation sign $E_{\mathrm{exc}}(K) = -\alpha \ln X_K > 0$ for $0 < X_K < 1$).
5. **CODATA 2022 (`library/codata-2022`):** Reference electron, proton, and neutron rest-mass energy equivalents in MeV used strictly at the empirical comparison boundary (`selected = "none"`).

---

## 4. 85-dps Symbolic & Numerical Verification

At our local ambient patch benchmark $q_0 = 1.10997858275138080759\dots$ (`q0Anchor = "proton"`, two-row Markov parameter $z(q_0) = q_0^3/(q_0^2 + 1) = 0.61268803711798\dots$, nuclear binding scale $\alpha = m_e \times 8G = 3.74445965994161\dots\text{ MeV}$ with $8G = 7.32772475341775\dots > 64/9 > 7$):

| Quantity | Value at Local Patch Benchmark $q_0$ | Mirror Value ($q_0^{-1}$ or $\sigma \leftrightarrow \sigma^{-1}$) | Status / Comparison |
|---|---:|---:|---|
| $X_{\mathrm{uud}}(q)$ (all-pairs) | `0.5407025405754090` | `0.4835812...` at $q_0^{-1}$ | $0 < X_{\mathrm{udd}} < X_{\mathrm{uud}} < 1$ |
| $X_{\mathrm{udd}}(q)$ (all-pairs) | `0.4080379978762938` | `0.6162458...` at $q_0^{-1}$ | $X_{\mathrm{uud}} - X_{\mathrm{udd}}$ negates identically (`< 10^{-90}`) |
| $X_{\mathrm{udd}}^{\mathrm{suf}}(q)$ (suffix comparison) | `0.3865928...` | — | `selected = "none"` |
| Signed $\Delta m_{\mathrm{vol}}^{\mathrm{all}}(q)$ (`N24`-passive) | **`+1.05409907 MeV`** | **`-1.05409907 MeV`** ($\sigma \leftrightarrow \sigma^{-1}$) / **`-0.90736 MeV`** ($q_0^{-1}$) | CODATA `1.29333236 MeV` (`-18.50%`) |
| Signed $\Delta m_{\mathrm{vol}}^{\mathrm{suf}}(q)$ (suffix comparison) | **`+1.25620427 MeV`** | `< 0` | CODATA `1.29333236 MeV` (`-2.87%`, `selected = "none"`) |
| Transcendental-free lower bound $\alpha(X_{\mathrm{uud}} - X_{\mathrm{udd}})/X_{\mathrm{uud}}$ | **`+0.91872516 MeV`** | `< 0` | Strictly $> 7 m_e (1 - X_{\mathrm{udd}}/X_{\mathrm{uud}}) = 0.89022\text{ MeV} > m_e = 0.51100\text{ MeV}$ |

---

## 5. Honest Epistemic Register & Remaining Premise Boundary

- **Derived over every commutative / ordered ring, no premise:**
  1. Exact sum-of-squares factorization $4(q + q^{-1})^2 (X_{\mathrm{uud}} - X_{\mathrm{udd}}) = (q - q^{-1})((q^2 + 1 + q^{-2})^2 + 1)$ and exact Galois negation under $q \leftrightarrow q^{-1}$;
  2. Strict sub-vacuum fidelity ordering $0 < X_{\mathrm{udd}}(q) < X_{\mathrm{uud}}(q) < 1$ across $1 < q \le 3/2$.
- **Conditional on `N24` (vacuum passivity: excitation energy strictly decreasing in channel fidelity), which is a premise, not derived** (owner card 2026-12-18, see below):
  3. `N24`-passive signed excitation positivity $\Delta m_{\mathrm{vol}}(q) > 0 \iff 1 < q$ (eliminating the unsigned $\lvert\Delta\Phi\rvert$ bar);
  4. Scale-free, transcendental-free algebraic bound $\Delta m_{\mathrm{vol}}(q) > m_e$ across $10 q \ge 11$ (at $8G \ge 7$);
  5. Two-channel mirror-branch exclusion ($\Delta m_{\mathrm{vol}}(q) < 0$ and $\Delta E_{\mathrm{EM}}(n - p) \le 0$ for $0 < q < 1$, so $m_n > m_p$ forces $q > 1$).

  Why `N24` cannot be derived here: vacuum value $0$, multiplicative extensivity and strict monotonicity in *some* direction are all unchanged by $E \mapsto -E$, and that flip negates the n–p split. So neutron $\beta^-$ decay fixes the product of the sign of `N24` and the orientation bit (N5, the $q \leftrightarrow q^{-1}$ deck bit), not the orientation bit alone. Scratch Lean no-go: `/mnt/project-files/sign-bits-deuteron-2026-12-18/followups/PassivityNoGo.lean`, note `passivity.md` there.
- **Isolated in Zero-Instance Premise Class (`N5TraceOnlyNucleonMassPremise`, `16` Active Choices Untouched):**
  - Hypothesis $(\mathrm{H}_\alpha)$ (that strong nucleon rest-mass splitting is governed by the traced-volume excitation functional without an overriding non-trace strong contribution), together with `N5`'s particle-name Reading and single-component neutrino $\sigma_0^{\pm 1}$ dictionary (`selected = "none"`, `0` global instances, inhabited non-vacuously over $\mathbb{Z}$ at $(11, 10)$ and $(111, 100)$).

---

## 6. QA & Strangler Ratchet Summary

- `lean-overlay-env.sh` single-threaded verification: `0` `sorry`, `0` warnings, `0` custom axioms.
- `lean-best-practices-lint.py --diff`: `0` critical, `0` major, `0` minor.
- `probe-float64-guard.py --strict` & `nonexact-compute-audit.py --check`: `clean` / `green` (`QOU_WITNESS_STRICT_FLOAT64=1`, `0` `import math`).
- `strangler-ratchet-diff.py --base origin/main`: `14/14` ratchets clean.
- `kg-update-check.sh --check`: `KG-UPDATE: PASS` (`4` net-new `A` files only, `0` edits to existing tracked files).
