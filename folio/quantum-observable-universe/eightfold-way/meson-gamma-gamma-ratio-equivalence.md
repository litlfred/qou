*Let $K$ be a commutative ring, $q \in K$, $h = q - q^{-1}$ and $z_D = q^3/(q^2 + 1)$, and let the convention-D pair mass be $S_{ab} = \mu_a z_D + \mu_b(z_D - h)$ for strand scales $\mu_u, \mu_d, \mu_s, r \in K$.*

1. *The kaon $K^+$ and the pion $\pi^+$ have the same meson word* (`kaon_pion_share_word`).
2. *If $z_D - h$ is a unit, then $S_{us} = r\,S_{ud}$ if and only if $\mu_s = r\mu_d + (r - 1)\mu_u z_D (z_D - h)^{-1}$* (`pair_ratio_iff`).
3. *At $q = 1$, if $2$ is a unit, then $S_{us} = r\,S_{ud}$ if and only if $\mu_s = r\mu_d + (r - 1)\mu_u$* (`pair_ratio_iff_at_one`).
4. *At $q = 1$, if $2$ is a unit and $\mu_u = \mu_d$, then $S_{ds} = r\,S_{dd}$ if and only if $\mu_s = (2r - 1)\mu_d$* (`isospin_strange_ratio_at_one`).

The meson of [the categorical meson definition](#def:categorical-meson) is the $\gamma\gamma$-selected Hopf word, and the kaon and pion differ only in the generation of the antiquark. So no functional of the word alone separates them, and the ratio has to come from the strand scales. Item 2 shows that any target ratio $r$, including $r = [3]_q[4]_q$, holds exactly when $\mu_s$ is a fixed function of $\mu_u$ and $\mu_d$. Item 4 has the same shape as the Gell-Mann–Oakes–Renner condition of [the strange-ratio proposition](#prop:strange-ratio-from-kaon-pion-core). For $r = [3][4]$ at $q = 1$ it reads $\mu_s = 23\,\mu_d$, and [the strange-to-down proposition](#prop:strange-down-ratio-no-word) shows that no two braid words have trace masses in the ratio $23$.

> **Scope.** This is an equivalence, not a derivation: $[3]_q[4]_q$ follows only from an independent value of $\mu_s$, and the quark scales are open inputs of the corpus. The pair mass $S_{ab}$ is a definition, and nothing here excludes a different mass functional. The $(3, 4)$ reading is the named choice :refterm[N40]{#named-choice-n40}, and the measured $m_K^2/m_\pi^2$ is only a comparator.
