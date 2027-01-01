Let $\tau$, $\ell$, $\nu_\tau$ and $\bar\nu_\ell$ be the words of the leptonic decay
$\tau^- \to \nu_\tau + \ell^- + \bar\nu_\ell$, and let $\mathfrak{S}_q$ be the categorical
action ([categorical action](#meqou-foundations:def:categorical-action)), taken as an observable: a class
function, $\mathfrak{S}_q(xy) = \mathfrak{S}_q(yx)$. The :defterm[$\tau$-decay $\mathcal{Q}_q$-value]{#tau-decay-q-value} is

$$
  \mathcal{Q}_q(\tau)
  =
  \mathfrak{S}_q(\tau) - \mathfrak{S}_q(\ell) - \mathfrak{S}_q(\nu_\tau) - \mathfrak{S}_q(\bar\nu_\ell),
$$

by the same rule as the $\beta$-decay value ([$\mathcal{Q}_q$-value](#def:Q-value-transition)).
Classical energy conservation is not assumed; it is the $q = 1$ limit.

**The intermediate $W^{-*}$.** No word is assigned to $W^{-*}$. It enters only as a
:refterm[virtual subword]{#meqou-foundations:virtual-subword}: a loop $y\,\tau\,y^{-1}$ around the parent. Since
$\mathfrak{S}_q$ is a class function, $\mathfrak{S}_q(y\,\tau\,y^{-1}) = \mathfrak{S}_q(\tau)$, so
the loop does not change $\mathcal{Q}_q(\tau)$. It carries no propagator and no energy of its own.

**Neutrinos.** The neutrinos are unknots with $\mathfrak{S}_q = 0$, so
$\mathcal{Q}_q(\tau) = \mathfrak{S}_q(\tau) - \mathfrak{S}_q(\ell)$.

**Gröbner–Shirshov reading.** A virtual pair is zero added in a particular way. In $H_n(q)$
the rewriting rules are $\sigma^{-1} \to \sigma - h$ and $\sigma\sigma \to 1 + h\sigma$, with
$h = q - q^{-1}$. Insert $\sigma\sigma^{-1}$ between $u$ and $v$. The first rule gives
$u\sigma\sigma v - h\,u\sigma v$, and the second gives $uv + h\,u\sigma v$. The pieces
$+h\,u\sigma v$ and $-h\,u\sigma v$ sit in two different terms of the reduction and cancel,
leaving the reduced element $uv$ in $H_n(q)$.
