# Rohrlich–Lang: literature check for denominators 5 and 12

Date: 2026-12-04. Branch: `claude/rh-gamma-known-cases-1796419383` (PR #11566).

## Question

`QOU.Transcendental.Zeta.GammaKnownCases` proves Rohrlich's conjecture for every
Γ-monomial whose arguments have denominator 1, 2, 3, 4 or 6, from the cited
classes `ChudnovskyOneThird`, `ChudnovskyOneFourth` and `NesterenkoPiExpPi`.
Two gaps remain:

- **Denominator 12** needs π, Γ(1/3), Γ(1/4) algebraically independent *jointly*
  (Chudnovsky gives each pair with π only).
- **Denominator 5** needs π, Γ(1/5), Γ(2/5) jointly independent. Grinspan (2002)
  gives only that two of the three are algebraically independent (class
  `GrinspanFifths`).

Is there a proved result in the literature that closes either gap?

## Literature checked (web search, 2026-12-04)

Searches covered: Vasilyev, Grinspan, Philippon, Bertrand, Brownawell–Waldschmidt,
Nesterenko, "algebraic independence Gamma(1/3) Gamma(1/4) pi", "Gamma(1/5)
Gamma(2/5) algebraic independence", CM periods and Chowla–Selberg 2020s work.

| Source | What it gives | Closes a gap? |
|---|---|---|
| Chudnovsky (1984) | π, Γ(1/3) and π, Γ(1/4) independent (pairs) | No |
| Nesterenko (1996) | π, e^π, Γ(1/4) independent | No |
| Grinspan (2002) | two of π, Γ(1/5), Γ(2/5) independent | No |
| Vasilyev | partial results on Γ(1/5)-type values (title-level only) | No proved joint triple found |
| Waldschmidt, *Transcendence of periods: the state of the art* (PAMQ 2006) | survey | Lists joint independence as open |
| Waldschmidt, *Open Diophantine problems* (arXiv math/0312440) | problem list | Lists such questions as open |
| Waldschmidt, *Irrationality and transcendence of values of special functions* (2021) | survey | No closure found |
| Invent. Math. 2026, *Algebraic relations among special gamma values and the Chowla–Selberg phenomenon over function fields* | function-field (char p) analogue | Not over number fields |

## Caveats

Direct downloads (arXiv, author pages, Wikipedia) were blocked from the sandbox,
so only titles, abstracts and search snippets were read. The statement that the
surveys list these questions as open is from those snippets and from memory of
the surveys, not from a fresh reading of the full texts. Nothing new was assumed
or added as a cited class.

## Conclusion

No proved result closes denominator 12 or denominator 5. Both stay **open**.
`RohrlichLangConjecture` remains stated and assumed nowhere. The remark in
`rh-where-analysis-enters.md` now records this check.
