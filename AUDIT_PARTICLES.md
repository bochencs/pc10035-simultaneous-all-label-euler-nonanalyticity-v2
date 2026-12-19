# Independent audit of the all-label Euler construction

2026-12-19 UTC, starting 13:26. Read only the problem and these two manuscripts, with SHA-256 at 13:27:15

* PROOF.md 32fbd37a977d493a1bd26b06d1044f8bcf298a71ff08fc84ff398cb135acf135
* VESSELS.md 396b2fbcb6e79f468d5b87d95c61da7ff320995f79b45d4d3eb8546db20cb46d

I did not find a counterexample or a missing quantitative estimate in the two proofs. I treated the standard bounded-curl existence/uniqueness, Sobolev and elementary analytic-function results as inputs. I checked the following points independently.

## 1. Contacts, orientation and continuation of patch integrals

The angular sign in §2 matters. In the unperturbed $12$ entry, the expansion of $(e^{-i\phi}+q e^{i\phi})^{-2}$ picks out the positive odd Fourier modes of the square wave. The coefficient at $q^{2j}$ after including $-i/4$ is one. The negative axial masses contribute
$i\epsilon[(D+iC)^{-2}-(D-iC)^{-2}]/2=2\epsilon DC/(D^2+C^2)^2$ to $(rg)'$. In the companion entry the perturbation has the opposite sign at the unperturbed solution. Along $ir$,
$(BD-AC)'=g(D^2+C^2)-h(A^2+B^2)$.
The stated Volterra equation and the strict positive angle shift follow, with $\partial_\epsilon\arctan(B/A)=Z_*/2$ at zero perturbation. The null directions of *both* first contacts satisfy $z^2=-i$ on the unit circle. This leaves positive separation from the first and third quadrants, so taking the true angular quadrature after the split is legitimate.

For (9) I checked the primitive at the reference circle, where the ratio in the integrand is $\xi\zeta$ and $dW=-d\zeta/\zeta^2$. This gives $+\pi\xi$. An unmodified primitive using a pole on the boundary would leave an ambiguity here. The subtraction is necessary.

Write $p=a_2/a_1$ and $q=a_3/a_4$. For the plus integral the unwanted factor is $1-q\xi\zeta$, bounded away from zero for $|\xi|\le r_+$ and both source radii close to $r_-$. For the minus integral it is $1-p/(\xi\zeta)$, bounded away from zero for $|\xi|\ge r_-$ and both source radii close to $r_+$. Using these two distinct pairs of source circles is essential. The output points where either circle is separated are an open cover of the closed annulus. In the comparison strip the diagonal quotient is stable by interior Cauchy estimates, even for perturbations merely continuous on the annulus boundary. This proves patching and analyticity in the stated norm. Deformation from the physical unit contour is needed only near the initial identity. No sweep of the physical contour through the later contact is being assumed.

In the old chart $Y$ need only be a real diffeomorphism into a single copy of $\mathbb C$. This holds for each independent coordinate separately, with opposite orientation signs. Differentiating in $Y_{x_2}\partial_1-Y_{x_1}\partial_2$ cancels the holomorphic derivative, and the Jacobian in the delta contribution cancels the change of measure up to that sign. The resulting $H^5$ gradient estimate involves no derivative loss or undifferentiated $L^2$ hypothesis at infinity. The analytic expansion in the input follows either from the coefficient bounds on complex parameter circles or locally bounded weak holomorphy and the Sobolev embedding.

## 2. Uniform estimates and the probe coefficient

After subtracting $C$ the normalized larger-layer Taylor error is $O(R_i/(mR_j))$ and the smaller-layer error at the subtracted point is $O(R_j/(mR_i))$. These are summable with the geometric radii. The bound on $\|B_i\|$ uses only separated kernels. The derivative with respect to a common translation in a direct interlayer term vanishes, so the estimate is uniform in the product supremum norm. The reference radii may be tiny. Their effect on the local shape Lipschitz constant is finite at fixed radii. The limiting matrix error uses only the *separated* field and Lipschitz constant of $S$ at matrices satisfying fixed projection margins. Thus the order “radii first, then $m$” closes without a small error multiplied by a divergent self-interaction constant. In the rescaled derivative of $M((i-1)u/m)$ the coefficient is exactly $\int_0^{(i-1)/m}S(M(vu))\,dv$.

For probes, the homogeneous self field scales as $h$ times the normalized density, and after passing to the mean-zero shape it has coefficient $p/(mh^2)$. Each smooth separated difference gains $h$ before division by that parameter. Uniform analytic perturbation on $|p|\le c h^2$ follows. The auxiliary real equations may use different transporting velocities for the probes, since their local divergence vanishes in each moving disk. Tangency of those two auxiliary velocities at the distant external wall plays no role.

One factor $p$ multiplies the emitted mass, the other multiplies the difference of the displacements. This is a power-series coefficient, with no extra factor two. At fixed positive disk radius uniform convergence of the two unweighted disk fields at $p=0$ suffices for first variations of interior points, since they already occur multiplied by $p$. The source-position derivative uses passive labels, so averaging over independent pairs in the two disks makes an $O(h)$ error on the smaller disk. It does not require control of interior active paths at complex times. The two factors $r_*^2/m$ multiply a mutual minus kernel $-i/(2\pi r_* d e Q)$, giving (15) with the overall $m^{-2}$ in (14).

