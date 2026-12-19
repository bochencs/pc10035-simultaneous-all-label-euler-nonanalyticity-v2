# Every Euler particle at the scale of a divergent Dini sum

A further mathematical draft for PC-10035. 19 December 2026 UTC.

## 1. Statement

Take a bounded connected planar vessel $\Omega$ with real analytic boundary, prescribed circulations around its inner walls, a ball $B$ with closure inside the vessel and a real constant $c$. We consider unforced incompressible Euler flow with impermeable walls. Write $X_f(t,x)$ for the particle motion with initial curl $f$ and the given circulations, and
$$
                   P_n(f;x)=\partial_t^n X_f(0,x)/n!.
$$

Let $\omega$ be nondecreasing, subadditive and strictly positive for positive arguments, with $\omega(0)=0$ and $\omega\le1$. Assume
$$
            H(n)=1+\sum_{k=1}^n\omega(e^{-k})\longrightarrow\infty .
$$
For a continuous modulus at zero this is precisely divergence of the Dini integral there. We allow also $\omega(r)=1$ for $r>0$.

**Theorem.** There exists a bounded real $g$ supported in $B$, with integral zero and zero vector first moment, such that
$$
 \|g\|_\infty+\sup_{x\ne y}\frac{|g(x)-g(y)|}{\omega(|x-y|)}\le1 ,
 \qquad
 \inf_{x\in\overline\Omega}\limsup_{n\to\infty}
           \frac{|P_n(c+g;x)|^{1/n}}{H(n)}>0 .                      \tag{1}
$$
If $\omega$ tends to zero, the curl is continuous, yet the time Taylor radius at zero vanishes **at every particle**. The same curl works for all labels including the wall. For constant $\omega$ on the positive axis this gives another route to the bounded-data conclusion of the [disk proof](PROOF.md) and its [vessel extension](VESSELS.md).

