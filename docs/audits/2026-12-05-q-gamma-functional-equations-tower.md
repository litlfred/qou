# q-Gamma functional equations and the divided-power q-tower (2026-12-05)

Issue #11933. Lean: `QOU/Core/QGammaTower.lean` (new), with `QOU/Core/QGammaStep.lean` and `QOU/Core/QGammaAtlas.lean` (existing, analytic). Labels: **Derived** = proved in Lean here or already in the corpus, no `sorry`. **Cited** = literature, not formalised. **Not claimed** = nothing in the corpus decides it.

## Literature first
- Jackson 1905: `Γ_q(x) = (q;q)_∞ / (q^x;q)_∞ · (1−q)^{1−x}`, `0<q<1`.
- Askey 1978 (*The q-gamma function and q-beta function*, Applicable Anal. 8) and Moak 1981 (*The q-gamma function for q>1*, Aequationes Math.) give the q-analogue of Bohr–Mollerup. Gasper–Rahman, *Basic Hypergeometric Series*, §1.10 and its exercises, give the q-beta integral and the multiplication formulas. The exact hypotheses of the uniqueness statement (log-convexity versus q-periodic freedom) were not re-read here; check the source before relying on it.
- Lusztig: divided powers `E^{(n)} = Eⁿ/[n]!` and the integral form of `U_q(sl₂)`.
- Corpus already holds: Γ_q on cuts with its functional equation (`QGammaStep.qgamma_fe_agree`), the pole atlas (`QGammaAtlas`), `QPochhammer`, `DividedPowerSL2Tower`, Gauss multiplication for classical Γ (`Transcendental/Zeta/GammaMultiplication`). No file held the q-factorial / q-binomial / divided-power statements together.

## The statements
| # | Statement | Status |
|---|---|---|
| 1 | `Γ_q(x+1) = [x]_q Γ_q(x)`, `[x]_q = (1−q^x)/(1−q)`, on cuts, stage identity `Pₙ(qa)(1−aqⁿ) = (1−a)Pₙ(a)` | **Derived** (`qgamma_fe_agree`, `stage_fe`) |
| 2 | `Γ_q(n+1) = [n]_q!` and `Γ_q(n+2) = [n+1]_q Γ_q(n+1)`, over any commutative ring | **Derived** (`qGammaNat`, `qGammaNat_succ`) |
| 3 | `(q;q)_n = (1−q)ⁿ [n]_q!`, so the infinite-product value at integers is the q-factorial | **Derived** (`qPoch_eq`; analytic side `stage_at_q`) |
| 4 | `[a+b] = [a] + qᵃ[b]`; `[mn]_q = [m]_q [n]_{q^m}` | **Derived** (`qInt_add`, `qInt_mul`) |
| 5 | q-binomial as a ratio: `[k+m choose k]·[k]!·[m]! = [k+m]!`, i.e. `Γ_q(k+m+1)/(Γ_q(k+1)Γ_q(m+1))`, division-free, with the q-Pascal recursion | **Derived** (`qBinom_mul_fact`) |
| 6 | Divided powers `X^{(n)} = Xⁿ/[n]_q!`, `[n+1]·X^{(n+1)} = X·X^{(n)}` | **Derived** (`dpow_succ_mul`, `dpow_mul_fact`), needs `[n]_q! ≠ 0` |
| 6b | q-binomial symmetry `[k+m choose k] = [k+m choose m]`; bar involution `q^n [n+1]_{q⁻¹} = [n+1]_q` (the integer reflection `q ↦ q⁻¹`) | **Derived** (`qBinom_comm`, `qInt_inv`) |
| 6c | Sheet ideals, division-free: `c_j(a)=Π_{i<j}(1−aqⁱ)`, `c_j ∣ c_k` for `j≤k`, chain `(c_0)=⊤ ⊇ (c_1) ⊇ ⋯`, regions decrease (unit `c_k` ⇒ unit `c_j`), `c_j=0 ⇔ ∃ i<j, aqⁱ=1` over a domain | **Derived** (`cPoch_dvd`, `sheetIdeal_antitone`, `isUnit_cPoch_of_le`, `cPoch_eq_zero_iff`) |
| 6d | Integer beta `B_q(m,n)=[m]![n]!/[m+n]!` with the cocycle identity `B(x,y)B(x+y,z)=B(y,z)B(x,y+z)`; stage identity `Pₙ(a)·c_n(a)=(q;q)_n` for the Γ_q factors | **Derived** (`qBeta_cocycle`, `stage_mul_cPoch`), need nonvanishing of the factorials / `c_n` |
| 6e | `Σ_{w∈S_n} q^{ℓ(w)} = [n]_q!` and `(q;q)_n = (1−q)ⁿ Σ_w q^{ℓ(w)}`, from the existing `sum_pow_length` | **Derived** (`sum_pow_length_eq_qFact`, `qPoch_eq_sum_length`) |
| 6f | Finite theta `θₙ(a)=Π_{i<n}(1−aqⁱ)(1−q^{i+1}/a)`: reflection `θₙ(q/a)=θₙ(a)` exactly; shift `θₙ(qa)(1−qⁿ/a) = −a⁻¹(1−aqⁿ)θₙ(a)` with explicit boundary terms | **Derived** (`theta_reflect`, `theta_shift`). The infinite-product laws `θ(qa)=−θ(a)/a` are the `n→∞` limit for `0<q<1`: **stated, not proved** |
| 7 | Analytic multiplication formula for Γ_q (the `n`-fold product over shifts, changing `q` to `q^n`) | **Cited**; item 4 is its integer shadow, the `q ↦ q^m` step |
| 8 | Reflection: no simple q-Euler reflection; the product `Γ_q(x)Γ_q(1−x)` involves a q-periodic theta factor | **Cited**, not formalised |
| 9 | Bohr–Mollerup-type uniqueness (log-convex solution of the functional equation with `Γ_q(1)=1`) | **Cited**; the classical case is used in `GammaMultiplication`, the q-case is not formalised |
| 10 | Classical limit `q→1⁻` | **Not claimed** (archimedean T1, as in `QGammaStep`) |

