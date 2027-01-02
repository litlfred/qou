The $Q$-value for any $\beta^-$ decay $\mathcal{N}(Z, N) \to \mathcal{N}(Z\!+\!1, N\!-\!1)$ is computed by the following algorithm. The inputs are the :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} $q$ and the nucleon counts $(Z, N)$. Apart from the observed magic-number set of conjecture (C1), no external nuclear physics data is used.

**Facts used by the algorithm**

(P2), (P3) and (P5) are direct computations; (P1), (P4) and (P6) are stated here without proof. The algorithm rests on the [spectral decomposition of the $Q$-value](#meqou-standard-model:cor:spectral-decomposition-qvalue).

**(P1)** The Gröbner--Shirshov reduction of the nuclear braid has zero Yang–Baxter steps and zero far-commutativity steps. This is verified for $A \leq 6$; the inductive step for all $A$ is the chain argument of the [spectral decomposition proof](#meqou-standard-model:cor:spectral-decomposition-qvalue). Therefore the per-generator transfer matrix chain is the exact Gröbner--Shirshov normal form.

**(P2)** The transfer matrix at each generator $\sigma_i$ is $T(c, d) = \bigl(\begin{smallmatrix} c(q-q^{-1})+d & c \\ c & d \end{smallmatrix}\bigr)$. The crossing coefficient $(c, d)$ is determined by the nucleon pair type (pp, nn, or mix).

**(P3)** The torus knots $T_{2,n}$ for $n = 3, 5, 7, 9$ each reduce to $c_n \sigma + d_n$ in $H_2(q)$ via the Chebyshev recurrence. These are exact polynomials in $q$.

**(P4)** Shell closures occur when the word-length histogram is palindromic. This is the Poincaré polynomial of $S_{n_s}$.

**(P5)** The [$q$-factorial inequality](#meqou-standard-model:prop:skein-finiteness-bound) $[n_s - 1]_q! > [2]_q^{n_s - 1}$ first holds at $n_s = 5$.

**(P6)** $T_{2,9} \cdot T_{2,9}^{-1} = \mathbf{1}$ (verified). Conjugation by $T_{2,9}$ preserves chirality. All same-sign crossings commute with the crossing reversal involution.

**Conjectured (used but not yet proven)**

**(C1)** The magic numbers $\{2, 8, 20, 28, 50, 82, 126\}$ emerge from the palindromic closure pattern. This is currently observed but not derived in closed form from $q$.

**(C2)** The dominant binding operator for a shell of size $n_s$ is the largest $T_{2,n}$ with $n \leq n_s$.

**(C3)** Inner shell dressing by $T_{2,9}$ conjugation cancels in the $Q$-value. The inner shells are the same in parent and daughter.

**Algorithm**

**Input:** $(Z, N)$ with $N \geq 1$. The parent has at least one neutron to convert.

**Output:** $Q(Z, N)$ in MeV.

**Step 0: Magic number table**

$$
  \mathcal{M} = \{0, 2, 8, 20, 28, 50, 82, 126\}
$$

For nucleon count $X$, define:
- $m_{\leq}(X) = \max\{m \in \mathcal{M} : m \leq X\}$. This is the largest magic number $\leq X$.
- $m_{<}(X) = \max\{m \in \mathcal{M} : m < X\}$. This is the largest magic number strictly below $X$.
- $n_{\mathrm{out}}(X) = X - m_{\leq}(X)$. This is the nucleon count in the outermost open shell. It is zero if $X$ is magic.
- For magic $X$, $n_{\mathrm{shell}}(X) = m_{\leq}(X) - m_{<}(X) = X - m_{<}(X)$. This is the size of the shell that closes at $X$; it is used only when $n_{\mathrm{out}}(X) = 0$.

**Special case:** If $X \in \mathcal{M}$ (magic), then $n_{\mathrm{out}}(X) = 0$ and the outermost shell is closed. The relevant shell size for the closure is $n_{\mathrm{shell}}(X)$.

**Step 1: Outer shell occupancies**

Compute for parent and daughter:

$$
  n_p^{\mathrm{par}} = n_{\mathrm{out}}(Z), \qquad
  n_n^{\mathrm{par}} = n_{\mathrm{out}}(N)
$$

$$
  n_p^{\mathrm{dau}} = n_{\mathrm{out}}(Z + 1), \qquad
  n_n^{\mathrm{dau}} = n_{\mathrm{out}}(N - 1)
$$

If any of these are zero (magic closure), the corresponding shell is closed. The shell size is $n_{\mathrm{shell}}(X)$ instead.

**Step 2: Torus knot traces**

For each outer shell occupancy $n_{\mathrm{out}}$, compute the Markov trace of $T_{2,n_{\mathrm{out}}} = \sigma^{n_{\mathrm{out}}}$ in $H_2(q)$, with $\mathrm{tr}(\mathbf{1}) = 1$ and the canonical Markov parameter $\mathrm{tr}(\sigma) = z = q^3/(q^2+1)$ of the [corollary](#meqou-standard-model:cor:spectral-decomposition-qvalue):

$$
  \tau(n) = \mathrm{tr}_{\mathrm{Markov}}(\sigma^n, 2)
$$

If $n = 0$ (magic closure), use $\tau(n_{\mathrm{shell}})$ instead. This is the trace of the full closed shell.

The traces are computed from the Chebyshev recurrence. No numerical reduction is needed.

**Step 3: Bare Skein polynomial ratio**

Compute the Level 0 transfer matrix Skein polynomials $P_{\mathrm{par}}(q)$ and $P_{\mathrm{dau}}(q)$ at the same $z = q^3/(q^2+1)$. Use the naive ordering $[\underbrace{p \cdots p}_{Z} \underbrace{n \cdots n}_{N}]$ with bare crossing coefficients:

$$
  \text{pp}: (c, d) = (1, 0), \qquad
  \text{nn}: (c, d) = (1, -(q - q^{-1})), \qquad
  \text{mix}: (c, d) = (1, -\tfrac{1}{2}(q - q^{-1}))
$$

The bare ratio in $\log_q$:

$$
  R_{\mathrm{bare}} = \log_q(P_{\mathrm{dau}} / P_{\mathrm{par}})
$$

**Step 4: Outer shell correction**

The bare computation does not account for the torus knot binding within shells. The correction is:

$$
  \Delta_{\mathrm{shell}}
  = 
  \underbrace{
    \log_q \tau(n_p^{\mathrm{dau}})
    - \log_q \tau(n_p^{\mathrm{par}})
  }_{\text{proton shell change}}
  + 
  \underbrace{
    \log_q \tau(n_n^{\mathrm{dau}})
    - \log_q \tau(n_n^{\mathrm{par}})
  }_{\text{neutron shell change}}
$$

This captures two effects. First, the shell closure gain. When $n^{\mathrm{dau}}$ hits a magic number, $\tau(n_{\mathrm{shell}}) > \tau(n^{\mathrm{par}})$. Therefore $\Delta > 0$: in this reading the daughter is more bound. Second, the shell opening cost. When the parent has a magic closure that the daughter breaks, $\Delta < 0$. How either sign moves $Q$ depends on the sign of $R_{\mathrm{bare}} + \Delta_{T_{3,5}}$ in Step 7; in the ${}^{60}$Co example below, $\Delta > 0$ raises $Q$.

**Step 5: Weak vertex**

The $T_{3,5}$ weak vertex contributes $\log_q$ of its Markov trace $\mathcal{W}(q) = \mathrm{tr}_{\mathrm{Markov}}((\sigma_1\sigma_2)^5)$ in $H_3(q)$ ([hadron half-life verification](#ex:hadron-half-life-verification)); at $q_0$, $\mathcal{W}(q_0) \approx 1.1875$, so

$$
  \Delta_{T_{3,5}} = \log_q \mathcal{W}(q) \approx +1.647 .
$$

**Step 6: Inner shell dressing**

The inner closed shells are shared between parent and daughter. They are conjugated by $T_{2,9}$:

$$
  \Delta_{\mathrm{inner}} = 0
  \qquad\text{(cancels: same shells on both sides)}
$$

This uses conjecture (C3).

**Step 7: $Q$-value**

$$
  \boxed{
    Q(Z, N)
    = 
    \bigl|
      R_{\mathrm{bare}}
      + \Delta_{\mathrm{shell}}
      + \Delta_{T_{3,5}}
    \bigr|
     \times 
    \hbar_q \cdot \frac{m_e}{3}
  }
$$

Here $\hbar_q = 1 - q^{-1}$ and $m_e/3 = E_\times \mu_\times$, with $E_{\times} = \frac{1}{2}(q - q^{-1})$ and the crossing-count unit $\mu_\times = m_e/(3E_\times)$ (not the half-life unit $\mu_0 = E_0$). This is the normalisation of the tabulated bare $Q$-values ([Table A.3](#meqou-annexes:tbl:master-atlas-decays)).

**Worked example: ${}^{60}\mathrm{Co}$ ($Z = 27, N = 33$)**

**Step 0:**
- $m_{\leq}(27) = 20$, $m_{\leq}(33) = 28$
- $m_{\leq}(28) = 28$, $m_{\leq}(32) = 28$

**Step 1:**
- $n_p^{\mathrm{par}} = 27 - 20 = 7$ (open, in the shell from $20$ to $28$)
- $n_n^{\mathrm{par}} = 33 - 28 = 5$ (open, in the shell from $28$ to $50$)
- $n_p^{\mathrm{dau}} = 28 - 28 = 0$ (magic)
  Use $n_{\mathrm{shell}}(28) = 28 - 20 = 8$.
- $n_n^{\mathrm{dau}} = 32 - 28 = 4$ (open)

**Step 2:**
- $\tau(7) = \mathrm{tr}(T_{2,7}) \approx 1.443$, $\log_q = +3.52$
- $\tau(5) = \mathrm{tr}(T_{2,5}) \approx 1.121$, $\log_q = +1.10$
- $\tau(8) = \mathrm{tr}(T_{2,8}) \approx 1.842$, $\log_q = +5.85$ (for the closed proton shell)
- $\tau(4) = \mathrm{tr}(T_{2,4}) \approx 1.305$, $\log_q = +2.55$

**Step 3:**
$R_{\mathrm{bare}} = +5.068$ (the bare $Q$-value of [Table A.3](#meqou-annexes:tbl:master-atlas-decays) is $|R_{\mathrm{bare}}|\,\hbar_q m_e/3 \approx 0.0855$ MeV)

**Step 4:**

$$
  \Delta_{\mathrm{shell}}
  = (\log_q \tau(8) - \log_q \tau(7))
  + (\log_q \tau(4) - \log_q \tau(5))
  = (5.85 - 3.52) + (2.55 - 1.10)
  \approx 2.34 + 1.46 = +3.79
$$

**Step 5:**
$\Delta_{T_{3,5}} = +1.65$

**Step 7:**

$$
  Q = |{5.068 + 3.79 + 1.65}|
  \times 0.0991 \times 0.1703
  \approx 10.51 \times 0.01688
  \approx 0.177 \text{ MeV}
$$

The measured ground-state $Q$-value is $\mathcal{Q}_{\mathrm{exp}} = 2.8228$ MeV \cite{ame2020tables}, so the error is $-94\%$. (The value $0.318$ MeV sometimes quoted is the endpoint of the dominant $\beta^-$ branch to an excited level of ${}^{60}$Ni, not the $Q$-value.)

**Coverage.** The algorithm produces a definite number from $q$ and the observed magic numbers for any $(Z, N)$. Where the converting neutron leaves a completely filled shell (parent $N$ magic, as for ${}^{14}$C and ${}^{137}$Cs), the fourth case of the [corollary](#meqou-standard-model:cor:spectral-decomposition-qvalue) is degenerate, so the number there is not backed by the corollary. The $-94\%$ error for ${}^{60}$Co shows that the shell correction (Step 4) and the bare term do not capture the structure. The conjectures (C1)–(C3) require verification. The magic number derivation (C1) from $q$ remains the key open problem.