The rate $H(n)$ and the critical modulus question come from Zhang and Cui. Their [pinned theorem](https://github.com/DelicateNorman/euler-interior-jets/blob/a5601c2cb0e14d2f988a5be512ec4aac9e66a361/critical/result.md) reports a general disk upper estimate and a lower estimate at any prescribed **countable** set of interior points, with constants allowed to depend on the point. We use neither estimate in the proof. Our [comparison](SOURCES.md) records the earlier work, including their [two-probe mechanism](https://github.com/OpenRSI-Foundation/physics-commons/issues/3443). Several local calculations adapt the [companion annulus proof](https://github.com/bochencs/pc90403-2d-euler-far-field-annulus-growth/blob/be9c155a2975a2f4843056ba23d66bef53bb5143/PROOF.md), which treats every sufficiently large order on one annulus for an inverse logarithm. Here only a subsequence of adjacent order pairs is used. Neither that every-order conclusion nor the patch continuation of the disk proof is assumed.

There are three main issues. The modulus need not be slowly varying, even on a logarithmic scale. A finite backward recursion and a variable choice of radii find arbitrarily long usable blocks without losing a fixed fraction of the Dini sum. Next, a telescope in the smooth main layers removes the unknown background on the scale of the last quadrupole. We work before the first degenerate spatial projection. Finally we tune the direction of one probe pair to the current strain. No symmetry of the old flow is required. We control first moments of whole nested groups in physical coordinates to justify the telescope and the probe response. Two successive orders separate the conjugate responses even at a wall.

### Geometry and reduction

Here are the precise inputs from the disk and vessel notes. With circulations fixed the velocity for curl $c+f$ is a fixed analytic field plus a linear integral against the transported excess $f$. With $Z,W$ independent complex coordinates equal to $x_1+i x_2,x_1-i x_2$ at a real point, the plus component of the unit-source kernel is
$$
       K^+(X,Y)=\frac{i}{2\pi(W_X-W_Y)}+R^+(X,Y).
$$
Call the first term direct. The minus component is the conjugate at real coordinates. The regular parts are jointly analytic on a neighborhood of the closed observation vessel times any compact interior source set. For each $x\in\overline\Omega$ there is some $p\in B$, distinct from $x$, with
$$
                    D(x,p)=\partial_{W_Y}^2 K^+(x,p)\ne0 .
$$
These facts are proved in §§1–2 of the vessel note using the Dirichlet Green function and harmonic measures. For the nonvanishing assertion the interior pole suffices away from the wall. On the wall vanishing of this pure second derivative on an open source ball would make the real tangential component affine in the source by harmonicity, contrary to divergence of the Poisson kernel seen from an interior tangent disk. Thus finitely many closed observation sets $E$ cover $\overline\Omega$, each with its own distinct $p\in B$ such that
$$
           \operatorname{dist}(p,E)>0,\qquad \inf_{x\in E}|D(x,p)|>0.      \tag{2}
$$
We also use the finite-jet approximation fact of §1 in each note. Under uniformly bounded $L^1$ approximation of the curl with circulations fixed, every fixed $P_n$ converges uniformly on $\overline\Omega$. The bound on the approximating curls here is in $L^\infty$. The proof identifying genuine time derivatives of the Yudovich trajectories uses determinant and pulled-back curl identities, averaged periods and elliptic estimates at each finite order.

It suffices to prove a finite stage. Fix $p,E$ as in (2), smooth compactly supported interior excess $f_0$ zero in a neighborhood of $p$, and $0<\varepsilon\le1$. In an arbitrarily small prescribed punctured ball around $p$ we will construct a smooth compactly supported $f_1$ of zero integral and zero first moment, with the norm in (1) at most $C\varepsilon$, such that for arbitrarily large $n$
$$
 \min_{x\in E}\max_{k=n,n+1}
 \frac{|P_k(c+f_0+f_1;x)|^{1/k}}{H(k)} > c_1\varepsilon .                 \tag{3}
$$
The positive constants $C,c_1$ are common to all stages. The threshold on the order may depend on every fixed stage datum. We return to assembly at the end.


## 2. Finite weights and radii

Fix a sufficiently large integer $L$ independent of the stage data. Put
$$
 d_i=\omega(e^{-2Li}),\qquad
 a_i=\sup\{0<z\le1:z\le\omega(e^{-Li}z)\}\qquad(i\ge1).
$$
The sets are nonempty. Indeed $\omega(r)/r$ tends to infinity as $r$ decreases to zero, since a bounded subsequence would by subadditivity give a Lipschitz bound on $\omega$ at zero and a finite Dini sum. The $a_i$ are nonincreasing. Whenever $d_i\ge e^{-Li}$, $d_i$ itself belongs to the defining set. Hence $d_i\le a_i+e^{-Li}$ and $\sum a_i=\infty$. For each $0<b\le a_i$ one has
$$
                          \omega(e^{-Li} b)\ge b/2 .
$$
For $b<a_i$ take a member $z>b$ of the set and use $\omega(e^{-Li}z)\le\lceil z/b\rceil \omega(e^{-Li}b)$. At the supremum use monotonicity and approximation from below.

Let $\mathcal G=\{i:a_i\ge i^{-2}\}$. Its complement carries a finite sum. Fix $J$ sufficiently large and a large integer $K$ specified later. For each candidate endpoint $m\in\mathcal G$, $m\ge J$, form a finite block by
$$
 \begin{aligned}
 T_m(m)&=K a_m,\qquad b_m=a_m,\\
 b_i&=\min(a_i,T_{i+1}(m)/K),\qquad
 T_i(m)=T_{i+1}(m)+b_i\qquad (J\le i<m).
 \end{aligned}                                                        \tag{4}
$$
Take $m$ running through the strict records of $T_J(m)$ among these candidates.

The records have unbounded values. Otherwise $U_i=\sup_{m\in\mathcal G,\,m\ge i}T_i(m)$ is finite and satisfies
$$
 U_i\ge U_{i+1}+\min(a_i,U_{i+1}/K),\qquad U_k\ge K a_k\quad(k\in\mathcal G).
$$
Summation would bound the divergent sum over good $k=i+1$. At a record $m$ one has $T_k(m)\ge K a_k$ for every $k\in\mathcal G$, $J\le k\le m$, since the earlier recursion from $k$ to $J$ is increasing in its input. Thus $b_{k-1}\ge a_k$ for such $k>J$. Write $F_j=\sum_{i=J}^j b_i$ using this **same** block for every prefix. We have
$$
 \begin{gathered}
 F_m\longrightarrow\infty,\qquad F_m\sim\sum_{i=J}^m a_i,\qquad
 b_i\ge b_{i+1},\\
 b_i\le b_m+K^{-1}\sum_{k=i+1}^{m-1}b_k\qquad(i<m).
 \end{gathered}                                                        \tag{5}
$$
Monotonicity follows because both entries in the minimum in (4) are nonincreasing with the index. We make no lower bound on the ratio $b_{i+1}/b_i$.


Choose the physical radii and the test order by
$$
 R_i=e^{-Li}b_i,\qquad n=\left\lceil A F_m/b_m\right\rceil
$$
with $A$ a sufficiently large fixed constant. These choices give
$$
 \begin{aligned}
 &R_i/R_j\le e^{-L(i-j)}\quad(i>j),\qquad R_m\ge m^{-2}e^{-Lm},\\
 &\sum_{j<i} b_j R_i/R_j+\sum_{j>i} b_j R_j/R_i\le C e^{-L} b_i,\\
 &A(m-J+1)\le n\le C_A m^3,\qquad H(n+1)\le C_{L,A} F_m .
 \end{aligned}                                                        \tag{6}
$$
Indeed the first sum on the second line is an exact geometric sum times $b_i$. For the last estimate group the terms in $H$ in intervals of length $2L$. Through $m$ the sum of the $d_i$ is bounded by $F_m$ plus a fixed additive constant, using the record estimate. Past $m$ use $d_i\le a_m+e^{-Li}$ and $n a_m\le A F_m+1$. Each fixed additive constant is absorbed for large $m$.

## 3. The strain and smooth reference functions

We recall the notation of §2 of the disk proof. On a real planar argument use the column $(z,\bar z)$. For a real angular function $g_0$ let $S(M)$ have diagonal zero and entries
$$
 \begin{aligned}
 S_{12}(M)&=-\frac i4\int
       \frac{g_0(\phi)\,d\phi}{(M_{21}e^{i\phi}+M_{22}e^{-i\phi})^2},\\
 S_{21}(M)&=\frac i4\int
       \frac{g_0(\phi)\,d\phi}{(M_{11}e^{i\phi}+M_{12}e^{-i\phi})^2}.
 \end{aligned}
$$
Integrate over one full circle. There is a smooth $g_0$ of period $\pi$, invariant under $\phi\mapsto\pi/2-\phi$, such that
$$
     M'=G M,\qquad G(u)=\int_0^1 S(M(vu))\,dv,\qquad M(0)=I             \tag{7}
$$
has an analytic solution on a neighborhood of $|u|\le T$ for some $T>0$. Both diagonal entries stay nonzero. The ratios $p_M=M_{12}/M_{11}$ and $q_M=M_{21}/M_{22}$ have modulus below one except for
$$
                       p_M(iT)=i,\qquad q_M(-iT)=-i.
$$
Both contacts have positive outward radial derivative of the modulus and strictly negative angular second derivative. Their only real null direction up to sign is $e=e^{-i\pi/4}$, omitted by the support of $g_0$. The projections of all unit directions on this support and of $ie$ stay separated from zero in both coordinates.


To obtain this choice take the finite angular measure from §2 of the disk proof and mollify its atoms in the angle with a sufficiently small smooth even mollifier. The angular integrals and all fixed derivatives converge uniformly on a neighborhood of the compact matrix path because the support projections are separated. Gronwall along the radii of a slightly enlarged disk in (7) and Cauchy estimates give the corresponding stability for $M$. The symmetries keep the angular critical points on the imaginary axis and the row ratios purely imaginary there. The nondegenerate contacts persist with a slightly changed $T$. Uniqueness of each contact follows by strictness off small contact neighborhoods and the derivative bounds within them. This proves the stated smooth variant.

Choose a real smooth radial factor $h_0$ with compact support in $1<r<2$ and
$$
                   \int h_0(r)r\,dr=0,\qquad \int h_0(r)\,dr/r=\pi/2 .
$$
Two radial bumps at different radii suffice. The main reference density $\mu(y)=h_0(|y|)g_0(\arg y)$ has mass and first moment zero. Under a linear trajectory $M$ the derivative of its direct velocity at the origin is exactly $S(M)$ by differentiating the kernel in §1, integrating against the original labels. The physical density on layer $i$ is $\varepsilon b_i\mu((y-p)/R_i)$.

Use label charts on a fixed smooth neighborhood of the reference support, compact in $0<|y|<3$ and still with both projections separated. Several components are allowed. Fix also a small ball of labels about $c_*=b\,i e$ with $b>0$ sufficiently small, missing the origin. All its projections stay separated from zero and from those of the main chart. This is possible first for the center and then for the ball by the bounds above. On the last layer alone the ball will contain our two small probes at points $c_*\pm d e_m/2$, where $d>0$ is fixed small and $e_m$ is a unit complex number tending to $e$. For now all these test labels are passive. By making $L$ large, different layers have separated projections on the scale of the larger radius. This holds with fixed margins for all $M(vu)$, $0\le v\le1$, $|u|\le T$ and all the indicated charts, and persists for nearby normalized motions. Fix such an $L$. Constants below can depend on this choice.

## 4. A smooth local estimate

We give the finite regularity version of the Cauchy integral estimate used below. It avoids any analyticity requirement on the angular and radial densities.

On a fixed smooth chart in the real label plane write
$$
      \mathcal C_Y a(x)=\int\frac{a(y)\,dy}{Y(x)-Y(y)},\qquad
      Y(x)=A x+v(x),
$$
where $A$ maps the real plane linearly into $\mathbb C$ with larger singular value comparable to one and smaller singular value at least $\delta>0$. Assume $\delta\le1$. The smooth density $a$ is supported in a compact interior set of the chart. Translations of $Y$ do not matter. For each fixed integer $s\ge6$ and $\|v\|_{H^s}\le c_s\delta$ with a sufficiently small $c_s$, the map is analytic in $Y$ with
$$
 \|D^k\mathcal C_Y[a]\|_{(H^s)^k\to H^s}
          \le C_{s,k}\delta^{-1-k}\|a\|_{H^{s-1}}.                    \tag{8}
$$
For $k=0$ this denotes the output norm. A second estimate, with no power of $\delta^{-1}$, holds for each prescribed finite output order and finite number of derivatives at the cost of finitely many extra spatial derivatives of the smooth inputs, provided the perturbation is small in $C^2$ and small compared with $\delta$ in $C^1$.


For (8) extend $v$ to a slightly larger ball and then with compact support using a bounded extension operator. The extended $Y$ is a diffeomorphism onto $\mathbb C$ as a real plane. Up to a constant of fixed modulus and sign determined by the orientation,
$$
        (Y_{x_2}\partial_1-Y_{x_1}\partial_2)\mathcal C_Ya
                      =\mathrm{const}\, a
$$
by the planar Cauchy fundamental solution and change of variables. The symbol of the linear part has modulus at least $\delta|\xi|$. Fourier estimation of the gradient in $H^{s-1}$ absorbs the coefficient error using the algebra property and $\|v\|_{H^s}\le c_s\delta$. This may first be done for smooth maps, with square-integrable gradient at infinity, and then by approximation. Absolute integration controls the undifferentiated local norm. A geometric series in $Y$ and the local bound in $H^s$ give analyticity there, for instance by integrating on small complex parameter circles and bounding the coefficients with the same estimate. Cauchy estimates on a slightly smaller ball give (8).

For the second estimate set $y=x+r(\cos\phi,\sin\phi)$. The area factor cancels the radial factor from the denominator. The remaining divided difference
$$
        D(\phi)=\frac{Y(x+r(\cos\phi,\sin\phi))-Y(x)}r
$$
extends smoothly to $r=0$. Derivatives in the base point and in the map give angular integrals of smooth numerators divided by positive integer powers of $D$. The polar radius runs over a bounded interval. When $D$ can be small, $|D'|$ is bounded below by the larger singular value bound and the small $C^1$ error. On a bounded collection of such intervals use smooth cutoffs and integration by parts with $(D^{1-k})'=(1-k)D' D^{-k}$ to reduce to a single power. More explicitly, rotate coordinates in domain and range so the real part of the affine projection is a multiple of $\cos\phi$ with multiplier comparable to one. Its two zeros have fixed disjoint neighborhoods where the perturbed real part is a valid coordinate $z$ and crosses zero with a fixed margin. On their complement the denominator is uniformly separated. In the new variable the imaginary part $b(z)$ has $b(0)\ne0$ by the small $C^1$ error relative to $\delta$. Subtracting the numerator at zero on a symmetric subinterval costs a bounded error. Replacing $b(z)$ by $b(0)+zb'(0)$ costs another bounded error by Taylor's formula, since both denominators have modulus at least $|z|$. The remaining integral of $1/[(1+i b'(0))z+i b(0)]$ is uniformly bounded by direct integration of the logarithm on that line segment. The endpoint moduli are comparable and the argument changes by at most $\pi$. All the differentiated numerators and cutoffs use only finitely many derivatives for each fixed output order. This proves the second estimate, including multilinear bounds in smooth variation directions.