Convention caution: `qInt` here is `1+q+⋯+q^{n−1}`. The symmetric bracket used in the Hecke / SU(2) files is `q^{1−n}·[n]_{q²}` in this convention; do not mix the two.

## The tower
`q ↦ q^m` is the step of the tower (item 4): `[mn]_q` factors through `[n]_{q^m}`, and the multiplication formula is the analytic form of the same step. The divided-power tower (`dpow`, `DividedPowerSL2Tower`, `HasseFractionalDividedPower`) is the integrality statement: `Xⁿ/[n]!` lives in the lattice only when the denominators `[n]!` are controlled, which is exactly the content of items 5 and 6. Items 2 and 5 are what make the divided-power basis of `U_q(sl₂)` and its Clebsch–Gordan data (q-binomials) integral expressions in `[n]!`.

## What the named-choices attack needs
The comparisons `[5]/[3]` and `[5]−3[3]+4 = h²(q²+q⁻²)` (coupling thread) live at **integer points only**. `[5] = Γ_q(6)/Γ_q(5)` and `[3] = Γ_q(4)/Γ_q(3)`, so item 2 is enough; the second identity is a Laurent-polynomial identity in the symmetric convention and needs no Γ_q at all. No analytic Γ_q, no Bohr–Mollerup and no multiplication formula is needed. I found no corpus definition of a "G(q)" that I can match to Barnes-type double gamma, so I make no claim about it; if it is one, items 7 and 9 would be the needed inputs and they are cited, not derived.

## Do they constrain the allowed Bring-surface / SU(2) functional equations?
- **SU(2) side.** Yes, in the integer shadow: quantum dimensions, 6j data and divided powers of `U_q(sl₂)` are built from `[n]!`, so items 2, 5, 6 are the constraint. This is a derived statement about which integral forms exist, not a selection of one equation.
- **Bring side.** **Not claimed.** The corpus's Bring functional equations are group-cohomological: `H¹(Γ₄,ℚ) ≅ ℚ⁸` for the surface group and `H¹(A₅,ℚ)=0` (`rh-cech-patching`, `SurfaceGroupCocycles`), i.e. period cocycles, not q-difference equations in a shift variable. The Γ_q equation is a q-difference equation, so the two are of different kinds, and nothing here derives a link. A link would need a q-difference equation realised on the Bring side; the character-list thread is searching for that lead.
