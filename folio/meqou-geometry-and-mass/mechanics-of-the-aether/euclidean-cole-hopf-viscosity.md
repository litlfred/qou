*Let $K$ be a commutative ring in which $2$ is a unit, and $\mu \in K$. Let $\rho$ and $u$ have formal derivatives $\rho_x, \rho_{xx}, \rho_{xxx}, u_x, u_{xx}$ at a point where $\rho$ is a unit, let their time derivatives be given by*
$$
  \rho_t = -(\rho u)_x, \qquad u_t + u\,u_x = -2\mu^2\,\partial_x\!\left(\frac{(\sqrt\rho)_{xx}}{\sqrt\rho}\right),
$$
*and put $w = u - \mu\,\rho_x/\rho$. Then*
$$
  w_t + w\,w_x = \mu\,w_{xx}, \qquad \rho_t + (\rho w)_x = -\mu\,\rho_{xx} .
$$
*Here $\partial_x\bigl((\sqrt\rho)_{xx}/\sqrt\rho\bigr)$ stands for the rational expression $\dfrac{\rho_{xxx}}{2\rho} - \dfrac{\rho_x\rho_{xx}}{\rho^2} + \dfrac{\rho_x^3}{2\rho^3}$, and $w_t$, $w_x$, $w_{xx}$ for the expressions that the chain rule gives.*

So in one space dimension an inviscid fluid with this pressure becomes the viscous Burgers equation after a shift by the osmotic velocity $\mu\,\partial_x\log\rho$. This is the Cole–Hopf relation read as a statement on Markovian diffusions \cite{garbaczewski-kondrat-olkiewicz1997}. If the coefficient $2\mu^2$ is $\tfrac12\hbar_q^2$, then $\mu = \hbar_q/2$ up to sign, the value of [the viscosity remark](#rem:q-navier-stokes-viscosity).

The sign matters. The right side has the sign opposite to that of the [Madelung equations](#rem:madelung-fluid) of a Schrödinger flow. With a shift $w = u - \lambda\rho_x/\rho$ the computation needs $\lambda^2$ to equal $\mu^2$ for the sign above and $-\mu^2$ for the Madelung sign, and for $\mu \ne 0$ the second has no solution in an ordered field. So this identity supports the coefficient, and does not derive a viscosity from the real-time equation.