We use only a **fixed finite** number of derivatives, with at most 700 time derivatives needed for smooth parts of the proof. One may choose the required high spatial Sobolev orders first. Consecutive uses of the smooth estimate entail finite losses, so one starts with sufficiently many extra orders. In the linear evolution estimates we first propagate spatial norms without taking time derivatives and without losing spatial order by (8). For the few successive inhomogeneous systems we choose the needed orders backwards from the last one. Once smooth spatial bounds hold, time derivatives follow by the equations and the second estimate. In particular none of these orders depends on the number of layers. This convention permits the gap constants to be chosen after all desired finite orders.

## 5. Truncated motions and their stopping radii

### 5.1. Equations on a prefix

For $\lceil m/2\rceil\le j\le m$ use the main layers $J$ through $j$. Multiply the last main layer by $\theta\in[0,1]$ when comparing consecutive prefixes. In time
$$
           u=\varepsilon F_j t,\qquad w_i=b_i/F_j,\qquad
           s_i=\sum_{k=J}^{i-1} w_k
$$
the physical source measure on layer $i$ has the form $w_i R_i^2\mu(y)\,dy$ in its reference labels, with the additional $\theta$ at $j$. The old excess and fixed velocity field carry the multiplier $(\varepsilon F_j)^{-1}$. By (5), $F_j\to\infty$ uniformly here and $\max w_i=o(1)$.

Use a fixed old label chart $X$ on the closure of the vessel with a small ball about $p$ removed. The support of $f_0$ is a compact interior subset and $E$ lies in this chart. Let $C$ be the trajectory of $p$. Write $Y_i$ for physical positions on chart $i$ and put $V_i=(Y_i-C)/R_i$. Use the same coordinates on a passive probe chart at the last layer. All equations are the Lagrangian equations obtained by integrating against the given label measures, using both complex components. On real times near zero the smooth flow is obtained by these equations. Indeed each trajectory in the resulting field transports its initial data, with the source integral already in pushforward form. The local uniqueness and complex analytic continuation used below follow from (8) on the same chart and separated kernels between charts. The old chart may use $H^6$ for the direct term near identity. Its regular terms have uniform analytic neighborhoods for the fixed compact source sets. Fixed derivatives in the spatial evaluation variable on separated sets are always estimated in a slightly smaller neighborhood.

Let $B_i$ denote the velocity gradient at $C$ of all terms except the direct terms from layers $i$ and smaller in physical size. Thus the fixed field, old field and regular parts of **all** layers are included. Put
$$
                   A_i'=B_i A_i,\qquad A_i(0)=I.
$$
One can form also $B_{j+1},A_{j+1}$ by including all the main direct terms. The gradients have trace zero by incompressibility. The affine approximation in chart $i$ is $A_i y$, using the column convention of §3.


In a small neighborhood of the affine motions from §3 the following estimates hold.

* In $V_i'$ a larger direct layer $k<i$ gives a linear term of size $O(w_k)$ and a Taylor remainder of size $O(w_k R_i/R_k)$. A smaller layer $k>i$ contributes at most $O(w_k R_k/R_i)$ including the subtraction at $C$. On its own layer the direct term is a local integral as in (8) with coefficient $w_i$, plus smooth terms of size $O(w_i)$ from subtraction at $C$ and from other separated charts of that size.
* All old and regular terms on the inner group have bounded derivatives of every required fixed order of size $O_{\rm old}(1/F_j)$, since $\sum w_k R_k^2\le C/F_j$. Their Taylor remainders in $V_i'$ are $O_{\rm old}(R_i/F_j)$. By $R_i=e^{-Li}b_i$ we choose $J$ so large that this is at most $w_i$ in all the finitely many norms used. The old equation and $C'$ have size $O_{\rm old}(1/F_j)$ by the same estimates and $\sum w_k R_k\le C/F_j$.
* The separated estimates hold for fixed derivatives in the chart variables as well. For direct terms among inner charts the moving center cancels by translation invariance. For a subtracted smooth external velocity the first difference in the evaluation variable compensates $1/R_i$. For a direct source $k<i$ the derivative in the normalized source variable brings $R_k$, which offsets its spatial differentiation on scale $R_k$. An analogous bound holds for $k>i$, including its evaluation at $C$. These assertions follow by the separated denominators and Taylor's formula.

Consequently $B_i$ is bounded. The remainder in $V_i'-B_i V_i$ excluding its local Cauchy integral is a smooth function of the evaluation position of size $O(w_i)$ by (6). Constants here may be fixed independently of the old data after choosing $J$ and taking $m$ large. For absolute motion estimates at the old chart we allow constants depending on the fixed data. The quantities $C$ and $X$ stay within $O_{\rm old}(1/F_j)$ of their initial values.

### 5.2. Estimates before contact

For either projection of $A_i$ write its gap as one minus the modulus of the off-diagonal to diagonal ratio in its row. Let $\delta_i(u)$ be the smaller gap. With the diagonal entries bounded away from zero, these gaps control the smaller singular values in (8) up to fixed factors. We first work on disks where
$$
 \delta_i(u)\ge K_* w_i,\qquad
 \int_{\text{any radius}}\frac{w_i}{\delta_i(u)^2}\,|du|\le C_* .       \tag{9}
$$
Here $K_*$ may be chosen sufficiently large, while $C_*$ is a fixed constant given by the radial transversality in §3. These provisional conditions and the closeness to the separated regime will be verified below.


For any of the preselected Sobolev orders $s$ we have
$$
                 \|V_i-A_i y\|_{H^s}\le C_s w_i .                     \tag{10}
