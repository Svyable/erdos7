/-!
# LCM Bounds for Covering Systems

This file contains bounds on the LCM of covering systems, following
Balister et al. (2022).
-/

import Erdos7.Defs

/-- If an odd incongruent covering system exists, its LCM is divisible by 9 or 15. -/
theorem lcm_divisible_by_9_or_15 {S : OddCoveringSystem} :
  let M := S.1.lcm id
  9 ∣ M ∨ 15 ∣ M := by
  sorry