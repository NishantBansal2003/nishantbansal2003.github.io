---
title: "IMPL: Short Bug Name"
date: DATE 10:30:00 +0530
# For other protocols, change the first category to the protocol area.
categories: [Lightning, Security]
# Add tags in this order, as applicable:
#   implementation: bitcoin-core, lnd, cln, ...
#   impact: dos, deadlock, theft, griefing, ...
#   specification: bip..., bolt2, bolt7, ...
#   discovery method and tools, e.g. fuzzing, smite
tags: [impl]
description: Summarise the issue in IMPL and its impact in one sentence.
image:
  path: /assets/img/SLUG.png  # 1200x630
  alt: One-line description of the cover image
disclosure:
  affected: "vX through vY"
  fixed: vZ  # for several releases, make fixed and fixed_url lists in the same order
  fixed_url: https://github.com/.../releases/tag/vZ
  impact: Describe the observed impact
---

_TODO: Summarise the issue, affected versions and impact._

## Background

_TODO: Explain the relevant behaviour. Link to a pinned specification (BOLT, BIP, ...)._

## The vulnerability

_TODO: Explain the cause. Include trimmed code excerpts and link to a pinned commit._

## The attack

_TODO: Describe the attacker’s actions step by step and the cost of the attack._

### Observed impact

_TODO: Describe the test environment, observed impact and whether it persists across restarts._

## The fix

_TODO: Link the fix PR, give the merge date and link the first fixed release. Include a trimmed excerpt of the fix._

## Discovery

_TODO: Describe how you found the issue and credit collaborators._

### Timeline

- TODO: **YYYY-MM-DD:** Reported privately to IMPL.
- TODO: **YYYY-MM-DD:** IMPL acknowledged the report.
- TODO: **YYYY-MM-DD:** Fix merged as [PR #N](https://github.com/...).
- TODO: **YYYY-MM-DD:** [IMPL vZ](https://github.com/...) released with the fix.
- TODO: **YYYY-MM-DD:** IMPL approved public disclosure.
- TODO: **YYYY-MM-DD:** Public disclosure.

## Takeaways

- TODO: Identify the fixed release and what users should do.
- TODO: Explain the lesson for implementers.