$$
In fact at the exact affine map the smooth estimate of §4 bounds the local term by $C_s w_i$ with no gap loss. For its difference from the actual local term use (8) with Lipschitz factor $C_s w_i/\delta_i^2$. All other errors just listed are $O_s(w_i)$ besides the bounded linear part. Gronwall on a radius gives (10) as long as the perturbation stays in the ball of (8). Choose $K_*$ so large that this conclusion lies in half that ball. This closes the spatial estimates simultaneously. On a passive chart the local term is absent. A fixed finite number of time derivatives in (10) follows by induction using the smooth estimate with finite loss, since the separated coefficients depend on the prior derivatives of the charts only. Here and below assertions about estimates in high orders mean all the finitely many orders needed in the application. High orders of the old chart in the spatial label are unnecessary, since its influence on the inner group is always a separated integral. Its time derivatives in $H^6$ follow directly from the local analytic equation near identity.

On the reference problem $\theta=1$, for $J\le i\le j$,
$$
           B_{i+1}-B_i=w_i(S(A_i)+O(w_i)).
$$
This uses the linear gradient calculated in §3 and (10) in the separated evaluations at $C$. The common term $B_J$ is $O_{\rm old}(1/F_j)$. Since the mesh $\max w_i$ tends to zero, comparison of the discrete sum with $\int_0^{s_i} S(M(vu))\,dv=s_i G(s_i u)$ gives
$$
 \begin{aligned}
   A_i(u)&=M(s_i u)+o(1),\\
   (A_{i+1}(u)-A_i(u))/w_i&=uM'(s_i u)+o(1).
 \end{aligned}                                                        \tag{11}
$$
The first line includes $i=j+1$. To see it, bound the discrepancy in $B_i$ by $o(1)+C\sum_{k<i}w_k\|A_k-M(s_k u)\|$ using the uniform Lipschitz bound on $S$ in the separated region. Gronwall applied to the maximum error along each radius gives the first line and convergence of the derivatives as well. For the second line subtract the two linear equations and divide by $w_i$. The limiting equation is the derivative in $s$ of the equation for $M(su)$, with inhomogeneous term $S(M(su))M(su)$ and zero initial value. This proves the second line uniformly. The estimates also hold with two fixed derivatives in $u$ by the same equations and the time-differentiated (10).


### 5.3. Choosing the circles

Choose a small constant $\nu>0$, then a sufficiently large $K_0$, then $K$ sufficiently large compared with $K_0/\nu$ in (4). For the reference prefix $j$ stop at the first radius $\sigma_j$ where one of the two ratios of $A_j$ has modulus
$$
  1-\gamma_j,\qquad
  \gamma_j=\frac{K_0 b_m+\nu\sum_{k=j}^{m-1}b_k}{F_j}.                 \tag{12}
$$
We have $\gamma_j\le 2\nu+o(1)$ uniformly and $\gamma_m=K_0 w_m$ at the last prefix. In this formula and estimates involving several prefixes $w_i$ denotes $b_i/F_j$ for the prefix currently under consideration.

Here are the details justifying continuation to the stated radius. From the limiting contacts in §3 choose small neighborhoods in $|u|\le T+\eta$ of the two contact points, with $\eta>0$ small. Wherever a limiting ratio at $s u$, $0\le s\le1$, is close to modulus one, $s$ is close to one and $u$ is in the corresponding neighborhood. In a slightly enlarged such neighborhood the derivatives of that modulus in both $s$ and the outward radial variable of $u$ are bounded below by fixed positive constants and above by fixed constants. This follows from the first contacts and compactness by taking $\eta$ and the closeness threshold sufficiently small. For increasing $s$ from any such point up to one the whole interval lies in the enlarged neighborhood. Outside the contact region the moduli are bounded below one by a fixed margin. By (11), whenever a ratio of $A_i$ is in the near-contact region, its modulus increases by at least $c_* w_k$ from $A_k$ to $A_{k+1}$ for every $i\le k<j$, with $c_*>0$ fixed. Its radial derivative is bounded below by a fixed positive number in the same region. Thus until (12) one has either a fixed margin, or
$$
            \delta_i(u)\ \ge\
            \gamma_j+c_*\sum_{k=i}^{j-1}w_k .                          \tag{13}
$$
Use $\nu<c_*$ and (5). The right hand side is at least $\min(K_0,\nu K)w_i$. Choose $\min(K_0,\nu K)>4K_*$. This gives room in the first condition of (9). For the second, on the angular ray the region where each gap is small can be entered only once, because the modulus is strictly increasing there. Integrate in the gap variable using this derivative bound and $\delta_i\ge K_* w_i$. The integral for either row is bounded by $C w_i+C/K_*$, which also bounds the integral for the minimum of the gaps up to a factor of two.


These estimates give a continuation argument. Start near zero and allow first exit from fixed separated neighborhoods, the error balls in (8), or the bounds (9), using for $C_*$ a strictly larger constant than the radial estimate above for $K_*\ge1$. On each such disk (10)–(11) improve the neighborhood bounds for sufficiently large $m$, and (13) and its integral improve (9). The data and reference profiles are smooth and the ODEs analytic in each fixed chart while the gaps are positive, so there is continuation until (12). That event must occur before radius $T+\eta$ by the radial derivative and (11), and cannot occur far below $T$ by (11) and the small choice of $\nu$. In particular $\sigma_m\to T$. The other $\sigma_j$ need only stay in the chosen contact neighborhood in radius. All closed disks used below have an open neighborhood of analyticity for each fixed finite system.

### 5.4. Last-layer variation and the physical rates

On the same disk the motions continue for the whole interval $0\le\theta\le1$. For all $i\le j$,
$$
 \|\partial_\theta V_i\|\le C_{\rm old} w_j(R_j/R_i)^{1/2},\qquad
 |\partial_\theta C|+\|\partial_\theta X\|
                  \le C_{\rm old} w_j R_j^{1/2}.                     \tag{14}
$$
For (14) it suffices to work in the preceding high spatial norms. Differentiate the relative equations. The explicit last-layer forcing on its own chart is $O(w_j)$ by the smooth local bound. Elsewhere its size is at most $C_{\rm old} w_j R_j/R_i$ on a bigger chart $i$, with $R_i$ set to one on $C,X$. Divide the unknowns by the right hand weights in (14). A smaller source $k>i$ now has coefficient bounded by $C_{\rm old}w_k(R_k/R_i)^{1/2}$, and a larger source by $C_{\rm old}w_k$. The terms on $C,X$ obey the same bounds since the evaluation at $C$ of an inner source is on its own radius scale and the old chart has separated inner sources. Dependence of the inner equations on $C,X$ from external fields uses the subtraction already explained. Thus, apart from local terms on their own charts, row sums in the weighted norms are bounded. Each local linear operator has bound $C_s w_i/\delta_i^2$, integrable with a common integral bound **separately on each chart**. Evolve each of these diagonal equations first, using (9) and Gronwall in either direction. Variation of constants and a second Gronwall estimate on the maximum norm give (14). This reasoning does not require integrating a supremum of the local Lipschitz constants.


For every $i\le j$ the resulting change in $B_i$ is $o(w_j)$ uniformly. The last direct source is excluded from $B_i$, the regular source change is small, and the sum of the normalized outer changes is bounded by a constant times
$$
                w_j\sum_{k<j}w_k (R_j/R_k)^{1/2}=o(w_j).
$$
The old variables change by $O_{\rm old}(w_j R_j^{1/2})$. Hence the changes in $A_i,A_i'$ are $o(w_j)$ too. This verifies (9) for all $\theta$, by continuity from $\theta=1$ using the spare margins. In detail, first allow half the reference lower bounds and a correspondingly enlarged integral bound. The preceding derivative estimates still hold. The resulting changes of gaps and radial derivatives improve the provisional bounds since $w_i\ge w_j$. The proof of (10) with the same constants applies throughout, with $K_*$ and the order of choices large enough for these spare margins.