## 3. Why the hierarchy of moments suffices

The first moment has to use **absolute** displacements of all layers internal to each group. At zero auxiliary point mass the passive displacement solves a homogeneous spatial linearization. Feedback of an $O(\ell)$ active variation to a point already carrying mass $\ell$ has zero contribution to the mixed variation. Direct point-point forces multiplied by point mass are quadratic in $\ell$ as well. These identities can be established on a real rectangle of $(s,u)$ near the origin, before any projection contact. Once differentiated at zero mass they contain no mutual-point denominator, and the analytic identities therefore continue on each sector product. This accounts for interior direct forces without estimating any separate internal gradient of the total group.

For clarity, for a single layer the contour variation of a test $F$ is its boundary integral multiplied by the signed normal displacement. Differentiating a contour primitive and integrating the tangential derivative by parts gives the bilinear factor $i(\delta Z\,dW-\delta W\,dZ)/2$ times $F$, so there is no derivative of the variation to bound. Treat the Taylor center as fixed at the unvaried $C$. Constants vanish by area conservation. The linear part sums to $\nabla F(C)P_i$ when points are included. The quadratic remainders sum to at most
$$
 C \sup|\nabla^2 F| \left(\frac1m\sum_{j\ge i} R_j^3\|D_j\|
                 + r_*(|d_+|+|d_-|)\right)
 \le C D r_*^4 \sup|\nabla^2 F|.
$$
The $m^{-1}$ is indispensable. No extra $m$ arises here. In a layer-$i$ output the linear term for the smaller group is bounded by $CD r_*^4/(R_{i+1}R_i^2)$, giving only the fixed factor $e^L$ over the norm unit. In the derivative of $P_i$ the external field has Hessian bounded by $C/R_i$. The varying external sources contribute at most $CD r_*^4/R_i^3$, multiplied by absolute layer masses bounded by $C R_i^2$. The analogous point evaluation of the background field is included in the first Taylor estimate. For the last group $P_{m+1}=d_++d_-$ the direct triangle bound already has the correct units. This closes (18) exactly at the fourth power. The reference center has zero source mass.

Both time arguments must remain inside one enlarged sector for this Green operator. The path from $s$ to zero and then to $u$ stays in that sector, yielding the joint estimate, and the subsequent coefficient integral uses only the diagonal ray pairs or the local pole sector. There is no transfer of Banach norms between different annuli required at nonzero times.

## 4. Singularity and orders

At the injection diagonal the active variations are zero. Differentiating in observation time at fixed injection time indeed keeps just the direct field in the disk for the $W$ displacement. Its sign is $(-i)i=1$, and $\partial_{W_y}(W_x-W_y)^{-1}=(W_x-W_y)^{-2}$. The difference of the two squared inverse denominators in (20) is comparable in modulus to $r_*d$ at outer observers and $d/r_*^2$ at the center, uniformly at the pole. The nonzero lower bound requires the split contacts, and at the center also the nonzero projection of $c_*$. These two facts were checked above.

Integrating $(u-s)/(s-\zeta)$ gives $(u-\zeta)\log(1-u/\zeta)-u$. The jump after removing the constant-amplitude model is quadratic in the slit distance. More explicitly the integral of $t^2(1+t)^{-k-1}$ is $2/[k(k-1)(k-2)]$. The negative sign of (22) is correct. After removal of positive radial factors the two-row matrix has columns $(1,e^{-i\arg\zeta})$ and $(1,e^{i\arg\zeta})$ up to unit phases. A conjugate amplitude, even one required by wall tangency, cannot cancel both coefficients. The main term relative to the possible $r_*^4$ loss has exponential cost $16\alpha+4L/A$ per order. The background radius buys more than $18\alpha$. The slower error gains $\alpha$ and pays at most $4L/A+\alpha/4<\alpha/2$. These are strict exponential margins. Taking the root removes all stage-specific prefactors. Returning from $u$ to time multiplies the root by $m\varepsilon$ exactly.

## 5. General vessels

The regular kernel is jointly analytic on the needed sets with sources strictly interior. For the circulation correction the source dependence is harmonic measure, bounded even along an approaching normal. In a tangent interior disk the sign of the difference of the two negative Green functions gives the vessel's outward derivative at least as large as the disk's at the common wall point. The latter grows like inverse normal distance. This proves the wall observer test after using the fixed real tangential line, which is necessary to deduce affineness from just one pure complex second derivative. At the pole the two source $Z$ coordinates agree exactly, hence only the $W$ difference survives to leading order. The finite cover by distinct centers with disjoint punctured neighborhoods yields a positive common lower bound, even for labels equal to those centers.

The fixed-order estimates with averaged periods need only bulk $L^p$ bounds, since each pulled-back lower-order product has a single spatial derivative against a bounded factor. The circulation constraints are preserved under restarting and under inversion of the time map. The compact-observer open condition uses a finite subcover for each chosen $M,N$ and each admissible datum, so no uniform order over the ambient function space is needed. A countable time intersection is sufficient for excluding analyticity and the stated Gevrey bounds on any open interval.

A wording clarification only. The constant-background construction is naturally read as “for each prescribed constant there exists a perturbation”. No uniformity over all choices of the constant is needed.

