# q-Gamma: the regions where each form is defined, and where continuation is actually needed (2026-12-05)

Summary of `2026-12-05-q-gamma-continuation-ideal.md`, `...-classical-continuation-translation.md` and `...-braids-and-relations.md`. Labels: **Derived** = Lean in the corpus; **Hand-checked** = algebra here, not Lean; **Cited** = standard literature, not re-read (Askey, Moak and Gasper–Rahman statements unverified); **Speculation**. No empirical inputs. `0<q<1` unless stated, `a = q^x`.

## 1. The ideal chain is the denominator chain of the stages (Hand-checked)

`P_n(a) = (q;q)_n / (a;q)_n = (q;q)_n / c_n(a)`, with `c_n(a) = Π_{i<n}(1 − a q^i)`. So the chain `(c_0) ⊇ (c_1) ⊇ …` of the ideal note is exactly the chain of denominators of the stages. Stage `n` is defined on the principal open `D(c_n)`; these shrink with `n`; the set where **all** stages are defined is the complement of `∪_n V(c_n) = {q^{−k}}`, the pole set. The same `c_j` also appear on the sheets (`G_q(a) = G_q(a q^j)/c_j(a)`, **Derived**).

## 2. Regions

| Region or form | Where defined | What is needed | Status |
|---|---|---|---|
| Integer points `x = n+1` | every ring, every `q`, including roots of unity (value `[n]_q! = Σ_{w∈S_n} q^{ℓ(w)}`, zero from `n ≥ N` at a primitive `N`-th root) | nothing | **Derived** |
| Stage `P_n` | rational in `a`, off `a = q^{−i}`, `i<n`; any commutative ring where `c_n(a)` is a unit | nothing | **Derived** (`stage_fe`), region **Hand-checked** |
| Euler product `G_q` on the patch `0≤a≤q` (`x≥1`) | `0<q<1`, rational points, with the rate `gRate` | monotone-product bound | **Derived** |
| Euler product off the patch | every `a ∉ {q^{−k}}`, `|q|<1` | convergence of `Π(1+ε_k)` with `Σ|ε_k|<∞`; a rate needs the distance of `a` from the poles | **Cited** (standard); not in Lean |
| Sheets `j`: `a q^j ≤ q`, `c_j(a) ≠ 0` | all `a ≥ 0` off poles, covered | the functional equation read backwards | **Derived** (`qGammaAtlas`) |
| Poles | `a = q^{−k}`, in the `x`-plane the lattice `−k + 2πi m/ln q`; principal part rational in `q` | | **Derived** (pole set), principal part **Hand-checked** |
| q-integral (Jackson) form | `Re x > 0` | Jackson sum `Σ_n q^{n s}`; continued by subtracting `q`-divided-power terms mod `(t^N)` | **Cited**; the pole computation is **Hand-checked** |
| `q > 1` | a different function (Moak 1980, *q>1*; the q→1 asymptotics are Moak 1984, Rocky Mountain J. Math. 14(2) 403-413), built from `q^{−1}`; agrees on integers | | **Cited** |
| `|q| = 1`, `q` a root of unity | `(q;q)_∞` has `|q|=1` as natural boundary; only integer-point polynomials survive; values elsewhere via radial limits or the Habiro ring | | natural boundary **Cited**; Habiro reading **Speculation** |
| Classical limit `q → 1⁻` | locally uniform away from the poles | archimedean T1 step | **Cited**; not claimed in Lean |

## 3. What this says about continuation

1. **For `0<q<1` the Euler product is already global in `a`.** Classically Γ needs continuation because its Gauss limit or integral converges only on `Re x > 0`. For Γ_q the product converges on the whole `a`-plane minus the poles, so continuation is not needed to *define* Γ_q. The corpus continues by sheets because its rate proof (monotone products in `(0,1]`) works only on the patch; the functional equation extends the rate for free. That is a convenience of the cut formalism, not a mathematical necessity. (Hand-checked reasoning; the convergence statement is standard and **Cited**.)
2. **Genuine continuation is needed in four places:** (a) the index continuation of divided powers from `ℕ` to `ℂ`, where classically Bohr–Mollerup pins Γ and here the q-Wielandt sketch (q-periodic ratio, Liouville) plays that role; (b) the integral (Jackson) form, `Re x>0` to the whole plane, by subtracting Taylor terms mod `(t^N)`; (c) the q-limit `q → 1⁻` and across `|q| = 1`, where nothing continues past the natural boundary; (d) comparing different `q` ranges (`q<1` against `q>1`), which are different functions.
3. **The ideal story has two chains, and they answer different questions.** `(c_n)` locates where stages and sheets are defined (poles). `(q^n)` or `(t^N)` measures how far the functional equation holds (depth `n` for the stage `P_n`) or how far a subtracted-Taylor continuation reaches (`Re x > −N`).
4. **Poles are structural, not an obstruction to continuation.** They sit on one q-spiral in `a`, finite in every bounded region (**Derived**), and the principal part at `a = q^{−k}` is `1/((1−Q)^k Σ_{w∈S_k} Q^{ℓ(w)})` with `Q = q^{−1}`, the inverse trivial-representation Schur element of `H_k(Q)` (**Hand-checked**).

## 4. Next (for the q-Gamma Lean thread)

Stage region: `P_n · c_n = (q;q)_n` and `c_{n+1} = c_n (1 − a q^n)` as ideals over `R[a]`; principal-part identity `Π_{m≤k}(1−Q^m) = (1−Q)^k Σ_w Q^{ℓ(w)}`; the cocycle identity for `B_q`; the two symmetries of `θ`. The convergence of the Euler product off the patch (item 1) is the first statement worth a Lean proof, since it would remove the need for sheets in the definition.