Set $D_j=F_j/\sigma_j$. For successive prefixes in the indicated half-block,
$$
                     \log(D_j/D_{j-1})\ge c_2 b_{j-1}/F_{j-1}        \tag{15}
$$
for a fixed $c_2>0$. Compare in the common time variable $t'=\varepsilon t$. Up to the smaller of the physical stopping radii $r_j=\sigma_j/F_j$, $r_{j-1}=\sigma_{j-1}/F_{j-1}$, the matrix of index $j-1$ of the new prefix differs from the corresponding matrix of the old prefix by $o(b_j/F_j)$, by (14) and the resulting gradient estimate. At $\theta=0$ those matrices agree identically in $t'$. From the formula (12),
$$
    0\le\gamma_{j-1}-\gamma_j
       = \nu b_{j-1}/F_{j-1}+\gamma_j b_j/F_{j-1}
       \le (3\nu+o(1)) b_{j-1}/F_{j-1}.
$$
Choose $\nu$ small compared with $c_*$. Along a maximizing ray of the old prefix at its stopping point, the old modulus has radial derivative bounded by $C F_{j-1}$ in $t'$. If $r_j\ge r_{j-1}-c b_{j-1}/F_{j-1}^2$, take the point at radius $\min(r_j,r_{j-1})$ on this ray. The old modulus is at least $1-\gamma_{j-1}-C c b_{j-1}/F_{j-1}$. The new last modulus has gained at least $c_* b_{j-1}/F_j$ by (11) in this contact neighborhood, apart from the preceding $o(b_j/F_j)$ error. For $c$ small this strictly exceeds $1-\gamma_j$, impossible at that point. Here $F_j/F_{j-1}\to1$ uniformly. The contradiction proves (15).


## 6. The fourth power for nonsymmetric motions

### 6.1. Absolute position and moment variations

The previous relative estimates suffice for comparing the stopping radii. An observer needs a stronger estimate. We prove that the actual motion of an old label satisfies
$$
          \|\partial_\theta X\|_{H^6}\le C_{\rm old}R_j^4              \tag{16}
$$
on the stopping disk of prefix $j$, including any of the required fixed time derivatives. A direct estimate of the separated sources without moment control would lose a power of the radius.

Use absolute positions for the variations, denoted by $D_i^{\,Y}=\partial_\theta Y_i$ and $D^{\,X}=\partial_\theta X$. The letter $D$ without superscript and with argument $(x,p)$ continues to denote the kernel derivative in (2). Let $P_i^*$ be the variation of the first moment of the entire group $i,\ldots,j$ in both coordinates, with the effective masses in time $u$, including the explicit variation of the source measure of layer $j$. Thus, writing $\mu_k^u$ for the effective label measure which is constant in time,
$$
                 P_i^*=\partial_\theta\sum_{k=i}^j
                                     \int Y_k\,d\mu_k^u .
$$
All initial moments and these variations vanish. With $R_{J-1}=1$, measure the variations by a common factor $D_*$ times the following scales
$$
      D^{\,X}:\ R_j^4,\qquad
      D_i^{\,Y}:\ R_j^4/R_i^3,\qquad
      P_i^*:\ R_j^4/R_{i-1}.                                         \tag{17}
$$
The $X$ norm is $H^6$ and the $Y$ norms may use any of the chosen fixed spatial orders. The **preceding** radius in the moment scale is essential. Neighboring radii need not have a bounded ratio.

Here are detailed bounds on the differentiated equations. For a spatial test function $F$ regular on the group of layers $k\ge i$ on the scale of $R_i$, expand at the current unvaried value of $C$ and hold the expansion center fixed under variation. The constant term vanishes by mass conservation. The linear term is $\nabla F(C)P_i^*$. The remaining variation costs at most
$$
 C\sup|\nabla^2 F|\left(
       \sum_{k=i}^j w_k R_k^3\|D_k^{\,Y}\|+w_j R_j^4
                  \right)\le C\sup|\nabla^2 F|(1+D_*)R_j^4 .         \tag{18}
$$
Indeed the displacement differentiates the Taylor remainder once and acts against absolute mass $O(w_k R_k^2)$. The explicit measure derivative acts against a quadratic remainder on the last layer. All such expansions below involve separated kernels and may use a complex convex neighborhood of the group with a fixed margin. The same bounds apply to evaluation derivatives on their natural spatial scale.


* At the old chart all inner source variations are $O_{\rm old}((1+D_*)R_j^4)$ by (18) and $P_J^*$. This also bounds the regular source variations at inner positions, including their spatial derivatives. The old source variations there obey the same bound by separation. On chart $i$, the direct terms from the strictly smaller group have source variation at most
$$
       C|P_{i+1}^*|/R_i^2+C(1+D_*)R_j^4/R_i^3
                    \le C(1+D_*)R_j^4/R_i^3.
$$
  For $i=j$ this group is absent. The direct source changes from $k<i$ cost at most $C w_k\|D_k^{\,Y}\|$ each. A variation of the evaluation position in any separated contribution uses the bounded spatial gradient. All these bounds persist for the indicated Sobolev norms by analyticity on the scale of the evaluation chart and (10).
* In the absolute equation the local linearized direct term has norm at most $C_s w_i/\delta_i^2$ on the variations. Indeed the velocity has one factor $R_i$ and the input variation is divided by $R_i$. Its explicit $\theta$ forcing on the last layer is $O_s(w_j R_j)$ by §4. The local term of the old chart has bounded linearization.
* For the moment equation, all direct interactions internal to the group cancel **before** variation. This is the antisymmetry of the direct kernel integrated against the two source measures, with absolutely integrable local singularities while the projection gaps are positive. The remaining field comprises the fixed field, old sources, regular terms and larger direct sources $k<i$. Its first and second spatial derivatives are bounded by $C_{\rm old}$ and $C_{\rm old}/R_{i-1}$, respectively. Thus variation of its **evaluation group**, including the explicit source derivative there, costs
$$
                 C_{\rm old}|P_i^*|+
                   C_{\rm old}(1+D_*)R_j^4/R_{i-1}
$$
  by (18). Variation in its **sources** costs at most $C_{\rm old}(1+D_*)R_j^4/R_{i-1}^3$ uniformly on the group. Multiply this by its absolute mass $O(R_i^2)$. This gives the claimed moment scale even when the ratio $R_i/R_{i-1}$ is very small.

Treat the self linearizations by their separate propagators as in §5.4. All other weighted row sums and the weighted inhomogeneity are bounded. The inequalities for the moments can simply be integrated along with those for the positions. Gronwall gives $D_*\le C_{\rm old}$. This proves (16) in space. To obtain time derivatives first use the equations with the smooth estimate of §4. In the moment equations differentiate the Taylor expansions (18) in coordinates based at $C$. The normalized motions $(Y_k-C)/R_k$ and their time derivatives are bounded. Thus differentiating separated kernels uses only lower time derivatives in the same scales. Indeed the direct kernels use differences and hence lose no power from translation by $C$, and the regular terms have fixed spatial neighborhoods. This proves (16) with each prescribed finite number of time derivatives.


### 6.2. Removing the smooth background

Write $X^{[j]}$ for the main-layer motion through $j$ without probes. For $k=n,n+1$ integrate the $\theta$ derivative in (16) and take a Cauchy coefficient at radius $\sigma_j$ in $u$. Integrating by parts 680 times in the angle of this circle and returning to physical time gives, in the uniform norm on $E$,
$$
 \left\|[t^k](X^{[j]}-X^{[j-1]})\right\|_\infty
       \le C_{\rm old}R_j^4 (\varepsilon D_j)^k k^{-680}.            \tag{19}
