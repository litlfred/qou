# Backlog S splits: three conjectures that mix proved mathematics with a reading (2027-01-01)

Owner, verbatim: *"then drain math conjecture backlog"*; *"dispatch agents. work
tractable conjectures. restate if needed"*. An **S** block states proved or citable
mathematics and a reading of it in one conjecture. The split puts the mathematics in
a result block that is proved here or cited (`provedIn`), and leaves the reading as
the conjecture, named as an identification.

**Nothing in this document is applied.** It proposes exact before/after text for
review. No block, manifest, Lean file or witness is changed by this PR.

**Design choice, the same for all three.** Each block keeps its `conj:` label, its
kind `conjecture` and its Lean class, and the conjecture is narrowed to the
identification. The mathematics moves to a **new** block. Reason: all three labels
are the named hypotheses of conditional rows or of downstream conjectures (owner,
2026-12-04: *"condtional needs conjecture in a paper and llinked in things like
accuracy dashboard"*), so keeping the label leaves every consumer valid. The
alternative, turning each into a `remark` with `interprets`, would rename the label
(`conj:` → `rem:`) and break the scorecard map, the chapter manifests and two
downstream `uses[]` lists, and it would drop the tracking beans the rows rely on.

## Literature and corpus checks

| Needed for | Found | Where |
|---|---|---|
| Kashaev asymptotic of $4_1$ | **present**: `andersen-hansen2006` (JKTR, doi 10.1142/S0218216506004555); library copy `library/arxiv-math-0506456v1/` | Theorem 1 of §1 states $J'_K(r) \sim 3^{-1/4} r^{3/2} \exp(r\,\mathrm{Vol}(K)/2\pi)$; eq. (4.33) gives the error term $O(r\log r\,e^{r\mathrm{Vol}/2\pi})$ |
| the same asymptotic in the corpus | **present and proved in Lean**: `prop:figure-eight-one-loop-asymptotics` item 3 | `QOU.Knot.FigureEightVolume.figureEight_oneLoop_asymptotics`; its third conjunct is `Tendsto (kashaev N / (N·√N·exp(N·VOL_4_1/2π))) atTop (𝓝 (√(2‖τ‖))⁻¹)` with $2\lvert\tau\rvert = \sqrt3$ |
| Seifert matrix → Alexander polynomial | **present**: `seifert1935` (Math. Ann., doi 10.1007/BF01448044), `rolfsen` (Knots and Links, 1976) | no library copy of either; the locator for `provedIn` below is **not verified** and must be checked before use |
| exact determinant ratio | **present (computation, not Lean)**: `computations/alpha/alpha_em_seifert_kappa_pairing_probe.py`, witness `alpha-em-seifert-kappa-pairing.witness.json` | SymPy exact arithmetic; assertions `alexander_poly_T29_symbolic_diff_zero`, `alexander_poly_T35_symbolic_diff_zero`, `seifert_classical_unimodular_det_one`, `kappa_seifert_closed_form_symbolic_diff_zero` all `true`, `allPassed: true` (computed 2026-12-27, commit `424ced9b49`) |
| the existing Lean for block 1 | `SeifertIsGramJacobian` (class) and `gramJac_mul_alexander` | the class takes `alexT29`, `alexT35` as **abstract field elements**: the Lean does not prove the determinant identity. Source moved to `MathlibContrib.Algebra.Ring.ConditionalRowConjectures` (litlfred/mathlib4, not reachable from this session); read from the pre-move copy at `13469d4318^` |
| Drinfeld–Kohno | **present and proved in Lean**: `meqou-geometry-and-mass:prop:drinfeld-kohno-theorem`, `lean.ref qou:KZHolonomy.Cabling.drinfeld_kohno`, `validation: leanok`; cites `kohno1987`, `drinfeld1990`, `kassel1995` | $V = \mathbb{C}^2$ case also `QOU.Mass.KohnoAssembly.kz_conj_jimbo_complex_σ` and, for every real $q > 0$, `kz_conj_jimbo_real` |
| classical shadow, colour cubic | Lean: `HeckeQuadraticClassicalShadow` (`swap_sq`, `swap_satisfies_hecke_at_one`, `transposition_sq`), `QOU.MassTheory.ColourCubicDiscriminantReal` (`colourDiscriminant_pos`, `no_real_branch_point`) | whether `colourDiscriminant` is proved **equal to** the discriminant of $P$ was not checked (the module moved to MathlibContrib, not reachable here) |

## 1. `conj:seifert-gram-jacobian`

`folio/meqou-empirics/observations/seifert-gram-jacobian.{ts,md}`

### 1a. New block: the determinant ratio (mathematics)

File `folio/meqou-empirics/observations/seifert-determinant-ratio-torus-knots.{ts,md}`.

`.ts` (proposed):

```ts
import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:seifert-determinant-ratio-torus-knots",
  title: "The Seifert determinant ratio of $T(2,9)$ and $T(3,5)$ is $q^8/(\\Delta_{T(2,9)}\\Delta_{T(3,5)})$",
  provedIn: { cite: "rolfsen", locator: "<CHECK: the chapter presenting the Alexander polynomial by a Seifert matrix>" },
  cites: ["seifert1935", "rolfsen"],
  computation: {
    engine: "python",
    script: "computations/alpha/alpha_em_seifert_kappa_pairing_probe.py",
    witness: "computations/alpha/alpha-em-seifert-kappa-pairing.witness.json",
    status: "verified",
  },
  tracking: ["<new bean: formalise det(tV - V^T) = t^4 Δ(t) for the two 8x8 matrices in Lean>"],
  tags: ["alexander-polynomial", "seifert-matrix", "torus-knot"],
});
```

`.md` (proposed):

> For $k \ge 2$ let $V_k$ be the $(k-1)\times(k-1)$ integer matrix with $1$ on the diagonal, $-1$ on the superdiagonal and $0$ elsewhere, and put $V_{2,9} = V_2 \otimes V_9$ and $V_{3,5} = V_3 \otimes V_5$, two $8 \times 8$ Seifert matrices of the torus knots $T(2,9)$ and $T(3,5)$. Let $\Delta_K$ be the Alexander polynomial normalised by $\Delta_K(1) = 1$ and $\Delta_K(t^{-1}) = \Delta_K(t)$:
> $$\Delta_{T(2,9)}(t) = (t - 1 + t^{-1})(t^3 - 1 + t^{-3}), \qquad \Delta_{T(3,5)}(t) = t^4 - t^3 + t - 1 + t^{-1} - t^{-3} + t^{-4}.$$
> *Then $\det(V_{p,r} - V_{p,r}^{\mathsf T}) = 1$ and $\det(t\,V_{p,r} - V_{p,r}^{\mathsf T}) = t^4\,\Delta_{T(p,r)}(t)$ for $(p,r) = (2,9), (3,5)$, and therefore*
> $$\kappa_{\mathrm{Seifert}}(q) \;:=\; \frac{\det(V_{2,9} - V_{2,9}^{\mathsf T})\,\det(V_{3,5} - V_{3,5}^{\mathsf T})}{\det(V_{2,9} - q^{-1}V_{2,9}^{\mathsf T})\,\det(V_{3,5} - q^{-1}V_{3,5}^{\mathsf T})} \;=\; \frac{q^8}{\Delta_{T(2,9)}(q)\,\Delta_{T(3,5)}(q)}.$$
>
> **Proof.** The Alexander polynomial of a knot is $\det(tV - V^{\mathsf T})$ for any Seifert matrix $V$, up to a unit $\pm t^{j}$ \cite{seifert1935,rolfsen}; for a $2g \times 2g$ matrix the symmetric normalisation fixes the unit as $t^{g}$, here $t^4$, and $\det(V - V^{\mathsf T}) = \Delta(1) = 1$. For the two matrices above both determinant identities are finite identities of Laurent polynomials, and an exact computation confirms them term by term. An $8 \times 8$ matrix has even size, so $\det(V - sV^{\mathsf T}) = \det(sV^{\mathsf T} - V) = \det(sV - V^{\mathsf T})$. At $s = q^{-1}$ this is $q^{-4}\Delta(q^{-1}) = q^{-4}\Delta(q)$ by the symmetry of $\Delta$. The numerator is $1 \cdot 1$ and the denominator is $q^{-8}\Delta_{T(2,9)}(q)\Delta_{T(3,5)}(q)$. $\square$

### 1b. The conjecture, narrowed to the identification

`.ts` change: kind and label unchanged; `title` unchanged; add
`uses: ["prop:seifert-determinant-ratio-torus-knots"]`; keep the Lean ref and the
`qou-ml40` status note.

`.md` **before** (verbatim):

> The factor $\kappa_{\mathrm{Seifert}}(q) = q^8 / \bigl(\Delta_{T(2,9)}(q)\,\Delta_{T(3,5)}(q)\bigr)$ is the Jacobian of the Chern–Simons Gram form on $H^1$ of the genus-4 Bring surface ($b_1 = 8$), computed by the $8 \times 8$ Seifert pairing.
>
> The determinant ratio is exact (proved symbolically); its reading as the Chern–Simons Gram Jacobian is the open step. Each factor $1/\Delta_K$ is a standard one-loop object: the leading term of the coloured Jones polynomial at large colour (Melvin–Morton–Rozansky, proved by Bar-Natan and Garoufalidis) and, up to $t - 1$, the Reidemeister torsion of the knot complement (Milnor, Turaev), which is the one-loop Chern–Simons term of the abelian flat connection. The prefactor $q^8$ and the orientation are not fixed by that literature.
>
> The fine-structure value built on $\kappa_{\mathrm{Seifert}}$ is parameter-free and misses by about 160 standard deviations as an exact formula, so it is kept only as a labelled backup, not as a conditional prediction. This conjecture stays as mathematics.

`.md` **after** (proposed):

> *Identification.* The Seifert determinant ratio $\kappa_{\mathrm{Seifert}}(q) = q^8 / \bigl(\Delta_{T(2,9)}(q)\,\Delta_{T(3,5)}(q)\bigr)$ of [the two torus knots](#prop:seifert-determinant-ratio-torus-knots) is the Jacobian of the Chern–Simons Gram form on $H^1$ of the genus-4 Bring surface.
>
> The ratio itself is [proved](#prop:seifert-determinant-ratio-torus-knots). What is identified is the space: each Seifert matrix is a form on $H_1$ of a genus-4 Seifert surface of its knot, a lattice $\mathbb{Z}^8$, and the reading takes both lattices to be $H^1$ of the Bring surface ($b_1 = 8$), with the ratio as the Gram Jacobian there. Each factor $1/\Delta_K$ is a standard one-loop object: the leading term of the coloured Jones polynomial at large colour (Melvin–Morton–Rozansky, proved by Bar-Natan and Garoufalidis) and, up to $t - 1$, the Reidemeister torsion of the knot complement (Milnor, Turaev), which is the one-loop Chern–Simons term of the abelian flat connection. That literature fixes neither the prefactor $q^8$ nor the orientation.
>
> The fine-structure value built on $\kappa_{\mathrm{Seifert}}$ is parameter-free and, as an exact formula, misses by about 160 standard deviations, so it is kept only as a labelled backup, not as a conditional prediction.

(Removed: *"(proved symbolically)"*, now the proposition; *"This conjecture stays as mathematics"*, which an identification no longer claims.)

## 2. `conj:hbar-derivative-reading`

`folio/meqou-empirics/observations/hbar-derivative-reading.{ts,md}`

### 2a. New block: the discrete slope of the stripped log (mathematics)

File `folio/meqou-standard-model/mass-archimedean-realisation/figure-eight-stripped-log-central-difference.{ts,md}`
(beside `prop:figure-eight-one-loop-asymptotics`, which it follows from).

`.ts` (proposed):

```ts
import { corollary } from "../../schema/builders";

export default corollary({
  label: "cor:figure-eight-stripped-log-central-difference",
  title: "The central difference of the stripped log of the figure-eight Kashaev invariant tends to $\\mathrm{Vol}(4_1)$",
  lean: { ref: "qou:<new theorem, see the sketch in docs/audits/2027-01-01-backlog-s-splits.md §2a>" },
  uses: ["prop:figure-eight-one-loop-asymptotics"],
  cites: ["andersen-hansen2006"],
  tags: ["kashaev", "figure-eight", "asymptotics"],
});
```

`.md` (proposed):

> For an integer $N \ge 1$ let $\langle 4_1\rangle_N > 0$ be the Kashaev invariant of the figure-eight knot, let $V = \mathrm{Vol}(4_1) = 2\,\mathrm{Cl}_2(\pi/3)$, let $\hbar_N = 2\pi/N$, and let
> $$S_N = \log\langle 4_1\rangle_N - \tfrac32 \log N$$
> be the log with the logarithmic prefactor stripped. For $N \ge 2$ let
> $$D_N = -\,\frac{S_{N+1} - S_{N-1}}{\hbar_{N+1} - \hbar_{N-1}} = \frac{(N^2 - 1)\,(S_{N+1} - S_{N-1})}{4\pi}$$
> be the central difference quotient of $-S$ in the variable $\hbar$, and let $\tilde D_N$ be the same quotient for the unstripped log $\log\langle 4_1\rangle_N$.
>
> 1. *$S_N = VN/2\pi - \tfrac14\log 3 + o(1)$ as $N \to \infty$.*
> 2. *$\lim_{N \to \infty} \hbar_N^{2}\,D_N = V$.*
> 3. *$\tilde D_N - D_N - \dfrac{3}{2\hbar_N} \to 0$ as $N \to \infty$; in particular $\hbar_N^2 \tilde D_N \to V$ as well, and $\tilde D_N - D_N \to +\infty$.*
>
> Only integers $N$ occur: $S$ is a sequence, and the statement is about difference quotients of that sequence, not about a derivative in a continuous variable $\hbar$. Nothing is claimed about the rate in item 2; it would need the error term of the asymptotic beyond $o(1)$.
>
> **Proof.** By [the one-loop asymptotics](#prop:figure-eight-one-loop-asymptotics) \cite{andersen-hansen2006}, $\langle 4_1\rangle_N / \bigl(N^{3/2} e^{NV/2\pi}\bigr) \to (2\lvert\tau\rvert)^{-1/2} = 3^{-1/4}$. The limit is positive, so taking logarithms gives item 1, with $S_N = VN/2\pi - \tfrac14\log 3 + \varepsilon_N$ and $\varepsilon_N \to 0$. Then $S_{N+1} - S_{N-1} = V/\pi + \varepsilon_{N+1} - \varepsilon_{N-1}$, and since $\hbar_N^2 = 4\pi^2/N^2$,
> $$\hbar_N^2 D_N = \Bigl(1 - \frac{1}{N^2}\Bigr)\bigl(V + \pi(\varepsilon_{N+1} - \varepsilon_{N-1})\bigr) \;\to\; V,$$
> which is item 2. For item 3, $\tilde D_N - D_N = \frac{3(N^2 - 1)}{8\pi}\log\frac{N+1}{N-1}$, and $\log\frac{N+1}{N-1} = \frac{2}{N} + \frac{2}{3N^3} + O(N^{-5})$, so $\tilde D_N - D_N = \frac{3N}{4\pi} + O(N^{-1}) = \frac{3}{2\hbar_N} + O(N^{-1})$. $\square$

Lean sketch for the apply PR (not written here): from the third conjunct of
`figureEight_oneLoop_asymptotics`, `Tendsto.log` (positive limit) gives item 1 as
`Tendsto (fun N => Real.log (kashaev N) - 3/2 * Real.log N - N * VOL_4_1 / (2π)) atTop (𝓝 (-(1/4) * Real.log 3))`;
item 2 follows by `Tendsto.sub` on the shifted sequences and `Tendsto.mul` with
`1 - 1/N² → 1`. No hypothesis beyond that theorem is needed, so the corollary can be
case (a) of `result-completeness`. If the Lean is not ready when the split is
applied, use `provedIn: { cite: "andersen-hansen2006", locator: "Theorem 1 (§1) and eq. (4.33)" }`
with a bean to formalise, rather than a block with an unresolved `lean.ref`.

### 2b. The conjecture, narrowed to the identification

`.ts` change: kind and label unchanged. `title` **before**: *"The hbar-derivative of
the stripped log-mass of Kashaev's sequence reads as Vol over hbar squared"*.
**after**: *"The muon ratio read as the discrete $\hbar$-slope of the stripped log of
Kashaev's sequence"*. Add `meqou-standard-model:cor:figure-eight-stripped-log-central-difference`
to `uses`; keep `conj:muon-lepton-relation`,
`meqou-geometry-and-mass:prop:log-mass-slope-not-volume`, the Lean ref and the
`qou-ifhs` status note.

**Lean mismatch to record (not fixed here).** The Lean class
`HbarDerivativeCarrier (L : ℝ → ℝ) (V h : ℝ)` has fields
`differentiable : DifferentiableAt ℝ L h` and `carrier : hbarReading L h = V / h ^ 2`
(read from the pre-move source). It is a statement about a function of a continuous
$\hbar$, which is what the restated block drops. It stays as the Lean ref for now;
a discrete carrier class (a sequence and its central difference quotient) is a
follow-up and needs its own bean.

`.md` **before** (verbatim):

> Let $L(\hbar)$ be the log-mass of Kashaev's sequence of a hyperbolic knot, with the logarithmic prefactor stripped, at $\hbar = 2\pi/N$, and let $V$ be the volume of the knot. The conjecture is that $L$ is differentiable at $\hbar$ and $-L'(\hbar) = V/\hbar^2$.
>
> For the mass of a fixed braid this holds [only if $V = 0$](#meqou-geometry-and-mass:prop:log-mass-slope-not-volume). In Kashaev's sequence the number of colours $N$ grows as $\hbar$ goes to zero, so that proposition does not apply to it.
>
> For the figure-eight knot, Kashaev's invariant at $N = 2\pi/\hbar$ has $\log\langle 4_1\rangle_N = V N/2\pi + \tfrac32\log N + c + o(1)$ with $V = \mathrm{Vol}(4_1)$, a proved asymptotic. The value itself grows exponentially and cannot carry $V/\hbar^2$; the log carries $V/\hbar$; only the $\hbar$-derivative of the stripped log carries $V/\hbar^2$, and only as a limit. The central difference converges to $V$ with error of order $\hbar^2$ (probe: $-0.07\%$ at $N = 63$). With the prefactor the reading is $V/\hbar^2 + 3/(2\hbar)$, strictly larger.
>
> Assumed, not derived: that the log-mass of the mass relation $m_\mu/m_e = V/\hbar_q^2$ is read from such a sequence, and that the variable is $\hbar_q = 1 - q^{-1}$ rather than $\log q$ (the two differ by the factor $(\hbar_q/\log q)^2 < 1$, $-9.8\%$ at $q_0$). The two normalisations select different $q$ and no root of unity $e^{2\pi i/N}$ equals a real $q_0 > 1$, so no numerical identity follows: the central reading misses $m_\mu/m_e$ by $-1.4\%$ at $N = 63$ and $+1.8\%$ at $N = 64$. This is a Conditional reading only. The mass-identity definition is unchanged.

`.md` **after** (proposed):

> *Identification.* The relation $m_\mu/m_e = V/\hbar_q^2$ of [the muon relation](#conj:muon-lepton-relation), with $V = \mathrm{Vol}(4_1)$ and $\hbar_q = 1 - q^{-1}$, is the normalised discrete slope of [the figure-eight corollary](#meqou-standard-model:cor:figure-eight-stripped-log-central-difference): the muon log-mass is read from the stripped log $S_N$ of Kashaev's sequence, and $V/\hbar^2$ is read from the central difference quotient $D_N$, whose normalisation $\hbar_N^2 D_N$ tends to $V$.
>
> The mathematics is the corollary: only the stripped log has this limit, since the value $\langle 4_1\rangle_N$ grows exponentially and the log itself carries $V/\hbar_N$; and it is a limit over integers $N$, not a derivative in a continuous $\hbar$. With the prefactor kept, the quotient is larger by $3/(2\hbar_N)$ up to $O(1/N)$. For the mass of a fixed braid a slope $V/\hbar_q^2$ forces [$V = 0$](#meqou-geometry-and-mass:prop:log-mass-slope-not-volume); Kashaev's sequence escapes that proposition because the number of colours $N$ grows as $\hbar_N$ goes to zero.
>
> Two choices are made by the identification and derived by nothing: that the log-mass is read from such a sequence, and that its variable is $\hbar_q$ rather than $\log q$ (they differ by the factor $(\hbar_q/\log q)^2 < 1$, about $-9.8\%$ at $q_0$). The two normalisations select different $q$, and no root of unity $e^{2\pi i/N}$ equals a real $q_0 > 1$, so no numerical identity follows: at finite $N$ the central reading misses $m_\mu/m_e$ by about $-1.4\%$ at $N = 63$ and $+1.8\%$ at $N = 64$, and $\hbar_N^2 D_N$ differs from $V$ by about $-0.07\%$ at $N = 63$. The mass-identity definition is unchanged.

(Removed: *"$L$ is differentiable at $\hbar$"*, which has no meaning for a sequence;
*"with error of order $\hbar^2$"*, which Andersen–Hansen's stated error term does not
give: their relative error $O(\log N/\sqrt N)$ on $\langle 4_1\rangle_N$ yields only
$\hbar_N^2 D_N - V = O(\log N/\sqrt N)$; the measured $-0.07\%$ stays as a measurement.)

## 3. `conj:hecke-monodromy-step-two`

`folio/meqou-standard-model/mass-archimedean-realisation/hecke-monodromy-step-two.{ts,md}`

### 3a. New block: the $\mathfrak{sl}_2$ KZ connection is such a connection (mathematics)

File `folio/meqou-geometry-and-mass/mass-endomorphism/kz-sl2-hecke-monodromy-classical-shadow.{ts,md}`
(beside `prop:drinfeld-kohno-theorem`, which it follows from).

`.ts` (proposed):

```ts
import { corollary } from "../../schema/builders";

export default corollary({
  label: "cor:kz-sl2-hecke-monodromy-classical-shadow",
  title: "The $\\mathfrak{sl}_2$ Knizhnik--Zamolodchikov connection has Hecke monodromy whose classical specialisation is the transpositions",
  lean: { ref: "qou:<new theorem composing QOU.Mass.KohnoAssembly.kz_conj_jimbo_complex_σ with HeckeTemperleyLieb.HeckeQuadraticClassicalShadow>" },
  uses: ["prop:drinfeld-kohno-theorem", "def:kz-connection-sl2"],
  cites: ["kohno1987", "drinfeld1990", "jones1987"],
  tags: ["kz-connection", "hecke-quadratic", "monodromy", "drinfeld-kohno"],
});
```

`.md` (proposed):

> Let $\omega = \lambda \sum_{\alpha<\beta} \Omega_{\alpha\beta}\, d\log(z_\alpha - z_\beta)$ be the $\mathfrak{sl}_2$ [Knizhnik--Zamolodchikov form](#def:kz-connection-sl2) on $(\mathbb{C}^2)^{\otimes n}$ over the configuration space of $n$ distinct points of $\mathbb{C}$, let $q = e^{\pi i \lambda}$, and let $\varrho_\lambda \colon B_n \to \mathrm{GL}\bigl((\mathbb{C}^2)^{\otimes n}\bigr)$ be the monodromy of the flat connection $d - \omega$, with $g_i = e^{\pi i\lambda/2}\,\varrho_\lambda(\sigma_i)$.
>
> 1. *If $q$ is not a root of unity, then $g_i^2 = (q - q^{-1})\,g_i + 1$, equivalently $(g_i - q)(g_i + q^{-1}) = 0$; the $g_i$ satisfy the braid relation $g_i g_{i+1} g_i = g_{i+1} g_i g_{i+1}$ and commute when $\lvert i - j\rvert \ge 2$. This holds for every real $q > 0$, $q \ne 1$, with $\lambda = \ln q/(\pi i)$.*
> 2. *At $\lambda = 0$, that is $q = 1$, the monodromy is the permutation representation: $\varrho_0(\sigma_i)$ is the exchange of the tensor factors $i$ and $i+1$, an involution with eigenvalues $\pm 1$, and $\sigma_i \mapsto (i\;i{+}1)$ factors $\varrho_0$ through $S_n$.*
>
> **Proof.** Item 1: by [the Drinfeld--Kohno theorem](#prop:drinfeld-kohno-theorem) \cite{kohno1987,drinfeld1990}, for $q$ not a root of unity $\varrho_\lambda$ is equivalent to the $R$-matrix representation of $\mathcal{U}_q(\mathfrak{sl}_2)$ on $(\mathbb{C}^2)^{\otimes n}$, with the scalar normalisation $e^{\pi i\lambda/2}$ on each half-twist. Jimbo's matrix $\check R$ on $\mathbb{C}^2 \otimes \mathbb{C}^2$ acts by $q$ on the symmetric square and by $-q^{-1}$ on the exterior square, so it satisfies the Hecke quadratic \cite{jones1987}; the braid relation and far commutation hold for any braid-group representation. A real $q > 0$ is not a root of unity unless $q = 1$. Item 2: at $\lambda = 0$ the form $\omega$ vanishes, so parallel transport is the identity on the trivial bundle, and the braid group acts only through the symmetric group permuting the points and hence the tensor factors. $\square$

Item 2 is the statement "each $g_i$ becomes an involution, the transposition of the
two colliding strands" in the KZ case. For the colour cubic the corresponding fact
about its six branch points (each local monodromy is a transposition, the group is
$S_3$) is a separate result; it is not moved here, because only part of it is proved
in Lean (below).

### 3b. The conjecture, narrowed to the identification

`.ts` change: kind and label unchanged. `title` **before**: *"The Hecke quadratic is
the q-deformed branch-point monodromy of the colour cubic (Step 2 of the canonical
chain as a conjecture)"*. **after**: *"The aether connection of the colour cubic is a
Hecke-monodromy connection (Step 2 of the canonical chain)"*. Add
`meqou-geometry-and-mass:cor:kz-sl2-hecke-monodromy-classical-shadow` to `uses`.
Add a tracking bean: the block names none in its author notes. The ratchet
(`scripts/result-completeness-ratchet.py --paths` on the three `.ts`, run 2027-01-01)
reports all three as case (b) with no finding, so for this block it accepts `cites[]`
(`kohno1987`, `drinfeld1990`, `jones1987`) as the source; those papers do not pose the
aether identification, so a bean is the honest tracker.
Keep the tag `open-problem`: the construction is open.

`.md` **before**: the current block text, reproduced in full in the PR body (it is
six paragraphs; the first two and the last two are kept, see below).

`.md` **after** (proposed; unchanged sentences marked ⟨kept⟩):

> *Identification.* Let $P(X, z) = X^3 + (z+1)X^2 + (z^2+z+1)X + (z^3+z^2+z+1)$ be the colour cubic, whose root $X(z)$ and its jets are the Seiberg--Witten periods, and let $\Delta \subset \mathbb{C}$ be its discriminant locus in $z$. The :refterm[aether]{#meqou-annexes:aether} connection on $\mathbb{C} \setminus \Delta$ is a flat connection with braid-group monodromy $\varrho \colon B_n \to H_n(q)$ into the Hecke tower carrying the Markov trace, such that for every generator $g_i = \varrho(\sigma_i)$:
>
> 1. the Hecke quadratic $g_i^2 = (q - q^{-1})\, g_i + 1$ holds, together with the braid relation $g_i g_{i+1} g_i = g_{i+1} g_i g_{i+1}$ and far commutation;
> 2. the tower is defined over the Laurent ring $\mathbb{Z}[q, q^{-1}]$, and under the classical specialisation $\varepsilon \colon H_n(q) \to \mathbb{Q}S_n$, $q \mapsto 1$, each $g_i$ becomes the Picard--Lefschetz transposition of the two roots of $P$ that collide at a branch point.
>
> Connections with exactly these two properties exist: [the $\mathfrak{sl}_2$ Knizhnik--Zamolodchikov connection is one](#meqou-geometry-and-mass:cor:kz-sl2-hecke-monodromy-classical-shadow), for every real $q > 0$ other than $1$. What is identified is the aether connection of the colour cubic with such a connection. The two eigenvalues $q$ and $-q^{-1}$ are then a consequence, $(g_i - q)(g_i + q^{-1}) = 0$; the quadratic is an eigenvalue relation of the monodromy of a flat connection, not a curvature, since a curved connection has path-dependent holonomy and gives no braid representation.
>
> **The $q = 1$ side.** ⟨kept: the paragraph "The discriminant is the reciprocal irreducible sextic … kills the whole algebra.", with its first sentence relabelled "Computed on the colour cubic:" and its sentence "So item 2, and the $q = 1$ specialisation of item 1, are theorems about the geometry the framework already carries." replaced by "So the $q = 1$ side of items 1 and 2 holds for the colour cubic: the sextic, its reciprocity and the absence of real branch points are proved (Lean), and the transpositions and the group $S_3$ are computed."⟩
>
> **The deformation.** ⟨kept: the paragraph "What remains conjectural is the deformation … remains open.", with the sentence "The literature model is Kohno--Drinfeld \cite{kohno1987,drinfeld1990}: the monodromy of a Knizhnik--Zamolodchikov connection factors through the Hecke algebra $H_n(q)$ \cite{jones1987}." replaced by "The model is the [$\mathfrak{sl}_2$ case](#meqou-geometry-and-mass:cor:kz-sl2-hecke-monodromy-classical-shadow)."⟩
>
> ⟨kept: the paragraph "A second route to the same deformation … exactly as a realisation of the KZ pullback-generator hypothesis is on the other."⟩

Removed from the opening paragraph (**before**, verbatim): *"For the $\mathfrak{sl}_2$
:refterm[Knizhnik--Zamolodchikov connection]{#meqou-geometry-and-mass:kz-connection-sl2}
on two points, the quadratic and the involutive shadow are theorems, derived from the
Casimir eigenvalues $\tfrac12$ and $-\tfrac32$; the connection itself is flat on any
number of points ([KZ flatness](#prop:kz-flat-every-n))."* It is replaced by the
reference to 3a, which covers every number of points, not two. `uses` keeps
`prop:kz-flat-every-n`.

**Whether the $q = 1$ colour-cubic facts should also move out.** They are mathematics
and belong in a result block (`prop:colour-cubic-branch-monodromy`, in this chapter).
Not proposed here as a ready block because two of its statements are only computed
(probe `colour_cubic_braid_monodromy_probe.py`): that each of the six local
monodromies is a transposition and that they generate $S_3$. The first follows from
the discriminant having simple zeros (then exactly one pair of roots collides, to
first order, at each branch point); the second from the irreducibility of $P$ over
$\mathbb{C}(z)$ (a transitive subgroup of $S_3$ generated by transpositions is
$S_3$). Both are finite exact checks, and the Lean status of `colourDiscriminant`
equalling the discriminant of $P$ was not established from this session.

## Consumers of each label

Because every label, kind and Lean class is kept, **no consumer breaks**. Listed with
the minimal repair, if any.

### `conj:seifert-gram-jacobian`

| Consumer | Repair |
|---|---|
| `folio/meqou-empirics/observations/observations.ts:233` (section list) | add `seifert-determinant-ratio-torus-knots` before it |
| `folio/meqou-empirics/observations/conditional-hypotheses-isospin-deuteron-radiative-intro.md` ("The Seifert Gram Jacobian … supply t…") | none |
| `folio/meqou-annexes/notation/definition-index.md:2309` | generated: regenerate (`bun scripts/gen-volume-indices.ts`) |
| `computations/scorecard_epistemic_status.py:79` (reads the Seifert witness, not the label) | none |
| `seifert-gram-jacobian.jsonld` | regenerate (KG) |

### `conj:hbar-derivative-reading`

| Consumer | Repair |
|---|---|
| `computations/scorecard_epistemic_status.py:687` (`"kashaev_hbar_readout": ["conj:hbar-derivative-reading"]`) and its witness `scorecard-epistemic-status.witness.json` | none (label kept) |
| `folio/meqou-empirics/observations/observations.ts:197` | none (the new corollary lives in another chapter) |
| `folio/meqou-standard-model/mass-archimedean-realisation/mass-archimedean-realisation.ts` | add `figure-eight-stripped-log-central-difference` after `figure-eight-one-loop-asymptotics` |
| `conditional-hypotheses-ports-beta-leptons-intro.md` | none |
| `definition-index.md:2337` | regenerate (title changes) |
| Lean docstrings: `Cluster2BCQEDKashaevAndStructuralDischargeBridge.lean` (lines 30, 176, 235), `KashaevCarrierBridge/*.lean`, `HbarCarrier/*.lean` (cite the label or `docs/audits/2026-12-06-hbar-derivative-reading-conditional.md`) | none required; the continuous-vs-discrete mismatch of `HbarDerivativeCarrier` is a follow-up (§2b) |

### `conj:hecke-monodromy-step-two`

| Consumer | Repair |
|---|---|
| `bridge-a-factorizable-action.ts:21`, `hecke-burau-cusp-elliptic-monodromy.ts:10` (`uses`) | none |
| `mass-archimedean-realisation.ts:158` (section list) | none (the new corollary lives in `meqou-geometry-and-mass/mass-endomorphism`) |
| `folio/meqou-geometry-and-mass/mass-endomorphism/mass-endomorphism.ts:124` | add `kz-sl2-hecke-monodromy-classical-shadow` after `drinfeld-kohno-theorem` |
| prose links: `vertex-operator-dictionary.md`, `reeb-complement-cocentre-descent-intro.md` (“the $q$-deformed branch-point monodromy”), `bridge-a-factorizable-action.md`, `mass-theory/lie-transfer-integrated.md` | none; the link text still describes the conjecture |
| `mass-theory/kz-flat-every-n.ts` author notes (lines 11–12) | none |
| `folio/meqou-foundations/foreshadows.json` (1126, 1130, 2175, 2179) | regenerate if generated |
| `definition-index.md:2338` | regenerate (title changes) |
| Lean docstrings `ColourCubicDiscriminantReal.lean:7`, `KZPullbackTrivialHolonomy.lean:9` | optional: point at `prop:colour-cubic-branch-monodromy` once it exists |
| probes `colour_cubic_braid_monodromy_probe.py:632`, `kz_pullback_monodromy_exact_probe.py:221`, `colour_cubic_abelian_twist_holonomy_probe.py:194` (`set_content_block`) and their witnesses | none now; retargeting changes a witness field and needs the producers re-run, so it waits |
| `docs/coordination/owner-rulings.md:1615`, `docs/coordination/2026-11-20-session-review.json`, `computations/audits/stale-probe-audit.witness.json`, `lean-ref-resolution-audit.witness.json` | none (records) |

## Open pull requests touching the same files

See the PR body for the measured result (all open PRs' file lists were scanned for
the three block stems and the Lean modules they name).

## What the owner decides

1. **Apply the three splits as proposed** (new blocks + narrowed conjectures), in one
   math PR; it needs the Lean for 2a and 3a, or `provedIn` fallbacks with beans.
2. **Apply only 2a/2b and 3a/3b**, where the mathematics is already proved in Lean
   upstream; leave block 1 until a Lean proof of the two $8 \times 8$ determinant
   identities or a verified locator exists.
3. **Do nothing.** The three conjectures stay as they are; result-completeness keeps
   reporting them as S blocks.

Recommendation (judgement): 2, then 1 once the Rolfsen locator is checked. 2a and 3a
are short corollaries of results already proved sorry-free in this corpus.
