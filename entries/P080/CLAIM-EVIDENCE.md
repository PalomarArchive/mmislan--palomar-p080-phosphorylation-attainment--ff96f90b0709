# P080: constructive equilibrium attainment

Review method: reading the selected statement, definitions and proof source.
The bounded target-toolchain mechanical verification is recorded in
`../../preparation/verification/P080-final-run/result.json`.

The declaration `PhosphorylationSharpness.sharp_lower_bound` states, for each
natural n with 1 ≤ n, `Attains n (2*n-1)`.

| Component of the claim | Formal evidence in the source |
|---|---|
| Standard sequential distributive mechanism | `field` explicitly gives the mass-action equations for substrate forms, free enzymes and enzyme complexes. |
| Strictly positive reaction rates | `Rates.Positive` requires all six rate families to be positive at every site. |
| Strictly positive stationary concentrations | `State.Positive` covers every species; `Equilibrium` sets every field component to zero. |
| Shared conserved totals | `Attains` quantifies one positive triple ET, FT, ST for the entire family, with explicit total equalities. |
| Distinctness and count | The witness is an injective map from `Fin (2*n-1)` to states. |
| Every positive site count | The final theorem uses `attainment_succ` and the arithmetic identity for n=m+1. |

The [Challenge](../../Registry/P080/Challenge.lean) contains the relevant definitions.
[Resolution.lean](../../proofs/PhosphorylationSharpness/Resolution.lean) constructs
the family through coefficient realization and distinguishes its members by enzyme
ratios. The result is stated for the full field, rather than solely a scalar
polynomial equation.

## Literature context

Wang and Sontag's [published paper](https://doi.org/10.1007/s00285-007-0145-z)
provides the upper-bound context. The selected declaration supplies an attainment
result; its formal statement does not depend on that published theorem.
[Feliu, Rendall and Wiuf](https://arxiv.org/abs/1904.02983) give related context
on equilibrium multiplicity and stability.

## Evidence boundary

The existing historical source receipts are authenticated, and the current
preparation snapshot has a complete Solution/Comparator/kernel pass recorded in
[readiness](readiness.json). The paper's conventional
nondegeneracy argument is a separate mathematical statement from `Attains`.
The public abstract therefore describes the positive equilibrium family directly.