$$
This is used for $j>\lceil m/2\rceil$. By (15), for the chosen orders
$$
                   (D_j/D_m)^k\le e^{-c_2 A(m-j)} .
$$
Also $R_j^4/R_m^4\le m^8 e^{4L(m-j)}$. For the first prefix $j=\lceil m/2\rceil$ use the absolute Cauchy bound $C_{\rm old}(\varepsilon D_j)^k$. Choose $A$ so large that $c_2 A>10L+10$. Summing the geometric series in (19) and using the exponential saving on the first prefix gives
$$
      \|[t^k]X^{[m]}\|_\infty
            \le C_{\rm old} R_m^4(\varepsilon D_m)^k m^{-670}.        \tag{20}
$$
This telescope is why we can use smooth main layers up to their stopping circles. It requires no continuation through a zero of a projection and no lower bound on the rate of divergence of $H$.

## 7. Adding the last probe pair

Use only prefix $m$ from now on. Abbreviate $F=F_m$, $R=R_m$, $w=w_m$, $\sigma=\sigma_m$. Thus $w\ge m^{-3}$, $w\to0$, $n w\to A$. At $|u|=\sigma$ choose a point $v$ where the first row ratio of $A_m$ has modulus $1-K_0 w$. Such a point exists by conjugate symmetry of the two real-coordinate equations, and $v\to iT$ by (11). Set $p_v=(A_m)_{12}(v)/(A_m)_{11}(v)$. Choose $e_m\to e$ of modulus one with
$$
                       p_v\bar e_m/e_m=-|p_v|.
$$
The passive labels $c_*\pm d e_m/2$ lie in the ball in §3. For their physical positions $Y_+,Y_-$ use
$$
   Q(u)=\frac{Z_+(u)-Z_-(u)}{R d e_m},\qquad
   Q^\circ(u)=\frac{W_+(u)-W_-(u)}{R d\bar e_m}
                          =\overline{Q(\bar u)}.
$$


### 7.1. The tilted direction

The passive chart, translated by $C$ and divided by $R$, differs from $A_m y$ by $O_s(w)$ through all required derivatives by (10). Its constants are bounded independently of increasing $K_0$ once (9) is satisfied. Set
$$
        \zeta=v-Q(v)/Q'(v),\qquad
        Q_{\rm lin}(u)=Q(v)+Q'(v)(u-v)=Q'(v)(u-\zeta).
$$
Then for all sufficiently large $m$,
$$
 \begin{gathered}
     |\zeta|-\sigma\asymp K_0 w,\qquad |\zeta-v|\le C K_0 w,\qquad
     |Q'(v)|\asymp |Q^\circ(v)|\asymp 1,\\
     |Q(u)|\ge c_3(K_0 w+|u-v|)\quad (|u|\le\sigma).                 \tag{21}
 \end{gathered}
$$
Indeed $Q(v)/(A_m)_{11}(v)=K_0 w+O(w)$. The angular extremum of the modulus of the analytic row ratio gives a real logarithmic radial derivative there, meaning that $v p'(v)/p(v)$ is real, for $p(u)=(A_m)_{12}(u)/(A_m)_{11}(u)$. It is bounded above and below by positive constants. Thus $vQ'(v)/(A_m)_{11}(v)$ is a negative real number bounded away from zero plus $O(K_0 w+w)$, by (10). Taking $K_0$ sufficiently large proves the two estimates on $\zeta$. The complementary value is separated by the distinct limiting contacts in §3. The linear polynomial now has the lower bound in (21) by the distance of its root from the closed disk and the triangle inequality. The error from its replacement by $Q$ is $O(|u-v|^2)$ in a fixed small neighborhood. On the remaining compact region use (11) and the absence of other zeros of $M_{11}+i M_{12}$ on $|u|\le T$. All choices of $K_0$ here are made before choosing $K$ and the records.

### 7.2. The perturbation and the analytic parameter

Set $h=m^{-8}$ and $p_*=m^{-300}$. Let $\psi_\pm$ be nonnegative unit-integral smooth densities in the reference plane obtained by scaling one fixed radial bump in the unit ball to balls of radius $h$ around the two probe labels. Choose a fixed smooth signed density $\chi$ inside the main chart satisfying
$$
                     \int\chi=-2,\qquad\int y\chi(y)\,dy=-2c_* .
$$
Three normalized bumps with noncollinear centers suffice. Add to the physical vorticity on the last layer, in its reference labels,
$$
                   \varepsilon \lambda p_*(\psi_++\psi_-+\chi).       \tag{22}
$$
This preserves zero mass and zero first moment at time zero. We will set $\lambda=1$ after estimating coefficients.


Use the full probe ball in §3 as one label chart. On $|\lambda|\le m^{225}$ its local density divided by $F$, including the multiplier $\lambda p_*$, has $H^6$ norm at most $C m^{-75}h^{-7}/F\le C m^{-19}$. On the stopping disk both affine gaps on this chart are at least $K_* w$ before this perturbation. By (8) with $s=6$, the added local velocity in normalized variables has size $O(m^{-16})$ and Lipschitz bound $O(m^{-13})$. The compensator on the main chart is even smaller. The separated terms are bounded by the corresponding estimates using total variation of these small measures.

For precision let $\lambda=m^{225}z$ and continue in $|z|\le1$. Compare the relative equations at zero and at $z$ by the separate diagonal propagators and the bounded weighted row estimates in §5.4, here in $H^6$ without weights. On the line between two motions staying in a small fraction of the gaps, the difference of each main self term is bounded by the same integrable Lipschitz estimate of (9). All terms explicitly added by $z$ are $O(m^{-16})$. Thus the changes in the normalized motions and $C,X$ are $O_{\rm old}(m^{-16})=o(w)$, closing the comparison. This proves analytic existence on the disk jointly with the parameter, by continuation from the local analytic equations. No high spatial norm of the tiny probes is needed for this step.

The absolute moment argument (17)–(18), now in the low norms for variation in $z$, gives
$$
             \|X(m^{225}z)-X(0)\|_{H^6}\le C_{\rm old} R^4             \tag{23}
$$
on the entire disk, with $X(\lambda)$ denoting the old chart at parameter $\lambda$. In this argument the main and probe charts at $m$ are grouped at one radius. The derivative of their joint measure has zero mass and initial dipole and total variation $O(m^{-75}R^2/F)$. The explicit forcing in the absolute position equation is $O(R m^{-16})$ on the last charts, within (17). The internal direct cancellation includes the two small packets. For complex parameters the same cancellation holds by antisymmetry of the analytic integrals. The Cauchy bound from (23) gives, uniformly on $|u|\le\sigma$,
$$
 X(1)-X(0)=X_1+X_2+O_{\rm old}(R^4m^{-675}),\qquad
                      X_k=[\lambda^k]X(\lambda).                     \tag{24}
$$


## 8. Isolating the nonsmooth part

Temporarily omit the direct action of each probe packet on the other packet only. All actions on the main and old charts, the two self interactions and all regular terms are unchanged. Denote the resulting second coefficient of the old chart by $X_2^0$. The first coefficient $X_1$ is unchanged because an effect of one packet on the position of the other requires a further power of $\lambda$ before it acts on the old or main sources. This auxiliary construction is needed only to second order at zero. For each fixed $m$ the modified equations make sense near zero using two separate packet charts. Their coefficient equations continue on the stopping disk by linear evolution at the passive background.

### 8.1. Smooth coefficients

We claim
$$
    \max_{0\le l\le680}\sup_{|u|\le\sigma}
       \left(\|\partial_u^l X_1\|_{H^6}
                 +\|\partial_u^l X_2^0\|_{H^6}\right)
                  \le C_{\rm old} R^4 .                              \tag{25}
