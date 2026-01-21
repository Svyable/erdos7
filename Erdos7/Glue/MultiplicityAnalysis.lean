/-!
# Multiplicity Analysis for Covering Systems

This file contains bounds on the multiplicity of prime factors in covering
systems, generalizing results from variant systems to incongruent systems.
-/

import Erdos7.Defs

/-- Valuation/multiplicity of p in the moduli set. -/
def prime_multiplicity (S : Finset ℕ) (p : ℕ) : ℕ :=
  ∑ m in S, padicValNat p m

/-- Effective multiplicity bound from LCM constraints. -/
theorem multiplicity_lower_bound_3 {S : OddCoveringSystem}
  (lcm_9 : 9 ∣ S.1.lcm id) :
  prime_multiplicity S.1 3 ≥ 2 := by
  sorry

/-- General multiplicity bounds for larger primes. -/
theorem multiplicity_bounds_large_primes {S : OddCoveringSystem} {p : ℕ}
  (p_large : p > 11) :
  prime_multiplicity S.1 p ≥ p.multiplicity_lower_bound := by
  sorry

/-- Density constraint from multiplicity bounds. -/
theorem density_from_multiplicity {S : OddCoveringSystem} :
  ∑ p in primes, (prime_multiplicity S.1 p : ℝ) / p ≤ 1 - ε := by
  sorry