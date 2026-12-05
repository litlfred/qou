# τ_n: g_A form × radiative-correction source (beans qou-serz, qou-jbnv; 2026-12-05)

Diagnostic; nothing wired. Preregistration (before the numbers): `computations/probes/tau_n_rc_gA_matrix/PREREGISTRATION.md`.
Literature first: Marciano–Sirlin 2006 and Seng et al. 2018/19 (inner correction, total (1+RC) ≈ 1.0389 in the standard formula,
CMS 2018); Cirigliano et al. PRL 129 121801 (δ_RC^λ); Dashen–Jenkins–Manohar hep-ph/9405431 for the shared-G band. Corpus:
`2026-12-05-shared-coupling-ledger.md` (g_A forms, ledger), `2026-12-05-neutron-inner-gamma-w-box.md` (Δ_R^V not derivable).

**Trials: 4** (two g_A forms × two RC sources). Scaling exact from τ_n^{f_C} = 929.82 s; target 878.4 ± 0.5 s; pass = within 1 %.

| g_A | RC | τ_n (s) | error | pass |
|---|---|---|---|---|
| 5/3 form (1.254504) | outer, model (1.5035 %) | 916.05 | +4.29 % | no |
| 5/3 form | Seng/CMS total (3.886 %) | 895.04 | +1.89 % | no |
| shared-G (1.268915) | outer, model | 898.91 | +2.33 % | no |
| shared-G | Seng/CMS total | 878.29 | −0.01 % | yes |

**Verdict as preregistered: not evidence.** The one pass is in a column whose RC is a theory-side input the model does not
derive (inner Δ_R^V is not derivable, PR 11766); the model-only column (outer RC) fails for both g_A forms (+4.29 %, +2.33 %).
Chance: about 1.3 of 4 trials pass a 1 % window by luck, and a −0.01 % landing has chance ≈ 8 % across four trials, so it is
a coincidence-level result. Also, τ_n_exp itself is 878.4 (bottle) vs about 888 (beam): the 1 % window sits inside that tension.

What it does show (scope a): with the shared-G g_A the remaining τ_n miss on the model-only RC is +2.33 %, about
2.3 % ≈ the inner correction not yet derived (3.9 % minus the 1.5 % outer part), i.e. the τ_n gap reduces to the same underived
object as before. It does not rank the two g_A forms (the 5/3 form carries the Cayley link to V_us).
Open: derive Δ_R^V (needs quark hypercharge Y = 1/3, open), and the g_A form choice (owner call).