$$
We give the details because a low-order absolute bound on the disk would not suffice.

Call the main and old charts active. Their first variations have (17) with $j=m$ in the high smooth orders by the same proof as (16). The explicit probe forcing on the active charts is separated and the compensator is smooth on a main chart, so these assertions require only the absolute mass of the two packets. Include the moving passive packet measures at degree one in the cumulative moments. Their time derivatives at degree one cancel the opposite direct contributions from their action on the active members of the group. This gives exactly the internal cancellation used in (18).

For a passive packet trajectory the first variation in the modified equation has size $O_{\rm old}(R)$ with all needed time derivatives, including on its own rescaled label ball. Indeed the active field gives a bounded spatial linear coefficient along its trajectory, with derivatives in the physical position of order $l\ge1$ bounded by $C_l R^{1-l}$ there. Its active source variations are $O_{\rm old}(R)$ by the preceding estimates. For the self action write the passive map on that packet as its center plus $R h$ times a rescaled map on the unit ball. By (10) and spatial differentiation this rescaled map differs from the affine action of $A_m$ by $O_s(w)$ with the same estimate through the required time derivatives. Thus the smooth estimate in §4 applies on the unit ball. The prefactor of this self velocity is $R p_*/(F h)$, bounded by $R$. This establishes the first variation bound by the spatial variational equation. No direct mutual action enters here.


For the second coefficient of the active charts the unknowns propagate by the same linearized operator. We verify the inhomogeneous estimates in (17), using the second Taylor coefficient of each total first moment, with the packets included. Put $d_i^*=R^4/R_i^3$, so $d_i^*\le R_i$. Position coefficients of degree one on the active inner charts are bounded by $C d_i^*$ and those on the packets by $C R$. In expanding a smooth test about the fixed base value of $C$, the additional quadratic terms in the group remainder (18) cost at most
$$
 C\sup|\nabla^2 F_{\rm test}|\left(
      \sum_i w_i R_i^2(d_i^*)^2+ R^2\cdot R\cdot R \right)
            \le C' R^4\sup|\nabla^2 F_{\rm test}| .
$$
Here $F_{\rm test}$ denotes the spatial test and the last product allows the measure derivative acting on the derivative of the remainder at a last-layer point. All its constant and linear terms are already accounted for by the group mass and moment. At a larger direct source $k<i$ the extra quadratic terms cost $C w_k(d_k^*)^2/R_k\le C w_k d_k^*$. At a varying evaluation point on $i$, a second spatial derivative costs at most $C/R_i$ before multiplying by $(d_i^*)^2$. Mixed terms use the first source variation of the field differentiated once in evaluation, of size at most $C d_i^*/R_i$. The analogous estimates at the old chart have fixed scales and constants depending on the old data. On each main chart the local quadratic term is bounded by $C_s w_i(d_i^*)^2/R_i$ by the smooth second-variation estimate in §4 applied to the higher-order first variations. The terms involving the explicit compensator or separated packets on its own layer are bounded by $C R$. These estimates hold with the required spatial derivatives by the separated kernels and the finite-loss bounds.

In the differentiated moment equations the purely internal direct terms again vanish identically because the omitted pair acts in neither direction. For the exterior field acting on group $i$, its second spatial derivative is bounded by $C/R_{i-1}$ and its first source variation has spatial derivative at most $C R^4/R_{i-1}^4$. The first of these bounds is paired with the preceding quadratic remainder. The second is paired with an absolute first motion cost at most
$$
       C\left(\sum_{k\ge i}w_k R_k^2 d_k^* + R^3\right)\le C' R_i^3.
$$
For the explicit measure derivative here subtract the constant field by zero mass. The second source variation itself has bound $C(1+D_*)R^4/R_{i-1}^3$ by the larger-source estimates and (18) applied to regular terms. Multiplication by the group mass again gives the required scale. Hence the second coefficient satisfies the same weighted linear estimate as in §6, with bounded additional forcing. Time differentiation with finite spatial losses as there proves (25). All high norm bounds along the passive packet labels used only the smooth rescaled self term, so no high derivative bound uniform in $m$ on the unscaled narrow density was assumed.


### 8.2. The mutual response

Let $a,b$ denote two independent packet labels with laws $\psi_+,\psi_-$, respectively. Write $Q_{ab}$ and $Q^\circ_{ab}$ for their passive normalized coordinate differences, with the same denominators as in §7. They differ from $Q,Q^\circ$ by $O(h)$ through every needed time derivative. In particular (21) holds as a lower bound for $Q_{ab}$ on the same disk. We work with the plus component at an old observer $x\in E$.

Define a transfer $\mathcal H(u,s;a,b)$ as follows. At time $s$ inject opposite mass-weighted displacements in the $W$ coordinates of the two passive labels,
$$
             d_a^W=-\frac{iR^3}{2\pi d e_m},\qquad
             d_b^W=-d_a^W,\qquad d_a^Z=d_b^Z=0.                       \tag{26}
$$
Their subsequent evolution is the spatial variational equation in the fixed passive field, using the gradient at their respective trajectories. Evolve active position variations from zero at $s$ using the linearized active operator plus the source
$$
             \partial_Y K(X,Y_a)d_a+\partial_Y K(X,Y_b)d_b             \tag{27}
$$
at each active evaluation point $X$. Take the plus variation at $x$ at time $u$. For $\widetilde{\mathcal H}$ interchange the two complex coordinates in the injection and conjugate the initial constants. The observation remains the plus component. Then
$$
  X_2-X_2^0=
  \frac{p_*^2}{F^2}\mathbb E_{a,b}\int_0^u
  \left[\frac{\mathcal H(u,s;a,b)}{Q_{ab}(s)}
   +\frac{\widetilde{\mathcal H}(u,s;a,b)}{Q^\circ_{ab}(s)}\right]\,ds.   \tag{28}
$$
To verify the powers, each effective packet mass in the first derivative is $p_*R^2/F$. The direct action in $W_a$ due to $b$ is this mass times $-i/(2\pi R d e_m Q_{ab})$. The reaction in $W_b$ has the opposite sign. Multiply by the receiving particle mass when that displaced source acts on the active charts. The result is (26) times $p_*^2/(F^2 Q_{ab})$. These first-order passive displacements affect the active charts at degree two only through (27), followed by linear active propagation. All other degree-two terms cancel in the difference. In particular the evolution of the active variation does not have to be fed back into a passive displacement already multiplied by a degree-one source mass. This proves (28) by variation of constants.


Both transfers are analytic in the two time variables on the product of the stopping disks. Uniformly there, with all fixed derivatives needed below,
$$
        |\mathcal H|+|\widetilde{\mathcal H}|\le C_{\rm old} R^4,
              \qquad \mathcal H(s,s)=\widetilde{\mathcal H}(s,s)=0 .   \tag{29}
$$
To see the bound, use (17) with $j=m$, add $d_a,d_b$ to each total first moment and use $R^3$ as the separate scale for each displacement. At injection all group moments vanish. In (18) the additional terms after linear subtraction cost $C\sup|\nabla^2 F_{\rm test}|R(|d_a|+|d_b|)$. At active chart $m$ direct separated evaluation of (27) costs at most $C(|d_a|+|d_b|)/R^2$. Internal direct contributions to each moment equation cancel by differentiating the antisymmetry in the passive source position. More explicitly, the derivative of the active velocity caused by displacing a passive source times its mass is canceled upon integration in the active labels by the passive evaluation derivative of their direct field against the same mass-weighted displacement. Only base active masses appear here. This is the same linear moment estimate as §6. The passive spatial gradients are bounded with their needed time derivatives. Solve from $s$ to zero and then from zero to $u$ along radii, using (9) in either direction. The linear systems are analytic throughout their disks, so this gives the transfer on the product. Endpoint differentiation uses the generator on the corresponding side of the propagator. The group-moment expressions are fixed linear functions of the state in this linear problem. The differentiated generators preserve the weighted estimates with finite spatial losses by the same cancellations and the smooth estimate of §4. Thus the required finite derivative bounds follow by starting at a sufficiently high spatial order.

At $u=s$ all active variations vanish. The first diagonal derivative is therefore exactly
$$
 \partial_u\mathcal H(s,s;a,b)=
 -\frac{iR^3}{2\pi d e_m}
 \left[\partial_{W_Y}K^+(X,Y_a)-
             \partial_{W_Y}K^+(X,Y_b)\right](s).                      \tag{30}
$$
At $s=v$ the $Z$ difference divided by $R d$ tends to zero, while the $W$ difference divided by $R d$ tends to a common nonzero limit by §3 and (21). Moreover $X\to x$ uniformly on $E$ and $Y_a,Y_b\to p$. Expanding (30) in the sources yields
$$
           R^{-4}\partial_u\mathcal H(v,v;a,b)
                   =c_4 D(x,p)+o(1),\qquad c_4\ne0                     \tag{31}
$$
uniformly over the packet labels and observers. The mixed source derivative has vanishing contribution in this limit. The other transfer need satisfy only the upper bound in (29).


## 9. Two adjacent coefficients

For a scalar function $G$ analytic with bounded derivatives through order two on the stopping disk, uniformly for the family under consideration, and $N=n-2,n-1$, one has
$$
 [u^N]\frac{G(u)}{Q_{ab}(u)}
     =-\frac{G(v)}{Q'(v)\zeta}\,\zeta^{-N}
                +o(\sigma^{-N}).                                    \tag{32}
$$
Indeed on the circle replacing $Q_{ab}$ by $Q$ costs $O(h/w^2)=o(1)$ in the function by (21). Next subtract $G(v)/Q_{\rm lin}(u)$. The remaining function is bounded uniformly since $G(u)-G(v)=O(|u-v|)$ and $Q-Q_{\rm lin}=O(|u-v|^2)$. Its angular derivative is bounded by $C/(w+|u-v|)$ by the same Taylor estimates. Angular integration by parts gives an error bounded by $C\sigma^{-N}\log(C/w)/N=o(\sigma^{-N})$. This uses only the stopping disk. The linear pole outside it gives the displayed coefficient. For the complementary denominator use $\bar v,\bar\zeta$ and the conjugate slope.

To apply this formula to (28), let
$$
         I(u)=R^{-4}\int_0^u \frac{\mathcal H(u,s;a,b)}{Q_{ab}(s)}\,ds.
$$
Differentiation twice using (29) gives
$$
 I''(u)=\frac{R^{-4}\partial_u\mathcal H(u,u;a,b)}{Q_{ab}(u)}
                 +\int_0^u\frac{R^{-4}\partial_u^2\mathcal H(u,s;a,b)}
                                        {Q_{ab}(s)}\,ds .
$$
The integral on the right contributes $o(\sigma^{-N})$ at order $N$. Differentiate it once. The endpoint quotient has coefficients bounded by $C\sigma^{1-N}$ at order $N-1$, by the proof of (32). The remaining integral has sup norm at most $C\log(C/w)$ by radial integration using (21) and (29). Divide the resulting coefficient bound by $N$. The same argument applies to the other transfer. Thus for $k=n,n+1$,
$$
 [u^k](X_2-X_2^0)=
 \frac{p_*^2 R^4}{F^2 k(k-1)}
 \left[A_x\zeta^{2-k}+\widetilde A_x\bar\zeta^{\,2-k}
                            +o(\sigma^{2-k})\right],                 \tag{33}
$$
where $A_x$ is the packet average of $-R^{-4}\partial_u\mathcal H(v,v;a,b)/(Q'(v)\zeta)$ and $\widetilde A_x$ is the corresponding quantity for the other transfer. They are the same at both orders. Both are bounded and $|A_x|$ is bounded below uniformly over $E$ by (2), (21) and (31). Bounds here may depend on the fixed stage data.


Since $|\zeta|-\sigma=O(w)$ and $n w\to A$, changing the radial normalization $\sigma^{2-k}$ to $|\zeta|^{2-k}$ costs only a fixed factor. The phases at two successive orders form a two-by-two matrix of determinant with modulus $2|\sin(\arg\zeta)|$, bounded below since $\zeta\to iT$. Consequently for each observer at least one of these two orders has absolute coefficient in (33) at least
$$
                  c_{\rm old}\frac{p_*^2 R^4 \sigma^{-k}}{F^2 k^2}
$$
for a fixed positive $c_{\rm old}$ and all sufficiently large records. This argument does not require any inequality between the moduli of the two leading coefficients on a wall.

The relative scale $p_*^2/(F^2 k^2)$ is at least $c_A m^{-608}$, because $F\le m$, $k\le C_A m^3$. The remainder in (24) costs $O_{\rm old}(R^4m^{-675}\sigma^{-k})$ by Cauchy's formula. The smooth coefficients in (25) cost $O_{\rm old}(R^4 k^{-680}\sigma^{-k})$ by angular integration by parts. The preexisting background in (20) costs $O_{\rm old}(R^4 m^{-670}\sigma^{-k})$ in the same $u$ variable. All these are negligible, uniformly on $E$.

Returning to physical time and taking the $k$th root gives a lower bound of a fixed positive multiple of $\varepsilon F$. Indeed $R\ge m^{-2}e^{-Lm}$, $k\ge A(m-J+1)$ and the $k$th root of a fixed positive constant times $m^{-608}$ tends to one. The lower multiplier can thus be chosen independently of the stage. Use (6) and the equality of the modulus of the plus component with the Euclidean norm on real trajectories. This proves the jet part of (3).

## 10. The norm and the single limiting flow

Use $\lambda=1$ in (22). All layers have zero mass and initial first moment, including the compensator at the last layer. Each physical layer is bounded in sup norm by $C\varepsilon b_i$ and in gradient by $C\varepsilon b_i/R_i$, since even $p_* h^{-3}=m^{-276}\le b_m$ for large $m$. Its modulus at distance $\rho$ is bounded by
$$
 C\varepsilon b_i\min(1,\rho/R_i)\le C'\varepsilon\omega(\rho).
$$
This follows from $\omega(R_i)\ge b_i/2$ and subadditivity when $\rho<R_i$, and from monotonicity otherwise. The supports on distinct layers are disjoint. Thus at most two layers contribute to any difference. They are compactly inside the required punctured ball for large $J$. This completes the finite stage.


Use the finite cover in §1 with disjoint small balls about the chosen centers and closures inside $B$. Starting with zero excess, perform (3) cyclically at these centers, using increasing orders. At every finite step the accumulated excess is smooth with compact interior support and zero on a neighborhood of each center. Future supports can be confined to arbitrarily small holes at all the centers. Shrink them after each stage so that changes of the common sup bound supported inside their union preserve all preceding strict lower tests with the constant $c_1/2$. This is possible by the fixed-order jet approximation fact, using the small total area. All successive supports can be made disjoint.

Choose $\varepsilon$ once, small enough that the sup and modulus bound, with the factor for two distinct supports, is at most one. The pointwise sum is bounded and has the prescribed support and the stated modulus, since any difference still involves at most two nonzero summands. Its mass and first moment vanish by absolute integrability. Every label belongs to an observation region used in every cycle, and all preserved bounds have the common positive constant $c_1\varepsilon/2$. This proves (1).
